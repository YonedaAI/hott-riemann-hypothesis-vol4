{-# LANGUAGE OverloadedStrings #-}

-- |
-- Module      : Core
-- Description : Core data types for Lake package graphs (infra-mathlib-cache).
--
-- This module mirrors the LaTeX paper's Definition of a Lake package graph
-- (papers/latex/infra-mathlib-cache.tex, Section 3, Def. \\ref{def:package-graph}),
-- and provides a pretty-printer used as a sanity check during Volume IV's
-- Mathlib cache transfer.
module Core
  ( -- * Hashes
    Hash
  , mkHash
  , unHash
  , isValidHash
  , shortHash
    -- * Toolchains
  , Toolchain
    -- * Packages and graphs
  , PackageName
  , Package (..)
  , PackageGraph (..)
  , prettyGraph
  , isToolchainCoherent
    -- * Graph validation
  , GraphError (..)
  , validatePackageGraph
    -- * Seal
  , Seal
  , seal
  , identityTransfer
    -- * Volume IV manifest
  , vol4Manifest
  ) where

import Data.Char (isHexDigit, toLower)
import Data.List (intercalate, nub, sort, (\\))

-- | A Lean toolchain string, e.g. @"leanprover/lean4:v4.30.0-rc2"@.
type Toolchain = String

-- | A Lake package name.
type PackageName = String

-- | A 40-character lowercase hexadecimal SHA-1 string. The constructor is
-- not exported; use 'mkHash' to validate.
newtype Hash = Hash { unHash :: String }
  deriving (Eq, Ord, Show)

-- | True iff the input is a 40-character hex string.
isValidHash :: String -> Bool
isValidHash s = length s == 40 && all isHexDigit s

-- | Smart constructor; returns 'Nothing' if the string is not a 40-char
-- hex SHA-1 fingerprint. Lower-cases the result so equality is canonical.
mkHash :: String -> Maybe Hash
mkHash s
  | isValidHash s = Just (Hash (map toLower s))
  | otherwise     = Nothing

-- | First twelve characters of a hash; standard short SHA-1 length.
shortHash :: Hash -> String
shortHash (Hash h) = take 12 h

-- | A Lake package, mirroring the @lake-manifest.json@ entry.
data Package = Package
  { pkgName      :: PackageName
  , pkgUrl       :: String
  , pkgRev       :: Hash
  , pkgToolchain :: Toolchain
  } deriving (Eq, Show)

-- | A directed acyclic package graph. The paper's Def. \\ref{def:package-graph}
-- requires @G = (V, E)@ with a unique root and acyclicity.
--
--   * 'rootPkg'      — the unique source vertex @P0@.
--   * 'dependencies' — the remaining vertex set @V \\ {P0}@.
--   * 'pkgEdges'     — the edge set @E@ as parent/child name pairs.
data PackageGraph = PackageGraph
  { rootPkg      :: Package
  , dependencies :: [Package]
  , pkgEdges     :: [(PackageName, PackageName)]
  } deriving (Eq, Show)

-- | Possible structural errors when validating a 'PackageGraph'.
data GraphError
  = DuplicatePackageNames [PackageName]
  | EdgeReferencesUnknown [PackageName]
  | RootHasIncomingEdge PackageName
  | MultipleSources [PackageName]
    -- ^ The graph has more than one source vertex (vertex with no
    -- incoming edge), violating the unique-root requirement.
  | UnreachableFromRoot [PackageName]
    -- ^ Some dependency is not reachable from the root by following
    -- 'pkgEdges' forward.
  | GraphHasCycle
  deriving (Eq, Show)

-- | Validate that a 'PackageGraph' is structurally a DAG with a unique
-- root, no duplicate names, and edges only between known packages. Returns
-- 'Right' on success and 'Left' with the first error class on failure.
--
-- The validator enforces every clause of paper Def. \\ref{def:package-graph}:
--
--   1. all package names are pairwise distinct;
--   2. every edge endpoint is a known package;
--   3. the declared root has no incoming edge;
--   4. the declared root is the /only/ source vertex (no other dependency
--      lacks an incoming edge);
--   5. every dependency is reachable from the root;
--   6. the underlying graph is acyclic.
validatePackageGraph :: PackageGraph -> Either GraphError PackageGraph
validatePackageGraph g = do
  let names = pkgName (rootPkg g) : map pkgName (dependencies g)
      dupes = names \\ nub names
  if not (null dupes)
    then Left (DuplicatePackageNames (nub dupes))
    else Right ()
  let nameSet = nub names
      edges   = pkgEdges g
      unknown = nub
        [ x
        | (a, b) <- edges
        , x <- [a, b]
        , x `notElem` nameSet
        ]
  if not (null unknown)
    then Left (EdgeReferencesUnknown unknown)
    else Right ()
  let root      = pkgName (rootPkg g)
      incoming  = [a | (a, b) <- edges, b == root]
  if not (null incoming)
    then Left (RootHasIncomingEdge root)
    else Right ()
  let otherSources =
        [ v
        | v <- nameSet
        , v /= root
        , null [a | (a, b) <- edges, b == v]
        ]
  if not (null otherSources)
    then Left (MultipleSources (root : otherSources))
    else Right ()
  let reachable    = reachableFrom root edges
      unreachable  = [v | v <- nameSet, v /= root, v `notElem` reachable]
  if not (null unreachable)
    then Left (UnreachableFromRoot unreachable)
    else Right ()
  if hasCycle nameSet edges
    then Left GraphHasCycle
    else Right g

-- | Forward-reachability from a starting vertex along the edge list.
-- Returns the set of reachable vertices excluding the start itself.
reachableFrom :: PackageName -> [(PackageName, PackageName)] -> [PackageName]
reachableFrom start edges = go [start] []
  where
    go [] seen = filter (/= start) seen
    go (v:vs) seen
      | v `elem` seen = go vs seen
      | otherwise     =
          let nexts = [b | (a, b) <- edges, a == v]
          in go (nexts ++ vs) (v : seen)

-- | Plain depth-first cycle detection by Kahn-style elimination.
hasCycle :: [PackageName] -> [(PackageName, PackageName)] -> Bool
hasCycle vs0 es0 = go vs0 es0
  where
    go [] [] = False
    go vs es =
      let sources =
            [ v
            | v <- vs
            , null [a | (a, b) <- es, b == v]
            ]
      in case sources of
           [] -> not (null vs)
           (s:_) ->
             let vs' = filter (/= s) vs
                 es' = filter (\(a, b) -> a /= s && b /= s) es
             in go vs' es'

-- | True iff every package in the graph carries the same toolchain string.
isToolchainCoherent :: PackageGraph -> Bool
isToolchainCoherent g =
  let t = pkgToolchain (rootPkg g)
  in all (\p -> pkgToolchain p == t) (dependencies g)

-- | Pretty-print a package graph in the format used by the Volume IV
-- knowledge base.
prettyGraph :: PackageGraph -> String
prettyGraph g =
  intercalate "\n"
    [ "Volume IV Lake Package Graph"
    , "============================"
    , prettyRoot (rootPkg g)
    , intercalate "\n" (map prettyDep (dependencies g))
    , ""
    , "Toolchain coherent: " ++ show (isToolchainCoherent g)
    , "Package count: " ++ show (1 + length (dependencies g))
    , "Edge count: " ++ show (length (pkgEdges g))
    ]
  where
    prettyRoot p =
      pkgName p ++ " [" ++ pkgToolchain p ++ "]"
    prettyDep p =
      "  +- " ++ pkgName p ++ " (rev " ++ shortHash (pkgRev p) ++ ") ["
        ++ pkgToolchain p ++ "]"

-- | The reproducibility seal of paper Def. \\ref{def:reprod-seal}: the
-- toolchain plus a sorted list of @(name, rev)@ pairs covering the root
-- and every dependency.
type Seal = (Toolchain, [(PackageName, String)])

-- | Compute the reproducibility seal of a graph. Names are sorted so
-- that the seal is invariant under reordering of vertices.
seal :: PackageGraph -> Seal
seal g =
  ( pkgToolchain (rootPkg g)
  , sort
      [ (pkgName p, unHash (pkgRev p))
      | p <- rootPkg g : dependencies g
      ]
  )

-- | The identity cache transfer is a no-op on the graph; it is included so
-- the seal-stability theorem is at least non-trivially expressible.
identityTransfer :: PackageGraph -> PackageGraph
identityTransfer = id

-- | The resolved manifest for Volume IV at compilation of the paper. The
-- root package is @hott-riemann-hypothesis-vol4@; the dependency list is
-- the transitive closure inherited from the Volume III Mathlib snapshot.
-- All hashes are validated by 'mkHash' at module load time; an invalid
-- hash would crash with @error@, which is intended — the manifest is
-- a compile-time constant.
vol4Manifest :: PackageGraph
vol4Manifest =
  PackageGraph
    { rootPkg = mkPkg
        "hott-riemann-hypothesis-vol4"
        "(local root)"
        "0000000000000000000000000000000000000000"
        toolchain
    , dependencies =
        [ mkPkg "mathlib"
            "https://github.com/leanprover-community/mathlib4"
            "0f9072dd907c6e2e4264ab241a049cab50137f7c"
            toolchain
        , mkPkg "batteries"
            "https://github.com/leanprover-community/batteries"
            "5c57f3857ba81924a88b2cdf4f062e34ec04ff11"
            toolchain
        , mkPkg "aesop"
            "https://github.com/leanprover-community/aesop"
            "f0c6e183ea26531e82773feb4b73ab6595ca17a5"
            toolchain
        , mkPkg "Qq"
            "https://github.com/leanprover-community/quote4"
            "1cc7e819b9b9bc1e87c9edcccb62e0269e00a809"
            toolchain
        , mkPkg "Cli"
            "https://github.com/leanprover/lean4-cli"
            "13567aed1ac4f12aea9484178e07e51f8c9f7658"
            toolchain
        , mkPkg "importGraph"
            "https://github.com/leanprover-community/import-graph"
            "cdab3938ccabbdb044be6896e251b5814bec932e"
            toolchain
        , mkPkg "LeanSearchClient"
            "https://github.com/leanprover-community/LeanSearchClient"
            "c5d5b8fe6e5158def25cd28eb94e4141ad97c843"
            toolchain
        , mkPkg "plausible"
            "https://github.com/leanprover-community/plausible"
            "293af9b2a383eed4d04d66b898d608d0a44b750f"
            toolchain
        , mkPkg "proofwidgets"
            "https://github.com/leanprover-community/ProofWidgets4"
            "2db6054a44326f8c0230ee0570e2ddb894816511"
            toolchain
        ]
    , pkgEdges =
        [ ("hott-riemann-hypothesis-vol4", dep) | dep <- directDeps ]
    }
  where
    toolchain = "leanprover/lean4:v4.30.0-rc2"
    directDeps =
      [ "mathlib", "batteries", "aesop", "Qq", "Cli"
      , "importGraph", "LeanSearchClient", "plausible", "proofwidgets"
      ]
    mkPkg n u r t =
      Package
        { pkgName      = n
        , pkgUrl       = u
        , pkgRev       = case mkHash r of
            Just h  -> h
            Nothing -> error ("vol4Manifest: invalid hash for " ++ n)
        , pkgToolchain = t
        }
