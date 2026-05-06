-- |
-- Module      : Main
-- Description : Demonstration entry point for the Volume IV OQ5 paper.
--
-- Runs three demonstrations corresponding to the three toy artifacts
-- supporting the paper's claims:
--   * 'demoCohesionVsNonCohesion': finite-scale demonstration of the
--     cohesive-vs-noncohesive distinction (\Cref{lem:shape-localisation}).
--   * 'demoReplacement': toy verifier of the replacement principle (RP)
--     at finite cardinality (\Cref{def:replacement-principle}).
--   * 'runHeckeDemo': class-sum Hecke commutativity at N in {3, 5, 7}
--     (Section "Haskell Implementation").
module Main (main) where

import System.Exit (exitFailure)
import Core (cantorProfinite, lpName, mkCondensedSet)
import Properties (demoCohesionVsNonCohesion, replacementHolds, runAllProperties)
import Proofs (runHeckeDemo, runProofChecks)

main :: IO ()
main = do
  putStrLn "=== Volume IV OQ5: Langlands Topos (Haskell toy) ==="
  putStrLn ""
  putStrLn "[1] Cohesion vs non-cohesion (Lemma 5.2 toy):"
  demoCohesionVsNonCohesion
  putStrLn ""
  putStrLn "[2] Replacement principle (RP) at kappa = 100 (toy):"
  case cantorProfinite 3 of
    Nothing -> do
      putStrLn "  FATAL: cantorProfinite 3 unexpectedly empty"
      exitFailure
    Just lp -> do
      let n      = lpName lp
          cohSrc = mkCondensedSet [(n, [0..9])]   -- size 10
          cohTgt = mkCondensedSet [(n, [0..9])]   -- size 10
          bigSrc = mkCondensedSet [(n, [0..50])]  -- size 51 -- 51*51 = 2601 > 100
          bigTgt = mkCondensedSet [(n, [0..50])]
      putStrLn $ "  small x small (10x10): " ++ show (replacementHolds 100 cohSrc cohTgt)
      putStrLn $ "  big x big   (51x51): " ++ show (replacementHolds 100 bigSrc bigTgt)
  putStrLn ""
  putStrLn "[3] Class-sum Hecke commutativity (port from Volume III):"
  runHeckeDemo
  putStrLn ""
  putStrLn "[4] Equational proof checks:"
  proofsOk <- runProofChecks
  putStrLn ""
  putStrLn "[5] QuickCheck properties:"
  qcOk <- runAllProperties
  putStrLn ""
  if proofsOk && qcOk
    then putStrLn "Demonstration complete."
    else do
      putStrLn "Demonstration complete (with failures)."
      exitFailure
