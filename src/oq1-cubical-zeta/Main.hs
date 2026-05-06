-- | OQ1 Volume IV: runnable demonstration.
--
-- Prints the q_k coefficients, the Dirichlet partial sums, and the
-- BBP-pi-power approximations for k = 1..6, then runs the QuickCheck
-- property suite and the equational proof scripts.
module Main (main) where

import           Core       (qk, zeta2kViaPartialSum, agreementError)
import qualified Properties (runAllProperties)
import qualified Proofs     (runAllProofs)

import           Data.Ratio (denominator, numerator)

main :: IO ()
main = do
  putStrLn "=== OQ1 Cubical zeta(2k) — Volume IV demonstration ==="
  putStrLn ""
  putStrLn "Table 1 (Volume IV paper, Section 6):"
  putStrLn "  k |       q_k       |   zeta(2k)   | agreement error"
  putStrLn "  --|-----------------|--------------|----------------"
  mapM_ printRow [1 .. 6]
  putStrLn ""
  putStrLn "QuickCheck-style properties:"
  okProps <- Properties.runAllProperties
  putStrLn ""
  putStrLn "Equational proof scripts:"
  okProofs <- Proofs.runAllProofs
  putStrLn ""
  if okProps && okProofs
    then putStrLn "All checks passed."
    else putStrLn "FAILED — see above."
  where
    printRow :: Int -> IO ()
    printRow k = do
      let q       = qk k
          zetaApx = zeta2kViaPartialSum k 1000000
          err     = agreementError      k 10000 1000000
      putStrLn $ "  " ++ show k ++
                 " | " ++ show (numerator q) ++ "/" ++ show (denominator q) ++
                 " | " ++ show zetaApx ++
                 " | " ++ show err
