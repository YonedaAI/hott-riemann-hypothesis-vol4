-- |
-- Module      : Main
-- Description : Demonstration of the Cauchy-real prototype
-- Copyright   : (c) YonedaAI Research, 2026
--
-- Constructs canonical Cauchy reals and runs the QuickCheck
-- properties for the closeness algebra (Gaps 1-3, 5).

module Main where

import Core
  ( Rc(..)
  , rat
  , addR
  , mulR
  , approxAt
  , closeRc
  )
import Properties (runAllProperties)
import Proofs (runAllProofs)
import System.Exit (exitFailure)

-- | Constructive sqrt(2) by Heron's iteration.
sqrt2 :: Rc
sqrt2 = Lim (\eps -> Rat (heron 2 (3 / 2) eps))
  where
    heron a x0 e = go x0 (10000 :: Int)
      where
        go _ 0 = error "sqrt2: iteration cap"
        go x n =
          let r = abs (x * x - a)
          in if r < e then x else go ((x + a / x) / 2) (n - 1)

-- | Constructive pi by Machin's formula.
piRc :: Rc
piRc = Lim (\eps -> Rat (machin eps))
  where
    machin e =
      let e5 = e / (2 * 16)
          e239 = e / (2 * 4)
      in 16 * arctan (1 / 5) e5 - 4 * arctan (1 / 239) e239
    arctan :: Rational -> Rational -> Rational
    arctan x e = goSum (0 :: Integer) 0 x e
    goSum :: Integer -> Rational -> Rational -> Rational -> Rational
    goSum k acc x e
      | k > 100000 = error "piRc: tail bound not achieved"
      | otherwise =
          let exp_ = 2 * k + 1
              term = x ^ exp_ / fromIntegral exp_
              tl   = abs term
          in if k > 0 && tl < e
               then acc
               else
                 let s = if even k then term else negate term
                 in goSum (k + 1) (acc + s) x e

-- | Constructive e by partial sums of 1/k!.
eRc :: Rc
eRc = Lim (\eps -> Rat (eApprox eps))
  where
    eApprox :: Rational -> Rational
    eApprox e =
      let n = depth e
      in sum [ 1 / fromInteger (factorial k) | k <- [0 .. n] ]
    depth :: Rational -> Integer
    depth e = go 0 1
      where
        go :: Integer -> Integer -> Integer
        go n facN
          | n >= 1000 = error "eRc: depth bound exceeded"
          | 3 / fromInteger (facN * fromIntegral (n + 1)) < e = n
          | otherwise = go (n + 1) (facN * fromIntegral (n + 1))
    factorial :: Integer -> Integer
    factorial k
      | k <= 0    = 1
      | otherwise = fromIntegral k * factorial (k - 1)

main :: IO ()
main = do
  putStrLn "=== infra-cauchy-reals: Cauchy real prototype ==="
  putStrLn ""
  putStrLn "Approximants of canonical real values:"
  mapM_ (printApprox sqrt2 "sqrt(2)") precisions
  putStrLn ""
  mapM_ (printApprox piRc "pi") precisions
  putStrLn ""
  mapM_ (printApprox eRc "e") precisions
  putStrLn ""
  putStrLn "Closeness algebra (Gap-1, Gap-2, Gap-3, Gap-5):"
  let one = rat 1
      two = rat 2
      three = rat 3
      twoPlusOne = addR two one
      sixApprox  = mulR two three
  putStrLn $ "  2 + 1 ~ 3 at 1/1000: " ++ show (closeRc (1 / 1000) twoPlusOne three)
  putStrLn $ "  2 * 3 ~ 6 at 1/1000: " ++ show (closeRc (1 / 1000) sixApprox (rat 6))
  putStrLn ""
  proofsOk <- runAllProofs
  putStrLn ""
  putStrLn "QuickCheck properties:"
  propsOk <- runAllProperties
  if proofsOk && propsOk
    then putStrLn "\nAll equational proofs and QuickCheck properties passed."
    else do
      putStrLn "\nFAILURE: at least one equational proof or QuickCheck property failed."
      exitFailure
  where
    precisions = [ 1 / 10
                 , 1 / 100
                 , 1 / 10000
                 , 1 / 1000000
                 ]
    printApprox r nm e =
      putStrLn $ "  " ++ nm ++ " at " ++ show (fromRational e :: Double)
              ++ " = " ++ show (fromRational (approxAt e r) :: Double)
