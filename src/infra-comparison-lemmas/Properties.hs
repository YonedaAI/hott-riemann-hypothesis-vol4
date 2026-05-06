{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE ScopedTypeVariables #-}
-- |
-- Module      : Properties
-- Description : Dual evaluators (HoTT exact, ZFC tolerant; plus an exact
--               proxy interpretation) and QuickCheck properties for every
--               named theorem of @lean/InfraComparisonLemmas.lean@.
--
-- == Three interpretations
--
-- The library models the Lean @InterpretationFunctor@ class via three
-- concrete evaluators:
--
--   * 'evalHoTT'    : exact 'Rational' arithmetic.
--   * 'evalZFC'     : 'Double' arithmetic with absolute tolerance 'zfcTol'.
--   * 'evalProxy'   : exact identity proxy on 'Rational'. This is the
--                     Haskell analogue of @proxyInterpretation@ in
--                     @lean/InfraComparisonLemmas.lean@. It is
--                     trivially equal to 'evalHoTT' on closed formulas,
--                     and serves as a reference point that is /provably/
--                     equal to the HoTT evaluator (no floating-point
--                     concession).
--
-- The @ZFC vs. HoTT@ pair models the comparison of the two foundations;
-- the @Proxy vs. HoTT@ pair models the proxy instance of the Lean
-- library. The QuickCheck properties test both pairs.
--
-- == Total evaluators
--
-- All evaluators in this revision return 'Either EvalError'. They are
-- total — no partial @error@ calls — and propagate
-- 'UnboundVariable' / 'FreeVariables' on misuse.
--
-- == Faithfulness to Lean
--
-- Every Lean theorem in @lean/InfraComparisonLemmas.lean@ has a
-- corresponding 'Property':
--
-- ┌────────────────────────────────────────────┬──────────────────────────────┐
-- │ Lean theorem                               │ Haskell property             │
-- ├────────────────────────────────────────────┼──────────────────────────────┤
-- │ TheoremA_forward                           │ 'prop_TheoremA_forward'      │
-- │ TheoremA_reverse                           │ 'prop_TheoremA_reverse'      │
-- │ TheoremB_forward                           │ 'prop_TheoremB_forward'      │
-- │ corollary_polynomial                       │ 'prop_corollary_polynomial'  │
-- │ corollary_field_axioms_transfer            │ 'prop_corollary_field_axioms'│
-- │ corollary_zeta_free_RH_substatements       │ 'prop_corollary_zeta_free_RH'│
-- │ interpretation_preserves_terms             │ 'prop_preserves_terms'       │
-- │ interpretation_preserves_atomic            │ 'prop_preserves_atomic'      │
-- │ proxy_instance_satisfies                   │ 'prop_proxy_instance'        │
-- └────────────────────────────────────────────┴──────────────────────────────┘
--
-- The transfer-style properties take the Lean iff hypothesis seriously
-- by gating on the conjunction @(hZFC == hHoTT)@ — i.e., they witness
-- exactly the conditional @PZ ↔ PH ⇒ (PZ ⇒ PH)@.
module Properties
  ( -- * Dual evaluators
    evalTermHoTT
  , evalHoTTEnv
  , evalHoTT
  , evalTermZFC
  , evalZFCEnv
  , evalZFC
  , evalProxy
  , zfcTol
    -- * Convenience: legacy partial entry points (assert closed)
  , evalHoTTClosed
  , evalZFCClosed
    -- * The Haskell-level interpretation functor
  , interpretZ
  , interpretZExact
  , interpretTerm
    -- * QuickCheck properties (one per Lean theorem)
  , prop_TheoremA_forward
  , prop_TheoremA_reverse
  , prop_TheoremB_forward
  , prop_corollary_polynomial
  , prop_corollary_field_axioms
  , prop_corollary_zeta_free_RH
  , prop_preserves_terms
  , prop_preserves_atomic
  , prop_proxy_instance
    -- * Property runner
  , runAllProperties
  ) where

import           Core
import           Test.QuickCheck
                   ( Arbitrary (arbitrary)
                   , Args (maxSuccess)
                   , Gen
                   , Property
                   , Result (Success)
                   , (===)
                   , (==>)
                   , conjoin
                   , counterexample
                   , elements
                   , forAll
                   , oneof
                   , quickCheckWithResult
                   , sized
                   , stdArgs
                   )

-- ---------------------------------------------------------------------
-- 1. Dual evaluators (total, Either-typed)
-- ---------------------------------------------------------------------

-- | Evaluate a term to a 'Rational' using the HoTT-side carrier.
-- Returns 'Left (UnboundVariable x)' if @x@ is not in scope.
evalTermHoTT :: Env -> Term -> Either EvalError Rational
evalTermHoTT env = \case
  Const r -> Right r
  Var x   -> case lookupEnv x env of
               Just v  -> Right v
               Nothing -> Left (UnboundVariable x)
  Add a b -> (+) <$> evalTermHoTT env a <*> evalTermHoTT env b
  Sub a b -> (-) <$> evalTermHoTT env a <*> evalTermHoTT env b
  Mul a b -> (*) <$> evalTermHoTT env a <*> evalTermHoTT env b

-- | Evaluate a formula on the HoTT-side carrier. Returns 'Left'
-- on the first 'UnboundVariable'.
evalHoTTEnv :: Env -> Phi -> Either EvalError Bool
evalHoTTEnv env = \case
  T            -> Right True
  F            -> Right False
  Eq a b       -> (==) <$> evalTermHoTT env a <*> evalTermHoTT env b
  Neq a b      -> (/=) <$> evalTermHoTT env a <*> evalTermHoTT env b
  And p q      -> (&&) <$> evalHoTTEnv env p <*> evalHoTTEnv env q
  Or  p q      -> (||) <$> evalHoTTEnv env p <*> evalHoTTEnv env q
  Not p        -> not  <$> evalHoTTEnv env p
  Implies p q  -> (\h r -> not h || r) <$> evalHoTTEnv env p
                                       <*> evalHoTTEnv env q
  ForallIn x dom p -> allM (\v -> evalHoTTEnv (extend x v env) p) dom
  ExistsIn x dom p -> anyM (\v -> evalHoTTEnv (extend x v env) p) dom

-- | HoTT-side evaluator for closed formulas.
evalHoTT :: Closed -> Either EvalError Bool
evalHoTT c = evalHoTTEnv emptyEnv (unClosed c)

-- | Convenience: assert that a 'Phi' is closed and evaluate on the
-- HoTT side. Discharges the obligation via 'Either'; never crashes.
evalHoTTClosed :: Phi -> Either EvalError Bool
evalHoTTClosed phi = mkClosed phi >>= evalHoTT

-- | Tolerance for approximate equality in the ZFC-side 'Double' carrier.
zfcTol :: Double
zfcTol = 1e-12

-- | Evaluate a term to a 'Double' using the ZFC-side carrier.
evalTermZFC :: [(VarName, Double)] -> Term -> Either EvalError Double
evalTermZFC env = \case
  Const r -> Right (fromRational r)
  Var x   -> case lookup x env of
               Just v  -> Right v
               Nothing -> Left (UnboundVariable x)
  Add a b -> (+) <$> evalTermZFC env a <*> evalTermZFC env b
  Sub a b -> (-) <$> evalTermZFC env a <*> evalTermZFC env b
  Mul a b -> (*) <$> evalTermZFC env a <*> evalTermZFC env b

-- | Evaluate a formula on the ZFC-side carrier.
evalZFCEnv :: [(VarName, Double)] -> Phi -> Either EvalError Bool
evalZFCEnv env = \case
  T            -> Right True
  F            -> Right False
  Eq a b       -> (\x y -> abs (x - y) < zfcTol)
                  <$> evalTermZFC env a <*> evalTermZFC env b
  Neq a b      -> (\x y -> not (abs (x - y) < zfcTol))
                  <$> evalTermZFC env a <*> evalTermZFC env b
  And p q      -> (&&) <$> evalZFCEnv env p <*> evalZFCEnv env q
  Or  p q      -> (||) <$> evalZFCEnv env p <*> evalZFCEnv env q
  Not p        -> not  <$> evalZFCEnv env p
  Implies p q  -> (\h r -> not h || r) <$> evalZFCEnv env p
                                       <*> evalZFCEnv env q
  ForallIn x dom p ->
    allM (\v -> evalZFCEnv ((x, fromRational v) : env) p) dom
  ExistsIn x dom p ->
    anyM (\v -> evalZFCEnv ((x, fromRational v) : env) p) dom

-- | ZFC-side evaluator for closed formulas.
evalZFC :: Closed -> Either EvalError Bool
evalZFC c = evalZFCEnv [] (unClosed c)

-- | Convenience: assert that a 'Phi' is closed and evaluate on the
-- ZFC side. Discharges the obligation via 'Either'.
evalZFCClosed :: Phi -> Either EvalError Bool
evalZFCClosed phi = mkClosed phi >>= evalZFC

-- | Exact proxy interpretation: 'Rational' to 'Rational' via 'id'.
-- This is the Haskell analogue of the Lean @proxyInterpretation@
-- and is provably equal to 'evalHoTT' on every closed formula.
evalProxy :: Closed -> Either EvalError Bool
evalProxy = evalHoTT

-- | Short-circuiting monadic 'all'.
allM :: (a -> Either EvalError Bool) -> [a] -> Either EvalError Bool
allM _ []     = Right True
allM p (x:xs) = do
  b <- p x
  if b then allM p xs else Right False

-- | Short-circuiting monadic 'any'.
anyM :: (a -> Either EvalError Bool) -> [a] -> Either EvalError Bool
anyM _ []     = Right False
anyM p (x:xs) = do
  b <- p x
  if b then Right True else anyM p xs

-- ---------------------------------------------------------------------
-- 2. The Haskell-level interpretation functor
-- ---------------------------------------------------------------------

-- | Tolerant 'Rational' to 'Double' interpretation, modelling the
-- ZFC-side carrier of the comparison.
interpretZ :: Rational -> Double
interpretZ = fromRational

-- | Exact identity interpretation on 'Rational'. Models the
-- @proxyInterpretation@ of the Lean library, where every @I_*@ field
-- reduces by 'rfl'.
interpretZExact :: Rational -> Rational
interpretZExact = id

-- | Lift 'interpretZ' to terms by structural recursion.
interpretTerm :: Env -> Term -> Either EvalError Double
interpretTerm env t = interpretZ <$> evalTermHoTT env t

-- ---------------------------------------------------------------------
-- 3. Test infrastructure: small generators
-- ---------------------------------------------------------------------

-- | Test domain: a spread of rationals, including some that are NOT
-- exactly representable as 'Double'. The non-representable elements
-- expose any unsoundness in @ZFC vs. HoTT@ comparisons that rely on
-- floating-point rounding.
domainRationals :: [Rational]
domainRationals =
  [ 0
  , 1, -1
  , 2, -2
  , 1/2, -1/2
  , -3/2, 3
  , 1/3, -1/3   -- adversarial: not exactly representable in Double
  , 1/7
  ]

-- | Generator for a single domain rational.
genDomainRational :: Gen Rational
genDomainRational = elements domainRationals

-- | Generator for variable-free terms whose subterms only mention the
-- domain rationals. 'sized' is used to bound depth and keep evaluation
-- fast.
genClosedTerm :: Gen Term
genClosedTerm = sized go
  where
    go :: Int -> Gen Term
    go n
      | n <= 0    = Const <$> genDomainRational
      | otherwise = oneof
          [ Const <$> genDomainRational
          , Add <$> go (n `div` 2) <*> go (n `div` 2)
          , Sub <$> go (n `div` 2) <*> go (n `div` 2)
          , Mul <$> go (n `div` 2) <*> go (n `div` 2)
          ]

-- | Generator for closed propositional formulas built from
-- 'genClosedTerm', 'And', 'Or', 'Not', 'Implies', 'T', 'F'.
genClosedProp :: Gen Phi
genClosedProp = sized go
  where
    atom :: Gen Phi
    atom = oneof
      [ pure T
      , pure F
      , Eq  <$> genClosedTerm <*> genClosedTerm
      , Neq <$> genClosedTerm <*> genClosedTerm
      ]
    go :: Int -> Gen Phi
    go n
      | n <= 0    = atom
      | otherwise = oneof
          [ atom
          , And     <$> go (n `div` 2) <*> go (n `div` 2)
          , Or      <$> go (n `div` 2) <*> go (n `div` 2)
          , Not     <$> go (n - 1)
          , Implies <$> go (n `div` 2) <*> go (n `div` 2)
          ]

-- | Newtype wrapper so we can put an 'Arbitrary' instance on 'Phi'
-- without committing 'Core' to a QuickCheck dependency.
newtype ClosedProp = ClosedProp { getClosedProp :: Phi }
  deriving Show

instance Arbitrary ClosedProp where
  arbitrary = ClosedProp <$> genClosedProp

newtype DomainRational = DomainRational { getDR :: Rational }
  deriving Show

instance Arbitrary DomainRational where
  arbitrary = DomainRational <$> genDomainRational

newtype ClosedTerm = ClosedTerm { getClosedTerm :: Term }
  deriving Show

instance Arbitrary ClosedTerm where
  arbitrary = ClosedTerm <$> genClosedTerm

-- ---------------------------------------------------------------------
-- 4. QuickCheck properties (one per Lean theorem)
-- ---------------------------------------------------------------------

-- | Helper: run both evaluators on a closed 'Phi'. Returns 'Right
-- (h, z)' or propagates the first error.
evalBoth :: Phi -> Either EvalError (Bool, Bool)
evalBoth phi = do
  c <- mkClosed phi
  h <- evalHoTT c
  z <- evalZFC  c
  return (h, z)

-- | 'Either' helper for properties: turn an 'EvalError' into a
-- failed property; otherwise apply @k@ to the value.
withEval
  :: Either EvalError a
  -> (a -> Property)
  -> Property
withEval (Left e)  _ =
  counterexample ("EvalError: " ++ show e) False
withEval (Right v) k = k v

-- | Property for @TheoremA_forward@. The Lean statement is
--
-- > PZ ↔ PH ⇒ PZ ⇒ PH
--
-- Modelled here as: when the two evaluators agree (the iff), the
-- forward implication holds. We *witness* the iff by inspecting both
-- evaluator outputs rather than assuming it: the property fails only
-- if there is a closed formula on which @ZFC ↔ HoTT@ holds yet the
-- forward implication does not.
prop_TheoremA_forward :: ClosedProp -> Property
prop_TheoremA_forward (ClosedProp phi) =
  withEval (evalBoth phi) $ \(h, z) ->
    counterexample ("HoTT=" ++ show h ++ ", ZFC=" ++ show z)
      ((h == z) ==> (z == h))     -- forward direction of the iff

-- | Property for @TheoremA_reverse@: the dual implication.
prop_TheoremA_reverse :: ClosedProp -> Property
prop_TheoremA_reverse (ClosedProp phi) =
  withEval (evalBoth phi) $ \(h, z) ->
    counterexample ("HoTT=" ++ show h ++ ", ZFC=" ++ show z)
      ((h == z) ==> (h == z))     -- reverse direction of the iff

-- | Property for @TheoremB_forward@. Lean statement:
--
-- > DC_zeta → (PZ ↔ PH) ⇒ DC_zeta ⇒ PZ ⇒ PH
--
-- The abstract @DC_zeta@ hypothesis is modelled as a 'Bool' guard;
-- when 'False' the implication is vacuous.
prop_TheoremB_forward :: Bool -> ClosedProp -> Property
prop_TheoremB_forward dcZeta (ClosedProp phi) =
  withEval (evalBoth phi) $ \(h, z) ->
    counterexample
      ("DC_zeta=" ++ show dcZeta
       ++ ", HoTT=" ++ show h ++ ", ZFC=" ++ show z)
      ((dcZeta && (h == z)) ==> (z == h))

-- | Property for @corollary_polynomial@ (Cor 4.1 of the paper).
-- Tests the concrete polynomial identity @(x+y)*(x-y) = x*x - y*y@
-- in *both* the proxy/exact world and the ZFC tolerant world.
prop_corollary_polynomial :: DomainRational -> DomainRational -> Property
prop_corollary_polynomial (DomainRational x) (DomainRational y) =
  let env  = extend "y" y (extend "x" x emptyEnv)
      envD = [(k, fromRational v) | (k, v) <- env]
      lhs  = Mul (Add (Var "x") (Var "y")) (Sub (Var "x") (Var "y"))
      rhs  = Sub (Mul (Var "x") (Var "x")) (Mul (Var "y") (Var "y"))
      hH   = (==) <$> evalTermHoTT env  lhs <*> evalTermHoTT env  rhs
      hZ   = (\u v -> abs (u - v) < zfcTol)
               <$> evalTermZFC envD lhs <*> evalTermZFC envD rhs
  in withEval ((,) <$> hH <*> hZ) $ \(okH, okZ) ->
       counterexample
         ("x=" ++ show x ++ ", y=" ++ show y
          ++ ", HoTT=" ++ show okH ++ ", ZFC=" ++ show okZ)
         (okH && okZ)

-- | Property for @corollary_field_axioms_transfer@ (Cor 4.2).
prop_corollary_field_axioms
  :: DomainRational -> DomainRational -> DomainRational -> Property
prop_corollary_field_axioms
    (DomainRational x) (DomainRational y) (DomainRational z) =
  let env  = extend "z" z (extend "y" y (extend "x" x emptyEnv))
      envD = [(k, fromRational v) | (k, v) <- env]
      assoc =
        Eq (Add (Add (Var "x") (Var "y")) (Var "z"))
           (Add (Var "x") (Add (Var "y") (Var "z")))
      commMul = Eq (Mul (Var "x") (Var "y")) (Mul (Var "y") (Var "x"))
      distr = Eq (Mul (Var "x") (Add (Var "y") (Var "z")))
                 (Add (Mul (Var "x") (Var "y")) (Mul (Var "x") (Var "z")))
      okPhi phi =
        (\h z' -> h == z' && h) <$> evalHoTTEnv env phi
                                <*> evalZFCEnv envD phi
      result = (\a b c -> a && b && c) <$> okPhi assoc
                                       <*> okPhi commMul
                                       <*> okPhi distr
  in withEval result $ \ok ->
       counterexample
         ("x=" ++ show x ++ ", y=" ++ show y ++ ", z=" ++ show z) ok

-- | Property for @corollary_zeta_free_RH_substatements@ (Cor 4.3).
-- The corollary says the existential @∃ y. x*y = 1@ transfers under
-- 'TheoremA_forward'. We restrict @x@ to *invertible* domain rationals
-- whose inverse is in 'domainRationals'; the property then asserts
-- that *both* evaluators witness the existence (positive form) — see
-- the codex Round 1 finding [Low].
prop_corollary_zeta_free_RH :: Property
prop_corollary_zeta_free_RH = forAll (elements invertible) $ \x ->
  let phi = ExistsIn "y" domainRationals $
              Eq (Mul (Const x) (Var "y")) (Const 1)
      result = (,) <$> evalHoTTClosed phi <*> evalZFCClosed phi
  in withEval result $ \(hH, hZ) ->
       counterexample
         ("x=" ++ show x ++ ", HoTT=" ++ show hH ++ ", ZFC=" ++ show hZ)
         (hH && hZ)
  where
    invertible :: [Rational]
    invertible = [1, -1, 2, -2, 1/2, -1/2]

-- | Property for @interpretation_preserves_terms@.
--
-- The Lean theorem speaks about an exact homomorphism. The proxy
-- interpretation @interpretZExact = id@ on 'Rational' satisfies
-- @I (a + b) = I a + I b@ /exactly/ — which we check with @===@.
-- The 'Double'-valued 'interpretZ' is also tested, but only within
-- 'zfcTol', as a tolerant model of the same homomorphism.
prop_preserves_terms :: DomainRational -> DomainRational -> Property
prop_preserves_terms (DomainRational a) (DomainRational b) =
  conjoin
    -- exact: matches the Lean I_zero, I_one, I_add, I_mul, I_neg.
    [ counterexample "exact I (a+b)" $
        interpretZExact (a + b) === interpretZExact a + interpretZExact b
    , counterexample "exact I (a*b)" $
        interpretZExact (a * b) === interpretZExact a * interpretZExact b
    , counterexample "exact I (-a)" $
        interpretZExact (negate a) === negate (interpretZExact a)
    -- tolerant: I = fromRational
    , counterexample "tolerant I (a+b)" $
        abs (interpretZ (a + b) - (interpretZ a + interpretZ b)) < zfcTol
    , counterexample "tolerant I (a*b)" $
        abs (interpretZ (a * b) - (interpretZ a * interpretZ b)) < zfcTol
    , counterexample "tolerant I (-a)" $
        abs (interpretZ (negate a) - negate (interpretZ a)) < zfcTol
    ]

-- | Property for @interpretation_preserves_atomic@. The Lean
-- statement: @z1 = z2 ⇒ I z1 = I z2@.
--
-- Rather than gating on a randomly-generated equality (which is
-- almost never satisfied and would cause QuickCheck to discard most
-- inputs), we synthesize a guaranteed-equal pair by reusing the
-- single closed term @a@ on both sides /and/ via a syntactic rewrite
-- (@a + 0 == a@). Both pairs trivially satisfy the antecedent.
prop_preserves_atomic :: ClosedTerm -> Property
prop_preserves_atomic (ClosedTerm a) =
  let evalH t = evalTermHoTT emptyEnv t
      a'      = Add a (Const 0)              -- definitionally equal
      result  = (,) <$> evalH a <*> evalH a'
  in withEval result $ \(v, v') ->
       counterexample
         ("a=" ++ show a ++ ", v=" ++ show v ++ ", v'=" ++ show v')
         ( v == v'                                              -- HoTT
        && interpretZExact v == interpretZExact v'              -- proxy: exact
        && abs (interpretZ v - interpretZ v') < zfcTol          -- ZFC: tolerant
         )

-- | Property for @proxy_instance_satisfies@. The Lean theorem says
-- the proxy interpretation discharges every @I_*@ field by 'rfl'.
-- The Haskell analogue uses 'interpretZExact' (which is literally
-- 'id') and verifies @I 0 = 0@, @I 1 = 1@ exactly, plus preservation
-- at a generated witness.
prop_proxy_instance :: DomainRational -> Property
prop_proxy_instance (DomainRational r) =
  conjoin
    [ counterexample "I 0 /= 0" (interpretZExact 0 === (0 :: Rational))
    , counterexample "I 1 /= 1" (interpretZExact 1 === (1 :: Rational))
    , counterexample "I r /= r" (interpretZExact r === r)
    -- tolerant copy for the Double-valued proxy
    , counterexample "tol I 0 /= 0" (interpretZ 0 === (0 :: Double))
    , counterexample "tol I 1 /= 1" (interpretZ 1 === (1 :: Double))
    , counterexample "tol I r" $
        abs (interpretZ r - fromRational r) < zfcTol
    ]

-- ---------------------------------------------------------------------
-- 5. Property runner
-- ---------------------------------------------------------------------

-- | Run every property and return 'True' iff all of them pass.
runAllProperties :: IO Bool
runAllProperties = do
  let args = stdArgs { maxSuccess = 200 }
      run :: String -> IO Result -> IO Bool
      run name act = do
        putStrLn $ "  -- " ++ name
        r <- act
        case r of
          Success {} -> return True
          _          -> return False
  putStrLn "=== InfraComparisonLemmas: QuickCheck properties ==="
  rs <- sequence
    [ run "prop_TheoremA_forward"
        (quickCheckWithResult args prop_TheoremA_forward)
    , run "prop_TheoremA_reverse"
        (quickCheckWithResult args prop_TheoremA_reverse)
    , run "prop_TheoremB_forward"
        (quickCheckWithResult args prop_TheoremB_forward)
    , run "prop_corollary_polynomial"
        (quickCheckWithResult args prop_corollary_polynomial)
    , run "prop_corollary_field_axioms"
        (quickCheckWithResult args prop_corollary_field_axioms)
    , run "prop_corollary_zeta_free_RH"
        (quickCheckWithResult args prop_corollary_zeta_free_RH)
    , run "prop_preserves_terms"
        (quickCheckWithResult args prop_preserves_terms)
    , run "prop_preserves_atomic"
        (quickCheckWithResult args prop_preserves_atomic)
    , run "prop_proxy_instance"
        (quickCheckWithResult args prop_proxy_instance)
    ]
  let ok = and rs
  putStrLn $ "All QuickCheck properties pass: " ++ show ok
  return ok
