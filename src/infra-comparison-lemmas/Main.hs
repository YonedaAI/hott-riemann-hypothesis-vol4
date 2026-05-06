-- |
-- Module      : Main
-- Description : Executable entry point for the InfraComparisonLemmas
--               Haskell prototype.
--
-- Runs three layers of evidence for @lean/InfraComparisonLemmas.lean@:
--
--   1. The bounded Theorem A smoke test ('runDemo' in @Proofs@).
--   2. The equational reasoning proof checks ('runAllProofs' in @Proofs@).
--   3. The QuickCheck properties ('runAllProperties' in @Properties@),
--      one per named Lean theorem.
--
-- Exit status 0 iff every layer passes.
module Main (main) where

import System.Exit (exitFailure, exitSuccess)

import Proofs     (runAllProofs, runDemo)
import Properties (runAllProperties)

main :: IO ()
main = do
  okDemo  <- runDemo
  putStrLn ""
  okProof <- runAllProofs
  putStrLn ""
  okProps <- runAllProperties
  putStrLn ""
  let ok = okDemo && okProof && okProps
  putStrLn $ "Overall: " ++ show ok
  if ok then exitSuccess else exitFailure
