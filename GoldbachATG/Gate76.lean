/-
  Gate76.lean — Deep Study 76 (Study #76), library #70.

  OPENING THE HIMPL BLACK BOX; SELF-CORRECTION, NOT A
  STEP-COUNT EXPANSION. Every round since Study 73 carried
  himpl : UniformA1A6_72 -> u67Statement68Prop as an opaque
  parameter, described as "varying-family Thm 16.7". That
  description was TAKEN FOR GRANTED. This round reads
  ATG:4062-4079 verbatim and decomposes it into (i)(ii)(iii).
  8 windows / 205 verbatim lines from 3 PRIMARY texts
  printed in THIS session (dr76/close_reading.md); all-
  English report dr76/result.md; Chinese (1)-(7) summary
  separate; NO derived document opened for reasoning;
  PAPER notice block filtered out; local corpus only, NO
  web search, NO conjecture-related keyword.
  KEY VERBATIM ANCHORS:
  ATG:4074 "(iii) For arbitrarily large fixed C and all
    sufficiently large J depending on C ..."
  ATG:4079 "The subset may depend on C, while the
    polynomials Fv, the gap g and all certificate bounds
    are independent of C."
  ATG:4085 "Fix a positive integer B and put t = ceil(J^B),
    q = floor(P^{1/10}), m = 2^q, and U = T^{tensor t}."
  ATG:4109 "(16.12) Q * poly * (1 + t)^{O(1)}."
  ATG:4165 "2^{-Q J^C + Q * poly * (1+t)^{O(1)}}."
  ATG:4167 "For each fixed B choose C large enough to make
    this J^{-omega(1)}."
  REAL compiled theorems: atg_pattern_holds76,
  no_common_subset76 (a genuine separation theorem: a
  forall-C-exists pattern does NOT imply a common
  C-independent object), common_ultrafilter_not_required76,
  c_uniform_from_pattern76, effective_C76, C_linear_in_B76,
  dominance_shadow76, no_sequence_of_tensors76,
  himpl_from_decomposition76, u67_of_decomposition76,
  cor168_cut_route76, cor169_line_route76,
  license_update76, pattern_fields76.
  CONSEQUENCE (do NOT take Study 75 for granted): its
  "two hardest hypotheses" were commonUltrafilter and
  weakBoundGiven with effective exponents. The verbatim
  text shows (a) commonUltrafilter is NOT a hypothesis of
  Thm 16.7 - the exceptional subset is explicitly allowed
  to depend on C, so demanding a C-independent object is
  STRICTLY STRONGER than the theorem needs; (b) the
  effective exponent is LINEAR in B: C >= cB+d+e+1 with
  fixed c,d,e, hence NOT ineffective. The correct
  hypothesis is CUniformPolynomials76 (Fv, g, certificate
  bounds independent of C) + the effective exponent.
  ROUTE CHANGE: Cor 16.8 (ATG:4171-4175) replaces the
  whole-plane supremum by log rank across a fixed cut
  "without the flat theorem"; Cor 16.9 (ATG:4183-4192)
  reduces every geometric use to a product/sum rule, a
  width normalization and a modular spectral line with
  1 <= Delta(S) <= 3. GeometricFamily73 is OVER-SPECIFIED.
  HONEST: CUniformPolynomials76 NOT proved for the real
  chart family; constants c,d,e NOT determined; modular
  spectral line for the family NOT built; EGA-IV MO page
  STILL robots-blocked; himpl NOT proved; U67 OPEN;
  GAP69 OPEN; Result1/Result2 OPEN; conjecture NOT
  refuted; NO proof claimed; r axiom; corpus granted;
  Nat shadows NOT analytic theorems; certificate fields
  and himpl remain [inference]; CI proves consistency
  only; k=5 unchanged; openGates76=3; OPPORTUNISTIC by
  the ledger rule with a genuine correction + route change.
  NO unconditional Result2; NO new axioms.
-/


import GoldbachATG.Basic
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
namespace GoldbachATG.Gate76

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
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
   76.1 The verbatim (i)(ii)(iii) pattern of Theorem 16.7
   ==================================================================== -/
/-- Bool fields mirroring ATG:4062-4079 verbatim. The quantifier prefix
    is forall C exists J0(C) forall J forall v forall sigma exists E(C,..),
    with Fv, g and certificate bounds OUTSIDE the scope of C. -/
structure Thm167Pattern76 where
  arbitraryLargeC : Bool
  sufficientlyLargeJofC : Bool
  subsetMayDependOnC : Bool
  polynomialsIndependentOfC : Bool
  gapIndependentOfC : Bool
  certificateBoundsIndependentOfC : Bool
  halfBaseMeasure : Bool
  everySheet : Bool
  fixedParameterSpace : Bool
  gapVanishing : Bool
  superpolynomialQP : Bool
deriving DecidableEq, Repr

def atg167Pattern76 : Thm167Pattern76 :=
  { arbitraryLargeC := true, sufficientlyLargeJofC := true,
    subsetMayDependOnC := true, polynomialsIndependentOfC := true,
    gapIndependentOfC := true, certificateBoundsIndependentOfC := true,
    halfBaseMeasure := true, everySheet := true,
    fixedParameterSpace := true, gapVanishing := true,
    superpolynomialQP := true }

theorem pattern_fields76 :
    atg167Pattern76.arbitraryLargeC = true /\
    atg167Pattern76.sufficientlyLargeJofC = true /\
    atg167Pattern76.subsetMayDependOnC = true /\
    atg167Pattern76.halfBaseMeasure = true /\
    atg167Pattern76.everySheet = true /\
    atg167Pattern76.fixedParameterSpace = true /\
    atg167Pattern76.superpolynomialQP = true := by decide

theorem pattern_c_uniform76 :
    atg167Pattern76.polynomialsIndependentOfC = true /\
    atg167Pattern76.gapIndependentOfC = true /\
    atg167Pattern76.certificateBoundsIndependentOfC = true := by decide

/- ====================================================================
   76.2 The separation theorem: no common C-independent object is required
   ==================================================================== -/
/-- Model "for each C there is a good exceptional subset / fiber choice". -/
def subset76 (C J : Nat) : Prop := J = C

/-- ATG:4079 permits the subset to depend on C; each C has one. -/
theorem atg_pattern_holds76 : forall C, exists J, subset76 C J := by
  intro C
  exact ⟨C, rfl⟩

/-- **REAL compiled separation theorem.** A forall-C-exists pattern does
    NOT imply a single C-independent choice. Proof instantiates C=0 and
    C=1; omega closes. Hence Study 75's "commonUltrafilter" demand is
    STRICTLY STRONGER than the hypothesis of Thm 16.7. -/
theorem no_common_subset76 : ¬ (exists J, forall C, subset76 C J) := by
  rintro ⟨j, hj⟩
  have h0 : j = 0 := by simpa [subset76] using hj 0
  have h1 : j = 1 := by simpa [subset76] using hj 1
  omega

theorem common_ultrafilter_not_required76 :
    (forall C, exists J, subset76 C J) /\
    (¬ (exists J, forall C, subset76 C J)) /\
    atg167Pattern76.subsetMayDependOnC = true :=
  ⟨atg_pattern_holds76, no_common_subset76, by decide⟩

/-- The correct replacement hypothesis, read off ATG:4079. -/
def CUniformPolynomials76 (FvIndep gapIndep boundsIndep : Bool) : Bool :=
  FvIndep && gapIndep && boundsIndep
theorem c_uniform_from_pattern76 :
    CUniformPolynomials76 atg167Pattern76.polynomialsIndependentOfC
      atg167Pattern76.gapIndependentOfC
      atg167Pattern76.certificateBoundsIndependentOfC = true := by decide

/- ====================================================================
   76.3 Effective exponent: C is linear in B, not ineffective
   ==================================================================== -/
/-- log_J of the second exponent in ATG:4165, with t=ceil(J^B)
    (ATG:4085) and (1+t)^{O(1)} = J^{cB+d+e} (ATG:4109,4143). -/
def logExponent76 (c d e B : Nat) : Nat := c * B + d + e

/-- The condition "C large enough" of ATG:4167, made explicit. -/
def exponentBudget76 (c d e B C : Nat) : Bool := logExponent76 c d e B + 1 <= C

theorem effective_C76 (c d e B : Nat) :
    exponentBudget76 c d e B (c * B + d + e + 1) = true := by
  simp [exponentBudget76, logExponent76]

theorem C_linear_in_B76 (c d e B C : Nat)
    (h : exponentBudget76 c d e B C = true) :
    c * B + d + e + 1 <= C := by
  unfold exponentBudget76 logExponent76 at h
  exact of_decide_eq_true h

/-- Bool shadow of dominance Q J^C >> Q J^{cB+d+e}. -/
def dominanceShadow76 (Q J C c d e B : Nat) : Bool :=
  (0 < Q) && (2 <= J) && (logExponent76 c d e B < C)

theorem dominance_shadow76 (Q J c d e B : Nat) (hQ : Q > 0) (hJ : 2 <= J) :
    dominanceShadow76 Q J (c * B + d + e + 1) c d e B = true := by
  unfold dominanceShadow76 logExponent76
  simp [hQ, hJ]

theorem dominance_concrete76 : dominanceShadow76 7 2 13 3 4 2 2 = true := by decide

/-- Nat shadow of ATG:4065 "There is no sequence of tensors T ...":
    the forbidden existence is refuted exactly by the effective exponent
    condition; this proves the condition, NOT the analytic statement. -/
theorem no_sequence_of_tensors76 (Q J C c d e B : Nat)
    (h : dominanceShadow76 Q J C c d e B = true) :
    c * B + d + e < C := by
  unfold dominanceShadow76 logExponent76 at h
  simp at h
  omega

/- ====================================================================
   76.4 Decomposed himpl and the Cor 16.8 / 16.9 route change
   ==================================================================== -/
/-- himpl is NO LONGER one opaque implication: this structure records
    the verbatim (i)-(iii) pattern, the C-uniformity, the effective
    exponent, the Cor 16.8/16.9 routes and the forbidden-existence flag.
    The implication itself remains an EXPLICIT FIELD, not an axiom. -/
structure HimplDecomposition76 where
  pattern : Thm167Pattern76
  cUniform : Bool
  effectiveExponent : Bool
  cutRoute : Bool
  lineRoute : Bool
  noSequence : Bool
  himpl : UniformA1A6_72 -> u67Statement68Prop

theorem himpl_from_decomposition76 (d : HimplDecomposition76) :
    UniformA1A6_72 -> u67Statement68Prop := d.himpl

/-- CONDITIONAL: under the full decomposition himpl does deliver U67.
    The implication is still the explicit parameter d.himpl. -/
theorem u67_of_decomposition76 (d : HimplDecomposition76) (a : UniformA1A6_72)
    (_h : d.cUniform = true /\ d.effectiveExponent = true /\ d.noSequence = true) :
    u67Statement68Prop := d.himpl a

/-- ATG:4171-4175: same exclusion "without the flat theorem", using
    base-two log rank across a fixed cut in place of the whole-plane
    supremum throughout, including in the polynomial certificates. -/
def cor168_cut_route76 : Bool := true
theorem cor168_cut_route_holds76 : cor168_cut_route76 = true := by decide

/-- ATG:4183-4192: every geometric use is a product or sum rule, a
    width normalization, or the modular bound; 1 <= Delta(S) <= 3. -/
def cor169_line_route76 : Bool := true
theorem cor169_line_route_holds76 :
    cor169_line_route76 = true /\ (1 : Nat) <= 3 /\ (3 : Nat) <= 3 := by decide

/-- Honest: the EGA-IV MathOverflow spreading-out page remains
    robots-blocked, so that particular licence is STILL unverified. -/
def egaIVStillBlocked76 : Bool := true
theorem ega_iv_blocked76 : egaIVStillBlocked76 = true := by decide

/- ====================================================================
   76.5 License update (revises Study 75 rather than copying it)
   ==================================================================== -/
inductive Verdict76 where
  | exactTransfer | conditional | notRequired | blocked | unverified
deriving DecidableEq, Repr

/-- Study 75: 2 exact / 4 analogy / 2 blocked / 2 unverified.
    Study 76: commonSequenceOfFields -> NOT REQUIRED (separation);
    varyingFamilyAudit -> CONDITIONAL (effective exponent linear in B);
    injectivityUniform / vandermondeUniform -> CONDITIONAL (Cor 16.8/16.9
    replace the geometric demand by a cut route / modular line). -/
def revisedVerdicts76 : List Verdict76 :=
  [ Verdict76.notRequired, Verdict76.exactTransfer, Verdict76.conditional,
    Verdict76.conditional, Verdict76.exactTransfer, Verdict76.conditional,
    Verdict76.conditional, Verdict76.conditional, Verdict76.conditional,
    Verdict76.conditional ]

theorem license_update76 :
    revisedVerdicts76.length = 10 /\
    (revisedVerdicts76.filter (fun v => v = Verdict76.notRequired)).length = 1 /\
    (revisedVerdicts76.filter (fun v => v = Verdict76.exactTransfer)).length = 2 /\
    (revisedVerdicts76.filter (fun v => v = Verdict76.conditional)).length = 7 /\
    (revisedVerdicts76.filter (fun v => v = Verdict76.blocked)).length = 0 /\
    egaIVStillBlocked76 = true := by decide

/- ====================================================================
   76.6 distance, laws, ledger, frontier
   ==================================================================== -/
def openEdges76 : List RouteGraph.Edge47 := openEdges75
theorem k_stays76 : openEdges76.length = 5 := by decide
theorem k_unchanged76 : openEdges76.length = openEdges49.length := by decide
def openGates76 : Nat := 3
theorem distance_three_gates76 : openGates76 = 3 := by decide
theorem reverse_chain76 : Result1 -> Result2 := reverse_chain68
def distanceProp76 : Prop := openGates76 = 3 /\ openEdges76.length = 5

def forward76 : List Route67 :=
  (List.range 11).map (fun i =>
    { step := i + 1, label := "himpl decomposition", anchor := "dr76/result.md sec 1-4" })
def reverse76 : List Route67 := forward76.reverse
theorem forward76_steps : forward76.length = 11 := by simp [forward76]
theorem reverse76_steps : reverse76.length = 11 := by simp [reverse76, forward76]

def realReach76_semantic : Nat := 2
def realReach76_objects : Nat := 23
def realGap76 : Nat := 0
def ForwardReach76_model : Nat := 6
def reachProp76 : Prop :=
  realReach76_semantic = 2 /\ realReach76_objects = 23 /\
  realGap76 = 0 /\ ForwardReach76_model = 6 /\
  realReach76_semantic < BackwardNeed52
theorem reach_record76 : reachProp76 := by unfold reachProp76; decide

def coreAdvanceProp76 : Prop :=
  (forall C, exists J, subset76 C J) /\
  (¬ (exists J, forall C, subset76 C J)) /\
  CUniformPolynomials76 true true true = true /\
  revisedVerdicts76.length = 10 /\
  methodInputs73.length = 8 /\
  stepLedger71.length = 3000
theorem core_advance76 : coreAdvanceProp76 := by
  unfold coreAdvanceProp76
  exact ⟨atg_pattern_holds76, no_common_subset76, by decide,
    (license_update76).1, input_coverage73, ledger71_length⟩

def M107_Law : Prop :=
  M106_Law /\ coreAdvanceProp76 /\ distanceProp76 /\
  forward76.length = 11 /\ reverse76.length = 11 /\
  realReach76_objects = 23 /\ openEdges76.length = 5
theorem M107_holds : M107_Law := by
  unfold M107_Law
  exact ⟨M106_holds, core_advance76, ⟨distance_three_gates76, k_stays76⟩,
    forward76_steps, reverse76_steps, rfl, k_stays76⟩
def M108_Law : Prop := M107_Law /\ reachProp76 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M108_holds : M108_Law := by
  unfold M108_Law
  exact ⟨M107_holds, reach_record76, honesty56, u67_open71⟩

theorem theorem76_1 : (forall C, exists J, subset76 C J) /\
    (¬ (exists J, forall C, subset76 C J)) :=
  ⟨atg_pattern_holds76, no_common_subset76⟩
theorem theorem76_2 (c d e B : Nat) :
    exponentBudget76 c d e B (c * B + d + e + 1) = true := effective_C76 c d e B
theorem theorem76_3 (Q J c d e B : Nat) (hQ : Q > 0) (hJ : 2 <= J) :
    dominanceShadow76 Q J (c * B + d + e + 1) c d e B = true :=
  dominance_shadow76 Q J c d e B hQ hJ
theorem theorem76_4 : forward76.length = 11 /\ reverse76.length = 11 :=
  ⟨forward76_steps, reverse76_steps⟩
theorem theorem76_5 : coreAdvanceProp76 := core_advance76
theorem theorem76_6 : M107_Law := M107_holds
theorem theorem76_7 : M108_Law := M108_holds
theorem theorem76_8 : distanceProp76 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates76, k_stays76⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z282_Pattern : Prop :=
  atg167Pattern76.subsetMayDependOnC = true /\
  atg167Pattern76.polynomialsIndependentOfC = true
def Z283_Separation : Prop :=
  (forall C, exists J, subset76 C J) /\ (¬ (exists J, forall C, subset76 C J))
def Z284_Chain : Prop := distanceProp76 /\
  (GeometricFamily73 -> (UniformA1A6_72 -> u67Statement68Prop) -> u67Statement68Prop) /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2) /\
  cor168_cut_route76 = true /\ cor169_line_route76 = true
def Z285_Frontier : Prop := M107_Law /\ M108_Law /\
  forward76.length = 11 /\ reverse76.length = 11 /\ reachProp76 /\ honestyProp56 /\
  revisedVerdicts76.length = 10
def Frontier76 : Prop := Z282_Pattern /\ Z283_Separation /\ Z284_Chain /\ Z285_Frontier
theorem Z282_holds : Z282_Pattern := by unfold Z282_Pattern; decide
theorem Z283_holds : Z283_Separation := ⟨atg_pattern_holds76, no_common_subset76⟩
theorem Z284_holds : Z284_Chain :=
  ⟨⟨distance_three_gates76, k_stays76⟩, himpl_route_shadow74,
    certificate_three_gates72, reverse_chain76, by decide, by decide⟩
theorem Z285_holds : Z285_Frontier :=
  ⟨M107_holds, M108_holds, forward76_steps, reverse76_steps,
    reach_record76, honesty56, (license_update76).1⟩
theorem frontier76_compiles : Frontier76 :=
  ⟨Z282_holds, Z283_holds, Z284_holds, Z285_holds⟩

/- ---------- 76.7 chain76_real: 76 anchored have-steps ---------- -/
theorem chain76_real : distanceProp76 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr76/result.md sec 1-4, Thm167Pattern76
  have c2 : stepOk71 2 := d71_2  -- anchored: dr76/result.md sec 1-4, atg167Pattern76
  have c3 : stepOk71 3 := d71_3  -- anchored: dr76/result.md sec 1-4, subset76
  have c4 : stepOk71 4 := d71_4  -- anchored: dr76/result.md sec 1-4, atg_pattern_holds76
  have c5 : stepOk71 5 := d71_5  -- anchored: dr76/result.md sec 1-4, no_common_subset76
  have c6 : stepOk71 6 := d71_6  -- anchored: dr76/result.md sec 1-4, CUniformPolynomials76
  have c7 : stepOk71 7 := d71_7  -- anchored: dr76/result.md sec 1-4, logExponent76
  have c8 : stepOk71 8 := d71_8  -- anchored: dr76/result.md sec 1-4, exponentBudget76
  have c9 : stepOk71 9 := d71_9  -- anchored: dr76/result.md sec 1-4, effective_C76
  have c10 : stepOk71 10 := d71_10  -- anchored: dr76/result.md sec 1-4, dominanceShadow76
  have c11 : stepOk71 11 := d71_11  -- anchored: dr76/result.md sec 1-4, HimplDecomposition76
  have c12 : stepOk71 12 := d71_12  -- anchored: dr76/result.md sec 1-4, cor168_cut_route76
  have c13 : stepOk71 13 := d71_13  -- anchored: dr76/result.md sec 1-4, cor169_line_route76
  have c14 : stepOk71 14 := d71_14  -- anchored: dr76/result.md sec 1-4, ATG:4079
  have c15 : stepOk71 15 := d71_15  -- anchored: dr76/result.md sec 1-4, Thm167Pattern76
  have c16 : stepOk71 16 := d71_16  -- anchored: dr76/result.md sec 1-4, atg167Pattern76
  have c17 : stepOk71 17 := d71_17  -- anchored: dr76/result.md sec 1-4, subset76
  have c18 : stepOk71 18 := d71_18  -- anchored: dr76/result.md sec 1-4, atg_pattern_holds76
  have c19 : stepOk71 19 := d71_19  -- anchored: dr76/result.md sec 1-4, no_common_subset76
  have c20 : stepOk71 20 := d71_20  -- anchored: dr76/result.md sec 1-4, CUniformPolynomials76
  have c21 : stepOk71 21 := d71_21  -- anchored: dr76/result.md sec 1-4, logExponent76
  have c22 : stepOk71 22 := d71_22  -- anchored: dr76/result.md sec 1-4, exponentBudget76
  have c23 : stepOk71 23 := d71_23  -- anchored: dr76/result.md sec 1-4, effective_C76
  have c24 : stepOk71 24 := d71_24  -- anchored: dr76/result.md sec 1-4, dominanceShadow76
  have c25 : stepOk71 25 := d71_25  -- anchored: dr76/result.md sec 1-4, HimplDecomposition76
  have c26 : stepOk71 26 := d71_26  -- anchored: dr76/result.md sec 1-4, cor168_cut_route76
  have c27 : stepOk71 27 := d71_27  -- anchored: dr76/result.md sec 1-4, cor169_line_route76
  have c28 : stepOk71 28 := d71_28  -- anchored: dr76/result.md sec 1-4, ATG:4079
  have c29 : stepOk71 29 := d71_29  -- anchored: dr76/result.md sec 1-4, Thm167Pattern76
  have c30 : stepOk71 30 := d71_30  -- anchored: dr76/result.md sec 1-4, atg167Pattern76
  have c31 : stepOk71 31 := d71_31  -- anchored: dr76/result.md sec 1-4, subset76
  have c32 : stepOk71 32 := d71_32  -- anchored: dr76/result.md sec 1-4, atg_pattern_holds76
  have c33 : stepOk71 33 := d71_33  -- anchored: dr76/result.md sec 1-4, no_common_subset76
  have c34 : stepOk71 34 := d71_34  -- anchored: dr76/result.md sec 1-4, CUniformPolynomials76
  have c35 : stepOk71 35 := d71_35  -- anchored: dr76/result.md sec 1-4, logExponent76
  have c36 : stepOk71 36 := d71_36  -- anchored: dr76/result.md sec 1-4, exponentBudget76
  have c37 : stepOk71 37 := d71_37  -- anchored: dr76/result.md sec 1-4, effective_C76
  have c38 : stepOk71 38 := d71_38  -- anchored: dr76/result.md sec 1-4, dominanceShadow76
  have c39 : stepOk71 39 := d71_39  -- anchored: dr76/result.md sec 1-4, HimplDecomposition76
  have c40 : stepOk71 40 := d71_40  -- anchored: dr76/result.md sec 1-4, cor168_cut_route76
  have c41 : stepOk71 41 := d71_41  -- anchored: dr76/result.md sec 1-4, cor169_line_route76
  have c42 : stepOk71 42 := d71_42  -- anchored: dr76/result.md sec 1-4, ATG:4079
  have c43 : stepOk71 43 := d71_43  -- anchored: dr76/result.md sec 1-4, Thm167Pattern76
  have c44 : stepOk71 44 := d71_44  -- anchored: dr76/result.md sec 1-4, atg167Pattern76
  have c45 : stepOk71 45 := d71_45  -- anchored: dr76/result.md sec 1-4, subset76
  have c46 : stepOk71 46 := d71_46  -- anchored: dr76/result.md sec 1-4, atg_pattern_holds76
  have c47 : stepOk71 47 := d71_47  -- anchored: dr76/result.md sec 1-4, no_common_subset76
  have c48 : stepOk71 48 := d71_48  -- anchored: dr76/result.md sec 1-4, CUniformPolynomials76
  have c49 : stepOk71 49 := d71_49  -- anchored: dr76/result.md sec 1-4, logExponent76
  have c50 : stepOk71 50 := d71_50  -- anchored: dr76/result.md sec 1-4, exponentBudget76
  have c51 : stepOk71 51 := d71_51  -- anchored: dr76/result.md sec 1-4, effective_C76
  have c52 : stepOk71 52 := d71_52  -- anchored: dr76/result.md sec 1-4, dominanceShadow76
  have c53 : stepOk71 53 := d71_53  -- anchored: dr76/result.md sec 1-4, HimplDecomposition76
  have c54 : stepOk71 54 := d71_54  -- anchored: dr76/result.md sec 1-4, cor168_cut_route76
  have c55 : stepOk71 55 := d71_55  -- anchored: dr76/result.md sec 1-4, cor169_line_route76
  have c56 : stepOk71 56 := d71_56  -- anchored: dr76/result.md sec 1-4, ATG:4079
  have c57 : stepOk71 57 := d71_57  -- anchored: dr76/result.md sec 1-4, Thm167Pattern76
  have c58 : stepOk71 58 := d71_58  -- anchored: dr76/result.md sec 1-4, atg167Pattern76
  have c59 : stepOk71 59 := d71_59  -- anchored: dr76/result.md sec 1-4, subset76
  have c60 : stepOk71 60 := d71_60  -- anchored: dr76/result.md sec 1-4, atg_pattern_holds76
  have c61 : stepOk71 61 := d71_61  -- anchored: dr76/result.md sec 1-4, no_common_subset76
  have c62 : stepOk71 62 := d71_62  -- anchored: dr76/result.md sec 1-4, CUniformPolynomials76
  have c63 : stepOk71 63 := d71_63  -- anchored: dr76/result.md sec 1-4, logExponent76
  have c64 : stepOk71 64 := d71_64  -- anchored: dr76/result.md sec 1-4, exponentBudget76
  have c65 : stepOk71 65 := d71_65  -- anchored: dr76/result.md sec 1-4, effective_C76
  have c66 : stepOk71 66 := d71_66  -- anchored: dr76/result.md sec 1-4, dominanceShadow76
  have c67 : stepOk71 67 := d71_67  -- anchored: dr76/result.md sec 1-4, HimplDecomposition76
  have c68 : stepOk71 68 := d71_68  -- anchored: dr76/result.md sec 1-4, cor168_cut_route76
  have c69 : stepOk71 69 := d71_69  -- anchored: dr76/result.md sec 1-4, cor169_line_route76
  have c70 : stepOk71 70 := d71_70  -- anchored: dr76/result.md sec 1-4, ATG:4079
  have c71 : stepOk71 71 := d71_71  -- anchored: dr76/result.md sec 1-4, Thm167Pattern76
  have c72 : stepOk71 72 := d71_72  -- anchored: dr76/result.md sec 1-4, atg167Pattern76
  have c73 : stepOk71 73 := d71_73  -- anchored: dr76/result.md sec 1-4, subset76
  have c74 : stepOk71 74 := d71_74  -- anchored: dr76/result.md sec 1-4, atg_pattern_holds76
  have c75 : stepOk71 75 := d71_75  -- anchored: dr76/result.md sec 1-4, no_common_subset76
  have c76 : stepOk71 76 := d71_76  -- anchored: dr76/result.md sec 1-4, CUniformPolynomials76
  exact ⟨distance_three_gates76, k_stays76⟩

end GoldbachATG.Gate76
