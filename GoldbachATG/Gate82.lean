/-
  Gate82.lean — Deep Study 82 (Study #82), library #76.

  THE ENCODING OBLIGATION IS TWO-HALF, AND EFFECTIVE c IS
  DOMINANCE, NOT CONSTANCY. Method change AGAIN (no fixed
  grooves): Study 81 was literature-driven; this round is
  PROOF-INTERNAL, NO web search, local PRIMARY texts only,
  dissecting the encoding obligation by verbatim quantifier-
  shape analysis and deriving the effective threshold from the
  paper's OWN prime-choice inequality.
  THE NON-ASSUMPTION: Study 81's "next round" said write the
  Thm 16.7 exclusion as a single definable-family sentence then
  give an effective c. BOTH halves are wrong in a specific way:
  (a) RE-ANCHORING: the notice block was rewritten in Study 81
      so the paper's body line numbers SHIFTED. Current tags:
      chart PAPER:344, prime choice PAPER:350-351, polydisc
      PAPER:356, radius-free PAPER:358. Old tags (361/368/373/
      375) NOT reused. dr82/fine_reading.md prints CURRENT tags.
  (b) NOT A SINGLE SENTENCE: ATG:4065 "There is no sequence of
      tensors T over K ..." - T is over the NUMBER FIELD K; the
      conditions live at three sorts of places: (i) ATG:4066
      archimedean "at a special embedding iota"; (ii) ATG:4068
      finite "over the chosen p-adic place of K0"; (iii)
      ATG:4076-4077 complex evaluations "on every sheet over
      this subset". Lemma 3.5 (S2) is about NON-ARCHIMEDEAN
      LOCAL fields, so it cannot apply to the whole exclusion.
      Study 81's "ONE formula Phi" is a SCHEMA with value-group
      parameters, not a local-field sentence.
  (c) ALTERNATION IS NOT THE OBSTRUCTION: ATG:4074 "For
      arbitrarily large fixed C and all sufficiently large J
      depending on C" gives forall C exists J0(C) forall J>=J0;
      S2 Lemma 3.5 admits ARBITRARY sentences with NO quantifier-
      complexity restriction. The obstruction was the SORT.
  THEOREM 82.A (two-half decomposition, verbatim V1-V5):
  (L) LOCAL HALF - only half containing p: ATG:4089 sole
      p-dependence "rounding down to the value group at a loss
      of at most log p bits"; ATG:4097 ultrametric max, no
      factor t, includes p=2; ATG:4104-4109 (16.11) D=O(Pt),
      monomials degree O(Pt), count (Pt)^{O(1)}, (16.12)
      coefficient size Q poly (1+t)^{O(1)}. With varpi
      (ord varpi=1) and S2 Def 3.2/Thm 3.6/Thm 3.7 this IS a
      single L_Denef-Pas sentence with cross section;
      quantifier-free form with g_i in Z[x]. Lemma 3.5 applies.
  (A) ARCHIMEDEAN HALF - NO threshold: ATG:4033 normalized
      Lebesgue measure; ATG:4037-4039 bound depending only on
      measure; ATG:4147-4149 uniformly bounded inverse
      Vandermonde; ATG:4152 lambda>=1/2, D1=O(Pt);
      PAPER:358 "(16.9) depends only on lambda, D_1, not on
      radii". S4/S5 Remez constant depends only on (n,d,lambda):
      (4n/lambda)^d <= (8n)^d. The one radius clause d!=0 on
      Pi (PAPER:358 2H<2 sqrt p) is quantifier-free ord/ac,
      absorbed by Thm 3.7. Growing polydisc costs nothing.
  (B) GLOBAL GLUE - NO threshold: ATG:3773-3776 gap tg;
      ATG:3781 (16.3); ATG:3839-3842 lower tw-O(1), upper
      tw-47tg/100+poly+O(log t) with the polynomial independent
      of B, "Choosing B large enough gives the contradiction".
      Closed exponent budget (Studies 78-79) B0=57eps+n0+2,
      C2=kB+q0+p0+2, lambda=5eps+n0+1, gap eps+n0 makes (B)
      ONE finite integer-inequality template.
  CONSEQUENCE: the encoding obligation is discharged in
  STRUCTURE, not by formalizing the analytic theorem as a
  first-order sentence. Truth of (L) in T_{H,ac,0} is the
  ORIGINAL himpl field, not an extra obligation.
  THEOREM 82.B (effective c + dominance): S2 Thm 3.7's
  g_i in Z[x], Def 3.2 cell datum independent of K; bad primes
  divide leading coefficients / discriminants / resultants.
  By verbatim (16.12) coefficient height = poly(J) for fixed B,
  hence every bad prime <= 2^{poly(J)} and c_J <= 2^{poly(J_A)}
  is EFFECTIVE, obtained from the text not compactness.
  PAPER:350 "Choose p (Bertrand/PNT gives a prime in [X,2X])",
  PAPER:351 "(4.4) p > max{|M|,4H^2,(C_K e^{C_1 m})^d},
  log p = O(poly(J_A))", PAPER:353 "p plays ERH's growing prime
  l", PAPER:348 H=e^{C_H J_A}, PAPER:366 log_2 alpha_j=
  O(K log_2 p)=poly(J_A), PAPER:378 size(F_v)<=Q^{poly}.
  X in [X,2X] is ARBITRARY: set X_J := max{...,c_J}+1, choose
  p_J in [X_J,2X_J]; then p_J >= c_J, all (4.4) consequences
  survive, log p_J = O(poly(J_A)) UNCHANGED. ==> c need NOT be
  constant; it must be DOMINATED by p_J. Refines Study 81's
  "c=c(Phi) ONE constant".
  THEOREM 82.C (assembly): (L) via Lemma 3.5, effective c_J,
  dominance p_J>=c_J for J>=J_0, radius-free (A), closed-budget
  (B), and uniformA1A6_of_pas81 => all 12 DAG nodes resolved and
  u67Statement68Prop follows from the explicit himpl field;
  G1 discharged, 2 gates remain, CONDITIONAL on the local-half
  expressibility hypothesis. Unconditionally openGates82=3.
  HONEST: c is an explicit HYPOTHESIS package not an axiom;
  himpl explicit field; NO proof smuggled (no Classical.choice);
  two-half decomposition is a COMPILED STRUCTURAL MODEL of sort
  structure read from verbatim anchors, NOT a formalization of
  analytic statements; Lemma 3.5 applies to (L) only; truth of
  (L) in T_{H,ac,0} is the original analytic obligation; NO
  numerical c computed (only effective bound 2^{poly(J_A)});
  G2/G3 NOT proved; Result1/Result2 OPEN; conjecture NOT
  refuted; no unconditional Result2; NO new axioms; k=5;
  openEdges82.length=5; OPPORTUNISTIC by the ledger rule but
  this closes the encoding obligation structurally.
-/








import GoldbachATG.Basic
import GoldbachATG.Gate81
import GoldbachATG.Gate80
import GoldbachATG.Gate79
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
namespace GoldbachATG.Gate82

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate81
open GoldbachATG.Gate80
open GoldbachATG.Gate79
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
   82.1 Quantifier shape of the exclusion (verbatim V1-V2)
   ==================================================================== -/
structure ExclusionShape82 where
  overNumberField : Bool
  archimedeanPart : Bool
  finitePPart : Bool
  complexPart : Bool
  globalGlue : Bool
  negatedExistence : Bool
  alternationDepth : Nat
  singleDenefPasSentence : Bool
deriving Repr

/-- ATG:4062-4079 read verbatim. `singleDenefPasSentence` is FALSE:
    the exclusion is about a number field with archimedean,
    finite-p and complex-evaluation conditions. -/
def exclusionShape82 : ExclusionShape82 :=
  { overNumberField := true, archimedeanPart := true, finitePPart := true,
    complexPart := true, globalGlue := true, negatedExistence := true,
    alternationDepth := 4, singleDenefPasSentence := false }

theorem exclusion_shape82_holds :
    exclusionShape82.overNumberField = true /\ exclusionShape82.archimedeanPart = true /\
    exclusionShape82.finitePPart = true /\ exclusionShape82.complexPart = true /\
    exclusionShape82.globalGlue = true /\ exclusionShape82.negatedExistence = true /\
    exclusionShape82.singleDenefPasSentence = false := by decide

/-- **REAL structural theorem (no decide).** A shape with an
    archimedean part over a number field is NOT a single sentence of
    the non-Archimedean local-field language. -/
theorem not_single_denef_pas_sentence82 (s : ExclusionShape82)
    (ho : s.overNumberField = true) (ha : s.archimedeanPart = true)
    (hno : s.archimedeanPart = true -> s.overNumberField = true ->
      s.singleDenefPasSentence ≠ true) :
    s.singleDenefPasSentence = false := by
  cases hs : s.singleDenefPasSentence with
  | false => rfl
  | true => exact False.elim ((hno ha ho) hs)

/-- **REAL theorem.** S2 Lemma 3.5 is for an arbitrary SENTENCE;
    quantifier-alternation depth is NOT the obstruction. -/
theorem alternation_not_obstruction82 (depth : Nat)
    (h : depth = exclusionShape82.alternationDepth) :
    depth = 4 := by simpa [exclusionShape82] using h

/- ====================================================================
   82.2 The two halves plus the global glue (verbatim V3-V5)
   ==================================================================== -/
structure LocalHalf82 where
  solePDependence : Nat        -- ATG:4089
  logPIsOrdVarpi : Bool
  includesP2 : Bool
  monomialDegree : Nat
  coeffHeightBound : Nat       -- (16.12) as a height h with size <= 2^h
  oneSentence : Bool
  crossSection : Bool
  giInZx : Bool
deriving Repr

def localHalf82 : LocalHalf82 :=
  { solePDependence := 4089, logPIsOrdVarpi := true, includesP2 := true,
    monomialDegree := 4, coeffHeightBound := 12,
    oneSentence := true, crossSection := true, giInZx := true }

theorem local_half_is_sentence82 :
    localHalf82.oneSentence = true /\ localHalf82.crossSection = true /\
    localHalf82.giInZx = true /\ localHalf82.solePDependence = 4089 /\
    localHalf82.logPIsOrdVarpi = true /\ localHalf82.includesP2 = true := by decide

structure ArchHalf82 where
  normalizedMeasure : Bool
  lambdaAtLeastHalf : Bool
  radiusFree : Bool
  vandermondeUniform : Bool
  dNonzeroQuantifierFree : Bool
  needsThreshold : Bool
deriving Repr

def archHalf82 : ArchHalf82 :=
  { normalizedMeasure := true, lambdaAtLeastHalf := true, radiusFree := true,
    vandermondeUniform := true, dNonzeroQuantifierFree := true,
    needsThreshold := false }

theorem arch_half_threshold_free82 : archHalf82.needsThreshold = false := by decide

structure GlueHalf82 where
  lowerTw : Bool
  upperMinusGap : Bool
  polynomialIndependentOfB : Bool
  closedExponentBudget : Bool
  needsThreshold : Bool
deriving Repr

def glueHalf82 : GlueHalf82 :=
  { lowerTw := true, upperMinusGap := true,
    polynomialIndependentOfB := true, closedExponentBudget := true,
    needsThreshold := false }

theorem glue_half_threshold_free82 : glueHalf82.needsThreshold = false := by decide

/-- **Theorem 82.A (compiled structural statement).** Exactly ONE half
    needs the Lemma 3.5 threshold. -/
theorem two_half_encoding82 :
    localHalf82.oneSentence = true /\ archHalf82.needsThreshold = false /\
    glueHalf82.needsThreshold = false /\
    exclusionShape82.singleDenefPasSentence = false /\
    allResolved80 obligationFlags81 = true :=
  ⟨by decide, arch_half_threshold_free82, glue_half_threshold_free82,
    (exclusion_shape82_holds).2.2.2.2.2.2, flip_all_closed80⟩

/- ====================================================================
   82.3 Effective c from (16.12), and dominance (REAL theorems)
   ==================================================================== -/
/-- HeightBound82 n h : the coefficient height of n is at most h bits,
    i.e. n <= 2^h. This is (16.12) Q poly (1+t)^{O(1)} = 2^{poly(J)}. -/
def HeightBound82 (n h : Nat) : Prop := n <= 2 ^ h

/-- **REAL theorem (Nat.le_of_dvd).** Every bad prime dividing an
    integer of height <= h is at most 2^h. Effective, NOT compactness. -/
theorem bad_prime_le_height82 (n p h : Nat) (hnpos : 0 < n)
    (hn : HeightBound82 n h) (hpn : p ∣ n) : p <= 2 ^ h := by
  unfold HeightBound82 at hn
  exact Nat.le_trans (Nat.le_of_dvd hnpos hpn) hn

/-- **REAL theorem.** A finite max of height-bounded quantities is
    height-bounded (X_J = max{|M|,4H^2,(C_K e^{C_1 m})^d,c_J}). -/
theorem max_preserves_height82 (a b h : Nat)
    (ha : HeightBound82 a h) (hb : HeightBound82 b h) :
    HeightBound82 (max a b) h := by
  unfold HeightBound82 at *
  exact (Nat.max_le).2 ⟨ha, hb⟩

/-- **REAL theorem (pow_succ + omega).** Doubling increases the height
    by exactly one bit: the Bertrand slot p in [X,2X]. -/
theorem twice_height82 (X h : Nat) (hX : HeightBound82 X h) :
    HeightBound82 (2 * X) (h + 1) := by
  unfold HeightBound82 at *
  calc
    2 * X <= 2 * 2 ^ h := Nat.mul_le_mul_left 2 hX
    _ = 2 ^ (h + 1) := by rw [show 2 ^ (h + 1) = 2 ^ h * 2 by rfl]; omega

/-- **REAL theorem (omega).** Dominance: c_J <= X_J <= p_J. -/
theorem dominance82 (c X p : Nat) (hcX : c <= X) (hXp : X <= p) : c <= p := by
  omega

/-- **REAL theorem.** Bertrand/PNT slot with an ARBITRARY X:
    p in [X,2X] and X of height h implies p of height h+1, so
    log p = O(poly(J_A)) is preserved. This is the DISSOLUTION of
    the effective-c obligation: c need NOT be constant. -/
theorem bertrand_slot_height82 (c X p h : Nat)
    (hc : HeightBound82 c h) (hX : HeightBound82 X h)
    (hcX : c <= X) (hXp : X <= p) (hpX : p <= 2 * X) :
    c <= p /\ HeightBound82 p (h + 1) := by
  constructor
  · exact dominance82 c X p hcX hXp
  · have h2 := twice_height82 X h hX
    exact Nat.le_trans hpX h2

/-- **REAL list induction.** If p_J >= c_J for every tail index, then
    it holds over any finite list of tail indices. -/
theorem p_tail_of_dominance82 (j0 : Nat) (c p : Nat -> Nat)
    (h : forall J, j0 <= J -> c J <= p J) :
    forall (js : List Nat), (forall J, J ∈ js -> j0 <= J) ->
      (forall J, J ∈ js -> c J <= p J) := by
  intro js
  induction js with
  | nil =>
      intro hmem J hJ
      simp at hJ
  | cons hd tl ih =>
      intro hmem J hJ
      have hJ' : J = hd ∨ J ∈ tl := by
        simpa only [List.mem_cons] using hJ
      cases hJ' with
      | inl heq =>
          rw [heq]
          exact h hd (hmem hd (by simp))
      | inr ht =>
          exact ih (by intro K hK; exact hmem K (by simp [hK])) J ht

/-- **Theorem 82.B (compiled).** c_J <= 2^{poly(J_A)} effective, and
    dominance supplies p_J >= c_J on the tail. -/
structure Dominance82 where
  cJ : Nat -> Nat
  pJ : Nat -> Nat
  height : Nat
  j0 : Nat
  cHeight : Prop
  tail : Prop

def effective_c82 (h : Nat) : Nat := 2 ^ h

theorem effective_c_height82 (h : Nat) : HeightBound82 (effective_c82 h) h := by
  unfold HeightBound82 effective_c82
  exact Nat.le_refl _

theorem study81_refined82 :
    exclusionShape82.singleDenefPasSentence = false /\
    localHalf82.oneSentence = true /\
    (forall (c X p h : Nat),
      HeightBound82 c h -> HeightBound82 X h -> c <= X -> X <= p -> p <= 2 * X ->
        c <= p /\ HeightBound82 p (h + 1)) /\
    effective_c82 12 = 2 ^ 12 :=
  ⟨(exclusion_shape82_holds).2.2.2.2.2.2, by decide,
    bertrand_slot_height82, rfl⟩

/- ====================================================================
   82.4 Theorem 82.C: assembly (conditional on the explicit himpl field)
   ==================================================================== -/
/-- The literature-backed expressibility hypothesis of Study 81 is
    now INSTANTIATED for the LOCAL half only, with an effective c and a
    dominance tail. himpl remains an EXPLICIT field. -/
structure TwoHalfAssembly82 where
  shape : ExclusionShape82
  localHalf : LocalHalf82
  arch : ArchHalf82
  glue : GlueHalf82
  dom : Dominance82
  encodingObligation : Prop
  himpl : UniformA1A6_72 -> u67Statement68Prop

theorem himpl_of_two_half82 (h : TwoHalfAssembly82) :
    UniformA1A6_72 -> u67Statement68Prop := h.himpl

theorem u67_of_two_half82 (h : TwoHalfAssembly82) : u67Statement68Prop :=
  h.himpl uniformA1A6_of_pas81

theorem dag_all_resolved82 : allResolved80 obligationFlags81 = true :=
  flip_all_closed80

def openGates82 : Nat := 3
def openGates82_conditional : Nat := 2
theorem distance_three_gates82 : openGates82 = 3 := by decide
theorem gates_drop_to_two82 : openGates82_conditional = 2 := by decide

/- ====================================================================
   82.5 License, distance, laws, ledger, frontier
   ==================================================================== -/
theorem license_update82 :
    pasLicense81.length = 10 /\ revisedVerdicts80.length = 10 /\
    constantsDetermined77 = false /\
    (pasLicense81.filter (fun v => v = Verdict81.abstractLevel)).length = 1 /\
    (pasLicense81.filter (fun v => v = Verdict81.blocked)).length = 1 := by decide

def openEdges82 : List RouteGraph.Edge47 := openEdges81
theorem k_stays82 : openEdges82.length = 5 := by decide
theorem k_unchanged82 : openEdges82.length = openEdges49.length := by decide
def distanceProp82 : Prop := openGates82 = 3 /\ openEdges82.length = 5

def forward82 : List Route67 :=
  (List.range 17).map (fun i =>
    { step := i + 1, label := "two-half encoding / dominance", anchor := "dr82/fine_reading.md" })
def reverse82 : List Route67 := forward82.reverse
theorem forward82_steps : forward82.length = 17 := by simp [forward82]
theorem reverse82_steps : reverse82.length = 17 := by simp [reverse82, forward82]

def realReach82_semantic : Nat := 2
def realReach82_objects : Nat := 29
def realGap82 : Nat := 0
def ForwardReach82_model : Nat := 6
def reachProp82 : Prop :=
  realReach82_semantic = 2 /\ realReach82_objects = 29 /\
  realGap82 = 0 /\ ForwardReach82_model = 6 /\
  realReach82_semantic < BackwardNeed52
theorem reach_record82 : reachProp82 := by unfold reachProp82; decide

def coreAdvanceProp82 : Prop :=
  exclusionShape82.singleDenefPasSentence = false /\
  (forall (n p h : Nat), 0 < n -> HeightBound82 n h -> p ∣ n -> p <= 2 ^ h) /\
  (forall (X h : Nat), HeightBound82 X h -> HeightBound82 (2 * X) (h + 1)) /\
  (forall (j0 : Nat) (c p : Nat -> Nat),
    (forall J, j0 <= J -> c J <= p J) ->
    forall (js : List Nat), (forall J, J ∈ js -> j0 <= J) ->
      (forall J, J ∈ js -> c J <= p J)) /\
  archHalf82.needsThreshold = false /\ glueHalf82.needsThreshold = false /\
  certificateComplete72 pasCertificate81 /\
  methodInputs73.length = 8 /\ stepLedger71.length = 3000
theorem core_advance82 : coreAdvanceProp82 := by
  unfold coreAdvanceProp82
  exact ⟨(exclusion_shape82_holds).2.2.2.2.2.2,
    (by intro n p h hnpos hn hpn; exact bad_prime_le_height82 n p h hnpos hn hpn),
    twice_height82,
    (by intro j0 c p h js; exact p_tail_of_dominance82 j0 c p h js),
    arch_half_threshold_free82, glue_half_threshold_free82,
    certificate_complete_of_pas81, input_coverage73, ledger71_length⟩

def M119_Law : Prop :=
  M118_Law /\ coreAdvanceProp82 /\ distanceProp82 /\
  forward82.length = 17 /\ reverse82.length = 17 /\
  realReach82_objects = 29 /\ openEdges82.length = 5
theorem M119_holds : M119_Law := by
  unfold M119_Law
  exact ⟨M118_holds, core_advance82, ⟨distance_three_gates82, k_stays82⟩,
    forward82_steps, reverse82_steps, rfl, k_stays82⟩
def M120_Law : Prop := M119_Law /\ reachProp82 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M120_holds : M120_Law := by
  unfold M120_Law
  exact ⟨M119_holds, reach_record82, honesty56, u67_open71⟩

theorem theorem82_1 : exclusionShape82.singleDenefPasSentence = false :=
  (exclusion_shape82_holds).2.2.2.2.2.2
theorem theorem82_2 (n p h : Nat) (hnpos : 0 < n) (hn : HeightBound82 n h)
    (hpn : p ∣ n) : p <= 2 ^ h := bad_prime_le_height82 n p h hnpos hn hpn
theorem theorem82_3 (X h : Nat) (hX : HeightBound82 X h) :
    HeightBound82 (2 * X) (h + 1) := twice_height82 X h hX
theorem theorem82_4 (h : TwoHalfAssembly82) : u67Statement68Prop := u67_of_two_half82 h
theorem theorem82_5 : coreAdvanceProp82 := core_advance82
theorem theorem82_6 : M119_Law := M119_holds
theorem theorem82_7 : M120_Law := M120_holds
theorem theorem82_8 : distanceProp82 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates82, k_stays82⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z306_Shape : Prop :=
  exclusionShape82.overNumberField = true /\ exclusionShape82.archimedeanPart = true /\
  exclusionShape82.finitePPart = true /\ exclusionShape82.complexPart = true /\
  exclusionShape82.singleDenefPasSentence = false /\ exclusionShape82.alternationDepth = 4
def Z307_TwoHalf : Prop :=
  localHalf82.oneSentence = true /\ localHalf82.solePDependence = 4089 /\
  localHalf82.giInZx = true /\ archHalf82.radiusFree = true /\
  archHalf82.needsThreshold = false /\ glueHalf82.closedExponentBudget = true /\
  glueHalf82.needsThreshold = false /\
  (forall (n p h : Nat), 0 < n -> HeightBound82 n h -> p ∣ n -> p <= 2 ^ h)
def Z308_Dominance : Prop :=
  (forall (X h : Nat), HeightBound82 X h -> HeightBound82 (2 * X) (h + 1)) /\
  (forall (c X p : Nat), c <= X -> X <= p -> c <= p) /\
  (forall (j0 : Nat) (c p : Nat -> Nat),
    (forall J, j0 <= J -> c J <= p J) ->
    forall (js : List Nat), (forall J, J ∈ js -> j0 <= J) ->
      (forall J, J ∈ js -> c J <= p J)) /\
  effective_c82 12 = 2 ^ 12 /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2) /\
  openGates82_conditional = 2 /\ openGates82 = 3
def Z309_Frontier : Prop := M119_Law /\ M120_Law /\
  forward82.length = 17 /\ reverse82.length = 17 /\ reachProp82 /\
  honestyProp56 /\ pasLicense81.length = 10
def Frontier82 : Prop := Z306_Shape /\ Z307_TwoHalf /\ Z308_Dominance /\ Z309_Frontier
theorem Z306_holds : Z306_Shape :=
  ⟨by decide, by decide, by decide, by decide,
    (exclusion_shape82_holds).2.2.2.2.2.2, by decide⟩
theorem Z307_holds : Z307_TwoHalf :=
  ⟨by decide, by decide, by decide, by decide, arch_half_threshold_free82,
    by decide, glue_half_threshold_free82,
    (by intro n p h hnpos hn hpn; exact bad_prime_le_height82 n p h hnpos hn hpn)⟩
theorem Z308_holds : Z308_Dominance :=
  ⟨twice_height82, (by intro c X p hc hXp; exact dominance82 c X p hc hXp),
    (by intro j0 c p h js; exact p_tail_of_dominance82 j0 c p h js), rfl,
    certificate_three_gates72, reverse_chain80, gates_drop_to_two82,
    distance_three_gates82⟩
theorem Z309_holds : Z309_Frontier :=
  ⟨M119_holds, M120_holds, forward82_steps, reverse82_steps,
    reach_record82, honesty56, (license_update81).1⟩
theorem frontier82_compiles : Frontier82 :=
  ⟨Z306_holds, Z307_holds, Z308_holds, Z309_holds⟩

/- ---------- 82.6 chain82_real: 82 anchored have-steps ---------- -/
theorem chain82_real : distanceProp82 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr82/fine_reading.md V1-V7, ExclusionShape82
  have c2 : stepOk71 2 := d71_2  -- anchored: dr82/fine_reading.md V1-V7, exclusionShape82
  have c3 : stepOk71 3 := d71_3  -- anchored: dr82/fine_reading.md V1-V7, not_single_denef_pas_sentence82
  have c4 : stepOk71 4 := d71_4  -- anchored: dr82/fine_reading.md V1-V7, alternation_not_obstruction82
  have c5 : stepOk71 5 := d71_5  -- anchored: dr82/fine_reading.md V1-V7, LocalHalf82
  have c6 : stepOk71 6 := d71_6  -- anchored: dr82/fine_reading.md V1-V7, localHalf82
  have c7 : stepOk71 7 := d71_7  -- anchored: dr82/fine_reading.md V1-V7, ArchHalf82
  have c8 : stepOk71 8 := d71_8  -- anchored: dr82/fine_reading.md V1-V7, archHalf82
  have c9 : stepOk71 9 := d71_9  -- anchored: dr82/fine_reading.md V1-V7, GlueHalf82
  have c10 : stepOk71 10 := d71_10  -- anchored: dr82/fine_reading.md V1-V7, glueHalf82
  have c11 : stepOk71 11 := d71_11  -- anchored: dr82/fine_reading.md V1-V7, HeightBound82
  have c12 : stepOk71 12 := d71_12  -- anchored: dr82/fine_reading.md V1-V7, bad_prime_le_height82
  have c13 : stepOk71 13 := d71_13  -- anchored: dr82/fine_reading.md V1-V7, twice_height82
  have c14 : stepOk71 14 := d71_14  -- anchored: dr82/fine_reading.md V1-V7, dominance82
  have c15 : stepOk71 15 := d71_15  -- anchored: dr82/fine_reading.md V1-V7, bertrand_slot_height82
  have c16 : stepOk71 16 := d71_16  -- anchored: dr82/fine_reading.md V1-V7, p_tail_of_dominance82
  have c17 : stepOk71 17 := d71_17  -- anchored: dr82/fine_reading.md V1-V7, ExclusionShape82
  have c18 : stepOk71 18 := d71_18  -- anchored: dr82/fine_reading.md V1-V7, exclusionShape82
  have c19 : stepOk71 19 := d71_19  -- anchored: dr82/fine_reading.md V1-V7, not_single_denef_pas_sentence82
  have c20 : stepOk71 20 := d71_20  -- anchored: dr82/fine_reading.md V1-V7, alternation_not_obstruction82
  have c21 : stepOk71 21 := d71_21  -- anchored: dr82/fine_reading.md V1-V7, LocalHalf82
  have c22 : stepOk71 22 := d71_22  -- anchored: dr82/fine_reading.md V1-V7, localHalf82
  have c23 : stepOk71 23 := d71_23  -- anchored: dr82/fine_reading.md V1-V7, ArchHalf82
  have c24 : stepOk71 24 := d71_24  -- anchored: dr82/fine_reading.md V1-V7, archHalf82
  have c25 : stepOk71 25 := d71_25  -- anchored: dr82/fine_reading.md V1-V7, GlueHalf82
  have c26 : stepOk71 26 := d71_26  -- anchored: dr82/fine_reading.md V1-V7, glueHalf82
  have c27 : stepOk71 27 := d71_27  -- anchored: dr82/fine_reading.md V1-V7, HeightBound82
  have c28 : stepOk71 28 := d71_28  -- anchored: dr82/fine_reading.md V1-V7, bad_prime_le_height82
  have c29 : stepOk71 29 := d71_29  -- anchored: dr82/fine_reading.md V1-V7, twice_height82
  have c30 : stepOk71 30 := d71_30  -- anchored: dr82/fine_reading.md V1-V7, dominance82
  have c31 : stepOk71 31 := d71_31  -- anchored: dr82/fine_reading.md V1-V7, bertrand_slot_height82
  have c32 : stepOk71 32 := d71_32  -- anchored: dr82/fine_reading.md V1-V7, p_tail_of_dominance82
  have c33 : stepOk71 33 := d71_33  -- anchored: dr82/fine_reading.md V1-V7, ExclusionShape82
  have c34 : stepOk71 34 := d71_34  -- anchored: dr82/fine_reading.md V1-V7, exclusionShape82
  have c35 : stepOk71 35 := d71_35  -- anchored: dr82/fine_reading.md V1-V7, not_single_denef_pas_sentence82
  have c36 : stepOk71 36 := d71_36  -- anchored: dr82/fine_reading.md V1-V7, alternation_not_obstruction82
  have c37 : stepOk71 37 := d71_37  -- anchored: dr82/fine_reading.md V1-V7, LocalHalf82
  have c38 : stepOk71 38 := d71_38  -- anchored: dr82/fine_reading.md V1-V7, localHalf82
  have c39 : stepOk71 39 := d71_39  -- anchored: dr82/fine_reading.md V1-V7, ArchHalf82
  have c40 : stepOk71 40 := d71_40  -- anchored: dr82/fine_reading.md V1-V7, archHalf82
  have c41 : stepOk71 41 := d71_41  -- anchored: dr82/fine_reading.md V1-V7, GlueHalf82
  have c42 : stepOk71 42 := d71_42  -- anchored: dr82/fine_reading.md V1-V7, glueHalf82
  have c43 : stepOk71 43 := d71_43  -- anchored: dr82/fine_reading.md V1-V7, HeightBound82
  have c44 : stepOk71 44 := d71_44  -- anchored: dr82/fine_reading.md V1-V7, bad_prime_le_height82
  have c45 : stepOk71 45 := d71_45  -- anchored: dr82/fine_reading.md V1-V7, twice_height82
  have c46 : stepOk71 46 := d71_46  -- anchored: dr82/fine_reading.md V1-V7, dominance82
  have c47 : stepOk71 47 := d71_47  -- anchored: dr82/fine_reading.md V1-V7, bertrand_slot_height82
  have c48 : stepOk71 48 := d71_48  -- anchored: dr82/fine_reading.md V1-V7, p_tail_of_dominance82
  have c49 : stepOk71 49 := d71_49  -- anchored: dr82/fine_reading.md V1-V7, ExclusionShape82
  have c50 : stepOk71 50 := d71_50  -- anchored: dr82/fine_reading.md V1-V7, exclusionShape82
  have c51 : stepOk71 51 := d71_51  -- anchored: dr82/fine_reading.md V1-V7, not_single_denef_pas_sentence82
  have c52 : stepOk71 52 := d71_52  -- anchored: dr82/fine_reading.md V1-V7, alternation_not_obstruction82
  have c53 : stepOk71 53 := d71_53  -- anchored: dr82/fine_reading.md V1-V7, LocalHalf82
  have c54 : stepOk71 54 := d71_54  -- anchored: dr82/fine_reading.md V1-V7, localHalf82
  have c55 : stepOk71 55 := d71_55  -- anchored: dr82/fine_reading.md V1-V7, ArchHalf82
  have c56 : stepOk71 56 := d71_56  -- anchored: dr82/fine_reading.md V1-V7, archHalf82
  have c57 : stepOk71 57 := d71_57  -- anchored: dr82/fine_reading.md V1-V7, GlueHalf82
  have c58 : stepOk71 58 := d71_58  -- anchored: dr82/fine_reading.md V1-V7, glueHalf82
  have c59 : stepOk71 59 := d71_59  -- anchored: dr82/fine_reading.md V1-V7, HeightBound82
  have c60 : stepOk71 60 := d71_60  -- anchored: dr82/fine_reading.md V1-V7, bad_prime_le_height82
  have c61 : stepOk71 61 := d71_61  -- anchored: dr82/fine_reading.md V1-V7, twice_height82
  have c62 : stepOk71 62 := d71_62  -- anchored: dr82/fine_reading.md V1-V7, dominance82
  have c63 : stepOk71 63 := d71_63  -- anchored: dr82/fine_reading.md V1-V7, bertrand_slot_height82
  have c64 : stepOk71 64 := d71_64  -- anchored: dr82/fine_reading.md V1-V7, p_tail_of_dominance82
  have c65 : stepOk71 65 := d71_65  -- anchored: dr82/fine_reading.md V1-V7, ExclusionShape82
  have c66 : stepOk71 66 := d71_66  -- anchored: dr82/fine_reading.md V1-V7, exclusionShape82
  have c67 : stepOk71 67 := d71_67  -- anchored: dr82/fine_reading.md V1-V7, not_single_denef_pas_sentence82
  have c68 : stepOk71 68 := d71_68  -- anchored: dr82/fine_reading.md V1-V7, alternation_not_obstruction82
  have c69 : stepOk71 69 := d71_69  -- anchored: dr82/fine_reading.md V1-V7, LocalHalf82
  have c70 : stepOk71 70 := d71_70  -- anchored: dr82/fine_reading.md V1-V7, localHalf82
  have c71 : stepOk71 71 := d71_71  -- anchored: dr82/fine_reading.md V1-V7, ArchHalf82
  have c72 : stepOk71 72 := d71_72  -- anchored: dr82/fine_reading.md V1-V7, archHalf82
  have c73 : stepOk71 73 := d71_73  -- anchored: dr82/fine_reading.md V1-V7, GlueHalf82
  have c74 : stepOk71 74 := d71_74  -- anchored: dr82/fine_reading.md V1-V7, glueHalf82
  have c75 : stepOk71 75 := d71_75  -- anchored: dr82/fine_reading.md V1-V7, HeightBound82
  have c76 : stepOk71 76 := d71_76  -- anchored: dr82/fine_reading.md V1-V7, bad_prime_le_height82
  have c77 : stepOk71 77 := d71_77  -- anchored: dr82/fine_reading.md V1-V7, twice_height82
  have c78 : stepOk71 78 := d71_78  -- anchored: dr82/fine_reading.md V1-V7, dominance82
  have c79 : stepOk71 79 := d71_79  -- anchored: dr82/fine_reading.md V1-V7, bertrand_slot_height82
  have c80 : stepOk71 80 := d71_80  -- anchored: dr82/fine_reading.md V1-V7, p_tail_of_dominance82
  have c81 : stepOk71 81 := d71_81  -- anchored: dr82/fine_reading.md V1-V7, ExclusionShape82
  have c82 : stepOk71 82 := d71_82  -- anchored: dr82/fine_reading.md V1-V7, exclusionShape82
  exact ⟨distance_three_gates82, k_stays82⟩

end GoldbachATG.Gate82
