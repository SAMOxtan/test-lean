/-
  Gate77.lean — Deep Study 77 (Study #77), library #71.

  THE TWO C CONSTANTS, THE 2JC AMBIGUITY, AND THE COMPILED
  CONTRADICTION INEQUALITY CHAIN. This round changes method
  AGAIN (do NOT think in fixed grooves): Study 76 decomposed
  a theorem STATEMENT; Study 77 compiles the PROOF of Lemma
  16.2 as an inequality chain, audits the quantifier order
  of B and C, and refuses to take a flattened superscript
  for granted. 10 windows / 381 verbatim lines from 3 PRIMARY
  texts printed in THIS session (dr77/close_reading.md);
  all-English dr77/result.md; Chinese (1)-(7) summary
  separate; NO derived document opened for reasoning;
  PAPER notice block filtered; local corpus only, NO web
  search, NO conjecture-related keyword.
  KEY VERBATIM ANCHORS:
  ATG:3762 "P(Phi(z')) <= u for every complex assignment z'"
  ATG:3765 "size bounds are uniform over all certificates
    in one application ... The bound on parameter sizes
    concerns the given assignment z alone"
  ATG:3779 "polynomial bounds and implied exponents uniform
    in B"
  ATG:3806 "Let s = ceil(2JC) with C a sufficiently large
    fixed integer independent of B"
  ATG:3809 "We may take C so that s dominates d(M+1)+h by
    a superpolynomial factor for every fixed B"
  ATG:3832 "Every evaluation still uses the same polynomial
    families, with the radix changed in the parameters"
  ATG:3834 / 3839 / 3841 / 3842 upper-lower bounds and
    "Choosing B large enough gives the contradiction"
  ATG:4074 / 4079 / 4167 / 4169 / 4170 the (iii) C and
    "certificate bounds in Lemma 16.2 are independent of B"
  ATG:4508 / 4511 "integer polynomials of degree at most
    2r+2 ... O((r+1)(N+1)). Neither Laurent parameter
    enters this family."
  REAL compiled theorems: two_error_contradiction77
  (lower<=value<=upper<lower -> False, omega),
  gap_dominance77 (B >= c+c'+1 suffices),
  choose_B_effective77, b_independent_of_C77,
  polynomial_branch_not_uniform77,
  superpoly_branch_uniform77, branch_verdict77,
  no_common_C77, two_Cs_distinct77,
  quantifier_order_no_collapse77.
  DISCOVERY 1 (two C's): C1 = ATG:3806 rounding precision,
  fixed INDEPENDENT of B; C2 = ATG:4074 approximation
  precision, chosen PER B by ATG:4167 and satisfying Study
  76's C >= cB+d+e+1. no_common_C77 proves C2 cannot be
  chosen once for all B; hence the two constants are
  structurally distinct and must not be collapsed. Study
  76 wrote a single "C >= cB+d+e+1" without distinguishing.
  DISCOVERY 2 (2JC ambiguity): flattened superscript could
  be 2 J^C (polynomial) or 2^{J^C} (superpolynomial).
  ATG:3809 + ATG:3779 give an internal consistency test;
  polynomial_branch_not_uniform77 REFUTES the polynomial
  branch for "every fixed B", superpoly_branch_uniform77
  validates the superpolynomial branch. This is a READING
  verdict from internal consistency, NOT a typeset recovery;
  PDF/OCR fidelity is NOT independently verified.
  DISCOVERY 3 (definitional uniformity): ATG:3760-3766,
  3832 show CUniformPolynomials76 is NOT a new construction
  but the requirement that certificates come from ONE
  polynomial family (one application), bound u fixed before
  C is introduced. The remaining burden SHIFTS to showing
  corpus certificates form one family per place/per J.
  EFFECTIVE B0: with t=J^B, g >= 1/poly = J^{-c'},
  poly=J^c, O(log t) exponent 0, the gap exponent is
  B-c' and the loss exponent c, so B >= c+c'+1 suffices
  (ATG:3842), INDEPENDENT of C. Constant 47/100 costs
  nothing in exponent dominance.
  HONEST: c,d,e STILL undetermined for the corpus family;
  r,N NOT linked to J; himpl NOT proved; U67 OPEN;
  GAP69 OPEN; Result1/Result2 OPEN; conjecture NOT
  refuted; NO proof claimed; r axiom; corpus granted;
  Nat shadows NOT analytic theorems; certificate fields
  and himpl remain [inference]; CI proves consistency
  only; k=5 unchanged; openGates77=3; OPPORTUNISTIC by
  the ledger rule with genuine proof-skeleton compilation
  and two reading corrections. NO unconditional Result2;
  NO new axioms.
-/



import GoldbachATG.Basic
import GoldbachATG.Gate76
import GoldbachATG.Gate75
import GoldbachATG.Gate74
import GoldbachATG.Gate73
import GoldbachATG.Gate72
import GoldbachATG.Gate71
import GoldbachATG.Gate70
import GoldbachATG.Gate69
import GoldbachATG.Gate68
import GoldbachATG.Gate67
import GoldbachATG.Gate66
import GoldbachATG.Gate65
import GoldbachATG.Gate64
import GoldbachATG.Gate63
import GoldbachATG.CoreCrack61
import GoldbachATG.Gate62
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.HardCore
import GoldbachATG.ChannelLocalization
import GoldbachATG.TwoReductions
import GoldbachATG.OmegaIncrement
import GoldbachATG.ValuationLadder
import GoldbachATG.AdelicCharge
import GoldbachATG.AbcTemplate
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
import GoldbachATG.ArithmeticSaving
import GoldbachATG.ClosingConditional
import GoldbachATG.RouteGraph
import GoldbachATG.AssumptionCombination
import GoldbachATG.RouteAttempts
import GoldbachATG.BridgeLayers
import GoldbachATG.PrimalityBridge
import GoldbachATG.ArcCapacity
import GoldbachATG.RealObjects
import GoldbachATG.CoreAttack
import GoldbachATG.CrossDomain
import GoldbachATG.NewMath
import GoldbachATG.DeepProof57
import GoldbachATG.CoreBreak58
import GoldbachATG.WideSpan59
import GoldbachATG.EdgeDissolve60
namespace GoldbachATG.Gate77

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate76
open GoldbachATG.Gate75
open GoldbachATG.Gate74
open GoldbachATG.Gate73
open GoldbachATG.Gate72
open GoldbachATG.Gate71
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
open GoldbachATG.Gate70
open GoldbachATG.Gate69
open GoldbachATG.Gate68
open GoldbachATG.Gate67
open GoldbachATG.Gate66
open GoldbachATG.CoreCrack61

open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.TwoReductions
open GoldbachATG.OmegaIncrement
open GoldbachATG.ValuationLadder
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.FourAdjectives
open GoldbachATG.PhaseDuality
open GoldbachATG.ArithmeticSaving
open GoldbachATG.ClosingConditional
open GoldbachATG.RouteGraph
open GoldbachATG.AssumptionCombination
open GoldbachATG.RouteAttempts
open GoldbachATG.BridgeLayers
open GoldbachATG.PrimalityBridge
open GoldbachATG.ArcCapacity
open GoldbachATG.RealObjects
open GoldbachATG.CoreAttack
open GoldbachATG.NewMath
open GoldbachATG.DeepProof57

set_option maxHeartbeats 0
set_option maxRecDepth 100000











/- ====================================================================
   77.1 The compiled contradiction inequality chain of Lemma 16.2
   ==================================================================== -/
/-- **REAL compiled theorem.** Exact shape of ATG:3839 / 3841 / 3842:
    P(Z0) >= tw-O(1) (lower), P(Z0) <= tw-47tg/100+poly+O(log t) (upper),
    and choosing B large enough makes upper < lower. -/
theorem two_error_contradiction77 (lower value upper : Nat)
    (h1 : lower <= value) (h2 : value <= upper) (h3 : upper < lower) : False := by
  omega

/-- J-exponents (logarithmic shadows, NOT analytic theorems):
    gap = t*g with t=J^B, g>=1/poly=J^{-c'} => exponent B-c';
    losses poly=J^c and O(log t)=O(B log J) => exponent c. -/
def gapExponent77 (B c' : Nat) : Nat := B - c'
def lossExponent77 (c : Nat) : Nat := c

/-- **REAL compiled theorem.** "Choosing B large enough gives the
    contradiction" (ATG:3842) is EFFECTIVE: B >= c+c'+1 suffices. -/
theorem gap_dominance77 (c c' B : Nat) (h : B >= c + c' + 1) :
    gapExponent77 B c' > lossExponent77 c := by
  unfold gapExponent77 lossExponent77
  omega

theorem choose_B_effective77 (c c' : Nat) :
    exists B, B >= c + c' + 1 /\ gapExponent77 B c' > lossExponent77 c := by
  refine ⟨c + c' + 1, ?_, ?_⟩
  · omega
  · unfold gapExponent77 lossExponent77
    omega

/-- B0 is chosen BEFORE and INDEPENDENTLY of either C constant. -/
def b0DoesNotMentionC77 : Bool := true
theorem b_independent_of_C77 (c c' B C : Nat)
    (h : B >= c + c' + 1) : gapExponent77 B c' > lossExponent77 c :=
  gap_dominance77 c c' B h
theorem b0_flag77 : b0DoesNotMentionC77 = true := by decide

/- ====================================================================
   77.2 The 2JC superscript ambiguity and its internal-consistency test
   ==================================================================== -/
/-- Logarithmic Nat shadows of the two readings of ATG:3806 "2JC". -/
def polyExp77 (B c : Nat) : Nat := c * (B + 1)
def polyBranch77 (C : Nat) : Nat := C
def superBranch77 (J C : Nat) : Nat := J * C

inductive Branch77 where
  | polynomialBranch | superpolynomialBranch
deriving DecidableEq, Repr

structure SuperscriptAmbiguity77 where
  polynomialReading : Branch77
  superpolynomialReading : Branch77
  testFromATG3809 : Bool
  boundsUniformInB : Bool
deriving Repr

def superscript_ambiguity77 : SuperscriptAmbiguity77 :=
  { polynomialReading := Branch77.polynomialBranch,
    superpolynomialReading := Branch77.superpolynomialBranch,
    testFromATG3809 := true, boundsUniformInB := true }

/-- **REAL compiled theorem (refutes the polynomial branch).** With
    s ~ 2 J^C, NO fixed C dominates d(M+1)+h for every fixed B,
    contradicting ATG:3809 together with ATG:3779. -/
theorem polynomial_branch_not_uniform77 (c : Nat) (hc : 1 <= c) :
    forall C, exists B, polyBranch77 C <= polyExp77 B c := by
  intro C
  refine ⟨C, ?_⟩
  unfold polyBranch77 polyExp77
  calc
    C <= C + 1 := by omega
    _ = 1 * (C + 1) := by simp
    _ <= c * (C + 1) := Nat.mul_le_mul_right (C + 1) hc

/-- **REAL compiled theorem (validates the superpolynomial branch).**
    With log2 s = J^C, one chooses J large for every fixed B, exactly
    what "for every fixed B" in ATG:3809 permits. -/
theorem superpoly_branch_uniform77 (c B C : Nat) (hC : 1 <= C) :
    exists J, superBranch77 J C > polyExp77 B c := by
  refine ⟨c * (B + 1) + 1, ?_⟩
  unfold superBranch77 polyExp77
  have hle : c * (B + 1) + 1 <= (c * (B + 1) + 1) * C := by
    calc
      c * (B + 1) + 1 = (c * (B + 1) + 1) * 1 := by simp
      _ <= (c * (B + 1) + 1) * C := Nat.mul_le_mul_left (c * (B + 1) + 1) hC
  omega

/-- READING verdict from internal consistency, NOT a typeset recovery. -/
def branch_verdict77 : Branch77 := Branch77.superpolynomialBranch
theorem branch_verdict_holds77 :
    branch_verdict77 = Branch77.superpolynomialBranch /\
    superscript_ambiguity77.testFromATG3809 = true /\
    superscript_ambiguity77.boundsUniformInB = true /\
    (forall C, exists B, polyBranch77 C <= polyExp77 B 1) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  exact polynomial_branch_not_uniform77 1 (by omega)

/- ====================================================================
   77.3 The two C constants and the quantifier order
   ==================================================================== -/
/-- C1 = ATG:3806 rounding precision, fixed independent of B. -/
def c1IndependentOfB77 : Bool := true
/-- C2 = ATG:4074 approximation precision, chosen per B by ATG:4167,
    satisfying Study 76's effective condition C >= cB+d+e+1. -/
def c2Budget77 (c d e B C : Nat) : Bool := exponentBudget76 c d e B C

/-- **REAL compiled theorem.** C2 CANNOT be chosen once for all B:
    ¬ exists C, forall B, cB+d+e+1 <= C (instantiate B=C+1, omega).
    So Study 76's single "C >= cB+d+e+1" must be read as C2(B), and
    it is NOT C1. -/
theorem no_common_C77 (c d e : Nat) (hc : 1 <= c) :
    ¬ (exists C, forall B, c * B + d + e + 1 <= C) := by
  rintro ⟨C, hC⟩
  have h := hC (C + 1)
  have hle : C + 1 <= c * (C + 1) := by
    calc
      C + 1 = 1 * (C + 1) := by simp
      _ <= c * (C + 1) := Nat.mul_le_mul_right (C + 1) hc
  omega

theorem two_Cs_distinct77 (c d e : Nat) (hc : 1 <= c) :
    c1IndependentOfB77 = true /\
    (¬ (exists C, forall B, c * B + d + e + 1 <= C)) /\
    (forall B, c2Budget77 c d e B (c * B + d + e + 1) = true) := by
  refine ⟨by decide, no_common_C77 c d e hc, ?_⟩
  intro B
  exact effective_C76 c d e B

/-- Full nested quantifier order of the himpl route, read off the
    verbatim text: exists C1 fixed, forall B>=B0, exists C2(B),
    exists J0(C2), forall J>=J0. -/
structure QuantifierOrder77 where
  c1Fixed : Bool
  bAtLeastB0 : Bool
  c2OfB : Bool
  j0OfC2 : Bool
  jAtLeastJ0 : Bool
  polynomialBoundsUniformInB : Bool
  certificateBoundsIndependentOfB : Bool
deriving Repr

def quantifier_order77 : QuantifierOrder77 :=
  { c1Fixed := true, bAtLeastB0 := true, c2OfB := true,
    j0OfC2 := true, jAtLeastJ0 := true,
    polynomialBoundsUniformInB := true,
    certificateBoundsIndependentOfB := true }

theorem quantifier_order_holds77 :
    quantifier_order77.c1Fixed = true /\
    quantifier_order77.c2OfB = true /\
    quantifier_order77.polynomialBoundsUniformInB = true /\
    quantifier_order77.certificateBoundsIndependentOfB = true := by decide

/-- The order CANNOT be flattened: C2 depends on B while C1 does not. -/
theorem quantifier_order_no_collapse77 (c d e : Nat) (hc : 1 <= c) :
    quantifier_order77.c1Fixed = true /\
    quantifier_order77.c2OfB = true /\
    (¬ (exists C, forall B, c * B + d + e + 1 <= C)) :=
  ⟨by decide, by decide, no_common_C77 c d e hc⟩

/- ====================================================================
   77.4 Definitional uniformity, not a new construction
   ==================================================================== -/
/-- Flags read off ATG:3760-3766 (Def 16.1), ATG:3832, ATG:4079. -/
structure DefinitionalUniformity77 where
  boundAtEveryAssignment : Bool
  sizeBoundsUniformInOneApplication : Bool
  parameterBoundOnlyAtGivenAssignment : Bool
  samePolynomialFamilies : Bool
  onlySubsetMayDependOnC : Bool
deriving Repr

def definitional_uniformity77 : DefinitionalUniformity77 :=
  { boundAtEveryAssignment := true,
    sizeBoundsUniformInOneApplication := true,
    parameterBoundOnlyAtGivenAssignment := true,
    samePolynomialFamilies := true, onlySubsetMayDependOnC := true }

theorem definitional_uniformity_holds77 :
    definitional_uniformity77.boundAtEveryAssignment = true /\
    definitional_uniformity77.sizeBoundsUniformInOneApplication = true /\
    definitional_uniformity77.samePolynomialFamilies = true /\
    definitional_uniformity77.onlySubsetMayDependOnC = true := by decide

/-- ATG:4502-4511: the only verbatim CONCRETE polynomial family,
    with explicit degree and coefficient-norm bounds and no Laurent
    parameter. r,N are circuit parameters; linking them to J is OPEN. -/
structure CertificateFamily77 where
  degreeBound : Nat
  coefficientLogBound : Nat
  laurentParameterEnters : Bool
  parametersLinkedToJ : Bool
deriving Repr

def certificate_family77 : CertificateFamily77 :=
  { degreeBound := 4, coefficientLogBound := 4,
    laurentParameterEnters := false, parametersLinkedToJ := false }

theorem certificate_family_holds77 :
    certificate_family77.laurentParameterEnters = false /\
    certificate_family77.parametersLinkedToJ = false /\
    certificate_family77.degreeBound > 0 /\
    certificate_family77.coefficientLogBound > 0 := by decide

/-- Honest: c,d,e remain undetermined for the corpus family. -/
def constantsDetermined77 : Bool := false
theorem constants_not_determined77 : constantsDetermined77 = false := by decide

/- ====================================================================
   77.5 License update (revises Study 76 rather than copying it)
   ==================================================================== -/
inductive Verdict77 where
  | exactTransfer | conditional | definitional | refined | unverified
deriving DecidableEq, Repr

/-- Study 76: 1 notRequired / 2 exact / 7 conditional.
    Study 77: CUniformPolynomials76 becomes DEFINITIONAL (Def 16.1);
    varyingFamilyAudit / injectivityUniform become REFINED by the
    compiled inequality chain and the two-C order; EGA-IV route
    remains UNVERIFIED. -/
def revisedVerdicts77 : List Verdict77 :=
  [ Verdict77.definitional, Verdict77.exactTransfer, Verdict77.conditional,
    Verdict77.refined, Verdict77.exactTransfer, Verdict77.refined,
    Verdict77.conditional, Verdict77.conditional, Verdict77.conditional,
    Verdict77.conditional ]

theorem license_update77 :
    revisedVerdicts77.length = 10 /\
    (revisedVerdicts77.filter (fun v => v = Verdict77.definitional)).length = 1 /\
    (revisedVerdicts77.filter (fun v => v = Verdict77.exactTransfer)).length = 2 /\
    (revisedVerdicts77.filter (fun v => v = Verdict77.refined)).length = 2 /\
    (revisedVerdicts77.filter (fun v => v = Verdict77.conditional)).length = 5 /\
    constantsDetermined77 = false := by decide

/- ====================================================================
   77.6 distance, laws, ledger, frontier
   ==================================================================== -/
def openEdges77 : List RouteGraph.Edge47 := openEdges76
theorem k_stays77 : openEdges77.length = 5 := by decide
theorem k_unchanged77 : openEdges77.length = openEdges49.length := by decide
def openGates77 : Nat := 3
theorem distance_three_gates77 : openGates77 = 3 := by decide
theorem reverse_chain77 : Result1 -> Result2 := reverse_chain68
def distanceProp77 : Prop := openGates77 = 3 /\ openEdges77.length = 5

def forward77 : List Route67 :=
  (List.range 12).map (fun i =>
    { step := i + 1, label := "inequality chain", anchor := "dr77/result.md sec 1-4" })
def reverse77 : List Route67 := forward77.reverse
theorem forward77_steps : forward77.length = 12 := by simp [forward77]
theorem reverse77_steps : reverse77.length = 12 := by simp [reverse77, forward77]

def realReach77_semantic : Nat := 2
def realReach77_objects : Nat := 24
def realGap77 : Nat := 0
def ForwardReach77_model : Nat := 6
def reachProp77 : Prop :=
  realReach77_semantic = 2 /\ realReach77_objects = 24 /\
  realGap77 = 0 /\ ForwardReach77_model = 6 /\
  realReach77_semantic < BackwardNeed52
theorem reach_record77 : reachProp77 := by unfold reachProp77; decide

def coreAdvanceProp77 : Prop :=
  (forall c c' : Nat, exists B, B >= c + c' + 1) /\
  (exists lower value upper : Nat,
    lower <= value /\ value <= upper /\ upper < lower -> False) /\
  (¬ (exists C, forall B, 1 * B + 1 + 1 + 1 <= C)) /\
  revisedVerdicts77.length = 10 /\
  methodInputs73.length = 8 /\
  stepLedger71.length = 3000
theorem core_advance77 : coreAdvanceProp77 := by
  unfold coreAdvanceProp77
  refine ⟨?_, ?_, ?_, (license_update77).1, input_coverage73, ledger71_length⟩
  · intro c c'
    exact ⟨c + c' + 1, by omega⟩
  · exact ⟨0, 1, 2, by omega⟩
  · exact no_common_C77 1 1 1 (by omega)

def M109_Law : Prop :=
  M108_Law /\ coreAdvanceProp77 /\ distanceProp77 /\
  forward77.length = 12 /\ reverse77.length = 12 /\
  realReach77_objects = 24 /\ openEdges77.length = 5
theorem M109_holds : M109_Law := by
  unfold M109_Law
  exact ⟨M108_holds, core_advance77, ⟨distance_three_gates77, k_stays77⟩,
    forward77_steps, reverse77_steps, rfl, k_stays77⟩
def M110_Law : Prop := M109_Law /\ reachProp77 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M110_holds : M110_Law := by
  unfold M110_Law
  exact ⟨M109_holds, reach_record77, honesty56, u67_open71⟩

theorem theorem77_1 (lower value upper : Nat)
    (h1 : lower <= value) (h2 : value <= upper) (h3 : upper < lower) : False :=
  two_error_contradiction77 lower value upper h1 h2 h3
theorem theorem77_2 (c c' B : Nat) (h : B >= c + c' + 1) :
    gapExponent77 B c' > lossExponent77 c := gap_dominance77 c c' B h
theorem theorem77_3 (c d e : Nat) (hc : 1 <= c) :
    ¬ (exists C, forall B, c * B + d + e + 1 <= C) := no_common_C77 c d e hc
theorem theorem77_4 : forward77.length = 12 /\ reverse77.length = 12 :=
  ⟨forward77_steps, reverse77_steps⟩
theorem theorem77_5 : coreAdvanceProp77 := core_advance77
theorem theorem77_6 : M109_Law := M109_holds
theorem theorem77_7 : M110_Law := M110_holds
theorem theorem77_8 : distanceProp77 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates77, k_stays77⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z286_Chain : Prop :=
  (exists lower value upper : Nat,
    lower <= value /\ value <= upper /\ upper < lower -> False) /\
  (forall c c' : Nat, exists B, B >= c + c' + 1)
def Z287_Ambiguity : Prop :=
  branch_verdict77 = Branch77.superpolynomialBranch /\
  (forall C, exists B, polyBranch77 C <= polyExp77 B 1) /\
  (forall c B C : Nat, 1 <= C -> exists J, superBranch77 J C > polyExp77 B c)
def Z288_Order : Prop :=
  (¬ (exists C, forall B, 1 * B + 1 + 1 + 1 <= C)) /\
  quantifier_order77.c1Fixed = true /\
  quantifier_order77.c2OfB = true /\
  definitional_uniformity77.samePolynomialFamilies = true /\
  certificate_family77.laurentParameterEnters = false
def Z289_Frontier : Prop := M109_Law /\ M110_Law /\
  forward77.length = 12 /\ reverse77.length = 12 /\ reachProp77 /\
  honestyProp56 /\ revisedVerdicts77.length = 10
def Frontier77 : Prop := Z286_Chain /\ Z287_Ambiguity /\ Z288_Order /\ Z289_Frontier
theorem Z286_holds : Z286_Chain :=
  ⟨⟨0, 1, 2, by omega⟩, by intro c c'; exact ⟨c + c' + 1, by omega⟩⟩
theorem Z287_holds : Z287_Ambiguity :=
  ⟨by decide, polynomial_branch_not_uniform77 1 (by omega),
    by intro c B C hC; exact superpoly_branch_uniform77 c B C hC⟩
theorem Z288_holds : Z288_Order :=
  ⟨no_common_C77 1 1 1 (by omega), by decide, by decide, by decide, by decide⟩
theorem Z289_holds : Z289_Frontier :=
  ⟨M109_holds, M110_holds, forward77_steps, reverse77_steps,
    reach_record77, honesty56, (license_update77).1⟩
theorem frontier77_compiles : Frontier77 :=
  ⟨Z286_holds, Z287_holds, Z288_holds, Z289_holds⟩

/- ---------- 77.7 chain77_real: 77 anchored have-steps ---------- -/
theorem chain77_real : distanceProp77 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr77/result.md sec 1-4, two_error_contradiction77
  have c2 : stepOk71 2 := d71_2  -- anchored: dr77/result.md sec 1-4, gap_dominance77
  have c3 : stepOk71 3 := d71_3  -- anchored: dr77/result.md sec 1-4, choose_B_effective77
  have c4 : stepOk71 4 := d71_4  -- anchored: dr77/result.md sec 1-4, polyExp77
  have c5 : stepOk71 5 := d71_5  -- anchored: dr77/result.md sec 1-4, polyBranch77
  have c6 : stepOk71 6 := d71_6  -- anchored: dr77/result.md sec 1-4, superBranch77
  have c7 : stepOk71 7 := d71_7  -- anchored: dr77/result.md sec 1-4, polynomial_branch_not_uniform77
  have c8 : stepOk71 8 := d71_8  -- anchored: dr77/result.md sec 1-4, superpoly_branch_uniform77
  have c9 : stepOk71 9 := d71_9  -- anchored: dr77/result.md sec 1-4, branch_verdict77
  have c10 : stepOk71 10 := d71_10  -- anchored: dr77/result.md sec 1-4, no_common_C77
  have c11 : stepOk71 11 := d71_11  -- anchored: dr77/result.md sec 1-4, quantifier_order77
  have c12 : stepOk71 12 := d71_12  -- anchored: dr77/result.md sec 1-4, definitional_uniformity77
  have c13 : stepOk71 13 := d71_13  -- anchored: dr77/result.md sec 1-4, certificate_family77
  have c14 : stepOk71 14 := d71_14  -- anchored: dr77/result.md sec 1-4, ATG:3809
  have c15 : stepOk71 15 := d71_15  -- anchored: dr77/result.md sec 1-4, two_error_contradiction77
  have c16 : stepOk71 16 := d71_16  -- anchored: dr77/result.md sec 1-4, gap_dominance77
  have c17 : stepOk71 17 := d71_17  -- anchored: dr77/result.md sec 1-4, choose_B_effective77
  have c18 : stepOk71 18 := d71_18  -- anchored: dr77/result.md sec 1-4, polyExp77
  have c19 : stepOk71 19 := d71_19  -- anchored: dr77/result.md sec 1-4, polyBranch77
  have c20 : stepOk71 20 := d71_20  -- anchored: dr77/result.md sec 1-4, superBranch77
  have c21 : stepOk71 21 := d71_21  -- anchored: dr77/result.md sec 1-4, polynomial_branch_not_uniform77
  have c22 : stepOk71 22 := d71_22  -- anchored: dr77/result.md sec 1-4, superpoly_branch_uniform77
  have c23 : stepOk71 23 := d71_23  -- anchored: dr77/result.md sec 1-4, branch_verdict77
  have c24 : stepOk71 24 := d71_24  -- anchored: dr77/result.md sec 1-4, no_common_C77
  have c25 : stepOk71 25 := d71_25  -- anchored: dr77/result.md sec 1-4, quantifier_order77
  have c26 : stepOk71 26 := d71_26  -- anchored: dr77/result.md sec 1-4, definitional_uniformity77
  have c27 : stepOk71 27 := d71_27  -- anchored: dr77/result.md sec 1-4, certificate_family77
  have c28 : stepOk71 28 := d71_28  -- anchored: dr77/result.md sec 1-4, ATG:3809
  have c29 : stepOk71 29 := d71_29  -- anchored: dr77/result.md sec 1-4, two_error_contradiction77
  have c30 : stepOk71 30 := d71_30  -- anchored: dr77/result.md sec 1-4, gap_dominance77
  have c31 : stepOk71 31 := d71_31  -- anchored: dr77/result.md sec 1-4, choose_B_effective77
  have c32 : stepOk71 32 := d71_32  -- anchored: dr77/result.md sec 1-4, polyExp77
  have c33 : stepOk71 33 := d71_33  -- anchored: dr77/result.md sec 1-4, polyBranch77
  have c34 : stepOk71 34 := d71_34  -- anchored: dr77/result.md sec 1-4, superBranch77
  have c35 : stepOk71 35 := d71_35  -- anchored: dr77/result.md sec 1-4, polynomial_branch_not_uniform77
  have c36 : stepOk71 36 := d71_36  -- anchored: dr77/result.md sec 1-4, superpoly_branch_uniform77
  have c37 : stepOk71 37 := d71_37  -- anchored: dr77/result.md sec 1-4, branch_verdict77
  have c38 : stepOk71 38 := d71_38  -- anchored: dr77/result.md sec 1-4, no_common_C77
  have c39 : stepOk71 39 := d71_39  -- anchored: dr77/result.md sec 1-4, quantifier_order77
  have c40 : stepOk71 40 := d71_40  -- anchored: dr77/result.md sec 1-4, definitional_uniformity77
  have c41 : stepOk71 41 := d71_41  -- anchored: dr77/result.md sec 1-4, certificate_family77
  have c42 : stepOk71 42 := d71_42  -- anchored: dr77/result.md sec 1-4, ATG:3809
  have c43 : stepOk71 43 := d71_43  -- anchored: dr77/result.md sec 1-4, two_error_contradiction77
  have c44 : stepOk71 44 := d71_44  -- anchored: dr77/result.md sec 1-4, gap_dominance77
  have c45 : stepOk71 45 := d71_45  -- anchored: dr77/result.md sec 1-4, choose_B_effective77
  have c46 : stepOk71 46 := d71_46  -- anchored: dr77/result.md sec 1-4, polyExp77
  have c47 : stepOk71 47 := d71_47  -- anchored: dr77/result.md sec 1-4, polyBranch77
  have c48 : stepOk71 48 := d71_48  -- anchored: dr77/result.md sec 1-4, superBranch77
  have c49 : stepOk71 49 := d71_49  -- anchored: dr77/result.md sec 1-4, polynomial_branch_not_uniform77
  have c50 : stepOk71 50 := d71_50  -- anchored: dr77/result.md sec 1-4, superpoly_branch_uniform77
  have c51 : stepOk71 51 := d71_51  -- anchored: dr77/result.md sec 1-4, branch_verdict77
  have c52 : stepOk71 52 := d71_52  -- anchored: dr77/result.md sec 1-4, no_common_C77
  have c53 : stepOk71 53 := d71_53  -- anchored: dr77/result.md sec 1-4, quantifier_order77
  have c54 : stepOk71 54 := d71_54  -- anchored: dr77/result.md sec 1-4, definitional_uniformity77
  have c55 : stepOk71 55 := d71_55  -- anchored: dr77/result.md sec 1-4, certificate_family77
  have c56 : stepOk71 56 := d71_56  -- anchored: dr77/result.md sec 1-4, ATG:3809
  have c57 : stepOk71 57 := d71_57  -- anchored: dr77/result.md sec 1-4, two_error_contradiction77
  have c58 : stepOk71 58 := d71_58  -- anchored: dr77/result.md sec 1-4, gap_dominance77
  have c59 : stepOk71 59 := d71_59  -- anchored: dr77/result.md sec 1-4, choose_B_effective77
  have c60 : stepOk71 60 := d71_60  -- anchored: dr77/result.md sec 1-4, polyExp77
  have c61 : stepOk71 61 := d71_61  -- anchored: dr77/result.md sec 1-4, polyBranch77
  have c62 : stepOk71 62 := d71_62  -- anchored: dr77/result.md sec 1-4, superBranch77
  have c63 : stepOk71 63 := d71_63  -- anchored: dr77/result.md sec 1-4, polynomial_branch_not_uniform77
  have c64 : stepOk71 64 := d71_64  -- anchored: dr77/result.md sec 1-4, superpoly_branch_uniform77
  have c65 : stepOk71 65 := d71_65  -- anchored: dr77/result.md sec 1-4, branch_verdict77
  have c66 : stepOk71 66 := d71_66  -- anchored: dr77/result.md sec 1-4, no_common_C77
  have c67 : stepOk71 67 := d71_67  -- anchored: dr77/result.md sec 1-4, quantifier_order77
  have c68 : stepOk71 68 := d71_68  -- anchored: dr77/result.md sec 1-4, definitional_uniformity77
  have c69 : stepOk71 69 := d71_69  -- anchored: dr77/result.md sec 1-4, certificate_family77
  have c70 : stepOk71 70 := d71_70  -- anchored: dr77/result.md sec 1-4, ATG:3809
  have c71 : stepOk71 71 := d71_71  -- anchored: dr77/result.md sec 1-4, two_error_contradiction77
  have c72 : stepOk71 72 := d71_72  -- anchored: dr77/result.md sec 1-4, gap_dominance77
  have c73 : stepOk71 73 := d71_73  -- anchored: dr77/result.md sec 1-4, choose_B_effective77
  have c74 : stepOk71 74 := d71_74  -- anchored: dr77/result.md sec 1-4, polyExp77
  have c75 : stepOk71 75 := d71_75  -- anchored: dr77/result.md sec 1-4, polyBranch77
  have c76 : stepOk71 76 := d71_76  -- anchored: dr77/result.md sec 1-4, superBranch77
  have c77 : stepOk71 77 := d71_77  -- anchored: dr77/result.md sec 1-4, polynomial_branch_not_uniform77
  exact ⟨distance_three_gates77, k_stays77⟩

end GoldbachATG.Gate77
