{-# LANGUAGE BangPatterns #-}
-- | OQ1 Volume IV: Cubical zeta(2k) — exact-rational core.
--
-- This module is a Volume IV port of Volume III's @Zeta2k.hs@ +
-- @Bernoulli.hs@ + @BBPStream.hs@. It contains:
--
--   * 'bernoullis'             : the lazy infinite list of B_n in Q.
--   * 'qk'                     : the Euler coefficient
--                                q_k = (-1)^{k+1} 2^{2k} B_{2k}/(2 (2k)!).
--   * 'qkRecurrence'           : independent presentation of q_k via the
--                                even-index Bernoulli recurrence.
--   * 'partialSumZeta2k'       : the Dirichlet partial sum
--                                sum_{n=1}^N n^{-2k}.
--   * 'piPowerBBP'             : pi^{2k} via BBP truncation in Double.
--   * 'agreementError'         : numerical diagnostic
--                                |q_k pi^{2k} - sum n^{-2k}|.
--
-- The module is the executable specification of the Cubical Agda
-- @Bernoulli.agda@ + @Zeta2k.agda@ definitions.
--
-- All exported numeric APIs that have a restricted domain are total:
-- they return 'Maybe'; the partial @error@-using helpers are kept
-- private. The unsafe partial variants are still exported under the
-- @qkUnsafe@/@zeta2kViaPiPower@/@zeta2kViaPartialSum@ names because the
-- Volume IV paper references them directly; their guards are documented.
module Core
  ( -- * Bernoulli stream
    bernoullis
  , factorialMaybe
  , factorialFold
  , binomMaybe
    -- * Euler coefficient
  , qkMaybe
  , qk
  , qkRecurrence
  , qStream
    -- * zeta(2k) presentations
  , zeta2kViaPiPower
  , zeta2kViaPiPowerMaybe
  , zeta2kViaPartialSum
  , zeta2kViaPartialSumMaybe
  , zeta2kViaRecurrence
  , agreementError
    -- * BBP machinery
  , bbpPi
  , bbpPiMaybe
  , piPowerBBP
  ) where

import Data.Ratio ()

-- | Internal: factorial as 'Integer' on non-negative arguments. Total
-- only on @n >= 0@; called from 'factorialMaybe' and from internal
-- recurrences whose own guards establish the precondition.
factorial :: Int -> Integer
factorial n
  | n < 0     = error "factorial: negative argument (internal invariant)"
  | n == 0    = 1
  | otherwise = product [1 .. fromIntegral n]

-- | Total factorial: 'Nothing' on negative arguments.
factorialMaybe :: Int -> Maybe Integer
factorialMaybe n
  | n < 0     = Nothing
  | otherwise = Just (factorial n)

-- | Internal: binomial coefficient. Always defined; zero outside the
-- triangle @0 <= k <= n@.
binom :: Int -> Int -> Integer
binom n k
  | k < 0 || k > n = 0
  | otherwise      = factorial n `div` (factorial k * factorial (n - k))

-- | Total binomial: 'Nothing' on @n < 0@; otherwise 'Just' the value
-- (which is zero outside the triangle).
binomMaybe :: Int -> Int -> Maybe Integer
binomMaybe n k
  | n < 0     = Nothing
  | otherwise = Just (binom n k)

-- | The Bernoulli stream as a lazy infinite list of 'Rational'.
--
-- Convention @B_1 = -1/2@.
-- Yields @1, -1/2, 1/6, 0, -1/30, 0, 1/42, 0, -1/30, 0, 5/66, ...@
--
-- Implementation note: the recurrence is tied via the local @prefix@
-- so that computing @B_n@ is quadratic in @n@ rather than exponential.
bernoullis :: [Rational]
bernoullis = 1 : [ bn n | n <- [1 ..] ]
  where
    bn :: Int -> Rational
    bn n =
      let prefix = take n bernoullis
          s = sum
                [ fromIntegral (binom (n + 1) j) * (prefix !! j)
                | j <- [0 .. n - 1]
                ]
      in negate s / fromIntegral (n + 1)

-- | The Euler coefficient
-- @q_k = (-1)^{k+1} * 2^{2k} * B_{2k} / (2 * (2k)!)@.
--
-- Satisfies the classical identity @zeta(2k) = q_k * pi^{2k}@.
--
-- /Partial:/ defined for @k >= 1@; throws on invalid @k@. Use
-- 'qkMaybe' for a total interface.
qk :: Int -> Rational
qk k = case qkMaybe k of
  Just q  -> q
  Nothing -> error "qk: argument must satisfy 1 <= k <= maxBound `div` 2"

-- | Total version of 'qk': returns 'Nothing' outside the legal domain.
qkMaybe :: Int -> Maybe Rational
qkMaybe k
  | k < 1                = Nothing
  | k > maxBound `div` 2 = Nothing
  | otherwise =
      let twoK :: Int
          twoK = 2 * k
          s :: Rational
          s = if odd k then 1 else -1
          twoToTwoK :: Rational
          twoToTwoK = fromInteger ((2 :: Integer) ^ twoK)
          bTwoK :: Rational
          bTwoK = bernoullis !! twoK
          twoKFact :: Rational
          twoKFact = fromInteger (factorial twoK)
      in Just (s * twoToTwoK * bTwoK / (2 * twoKFact))

-- | Independent third presentation of q_k.
--
-- Computes q_k via the Worpitzky / Akiyama–Tanigawa formula for the
-- 2k-th Bernoulli number,
--
--   @B_n = sum_{m=0}^{n} 1/(m+1)
--          * sum_{j=0}^{m} (-1)^j * C(m,j) * j^n@,
--
-- and then applies the Euler identity
-- @q_k = (-1)^{k+1} * 2^{2k} * B_{2k} / (2 * (2k)!)@.
--
-- The arithmetic path here does /not/ touch the @bernoullis@ stream
-- (which is built from the @sum (n+1 choose j) B_j = 0@ recurrence),
-- and uses an independent right-fold factorial 'factorialFold' rather
-- than the multiplicative @factorial@ helper used by 'qk' /
-- 'bernoullis'. Hence checking @qk k == qkRecurrence k@ exercises
-- both paths and would detect an error in either the canonical
-- Bernoulli stream, the canonical factorial, the Worpitzky
-- implementation, or the right-fold factorial.
qkRecurrence :: Int -> Rational
qkRecurrence k
  | k < 1                = error "qkRecurrence: argument must be >= 1"
  | k > maxBound `div` 2 = error "qkRecurrence: k too large"
  | otherwise =
      let twoK :: Int
          twoK = 2 * k
          s :: Rational
          s = if odd k then 1 else -1
          twoToTwoK :: Rational
          twoToTwoK = fromInteger ((2 :: Integer) ^ twoK)
          bTwoK :: Rational
          bTwoK = bernoulliWorpitzky twoK
          twoKFact :: Rational
          twoKFact = fromInteger (factorialFold twoK)
      in s * twoToTwoK * bTwoK / (2 * twoKFact)

-- | An independent factorial implementation by right-fold
-- multiplication. Different code path from 'factorial' (which uses
-- 'product' over a left-folded list); used to keep 'qkRecurrence'
-- denominator-disjoint from 'qk'. Verified by exhaustive comparison
-- on @[0..20]@ in the QuickCheck suite.
factorialFold :: Int -> Integer
factorialFold n
  | n < 0     = error "factorialFold: negative argument"
  | otherwise = foldr (\i acc -> fromIntegral i * acc) 1 [1 .. n]

-- | The n-th Bernoulli number computed by the Worpitzky / Akiyama-
-- Tanigawa formula (convention @B_1 = -1/2@):
--
--   @B_n = sum_{m=0}^{n} (1/(m+1))
--          * sum_{j=0}^{m} (-1)^j * C(m,j) * j^n@.
--
-- This is independent of the 'bernoullis' recurrence (which is the
-- Pascal-triangle convolution @sum_{j=0..n-1} C(n+1,j) B_j = 0@) and
-- of the 'factorial'-tied 'binom' helper: 'worpitzkyBinom' uses the
-- multiplicative product formula instead.
--
-- Verification: this reproduces @B_0 = 1@, @B_1 = -1/2@,
-- @B_2 = 1/6@, @B_4 = -1/30@, @B_6 = 1/42@, @B_8 = -1/30@,
-- @B_{10} = 5/66@, @B_{12} = -691/2730@.
bernoulliWorpitzky :: Int -> Rational
bernoulliWorpitzky n
  | n < 0     = error "bernoulliWorpitzky: negative index"
  | n == 0    = 1
  | otherwise =
      let outer :: Int -> Rational
          outer m =
            let inv :: Rational
                inv = 1 / fromIntegral (m + 1)
                inner :: Rational
                inner = sum
                  [ let signInner :: Rational
                        signInner = if even j then 1 else -1
                        c :: Rational
                        c = fromInteger (worpitzkyBinom m j)
                        jToN :: Rational
                        jToN = fromInteger ((fromIntegral j :: Integer) ^ n)
                    in signInner * c * jToN
                  | j <- [0 .. m]
                  ]
            in inv * inner
      in sum [ outer m | m <- [0 .. n] ]

-- | Binomial coefficient used inside 'bernoulliWorpitzky'. We compute
-- it via the multiplicative formula rather than @factorial m / ...@
-- to keep the path independent of the @factorial@ used in 'bernoullis'.
worpitzkyBinom :: Int -> Int -> Integer
worpitzkyBinom m j
  | j < 0 || j > m = 0
  | otherwise =
      let go :: Int -> Integer -> Integer
          go i acc
            | i > j     = acc
            | otherwise =
                go (i + 1)
                   ((acc * fromIntegral (m - i + 1)) `div` fromIntegral i)
      in go 1 1

-- | The infinite stream @(q_1, q_2, q_3, ...)@.
qStream :: [Rational]
qStream = map qk [1 ..]

-- | BBP series term contribution to pi at index n.
bbpTerm :: Int -> Double
bbpTerm n =
  let nd = fromIntegral n :: Double
  in (1 / 16 ** nd) *
       ( 4 / (8 * nd + 1)
       - 2 / (8 * nd + 4)
       - 1 / (8 * nd + 5)
       - 1 / (8 * nd + 6))

-- | BBP truncation of @pi@ to @n@ terms. /Partial:/ requires @n >= 1@.
bbpPi :: Int -> Double
bbpPi n
  | n < 1     = error "bbpPi: n must be >= 1"
  | otherwise = sum [ bbpTerm i | i <- [0 .. n - 1] ]

-- | Total wrapper for 'bbpPi'. Returns 'Nothing' for non-positive @n@
-- and for @n@ so large that the fold would overflow 'Int' bookkeeping.
bbpPiMaybe :: Int -> Maybe Double
bbpPiMaybe n
  | n < 1                = Nothing
  | n > maxBound `div` 2 = Nothing
  | otherwise            = Just (bbpPi n)

-- | @pi^{2k}@ via BBP truncation. Precision-limited above k ~ 50.
piPowerBBP :: Int -> Int -> Double
piPowerBBP k n = bbpPi n ** fromIntegral (2 * k)

-- | Presentation A: @zeta(2k) = q_k * pi^{2k}@,
-- with @pi@ supplied from a BBP truncation at @n@ terms.
zeta2kViaPiPower :: Int -> Int -> Double
zeta2kViaPiPower k n
  | k < 1     = error "zeta2kViaPiPower: k must be >= 1"
  | n < 1     = error "zeta2kViaPiPower: n must be >= 1"
  | otherwise = fromRational (qk k) * piPowerBBP k n

-- | Total wrapper for 'zeta2kViaPiPower'. Rejects non-positive @k@ or
-- @n@ and any @k@ so large that @2 * k@ would overflow 'Int', and
-- any @n@ so large the BBP fold would overflow.
zeta2kViaPiPowerMaybe :: Int -> Int -> Maybe Double
zeta2kViaPiPowerMaybe k n
  | k < 1                = Nothing
  | k > maxBound `div` 2 = Nothing
  | n < 1                = Nothing
  | n > maxBound `div` 2 = Nothing
  | otherwise            = Just (zeta2kViaPiPower k n)

-- | Presentation B: the truncated Dirichlet series @sum_{n=1}^N n^{-2k}@.
zeta2kViaPartialSum :: Int -> Int -> Double
zeta2kViaPartialSum k bigN
  | k < 1     = error "zeta2kViaPartialSum: k must be >= 1"
  | bigN < 1  = error "zeta2kViaPartialSum: bigN must be >= 1"
  | otherwise =
      let twoK = 2 * k
          go :: Int -> Double -> Double
          go !i !acc
            | i > bigN  = acc
            | otherwise = go (i + 1)
                             (acc + 1 / fromIntegral i ** fromIntegral twoK)
      in go 1 0.0

-- | Total wrapper for 'zeta2kViaPartialSum'. Rejects non-positive @k@
-- or @bigN@, any @k@ so large that @2 * k@ would overflow 'Int', and
-- any @bigN@ so large that the loop counter @i + 1@ would overflow.
zeta2kViaPartialSumMaybe :: Int -> Int -> Maybe Double
zeta2kViaPartialSumMaybe k bigN
  | k < 1                   = Nothing
  | k > maxBound `div` 2    = Nothing
  | bigN < 1                = Nothing
  | bigN > maxBound `div` 2 = Nothing
  | otherwise               = Just (zeta2kViaPartialSum k bigN)

-- | Presentation C (the genuine third presentation): zeta(2k)
-- evaluated via the alternative coefficient 'qkRecurrence'. Since
-- @qkRecurrence k == qk k@ as exact rationals, this gives the same
-- 'Double' as Presentation A whenever the rational rounding is the
-- same. Verifying the equality is a non-trivial three-way agreement.
zeta2kViaRecurrence :: Int -> Int -> Double
zeta2kViaRecurrence k n
  | k < 1     = error "zeta2kViaRecurrence: k must be >= 1"
  | n < 1     = error "zeta2kViaRecurrence: n must be >= 1"
  | otherwise = fromRational (qkRecurrence k) * piPowerBBP k n

-- | Difference between Presentations A and B; serves as the QuickCheck
-- error metric for Theorem 6.1 (numerical sanity check).
agreementError :: Int -> Int -> Int -> Double
agreementError k nBBP bigN =
  abs (zeta2kViaPiPower k nBBP - zeta2kViaPartialSum k bigN)
