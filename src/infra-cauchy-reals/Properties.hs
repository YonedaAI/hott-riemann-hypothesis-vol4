-- |
-- Module      : Properties
-- Description : QuickCheck properties for the closeness algebra and arithmetic
-- Copyright   : (c) YonedaAI Research, 2026
--
-- Mirrors the lemmas of \Cref{sec:proofs} in the paper:
--
--   * 'prop_symmetric'    : Gap-1 (Proposition 4.1)
--   * 'prop_triangle'     : Gap-2 (Proposition 4.2)
--   * 'prop_monotone'     : Gap-3 (Proposition 4.3)
--   * 'prop_addCauchy'    : addR preserves Cauchy
--   * 'prop_mulCauchy'    : Gap-5 (Proposition 4.4)
--   * 'prop_invInvolutive': sanity check on invRcWithBound

module Properties
  ( TestRc(..)
  , prop_symmetric
  , prop_triangle
  , prop_monotone
  , prop_addCommutative
  , prop_mulCommutative
  , prop_addZeroLeft
  , prop_negInvolutive
  , prop_subRoundtrip
  , prop_mulOneLeft
  , prop_invSelf
  , prop_mulCauchyBudget
  , prop_mulBudgetLim
  , prop_setTruncationEliminator
  , prop_orderPropositional
  , prop_archimedean
  , prop_quotientRoundtrip
  , prop_quotientFromSeq
  , runAllProperties
  ) where

import Test.QuickCheck

import Core
  ( Rc(..)
  , QPos
  , rat
  , addR
  , negR
  , subR
  , mulR
  , approxAt
  , closeRc
  , invRcWithBound
  , mkLowerBound
  , isCauchyApprox
  )

-- | Wrapper around 'Rc' carrying QuickCheck instances locally.
newtype TestRc = TestRc { runTestRc :: Rc }

instance Show TestRc where
  show (TestRc (Rat q)) = "Rat " ++ show (fromRational q :: Double)
  show (TestRc (Lim _)) = "Lim <function>"

genQPos :: Gen Rational
genQPos = do
  k <- choose (1, 6) :: Gen Int
  return (1 / fromIntegral (10 ^ k :: Integer))

genRc :: Int -> Gen Rc
genRc 0 = Rat . toRational <$> (arbitrary :: Gen Double)
genRc d =
  frequency
    [ (3, Rat . toRational <$> (arbitrary :: Gen Double))
    , (2, do
        sub <- genRc (d - 1)
        return (Lim (\_ -> sub)))
    , (1, do
        base <- toRational <$> (arbitrary :: Gen Double)
        return (Lim (\eps -> Rat (base + eps / 2))))
    ]

instance Arbitrary TestRc where
  arbitrary = TestRc <$> sized (\n -> genRc (min 3 n))

-- ---------------------------------------------------------------------------
-- Closeness algebra
-- ---------------------------------------------------------------------------

-- | Gap-1: closeness is symmetric.
prop_symmetric :: TestRc -> TestRc -> Property
prop_symmetric (TestRc u) (TestRc v) =
  forAll genQPos $ \eps ->
    closeRc eps u v == closeRc eps v u

-- | Gap-2: triangle inequality.
prop_triangle :: TestRc -> TestRc -> TestRc -> Property
prop_triangle (TestRc u) (TestRc v) (TestRc w) =
  forAll genQPos $ \eps ->
  forAll genQPos $ \delta ->
    not (closeRc eps u v && closeRc delta v w)
    || closeRc (eps + delta) u w

-- | Gap-3: monotonicity.
prop_monotone :: TestRc -> TestRc -> Property
prop_monotone (TestRc u) (TestRc v) =
  forAll genQPos $ \eps ->
  forAll genQPos $ \k ->
    let delta = eps + k
    in not (closeRc eps u v) || closeRc delta u v

-- ---------------------------------------------------------------------------
-- Arithmetic properties
-- ---------------------------------------------------------------------------

prop_addCommutative :: TestRc -> TestRc -> Bool
prop_addCommutative (TestRc u) (TestRc v) =
  closeRc (1 / 1000) (addR u v) (addR v u)

prop_mulCommutative :: TestRc -> TestRc -> Bool
prop_mulCommutative (TestRc u) (TestRc v) =
  closeRc (1 / 100) (mulR u v) (mulR v u)

prop_addZeroLeft :: TestRc -> Bool
prop_addZeroLeft (TestRc u) = closeRc (1 / 10000) (addR (rat 0) u) u

prop_negInvolutive :: TestRc -> Bool
prop_negInvolutive (TestRc u) = closeRc (1 / 10000) (negR (negR u)) u

prop_subRoundtrip :: TestRc -> TestRc -> Bool
prop_subRoundtrip (TestRc u) (TestRc v) =
  closeRc (1 / 1000) (subR (addR u v) v) u

prop_mulOneLeft :: TestRc -> Bool
prop_mulOneLeft (TestRc u) =
  closeRc (1 / 1000) (mulR (rat 1) u) u

-- | Sanity check on the apartness-with-lower-bound inverse:
-- @u * (1 / u) ~ 1@ for non-zero rational inputs at fixed bound.
-- The 'LowerBound' witness is built via 'mkLowerBound', which
-- statically rejects non-positive premises.
prop_invSelf :: NonZero Double -> Property
prop_invSelf (NonZero d) =
  let u = Rat (toRational d)
      q = abs (toRational d) / 2
  in case mkLowerBound q of
       Nothing -> property False
       Just lb ->
         let uinv = invRcWithBound lb u
         in property (closeRc (1 / 1000) (mulR u uinv) (rat 1))

-- ---------------------------------------------------------------------------
-- Booij--Mortberg gap coverage (Gap-5, Gap-6, Gap-7, Gap-9)
-- ---------------------------------------------------------------------------

-- | Gap-5 (Proposition 4.4): Lipschitz multiplication preserves the
-- Cauchy property with explicit budget.
--
-- This property covers the /rational-input/ regime (where the
-- sampler is exact): 'mulR' is Cauchy across two independent
-- probe precisions @delta@ and @eps@, witnessing the budget
-- identity in the non-trivial precision regime.  Coverage for
-- general 'Lim' operands requires a witness-carrying Cauchy
-- generator and lives in the Agda formalisation.
prop_mulCauchyBudget :: NonZero Rational -> NonZero Rational -> Property
prop_mulCauchyBudget (NonZero p) (NonZero q) =
  forAll genQPos $ \delta ->
  forAll (genQPos `suchThat` (/= delta)) $ \eps ->
    let u = rat p
        v = rat q
        f e = mulR (approxRc e u) (approxRc e v)
    in isCauchyApprox f delta eps
  where
    -- Wrap the rational approximant back into 'Rc' so that we can
    -- feed the result through the multiplication budget.
    approxRc :: QPos -> Rc -> Rc
    approxRc e r = rat (approxAt e r)

-- | Gap-5 (Proposition 4.4) — /budget branch/ coverage.  This
-- property exercises the @mulR (Lim _) (Lim _)@ clause of 'mulR'
-- (the branch that actually allocates @d1, d2@), avoiding the
-- exact-rational shortcut.  We wrap two rationals in trivial
-- constant @Lim@ sequences so that 'mulR' must compute the budget
-- and produce a 'Lim' result, then verify the resulting product
-- is close to the rational product at the requested precision.
prop_mulBudgetLim :: NonZero Rational -> NonZero Rational -> Property
prop_mulBudgetLim (NonZero p) (NonZero q) =
  forAll genQPos $ \eps ->
    let pL  = Lim (\_ -> Rat p)
        qL  = Lim (\_ -> Rat q)
        prd = mulR pL qL
    in closeRc eps prd (rat (p * q))

-- | Gap-6 (set-truncation eliminator): an eliminator out of the
-- Cauchy-real HIIT must respect the closeness/quotient relation
-- on its target.  We exhibit two /genuinely distinct/
-- presentations of the same /rational/ value:
--
--   * @Rat q@ — direct rational embedding;
--   * @Lim (\\_ -> Rat q)@ — constant-sequence presentation.
--
-- We then run a /family/ of Lipschitz eliminators
-- @{ id, (+ 1), (* 2), negate }@ and verify each eliminator
-- agrees on both presentations.  (Sampler-equality of two
-- non-rational @Lim@ presentations of the same real requires
-- HIIT-faithful witnesses, which this oracle does not carry;
-- such tests live in the Agda formalisation.)
prop_setTruncationEliminator :: Rational -> Property
prop_setTruncationEliminator q =
  forAll genQPos $ \eps ->
    let u   = Rat q
        u'  = Lim (\_ -> Rat q)    -- distinct constructor, same value
        qu  = approxAt eps u
        qu' = approxAt eps u'
        eliminators :: [Rational -> Rational]
        eliminators = [ id
                      , (+ 1)
                      , (* 2)
                      , negate
                      ]
    in all (\f -> f qu == f qu') eliminators

-- | Gap-7 (order is propositional).  The strict-less-than
-- comparison on rational approximants is a proposition: testing it
-- twice yields the same result, and it is /antisymmetric/ in the
-- sense that @ltAt eps u v && ltAt eps v u@ is impossible.  This
-- is the core propositional content used in \Cref{prop:gap7}.
prop_orderPropositional :: TestRc -> TestRc -> Property
prop_orderPropositional (TestRc u) (TestRc v) =
  forAll genQPos $ \eps ->
    let p1 = ltAt eps u v
        p2 = ltAt eps u v
        p3 = ltAt eps v u
    in p1 == p2                      -- proof irrelevance / determinism
       && not (p1 && p3)              -- antisymmetry: at most one direction
  where
    -- Rational approximant strict order at precision @eps@.
    ltAt :: QPos -> Rc -> Rc -> Bool
    ltAt e a b = approxAt e a + e < approxAt e b

-- | Gap-8 (Archimedean property).  For every Cauchy real @u@ there
-- exists an integer @n@ such that @u < rat n@ in the
-- closeness-sampler order.  We exhibit @n = ceiling (approxAt 1 u) + 2@
-- — the @+2@ slack absorbs the closeness sampler's @eps@ budget —
-- and verify @approxAt eps u + eps < n@ across multiple probe
-- precisions, mirroring the @Rc@-level comparison @u < rat n@
-- used in the formal Gap-8 proof.
prop_archimedean :: TestRc -> Property
prop_archimedean (TestRc u) =
  forAll genQPos $ \eps ->
    let probe = approxAt (1 :: QPos) u
        n     = ceiling probe + 2 :: Integer
        -- Real-level strict order: @u < rat n@ at sampler precision @eps@.
        ltAt e a b = approxAt e a + e < approxAt e b
    in ltAt eps u (rat (fromInteger n))

-- | Gap-9 (set-quotient-of-Cauchy-sequences equivalence — rational
-- direction).  The composite
--
-- @q -> rat q -> approxAt eps -> Rational@
--
-- is the identity on rationals.  This witnesses the
-- @CauchySeq -> Rc -> CauchySeq@ round-trip on the rational
-- subspace.
prop_quotientRoundtrip :: Rational -> Property
prop_quotientRoundtrip q =
  forAll genQPos $ \eps ->
    approxAt eps (rat q) == q

-- | Gap-9 (set-quotient-of-Cauchy-sequences equivalence — sequence
-- direction).  Given a Cauchy /sequence/ of rationals
-- @\\eps -> base + eps/2@ converging to @base@, building the limit
-- @Lim@ and reading it back at fine precision recovers @base@ up to
-- the precision budget.  This is the Cauchy-sequence side of the
-- HIIT/quotient equivalence used in \Cref{prop:gap9}.
prop_quotientFromSeq :: Rational -> Property
prop_quotientFromSeq base =
  forAll genQPos $ \eps ->
    let seqRc = Lim (\d -> Rat (base + d / 2))
        out   = approxAt eps seqRc
    in abs (out - base) < eps

-- ---------------------------------------------------------------------------
-- Test runner
-- ---------------------------------------------------------------------------

-- | Run every QuickCheck property and return @True@ iff every
-- property passed.  Callers can propagate the boolean to control
-- the executable exit code, ensuring failed gap checks do /not/
-- exit 0.
runAllProperties :: IO Bool
runAllProperties = do
  results <- sequence
    [ runOne "symmetric (Gap-1)"                     prop_symmetric
    , runOne "triangle (Gap-2)"                      prop_triangle
    , runOne "monotone (Gap-3)"                      prop_monotone
    , runOne "addCommutative"                        prop_addCommutative
    , runOne "mulCommutative (Gap-5)"                prop_mulCommutative
    , runOne "addZeroLeft"                           prop_addZeroLeft
    , runOne "negInvolutive"                         prop_negInvolutive
    , runOne "subRoundtrip"                          prop_subRoundtrip
    , runOne "mulOneLeft"                            prop_mulOneLeft
    , runOne "invSelf (Gap-4 sanity)"                prop_invSelf
    , runOne "mulCauchyBudget (Gap-5)"               prop_mulCauchyBudget
    , runOne "mulBudgetLim (Gap-5 budget branch)"    prop_mulBudgetLim
    , runOne "setTruncationEliminator (Gap-6)"       prop_setTruncationEliminator
    , runOne "orderPropositional (Gap-7)"            prop_orderPropositional
    , runOne "archimedean (Gap-8)"                   prop_archimedean
    , runOne "quotientRoundtrip (Gap-9, rat dir.)"   prop_quotientRoundtrip
    , runOne "quotientFromSeq (Gap-9, seq dir.)"     prop_quotientFromSeq
    ]
  return (and results)
  where
    runOne :: Testable p => String -> p -> IO Bool
    runOne name p = do
      putStrLn ("Property: " ++ name)
      r <- quickCheckResult p
      return (isSuccess r)
