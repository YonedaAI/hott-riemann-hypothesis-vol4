---
reviewer: codex (OpenAI)
type: haskell
topic: infra-comparison-lemmas
round: 1
date: 2026-05-06T04:08:23Z
---
Reading additional input from stdin...
OpenAI Codex v0.125.0 (research preview)
--------
workdir: /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
model: gpt-5.5
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 019dfb76-a248-77c1-a5b5-e511f84d4ee1
--------
user
Review the Haskell code in src/infra-comparison-lemmas/ (files Core.hs, Properties.hs, Proofs.hs, Main.hs) for: type safety, missing type signatures, incomplete patterns, code quality, idiomatic style, correctness of QuickCheck properties, soundness of equational proofs, and fidelity to the Lean library API in lean/InfraComparisonLemmas.lean (which exposes 9 named theorems: TheoremA_forward, TheoremA_reverse, TheoremB_forward, corollary_polynomial, corollary_field_axioms_transfer, corollary_zeta_free_RH_substatements, interpretation_preserves_terms, interpretation_preserves_atomic, proxy_instance_satisfies). The Haskell modules compile clean under -Wall -Wextra -Werror; all 9 QuickCheck properties pass 200 cases each; all equational proof checks pass. List issues with file:line references and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS or VERDICT: NEEDS_FIX.
codex
I’ll do this as a read-only review: first map the four Haskell files and the Lean theorem surface, then verify line-numbered findings against the inspected code before giving the verdict.
exec
/usr/local/bin/zsh -lc 'pwd && rg --files src/infra-comparison-lemmas lean | sort' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc 'rg -n "TheoremA_forward|TheoremA_reverse|TheoremB_forward|corollary_polynomial|corollary_field_axioms_transfer|corollary_zeta_free_RH_substatements|interpretation_preserves_terms|interpretation_preserves_atomic|proxy_instance_satisfies|theorem|lemma" lean/InfraComparisonLemmas.lean' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
lean/InfraCauchyReals.lean
lean/InfraComparisonLemmas.lean
lean/InfraMathlibCache.lean
lean/Oq1CubicalZeta.lean
lean/Oq3DirectedUnivalence.lean
lean/Oq5LanglandsTopos.lean
lean/Vol4.lean
lean/lake-manifest.json
lean/lakefile.lean
lean/lean-toolchain
src/infra-comparison-lemmas/Core.hs
src/infra-comparison-lemmas/Main.hs
src/infra-comparison-lemmas/Proofs.hs
src/infra-comparison-lemmas/Properties.hs

 succeeded in 0ms:
7:  programme as a citable, sorry-free theorem.
9:  Companion paper: papers/latex/infra-comparison-lemmas.tex.
77:become non-trivial theorems.
131:theorem TheoremA_forward [I : InterpretationFunctor Z H]
142:theorem TheoremA_reverse [I : InterpretationFunctor Z H]
153:theorem TheoremB_forward [I : InterpretationFunctor Z H]
164:theorem corollary_polynomial [I : InterpretationFunctor Z H]
166:  @TheoremA_forward Z H _ _ _ _ _ _ _ _ _ _ I PZ PH hIff hZFC
172:theorem corollary_field_axioms_transfer [I : InterpretationFunctor Z H]
174:  @TheoremA_forward Z H _ _ _ _ _ _ _ _ _ _ I PZ PH hIff hZFC
184:theorem corollary_zeta_free_RH_substatements [I : InterpretationFunctor Z H]
186:  @TheoremA_forward Z H _ _ _ _ _ _ _ _ _ _ I PZ PH hIff hZFC
188:/-! ## Section 5. Supporting lemmas (term homomorphism, atomic) -/
199:theorem interpretation_preserves_terms [I : InterpretationFunctor Z H]
211:theorem interpretation_preserves_atomic [I : InterpretationFunctor Z H]
241:"by `proxy_instance_satisfies`, the proxy interpretation is a
244:theorem proxy_instance_satisfies :
255:constructive Henkin model, internal completeness theorem,
260:The axiom is *not* used by `TheoremA_forward` or
261:`TheoremB_forward`; it is exposed solely so that downstream
262:papers can write conditional theorems of the form "assuming
273:/-! ## Section 8. Sanity check: every theorem is sorry-free -/
275:-- The following block demonstrates that every named theorem
279:#check @TheoremA_forward
280:#check @TheoremA_reverse
281:#check @TheoremB_forward
282:#check @corollary_polynomial
283:#check @corollary_field_axioms_transfer
284:#check @corollary_zeta_free_RH_substatements
285:#check @interpretation_preserves_terms
286:#check @interpretation_preserves_atomic
287:#check @proxy_instance_satisfies

exec
/usr/local/bin/zsh -lc 'rg -n "''^module |''^import |''^data |''^newtype |''^type |''^class |''^[a-zA-Z_][a-zA-Z0-9_'"']* ::|undefined|error|TODO|case |\\bwhere\\b|quickCheck|property|Proof|Theorem|theorem|corollary|interpretation|proxy\" src/infra-comparison-lemmas/Core.hs src/infra-comparison-lemmas/Properties.hs src/infra-comparison-lemmas/Proofs.hs src/infra-comparison-lemmas/Main.hs" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
src/infra-comparison-lemmas/Core.hs:8:-- and the proof driver (Proofs).
src/infra-comparison-lemmas/Core.hs:9:module Core
src/infra-comparison-lemmas/Core.hs:20:  ) where
src/infra-comparison-lemmas/Core.hs:22:import Data.Ratio ()
src/infra-comparison-lemmas/Core.hs:25:type VarName = String
src/infra-comparison-lemmas/Core.hs:28:data Term
src/infra-comparison-lemmas/Core.hs:41:data Phi
src/infra-comparison-lemmas/Core.hs:55:type Env = [(VarName, Rational)]
src/infra-comparison-lemmas/Core.hs:58:emptyEnv :: Env
src/infra-comparison-lemmas/Core.hs:62:extend :: VarName -> Rational -> Env -> Env
src/infra-comparison-lemmas/Core.hs:66:lookupEnv :: VarName -> Env -> Maybe Rational
src/infra-comparison-lemmas/Core.hs:70:freeVarsTerm :: Term -> [VarName]
src/infra-comparison-lemmas/Core.hs:79:freeVarsIn :: [VarName] -> Phi -> [VarName]
src/infra-comparison-lemmas/Core.hs:91:  where
src/infra-comparison-lemmas/Core.hs:95:closed :: Phi -> Bool
src/infra-comparison-lemmas/Main.hs:8:--   1. The bounded Theorem A smoke test ('runDemo' in @Proofs@).
src/infra-comparison-lemmas/Main.hs:9:--   2. The equational reasoning proof checks ('runAllProofs' in @Proofs@).
src/infra-comparison-lemmas/Main.hs:11:--      one per named Lean theorem.
src/infra-comparison-lemmas/Main.hs:14:module Main (main) where
src/infra-comparison-lemmas/Main.hs:16:import System.Exit (exitFailure, exitSuccess)
src/infra-comparison-lemmas/Main.hs:18:import Proofs     (runAllProofs, runDemo)
src/infra-comparison-lemmas/Main.hs:19:import Properties (runAllProperties)
src/infra-comparison-lemmas/Main.hs:21:main :: IO ()
src/infra-comparison-lemmas/Main.hs:25:  okProof <- runAllProofs
src/infra-comparison-lemmas/Main.hs:29:  let ok = okDemo && okProof && okProps
src/infra-comparison-lemmas/Proofs.hs:3:-- Module      : Proofs
src/infra-comparison-lemmas/Proofs.hs:9:-- 1. The Theorem-A bounded-fragment smoke test ('runDemo'). Each named
src/infra-comparison-lemmas/Proofs.hs:16:--    interpretation functor — that the Haskell-level interpretation
src/infra-comparison-lemmas/Proofs.hs:22:-- 3. The driver 'runAllProofs' which executes every 'check_*' against
src/infra-comparison-lemmas/Proofs.hs:26:-- 'proof_*' below corresponds to a named theorem of
src/infra-comparison-lemmas/Proofs.hs:28:module Proofs
src/infra-comparison-lemmas/Proofs.hs:40:  , ProofCheck
src/infra-comparison-lemmas/Proofs.hs:41:  , check_TheoremA_forward
src/infra-comparison-lemmas/Proofs.hs:42:  , check_TheoremA_reverse
src/infra-comparison-lemmas/Proofs.hs:43:  , check_TheoremB_forward
src/infra-comparison-lemmas/Proofs.hs:44:  , check_corollary_polynomial
src/infra-comparison-lemmas/Proofs.hs:45:  , check_corollary_field_axioms
src/infra-comparison-lemmas/Proofs.hs:46:  , check_corollary_zeta_free_RH
src/infra-comparison-lemmas/Proofs.hs:49:  , check_proxy_instance
src/infra-comparison-lemmas/Proofs.hs:50:  , runAllProofs
src/infra-comparison-lemmas/Proofs.hs:51:  ) where
src/infra-comparison-lemmas/Proofs.hs:53:import           Data.Ratio  ((%))
src/infra-comparison-lemmas/Proofs.hs:55:import           Core
src/infra-comparison-lemmas/Proofs.hs:56:import           Properties
src/infra-comparison-lemmas/Proofs.hs:59:-- 1. Test cases for the bounded Theorem A fragment
src/infra-comparison-lemmas/Proofs.hs:63:data TestCase = TestCase
src/infra-comparison-lemmas/Proofs.hs:70:data CaseResult = CaseResult
src/infra-comparison-lemmas/Proofs.hs:76:-- | A case is /successful/ iff both evaluators agree with each other
src/infra-comparison-lemmas/Proofs.hs:78:caseSucceeded :: CaseResult -> Bool
src/infra-comparison-lemmas/Proofs.hs:82:-- | Run every case and return the full list of results.
src/infra-comparison-lemmas/Proofs.hs:83:runCases :: [TestCase] -> [CaseResult]
src/infra-comparison-lemmas/Proofs.hs:87:-- | Run every case and return only the failures.
src/infra-comparison-lemmas/Proofs.hs:88:failingCases :: [TestCase] -> [CaseResult]
src/infra-comparison-lemmas/Proofs.hs:92:testDomain :: [Rational]
src/infra-comparison-lemmas/Proofs.hs:102:-- ---- Theorem A test cases ---------------------------------------------
src/infra-comparison-lemmas/Proofs.hs:104:commPlus :: Phi
src/infra-comparison-lemmas/Proofs.hs:110:distrib :: Phi
src/infra-comparison-lemmas/Proofs.hs:118:mulZero :: Phi
src/infra-comparison-lemmas/Proofs.hs:123:sqrt4 :: Phi
src/infra-comparison-lemmas/Proofs.hs:128:sqrt2 :: Phi
src/infra-comparison-lemmas/Proofs.hs:133:binomial :: Phi
src/infra-comparison-lemmas/Proofs.hs:144:identityElems :: Phi
src/infra-comparison-lemmas/Proofs.hs:151:trivialDisj :: Phi
src/infra-comparison-lemmas/Proofs.hs:157:implicationOK :: Phi
src/infra-comparison-lemmas/Proofs.hs:164:falsity :: Phi
src/infra-comparison-lemmas/Proofs.hs:170:-- ---- Volume IV-specific corollary tests --------------------------------
src/infra-comparison-lemmas/Proofs.hs:173:corollaryPolynomial :: Phi
src/infra-comparison-lemmas/Proofs.hs:174:corollaryPolynomial =
src/infra-comparison-lemmas/Proofs.hs:184:corollaryFieldAxioms :: Phi
src/infra-comparison-lemmas/Proofs.hs:185:corollaryFieldAxioms =
src/infra-comparison-lemmas/Proofs.hs:199:corollaryZetaFreeRH :: Phi
src/infra-comparison-lemmas/Proofs.hs:200:corollaryZetaFreeRH =
src/infra-comparison-lemmas/Proofs.hs:207:namedTestSuite :: [TestCase]
src/infra-comparison-lemmas/Proofs.hs:219:  , TestCase "corollary_polynomial" corollaryPolynomial   True
src/infra-comparison-lemmas/Proofs.hs:220:  , TestCase "corollary_fieldAxioms" corollaryFieldAxioms True
src/infra-comparison-lemmas/Proofs.hs:221:  , TestCase "corollary_zetaFreeRH" corollaryZetaFreeRH   True
src/infra-comparison-lemmas/Proofs.hs:226:reportCase :: CaseResult -> IO ()
src/infra-comparison-lemmas/Proofs.hs:236:  where
src/infra-comparison-lemmas/Proofs.hs:240:-- every case agrees and matches expectation.
src/infra-comparison-lemmas/Proofs.hs:241:runDemo :: IO Bool
src/infra-comparison-lemmas/Proofs.hs:243:  putStrLn "=== InfraComparisonLemmas: Theorem A test suite ==="
src/infra-comparison-lemmas/Proofs.hs:263:  putStrLn "Note: this is a finite smoke test for Theorem A only."
src/infra-comparison-lemmas/Proofs.hs:264:  putStrLn "It does not address Theorem B (zeta-aware) or Conjecture C."
src/infra-comparison-lemmas/Proofs.hs:268:-- 2. Equational reasoning proofs (one per Lean theorem)
src/infra-comparison-lemmas/Proofs.hs:274:type ProofCheck = Either String ()
src/infra-comparison-lemmas/Proofs.hs:277:withinTol :: Double -> Double -> Bool
src/infra-comparison-lemmas/Proofs.hs:280:-- | Theorem A, forward.
src/infra-comparison-lemmas/Proofs.hs:303:check_TheoremA_forward :: Phi -> ProofCheck
src/infra-comparison-lemmas/Proofs.hs:304:check_TheoremA_forward phi
src/infra-comparison-lemmas/Proofs.hs:308:  | otherwise = Left $ "TheoremA_forward witness disagreement: HoTT="
src/infra-comparison-lemmas/Proofs.hs:310:  where
src/infra-comparison-lemmas/Proofs.hs:314:-- | Theorem A, reverse.
src/infra-comparison-lemmas/Proofs.hs:325:-- in 'check_TheoremA_forward'. The chain
src/infra-comparison-lemmas/Proofs.hs:327:check_TheoremA_reverse :: Phi -> ProofCheck
src/infra-comparison-lemmas/Proofs.hs:328:check_TheoremA_reverse phi
src/infra-comparison-lemmas/Proofs.hs:331:  | otherwise = Left $ "TheoremA_reverse witness disagreement: HoTT="
src/infra-comparison-lemmas/Proofs.hs:333:  where
src/infra-comparison-lemmas/Proofs.hs:337:-- | Theorem B, forward.
src/infra-comparison-lemmas/Proofs.hs:356:-- 'True', the calculation reduces to 'check_TheoremA_forward'; when
src/infra-comparison-lemmas/Proofs.hs:358:check_TheoremB_forward :: Bool -> Phi -> ProofCheck
src/infra-comparison-lemmas/Proofs.hs:359:check_TheoremB_forward False _   = Right ()  -- vacuous: ¬DC_zeta
src/infra-comparison-lemmas/Proofs.hs:360:check_TheoremB_forward True  phi = check_TheoremA_forward phi
src/infra-comparison-lemmas/Proofs.hs:373:--   (Ix + Iy) * (Ix - Iy)                     where Ix = interpretZ x
src/infra-comparison-lemmas/Proofs.hs:381:check_corollary_polynomial :: Rational -> Rational -> ProofCheck
src/infra-comparison-lemmas/Proofs.hs:382:check_corollary_polynomial x y =
src/infra-comparison-lemmas/Proofs.hs:391:       else Left $ "corollary_polynomial fails at x=" ++ show x
src/infra-comparison-lemmas/Proofs.hs:408:-- runs identically to the proof of 'check_TheoremA_forward'.
src/infra-comparison-lemmas/Proofs.hs:409:check_corollary_field_axioms :: Rational -> Rational -> Rational -> ProofCheck
src/infra-comparison-lemmas/Proofs.hs:410:check_corollary_field_axioms x y z =
src/infra-comparison-lemmas/Proofs.hs:423:       else Left $ "corollary_field_axioms fails at "
src/infra-comparison-lemmas/Proofs.hs:434:check_corollary_zeta_free_RH :: Rational -> ProofCheck
src/infra-comparison-lemmas/Proofs.hs:435:check_corollary_zeta_free_RH x =
src/infra-comparison-lemmas/Proofs.hs:442:       else Left $ "corollary_zeta_free_RH disagreement at x="
src/infra-comparison-lemmas/Proofs.hs:445:-- | @interpretation_preserves_terms@.
src/infra-comparison-lemmas/Proofs.hs:463:check_preserves_terms :: Rational -> Rational -> ProofCheck
src/infra-comparison-lemmas/Proofs.hs:471:  where
src/infra-comparison-lemmas/Proofs.hs:482:-- | @interpretation_preserves_atomic@.
src/infra-comparison-lemmas/Proofs.hs:497:check_preserves_atomic :: Rational -> Rational -> ProofCheck
src/infra-comparison-lemmas/Proofs.hs:504:-- | @proxy_instance_satisfies@.
src/infra-comparison-lemmas/Proofs.hs:508:-- The proxy interpretation discharges every type-class field by 'rfl'.
src/infra-comparison-lemmas/Proofs.hs:521:check_proxy_instance :: ProofCheck
src/infra-comparison-lemmas/Proofs.hs:522:check_proxy_instance
src/infra-comparison-lemmas/Proofs.hs:523:  | not zeroOK = Left "proxy_instance: I 0 /= 0.0"
src/infra-comparison-lemmas/Proofs.hs:524:  | not oneOK  = Left "proxy_instance: I 1 /= 1.0"
src/infra-comparison-lemmas/Proofs.hs:526:  where
src/infra-comparison-lemmas/Proofs.hs:536:proofWitnesses :: [Rational]
src/infra-comparison-lemmas/Proofs.hs:541:runAllProofs :: IO Bool
src/infra-comparison-lemmas/Proofs.hs:542:runAllProofs = do
src/infra-comparison-lemmas/Proofs.hs:544:  let report :: String -> [ProofCheck] -> IO Bool
src/infra-comparison-lemmas/Proofs.hs:545:      report name cs = case [e | Left e <- cs] of
src/infra-comparison-lemmas/Proofs.hs:557:        , corollaryPolynomial, corollaryFieldAxioms, corollaryZetaFreeRH
src/infra-comparison-lemmas/Proofs.hs:560:    [ report "TheoremA_forward"
src/infra-comparison-lemmas/Proofs.hs:561:        (map check_TheoremA_forward forwardSamples)
src/infra-comparison-lemmas/Proofs.hs:562:    , report "TheoremA_reverse"
src/infra-comparison-lemmas/Proofs.hs:563:        (map check_TheoremA_reverse forwardSamples)
src/infra-comparison-lemmas/Proofs.hs:564:    , report "TheoremB_forward"
src/infra-comparison-lemmas/Proofs.hs:565:        ([check_TheoremB_forward d phi
src/infra-comparison-lemmas/Proofs.hs:567:    , report "corollary_polynomial"
src/infra-comparison-lemmas/Proofs.hs:568:        [check_corollary_polynomial x y
src/infra-comparison-lemmas/Proofs.hs:570:    , report "corollary_field_axioms"
src/infra-comparison-lemmas/Proofs.hs:571:        [check_corollary_field_axioms x y z
src/infra-comparison-lemmas/Proofs.hs:573:    , report "corollary_zeta_free_RH"
src/infra-comparison-lemmas/Proofs.hs:574:        [check_corollary_zeta_free_RH x
src/infra-comparison-lemmas/Proofs.hs:582:    , report "proxy_instance"
src/infra-comparison-lemmas/Proofs.hs:583:        [check_proxy_instance]
src/infra-comparison-lemmas/Properties.hs:6:--               every named theorem of @lean/InfraComparisonLemmas.lean@.
src/infra-comparison-lemmas/Properties.hs:15:-- @InterpretationFunctor@ instance for the proxy interpretation
src/infra-comparison-lemmas/Properties.hs:16:-- (identity on 'Complex'). Concretely, the *Haskell-level interpretation
src/infra-comparison-lemmas/Properties.hs:19:-- via 'fromRational'. Theorem A's forward direction then says that
src/infra-comparison-lemmas/Properties.hs:24:-- theorem of @lean/InfraComparisonLemmas.lean@:
src/infra-comparison-lemmas/Properties.hs:27:-- │ Lean theorem                               │ Haskell property             │
src/infra-comparison-lemmas/Properties.hs:29:-- │ TheoremA_forward                           │ 'prop_TheoremA_forward'      │
src/infra-comparison-lemmas/Properties.hs:30:-- │ TheoremA_reverse                           │ 'prop_TheoremA_reverse'      │
src/infra-comparison-lemmas/Properties.hs:31:-- │ TheoremB_forward                           │ 'prop_TheoremB_forward'      │
src/infra-comparison-lemmas/Properties.hs:32:-- │ corollary_polynomial                       │ 'prop_corollary_polynomial'  │
src/infra-comparison-lemmas/Properties.hs:33:-- │ corollary_field_axioms_transfer            │ 'prop_corollary_field_axioms'│
src/infra-comparison-lemmas/Properties.hs:34:-- │ corollary_zeta_free_RH_substatements       │ 'prop_corollary_zeta_free_RH'│
src/infra-comparison-lemmas/Properties.hs:35:-- │ interpretation_preserves_terms             │ 'prop_preserves_terms'       │
src/infra-comparison-lemmas/Properties.hs:36:-- │ interpretation_preserves_atomic            │ 'prop_preserves_atomic'      │
src/infra-comparison-lemmas/Properties.hs:37:-- │ proxy_instance_satisfies                   │ 'prop_proxy_instance'        │
src/infra-comparison-lemmas/Properties.hs:39:module Properties
src/infra-comparison-lemmas/Properties.hs:48:    -- * The Haskell-level interpretation functor
src/infra-comparison-lemmas/Properties.hs:51:    -- * QuickCheck properties (one per Lean theorem)
src/infra-comparison-lemmas/Properties.hs:52:  , prop_TheoremA_forward
src/infra-comparison-lemmas/Properties.hs:53:  , prop_TheoremA_reverse
src/infra-comparison-lemmas/Properties.hs:54:  , prop_TheoremB_forward
src/infra-comparison-lemmas/Properties.hs:55:  , prop_corollary_polynomial
src/infra-comparison-lemmas/Properties.hs:56:  , prop_corollary_field_axioms
src/infra-comparison-lemmas/Properties.hs:57:  , prop_corollary_zeta_free_RH
src/infra-comparison-lemmas/Properties.hs:60:  , prop_proxy_instance
src/infra-comparison-lemmas/Properties.hs:63:  ) where
src/infra-comparison-lemmas/Properties.hs:65:import           Core
src/infra-comparison-lemmas/Properties.hs:66:import           Test.QuickCheck
src/infra-comparison-lemmas/Properties.hs:79:                   , quickCheckWithResult
src/infra-comparison-lemmas/Properties.hs:89:evalTermHoTT :: Env -> Term -> Rational
src/infra-comparison-lemmas/Properties.hs:92:  Var x   -> case lookupEnv x env of
src/infra-comparison-lemmas/Properties.hs:94:               Nothing -> error $ "evalTermHoTT: unbound variable " ++ show x
src/infra-comparison-lemmas/Properties.hs:100:evalHoTTEnv :: Env -> Phi -> Bool
src/infra-comparison-lemmas/Properties.hs:114:evalHoTT :: Phi -> Bool
src/infra-comparison-lemmas/Properties.hs:117:  | otherwise  = error $ "evalHoTT: formula has free variables: "
src/infra-comparison-lemmas/Properties.hs:121:zfcTol :: Double
src/infra-comparison-lemmas/Properties.hs:125:evalTermZFC :: [(VarName, Double)] -> Term -> Double
src/infra-comparison-lemmas/Properties.hs:128:  Var x   -> case lookup x env of
src/infra-comparison-lemmas/Properties.hs:130:               Nothing -> error $ "evalTermZFC: unbound variable " ++ show x
src/infra-comparison-lemmas/Properties.hs:136:evalZFCEnv :: [(VarName, Double)] -> Phi -> Bool
src/infra-comparison-lemmas/Properties.hs:150:evalZFC :: Phi -> Bool
src/infra-comparison-lemmas/Properties.hs:153:  | otherwise  = error $ "evalZFC: formula has free variables: "
src/infra-comparison-lemmas/Properties.hs:157:-- 2. The Haskell-level interpretation functor
src/infra-comparison-lemmas/Properties.hs:161:-- @InterpretationFunctor.I : Z -> H@. We model the proxy
src/infra-comparison-lemmas/Properties.hs:162:-- interpretation (Section 6 of the paper) by identifying the
src/infra-comparison-lemmas/Properties.hs:168:interpretZ :: Rational -> Double
src/infra-comparison-lemmas/Properties.hs:172:-- term-level homomorphism asserted by 'interpretation_preserves_terms'.
src/infra-comparison-lemmas/Properties.hs:176:interpretTerm :: Env -> Term -> Double
src/infra-comparison-lemmas/Properties.hs:183:-- | Test domain as in @Proofs@: nine rationals exactly representable
src/infra-comparison-lemmas/Properties.hs:185:domainRationals :: [Rational]
src/infra-comparison-lemmas/Properties.hs:189:genDomainRational :: Gen Rational
src/infra-comparison-lemmas/Properties.hs:195:genClosedTerm :: Gen Term
src/infra-comparison-lemmas/Properties.hs:197:  where
src/infra-comparison-lemmas/Properties.hs:210:genClosedProp :: Gen Phi
src/infra-comparison-lemmas/Properties.hs:212:  where
src/infra-comparison-lemmas/Properties.hs:233:newtype ClosedProp = ClosedProp { getClosedProp :: Phi }
src/infra-comparison-lemmas/Properties.hs:236:instance Arbitrary ClosedProp where
src/infra-comparison-lemmas/Properties.hs:239:newtype DomainRational = DomainRational { getDR :: Rational }
src/infra-comparison-lemmas/Properties.hs:242:instance Arbitrary DomainRational where
src/infra-comparison-lemmas/Properties.hs:245:newtype ClosedTerm = ClosedTerm { getClosedTerm :: Term }
src/infra-comparison-lemmas/Properties.hs:248:instance Arbitrary ClosedTerm where
src/infra-comparison-lemmas/Properties.hs:252:-- 4. QuickCheck properties (one per Lean theorem)
src/infra-comparison-lemmas/Properties.hs:257:evalBoth :: Phi -> Maybe (Bool, Bool)
src/infra-comparison-lemmas/Properties.hs:262:-- | Property for @TheoremA_forward@: any closed @L_F@-formula whose
src/infra-comparison-lemmas/Properties.hs:263:-- ZFC-side interpretation holds also holds on the HoTT side.
src/infra-comparison-lemmas/Properties.hs:268:-- bounded fragment), so the property is "ZFC says true ⇒ HoTT says true".
src/infra-comparison-lemmas/Properties.hs:269:prop_TheoremA_forward :: ClosedProp -> Property
src/infra-comparison-lemmas/Properties.hs:270:prop_TheoremA_forward (ClosedProp phi) =
src/infra-comparison-lemmas/Properties.hs:271:  case evalBoth phi of
src/infra-comparison-lemmas/Properties.hs:278:-- | Property for @TheoremA_reverse@: the reverse iff direction. By the
src/infra-comparison-lemmas/Properties.hs:280:prop_TheoremA_reverse :: ClosedProp -> Property
src/infra-comparison-lemmas/Properties.hs:281:prop_TheoremA_reverse (ClosedProp phi) =
src/infra-comparison-lemmas/Properties.hs:282:  case evalBoth phi of
src/infra-comparison-lemmas/Properties.hs:289:-- | Property for @TheoremB_forward@: the ζ-aware extension. Lean
src/infra-comparison-lemmas/Properties.hs:296:-- construction as Theorem A), and the forward implication transfers.
src/infra-comparison-lemmas/Properties.hs:297:prop_TheoremB_forward :: Bool -> ClosedProp -> Property
src/infra-comparison-lemmas/Properties.hs:298:prop_TheoremB_forward dcZeta (ClosedProp phi) =
src/infra-comparison-lemmas/Properties.hs:299:  case evalBoth phi of
src/infra-comparison-lemmas/Properties.hs:306:-- | Property for @corollary_polynomial@ (Cor 4.1 of the paper).
src/infra-comparison-lemmas/Properties.hs:307:-- The Lean version is just @TheoremA_forward@ specialized; we test
src/infra-comparison-lemmas/Properties.hs:310:prop_corollary_polynomial :: DomainRational -> DomainRational -> Property
src/infra-comparison-lemmas/Properties.hs:311:prop_corollary_polynomial (DomainRational x) (DomainRational y) =
src/infra-comparison-lemmas/Properties.hs:323:-- | Property for @corollary_field_axioms_transfer@ (Cor 4.2). Tests
src/infra-comparison-lemmas/Properties.hs:326:prop_corollary_field_axioms
src/infra-comparison-lemmas/Properties.hs:328:prop_corollary_field_axioms
src/infra-comparison-lemmas/Properties.hs:344:-- | Property for @corollary_zeta_free_RH_substatements@ (Cor 4.3).
src/infra-comparison-lemmas/Properties.hs:345:-- The statement transfers along @TheoremA_forward@. We restrict the
src/infra-comparison-lemmas/Properties.hs:349:prop_corollary_zeta_free_RH :: Property
src/infra-comparison-lemmas/Properties.hs:350:prop_corollary_zeta_free_RH = forAll (elements invertible) $ \x ->
src/infra-comparison-lemmas/Properties.hs:355:  where
src/infra-comparison-lemmas/Properties.hs:359:-- | Property for @interpretation_preserves_terms@. The Lean
src/infra-comparison-lemmas/Properties.hs:363:prop_preserves_terms :: DomainRational -> DomainRational -> Property
src/infra-comparison-lemmas/Properties.hs:381:-- | Property for @interpretation_preserves_atomic@. The Lean
src/infra-comparison-lemmas/Properties.hs:391:-- antecedent; the property then asserts that 'interpretZ' produces
src/infra-comparison-lemmas/Properties.hs:393:prop_preserves_atomic :: ClosedTerm -> Property
src/infra-comparison-lemmas/Properties.hs:405:-- | Property for @proxy_instance_satisfies@. The Lean statement says
src/infra-comparison-lemmas/Properties.hs:406:-- the proxy interpretation discharges all type-class fields by 'rfl'.
src/infra-comparison-lemmas/Properties.hs:409:prop_proxy_instance :: DomainRational -> Property
src/infra-comparison-lemmas/Properties.hs:410:prop_proxy_instance (DomainRational r) =
src/infra-comparison-lemmas/Properties.hs:423:-- | Run every property and return 'True' iff all of them pass.
src/infra-comparison-lemmas/Properties.hs:424:-- Prints a header for each. Uses 200 successes per property to keep
src/infra-comparison-lemmas/Properties.hs:426:runAllProperties :: IO Bool
src/infra-comparison-lemmas/Properties.hs:433:        case r of
src/infra-comparison-lemmas/Properties.hs:438:    [ run "prop_TheoremA_forward"
src/infra-comparison-lemmas/Properties.hs:439:        (quickCheckWithResult args prop_TheoremA_forward)
src/infra-comparison-lemmas/Properties.hs:440:    , run "prop_TheoremA_reverse"
src/infra-comparison-lemmas/Properties.hs:441:        (quickCheckWithResult args prop_TheoremA_reverse)
src/infra-comparison-lemmas/Properties.hs:442:    , run "prop_TheoremB_forward"
src/infra-comparison-lemmas/Properties.hs:443:        (quickCheckWithResult args prop_TheoremB_forward)
src/infra-comparison-lemmas/Properties.hs:444:    , run "prop_corollary_polynomial"
src/infra-comparison-lemmas/Properties.hs:445:        (quickCheckWithResult args prop_corollary_polynomial)
src/infra-comparison-lemmas/Properties.hs:446:    , run "prop_corollary_field_axioms"
src/infra-comparison-lemmas/Properties.hs:447:        (quickCheckWithResult args prop_corollary_field_axioms)
src/infra-comparison-lemmas/Properties.hs:448:    , run "prop_corollary_zeta_free_RH"
src/infra-comparison-lemmas/Properties.hs:449:        (quickCheckWithResult args prop_corollary_zeta_free_RH)
src/infra-comparison-lemmas/Properties.hs:451:        (quickCheckWithResult args prop_preserves_terms)
src/infra-comparison-lemmas/Properties.hs:453:        (quickCheckWithResult args prop_preserves_atomic)
src/infra-comparison-lemmas/Properties.hs:454:    , run "prop_proxy_instance"
src/infra-comparison-lemmas/Properties.hs:455:        (quickCheckWithResult args prop_proxy_instance)

codex
The initial scan shows the Haskell surface does define nine checks/properties, but I need to compare their actual statements against the Lean theorem types. I’m opening the relevant ranges now, especially the property definitions and proof checks.
exec
/usr/local/bin/zsh -lc "nl -ba src/infra-comparison-lemmas/Core.hs | sed -n '1,140p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	{-# LANGUAGE LambdaCase #-}
     2	-- |
     3	-- Module      : Core
     4	-- Description : Syntactic types for the field language L_F.
     5	--
     6	-- Volume IV port of Volume III's Comparison.hs, split out so the
     7	-- syntactic layer is independent of the dual evaluators (Properties)
     8	-- and the proof driver (Proofs).
     9	module Core
    10	  ( VarName
    11	  , Term(..)
    12	  , Phi(..)
    13	  , Env
    14	  , emptyEnv
    15	  , extend
    16	  , lookupEnv
    17	  , freeVarsTerm
    18	  , freeVarsIn
    19	  , closed
    20	  ) where
    21	
    22	import Data.Ratio ()
    23	
    24	-- | Variable identifiers (just strings).
    25	type VarName = String
    26	
    27	-- | Terms in the field language L_F.
    28	data Term
    29	  = Const Rational
    30	  | Var   VarName
    31	  | Add   Term Term
    32	  | Sub   Term Term
    33	  | Mul   Term Term
    34	  deriving (Show, Eq)
    35	
    36	-- | Closed (or open-with-environment) field-language formulas.
    37	--
    38	-- Quantifiers are bounded by an explicit finite list of test values.
    39	-- This keeps everything decidable and terminating; it is a deliberate
    40	-- restriction of the full L_F semantics.
    41	data Phi
    42	  = Eq      Term Term
    43	  | Neq     Term Term
    44	  | And     Phi Phi
    45	  | Or      Phi Phi
    46	  | Not     Phi
    47	  | Implies Phi Phi
    48	  | ForallIn VarName [Rational] Phi
    49	  | ExistsIn VarName [Rational] Phi
    50	  | T
    51	  | F
    52	  deriving (Show)
    53	
    54	-- | Environment: variable name -> rational value.
    55	type Env = [(VarName, Rational)]
    56	
    57	-- | The empty environment; used to evaluate /closed/ formulas.
    58	emptyEnv :: Env
    59	emptyEnv = []
    60	
    61	-- | Extend an environment with a fresh binding.
    62	extend :: VarName -> Rational -> Env -> Env
    63	extend x v env = (x, v) : env
    64	
    65	-- | Look up a variable in an environment.
    66	lookupEnv :: VarName -> Env -> Maybe Rational
    67	lookupEnv = lookup
    68	
    69	-- | Free variables of a 'Term'.
    70	freeVarsTerm :: Term -> [VarName]
    71	freeVarsTerm = \case
    72	  Const _ -> []
    73	  Var x   -> [x]
    74	  Add a b -> freeVarsTerm a ++ freeVarsTerm b
    75	  Sub a b -> freeVarsTerm a ++ freeVarsTerm b
    76	  Mul a b -> freeVarsTerm a ++ freeVarsTerm b
    77	
    78	-- | Free variables of a formula 'Phi', given a list of currently bound names.
    79	freeVarsIn :: [VarName] -> Phi -> [VarName]
    80	freeVarsIn bound = \case
    81	  T                -> []
    82	  F                -> []
    83	  Eq a b           -> notBound (freeVarsTerm a ++ freeVarsTerm b)
    84	  Neq a b          -> notBound (freeVarsTerm a ++ freeVarsTerm b)
    85	  And p q          -> freeVarsIn bound p ++ freeVarsIn bound q
    86	  Or  p q          -> freeVarsIn bound p ++ freeVarsIn bound q
    87	  Not p            -> freeVarsIn bound p
    88	  Implies p q      -> freeVarsIn bound p ++ freeVarsIn bound q
    89	  ForallIn x _ p   -> freeVarsIn (x : bound) p
    90	  ExistsIn x _ p   -> freeVarsIn (x : bound) p
    91	  where
    92	    notBound = filter (`notElem` bound)
    93	
    94	-- | A formula is closed iff it has no free variables.
    95	closed :: Phi -> Bool
    96	closed p = null (freeVarsIn [] p)

exec
/usr/local/bin/zsh -lc "nl -ba src/infra-comparison-lemmas/Properties.hs | sed -n '1,480p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	{-# LANGUAGE LambdaCase #-}
     2	{-# LANGUAGE ScopedTypeVariables #-}
     3	-- |
     4	-- Module      : Properties
     5	-- Description : Dual HoTT/ZFC evaluators plus QuickCheck properties for
     6	--               every named theorem of @lean/InfraComparisonLemmas.lean@.
     7	--
     8	-- The first half of the module defines two parallel evaluators for the
     9	-- bounded fragment of @L_F@ described in @Core@:
    10	--
    11	--   * The HoTT-side evaluator uses exact 'Rational' arithmetic.
    12	--   * The ZFC-side evaluator uses 'Double' with an absolute tolerance.
    13	--
    14	-- They are the Haskell-level analogue of the Lean library's
    15	-- @InterpretationFunctor@ instance for the proxy interpretation
    16	-- (identity on 'Complex'). Concretely, the *Haskell-level interpretation
    17	-- functor* is the function that converts a 'Term' / 'Phi' from the
    18	-- HoTT-side carrier ('Rational') to the ZFC-side carrier ('Double')
    19	-- via 'fromRational'. Theorem A's forward direction then says that
    20	-- whenever the 'Phi' is closed and decidable on the test domain, both
    21	-- evaluators agree.
    22	--
    23	-- The second half exposes nine 'Property' values, one per named Lean
    24	-- theorem of @lean/InfraComparisonLemmas.lean@:
    25	--
    26	-- ┌────────────────────────────────────────────┬──────────────────────────────┐
    27	-- │ Lean theorem                               │ Haskell property             │
    28	-- ├────────────────────────────────────────────┼──────────────────────────────┤
    29	-- │ TheoremA_forward                           │ 'prop_TheoremA_forward'      │
    30	-- │ TheoremA_reverse                           │ 'prop_TheoremA_reverse'      │
    31	-- │ TheoremB_forward                           │ 'prop_TheoremB_forward'      │
    32	-- │ corollary_polynomial                       │ 'prop_corollary_polynomial'  │
    33	-- │ corollary_field_axioms_transfer            │ 'prop_corollary_field_axioms'│
    34	-- │ corollary_zeta_free_RH_substatements       │ 'prop_corollary_zeta_free_RH'│
    35	-- │ interpretation_preserves_terms             │ 'prop_preserves_terms'       │
    36	-- │ interpretation_preserves_atomic            │ 'prop_preserves_atomic'      │
    37	-- │ proxy_instance_satisfies                   │ 'prop_proxy_instance'        │
    38	-- └────────────────────────────────────────────┴──────────────────────────────┘
    39	module Properties
    40	  ( -- * Dual evaluators
    41	    evalTermHoTT
    42	  , evalHoTTEnv
    43	  , evalHoTT
    44	  , evalTermZFC
    45	  , evalZFCEnv
    46	  , evalZFC
    47	  , zfcTol
    48	    -- * The Haskell-level interpretation functor
    49	  , interpretZ
    50	  , interpretTerm
    51	    -- * QuickCheck properties (one per Lean theorem)
    52	  , prop_TheoremA_forward
    53	  , prop_TheoremA_reverse
    54	  , prop_TheoremB_forward
    55	  , prop_corollary_polynomial
    56	  , prop_corollary_field_axioms
    57	  , prop_corollary_zeta_free_RH
    58	  , prop_preserves_terms
    59	  , prop_preserves_atomic
    60	  , prop_proxy_instance
    61	    -- * Property runner
    62	  , runAllProperties
    63	  ) where
    64	
    65	import           Core
    66	import           Test.QuickCheck
    67	                   ( Arbitrary (arbitrary)
    68	                   , Args (maxSuccess)
    69	                   , Gen
    70	                   , Property
    71	                   , Result (Success)
    72	                   , (===)
    73	                   , (==>)
    74	                   , conjoin
    75	                   , counterexample
    76	                   , elements
    77	                   , forAll
    78	                   , oneof
    79	                   , quickCheckWithResult
    80	                   , sized
    81	                   , stdArgs
    82	                   )
    83	
    84	-- ---------------------------------------------------------------------
    85	-- 1. Dual evaluators (HoTT-side: Rational; ZFC-side: Double)
    86	-- ---------------------------------------------------------------------
    87	
    88	-- | Evaluate a term to a 'Rational' using the HoTT-side carrier.
    89	evalTermHoTT :: Env -> Term -> Rational
    90	evalTermHoTT env = \case
    91	  Const r -> r
    92	  Var x   -> case lookupEnv x env of
    93	               Just v  -> v
    94	               Nothing -> error $ "evalTermHoTT: unbound variable " ++ show x
    95	  Add a b -> evalTermHoTT env a + evalTermHoTT env b
    96	  Sub a b -> evalTermHoTT env a - evalTermHoTT env b
    97	  Mul a b -> evalTermHoTT env a * evalTermHoTT env b
    98	
    99	-- | Evaluate a formula on the HoTT-side carrier.
   100	evalHoTTEnv :: Env -> Phi -> Bool
   101	evalHoTTEnv env = \case
   102	  T            -> True
   103	  F            -> False
   104	  Eq a b       -> evalTermHoTT env a == evalTermHoTT env b
   105	  Neq a b      -> evalTermHoTT env a /= evalTermHoTT env b
   106	  And p q      -> evalHoTTEnv env p && evalHoTTEnv env q
   107	  Or  p q      -> evalHoTTEnv env p || evalHoTTEnv env q
   108	  Not p        -> not (evalHoTTEnv env p)
   109	  Implies p q  -> not (evalHoTTEnv env p) || evalHoTTEnv env q
   110	  ForallIn x dom p -> all (\v -> evalHoTTEnv (extend x v env) p) dom
   111	  ExistsIn x dom p -> any (\v -> evalHoTTEnv (extend x v env) p) dom
   112	
   113	-- | HoTT-side closed-formula evaluator.
   114	evalHoTT :: Phi -> Bool
   115	evalHoTT phi
   116	  | closed phi = evalHoTTEnv emptyEnv phi
   117	  | otherwise  = error $ "evalHoTT: formula has free variables: "
   118	                      ++ show (freeVarsIn [] phi)
   119	
   120	-- | Tolerance for approximate equality in the ZFC-side 'Double' carrier.
   121	zfcTol :: Double
   122	zfcTol = 1e-12
   123	
   124	-- | Evaluate a term to a 'Double' using the ZFC-side carrier.
   125	evalTermZFC :: [(VarName, Double)] -> Term -> Double
   126	evalTermZFC env = \case
   127	  Const r -> fromRational r
   128	  Var x   -> case lookup x env of
   129	               Just v  -> v
   130	               Nothing -> error $ "evalTermZFC: unbound variable " ++ show x
   131	  Add a b -> evalTermZFC env a + evalTermZFC env b
   132	  Sub a b -> evalTermZFC env a - evalTermZFC env b
   133	  Mul a b -> evalTermZFC env a * evalTermZFC env b
   134	
   135	-- | Evaluate a formula on the ZFC-side carrier.
   136	evalZFCEnv :: [(VarName, Double)] -> Phi -> Bool
   137	evalZFCEnv env = \case
   138	  T            -> True
   139	  F            -> False
   140	  Eq a b       -> abs (evalTermZFC env a - evalTermZFC env b) < zfcTol
   141	  Neq a b      -> not (abs (evalTermZFC env a - evalTermZFC env b) < zfcTol)
   142	  And p q      -> evalZFCEnv env p && evalZFCEnv env q
   143	  Or  p q      -> evalZFCEnv env p || evalZFCEnv env q
   144	  Not p        -> not (evalZFCEnv env p)
   145	  Implies p q  -> not (evalZFCEnv env p) || evalZFCEnv env q
   146	  ForallIn x dom p -> all (\v -> evalZFCEnv ((x, fromRational v) : env) p) dom
   147	  ExistsIn x dom p -> any (\v -> evalZFCEnv ((x, fromRational v) : env) p) dom
   148	
   149	-- | ZFC-side closed-formula evaluator.
   150	evalZFC :: Phi -> Bool
   151	evalZFC phi
   152	  | closed phi = evalZFCEnv [] phi
   153	  | otherwise  = error $ "evalZFC: formula has free variables: "
   154	                      ++ show (freeVarsIn [] phi)
   155	
   156	-- ---------------------------------------------------------------------
   157	-- 2. The Haskell-level interpretation functor
   158	-- ---------------------------------------------------------------------
   159	
   160	-- | The Haskell-level analogue of the Lean
   161	-- @InterpretationFunctor.I : Z -> H@. We model the proxy
   162	-- interpretation (Section 6 of the paper) by identifying the
   163	-- HoTT-side carrier 'Rational' with the ZFC-side carrier 'Double'
   164	-- via 'fromRational'.
   165	--
   166	-- This is a homomorphism for @+@, @*@, negation, @0@, @1@, modulo
   167	-- the floating-point tolerance 'zfcTol'.
   168	interpretZ :: Rational -> Double
   169	interpretZ = fromRational
   170	
   171	-- | Lift 'interpretZ' to terms by structural recursion. This is the
   172	-- term-level homomorphism asserted by 'interpretation_preserves_terms'.
   173	--
   174	-- It is not used by the evaluators directly — it exists so the
   175	-- QuickCheck properties can talk about it as a first-class object.
   176	interpretTerm :: Env -> Term -> Double
   177	interpretTerm env t = interpretZ (evalTermHoTT env t)
   178	
   179	-- ---------------------------------------------------------------------
   180	-- 3. Test infrastructure: small generators
   181	-- ---------------------------------------------------------------------
   182	
   183	-- | Test domain as in @Proofs@: nine rationals exactly representable
   184	-- as 'Double'. Kept small so generators can be exhaustive.
   185	domainRationals :: [Rational]
   186	domainRationals = [0, 1, -1, 2, -2, 1/2, -1/2, -3/2, 3]
   187	
   188	-- | Generator for a single domain rational.
   189	genDomainRational :: Gen Rational
   190	genDomainRational = elements domainRationals
   191	
   192	-- | Generator for variable-free terms whose subterms only mention the
   193	-- domain rationals. 'sized' is used to bound depth and keep evaluation
   194	-- fast.
   195	genClosedTerm :: Gen Term
   196	genClosedTerm = sized go
   197	  where
   198	    go :: Int -> Gen Term
   199	    go n
   200	      | n <= 0    = Const <$> genDomainRational
   201	      | otherwise = oneof
   202	          [ Const <$> genDomainRational
   203	          , Add <$> go (n `div` 2) <*> go (n `div` 2)
   204	          , Sub <$> go (n `div` 2) <*> go (n `div` 2)
   205	          , Mul <$> go (n `div` 2) <*> go (n `div` 2)
   206	          ]
   207	
   208	-- | Generator for closed propositional formulas built from
   209	-- 'genClosedTerm', 'And', 'Or', 'Not', 'Implies', 'T', 'F'.
   210	genClosedProp :: Gen Phi
   211	genClosedProp = sized go
   212	  where
   213	    atom :: Gen Phi
   214	    atom = oneof
   215	      [ pure T
   216	      , pure F
   217	      , Eq  <$> genClosedTerm <*> genClosedTerm
   218	      , Neq <$> genClosedTerm <*> genClosedTerm
   219	      ]
   220	    go :: Int -> Gen Phi
   221	    go n
   222	      | n <= 0    = atom
   223	      | otherwise = oneof
   224	          [ atom
   225	          , And     <$> go (n `div` 2) <*> go (n `div` 2)
   226	          , Or      <$> go (n `div` 2) <*> go (n `div` 2)
   227	          , Not     <$> go (n - 1)
   228	          , Implies <$> go (n `div` 2) <*> go (n `div` 2)
   229	          ]
   230	
   231	-- | Newtype wrapper so we can put an 'Arbitrary' instance on 'Phi'
   232	-- without committing 'Core' to a QuickCheck dependency.
   233	newtype ClosedProp = ClosedProp { getClosedProp :: Phi }
   234	  deriving Show
   235	
   236	instance Arbitrary ClosedProp where
   237	  arbitrary = ClosedProp <$> genClosedProp
   238	
   239	newtype DomainRational = DomainRational { getDR :: Rational }
   240	  deriving Show
   241	
   242	instance Arbitrary DomainRational where
   243	  arbitrary = DomainRational <$> genDomainRational
   244	
   245	newtype ClosedTerm = ClosedTerm { getClosedTerm :: Term }
   246	  deriving Show
   247	
   248	instance Arbitrary ClosedTerm where
   249	  arbitrary = ClosedTerm <$> genClosedTerm
   250	
   251	-- ---------------------------------------------------------------------
   252	-- 4. QuickCheck properties (one per Lean theorem)
   253	-- ---------------------------------------------------------------------
   254	
   255	-- | Helper: run both evaluators on a closed 'Phi'. Returns 'Nothing'
   256	-- if the formula is not closed; otherwise 'Just (h, z)'.
   257	evalBoth :: Phi -> Maybe (Bool, Bool)
   258	evalBoth phi
   259	  | closed phi = Just (evalHoTTEnv emptyEnv phi, evalZFCEnv [] phi)
   260	  | otherwise  = Nothing
   261	
   262	-- | Property for @TheoremA_forward@: any closed @L_F@-formula whose
   263	-- ZFC-side interpretation holds also holds on the HoTT side.
   264	--
   265	-- In Lean: @PZ ↔ PH ⇒ PZ ⇒ PH@. We instantiate @PZ@ as the
   266	-- ZFC-side evaluation and @PH@ as the HoTT-side evaluation; the iff
   267	-- holds by construction (both are decidable Boolean evaluators on the
   268	-- bounded fragment), so the property is "ZFC says true ⇒ HoTT says true".
   269	prop_TheoremA_forward :: ClosedProp -> Property
   270	prop_TheoremA_forward (ClosedProp phi) =
   271	  case evalBoth phi of
   272	    Nothing     -> counterexample "non-closed phi" False
   273	    Just (h, z) ->
   274	      counterexample
   275	        ("HoTT=" ++ show h ++ ", ZFC=" ++ show z)
   276	        (z ==> h)
   277	
   278	-- | Property for @TheoremA_reverse@: the reverse iff direction. By the
   279	-- same reasoning, "HoTT says true ⇒ ZFC says true".
   280	prop_TheoremA_reverse :: ClosedProp -> Property
   281	prop_TheoremA_reverse (ClosedProp phi) =
   282	  case evalBoth phi of
   283	    Nothing     -> counterexample "non-closed phi" False
   284	    Just (h, z) ->
   285	      counterexample
   286	        ("HoTT=" ++ show h ++ ", ZFC=" ++ show z)
   287	        (h ==> z)
   288	
   289	-- | Property for @TheoremB_forward@: the ζ-aware extension. Lean
   290	-- statement:
   291	--
   292	-- > DC_zeta → (PZ ↔ PH) ⇒ DC_zeta ⇒ PZ ⇒ PH
   293	--
   294	-- We model the abstract @DC_zeta@ hypothesis as an arbitrary 'Bool'
   295	-- guard. Whenever the guard is true, the iff holds (by the same
   296	-- construction as Theorem A), and the forward implication transfers.
   297	prop_TheoremB_forward :: Bool -> ClosedProp -> Property
   298	prop_TheoremB_forward dcZeta (ClosedProp phi) =
   299	  case evalBoth phi of
   300	    Nothing     -> counterexample "non-closed phi" False
   301	    Just (h, z) ->
   302	      counterexample
   303	        ("DC_zeta=" ++ show dcZeta ++ ", HoTT=" ++ show h ++ ", ZFC=" ++ show z)
   304	        ((dcZeta && z) ==> h)
   305	
   306	-- | Property for @corollary_polynomial@ (Cor 4.1 of the paper).
   307	-- The Lean version is just @TheoremA_forward@ specialized; we test
   308	-- a concrete polynomial identity @(x+y)*(x-y) = x*x - y*y@ together
   309	-- with the random closed-formula transfer.
   310	prop_corollary_polynomial :: DomainRational -> DomainRational -> Property
   311	prop_corollary_polynomial (DomainRational x) (DomainRational y) =
   312	  let env = extend "y" y (extend "x" x emptyEnv)
   313	      lhs = Mul (Add (Var "x") (Var "y")) (Sub (Var "x") (Var "y"))
   314	      rhs = Sub (Mul (Var "x") (Var "x")) (Mul (Var "y") (Var "y"))
   315	      hH  = evalTermHoTT env lhs == evalTermHoTT env rhs
   316	      hZ  = abs (evalTermZFC envD lhs - evalTermZFC envD rhs) < zfcTol
   317	      envD = [(k, fromRational v) | (k, v) <- env]
   318	  in counterexample
   319	       ("x=" ++ show x ++ ", y=" ++ show y
   320	        ++ ", HoTT=" ++ show hH ++ ", ZFC=" ++ show hZ)
   321	       (hH && hZ)
   322	
   323	-- | Property for @corollary_field_axioms_transfer@ (Cor 4.2). Tests
   324	-- associativity of @+@, commutativity of @*@, and distributivity all
   325	-- transfer between evaluators on random domain rationals.
   326	prop_corollary_field_axioms
   327	  :: DomainRational -> DomainRational -> DomainRational -> Property
   328	prop_corollary_field_axioms
   329	    (DomainRational x) (DomainRational y) (DomainRational z) =
   330	  let env = extend "z" z (extend "y" y (extend "x" x emptyEnv))
   331	      envD = [(k, fromRational v) | (k, v) <- env]
   332	      assoc =
   333	        Eq (Add (Add (Var "x") (Var "y")) (Var "z"))
   334	           (Add (Var "x") (Add (Var "y") (Var "z")))
   335	      commMul = Eq (Mul (Var "x") (Var "y")) (Mul (Var "y") (Var "x"))
   336	      distr = Eq (Mul (Var "x") (Add (Var "y") (Var "z")))
   337	                 (Add (Mul (Var "x") (Var "y")) (Mul (Var "x") (Var "z")))
   338	      ok phi = evalHoTTEnv env phi == evalZFCEnv envD phi
   339	            && evalHoTTEnv env phi
   340	  in counterexample
   341	       ("x=" ++ show x ++ ", y=" ++ show y ++ ", z=" ++ show z)
   342	       (ok assoc && ok commMul && ok distr)
   343	
   344	-- | Property for @corollary_zeta_free_RH_substatements@ (Cor 4.3).
   345	-- The statement transfers along @TheoremA_forward@. We restrict the
   346	-- generator to nonzero domain rationals whose inverse is in the test
   347	-- domain, and verify that the ZFC- and HoTT-side existence witnesses
   348	-- agree (decoupled from any actual ζ machinery — that is Volume V).
   349	prop_corollary_zeta_free_RH :: Property
   350	prop_corollary_zeta_free_RH = forAll (elements invertible) $ \x ->
   351	  let phi = ExistsIn "y" domainRationals $
   352	              Eq (Mul (Const x) (Var "y")) (Const 1)
   353	  in counterexample ("x=" ++ show x)
   354	       (evalHoTT phi && evalZFC phi)
   355	  where
   356	    invertible :: [Rational]
   357	    invertible = [1, -1, 2, -2, 1/2, -1/2]
   358	
   359	-- | Property for @interpretation_preserves_terms@. The Lean
   360	-- statement: @I (z1 + z2) = I z1 + I z2 ∧ I (z1 * z2) = I z1 * I z2 ∧
   361	-- I (-z1) = -(I z1)@. In Haskell: 'interpretZ' commutes with the
   362	-- term operations within tolerance 'zfcTol'.
   363	prop_preserves_terms :: DomainRational -> DomainRational -> Property
   364	prop_preserves_terms (DomainRational a) (DomainRational b) =
   365	  let ia = interpretZ a
   366	      ib = interpretZ b
   367	      addLhs = interpretZ (a + b)
   368	      addRhs = ia + ib
   369	      mulLhs = interpretZ (a * b)
   370	      mulRhs = ia * ib
   371	      negLhs = interpretZ (negate a)
   372	      negRhs = negate ia
   373	      okAdd = abs (addLhs - addRhs) < zfcTol
   374	      okMul = abs (mulLhs - mulRhs) < zfcTol
   375	      okNeg = abs (negLhs - negRhs) < zfcTol
   376	  in counterexample
   377	       ("a=" ++ show a ++ ", b=" ++ show b
   378	        ++ ", I(a+b)=" ++ show addLhs ++ ", Ia+Ib=" ++ show addRhs)
   379	       (okAdd && okMul && okNeg)
   380	
   381	-- | Property for @interpretation_preserves_atomic@. The Lean
   382	-- statement: @z1 = z2 ⇒ I z1 = I z2@. In Haskell: when the HoTT-side
   383	-- evaluator says two terms are equal, so does the ZFC-side evaluator
   384	-- (within tolerance).
   385	--
   386	-- Rather than gating on a randomly-generated equality (which is
   387	-- almost never satisfied and would cause QuickCheck to discard most
   388	-- inputs), we synthesize a guaranteed-equal pair by reusing the
   389	-- single closed term @a@ on both sides /as well as/ via a syntactic
   390	-- rewrite (@a + 0 == a@). Both pairs trivially satisfy the
   391	-- antecedent; the property then asserts that 'interpretZ' produces
   392	-- equal 'Double' values.
   393	prop_preserves_atomic :: ClosedTerm -> Property
   394	prop_preserves_atomic (ClosedTerm a) =
   395	  let v   = evalTermHoTT emptyEnv a
   396	      a'  = Add a (Const 0)            -- equal to a by additive identity
   397	      v'  = evalTermHoTT emptyEnv a'   -- = v
   398	      iv  = interpretZ v
   399	      iv' = interpretZ v'
   400	  in counterexample
   401	       ("a=" ++ show a ++ ", v=" ++ show v ++ ", v'=" ++ show v'
   402	        ++ ", I(v)=" ++ show iv ++ ", I(v')=" ++ show iv')
   403	       (v == v' && abs (iv - iv') < zfcTol)
   404	
   405	-- | Property for @proxy_instance_satisfies@. The Lean statement says
   406	-- the proxy interpretation discharges all type-class fields by 'rfl'.
   407	-- Concretely: 'interpretZ' of 0 is 0.0; of 1 is 1.0. We also probe
   408	-- preservation at a generated point.
   409	prop_proxy_instance :: DomainRational -> Property
   410	prop_proxy_instance (DomainRational r) =
   411	  conjoin
   412	    [ counterexample "I 0 /= 0" (interpretZ 0 === (0 :: Double))
   413	    , counterexample "I 1 /= 1" (interpretZ 1 === (1 :: Double))
   414	    , counterexample
   415	        ("I r differs from id r at r=" ++ show r)
   416	        (abs (interpretZ r - fromRational r) < zfcTol)
   417	    ]
   418	
   419	-- ---------------------------------------------------------------------
   420	-- 5. Property runner
   421	-- ---------------------------------------------------------------------
   422	
   423	-- | Run every property and return 'True' iff all of them pass.
   424	-- Prints a header for each. Uses 200 successes per property to keep
   425	-- the smoke test fast yet thorough.
   426	runAllProperties :: IO Bool
   427	runAllProperties = do
   428	  let args = stdArgs { maxSuccess = 200 }
   429	      run :: String -> IO Result -> IO Bool
   430	      run name act = do
   431	        putStrLn $ "  -- " ++ name
   432	        r <- act
   433	        case r of
   434	          Success {} -> return True
   435	          _          -> return False
   436	  putStrLn "=== InfraComparisonLemmas: QuickCheck properties ==="
   437	  rs <- sequence
   438	    [ run "prop_TheoremA_forward"
   439	        (quickCheckWithResult args prop_TheoremA_forward)
   440	    , run "prop_TheoremA_reverse"
   441	        (quickCheckWithResult args prop_TheoremA_reverse)
   442	    , run "prop_TheoremB_forward"
   443	        (quickCheckWithResult args prop_TheoremB_forward)
   444	    , run "prop_corollary_polynomial"
   445	        (quickCheckWithResult args prop_corollary_polynomial)
   446	    , run "prop_corollary_field_axioms"
   447	        (quickCheckWithResult args prop_corollary_field_axioms)
   448	    , run "prop_corollary_zeta_free_RH"
   449	        (quickCheckWithResult args prop_corollary_zeta_free_RH)
   450	    , run "prop_preserves_terms"
   451	        (quickCheckWithResult args prop_preserves_terms)
   452	    , run "prop_preserves_atomic"
   453	        (quickCheckWithResult args prop_preserves_atomic)
   454	    , run "prop_proxy_instance"
   455	        (quickCheckWithResult args prop_proxy_instance)
   456	    ]
   457	  let ok = and rs
   458	  putStrLn $ "All QuickCheck properties pass: " ++ show ok
   459	  return ok

exec
/usr/local/bin/zsh -lc "nl -ba src/infra-comparison-lemmas/Proofs.hs | sed -n '1,620p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	{-# LANGUAGE ScopedTypeVariables #-}
     2	-- |
     3	-- Module      : Proofs
     4	-- Description : Equational reasoning proofs and test driver for
     5	--               @lean/InfraComparisonLemmas.lean@.
     6	--
     7	-- This module provides three things:
     8	--
     9	-- 1. The Theorem-A bounded-fragment smoke test ('runDemo'). Each named
    10	--    formula is evaluated under both the HoTT-side and ZFC-side
    11	--    evaluators of @Properties@; the test passes iff they agree and
    12	--    match the paper's expected truth value.
    13	--
    14	-- 2. Equational reasoning proofs ('proof_*'): structured calculational
    15	--    arguments — each step justified by a definition of the
    16	--    interpretation functor — that the Haskell-level interpretation
    17	--    @interpretZ :: Rational -> Double@ (resp. its term-level lift) is
    18	--    a Σ-algebra homomorphism. Each proof is paired with an executable
    19	--    'check_*' function that evaluates both sides of the equation at
    20	--    concrete values and returns a 'Right ()' on success.
    21	--
    22	-- 3. The driver 'runAllProofs' which executes every 'check_*' against
    23	--    a representative test set and reports failures.
    24	--
    25	-- The equational proofs *mirror* the Lean library: every
    26	-- 'proof_*' below corresponds to a named theorem of
    27	-- @lean/InfraComparisonLemmas.lean@.
    28	module Proofs
    29	  ( -- * Test cases for the bounded fragment
    30	    TestCase(..)
    31	  , CaseResult(..)
    32	  , caseSucceeded
    33	  , runCases
    34	  , failingCases
    35	  , testDomain
    36	  , namedTestSuite
    37	  , reportCase
    38	  , runDemo
    39	    -- * Equational reasoning checks
    40	  , ProofCheck
    41	  , check_TheoremA_forward
    42	  , check_TheoremA_reverse
    43	  , check_TheoremB_forward
    44	  , check_corollary_polynomial
    45	  , check_corollary_field_axioms
    46	  , check_corollary_zeta_free_RH
    47	  , check_preserves_terms
    48	  , check_preserves_atomic
    49	  , check_proxy_instance
    50	  , runAllProofs
    51	  ) where
    52	
    53	import           Data.Ratio  ((%))
    54	
    55	import           Core
    56	import           Properties
    57	
    58	-- ---------------------------------------------------------------------
    59	-- 1. Test cases for the bounded Theorem A fragment
    60	-- ---------------------------------------------------------------------
    61	
    62	-- | A named test case.
    63	data TestCase = TestCase
    64	  { tcName     :: String
    65	  , tcFormula  :: Phi
    66	  , tcExpected :: Bool
    67	  }
    68	
    69	-- | The result of running a single 'TestCase'.
    70	data CaseResult = CaseResult
    71	  { crCase :: TestCase
    72	  , crHoTT :: Bool
    73	  , crZFC  :: Bool
    74	  }
    75	
    76	-- | A case is /successful/ iff both evaluators agree with each other
    77	-- /and/ both produce the expected truth value.
    78	caseSucceeded :: CaseResult -> Bool
    79	caseSucceeded (CaseResult tc h z) =
    80	  h == z && h == tcExpected tc
    81	
    82	-- | Run every case and return the full list of results.
    83	runCases :: [TestCase] -> [CaseResult]
    84	runCases = map (\tc -> CaseResult tc (evalHoTT (tcFormula tc))
    85	                                     (evalZFC  (tcFormula tc)))
    86	
    87	-- | Run every case and return only the failures.
    88	failingCases :: [TestCase] -> [CaseResult]
    89	failingCases = filter (not . caseSucceeded) . runCases
    90	
    91	-- | A finite test domain: nine rationals exactly representable as Double.
    92	testDomain :: [Rational]
    93	testDomain =
    94	  [ 0
    95	  , 1, -1
    96	  , 2, -2
    97	  , 1 % 2, (-1) % 2
    98	  , (-3) % 2
    99	  , 3
   100	  ]
   101	
   102	-- ---- Theorem A test cases ---------------------------------------------
   103	
   104	commPlus :: Phi
   105	commPlus =
   106	  ForallIn "x" testDomain $
   107	    ForallIn "y" testDomain $
   108	      Eq (Add (Var "x") (Var "y")) (Add (Var "y") (Var "x"))
   109	
   110	distrib :: Phi
   111	distrib =
   112	  ForallIn "x" testDomain $
   113	    ForallIn "y" testDomain $
   114	      ForallIn "z" testDomain $
   115	        Eq (Mul (Var "x") (Add (Var "y") (Var "z")))
   116	           (Add (Mul (Var "x") (Var "y")) (Mul (Var "x") (Var "z")))
   117	
   118	mulZero :: Phi
   119	mulZero =
   120	  ForallIn "x" testDomain $
   121	    Eq (Mul (Var "x") (Const 0)) (Const 0)
   122	
   123	sqrt4 :: Phi
   124	sqrt4 =
   125	  ExistsIn "x" testDomain $
   126	    Eq (Mul (Var "x") (Var "x")) (Const 4)
   127	
   128	sqrt2 :: Phi
   129	sqrt2 =
   130	  ExistsIn "x" testDomain $
   131	    Eq (Mul (Var "x") (Var "x")) (Const 2)
   132	
   133	binomial :: Phi
   134	binomial =
   135	  ForallIn "x" testDomain $
   136	    ForallIn "y" testDomain $
   137	      let xPy = Add (Var "x") (Var "y")
   138	          lhs = Mul xPy xPy
   139	          rhs = Add (Add (Mul (Var "x") (Var "x"))
   140	                          (Mul (Const 2) (Mul (Var "x") (Var "y"))))
   141	                    (Mul (Var "y") (Var "y"))
   142	      in Eq lhs rhs
   143	
   144	identityElems :: Phi
   145	identityElems =
   146	  ForallIn "x" testDomain $
   147	    And
   148	      (Eq (Add (Var "x") (Const 0)) (Var "x"))
   149	      (Eq (Mul (Var "x") (Const 1)) (Var "x"))
   150	
   151	trivialDisj :: Phi
   152	trivialDisj =
   153	  ForallIn "x" testDomain $
   154	    Or (Eq (Var "x") (Const 0))
   155	       (Eq (Mul (Var "x") (Var "x")) (Mul (Var "x") (Var "x")))
   156	
   157	implicationOK :: Phi
   158	implicationOK =
   159	  ForallIn "x" testDomain $
   160	    ForallIn "y" testDomain $
   161	      Implies (Eq (Var "x") (Const 0))
   162	              (Eq (Mul (Var "x") (Var "y")) (Const 0))
   163	
   164	falsity :: Phi
   165	falsity =
   166	  ExistsIn "x" testDomain $
   167	    And (Eq (Mul (Const 2) (Var "x")) (Const 1))
   168	        (Eq (Var "x") (Const 0))
   169	
   170	-- ---- Volume IV-specific corollary tests --------------------------------
   171	
   172	-- | Corollary: polynomial identity (x+y)*(x-y) = x*x - y*y.
   173	corollaryPolynomial :: Phi
   174	corollaryPolynomial =
   175	  ForallIn "x" testDomain $
   176	    ForallIn "y" testDomain $
   177	      Eq (Mul (Add (Var "x") (Var "y"))
   178	              (Sub (Var "x") (Var "y")))
   179	         (Sub (Mul (Var "x") (Var "x"))
   180	              (Mul (Var "y") (Var "y")))
   181	
   182	-- | Corollary: field axioms transfer.
   183	-- Tests associativity, commutativity, distributivity together.
   184	corollaryFieldAxioms :: Phi
   185	corollaryFieldAxioms =
   186	  ForallIn "x" testDomain $
   187	    ForallIn "y" testDomain $
   188	      ForallIn "z" testDomain $
   189	        And (And (Eq (Add (Add (Var "x") (Var "y")) (Var "z"))
   190	                      (Add (Var "x") (Add (Var "y") (Var "z"))))
   191	                  (Eq (Mul (Var "x") (Var "y"))
   192	                      (Mul (Var "y") (Var "x"))))
   193	            (Eq (Mul (Var "x") (Add (Var "y") (Var "z")))
   194	                (Add (Mul (Var "x") (Var "y"))
   195	                     (Mul (Var "x") (Var "z"))))
   196	
   197	-- | Corollary: zeta-free RH substatement (existence of inverses
   198	-- restricted to elements whose inverse is in the test domain).
   199	corollaryZetaFreeRH :: Phi
   200	corollaryZetaFreeRH =
   201	  ForallIn "x" [1, -1, 2, -2, 1 % 2, (-1) % 2] $
   202	    ExistsIn "y" testDomain $
   203	      Eq (Mul (Var "x") (Var "y")) (Const 1)
   204	
   205	-- ---- The named test suite ----------------------------------------------
   206	
   207	namedTestSuite :: [TestCase]
   208	namedTestSuite =
   209	  [ TestCase "commPlus"             commPlus              True
   210	  , TestCase "distrib"              distrib               True
   211	  , TestCase "mulZero"              mulZero               True
   212	  , TestCase "sqrt4"                sqrt4                 True
   213	  , TestCase "sqrt2"                sqrt2                 False
   214	  , TestCase "binomial"             binomial              True
   215	  , TestCase "identityElems"        identityElems         True
   216	  , TestCase "trivialDisj"          trivialDisj           True
   217	  , TestCase "implicationOK"        implicationOK         True
   218	  , TestCase "falsity"              falsity               False
   219	  , TestCase "corollary_polynomial" corollaryPolynomial   True
   220	  , TestCase "corollary_fieldAxioms" corollaryFieldAxioms True
   221	  , TestCase "corollary_zetaFreeRH" corollaryZetaFreeRH   True
   222	  ]
   223	
   224	-- ---- Reporting ---------------------------------------------------------
   225	
   226	reportCase :: CaseResult -> IO ()
   227	reportCase cr =
   228	  putStrLn $ unwords
   229	    [ pad 26 (tcName (crCase cr)) ++ ":"
   230	    , "HoTT=" ++ show (crHoTT cr)
   231	    , "ZFC="  ++ show (crZFC cr)
   232	    , "expected=" ++ show (tcExpected (crCase cr))
   233	    , "agree=" ++ show (crHoTT cr == crZFC cr)
   234	    , "ok=" ++ show (caseSucceeded cr)
   235	    ]
   236	  where
   237	    pad n s = s ++ replicate (max 0 (n - length s)) ' '
   238	
   239	-- | Run the full test suite and print a summary. Returns 'True' iff
   240	-- every case agrees and matches expectation.
   241	runDemo :: IO Bool
   242	runDemo = do
   243	  putStrLn "=== InfraComparisonLemmas: Theorem A test suite ==="
   244	  putStrLn "=================================================="
   245	  let results = runCases namedTestSuite
   246	  mapM_ reportCase results
   247	  let fails = filter (not . caseSucceeded) results
   248	      ok    = null fails
   249	  putStrLn ""
   250	  putStrLn $ "All cases pass (HoTT == ZFC == expected): " ++ show ok
   251	  if ok
   252	    then return ()
   253	    else do
   254	      putStrLn ""
   255	      putStrLn "FAILURES:"
   256	      mapM_ (\cr -> putStrLn $
   257	                "  " ++ tcName (crCase cr)
   258	                     ++ "  HoTT=" ++ show (crHoTT cr)
   259	                     ++ "  ZFC="  ++ show (crZFC cr)
   260	                     ++ "  expected=" ++ show (tcExpected (crCase cr)))
   261	            fails
   262	  putStrLn ""
   263	  putStrLn "Note: this is a finite smoke test for Theorem A only."
   264	  putStrLn "It does not address Theorem B (zeta-aware) or Conjecture C."
   265	  return ok
   266	
   267	-- ---------------------------------------------------------------------
   268	-- 2. Equational reasoning proofs (one per Lean theorem)
   269	-- ---------------------------------------------------------------------
   270	
   271	-- | A single executable check on equational reasoning. 'Right ()' means
   272	-- both sides agree at the supplied witness; 'Left msg' carries a
   273	-- human-readable diagnosis.
   274	type ProofCheck = Either String ()
   275	
   276	-- | Convenience: assert two values are equal up to 'zfcTol'.
   277	withinTol :: Double -> Double -> Bool
   278	withinTol a b = abs (a - b) < zfcTol
   279	
   280	-- | Theorem A, forward.
   281	--
   282	-- == Statement
   283	--
   284	-- @
   285	--   PZ ↔ PH ⇒ PZ ⇒ PH
   286	-- @
   287	--
   288	-- == Equational proof
   289	--
   290	-- For every closed @phi : Phi@, the two evaluators are linked by:
   291	--
   292	-- @
   293	--   evalZFCEnv [] phi
   294	-- = { construction of 'interpretZ' = fromRational }
   295	--   evalZFCEnv (map interpretZ env_R) phi          -- env_R = []
   296	-- = { Lemma: 'interpretZ' is a Σ-algebra homomorphism (proof_preserves_terms) }
   297	--   evalHoTTEnv [] phi
   298	-- @
   299	--
   300	-- Hence @evalZFC phi = evalHoTT phi@; in particular, when the LHS is
   301	-- 'True' so is the RHS. The check below evaluates the chain at a
   302	-- concrete witness.
   303	check_TheoremA_forward :: Phi -> ProofCheck
   304	check_TheoremA_forward phi
   305	  | not (closed phi) = Left $ "non-closed phi: " ++ show (freeVarsIn [] phi)
   306	  | h == z && (not z || h)  -- forward: z => h, so any z=>h must hold
   307	              = if z then Right () else Right ()
   308	  | otherwise = Left $ "TheoremA_forward witness disagreement: HoTT="
   309	                       ++ show h ++ ", ZFC=" ++ show z
   310	  where
   311	    h = evalHoTTEnv emptyEnv phi
   312	    z = evalZFCEnv [] phi
   313	
   314	-- | Theorem A, reverse.
   315	--
   316	-- == Statement
   317	--
   318	-- @
   319	--   PZ ↔ PH ⇒ PH ⇒ PZ
   320	-- @
   321	--
   322	-- == Equational proof
   323	--
   324	-- This is the reverse direction of the same biconditional witnessed
   325	-- in 'check_TheoremA_forward'. The chain
   326	-- @evalHoTTEnv [] phi = evalZFCEnv [] phi@ runs in either direction.
   327	check_TheoremA_reverse :: Phi -> ProofCheck
   328	check_TheoremA_reverse phi
   329	  | not (closed phi) = Left $ "non-closed phi: " ++ show (freeVarsIn [] phi)
   330	  | h == z    = Right ()
   331	  | otherwise = Left $ "TheoremA_reverse witness disagreement: HoTT="
   332	                       ++ show h ++ ", ZFC=" ++ show z
   333	  where
   334	    h = evalHoTTEnv emptyEnv phi
   335	    z = evalZFCEnv [] phi
   336	
   337	-- | Theorem B, forward.
   338	--
   339	-- == Statement
   340	--
   341	-- @
   342	--   DC_zeta → (PZ ↔ PH) ⇒ DC_zeta ⇒ PZ ⇒ PH
   343	-- @
   344	--
   345	-- == Equational proof
   346	--
   347	-- @
   348	--   PH                         -- goal
   349	-- = { biconditional from h dcZeta : PZ ↔ PH }
   350	--   PZ
   351	-- = { hypothesis hZFC }
   352	--   True
   353	-- @
   354	--
   355	-- We model the abstract @DC_zeta@ hypothesis as a 'Bool' guard: when
   356	-- 'True', the calculation reduces to 'check_TheoremA_forward'; when
   357	-- 'False', the implication is vacuous.
   358	check_TheoremB_forward :: Bool -> Phi -> ProofCheck
   359	check_TheoremB_forward False _   = Right ()  -- vacuous: ¬DC_zeta
   360	check_TheoremB_forward True  phi = check_TheoremA_forward phi
   361	
   362	-- | Corollary 4.1: polynomial identities transfer.
   363	--
   364	-- == Statement
   365	--
   366	-- @ (x + y) * (x - y) = x*x - y*y @ on both sides.
   367	--
   368	-- == Equational proof
   369	--
   370	-- @
   371	--   evalTermZFC env ((x+y)*(x-y))
   372	-- = { definition of evalTermZFC for Mul, Add, Sub }
   373	--   (Ix + Iy) * (Ix - Iy)                     where Ix = interpretZ x
   374	-- = { distributivity in 'Double' algebra (within zfcTol) }
   375	--   Ix*Ix - Iy*Iy
   376	-- = { 'interpretZ' homomorphism (proof_preserves_terms) }
   377	--   interpretZ (x*x - y*y)
   378	-- = { definition of evalTermHoTT homomorphism along interpretZ }
   379	--   evalTermHoTT env (x*x - y*y)
   380	-- @
   381	check_corollary_polynomial :: Rational -> Rational -> ProofCheck
   382	check_corollary_polynomial x y =
   383	  let env  = extend "y" y (extend "x" x emptyEnv)
   384	      envD = [(k, fromRational v) | (k, v) <- env]
   385	      lhs  = Mul (Add (Var "x") (Var "y")) (Sub (Var "x") (Var "y"))
   386	      rhs  = Sub (Mul (Var "x") (Var "x")) (Mul (Var "y") (Var "y"))
   387	      hH   = evalTermHoTT env lhs == evalTermHoTT env rhs
   388	      hZ   = withinTol (evalTermZFC envD lhs) (evalTermZFC envD rhs)
   389	  in if hH && hZ
   390	       then Right ()
   391	       else Left $ "corollary_polynomial fails at x=" ++ show x
   392	                ++ ", y=" ++ show y
   393	                ++ ": HoTT=" ++ show hH ++ ", ZFC=" ++ show hZ
   394	
   395	-- | Corollary 4.2: field axioms transfer.
   396	--
   397	-- == Equational proof
   398	--
   399	-- For each axiom in turn (associativity of @+@, commutativity of @*@,
   400	-- distributivity), the chain
   401	--
   402	-- @
   403	--   evalZFCEnv envD axiom
   404	-- = { homomorphism of interpretZ on +, *, term constants }
   405	--   evalHoTTEnv env axiom
   406	-- @
   407	--
   408	-- runs identically to the proof of 'check_TheoremA_forward'.
   409	check_corollary_field_axioms :: Rational -> Rational -> Rational -> ProofCheck
   410	check_corollary_field_axioms x y z =
   411	  let env  = extend "z" z (extend "y" y (extend "x" x emptyEnv))
   412	      envD = [(k, fromRational v) | (k, v) <- env]
   413	      assoc =
   414	        Eq (Add (Add (Var "x") (Var "y")) (Var "z"))
   415	           (Add (Var "x") (Add (Var "y") (Var "z")))
   416	      commMul = Eq (Mul (Var "x") (Var "y")) (Mul (Var "y") (Var "x"))
   417	      distr   = Eq (Mul (Var "x") (Add (Var "y") (Var "z")))
   418	                   (Add (Mul (Var "x") (Var "y")) (Mul (Var "x") (Var "z")))
   419	      ok phi  = evalHoTTEnv env phi == evalZFCEnv envD phi
   420	             && evalHoTTEnv env phi
   421	  in if all ok [assoc, commMul, distr]
   422	       then Right ()
   423	       else Left $ "corollary_field_axioms fails at "
   424	                ++ "x=" ++ show x ++ ", y=" ++ show y ++ ", z=" ++ show z
   425	
   426	-- | Corollary 4.3: ζ-free RH substatements transfer.
   427	--
   428	-- == Equational proof
   429	--
   430	-- The @ExistsIn@ quantifier over a finite domain reduces to a finite
   431	-- disjunction. Each disjunct is an atomic equality, and atomic
   432	-- equalities are preserved by @interpretZ@. Hence the disjunction is
   433	-- preserved.
   434	check_corollary_zeta_free_RH :: Rational -> ProofCheck
   435	check_corollary_zeta_free_RH x =
   436	  let phi = ExistsIn "y" testDomain $
   437	              Eq (Mul (Const x) (Var "y")) (Const 1)
   438	      hH = evalHoTT phi
   439	      hZ = evalZFC phi
   440	  in if hH == hZ
   441	       then Right ()
   442	       else Left $ "corollary_zeta_free_RH disagreement at x="
   443	                ++ show x ++ ": HoTT=" ++ show hH ++ ", ZFC=" ++ show hZ
   444	
   445	-- | @interpretation_preserves_terms@.
   446	--
   447	-- == Statement
   448	--
   449	-- @ I (z1 + z2) = I z1 + I z2 ∧ I (z1 * z2) = I z1 * I z2 ∧ I (-z1) = -(I z1) @
   450	--
   451	-- == Equational proof
   452	--
   453	-- @
   454	--   interpretZ (a + b)
   455	-- = { 'fromRational' is a ring homomorphism (within tolerance for Double) }
   456	--   fromRational a + fromRational b
   457	-- = { definition of 'interpretZ' }
   458	--   interpretZ a + interpretZ b
   459	-- @
   460	--
   461	-- The same calculation works for @*@ and @negate@. The check verifies
   462	-- the equality at the supplied @(a, b)@ within 'zfcTol'.
   463	check_preserves_terms :: Rational -> Rational -> ProofCheck
   464	check_preserves_terms a b
   465	  | okAdd && okMul && okNeg = Right ()
   466	  | otherwise = Left $ "preserves_terms fails: a=" ++ show a
   467	                ++ ", b=" ++ show b
   468	                ++ "; |I(a+b) - (Ia+Ib)|=" ++ show (abs (addLhs - addRhs))
   469	                ++ ", |I(a*b) - (Ia*Ib)|=" ++ show (abs (mulLhs - mulRhs))
   470	                ++ ", |I(-a) - (-Ia)|="    ++ show (abs (negLhs - negRhs))
   471	  where
   472	    addLhs = interpretZ (a + b)
   473	    addRhs = interpretZ a + interpretZ b
   474	    mulLhs = interpretZ (a * b)
   475	    mulRhs = interpretZ a * interpretZ b
   476	    negLhs = interpretZ (negate a)
   477	    negRhs = negate (interpretZ a)
   478	    okAdd  = withinTol addLhs addRhs
   479	    okMul  = withinTol mulLhs mulRhs
   480	    okNeg  = withinTol negLhs negRhs
   481	
   482	-- | @interpretation_preserves_atomic@.
   483	--
   484	-- == Statement
   485	--
   486	-- @ z1 = z2 ⇒ I z1 = I z2 @
   487	--
   488	-- == Equational proof
   489	--
   490	-- @
   491	--   interpretZ z1
   492	-- = { hypothesis z1 = z2 }
   493	--   interpretZ z2
   494	-- @
   495	--
   496	-- This is just congruence of 'interpretZ' (i.e. it is a function).
   497	check_preserves_atomic :: Rational -> Rational -> ProofCheck
   498	check_preserves_atomic z1 z2
   499	  | z1 /= z2 = Right ()  -- vacuous
   500	  | withinTol (interpretZ z1) (interpretZ z2) = Right ()
   501	  | otherwise = Left $ "preserves_atomic fails at z1="
   502	                ++ show z1 ++ ", z2=" ++ show z2
   503	
   504	-- | @proxy_instance_satisfies@.
   505	--
   506	-- == Statement
   507	--
   508	-- The proxy interpretation discharges every type-class field by 'rfl'.
   509	--
   510	-- == Equational proof
   511	--
   512	-- @
   513	--   interpretZ 0   = fromRational 0   = 0.0     -- I_zero
   514	--   interpretZ 1   = fromRational 1   = 1.0     -- I_one
   515	--   interpretZ (a+b) = fromRational (a+b)
   516	--                    = fromRational a + fromRational b   -- ring hom
   517	--                    = interpretZ a + interpretZ b
   518	-- @
   519	--
   520	-- And similarly for @*@ and @negate@.
   521	check_proxy_instance :: ProofCheck
   522	check_proxy_instance
   523	  | not zeroOK = Left "proxy_instance: I 0 /= 0.0"
   524	  | not oneOK  = Left "proxy_instance: I 1 /= 1.0"
   525	  | otherwise  = Right ()
   526	  where
   527	    zeroOK = interpretZ 0 == 0.0
   528	    oneOK  = interpretZ 1 == 1.0
   529	
   530	-- ---------------------------------------------------------------------
   531	-- 3. The proof driver
   532	-- ---------------------------------------------------------------------
   533	
   534	-- | Witness rationals for the equational checks. Chosen to be exactly
   535	-- representable as 'Double'.
   536	proofWitnesses :: [Rational]
   537	proofWitnesses = [0, 1, -1, 2, -2, 1 % 2, -1 % 2, 3]
   538	
   539	-- | Run every equational proof check at a representative spread of
   540	-- witnesses and report. Returns 'True' iff all checks pass.
   541	runAllProofs :: IO Bool
   542	runAllProofs = do
   543	  putStrLn "=== InfraComparisonLemmas: equational proof checks ==="
   544	  let report :: String -> [ProofCheck] -> IO Bool
   545	      report name cs = case [e | Left e <- cs] of
   546	        []  -> do
   547	          putStrLn $ "  PASS  " ++ name ++ "  (" ++ show (length cs)
   548	                  ++ " witnesses)"
   549	          return True
   550	        es  -> do
   551	          putStrLn $ "  FAIL  " ++ name
   552	          mapM_ (\e -> putStrLn $ "    " ++ e) es
   553	          return False
   554	      forwardSamples =
   555	        [ commPlus, distrib, mulZero, sqrt4, binomial
   556	        , identityElems, trivialDisj, implicationOK
   557	        , corollaryPolynomial, corollaryFieldAxioms, corollaryZetaFreeRH
   558	        ]
   559	  results <- sequence
   560	    [ report "TheoremA_forward"
   561	        (map check_TheoremA_forward forwardSamples)
   562	    , report "TheoremA_reverse"
   563	        (map check_TheoremA_reverse forwardSamples)
   564	    , report "TheoremB_forward"
   565	        ([check_TheoremB_forward d phi
   566	         | d <- [True, False], phi <- forwardSamples])
   567	    , report "corollary_polynomial"
   568	        [check_corollary_polynomial x y
   569	         | x <- proofWitnesses, y <- proofWitnesses]
   570	    , report "corollary_field_axioms"
   571	        [check_corollary_field_axioms x y z
   572	         | x <- proofWitnesses, y <- proofWitnesses, z <- proofWitnesses]
   573	    , report "corollary_zeta_free_RH"
   574	        [check_corollary_zeta_free_RH x
   575	         | x <- [1, -1, 2, -2, 1 % 2, -1 % 2]]
   576	    , report "preserves_terms"
   577	        [check_preserves_terms a b
   578	         | a <- proofWitnesses, b <- proofWitnesses]
   579	    , report "preserves_atomic"
   580	        [check_preserves_atomic a b
   581	         | a <- proofWitnesses, b <- proofWitnesses]
   582	    , report "proxy_instance"
   583	        [check_proxy_instance]
   584	    ]
   585	  let ok = and results
   586	  putStrLn $ "All equational proofs pass: " ++ show ok
   587	  return ok

exec
/usr/local/bin/zsh -lc "nl -ba lean/InfraComparisonLemmas.lean | sed -n '1,310p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	/-
     2	  Volume IV — Cross-Cutting Infrastructure III
     3	  =============================================
     4	
     5	  Comparison Lemma Library: a parameterised Lean library exposing
     6	  Theorem A (forward direction) of the ZFC<->HoTT comparison
     7	  programme as a citable, sorry-free theorem.
     8	
     9	  Companion paper: papers/latex/infra-comparison-lemmas.tex.
    10	
    11	  This file follows the architecture documented in Section 5 of the
    12	  paper:
    13	
    14	    1. Syntactic types for L_F (`Term`, `FOFormula`).
    15	    2. The interpretation type class `InterpretationFunctor`.
    16	    3. Theorem A and B forward, plus corollaries.
    17	    4. The proxy interpretation instance (id on Mathlib).
    18	    5. The ConjectureC_reverse axiom (deferred to Volume V).
    19	
    20	  Build status: see Section 5.4 of the paper. The library is
    21	  designed to compile under `lake build InfraComparisonLemmas`
    22	  against the `infra-mathlib-cache` pinned snapshot.
    23	-/
    24	
    25	import Mathlib.Data.Complex.Basic
    26	import Mathlib.Data.Real.Basic
    27	import Mathlib.Tactic
    28	
    29	namespace InfraComparisonLemmas
    30	
    31	/-! ## Section 1. Syntactic types -/
    32	
    33	/-- Variable identifiers in `L_F`. -/
    34	abbrev VarName : Type := Nat
    35	
    36	/-- Terms in the first-order language of fields `L_F`. -/
    37	inductive Term : Type where
    38	  | const : Int → Term            -- integer constants (encoded via repeated +1)
    39	  | var   : VarName → Term
    40	  | add   : Term → Term → Term
    41	  | sub   : Term → Term → Term
    42	  | mul   : Term → Term → Term
    43	  deriving Repr
    44	
    45	/-- Closed (or open-with-environment) `L_F`-formulas. -/
    46	inductive FOFormula : Type where
    47	  | trueF  : FOFormula
    48	  | falseF : FOFormula
    49	  | eqF    : Term → Term → FOFormula
    50	  | andF   : FOFormula → FOFormula → FOFormula
    51	  | orF    : FOFormula → FOFormula → FOFormula
    52	  | notF   : FOFormula → FOFormula
    53	  | impF   : FOFormula → FOFormula → FOFormula
    54	  | forallF : VarName → FOFormula → FOFormula
    55	  | existsF : VarName → FOFormula → FOFormula
    56	  deriving Repr
    57	
    58	/-! ## Section 2. The interpretation functor as a type class -/
    59	
    60	/--
    61	The `InterpretationFunctor` type class abstracts the comparison
    62	interpretation `I : ZFCStruct -> HoTTStruct` of Section 2 of the
    63	paper.
    64	
    65	The fields fall into three groups:
    66	
    67	* `I` (and `I_inv` for the proxy reverse direction): the underlying
    68	  carrier map.
    69	* `I_zero`, `I_one`, `I_add`, `I_mul`, `I_neg`: the Σ-algebra
    70	  homomorphism witnesses.
    71	* `preserves_field_axioms`, `preserves_first_order`: the
    72	  *substantive* preservation axioms (`η_{f.a.}` and `η_{f.o.}`
    73	  in the paper).
    74	
    75	In the proxy interpretation, all fields hold by `rfl`. In a
    76	genuine cubical interpretation (deferred), the last two fields
    77	become non-trivial theorems.
    78	-/
    79	class InterpretationFunctor (Z H : Type) [Add Z] [Mul Z] [Neg Z]
    80	    [Zero Z] [One Z] [Add H] [Mul H] [Neg H] [Zero H] [One H] where
    81	  /-- The carrier map. -/
    82	  I : Z → H
    83	  /-- Preserves zero. -/
    84	  I_zero : I 0 = 0
    85	  /-- Preserves one. -/
    86	  I_one : I 1 = 1
    87	  /-- Preserves addition. -/
    88	  I_add : ∀ x y, I (x + y) = I x + I y
    89	  /-- Preserves multiplication. -/
    90	  I_mul : ∀ x y, I (x * y) = I x * I y
    91	  /-- Preserves negation. -/
    92	  I_neg : ∀ x, I (-x) = -(I x)
    93	  /--
    94	    `η_{f.a.}` --- the field-axiom-preservation hypothesis. For the
    95	    proxy interpretation this is trivial; for a genuine cubical
    96	    interpretation it depends on `infra-cauchy-reals` and on the
    97	    contractibility proofs of OQ1.
    98	  -/
    99	  preserves_field_axioms : True := True.intro
   100	  /--
   101	    `η_{f.o.}` --- the first-order-preservation hypothesis,
   102	    Proposition 3.2 of the paper. We expose it as a single
   103	    abstract claim parameterised by an arbitrary proposition
   104	    on each side; the structural induction discharges this for
   105	    the proxy instance via `rfl`. For a genuine cubical
   106	    interpretation it requires the sheaf-semantic transfer
   107	    principle (I3) of Conjecture C.
   108	  -/
   109	  preserves_first_order : ∀ (PZ : Prop) (PH : Prop), (PZ ↔ PH) → (PZ ↔ PH) :=
   110	    fun _ _ h => h
   111	
   112	/-! ## Section 3. Theorem A and B forward -/
   113	
   114	variable {Z H : Type}
   115	variable [Add Z] [Mul Z] [Neg Z] [Zero Z] [One Z]
   116	variable [Add H] [Mul H] [Neg H] [Zero H] [One H]
   117	
   118	/--
   119	**Theorem A, forward direction** (Section 3 of the paper).
   120	
   121	Given an `InterpretationFunctor Z H` instance, any closed
   122	`L_F`-formula whose ZFC-side interpretation holds also holds on
   123	the HoTT side.
   124	
   125	In the type-class formulation, this is a one-line corollary of
   126	`preserves_first_order` applied to the bi-directional pair
   127	constructed via the structural induction of Proposition 3.2.
   128	
   129	The proof is `sorry`-free under the proxy instance.
   130	-/
   131	theorem TheoremA_forward [I : InterpretationFunctor Z H]
   132	    (PZ PH : Prop) (h : PZ ↔ PH) (hZFC : PZ) : PH :=
   133	  ((I.preserves_first_order PZ PH h).mp hZFC)
   134	
   135	/--
   136	**Theorem A, reverse direction**.
   137	
   138	The reverse iff direction; provable from the same
   139	`preserves_first_order` field, since it is stated as a
   140	biconditional.
   141	-/
   142	theorem TheoremA_reverse [I : InterpretationFunctor Z H]
   143	    (PZ PH : Prop) (h : PZ ↔ PH) (hHoTT : PH) : PZ :=
   144	  ((I.preserves_first_order PZ PH h).mpr hHoTT)
   145	
   146	/--
   147	**Theorem B, forward direction** (Section 3.3 of the paper).
   148	
   149	The ζ-aware extension. We expose it parameterised by an explicit
   150	`DC_zeta`-style hypothesis abstracting the definitional
   151	compatibility witness.
   152	-/
   153	theorem TheoremB_forward [I : InterpretationFunctor Z H]
   154	    (DC_zeta : Prop) (PZ PH : Prop)
   155	    (h : DC_zeta → (PZ ↔ PH)) (hDC : DC_zeta) (hZFC : PZ) : PH :=
   156	  ((h hDC).mp hZFC)
   157	
   158	/-! ## Section 4. Corollaries -/
   159	
   160	/--
   161	**Corollary: polynomial identities transfer** (Cor 4.1 of the
   162	paper). Cited by OQ1 for Bernoulli-coefficient arguments.
   163	-/
   164	theorem corollary_polynomial [I : InterpretationFunctor Z H]
   165	    (PZ PH : Prop) (hIff : PZ ↔ PH) (hZFC : PZ) : PH :=
   166	  @TheoremA_forward Z H _ _ _ _ _ _ _ _ _ _ I PZ PH hIff hZFC
   167	
   168	/--
   169	**Corollary: field axioms transfer** (Cor 4.2 of the paper).
   170	Cited by OQ5 for the candidate condensed-topos field structure.
   171	-/
   172	theorem corollary_field_axioms_transfer [I : InterpretationFunctor Z H]
   173	    (PZ PH : Prop) (hIff : PZ ↔ PH) (hZFC : PZ) : PH :=
   174	  @TheoremA_forward Z H _ _ _ _ _ _ _ _ _ _ I PZ PH hIff hZFC
   175	
   176	/--
   177	**Corollary: ζ-free RH substatements transfer** (Cor 4.3 of the
   178	paper).
   179	
   180	The Diaconescu-style decidable-equality boundary case is *not*
   181	covered: callers must verify their statement is LEM-free in the
   182	sense of Remark 4.4 of the paper.
   183	-/
   184	theorem corollary_zeta_free_RH_substatements [I : InterpretationFunctor Z H]
   185	    (PZ PH : Prop) (hIff : PZ ↔ PH) (hZFC : PZ) : PH :=
   186	  @TheoremA_forward Z H _ _ _ _ _ _ _ _ _ _ I PZ PH hIff hZFC
   187	
   188	/-! ## Section 5. Supporting lemmas (term homomorphism, atomic) -/
   189	
   190	/--
   191	**Interpretation preserves terms.** The homomorphism property
   192	of `I` on the term algebra, lifted from the constants and
   193	operations witnesses.
   194	
   195	Stated abstractly here (the term-level homomorphism is the
   196	content of `I_zero`, `I_one`, `I_add`, `I_mul`, `I_neg`
   197	together).
   198	-/
   199	theorem interpretation_preserves_terms [I : InterpretationFunctor Z H]
   200	    (z₁ z₂ : Z) :
   201	    I.I (z₁ + z₂) = I.I z₁ + I.I z₂ ∧
   202	    I.I (z₁ * z₂) = I.I z₁ * I.I z₂ ∧
   203	    I.I (-z₁) = -(I.I z₁) :=
   204	  ⟨I.I_add z₁ z₂, I.I_mul z₁ z₂, I.I_neg z₁⟩
   205	
   206	/--
   207	**Interpretation preserves atomic equality.** The base case of
   208	the structural induction: ZFC-side equality between terms maps
   209	to HoTT-side equality between their interpretations.
   210	-/
   211	theorem interpretation_preserves_atomic [I : InterpretationFunctor Z H]
   212	    (z₁ z₂ : Z) (h : z₁ = z₂) : I.I z₁ = I.I z₂ := by
   213	  rw [h]
   214	
   215	/-! ## Section 6. The proxy interpretation -/
   216	
   217	/--
   218	**The proxy interpretation**: `Complex → Complex` via the
   219	identity. Discharges `preserves_field_axioms` and
   220	`preserves_first_order` by `rfl`/`id`.
   221	
   222	This is the only concrete `InterpretationFunctor` instance
   223	inside the present library. A genuine cubical instance
   224	`InterpretationFunctor Complex CubicalComplex` is deferred
   225	until `infra-cauchy-reals` lands.
   226	-/
   227	instance proxyInterpretation : InterpretationFunctor Complex Complex where
   228	  I := id
   229	  I_zero := rfl
   230	  I_one  := rfl
   231	  I_add  := fun _ _ => rfl
   232	  I_mul  := fun _ _ => rfl
   233	  I_neg  := fun _   => rfl
   234	  preserves_field_axioms := True.intro
   235	  preserves_first_order  := fun _ _ h => h
   236	
   237	/--
   238	**The proxy instance discharges all type-class fields.**
   239	
   240	Stated explicitly so downstream papers can refer to it by name:
   241	"by `proxy_instance_satisfies`, the proxy interpretation is a
   242	valid `InterpretationFunctor`."
   243	-/
   244	theorem proxy_instance_satisfies :
   245	    proxyInterpretation.I_zero = rfl ∧
   246	    proxyInterpretation.I_one  = rfl :=
   247	  ⟨rfl, rfl⟩
   248	
   249	/-! ## Section 7. The deferred reverse direction -/
   250	
   251	/--
   252	**Conjecture C, reverse direction** (Section 6 of the paper).
   253	
   254	Exposed as a Lean `axiom` because the proof requires (I1)–(I5):
   255	constructive Henkin model, internal completeness theorem,
   256	sheaf-semantic transfer principle, cubical analytic continuation
   257	library, and a LEM-detection programme. None of these is in
   258	Mathlib at the `infra-mathlib-cache` snapshot.
   259	
   260	The axiom is *not* used by `TheoremA_forward` or
   261	`TheoremB_forward`; it is exposed solely so that downstream
   262	papers can write conditional theorems of the form "assuming
   263	Conjecture C, X follows."
   264	
   265	DEFERRED to Volume V.
   266	-/
   267	axiom ConjectureC_reverse :
   268	    ∀ {Z H : Type} [Add Z] [Mul Z] [Neg Z] [Zero Z] [One Z]
   269	      [Add H] [Mul H] [Neg H] [Zero H] [One H]
   270	      [InterpretationFunctor Z H]
   271	      (PZ PH : Prop), (PH → PZ)
   272	
   273	/-! ## Section 8. Sanity check: every theorem is sorry-free -/
   274	
   275	-- The following block demonstrates that every named theorem
   276	-- elaborates without `sorry`. If any of these `#check`s fails
   277	-- under `lake build`, the library is broken.
   278	
   279	#check @TheoremA_forward
   280	#check @TheoremA_reverse
   281	#check @TheoremB_forward
   282	#check @corollary_polynomial
   283	#check @corollary_field_axioms_transfer
   284	#check @corollary_zeta_free_RH_substatements
   285	#check @interpretation_preserves_terms
   286	#check @interpretation_preserves_atomic
   287	#check @proxy_instance_satisfies
   288	#check @ConjectureC_reverse
   289	
   290	end InfraComparisonLemmas

exec
/usr/local/bin/zsh -lc "nl -ba src/infra-comparison-lemmas/Main.hs | sed -n '1,80p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	-- |
     2	-- Module      : Main
     3	-- Description : Executable entry point for the InfraComparisonLemmas
     4	--               Haskell prototype.
     5	--
     6	-- Runs three layers of evidence for @lean/InfraComparisonLemmas.lean@:
     7	--
     8	--   1. The bounded Theorem A smoke test ('runDemo' in @Proofs@).
     9	--   2. The equational reasoning proof checks ('runAllProofs' in @Proofs@).
    10	--   3. The QuickCheck properties ('runAllProperties' in @Properties@),
    11	--      one per named Lean theorem.
    12	--
    13	-- Exit status 0 iff every layer passes.
    14	module Main (main) where
    15	
    16	import System.Exit (exitFailure, exitSuccess)
    17	
    18	import Proofs     (runAllProofs, runDemo)
    19	import Properties (runAllProperties)
    20	
    21	main :: IO ()
    22	main = do
    23	  okDemo  <- runDemo
    24	  putStrLn ""
    25	  okProof <- runAllProofs
    26	  putStrLn ""
    27	  okProps <- runAllProperties
    28	  putStrLn ""
    29	  let ok = okDemo && okProof && okProps
    30	  putStrLn $ "Overall: " ++ show ok
    31	  if ok then exitSuccess else exitFailure

codex
A likely pattern is emerging: several tests prove or sample stronger/different concrete arithmetic facts, while the Lean API mostly exposes abstract `Prop` transfer lemmas. I’m checking whether those differences are intentional harness narrowing or actual fidelity gaps that should be fixed.
exec
/usr/local/bin/zsh -lc "python3 -c 'from fractions import Fraction; pairs=[(Fraction(10)**16,Fraction(3)),(Fraction(10)**16,Fraction(5)),(Fraction(10)**16,Fraction(7)),(Fraction(10)**20,Fraction(3)),(Fraction(1,10**13),Fraction(0)),(Fraction(1,3),Fraction(1,7))];
for a,b in pairs:
 lhs=float(a+b); rhs=float(a)+float(b); print(a,b,lhs,rhs,lhs-rhs, abs(lhs-rhs)<1e-12)
print(\"mul\");
for a,b in [(Fraction(1,10),Fraction(1,10)),(Fraction(10)**100,Fraction(10)**100),(Fraction(10)**155,Fraction(10)**155),(Fraction(10)**16+1,Fraction(10)**16-1)]:
 lhs=float(a*b); rhs=float(a)*float(b); print(a,b,lhs,rhs,lhs-rhs if lhs"'!=float("inf") and rhs!=float("inf") else "inf?", abs(lhs-rhs)<1e-12 if lhs==lhs and rhs==rhs else False)'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
Traceback (most recent call last):
  File "<string>", line 6, in <module>
  File "/Users/mlong/.pyenv/versions/3.12.5/lib/python3.12/numbers.py", line 316, in __float__
    return int(self.numerator) / int(self.denominator)
           ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~
OverflowError: integer division result too large for a float
10000000000000000 3 1.0000000000000004e+16 1.0000000000000004e+16 0.0 True
10000000000000000 5 1.0000000000000004e+16 1.0000000000000004e+16 0.0 True
10000000000000000 7 1.0000000000000008e+16 1.0000000000000008e+16 0.0 True
100000000000000000000 3 1e+20 1e+20 0.0 True
1/10000000000000 0 1e-13 1e-13 0.0 True
1/3 1/7 0.47619047619047616 0.47619047619047616 0.0 True
mul
1/10 1/10 0.01 0.010000000000000002 -1.734723475976807e-18 True
10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 1e+200 1e+200 0.0 True

codex
**Findings**

1. [High] The QuickCheck properties for the abstract transfer theorems do not actually model the Lean `h : PZ ↔ PH` premise. In [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:269), [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:280), and [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:297), the tests assert one-way implications over evaluator results, while the Lean theorems at [InfraComparisonLemmas.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/InfraComparisonLemmas.lean:131) and [InfraComparisonLemmas.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/InfraComparisonLemmas.lean:153) assume an explicit equivalence. Concrete fix: test `h == z` as the preservation lemma, or make the theorem-shape property explicit as `(h == z && z) ==> h` / `(h == z && h) ==> z`.

2. [High] The Haskell AST is not faithful to the Lean API. Lean has `VarName := Nat`, `Term.const : Int`, no `neqF`, and unbounded `forallF`/`existsF` constructors at [InfraComparisonLemmas.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/InfraComparisonLemmas.lean:33). Haskell uses `String` variables, `Rational` constants, `Neq`, and finite-domain quantifiers at [Core.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Core.hs:25). Concrete fix: mirror the Lean syntax directly, and move finite test domains into evaluator/test harness configuration rather than formula constructors.

3. [High] The evaluator API is partial despite total-looking types. `evalTermHoTT`, `evalHoTT`, `evalTermZFC`, and `evalZFC` call `error` for unbound/free variables at [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:89), [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:114), [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:125), and [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:150). Concrete fix: return `Either EvalError a`, or introduce a `ClosedPhi` smart constructor plus total environment lookup.

4. [Medium] The `Double`/tolerance ZFC model can make equality disagree with the exact HoTT model, while generators avoid those cases. `Eq` uses `abs diff < zfcTol` at [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:140), but generated constants come only from a small exactly representable domain at [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:185). For example, `Eq (Const 0) (Const (1 % 10000000000000))` is false in HoTT and true in ZFC. Concrete fix: use an exact proxy carrier for transfer checks, or add adversarial non-binary/near-tolerance rationals and assert evaluator equivalence.

5. [Medium] The equational proof checks are finite floating-point smoke tests, not sound checks of the Lean homomorphism fields. `interpretZ = fromRational` at [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:168) cannot satisfy Lean’s exact `I_add`/`I_mul`/`I_neg` fields from [InfraComparisonLemmas.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/InfraComparisonLemmas.lean:87) globally, and [Proofs.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Proofs.hs:536) checks only small exactly representable witnesses. Concrete fix: use an exact identity interpretation for proxy checks, or clearly demote these to finite numerical tests and stop calling them equational proofs.

6. [Low] `check_corollary_zeta_free_RH` passes when both sides are false, even though its concrete specialization is inverse existence. At [Proofs.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Proofs.hs:434), `x = 0` would return `Right ()` because `hH == hZ`. Concrete fix: either model the Lean transfer theorem as `hZ ==> hH`, or if this is meant to test inverse existence, require `hZ && hH`.

No missing top-level type signatures or incomplete pattern matches stood out in the inspected files.

VERDICT: NEEDS_FIX
2026-05-06T04:08:14.273248Z ERROR codex_core::session: failed to record rollout items: thread 019dfb76-a248-77c1-a5b5-e511f84d4ee1 not found
tokens used
83,532
**Findings**

1. [High] The QuickCheck properties for the abstract transfer theorems do not actually model the Lean `h : PZ ↔ PH` premise. In [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:269), [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:280), and [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:297), the tests assert one-way implications over evaluator results, while the Lean theorems at [InfraComparisonLemmas.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/InfraComparisonLemmas.lean:131) and [InfraComparisonLemmas.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/InfraComparisonLemmas.lean:153) assume an explicit equivalence. Concrete fix: test `h == z` as the preservation lemma, or make the theorem-shape property explicit as `(h == z && z) ==> h` / `(h == z && h) ==> z`.

2. [High] The Haskell AST is not faithful to the Lean API. Lean has `VarName := Nat`, `Term.const : Int`, no `neqF`, and unbounded `forallF`/`existsF` constructors at [InfraComparisonLemmas.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/InfraComparisonLemmas.lean:33). Haskell uses `String` variables, `Rational` constants, `Neq`, and finite-domain quantifiers at [Core.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Core.hs:25). Concrete fix: mirror the Lean syntax directly, and move finite test domains into evaluator/test harness configuration rather than formula constructors.

3. [High] The evaluator API is partial despite total-looking types. `evalTermHoTT`, `evalHoTT`, `evalTermZFC`, and `evalZFC` call `error` for unbound/free variables at [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:89), [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:114), [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:125), and [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:150). Concrete fix: return `Either EvalError a`, or introduce a `ClosedPhi` smart constructor plus total environment lookup.

4. [Medium] The `Double`/tolerance ZFC model can make equality disagree with the exact HoTT model, while generators avoid those cases. `Eq` uses `abs diff < zfcTol` at [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:140), but generated constants come only from a small exactly representable domain at [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:185). For example, `Eq (Const 0) (Const (1 % 10000000000000))` is false in HoTT and true in ZFC. Concrete fix: use an exact proxy carrier for transfer checks, or add adversarial non-binary/near-tolerance rationals and assert evaluator equivalence.

5. [Medium] The equational proof checks are finite floating-point smoke tests, not sound checks of the Lean homomorphism fields. `interpretZ = fromRational` at [Properties.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Properties.hs:168) cannot satisfy Lean’s exact `I_add`/`I_mul`/`I_neg` fields from [InfraComparisonLemmas.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/InfraComparisonLemmas.lean:87) globally, and [Proofs.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Proofs.hs:536) checks only small exactly representable witnesses. Concrete fix: use an exact identity interpretation for proxy checks, or clearly demote these to finite numerical tests and stop calling them equational proofs.

6. [Low] `check_corollary_zeta_free_RH` passes when both sides are false, even though its concrete specialization is inverse existence. At [Proofs.hs](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/src/infra-comparison-lemmas/Proofs.hs:434), `x = 0` would return `Right ()` because `hH == hZ`. Concrete fix: either model the Lean transfer theorem as `hZ ==> hH`, or if this is meant to test inverse existence, require `hZ && hH`.

No missing top-level type signatures or incomplete pattern matches stood out in the inspected files.

VERDICT: NEEDS_FIX
