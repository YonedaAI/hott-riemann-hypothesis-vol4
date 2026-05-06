{-# LANGUAGE ScopedTypeVariables #-}

-- |
-- Module      : Properties
-- Description : Lightweight property checks for the Lake package graph model.
--
-- These properties are intentionally lightweight: they witness the LaTeX
-- paper's claims about graph well-formedness, toolchain coherence, hash
-- validity, and seal stability under the identity cache transfer. Per the
-- agent spec for this topic (mostly Lean + CI engineering) we do not pull
-- in @Test.QuickCheck@; instead we run concrete checks against
-- 'vol4Manifest' and signal failure with a non-zero exit code.
module Properties
  ( -- * Property checks (Bool valued)
    prop_root_in_graph_count
  , prop_coherent_implies_unique_toolchain
  , prop_seal_invariant_under_identity
  , prop_validates_as_dag
  , prop_unique_package_names
  , prop_all_hashes_valid
  , prop_toolchains_match_root
  , prop_expected_packages_present
    -- * Aggregate
  , runProperties
  ) where

import Core
  ( Package (..)
  , PackageGraph (..)
  , identityTransfer
  , isToolchainCoherent
  , isValidHash
  , seal
  , unHash
  , validatePackageGraph
  , vol4Manifest
  )
import Data.List (nub, sort)
import System.Exit (exitFailure)

-- | The total package count is one (root) plus the dependency list length.
prop_root_in_graph_count :: PackageGraph -> Bool
prop_root_in_graph_count g =
  1 + length (dependencies g) == length (rootPkg g : dependencies g)

-- | If a graph is toolchain-coherent then there is exactly one distinct
-- toolchain string across all packages (vacuously true on incoherent
-- graphs, since the antecedent fails).
prop_coherent_implies_unique_toolchain :: PackageGraph -> Bool
prop_coherent_implies_unique_toolchain g
  | isToolchainCoherent g =
      length (nub (map pkgToolchain (rootPkg g : dependencies g))) == 1
  | otherwise = True

-- | The reproducibility seal of a graph is fixed under the identity cache
-- transfer (a degenerate case of paper Theorem \\ref{thm:seal-stability}).
prop_seal_invariant_under_identity :: PackageGraph -> Bool
prop_seal_invariant_under_identity g =
  seal (identityTransfer g) == seal g

-- | The graph passes 'validatePackageGraph': unique names, edges between
-- known vertices only, no incoming edge into the root, and acyclicity.
prop_validates_as_dag :: PackageGraph -> Bool
prop_validates_as_dag g =
  case validatePackageGraph g of
    Right _ -> True
    Left  _ -> False

-- | All package names in the graph are pairwise distinct.
prop_unique_package_names :: PackageGraph -> Bool
prop_unique_package_names g =
  let names = pkgName (rootPkg g) : map pkgName (dependencies g)
  in length names == length (nub names)

-- | Every package's revision is a syntactically valid SHA-1 hash.
prop_all_hashes_valid :: PackageGraph -> Bool
prop_all_hashes_valid g =
  all (isValidHash . unHash . pkgRev) (rootPkg g : dependencies g)

-- | Every dependency's toolchain matches the root toolchain string.
prop_toolchains_match_root :: PackageGraph -> Bool
prop_toolchains_match_root g =
  let t = pkgToolchain (rootPkg g)
  in all (\p -> pkgToolchain p == t) (dependencies g)

-- | The Volume IV manifest carries the expected set of dependency names.
prop_expected_packages_present :: PackageGraph -> Bool
prop_expected_packages_present g =
  sort (map pkgName (dependencies g)) == sort expected
  where
    expected =
      [ "Cli", "LeanSearchClient", "Qq", "aesop", "batteries"
      , "importGraph", "mathlib", "plausible", "proofwidgets"
      ]

-- | Run the lightweight property suite on @vol4Manifest@. Exits with a
-- non-zero status code if any check fails.
runProperties :: IO ()
runProperties = do
  let checks :: [(String, Bool)]
      checks =
        [ ("prop_root_in_graph_count",
            prop_root_in_graph_count vol4Manifest)
        , ("prop_coherent_implies_unique_toolchain",
            prop_coherent_implies_unique_toolchain vol4Manifest)
        , ("prop_seal_invariant_under_identity",
            prop_seal_invariant_under_identity vol4Manifest)
        , ("prop_validates_as_dag",
            prop_validates_as_dag vol4Manifest)
        , ("prop_unique_package_names",
            prop_unique_package_names vol4Manifest)
        , ("prop_all_hashes_valid",
            prop_all_hashes_valid vol4Manifest)
        , ("prop_toolchains_match_root",
            prop_toolchains_match_root vol4Manifest)
        , ("prop_expected_packages_present",
            prop_expected_packages_present vol4Manifest)
        ]
  mapM_ (\(n, b) -> putStrLn (n ++ " = " ++ show b)) checks
  let failed = [n | (n, False) <- checks]
  if null failed
    then putStrLn "All properties passed."
    else do
      putStrLn $ "FAILED: " ++ show failed
      exitFailure
