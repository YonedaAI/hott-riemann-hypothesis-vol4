-- |
-- Module      : Main
-- Description : Driver for the @infra-mathlib-cache@ Haskell support code.
--
-- Run with: @runghc Main.hs@ from the @src/infra-mathlib-cache@ directory.
module Main where

import Core (prettyGraph, validatePackageGraph, vol4Manifest)
import Properties (runProperties)
import Proofs (reportCorrespondence, runProofs)
import System.Exit (exitFailure)

main :: IO ()
main = do
  putStrLn (prettyGraph vol4Manifest)
  putStrLn ""
  case validatePackageGraph vol4Manifest of
    Right _ -> putStrLn "validatePackageGraph vol4Manifest: OK"
    Left  e -> do
      putStrLn $ "validatePackageGraph vol4Manifest FAILED: " ++ show e
      exitFailure
  putStrLn ""
  runProperties
  putStrLn ""
  runProofs
  putStrLn ""
  reportCorrespondence
