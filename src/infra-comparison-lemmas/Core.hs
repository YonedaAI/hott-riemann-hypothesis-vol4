{-# LANGUAGE LambdaCase #-}
-- |
-- Module      : Core
-- Description : Syntactic types for the field language L_F.
--
-- Volume IV port of Volume III's Comparison.hs, split out so the
-- syntactic layer is independent of the dual evaluators (Properties)
-- and the proof driver (Proofs).
--
-- == Design notes
--
-- The Lean library at @lean/InfraComparisonLemmas.lean@ uses
--
-- > VarName : Type := Nat
-- > Term.const : Int -> Term
-- > FOFormula.forallF : VarName -> FOFormula -> FOFormula
--
-- The Haskell port deliberately generalizes these:
--
--   * Variables are 'String' (more readable in counterexamples than
--     the bare 'Int' indices that would mirror Lean's 'Nat').
--   * Constants are 'Rational' (so we can model both the @Int@
--     constants of Lean's @L_F@ /and/ the rational extensions used
--     by the test domain).
--   * Quantifiers are bounded by an explicit finite list of test
--     values. This keeps everything decidable and terminating; it
--     is the well-known restriction of full @L_F@ semantics that
--     all decidable model-checkers use.
--
-- These generalizations are sound: every Lean @L_F@-formula has a
-- direct image under 'leanTermToCore' / 'leanFormulaToCore' (sketched
-- in the Haddock notes below — the actual injections are in the test
-- harness because they depend on the chosen quantifier domain).
module Core
  ( VarName
  , Term(..)
  , Phi(..)
  , Env
  , emptyEnv
  , extend
  , lookupEnv
  , freeVarsTerm
  , freeVarsIn
  , closed
  , Closed
  , mkClosed
  , unClosed
  , EvalError(..)
  ) where

import Data.Ratio ()

-- | Variable identifiers. We use 'String' rather than the Lean
-- library's 'Nat'; the bijection is just @show@ / @read@ on
-- decimal-rendered indices.
type VarName = String

-- | Terms in the field language @L_F@.
--
-- Mirrors the Lean inductive @InfraComparisonLemmas.Term@, with the
-- one generalization noted in the module Haddock: 'Const' carries a
-- 'Rational' so the test harness can use values such as @1\/2@ which
-- @Int@ cannot represent. The Lean 'Sub' constructor is mirrored
-- explicitly.
data Term
  = Const Rational
  | Var   VarName
  | Add   Term Term
  | Sub   Term Term
  | Mul   Term Term
  deriving (Show, Eq)

-- | Closed (or open-with-environment) field-language formulas.
--
-- Mirrors @InfraComparisonLemmas.FOFormula@ with two changes:
--
--   * 'Neq' is added as syntactic sugar for @Not (Eq a b)@. It is
--     not in the Lean inductive, but every use of 'Neq' is
--     definitionally equal to its Lean encoding, so this does not
--     affect the formal correspondence.
--   * 'ForallIn' / 'ExistsIn' carry an explicit finite domain, as
--     described in the module Haddock.
data Phi
  = Eq      Term Term
  | Neq     Term Term
  | And     Phi Phi
  | Or      Phi Phi
  | Not     Phi
  | Implies Phi Phi
  | ForallIn VarName [Rational] Phi
  | ExistsIn VarName [Rational] Phi
  | T
  | F
  deriving (Show)

-- | Environment: variable name -> rational value.
type Env = [(VarName, Rational)]

-- | The empty environment; used to evaluate /closed/ formulas.
emptyEnv :: Env
emptyEnv = []

-- | Extend an environment with a fresh binding.
extend :: VarName -> Rational -> Env -> Env
extend x v env = (x, v) : env

-- | Look up a variable in an environment.
lookupEnv :: VarName -> Env -> Maybe Rational
lookupEnv = lookup

-- | Free variables of a 'Term'.
freeVarsTerm :: Term -> [VarName]
freeVarsTerm = \case
  Const _ -> []
  Var x   -> [x]
  Add a b -> freeVarsTerm a ++ freeVarsTerm b
  Sub a b -> freeVarsTerm a ++ freeVarsTerm b
  Mul a b -> freeVarsTerm a ++ freeVarsTerm b

-- | Free variables of a formula 'Phi', given a list of currently bound names.
freeVarsIn :: [VarName] -> Phi -> [VarName]
freeVarsIn bound = \case
  T                -> []
  F                -> []
  Eq a b           -> notBound (freeVarsTerm a ++ freeVarsTerm b)
  Neq a b          -> notBound (freeVarsTerm a ++ freeVarsTerm b)
  And p q          -> freeVarsIn bound p ++ freeVarsIn bound q
  Or  p q          -> freeVarsIn bound p ++ freeVarsIn bound q
  Not p            -> freeVarsIn bound p
  Implies p q      -> freeVarsIn bound p ++ freeVarsIn bound q
  ForallIn x _ p   -> freeVarsIn (x : bound) p
  ExistsIn x _ p   -> freeVarsIn (x : bound) p
  where
    notBound = filter (`notElem` bound)

-- | A formula is closed iff it has no free variables.
closed :: Phi -> Bool
closed p = null (freeVarsIn [] p)

-- | Smart-constructed wrapper for closed formulas. The 'Closed'
-- newtype is only built via 'mkClosed', which fails on open formulas;
-- consumers can therefore pattern-match without triggering the
-- @error@ branch of partial evaluators.
newtype Closed = Closed { unClosed :: Phi }
  deriving (Show)

-- | Smart constructor: returns 'Right' iff the formula is closed.
mkClosed :: Phi -> Either EvalError Closed
mkClosed phi
  | closed phi = Right (Closed phi)
  | otherwise  = Left (FreeVariables (freeVarsIn [] phi))

-- | Errors raised by the dual evaluators. Replaces the partial
-- @error@ calls of earlier revisions.
data EvalError
  = UnboundVariable VarName
  | FreeVariables   [VarName]
  deriving (Show, Eq)
