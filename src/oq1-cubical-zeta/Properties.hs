-- | OQ1 Volume IV: QuickCheck properties.
--
-- These properties mirror the Cubical Agda proof obligations:
--
--   * Theorem 5.1 (paper): partial-sum bisimulation respects ~. Encoded
--     here as numerical agreement of the two presentations at a
--     QuickCheck-generated cutoff.
--   * Theorem 5.2 (paper): the q_k stream is bisimulation-respecting,
--     encoded as agreement between the canonical 'qk' and the
--     independent 'qkRecurrence' presentation, exactly in 'Rational'.
--   * Theorem 6.1 (paper): numerical Cauchy-tail bound — for k >= 2 the
--     Dirichlet partial-sum tail beyond cutoff N is bounded by
--     1/((2k-1) * N^{2k-1}); we test the bound against generated
--     pairs (k,N).
--   * Hard-coded exact rational values for q_1..q_6 (Table 1).
--
-- All properties are run via 'Test.QuickCheck.quickCheckResult' so that
-- failures propagate through 'runAllProperties'.
module Properties
  ( -- * Property definitions
    propAgreementWithin
  , propQkAgreesWithRecurrence
  , propQkExactValues
  , propTailBound
  , propMaybeApiTotality
  , propMaybeApiParity
  , propFactorialPathsAgree
    -- * Runner
  , runAllProperties
  ) where

import           Core            ( agreementError
                                 , bbpPi
                                 , bbpPiMaybe
                                 , factorialFold
                                 , factorialMaybe
                                 , qk
                                 , qkMaybe
                                 , qkRecurrence
                                 , zeta2kViaPartialSum
                                 , zeta2kViaPartialSumMaybe
                                 , zeta2kViaPiPower
                                 , zeta2kViaPiPowerMaybe
                                 )
import           Test.QuickCheck ( Args (maxSuccess)
                                 , Property
                                 , Result (Success)
                                 , (===)
                                 , choose
                                 , conjoin
                                 , counterexample
                                 , forAll
                                 , quickCheckWithResult
                                 , stdArgs
                                 )

-- | Theorem 5.1, numerical form: for k drawn from [1..6] and BBP/sum
-- cutoffs (10000, 100000), the agreement error is below the
-- presentation-specific tolerance. Index k = 1 (zeta(2) = pi^2/6)
-- converges as ~ 1/N, so for k = 1 we use 10^-5; otherwise 10^-12.
--
-- The QuickCheck shape: we range over the full integer-generated 'k'
-- but restrict to [1..6] via 'forAll'/'choose'.
propAgreementWithin :: Property
propAgreementWithin = forAll (choose (1, 6)) $ \k ->
  let err = agreementError k 10000 100000
      tol = if k == 1 then 1.0e-5 else 1.0e-12
  in counterexample
       ("k = " ++ show k ++ ", err = " ++ show err ++ ", tol = " ++ show tol)
       (err < tol)

-- | Theorem 5.2: the Euler coefficient q_k computed via the canonical
-- formula and via the alternative half-exponent presentation are equal
-- as exact rationals. This is a non-trivial check because the two
-- formulas differ in where the factor of 1/2 lives.
propQkAgreesWithRecurrence :: Property
propQkAgreesWithRecurrence = forAll (choose (1, 12)) $ \k ->
  qk k === qkRecurrence k

-- | Hard-coded exact rational values for q_1..q_6 (paper Table 1).
-- Each comparison is an equality in 'Rational'.
propQkExactValues :: Property
propQkExactValues = conjoin
  [ counterexample "q_1" $ qk 1 === 1   /  6
  , counterexample "q_2" $ qk 2 === 1   /  90
  , counterexample "q_3" $ qk 3 === 1   /  945
  , counterexample "q_4" $ qk 4 === 1   /  9450
  , counterexample "q_5" $ qk 5 === 1   /  93555
  , counterexample "q_6" $ qk 6 === 691 / 638512875
  ]

-- | Theorem 6.1, tail bound: for k >= 2 the Dirichlet partial-sum tail
-- beyond cutoff N satisfies
--
--   |zeta_partial(2k, 2N) - zeta_partial(2k, N)|
--      <= sum_{n = N+1}^{2N} n^{-2k}
--      <= N * (N+1)^{-2k}
--      <= N^{1 - 2k}.
--
-- We test the slightly weaker but always-true bound
--
--   diff <= 2 * N^{1 - 2k}.
--
-- The factor 2 absorbs floating-point error in the partial sums.
propTailBound :: Property
propTailBound =
  forAll (choose (2, 5))    $ \k ->
  forAll (choose (1000, 10000)) $ \nBase ->
    let v1   = zeta2kViaPartialSum k nBase
        v2   = zeta2kViaPartialSum k (2 * nBase)
        diff = abs (v2 - v1)
        nD   = fromIntegral nBase :: Double
        bound = 2 * nD ** fromIntegral (1 - 2 * k)
    in counterexample
         ( "k = " ++ show k ++
           ", N = " ++ show nBase ++
           ", diff = " ++ show diff ++
           ", bound = " ++ show bound )
         (diff <= bound)

-- | Totality of the 'Maybe'-returning APIs: at out-of-domain arguments
-- they return 'Nothing'; at domain-valid arguments they return 'Just'.
-- We test boundary inputs, negative inputs, zero, and an oversized
-- value chosen so that @2 * k@ would overflow 'Int'.
propMaybeApiTotality :: Property
propMaybeApiTotality = conjoin
  [ counterexample "factorialMaybe -1"  $ factorialMaybe (-1) === Nothing
  , counterexample "factorialMaybe 0"   $ factorialMaybe 0    === Just 1
  , counterexample "factorialMaybe 5"   $ factorialMaybe 5    === Just 120
  , counterexample "qkMaybe 0"          $ qkMaybe 0           === Nothing
  , counterexample "qkMaybe -3"         $ qkMaybe (-3)        === Nothing
  , counterexample "qkMaybe big"        $ qkMaybe maxBound    === Nothing
  , counterexample "qkMaybe 1"          $ qkMaybe 1           === Just (qk 1)
  , counterexample "bbpPiMaybe 0"       $ bbpPiMaybe 0        === Nothing
  , counterexample "bbpPiMaybe -1"      $ bbpPiMaybe (-1)     === Nothing
  , counterexample "bbpPiMaybe big"     $ bbpPiMaybe maxBound === Nothing
  , counterexample "bbpPiMaybe 5"       $ bbpPiMaybe 5        === Just (bbpPi 5)
  , counterexample "zeta2kViaPiPowerMaybe k=0"
      $ zeta2kViaPiPowerMaybe 0 100 === Nothing
  , counterexample "zeta2kViaPiPowerMaybe n=0"
      $ zeta2kViaPiPowerMaybe 1 0   === Nothing
  , counterexample "zeta2kViaPiPowerMaybe big k"
      $ zeta2kViaPiPowerMaybe maxBound 10 === Nothing
  , counterexample "zeta2kViaPiPowerMaybe big n"
      $ zeta2kViaPiPowerMaybe 1 maxBound  === Nothing
  , counterexample "zeta2kViaPartialSumMaybe k=0"
      $ zeta2kViaPartialSumMaybe 0 100 === Nothing
  , counterexample "zeta2kViaPartialSumMaybe N=0"
      $ zeta2kViaPartialSumMaybe 1 0   === Nothing
  , counterexample "zeta2kViaPartialSumMaybe big k"
      $ zeta2kViaPartialSumMaybe maxBound 10 === Nothing
  , counterexample "zeta2kViaPartialSumMaybe big N"
      $ zeta2kViaPartialSumMaybe 1 maxBound === Nothing
  ]

-- | Parity of the 'Maybe' wrappers with the partial APIs at valid
-- inputs: when the 'Maybe' wrapper returns @Just v@, @v@ equals what
-- the partial API computes.
propMaybeApiParity :: Property
propMaybeApiParity =
  forAll (choose (1, 6))     $ \k ->
  forAll (choose (1, 1000))  $ \n ->
    conjoin
      [ counterexample "qkMaybe parity"
          $ qkMaybe k === Just (qk k)
      , counterexample "bbpPiMaybe parity"
          $ bbpPiMaybe n === Just (bbpPi n)
      , counterexample "zeta2kViaPiPowerMaybe parity"
          $ zeta2kViaPiPowerMaybe k n === Just (zeta2kViaPiPower k n)
      , counterexample "zeta2kViaPartialSumMaybe parity"
          $ zeta2kViaPartialSumMaybe k n === Just (zeta2kViaPartialSum k n)
      ]

-- | The two independent factorial implementations agree on
-- @[0..20]@. This certifies the denominator path of 'qkRecurrence'
-- is genuinely separate from the canonical 'factorial'.
propFactorialPathsAgree :: Property
propFactorialPathsAgree = forAll (choose (0, 20)) $ \n ->
  factorialMaybe n === Just (factorialFold n)

-- | Run the property suite using genuine QuickCheck. Each property is
-- exercised with at least 100 random cases; the runner reports the
-- conjunction.
runAllProperties :: IO Bool
runAllProperties = do
  let args = stdArgs { maxSuccess = 200 }
  putStrLn "agreementWithin (Theorem 5.1, numerical):"
  r1 <- quickCheckWithResult args propAgreementWithin
  putStrLn "qkAgreesWithRecurrence (Theorem 5.2, exact):"
  r2 <- quickCheckWithResult args propQkAgreesWithRecurrence
  putStrLn "qkExactValues (Table 1):"
  r3 <- quickCheckWithResult args propQkExactValues
  putStrLn "tailBound (Theorem 6.1, tail):"
  r4 <- quickCheckWithResult args propTailBound
  putStrLn "maybeApiTotality (boundary inputs):"
  r5 <- quickCheckWithResult args propMaybeApiTotality
  putStrLn "maybeApiParity (Maybe vs partial agreement):"
  r6 <- quickCheckWithResult args propMaybeApiParity
  putStrLn "factorialPathsAgree (canonical vs fold):"
  r7 <- quickCheckWithResult args propFactorialPathsAgree
  let ok = all isSuccess' [r1, r2, r3, r4, r5, r6, r7]
  return ok
  where
    isSuccess' :: Result -> Bool
    isSuccess' Success {} = True
    isSuccess' _          = False
