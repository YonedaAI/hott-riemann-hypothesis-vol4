-- |
-- Module      : Main
-- Description : Demo entry point for Volume IV OQ3 directed univalence.
-- Copyright   : (c) The YonedaAI Collaboration, 2026
-- License     : research-internal
--
-- Run as @cabal run oq3-directed-univalence@ or @runhaskell Main.hs@ from
-- this directory after compiling supporting modules.
module Main where

import qualified Data.Map.Strict as M
import           System.Exit     (exitFailure)

import           Core
import           Properties
import           Proofs

main :: IO ()
main = do
  putStrLn "OQ3 -- Directed Univalence (Volume IV demo)"
  putStrLn "==========================================="
  putStrLn ""
  reportLibrary
  putStrLn ""
  reportProperty
  putStrLn ""
  reportNoGo
  putStrLn ""
  okQC <- reportQuickCheck
  putStrLn ""
  okEq <- reportEquationalProofs
  if okQC && okEq
    then putStrLn "ALL CHECKS PASSED"
    else do
      putStrLn "SOME CHECKS FAILED"
      exitFailure

reportLibrary :: IO ()
reportLibrary = do
  let lib =
        [ ("Disc(1)",     discreteSegal 1)
        , ("Disc(2)",     discreteSegal 2)
        , ("Disc(3)",     discreteSegal 3)
        , ("Arrow",       walkingArrow)
        , ("Parallel(2)", parallelPair)
        , ("A_3",         pathCategory3)
        ]
  putStrLn "=== Finite Segal type library ==="
  mapM_ (\(n, fs) ->
           putStrLn $ n ++ ": " ++ show (nObj fs) ++ " objects, "
                    ++ show (sum (M.elems (homs fs))) ++ " total morphisms"
                    ++ " [Segal: " ++ show (isSegal fs) ++ "]"
        ) lib
  putStrLn ""
  putStrLn "=== Cardinalities of Hom_Seg(A,B) and Functor(A,B) ==="
  mapM_ (\((nA, fa), (nB, fb)) -> do
            let nFun = length (enumerateFunctors fa fb)
                nHom = length (enumerateDirectedPaths fa fb)
                ok   = nFun == nHom
            putStrLn $ "  " ++ nA ++ " -> " ++ nB
                     ++ ": #Functor = " ++ show nFun
                     ++ ", #Hom = "   ++ show nHom
                     ++ (if ok then " [PASS]" else " [FAIL]")
        )
        [ (a, b) | a <- lib, b <- lib ]

reportProperty :: IO ()
reportProperty = do
  let result = prop_finiteDirectedUnivalence
  putStrLn $ "prop_finiteDirectedUnivalence: " ++ show result
  putStrLn $ "  (Witnesses Theorem 4.2 -- finite directed univalence -- on the test library.)"

reportNoGo :: IO ()
reportNoGo = do
  let (b1, b2, ppCard) = noGoWalkingArrowFibre
  putStrLn "=== No-go witness (Theorem 5.1) ==="
  putStrLn $ "  isSegal(walkingArrow)            = " ++ show b1
  putStrLn $ "  isFibreSegal(fibreOverParallel)  = " ++ show b2
  putStrLn $ "    (Expected False; this is a 1-truncated cardinality proxy"
  putStrLn $ "     for the structural no-go, NOT a sound TTT-level check.)"
  putStrLn $ "  Hom(0,1) cardinality in parallel pair = " ++ show ppCard
  putStrLn $ "    (Expected 2; the two parallel arrows feed the no-go.)"

-- | Run the QuickCheck suite: the property list from 'Properties' plus the
-- theorem-level wrappers in 'Proofs'.
reportQuickCheck :: IO Bool
reportQuickCheck = do
  putStrLn "=== QuickCheck properties (Volume IV theorems) ==="
  let cases = quickCheckCases ++
              [ ("prop_finiteDirectedUnivalenceQC", prop_finiteDirectedUnivalenceQC)
              , ("prop_noGoWitnessQC",              prop_noGoWitnessQC)
              ]
  runProperties cases

-- | Run the equational reasoning proof checks from 'Proofs'.
reportEquationalProofs :: IO Bool
reportEquationalProofs = do
  putStrLn "=== Equational reasoning proof checks ==="
  runEquationalProofs
