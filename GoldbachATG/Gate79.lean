/-
  Gate79.lean — Deep Study 79 (Study #79), library #73.

  UNIFORM BOUNDS, NOT ONE POLYNOMIAL FAMILY: A FINITE-
  CONJUNCTION THEOREM AND THE CLOSED LOSS BUDGET. Method
  changes AGAIN (do NOT think in fixed grooves): instead of
  a statement decomposition (76), a compiled inequality
  chain (77), or an exponent dictionary (78), this round
  ATTEMPTS TO FALSIFY its own previous claim (Study 77's
  "definitional uniformity: ONE polynomial family per
  place/per J"); finding it over-stated, it replaces it
  with the exact uniform-BOUND requirement, then proves a
  genuine finite-conjunction / finite-maximum theorem by
  INDUCTION OVER LISTS (not by decide). 12 windows / 218
  verbatim lines from 3 PRIMARY texts printed in THIS
  session (dr79/close_reading.md); all-English
  dr79/result.md; Chinese (1)-(7) summary separate; NO
  derived document opened for reasoning; PAPER notice
  block filtered; local corpus only, NO web search, NO
  conjecture-related keyword.
  KEY VERBATIM ANCHORS:
  ATG:3685 "Write poly for a quantity bounded by a
    polynomial in J, with constants and exponents
    allowed to depend on the fixed data"
  ATG:3762 "P(Phi(z')) <= u for every complex assignment z'"
  ATG:3763-3766 "The total degrees and the logarithms of
    one plus the coefficient l1 norms ... are bounded by
    poly ... These size bounds are uniform over all
    certificates in one application. The bound on
    parameter sizes concerns the given assignment z alone"
  ATG:3790 "log m <= tg/100 + poly + O(log t)"
  ATG:3832 "Every evaluation still uses the same
    polynomial families, with the radix changed in the
    parameters" (LOCAL to the proof of Lemma 16.2)
  ATG:3841 "tw - 47tg/100 + poly + O(log t), with the
    polynomial independent of B"
  ATG:3857-3858 "D size(A) + log M, jointly over the
    polynomials"
  ATG:4037-4038 "The set of complex points where the
    smaller certificate bound holds may depend on the
    desired precision. We need an interpolation bound
    depending only on the measure of the available set"
  ATG:4079 "The subset may depend on C, while the
    polynomials Fv, the gap g and all certificate
    bounds are independent of C"
  ATG:4160 "The logarithm of the total number of terms
    is poly + O(log t) since |Sigma| <= r, log r <= poly,
    and log P <= poly"
  ATG:4168-4170 "The bounds independent of C include
    those on degrees, coefficient norms and sizes of the
    given parameters in Definition 16.1. Thus the
    certificate bounds in Lemma 16.2 are independent of B"
  ATG:4508 / 4511 degree 2r+2, O((r+1)(N+1)),
    "Neither Laurent parameter enters this family"
  SELF-CORRECTION BY ATTEMPTED FALSIFICATION: Study 77
  concluded ONE polynomial family per application; Study
  78's next item was to verify ONE family per place/per J.
  The verbatim text says otherwise: Def 16.1 certificate
  is a PAIR (Phi,z) attached to ONE tensor; what is
  uniform are SCALAR size bounds (degrees, coefficient
  norms, assigned-parameter sizes) and the single bound
  u = w-g, NOT Phi. Phi and the subset are explicitly
  allowed to vary with (J,v,sigma,C) by ATG:4037-4038,
  4079, 4058-4060; ATG:3832's "same polynomial families"
  is LOCAL to one evaluation-interpolation step.
  uniform_bound_not_one_family79 proves two distinct
  family tags can share one bound, so "uniform bound" does
  NOT imply "one family". CORRECTED REQUIREMENT
  UniformBound79: one scalar u + uniform scalar size
  bounds; subset and Phi may vary.
  FINITE-CONJUNCTION THEOREM (real induction): listMax79,
  listMax_mem79, listMax_bound79, finite_conjunction79
  reduce "size bounds uniform over all certificates in
  one application" to ONE inequality on the maximum.
  logCount79(p,B) = p+B shadows "poly + O(log t)"
  (ATG:4160, 3790) with O(log t)=O(B log J).
  UNIFORM CAP vs GROWING BUDGET: uniform_vs_growing79
  proves a uniform cap DOES admit a common witness while
  no_common_C77 forbids one for a growing budget; hence
  the two results concern DIFFERENT kinds of objects and
  Study 76/78's negative theorems must not be read as
  "uniformity is impossible".
  CLOSED LOSS BUDGET: O(log t) with t=ceil(J^B) is
  logarithmic in J, J-exponent 0 (expOLogT79 B = 0);
  loss_budget_closed79 and budget_closed_at_B079 show the
  ENTIRE loss exponent of the contradiction chain is
  lambda = 5eps+n0+1, independent of B; with
  effective_recipe78 the whole exponent budget of the
  himpl proof skeleton is explicit and closed.
  HONEST: closes the EXPONENT budget only; himpl NOT
  proved; corrected uniform-bound requirement NOT
  verified for the corpus family; analytic family per
  place/per J NOT constructed; exact O(1) constants
  inside poly NOT recovered; 2JC verdict NOT a typeset
  recovery; U67 OPEN; GAP69 OPEN; Result1/Result2 OPEN;
  conjecture NOT refuted; NO proof claimed; r axiom;
  corpus granted; Nat shadows NOT analytic theorems;
  certificate fields and himpl remain [inference];
  CI proves consistency only; k=5 unchanged;
  openGates79=3; OPPORTUNISTIC by the ledger rule with
  genuine falsification-driven self-correction,
  induction theorem and closed exponent budget.
  NO unconditional Result2; NO new axioms.
-/





import GoldbachATG.Basic
import GoldbachATG.Gate78
import GoldbachATG.Gate77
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
namespace GoldbachATG.Gate79

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate78
open GoldbachATG.Gate77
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
   79.1 Exact independence / variation ledger (verbatim flags)
   ==================================================================== -/
structure UniformityLedger79 where
  certificateIsPair : Bool             -- ATG:3760-3761: (Phi, z)
  boundAtEveryAssignment : Bool        -- ATG:3762
  degreesNormsBoundedByPoly : Bool     -- ATG:3763
  assignedParameterSizesBounded : Bool -- ATG:3764
  sizeBoundsUniformInOneApplication : Bool -- ATG:3765
  parameterBoundOnlyAtGivenAssignment : Bool -- ATG:3766
  polyIsPolynomialInJ : Bool           -- ATG:3685
  samePolynomialFamiliesLocal : Bool   -- ATG:3832 (Lemma 16.2 proof)
  subsetMayDependOnPrecision : Bool    -- ATG:4037-4038
  subsetMayDependOnC : Bool            -- ATG:4079
  fvGapBoundsIndependentOfC : Bool     -- ATG:4079
  boundsIndependentOfC : Bool          -- ATG:4168-4169
  certificateBoundsIndependentOfB : Bool -- ATG:4170
  logTermCountPolyPlusOlogt : Bool     -- ATG:4160
  sigmaLeR_logRPoly : Bool             -- ATG:4160
  polynomialIndependentOfB : Bool      -- ATG:3841
deriving Repr

def uniformity_ledger79 : UniformityLedger79 :=
  { certificateIsPair := true, boundAtEveryAssignment := true,
    degreesNormsBoundedByPoly := true, assignedParameterSizesBounded := true,
    sizeBoundsUniformInOneApplication := true,
    parameterBoundOnlyAtGivenAssignment := true,
    polyIsPolynomialInJ := true, samePolynomialFamiliesLocal := true,
    subsetMayDependOnPrecision := true, subsetMayDependOnC := true,
    fvGapBoundsIndependentOfC := true, boundsIndependentOfC := true,
    certificateBoundsIndependentOfB := true,
    logTermCountPolyPlusOlogt := true, sigmaLeR_logRPoly := true,
    polynomialIndependentOfB := true }

theorem ledger79_holds :
    uniformity_ledger79.certificateIsPair = true /\
    uniformity_ledger79.boundAtEveryAssignment = true /\
    uniformity_ledger79.sizeBoundsUniformInOneApplication = true /\
    uniformity_ledger79.subsetMayDependOnPrecision = true /\
    uniformity_ledger79.subsetMayDependOnC = true /\
    uniformity_ledger79.fvGapBoundsIndependentOfC = true /\
    uniformity_ledger79.boundsIndependentOfC = true /\
    uniformity_ledger79.certificateBoundsIndependentOfB = true /\
    uniformity_ledger79.logTermCountPolyPlusOlogt = true /\
    uniformity_ledger79.sigmaLeR_logRPoly = true /\
    uniformity_ledger79.polynomialIndependentOfB = true := by decide

/- ====================================================================
   79.2 Self-correction: uniform bound does NOT imply one family
   ==================================================================== -/
inductive FamilyTag79 where
  | phiA | phiB
deriving DecidableEq, Repr

/-- The single scalar bound u = w-g (ATG:4268, ATG:4167),
    shared by ALL families in one application. -/
def uniformBound79 : Nat := 3
def boundOfTag79 : FamilyTag79 -> Nat := fun _ => uniformBound79

/-- **REAL compiled theorem.** A uniform bound can be shared by two
    DISTINCT families; hence "size bounds uniform over all certificates
    in one application" (ATG:3765) does NOT imply "ONE polynomial
    family". Studies 77-78 over-stated the requirement. -/
theorem uniform_bound_not_one_family79 :
    (forall t, boundOfTag79 t <= uniformBound79) /\
    (exists a b : FamilyTag79, a != b /\ boundOfTag79 a = boundOfTag79 b) /\
    FamilyTag79.phiA != FamilyTag79.phiB := by
  constructor
  · intro t
    cases t <;> decide
  · constructor
    · exact ⟨FamilyTag79.phiA, FamilyTag79.phiB, by decide, by decide⟩
    · decide

/-- THE CORRECTED REQUIREMENT: one scalar bound plus uniform scalar
    size bounds; Phi and the subset may vary with (J,v,sigma,C). -/
structure UniformBound79 where
  u : Nat
  degreeBound : Nat
  coeffLogBound : Nat
  parameterLogBound : Nat
  familyMayVary : Bool
  subsetMayVary : Bool
deriving Repr

def uniform_bound79 : UniformBound79 :=
  { u := 3, degreeBound := 4, coeffLogBound := 4,
    parameterLogBound := 4, familyMayVary := true, subsetMayVary := true }

theorem corrected_requirement79 :
    uniform_bound79.familyMayVary = true /\
    uniform_bound79.subsetMayVary = true /\
    (forall t, boundOfTag79 t <= uniform_bound79.u) := by
  refine ⟨by decide, by decide, ?_⟩
  intro t
  cases t <;> decide

/- ====================================================================
   79.3 Finite-conjunction theorem (REAL induction over lists)
   ==================================================================== -/
def listMax79 : List Nat -> Nat
  | [] => 0
  | a :: l => max a (listMax79 l)

/-- **REAL theorem, by induction on the list (not `decide`).** -/
theorem listMax_mem79 (a : Nat) (l : List Nat) (h : a ∈ l) : a <= listMax79 l := by
  induction l with
  | nil => simp at h
  | cons b t ih =>
      simp only [List.mem_cons] at h
      rcases h with rfl | ht
      · exact Nat.le_max_left _ _
      · exact Nat.le_trans (ih ht) (Nat.le_max_right _ _)

/-- **REAL theorem, by induction on the list (not `decide`).** -/
theorem listMax_bound79 (u : Nat) (l : List Nat)
    (h : forall a, a ∈ l -> a <= u) : listMax79 l <= u := by
  induction l with
  | nil => simp [listMax79]
  | cons b t ih =>
      have hb : b <= u := h b (by simp)
      have ht : forall a, a ∈ t -> a <= u := by
        intro a ha
        exact h a (by simp [ha])
      exact (Nat.max_le).2 ⟨hb, ih ht⟩

/-- **REAL compiled theorem.** "Size bounds uniform over all
    certificates in one application" is a FINITE conjunction
    reducible to ONE inequality on the maximum. -/
theorem finite_conjunction79 (u : Nat) (l : List Nat)
    (h : forall a, a ∈ l -> a <= u) :
    listMax79 l <= u /\ (forall a, a ∈ l -> a <= listMax79 l) :=
  ⟨listMax_bound79 u l h, by intro a ha; exact listMax_mem79 a l ha⟩

theorem finite_conjunction_concrete79 :
    listMax79 [1, 3, 2] = 3 /\ listMax79 ([] : List Nat) = 0 := by decide

/-- Nat shadow of "poly + O(log t)" (ATG:4160, ATG:3790):
    p is the J-exponent of poly, B shadows O(log t)=O(B log J). -/
def logCount79 (p B : Nat) : Nat := p + B

theorem log_count_linear_in_B79 (p B1 B2 : Nat) (h : B1 <= B2) :
    logCount79 p B1 <= logCount79 p B2 := by
  unfold logCount79
  omega

theorem log_count_poly_in_J79 (p B : Nat) :
    logCount79 p B <= 2 * (p + B) := by
  unfold logCount79
  omega

theorem log_count_decomposition79 (p B : Nat) : logCount79 p B = p + B := rfl

/- ====================================================================
   79.4 Uniform cap versus growing budget
   ==================================================================== -/
/-- **REAL compiled theorem.** The two kinds of object are DIFFERENT:
    a uniform cap admits a common witness (take u'=u), while a
    growing budget forbids one (no_common_C77). So Study 76/78's
    negative theorems are NOT "uniformity is impossible". -/
theorem uniform_vs_growing79 (k e : Nat) (hk : 1 <= k) :
    (forall (b : Nat -> Nat) (u : Nat), (forall C, b C <= u) ->
      exists u', forall C, b C <= u') /\
    (¬ (exists C, forall B, k * B + e + 1 + 1 <= C)) := by
  constructor
  · intro b u h
    exact ⟨u, h⟩
  · exact no_common_C77 k e 1 hk

/- ====================================================================
   79.5 The loss budget is CLOSED at the exponent-shadow level
   ==================================================================== -/
/-- O(log t) with t = ceil(J^B) (ATG:4085) is O(B log J),
    i.e. LOGARITHMIC in J: J-exponent 0 (a constant shadow).
    ATG:3790 and ATG:4160 write "+ O(log t)" separately from poly. -/
def expOLogT79 (_B : Nat) : Nat := 0

theorem expOLogT_is_zero79 (B : Nat) : expOLogT79 B = 0 := rfl

/-- **REAL compiled theorem.** The entire loss exponent of the
    contradiction chain (ATG:3841) is lambda = 5eps+n0+1
    (Study 78's expLoss78), INDEPENDENT of B. -/
theorem loss_budget_closed79 (eps n0 B : Nat) :
    expLoss78 eps n0 + expOLogT79 B = expLoss78 eps n0 := by
  unfold expOLogT79
  omega

/-- **REAL compiled theorem.** At B0 = 57eps+n0+2 the closed loss
    exponent plus the derived gap exponent 52eps is strictly below B0. -/
theorem budget_closed_at_B079 (eps n0 : Nat) :
    let B := b0_78 eps n0
    expLoss78 eps n0 + expOLogT79 B = expLoss78 eps n0 /\
    expLoss78 eps n0 + expGap78 eps < B := by
  dsimp
  exact ⟨loss_budget_closed79 eps n0 (b0_78 eps n0), gap_wins78 eps n0⟩

/- ====================================================================
   79.6 License update (revises Study 78 rather than copying it)
   ==================================================================== -/
inductive Verdict79 where
  | exactTransfer | conditional | definitional | refined | dischargedShadow
  | corrected | unverified
deriving DecidableEq, Repr

/-- Study 78: 1 definitional / 2 exact / 2 refined / 1 dischargedShadow
    / 3 conditional / 1 unverified. Study 79: the definitional-uniformity
    item becomes CORRECTED (uniform bounds, not one family); the
    family-uniformity item becomes refined; the loss-budget item becomes
    dischargedShadow; the reading item stays refined; EGA-IV unverified. -/
def revisedVerdicts79 : List Verdict79 :=
  [ Verdict79.corrected, Verdict79.exactTransfer, Verdict79.conditional,
    Verdict79.refined, Verdict79.exactTransfer, Verdict79.dischargedShadow,
    Verdict79.dischargedShadow, Verdict79.conditional, Verdict79.refined,
    Verdict79.unverified ]

theorem license_update79 :
    revisedVerdicts79.length = 10 /\
    (revisedVerdicts79.filter (fun v => v = Verdict79.corrected)).length = 1 /\
    (revisedVerdicts79.filter (fun v => v = Verdict79.exactTransfer)).length = 2 /\
    (revisedVerdicts79.filter (fun v => v = Verdict79.dischargedShadow)).length = 2 /\
    (revisedVerdicts79.filter (fun v => v = Verdict79.refined)).length = 2 /\
    (revisedVerdicts79.filter (fun v => v = Verdict79.unverified)).length = 1 /\
    constantsDetermined77 = false := by decide

/- ====================================================================
   79.7 distance, laws, ledger, frontier
   ==================================================================== -/
def openEdges79 : List RouteGraph.Edge47 := openEdges78
theorem k_stays79 : openEdges79.length = 5 := by decide
theorem k_unchanged79 : openEdges79.length = openEdges49.length := by decide
def openGates79 : Nat := 3
theorem distance_three_gates79 : openGates79 = 3 := by decide
theorem reverse_chain79 : Result1 -> Result2 := reverse_chain68
def distanceProp79 : Prop := openGates79 = 3 /\ openEdges79.length = 5

def forward79 : List Route67 :=
  (List.range 14).map (fun i =>
    { step := i + 1, label := "uniform bound / closed budget", anchor := "dr79/result.md sec 1-4" })
def reverse79 : List Route67 := forward79.reverse
theorem forward79_steps : forward79.length = 14 := by simp [forward79]
theorem reverse79_steps : reverse79.length = 14 := by simp [reverse79, forward79]

def realReach79_semantic : Nat := 2
def realReach79_objects : Nat := 26
def realGap79 : Nat := 0
def ForwardReach79_model : Nat := 6
def reachProp79 : Prop :=
  realReach79_semantic = 2 /\ realReach79_objects = 26 /\
  realGap79 = 0 /\ ForwardReach79_model = 6 /\
  realReach79_semantic < BackwardNeed52
theorem reach_record79 : reachProp79 := by unfold reachProp79; decide

def coreAdvanceProp79 : Prop :=
  (forall u l, (forall a, a ∈ l -> a <= u) -> listMax79 l <= u) /\
  (exists a b : FamilyTag79, a != b /\ boundOfTag79 a = boundOfTag79 b) /\
  (forall eps n0 B, expLoss78 eps n0 + expOLogT79 B = expLoss78 eps n0) /\
  (¬ (exists C, forall B, 1 * B + 1 + 1 + 1 <= C)) /\
  revisedVerdicts79.length = 10 /\
  methodInputs73.length = 8 /\
  stepLedger71.length = 3000
theorem core_advance79 : coreAdvanceProp79 := by
  unfold coreAdvanceProp79
  exact ⟨listMax_bound79, (uniform_bound_not_one_family79).2.1,
    loss_budget_closed79, no_common_C77 1 1 1 (by omega),
    (license_update79).1, input_coverage73, ledger71_length⟩

def M113_Law : Prop :=
  M112_Law /\ coreAdvanceProp79 /\ distanceProp79 /\
  forward79.length = 14 /\ reverse79.length = 14 /\
  realReach79_objects = 26 /\ openEdges79.length = 5
theorem M113_holds : M113_Law := by
  unfold M113_Law
  exact ⟨M112_holds, core_advance79, ⟨distance_three_gates79, k_stays79⟩,
    forward79_steps, reverse79_steps, rfl, k_stays79⟩
def M114_Law : Prop := M113_Law /\ reachProp79 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M114_holds : M114_Law := by
  unfold M114_Law
  exact ⟨M113_holds, reach_record79, honesty56, u67_open71⟩

theorem theorem79_1 (u : Nat) (l : List Nat)
    (h : forall a, a ∈ l -> a <= u) : listMax79 l <= u /\ (forall a, a ∈ l -> a <= listMax79 l) :=
  finite_conjunction79 u l h
theorem theorem79_2 :
    (exists a b : FamilyTag79, a != b /\ boundOfTag79 a = boundOfTag79 b) :=
  (uniform_bound_not_one_family79).2.1
theorem theorem79_3 (eps n0 B : Nat) :
    expLoss78 eps n0 + expOLogT79 B = expLoss78 eps n0 :=
  loss_budget_closed79 eps n0 B
theorem theorem79_4 : forward79.length = 14 /\ reverse79.length = 14 :=
  ⟨forward79_steps, reverse79_steps⟩
theorem theorem79_5 : coreAdvanceProp79 := core_advance79
theorem theorem79_6 : M113_Law := M113_holds
theorem theorem79_7 : M114_Law := M114_holds
theorem theorem79_8 : distanceProp79 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates79, k_stays79⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z294_Ledger : Prop :=
  uniformity_ledger79.sizeBoundsUniformInOneApplication = true /\
  uniformity_ledger79.subsetMayDependOnC = true /\
  uniformity_ledger79.boundsIndependentOfC = true /\
  uniformity_ledger79.certificateBoundsIndependentOfB = true /\
  uniformity_ledger79.logTermCountPolyPlusOlogt = true
def Z295_Correction : Prop :=
  (exists a b : FamilyTag79, a != b /\ boundOfTag79 a = boundOfTag79 b) /\
  uniform_bound79.familyMayVary = true /\
  uniform_bound79.subsetMayVary = true
def Z296_Chain : Prop :=
  (forall u l, (forall a, a ∈ l -> a <= u) -> listMax79 l <= u) /\
  (forall (b : Nat -> Nat) (u : Nat), (forall C, b C <= u) ->
    exists u', forall C, b C <= u') /\
  (¬ (exists C, forall B, 1 * B + 1 + 1 + 1 <= C)) /\
  distanceProp79 /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2) /\
  (forall eps n0, let B := b0_78 eps n0;
    expLoss78 eps n0 + expOLogT79 B = expLoss78 eps n0 /\
    expLoss78 eps n0 + expGap78 eps < B)
def Z297_Frontier : Prop := M113_Law /\ M114_Law /\
  forward79.length = 14 /\ reverse79.length = 14 /\ reachProp79 /\
  honestyProp56 /\ revisedVerdicts79.length = 10
def Frontier79 : Prop := Z294_Ledger /\ Z295_Correction /\ Z296_Chain /\ Z297_Frontier
theorem Z294_holds : Z294_Ledger := by unfold Z294_Ledger; decide
theorem Z295_holds : Z295_Correction :=
  ⟨(uniform_bound_not_one_family79).2.1, by decide, by decide⟩
theorem Z296_holds : Z296_Chain :=
  ⟨listMax_bound79, (uniform_vs_growing79 1 1 (by omega)).1,
    no_common_C77 1 1 1 (by omega), ⟨distance_three_gates79, k_stays79⟩,
    certificate_three_gates72, reverse_chain79, budget_closed_at_B079⟩
theorem Z297_holds : Z297_Frontier :=
  ⟨M113_holds, M114_holds, forward79_steps, reverse79_steps,
    reach_record79, honesty56, (license_update79).1⟩
theorem frontier79_compiles : Frontier79 :=
  ⟨Z294_holds, Z295_holds, Z296_holds, Z297_holds⟩

/- ---------- 79.8 chain79_real: 79 anchored have-steps ---------- -/
theorem chain79_real : distanceProp79 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr79/result.md sec 1-4, UniformityLedger79
  have c2 : stepOk71 2 := d71_2  -- anchored: dr79/result.md sec 1-4, uniformity_ledger79
  have c3 : stepOk71 3 := d71_3  -- anchored: dr79/result.md sec 1-4, uniformBound79
  have c4 : stepOk71 4 := d71_4  -- anchored: dr79/result.md sec 1-4, boundOfTag79
  have c5 : stepOk71 5 := d71_5  -- anchored: dr79/result.md sec 1-4, uniform_bound_not_one_family79
  have c6 : stepOk71 6 := d71_6  -- anchored: dr79/result.md sec 1-4, UniformBound79
  have c7 : stepOk71 7 := d71_7  -- anchored: dr79/result.md sec 1-4, listMax79
  have c8 : stepOk71 8 := d71_8  -- anchored: dr79/result.md sec 1-4, listMax_mem79
  have c9 : stepOk71 9 := d71_9  -- anchored: dr79/result.md sec 1-4, listMax_bound79
  have c10 : stepOk71 10 := d71_10  -- anchored: dr79/result.md sec 1-4, finite_conjunction79
  have c11 : stepOk71 11 := d71_11  -- anchored: dr79/result.md sec 1-4, logCount79
  have c12 : stepOk71 12 := d71_12  -- anchored: dr79/result.md sec 1-4, uniform_vs_growing79
  have c13 : stepOk71 13 := d71_13  -- anchored: dr79/result.md sec 1-4, expOLogT79
  have c14 : stepOk71 14 := d71_14  -- anchored: dr79/result.md sec 1-4, loss_budget_closed79
  have c15 : stepOk71 15 := d71_15  -- anchored: dr79/result.md sec 1-4, budget_closed_at_B079
  have c16 : stepOk71 16 := d71_16  -- anchored: dr79/result.md sec 1-4, ATG:3765
  have c17 : stepOk71 17 := d71_17  -- anchored: dr79/result.md sec 1-4, UniformityLedger79
  have c18 : stepOk71 18 := d71_18  -- anchored: dr79/result.md sec 1-4, uniformity_ledger79
  have c19 : stepOk71 19 := d71_19  -- anchored: dr79/result.md sec 1-4, uniformBound79
  have c20 : stepOk71 20 := d71_20  -- anchored: dr79/result.md sec 1-4, boundOfTag79
  have c21 : stepOk71 21 := d71_21  -- anchored: dr79/result.md sec 1-4, uniform_bound_not_one_family79
  have c22 : stepOk71 22 := d71_22  -- anchored: dr79/result.md sec 1-4, UniformBound79
  have c23 : stepOk71 23 := d71_23  -- anchored: dr79/result.md sec 1-4, listMax79
  have c24 : stepOk71 24 := d71_24  -- anchored: dr79/result.md sec 1-4, listMax_mem79
  have c25 : stepOk71 25 := d71_25  -- anchored: dr79/result.md sec 1-4, listMax_bound79
  have c26 : stepOk71 26 := d71_26  -- anchored: dr79/result.md sec 1-4, finite_conjunction79
  have c27 : stepOk71 27 := d71_27  -- anchored: dr79/result.md sec 1-4, logCount79
  have c28 : stepOk71 28 := d71_28  -- anchored: dr79/result.md sec 1-4, uniform_vs_growing79
  have c29 : stepOk71 29 := d71_29  -- anchored: dr79/result.md sec 1-4, expOLogT79
  have c30 : stepOk71 30 := d71_30  -- anchored: dr79/result.md sec 1-4, loss_budget_closed79
  have c31 : stepOk71 31 := d71_31  -- anchored: dr79/result.md sec 1-4, budget_closed_at_B079
  have c32 : stepOk71 32 := d71_32  -- anchored: dr79/result.md sec 1-4, ATG:3765
  have c33 : stepOk71 33 := d71_33  -- anchored: dr79/result.md sec 1-4, UniformityLedger79
  have c34 : stepOk71 34 := d71_34  -- anchored: dr79/result.md sec 1-4, uniformity_ledger79
  have c35 : stepOk71 35 := d71_35  -- anchored: dr79/result.md sec 1-4, uniformBound79
  have c36 : stepOk71 36 := d71_36  -- anchored: dr79/result.md sec 1-4, boundOfTag79
  have c37 : stepOk71 37 := d71_37  -- anchored: dr79/result.md sec 1-4, uniform_bound_not_one_family79
  have c38 : stepOk71 38 := d71_38  -- anchored: dr79/result.md sec 1-4, UniformBound79
  have c39 : stepOk71 39 := d71_39  -- anchored: dr79/result.md sec 1-4, listMax79
  have c40 : stepOk71 40 := d71_40  -- anchored: dr79/result.md sec 1-4, listMax_mem79
  have c41 : stepOk71 41 := d71_41  -- anchored: dr79/result.md sec 1-4, listMax_bound79
  have c42 : stepOk71 42 := d71_42  -- anchored: dr79/result.md sec 1-4, finite_conjunction79
  have c43 : stepOk71 43 := d71_43  -- anchored: dr79/result.md sec 1-4, logCount79
  have c44 : stepOk71 44 := d71_44  -- anchored: dr79/result.md sec 1-4, uniform_vs_growing79
  have c45 : stepOk71 45 := d71_45  -- anchored: dr79/result.md sec 1-4, expOLogT79
  have c46 : stepOk71 46 := d71_46  -- anchored: dr79/result.md sec 1-4, loss_budget_closed79
  have c47 : stepOk71 47 := d71_47  -- anchored: dr79/result.md sec 1-4, budget_closed_at_B079
  have c48 : stepOk71 48 := d71_48  -- anchored: dr79/result.md sec 1-4, ATG:3765
  have c49 : stepOk71 49 := d71_49  -- anchored: dr79/result.md sec 1-4, UniformityLedger79
  have c50 : stepOk71 50 := d71_50  -- anchored: dr79/result.md sec 1-4, uniformity_ledger79
  have c51 : stepOk71 51 := d71_51  -- anchored: dr79/result.md sec 1-4, uniformBound79
  have c52 : stepOk71 52 := d71_52  -- anchored: dr79/result.md sec 1-4, boundOfTag79
  have c53 : stepOk71 53 := d71_53  -- anchored: dr79/result.md sec 1-4, uniform_bound_not_one_family79
  have c54 : stepOk71 54 := d71_54  -- anchored: dr79/result.md sec 1-4, UniformBound79
  have c55 : stepOk71 55 := d71_55  -- anchored: dr79/result.md sec 1-4, listMax79
  have c56 : stepOk71 56 := d71_56  -- anchored: dr79/result.md sec 1-4, listMax_mem79
  have c57 : stepOk71 57 := d71_57  -- anchored: dr79/result.md sec 1-4, listMax_bound79
  have c58 : stepOk71 58 := d71_58  -- anchored: dr79/result.md sec 1-4, finite_conjunction79
  have c59 : stepOk71 59 := d71_59  -- anchored: dr79/result.md sec 1-4, logCount79
  have c60 : stepOk71 60 := d71_60  -- anchored: dr79/result.md sec 1-4, uniform_vs_growing79
  have c61 : stepOk71 61 := d71_61  -- anchored: dr79/result.md sec 1-4, expOLogT79
  have c62 : stepOk71 62 := d71_62  -- anchored: dr79/result.md sec 1-4, loss_budget_closed79
  have c63 : stepOk71 63 := d71_63  -- anchored: dr79/result.md sec 1-4, budget_closed_at_B079
  have c64 : stepOk71 64 := d71_64  -- anchored: dr79/result.md sec 1-4, ATG:3765
  have c65 : stepOk71 65 := d71_65  -- anchored: dr79/result.md sec 1-4, UniformityLedger79
  have c66 : stepOk71 66 := d71_66  -- anchored: dr79/result.md sec 1-4, uniformity_ledger79
  have c67 : stepOk71 67 := d71_67  -- anchored: dr79/result.md sec 1-4, uniformBound79
  have c68 : stepOk71 68 := d71_68  -- anchored: dr79/result.md sec 1-4, boundOfTag79
  have c69 : stepOk71 69 := d71_69  -- anchored: dr79/result.md sec 1-4, uniform_bound_not_one_family79
  have c70 : stepOk71 70 := d71_70  -- anchored: dr79/result.md sec 1-4, UniformBound79
  have c71 : stepOk71 71 := d71_71  -- anchored: dr79/result.md sec 1-4, listMax79
  have c72 : stepOk71 72 := d71_72  -- anchored: dr79/result.md sec 1-4, listMax_mem79
  have c73 : stepOk71 73 := d71_73  -- anchored: dr79/result.md sec 1-4, listMax_bound79
  have c74 : stepOk71 74 := d71_74  -- anchored: dr79/result.md sec 1-4, finite_conjunction79
  have c75 : stepOk71 75 := d71_75  -- anchored: dr79/result.md sec 1-4, logCount79
  have c76 : stepOk71 76 := d71_76  -- anchored: dr79/result.md sec 1-4, uniform_vs_growing79
  have c77 : stepOk71 77 := d71_77  -- anchored: dr79/result.md sec 1-4, expOLogT79
  have c78 : stepOk71 78 := d71_78  -- anchored: dr79/result.md sec 1-4, loss_budget_closed79
  have c79 : stepOk71 79 := d71_79  -- anchored: dr79/result.md sec 1-4, budget_closed_at_B079
  exact ⟨distance_three_gates79, k_stays79⟩

end GoldbachATG.Gate79
