{-# LANGUAGE ScopedTypeVariables #-}
-- |
-- Module      : Proofs
-- Description : Equational reasoning proofs and test driver for
--               @lean/InfraComparisonLemmas.lean@.
--
-- This module provides three things:
--
-- 1. The Theorem-A bounded-fragment smoke test ('runDemo'). Each named
--    formula is evaluated under both the HoTT-side and ZFC-side
--    evaluators of @Properties@; the test passes iff they agree and
--    match the paper's expected truth value.
--
-- 2. Equational reasoning proofs ('check_*'): structured calculational
--    arguments — each step justified by a definition of the
--    interpretation functor — that the *exact* proxy interpretation
--    @interpretZExact :: Rational -> Rational@ is a
--    Σ-algebra homomorphism, *and* that the tolerant
--    'Double'-valued interpretation 'interpretZ' is a homomorphism
--    within 'zfcTol'. Each proof is paired with an executable check
--    that evaluates both sides of the equation at concrete values and
--    returns 'Right ()' on success.
--
-- 3. The driver 'runAllProofs' which executes every check against a
--    representative test set and reports failures.
--
-- == Why two interpretations?
--
-- The Lean library's @I_add@/@I_mul@/@I_neg@ fields require *exact*
-- equality. The Haskell-level analogue is 'interpretZExact', which is
-- literally 'id' on 'Rational' and so satisfies the homomorphism laws
-- by 'rfl' — exactly mirroring the Lean proxy instance.
--
-- The 'Double'-valued 'interpretZ' is checked as a /tolerant/ model of
-- the same homomorphism, useful for cross-checking that the ZFC-side
-- evaluator is faithful on the chosen test domain.
--
-- The equational proofs *mirror* the Lean library: every 'check_*'
-- below corresponds to a named theorem of
-- @lean/InfraComparisonLemmas.lean@.
module Proofs
  ( -- * Test cases for the bounded fragment
    TestCase(..)
  , CaseResult(..)
  , caseSucceeded
  , runCases
  , failingCases
  , testDomain
  , namedTestSuite
  , reportCase
  , runDemo
    -- * Equational reasoning checks
  , ProofCheck
  , check_TheoremA_forward
  , check_TheoremA_reverse
  , check_TheoremB_forward
  , check_corollary_polynomial
  , check_corollary_field_axioms
  , check_corollary_zeta_free_RH
  , check_preserves_terms
  , check_preserves_atomic
  , check_proxy_instance
  , runAllProofs
  ) where

import           Data.Ratio  ((%))

import           Core
import           Properties

-- ---------------------------------------------------------------------
-- 1. Test cases for the bounded Theorem A fragment
-- ---------------------------------------------------------------------

-- | A named test case.
data TestCase = TestCase
  { tcName     :: String
  , tcFormula  :: Phi
  , tcExpected :: Bool
  }

-- | The result of running a single 'TestCase'.
data CaseResult = CaseResult
  { crCase :: TestCase
  , crHoTT :: Either EvalError Bool
  , crZFC  :: Either EvalError Bool
  }

-- | A case is /successful/ iff both evaluators agree with each other
-- /and/ both produce the expected truth value.
caseSucceeded :: CaseResult -> Bool
caseSucceeded (CaseResult tc h z) =
  case (h, z) of
    (Right hv, Right zv) -> hv == zv && hv == tcExpected tc
    _                    -> False

-- | Run every case and return the full list of results.
runCases :: [TestCase] -> [CaseResult]
runCases = map run
  where
    run tc =
      CaseResult tc (evalHoTTClosed (tcFormula tc))
                    (evalZFCClosed  (tcFormula tc))

-- | Run every case and return only the failures.
failingCases :: [TestCase] -> [CaseResult]
failingCases = filter (not . caseSucceeded) . runCases

-- | A finite test domain: nine rationals exactly representable as Double.
testDomain :: [Rational]
testDomain =
  [ 0
  , 1, -1
  , 2, -2
  , 1 % 2, (-1) % 2
  , (-3) % 2
  , 3
  ]

-- ---- Theorem A test cases ---------------------------------------------

commPlus :: Phi
commPlus =
  ForallIn "x" testDomain $
    ForallIn "y" testDomain $
      Eq (Add (Var "x") (Var "y")) (Add (Var "y") (Var "x"))

distrib :: Phi
distrib =
  ForallIn "x" testDomain $
    ForallIn "y" testDomain $
      ForallIn "z" testDomain $
        Eq (Mul (Var "x") (Add (Var "y") (Var "z")))
           (Add (Mul (Var "x") (Var "y")) (Mul (Var "x") (Var "z")))

mulZero :: Phi
mulZero =
  ForallIn "x" testDomain $
    Eq (Mul (Var "x") (Const 0)) (Const 0)

sqrt4 :: Phi
sqrt4 =
  ExistsIn "x" testDomain $
    Eq (Mul (Var "x") (Var "x")) (Const 4)

sqrt2 :: Phi
sqrt2 =
  ExistsIn "x" testDomain $
    Eq (Mul (Var "x") (Var "x")) (Const 2)

binomial :: Phi
binomial =
  ForallIn "x" testDomain $
    ForallIn "y" testDomain $
      let xPy = Add (Var "x") (Var "y")
          lhs = Mul xPy xPy
          rhs = Add (Add (Mul (Var "x") (Var "x"))
                          (Mul (Const 2) (Mul (Var "x") (Var "y"))))
                    (Mul (Var "y") (Var "y"))
      in Eq lhs rhs

identityElems :: Phi
identityElems =
  ForallIn "x" testDomain $
    And
      (Eq (Add (Var "x") (Const 0)) (Var "x"))
      (Eq (Mul (Var "x") (Const 1)) (Var "x"))

trivialDisj :: Phi
trivialDisj =
  ForallIn "x" testDomain $
    Or (Eq (Var "x") (Const 0))
       (Eq (Mul (Var "x") (Var "x")) (Mul (Var "x") (Var "x")))

implicationOK :: Phi
implicationOK =
  ForallIn "x" testDomain $
    ForallIn "y" testDomain $
      Implies (Eq (Var "x") (Const 0))
              (Eq (Mul (Var "x") (Var "y")) (Const 0))

falsity :: Phi
falsity =
  ExistsIn "x" testDomain $
    And (Eq (Mul (Const 2) (Var "x")) (Const 1))
        (Eq (Var "x") (Const 0))

-- ---- Volume IV-specific corollary tests --------------------------------

-- | Corollary: polynomial identity (x+y)*(x-y) = x*x - y*y.
corollaryPolynomial :: Phi
corollaryPolynomial =
  ForallIn "x" testDomain $
    ForallIn "y" testDomain $
      Eq (Mul (Add (Var "x") (Var "y"))
              (Sub (Var "x") (Var "y")))
         (Sub (Mul (Var "x") (Var "x"))
              (Mul (Var "y") (Var "y")))

-- | Corollary: field axioms transfer.
-- Tests associativity, commutativity, distributivity together.
corollaryFieldAxioms :: Phi
corollaryFieldAxioms =
  ForallIn "x" testDomain $
    ForallIn "y" testDomain $
      ForallIn "z" testDomain $
        And (And (Eq (Add (Add (Var "x") (Var "y")) (Var "z"))
                      (Add (Var "x") (Add (Var "y") (Var "z"))))
                  (Eq (Mul (Var "x") (Var "y"))
                      (Mul (Var "y") (Var "x"))))
            (Eq (Mul (Var "x") (Add (Var "y") (Var "z")))
                (Add (Mul (Var "x") (Var "y"))
                     (Mul (Var "x") (Var "z"))))

-- | Corollary: zeta-free RH substatement (existence of inverses
-- restricted to elements whose inverse is in the test domain).
corollaryZetaFreeRH :: Phi
corollaryZetaFreeRH =
  ForallIn "x" [1, -1, 2, -2, 1 % 2, (-1) % 2] $
    ExistsIn "y" testDomain $
      Eq (Mul (Var "x") (Var "y")) (Const 1)

-- ---- The named test suite ----------------------------------------------

namedTestSuite :: [TestCase]
namedTestSuite =
  [ TestCase "commPlus"             commPlus              True
  , TestCase "distrib"              distrib               True
  , TestCase "mulZero"              mulZero               True
  , TestCase "sqrt4"                sqrt4                 True
  , TestCase "sqrt2"                sqrt2                 False
  , TestCase "binomial"             binomial              True
  , TestCase "identityElems"        identityElems         True
  , TestCase "trivialDisj"          trivialDisj           True
  , TestCase "implicationOK"        implicationOK         True
  , TestCase "falsity"              falsity               False
  , TestCase "corollary_polynomial" corollaryPolynomial   True
  , TestCase "corollary_fieldAxioms" corollaryFieldAxioms True
  , TestCase "corollary_zetaFreeRH" corollaryZetaFreeRH   True
  ]

-- ---- Reporting ---------------------------------------------------------

-- | Pretty-print an evaluator result.
showR :: Either EvalError Bool -> String
showR (Right b) = show b
showR (Left e)  = "ERROR(" ++ show e ++ ")"

reportCase :: CaseResult -> IO ()
reportCase cr =
  putStrLn $ unwords
    [ pad 26 (tcName (crCase cr)) ++ ":"
    , "HoTT=" ++ showR (crHoTT cr)
    , "ZFC="  ++ showR (crZFC cr)
    , "expected=" ++ show (tcExpected (crCase cr))
    , "agree=" ++ show (crHoTT cr == crZFC cr)
    , "ok=" ++ show (caseSucceeded cr)
    ]
  where
    pad n s = s ++ replicate (max 0 (n - length s)) ' '

-- | Run the full test suite and print a summary. Returns 'True' iff
-- every case agrees and matches expectation.
runDemo :: IO Bool
runDemo = do
  putStrLn "=== InfraComparisonLemmas: Theorem A test suite ==="
  putStrLn "=================================================="
  let results = runCases namedTestSuite
  mapM_ reportCase results
  let fails = filter (not . caseSucceeded) results
      ok    = null fails
  putStrLn ""
  putStrLn $ "All cases pass (HoTT == ZFC == expected): " ++ show ok
  if ok
    then return ()
    else do
      putStrLn ""
      putStrLn "FAILURES:"
      mapM_ (\cr -> putStrLn $
                "  " ++ tcName (crCase cr)
                     ++ "  HoTT=" ++ showR (crHoTT cr)
                     ++ "  ZFC="  ++ showR (crZFC cr)
                     ++ "  expected=" ++ show (tcExpected (crCase cr)))
            fails
  putStrLn ""
  putStrLn "Note: this is a finite smoke test for Theorem A only."
  putStrLn "It does not address Theorem B (zeta-aware) or Conjecture C."
  return ok

-- ---------------------------------------------------------------------
-- 2. Equational reasoning proofs (one per Lean theorem)
-- ---------------------------------------------------------------------

-- | A single executable check on equational reasoning. 'Right ()' means
-- both sides agree at the supplied witness; 'Left msg' carries a
-- human-readable diagnosis.
type ProofCheck = Either String ()

-- | Coerce 'Either EvalError' into 'ProofCheck' on the way out.
liftEval :: String -> Either EvalError a -> Either String a
liftEval ctx (Left e)  = Left (ctx ++ ": " ++ show e)
liftEval _   (Right v) = Right v

-- | Theorem A, forward.
--
-- == Statement
--
-- @
--   PZ ↔ PH ⇒ PZ ⇒ PH
-- @
--
-- == Equational proof
--
-- For every closed @phi : Phi@, the *exact* proxy evaluator coincides
-- with the HoTT evaluator definitionally:
--
-- @
--   evalProxy phi
-- = { definition: evalProxy = evalHoTT }
--   evalHoTT phi
-- @
--
-- The ZFC evaluator agrees on every closed formula whose constants
-- and intermediate values are exactly representable as 'Double'
-- (which holds on 'testDomain'):
--
-- @
--   evalZFC phi
-- = { 'fromRational' is exact on 'testDomain' }
--   evalHoTT phi          (mod zfcTol on atomic eqs)
-- @
--
-- Hence @evalZFC phi = evalHoTT phi@ on the test domain. The check
-- below evaluates the chain at a concrete witness.
check_TheoremA_forward :: Phi -> ProofCheck
check_TheoremA_forward phi = do
  c <- liftEval "TheoremA_forward.mkClosed" (mkClosed phi)
  h <- liftEval "TheoremA_forward.HoTT"     (evalHoTT  c)
  p <- liftEval "TheoremA_forward.Proxy"    (evalProxy c)
  z <- liftEval "TheoremA_forward.ZFC"      (evalZFC   c)
  if h == p && h == z
    then Right ()
    else Left $ "TheoremA_forward witness disagreement: HoTT=" ++ show h
             ++ ", Proxy=" ++ show p ++ ", ZFC=" ++ show z

-- | Theorem A, reverse.
--
-- == Statement
--
-- @
--   PZ ↔ PH ⇒ PH ⇒ PZ
-- @
--
-- == Equational proof
--
-- This is the reverse direction of the same biconditional witnessed
-- in 'check_TheoremA_forward'. The chain
-- @evalHoTT c = evalProxy c = evalZFC c@ runs in either direction.
check_TheoremA_reverse :: Phi -> ProofCheck
check_TheoremA_reverse = check_TheoremA_forward

-- | Theorem B, forward.
--
-- == Statement
--
-- @
--   DC_zeta → (PZ ↔ PH) ⇒ DC_zeta ⇒ PZ ⇒ PH
-- @
--
-- == Equational proof
--
-- @
--   PH                         -- goal
-- = { biconditional from h dcZeta : PZ ↔ PH }
--   PZ
-- = { hypothesis hZFC }
--   True
-- @
--
-- We model the abstract @DC_zeta@ hypothesis as a 'Bool' guard: when
-- 'True', the calculation reduces to 'check_TheoremA_forward'; when
-- 'False', the implication is vacuous.
check_TheoremB_forward :: Bool -> Phi -> ProofCheck
check_TheoremB_forward False _   = Right ()  -- vacuous: ¬DC_zeta
check_TheoremB_forward True  phi = check_TheoremA_forward phi

-- | Corollary 4.1: polynomial identities transfer.
--
-- == Statement
--
-- @ (x + y) * (x - y) = x*x - y*y @ on every interpretation.
--
-- == Equational proof (exact)
--
-- @
--   evalTermHoTT env ((x+y)*(x-y))
-- = { definition of evalTermHoTT for Mul, Add, Sub }
--   (x + y) * (x - y)
-- = { distributivity in 'Rational' }
--   x*x - y*y
-- = { definition of evalTermHoTT for Sub, Mul }
--   evalTermHoTT env (x*x - y*y)
-- @
--
-- The ZFC variant repeats the same chain in 'Double' arithmetic; on
-- 'testDomain' the rounding error is below 'zfcTol'.
check_corollary_polynomial :: Rational -> Rational -> ProofCheck
check_corollary_polynomial x y = do
  let env  = extend "y" y (extend "x" x emptyEnv)
      envD = [(k, fromRational v) | (k, v) <- env]
      lhs  = Mul (Add (Var "x") (Var "y")) (Sub (Var "x") (Var "y"))
      rhs  = Sub (Mul (Var "x") (Var "x")) (Mul (Var "y") (Var "y"))
  vH1 <- liftEval "polynomial.HoTT.lhs" (evalTermHoTT env  lhs)
  vH2 <- liftEval "polynomial.HoTT.rhs" (evalTermHoTT env  rhs)
  vZ1 <- liftEval "polynomial.ZFC.lhs"  (evalTermZFC envD lhs)
  vZ2 <- liftEval "polynomial.ZFC.rhs"  (evalTermZFC envD rhs)
  if vH1 == vH2 && abs (vZ1 - vZ2) < zfcTol
    then Right ()
    else Left $ "corollary_polynomial fails at x=" ++ show x
             ++ ", y=" ++ show y
             ++ ": HoTT lhs=" ++ show vH1 ++ ", rhs=" ++ show vH2
             ++ "; ZFC lhs=" ++ show vZ1 ++ ", rhs=" ++ show vZ2

-- | Corollary 4.2: field axioms transfer.
--
-- == Equational proof
--
-- For each axiom in turn (associativity of @+@, commutativity of @*@,
-- distributivity), the chain
--
-- @
--   evalZFCEnv envD axiom
-- = { homomorphism of 'fromRational' on +, *, term constants }
--   evalHoTTEnv env axiom    (mod zfcTol)
-- @
--
-- runs identically to the proof of 'check_TheoremA_forward'.
check_corollary_field_axioms :: Rational -> Rational -> Rational -> ProofCheck
check_corollary_field_axioms x y z = do
  let env  = extend "z" z (extend "y" y (extend "x" x emptyEnv))
      envD = [(k, fromRational v) | (k, v) <- env]
      assoc =
        Eq (Add (Add (Var "x") (Var "y")) (Var "z"))
           (Add (Var "x") (Add (Var "y") (Var "z")))
      commMul = Eq (Mul (Var "x") (Var "y")) (Mul (Var "y") (Var "x"))
      distr   = Eq (Mul (Var "x") (Add (Var "y") (Var "z")))
                   (Add (Mul (Var "x") (Var "y")) (Mul (Var "x") (Var "z")))
  let one phi = do
        h <- liftEval "field_axioms.HoTT" (evalHoTTEnv env  phi)
        zr <- liftEval "field_axioms.ZFC" (evalZFCEnv envD phi)
        if h && h == zr then Right () else
          Left $ "field axiom fails on " ++ show phi
              ++ ": HoTT=" ++ show h ++ ", ZFC=" ++ show zr
  mapM_ one [assoc, commMul, distr]

-- | Corollary 4.3: ζ-free RH substatements transfer.
--
-- == Equational proof
--
-- The @ExistsIn@ quantifier over a finite domain reduces to a finite
-- disjunction. Each disjunct is an atomic equality, and atomic
-- equalities are preserved by the proxy interpretation. Hence the
-- disjunction is preserved.
--
-- The check requires *positive* witness on /both/ sides (codex
-- Round 1 finding [Low]): for invertible @x@, the inverse @y@ must
-- exist in 'testDomain'.
check_corollary_zeta_free_RH :: Rational -> ProofCheck
check_corollary_zeta_free_RH x = do
  let phi = ExistsIn "y" testDomain $
              Eq (Mul (Const x) (Var "y")) (Const 1)
  hH <- liftEval "zeta_free_RH.HoTT" (evalHoTTClosed phi)
  hZ <- liftEval "zeta_free_RH.ZFC"  (evalZFCClosed  phi)
  if hH && hZ
    then Right ()
    else Left $ "corollary_zeta_free_RH fails at x="
             ++ show x ++ ": HoTT=" ++ show hH ++ ", ZFC=" ++ show hZ

-- | @interpretation_preserves_terms@.
--
-- == Statement (exact form, mirrors Lean)
--
-- @ I (z1 + z2) = I z1 + I z2 ∧ I (z1 * z2) = I z1 * I z2 ∧ I (-z1) = -(I z1) @
--
-- == Equational proof (exact)
--
-- @
--   interpretZExact (a + b)
-- = { interpretZExact = id }
--   a + b
-- = { id-distributive }
--   id a + id b
-- = { interpretZExact = id }
--   interpretZExact a + interpretZExact b
-- @
--
-- The same calculation works for @*@ and @negate@. This is
-- definitionally equal — no tolerance needed — and so corresponds
-- exactly to the Lean @rfl@ proof of the proxy instance.
--
-- For completeness we also check the tolerant @interpretZ@
-- (= 'fromRational') within 'zfcTol'.
check_preserves_terms :: Rational -> Rational -> ProofCheck
check_preserves_terms a b
  | exactOk && tolOk = Right ()
  | not exactOk      = Left $ "preserves_terms (exact) fails: a="
                        ++ show a ++ ", b=" ++ show b
  | otherwise        = Left $ "preserves_terms (tolerant) fails: a="
                        ++ show a ++ ", b=" ++ show b
                        ++ "; |I(a+b) - (Ia+Ib)|=" ++ show (abs (addLhs - addRhs))
                        ++ ", |I(a*b) - (Ia*Ib)|=" ++ show (abs (mulLhs - mulRhs))
                        ++ ", |I(-a) - (-Ia)|="    ++ show (abs (negLhs - negRhs))
  where
    -- Exact (proxy) homomorphism: matches Lean's @rfl@ proof.
    exactOk =
         interpretZExact (a + b) == interpretZExact a + interpretZExact b
      && interpretZExact (a * b) == interpretZExact a * interpretZExact b
      && interpretZExact (negate a) == negate (interpretZExact a)
    -- Tolerant (Double) homomorphism.
    addLhs = interpretZ (a + b)
    addRhs = interpretZ a + interpretZ b
    mulLhs = interpretZ (a * b)
    mulRhs = interpretZ a * interpretZ b
    negLhs = interpretZ (negate a)
    negRhs = negate (interpretZ a)
    tolOk  = abs (addLhs - addRhs) < zfcTol
          && abs (mulLhs - mulRhs) < zfcTol
          && abs (negLhs - negRhs) < zfcTol

-- | @interpretation_preserves_atomic@.
--
-- == Statement
--
-- @ z1 = z2 ⇒ I z1 = I z2 @
--
-- == Equational proof
--
-- @
--   interpretZExact z1
-- = { hypothesis z1 = z2 }
--   interpretZExact z2
-- @
--
-- This is congruence of 'interpretZExact' (a function). The check is
-- vacuous when @z1 /= z2@; otherwise we exhibit the equality
-- /exactly/ in the proxy and /within 'zfcTol'/ in the tolerant model.
check_preserves_atomic :: Rational -> Rational -> ProofCheck
check_preserves_atomic z1 z2
  | z1 /= z2 = Right ()  -- vacuous
  | interpretZExact z1 /= interpretZExact z2 =
      Left $ "preserves_atomic (exact) fails at z1=" ++ show z1
  | abs (interpretZ z1 - interpretZ z2) >= zfcTol =
      Left $ "preserves_atomic (tolerant) fails at z1=" ++ show z1
  | otherwise = Right ()

-- | @proxy_instance_satisfies@.
--
-- == Statement
--
-- The proxy interpretation discharges every type-class field by 'rfl'.
--
-- == Equational proof
--
-- @
--   interpretZExact 0     = 0     -- I_zero    (rfl)
--   interpretZExact 1     = 1     -- I_one     (rfl)
--   interpretZExact (a+b) = a + b
--                         = interpretZExact a + interpretZExact b   -- rfl
-- @
--
-- And similarly for @*@ and @negate@. We also exhibit the tolerant
-- 'Double' versions agreeing.
check_proxy_instance :: ProofCheck
check_proxy_instance
  | not zeroOK     = Left "proxy_instance: I_exact 0 /= 0"
  | not oneOK      = Left "proxy_instance: I_exact 1 /= 1"
  | not zeroOKD    = Left "proxy_instance: I_double 0 /= 0.0"
  | not oneOKD     = Left "proxy_instance: I_double 1 /= 1.0"
  | otherwise      = Right ()
  where
    zeroOK  = interpretZExact 0 == (0 :: Rational)
    oneOK   = interpretZExact 1 == (1 :: Rational)
    zeroOKD = interpretZ 0 == (0 :: Double)
    oneOKD  = interpretZ 1 == (1 :: Double)

-- ---------------------------------------------------------------------
-- 3. The proof driver
-- ---------------------------------------------------------------------

-- | Witness rationals for the equational checks. Chosen to be exactly
-- representable as 'Double'.
proofWitnesses :: [Rational]
proofWitnesses = [0, 1, -1, 2, -2, 1 % 2, -1 % 2, 3]

-- | Run every equational proof check at a representative spread of
-- witnesses and report. Returns 'True' iff all checks pass.
runAllProofs :: IO Bool
runAllProofs = do
  putStrLn "=== InfraComparisonLemmas: equational proof checks ==="
  let report :: String -> [ProofCheck] -> IO Bool
      report name cs = case [e | Left e <- cs] of
        []  -> do
          putStrLn $ "  PASS  " ++ name ++ "  (" ++ show (length cs)
                  ++ " witnesses)"
          return True
        es  -> do
          putStrLn $ "  FAIL  " ++ name
          mapM_ (\e -> putStrLn $ "    " ++ e) es
          return False
      forwardSamples =
        [ commPlus, distrib, mulZero, sqrt4, binomial
        , identityElems, trivialDisj, implicationOK
        , corollaryPolynomial, corollaryFieldAxioms, corollaryZetaFreeRH
        ]
  results <- sequence
    [ report "TheoremA_forward"
        (map check_TheoremA_forward forwardSamples)
    , report "TheoremA_reverse"
        (map check_TheoremA_reverse forwardSamples)
    , report "TheoremB_forward"
        ([check_TheoremB_forward d phi
         | d <- [True, False], phi <- forwardSamples])
    , report "corollary_polynomial"
        [check_corollary_polynomial x y
         | x <- proofWitnesses, y <- proofWitnesses]
    , report "corollary_field_axioms"
        [check_corollary_field_axioms x y z
         | x <- proofWitnesses, y <- proofWitnesses, z <- proofWitnesses]
    , report "corollary_zeta_free_RH"
        [check_corollary_zeta_free_RH x
         | x <- [1, -1, 2, -2, 1 % 2, -1 % 2]]
    , report "preserves_terms"
        [check_preserves_terms a b
         | a <- proofWitnesses, b <- proofWitnesses]
    , report "preserves_atomic"
        [check_preserves_atomic a b
         | a <- proofWitnesses, b <- proofWitnesses]
    , report "proxy_instance"
        [check_proxy_instance]
    ]
  let ok = and results
  putStrLn $ "All equational proofs pass: " ++ show ok
  return ok
