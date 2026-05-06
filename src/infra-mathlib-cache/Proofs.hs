-- |
-- Module      : Proofs
-- Description : Hand-checked correspondence between Haskell types and
--               LaTeX definitions in the @infra-mathlib-cache@ paper, plus
--               equational reasoning about toolchain-pinning monotonicity.
--
-- The first half of this module is documentation-as-code: each entry of
-- 'correspondence' pairs a Haskell construct from "Core"/"Properties" with
-- the LaTeX definition or theorem it intends to model.
--
-- The second half discharges, by equational reasoning and an executable
-- check, the lemma:
--
--   __Lemma (toolchain-pinning monotonicity).__
--   If a build over a graph @G@ succeeds at toolchain @T@ and @T'@ is
--   /coherent with/ @T@ — i.e. @coherentWith T' T = True@ — then the
--   build succeeds at @T'@ as well.
--
-- For the present coarse model, /coherence/ is equality of toolchain
-- strings ('coherentWith'), and /successful build/ is approximated by
-- 'isToolchainCoherent' ('buildSucceeds'). Under those definitions the
-- premise @coherentWith T' T@ is exactly @T' = T@, so re-pinning is the
-- identity and the lemma reduces to a tautology — which is the desired
-- soundness property: re-pinning to a coherent toolchain cannot turn a
-- successful build into a failing one.
module Proofs
  ( correspondence
  , reportCorrespondence
    -- * Toolchain-pinning monotonicity
  , coherentWith
  , repin
  , buildSucceeds
  , monotonicityLHS
  , monotonicityRHS
  , proof_toolchain_monotonicity
  , runProofs
  ) where

import Core
  ( Package (..)
  , PackageGraph (..)
  , Toolchain
  , isToolchainCoherent
  , vol4Manifest
  )
import System.Exit (exitFailure)

-- | Each entry: (LaTeX label, paper definition or theorem name, Haskell binding).
correspondence :: [(String, String, String)]
correspondence =
  [ ( "def:package"
    , "Lake package"
    , "Core.Package"
    )
  , ( "def:package-graph"
    , "Package graph (V, E) with unique root"
    , "Core.PackageGraph + Core.validatePackageGraph"
    )
  , ( "def:manifest"
    , "Lake manifest"
    , "Core.dependencies . Core.vol4Manifest (the [(name,rev)] list)"
    )
  , ( "def:toolchain-compat"
    , "Toolchain compatibility / coherence"
    , "Core.isToolchainCoherent + Proofs.coherentWith"
    )
  , ( "def:warm-states"
    , "Warm states (source-warm / olean-warm / CI-warm)"
    , "documented in paper section 4; not modelled in Haskell"
    )
  , ( "def:cache-transfer"
    , "Cache transfer"
    , "Core.identityTransfer (degenerate case modelled in Haskell)"
    )
  , ( "def:reprod-seal"
    , "Reproducibility seal"
    , "Core.seal :: PackageGraph -> Seal"
    )
  , ( "thm:toolchain-coherence"
    , "Toolchain coherence is necessary"
    , "Core.isToolchainCoherent + Properties.prop_toolchains_match_root"
    )
  , ( "thm:vol4-coherent"
    , "Volume IV is toolchain-coherent"
    , "isToolchainCoherent vol4Manifest = True"
    )
  , ( "thm:seal-stability"
    , "Seal stability under transfer"
    , "Properties.prop_seal_invariant_under_identity"
    )
  , ( "thm:toolchain-monotonicity"
    , "Toolchain-pinning monotonicity"
    , "Proofs.proof_toolchain_monotonicity"
    )
  , ( "thm:ci-warm"
    , "CI-warm closure"
    , "documented in paper section 6; not modelled in Haskell"
    )
  ]

-- | Print the correspondence table.
reportCorrespondence :: IO ()
reportCorrespondence = do
  putStrLn "LaTeX <-> Haskell correspondence"
  putStrLn "================================"
  mapM_ render correspondence
  where
    render (lbl, name, hask) =
      putStrLn $ "  [" ++ lbl ++ "] " ++ name ++ "\n      -> " ++ hask

-- | Coherence relation between toolchain strings. In this coarse model
-- two toolchains are coherent iff they are syntactically equal.
coherentWith :: Toolchain -> Toolchain -> Bool
coherentWith t' t = t' == t

-- | Re-pin every package in a graph to a new toolchain string.
repin :: Toolchain -> PackageGraph -> PackageGraph
repin t' g =
  g { rootPkg      = (rootPkg g) { pkgToolchain = t' }
    , dependencies = map (\p -> p { pkgToolchain = t' }) (dependencies g)
    }

-- | Successful build (coarse model): the graph is toolchain-coherent.
buildSucceeds :: PackageGraph -> Bool
buildSucceeds = isToolchainCoherent

-- | LHS of the monotonicity lemma in implication form: if the build
-- succeeds at the original toolchain @T = pkgToolchain (rootPkg g)@ and
-- @T'@ is coherent with @T@, then the build succeeds after re-pinning.
--
--   premise : buildSucceeds g  &&  coherentWith t' (pkgToolchain (rootPkg g))
--   conclusion : buildSucceeds (repin t' g)
monotonicityLHS :: Toolchain -> PackageGraph -> Bool
monotonicityLHS t' g =
  not (buildSucceeds g && coherentWith t' (pkgToolchain (rootPkg g)))
    || buildSucceeds (repin t' g)

-- | RHS: an explicit witness that, under the same premise, the re-pinned
-- graph is /pointwise/ identical to @g@ on toolchain components — because
-- coherence forces @t' = pkgToolchain (rootPkg g)@.
monotonicityRHS :: Toolchain -> PackageGraph -> Bool
monotonicityRHS t' g =
  not (buildSucceeds g && coherentWith t' (pkgToolchain (rootPkg g)))
    || ( pkgToolchain (rootPkg (repin t' g)) == pkgToolchain (rootPkg g)
         && all
              (\(p, q) -> pkgToolchain p == pkgToolchain q)
              (zip (dependencies (repin t' g)) (dependencies g))
       )

-- |
-- == Proof (toolchain-pinning monotonicity)
--
-- We prove @monotonicityLHS t' g = monotonicityRHS t' g = True@ for any
-- 'Toolchain' @t'@ and 'PackageGraph' @g@.
--
-- Abbreviate @T = pkgToolchain (rootPkg g)@ and @P = buildSucceeds g && coherentWith t' T@.
--
-- For the LHS:
--
-- @
--   monotonicityLHS t' g
-- = { definition }
--   not P || buildSucceeds (repin t' g)
-- @
--
-- Case 1: @P = False@. Then @not P = True@, so the disjunction is 'True'.
--
-- Case 2: @P = True@. Then in particular @coherentWith t' T = True@, i.e.
-- @t' = T@ by definition of 'coherentWith'. Also @buildSucceeds g@, i.e.
-- @isToolchainCoherent g@, meaning every package's toolchain equals @T@.
-- Then:
--
-- @
--   buildSucceeds (repin t' g)
-- = { definition }
--   isToolchainCoherent (repin t' g)
-- = { definition of repin: every pkgToolchain becomes t' = T }
--   isToolchainCoherent (g with every pkgToolchain = T)
-- = { but g already has every pkgToolchain = T (from isToolchainCoherent g) }
--   isToolchainCoherent g
-- = { Case 2 hypothesis }
--   True
-- @
--
-- Hence @not P || True = True@.
--
-- For the RHS, in Case 2 we need:
--
-- @
--   pkgToolchain (rootPkg (repin t' g)) == pkgToolchain (rootPkg g)
-- = { definition of repin on root }
--   t' == T
-- = { Case 2: t' = T }
--   True
-- @
--
-- and, for every i, @pkgToolchain (deps_i (repin t' g)) == pkgToolchain (deps_i g)@:
--
-- @
--   pkgToolchain (deps_i (repin t' g))
-- = { definition of repin on deps }
--   t' = T
-- = { isToolchainCoherent g forces pkgToolchain (deps_i g) = T }
--   pkgToolchain (deps_i g)
-- @
--
-- so the conjunction holds. In Case 1 the implication's premise is 'False',
-- so RHS is also 'True'. Therefore both sides reduce to 'True' and they
-- are equal. QED.
--
-- The executable check below validates the proof at concrete inputs:
--
--   * Re-pin the Volume IV manifest to its own toolchain — Case 2.
--   * Re-pin the Volume IV manifest to a non-coherent toolchain — Case 1
--     (premise is 'False'; lemma is vacuously true).
proof_toolchain_monotonicity :: Toolchain -> PackageGraph -> Either String ()
proof_toolchain_monotonicity t' g
  | lhs && rhs = Right ()
  | otherwise = Left $
      "monotonicityLHS = " ++ show lhs
        ++ ", monotonicityRHS = " ++ show rhs
  where
    lhs = monotonicityLHS t' g
    rhs = monotonicityRHS t' g

-- | Run all executable proof checks. Exits with non-zero status on any
-- failure.
runProofs :: IO ()
runProofs = do
  putStrLn "Equational proof checks"
  putStrLn "======================="
  let vol4Toolchain = pkgToolchain (rootPkg vol4Manifest)
      checks :: [(String, Either String ())]
      checks =
        [ ( "proof_toolchain_monotonicity (vol4 self-repin, premise true)"
          , proof_toolchain_monotonicity vol4Toolchain vol4Manifest
          )
        , ( "proof_toolchain_monotonicity (vol4 repin to v4.31.0, premise false)"
          , proof_toolchain_monotonicity
              "leanprover/lean4:v4.31.0"
              vol4Manifest
          )
        ]
      render (n, Right ())  = putStrLn $ "  OK   " ++ n
      render (n, Left  msg) = putStrLn $ "  FAIL " ++ n ++ ": " ++ msg
      failures = [n | (n, Left _) <- checks]
  mapM_ render checks
  if null failures
    then putStrLn "All proofs passed."
    else do
      putStrLn $ "FAILED: " ++ show failures
      exitFailure
