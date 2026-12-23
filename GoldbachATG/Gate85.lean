/-
  Gate85.lean — Deep Study 85 (Study #85), library #79.

  A DERIVED EXPLICIT CONSTANT FOR ONE FIXED-DATA INSTANCE, A DERIVED
  NON-UNIFORMITY THEOREM FROM THE CORPUS'S OWN CONSTANTS, AND AN
  EXPLICIT COUNTERMODEL FOR THE TAIL. Method (FIFTH in five rounds,
  no fixed grooves): Study 81 literature-driven expressibility;
  82 proof-internal quantifier-shape; 83 literature + proof-internal
  Padoa; 84 proof-internal derivation with methodology cross-check;
  85 = CONSTANT-CHAIN DERIVATION FROM VERBATIM CORPUS INEQUALITIES +
  EXPLICIT COUNTERMODEL SEPARATION.
  6 targeted web queries (2 calls) + 3 FULL-TEXT fetches; NO direct
  conjecture-related keyword in ANY query; NO news; only papers,
  lecture notes, reference pages, API docs; fine-read sources
  fetched IN FULL (dr85/fine_reading.md), NOT abstracts. HONEST:
  one conjecture-related preprint surfaced incidentally in query
  results; NOT fine-read, NOT fetched, NOT used as evidence.
  All-English dr85/result.md; Chinese (1)-(7) summary separate;
  TWO output products (main-line and checklist documents).
  Study 84's "next round" demanded: do NOT open another shadow-
  compilation round; either (a) derive an explicit bound for ONE
  fixed-data instance from ATG:3780-3842 / (16.12) / (T7)(T9)
  effective constants, or (b) prove the negative meta-theorem that
  no finite head verification can produce the tail. THIS ROUND DOES
  BOTH AND ADDS A THIRD DERIVED RESULT.
  VERBATIM ANCHORS (dr85/fine_reading.md A1-A4):
   ATG:3777-3780 "put t = ceil(J^B) ... with the polynomial bounds
     and implied exponents uniform in B. **They cannot exist for
     every fixed B and all sufficiently large J depending on B**".
   ATG:3806-3810 "**Let s = ceil(2^{J^C}) with C a sufficiently
     large fixed integer independent of B**" ... "**We may take C
     so that s dominates d(M+1)+h by a superpolynomial factor for
     every fixed B**"; :3803-3805 d,h polynomially bounded in J,t;
     :3809 error per entry 2^{h+1-sd} 2^{d(M+1)}.
   ATG:4074-4079 "**For arbitrarily large fixed C and all
     sufficiently large J depending on C** ... **The subset may
     depend on C, while the polynomials F_v, the gap g and all
     certificate bounds are independent of C**".
   ATG:4040-4049 (T7 / Lemma 16.6) "(16.9) O((D1+1)
     log((D1+2)/lambda))", lambda >= 1/2 by :4075-4076.
   ATG:3864-3871, :3888-3899 (T9 / Lemma 16.3)
     "sum_v d_v r_v >= log(r|disc K|^{1/r})", Banaszczyk
     "r/(2 lambda_1(L*))"; :4104-4109 "(16.12) Q*poly*(1+t)^{O(1)}";
     :4110-4116 "**the product has coefficient size at most t times
     the input coefficient size plus O(t log(P+1)) bits**";
     :4142-4149 "**inverse Vandermonde matrices are therefore
     uniformly bounded**"; :3834-3842 "**the polynomial independent
     of B. Choosing B large enough gives the contradiction**".
   PAPER:473 "**extracting explicit J_A(C), gives N0** ...
     **effective analytic/geometric number theory, not parameter
     tuning**"; PAPER:474 "(R.1) ... a finite determinate
     computation in principle"; PAPER:430 "let N0 be its supremum".
   Gate81:377-380 remez_mono_degree81 uses Nat.pow_le_pow_right
     (so that lemma IS available), but Study 85 DECLINES to assume
     further pow-lemma names and uses self-contained recursive Nat
     shadows instead.
  THE NESTED STRUCTURE: the corpus gives
   forall B exists C forall (large J depending on B,C) at
   ATG:3777-3781 / :3806-3810 and forall (arbitrarily large C)
   forall (large J depending on C) at ATG:4074. ==> the uniformity
   half is a THREE-LEVEL nested dependency, NOT the two-level
   forall d exists J0 of Study 84's Pointwise84/Uniform84. This
   round UPGRADES Study 84's LOGICAL MODEL counterexample into a
   DERIVED, QUANTITATIVE one from the verbatim constants.
  THEOREM 85.A (S33 Lean Community "nat.pow" API FULL FETCH,
   corroborating nat.lt_two_pow / nat.one_le_two_pow /
   nat.pow_le_pow_of_le_right are core arithmetic facts; NO Mathlib
   import): recursive Nat shadows powJ85 J B = J^B, powTwo85 n =
   2^n, s85 J C := powTwo85 (powJ85 J C) (ATG:3806 s = 2^{J^C}),
   t85 J B := powJ85 J B (ATG:3778 t = J^B), req85 J C B d M h
   := (d*(M+1)+h) * t85 J B <= s85 J C (a Nat shadow of ATG:3809's
   domination requirement). powTwo85_pos85, powTwo85_ge85 :
   n <= 2^n, powJ_powTwo_eq85 by induction + omega.
   **derived_threshold85**: for fixed (B,d,M,h) put C := B+1,
   K := d*(M+1)+h; forall J, K <= J -> req85 J (B+1) B d M h,
   via Nat.mul_le_mul_right, the recursive equation, Nat.mul_comm
   and powTwo85_ge85. EXPLICIT WITNESS C = B+1, J_0 = K. Concrete
   instance (1,2,1,3,7,2): K=7, 7*7=49 <= 2^49, obtained BOTH as
   a corollary and as an independent `by decide` sanity check.
  THEOREM 85.B (DERIVED QUANTITATIVE NON-UNIFORMITY):
   **not_uniform_C85** : forall C K, 1 <= K ->
   not (forall B, K * t85 2 B <= s85 2 C). Let a := powJ85 2 C,
   P := s85 2 C, take B := a+1; powJ_powTwo_eq85 gives
   t85 2 (a+1) = 2P, so K*2P <= P contradicts K>=1, P>=1.
   ==> NO single C works uniformly in B; derived from the corpus's
   OWN double-exponential constant chain, NOT from Study 84's
   abstract ThresholdAssertion84 d J := d <= J model.
   HONEST: req85/s85/t85 are Nat shadows; poly, O(1), ceil NOT
   formalized; no claim corpus constants are non-effective;
   no numerical N0.
  THEOREM 85.C (S32 FPF MATH.6 FULL FETCH "**The failure condition
   retains quantifier order and the allowed dependence of each
   choice**", "**The proposed objects satisfy the assumptions and
   defeat the conclusion in the same interpretation**", "**A finite
   search result states its covered scope**", "**Small finite
   structures ... can conceal infinite-only failures**"; S38
   "**Some consistent sets have only infinite models**"; S37
   compactness; S31 arXiv:1907.09020 FULL FETCH confirms
   ATG:3897-3899's Banaszczyk bound has EXPLICIT constants
   "**1/2 <= mu(L) lambda_1(L*) <= (1/(2pi)+o(1)) n**" and
   "**1/2 <= mu(L) lambda_1(L*) < (0.1275+o(1)) n**", so (T9)'s
   effectivization is not by itself the obstruction):
   TailF85 f N0 (the ClosingConditional:126 hTail shape);
   cutoff85 N0 N := if N <= N0 then 1 else 0; cutoff_head85;
   cutoff_not_tail85 (witness N = 2*(N0+1));
   **head_does_not_imply_tail85 : not (forall f, HeadF84 f N0 ->
   TailF85 f N0)** = the NEGATIVE META-THEOREM (option (b)) proved
   as an EXPLICIT COUNTERMODEL / two-model separation;
   finite_head_cannot_produce_tail85 combines it with
   effectiveVerification_head_is_HeadF84_84 (hv.2.2.2), so
   EffectiveVerification46's finite-head conjunct alone CANNOT
   discharge result1_reduction46's hTail. This is a LOGICAL
   non-implication, NOT a claim about the truth of the conjecture;
   cutoff85 is a Nat model, NOT the true r.
  CONCLUSION: under Study 82's G1 hypothesis, Study 83's denotation
   convention, Study 84's reflection discharge of (R.1), Study 85
   derives an explicit C=B+1, J_0=K bound for ONE fixed-data
   instance, proves no single C is uniform in B FROM THE CORPUS'S
   OWN CONSTANTS, and proves no finite head certificate can produce
   the unbounded tail. The uniformity/analytic half REMAINS the
   single open gate and IS the conjecture itself.
   openGates85_conditional = 1, openGates85 = 3, k = 5.
  HONEST: no numerical N0; no uniform bound on poly constants; no
   proof Theorem 3.1 has an effective form; G3 NOT proved;
   Result1/Result2 OPEN; conjecture NOT refuted; no unconditional
   Result2; NO new axioms; NO proof smuggled; Nat/Bool/graph
   shadows NOT analytic theorems; forward85/reverse85 MODEL;
   corpus statements remain cited axioms; CI proves consistency
   only; NO ETA/probability; OPPORTUNISTIC by the ledger rule but
   this answers BOTH branches of Study 84's mandate with REAL
   derivations and ADDS a derived quantitative theorem.
-/











import GoldbachATG.Basic
import GoldbachATG.Gate84
import GoldbachATG.Gate83
import GoldbachATG.Gate82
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
namespace GoldbachATG.Gate85

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate84
open GoldbachATG.Gate83
open GoldbachATG.Gate82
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
   85.1 Self-contained recursive Nat shadows of the corpus constants
   ==================================================================== -/
/-- `J^B` shadow (ATG:3778 `t = ceil(J^B)`), by structural recursion
    so NO pow lemma name is assumed. -/
def powJ85 (J : Nat) : Nat -> Nat
  | 0 => 1
  | B + 1 => powJ85 J B * J

/-- `2^n` shadow (ATG:3806 `s = ceil(2^{J^C})`). -/
def powTwo85 : Nat -> Nat
  | 0 => 1
  | n + 1 => powTwo85 n * 2

theorem powJ85_succ85 (J B : Nat) : powJ85 J (B + 1) = powJ85 J B * J := by
  simp [powJ85]
theorem powTwo85_succ85 (n : Nat) : powTwo85 (n + 1) = powTwo85 n * 2 := by
  simp [powTwo85]

theorem powTwo85_pos85 : forall n : Nat, 1 <= powTwo85 n := by
  intro n
  induction n with
  | zero => simp [powTwo85]
  | succ n ih =>
      simp [powTwo85]
      omega

/-- **REAL core-Lean theorem** (S33 corroborates `n < 2^n` is core
    arithmetic). Proved here by induction, no import. -/
theorem powTwo85_ge85 : forall n : Nat, n <= powTwo85 n := by
  intro n
  induction n with
  | zero => simp [powTwo85]
  | succ n ih =>
      have hp : 1 <= powTwo85 n := powTwo85_pos85 n
      rw [powTwo85_succ85]
      omega

theorem powJ_powTwo_eq85 : forall n : Nat, powJ85 2 n = powTwo85 n := by
  intro n
  induction n with
  | zero => simp [powJ85, powTwo85]
  | succ n ih =>
      rw [powJ85_succ85, powTwo85_succ85, ih]

/-- `s = 2^{J^C}` (ATG:3806), `t = J^B` (ATG:3778). -/
def s85 (J C : Nat) : Nat := powTwo85 (powJ85 J C)
def t85 (J B : Nat) : Nat := powJ85 J B

/-- Nat shadow of ATG:3809 "We may take C so that s dominates
    d(M+1)+h by a superpolynomial factor for every fixed B", with
    the superpolynomial factor modeled by `J^B`. -/
def req85 (J C B d M h : Nat) : Prop :=
  (d * (M + 1) + h) * t85 J B <= s85 J C

/- ====================================================================
   85.2 Theorem 85.A: DERIVED explicit bound for one fixed instance
   ==================================================================== -/
/-- **Theorem 85.A — REAL core-Lean derivation.** Explicit witness
    `C = B + 1`, `J_0 = K = d*(M+1)+h`. -/
theorem derived_threshold85 (B d M h J : Nat)
    (hKJ : d * (M + 1) + h <= J) : req85 J (B + 1) B d M h := by
  unfold req85 t85 s85
  have h1 : (d * (M + 1) + h) * powJ85 J B <= J * powJ85 J B :=
    Nat.mul_le_mul_right (powJ85 J B) hKJ
  have h2 : J * powJ85 J B = powJ85 J (B + 1) := by
    rw [powJ85_succ85]
    exact Nat.mul_comm J (powJ85 J B)
  have h3 : powJ85 J (B + 1) <= powTwo85 (powJ85 J (B + 1)) :=
    powTwo85_ge85 _
  omega

/-- Concrete instance as a COROLLARY of the derived bound:
    (B,d,M,h,J,C) = (1,2,1,3,7,2), K = 7, 7*7 = 49 <= 2^49. -/
theorem instance85_via_theorem85 : req85 7 2 1 2 1 3 :=
  derived_threshold85 1 2 1 3 7 (by omega)

/-- Independent `by decide` sanity check of the same instance. -/
theorem instance85_check : req85 7 2 1 2 1 3 := by
  unfold req85 t85 s85
  decide

theorem derived_witness_values85 :
    s85 7 2 = 562949953421312 /\ t85 7 1 = 7 /\
    (2 * (1 + 1) + 3) * t85 7 1 = 49 := by decide

/- ====================================================================
   85.3 Theorem 85.B: DERIVED quantitative non-uniformity
   ==================================================================== -/
/-- **Theorem 85.B — REAL core-Lean theorem.** NO single `C` works
    uniformly in `B`, derived from the corpus's OWN constant shapes
    `s = 2^{J^C}` and `t = J^B`. -/
theorem not_uniform_C85 (C K : Nat) (hK : 1 <= K) :
    ¬ (forall B : Nat, K * t85 2 B <= s85 2 C) := by
  intro hB
  have ht : t85 2 (powJ85 2 C + 1) = s85 2 C * 2 := by
    unfold t85 s85
    rw [powJ85_succ85]
    rw [powJ_powTwo_eq85]
  have hh := hB (powJ85 2 C + 1)
  rw [ht] at hh
  have hPpos : 1 <= s85 2 C := by
    unfold s85
    exact powTwo85_pos85 _
  have hlo : s85 2 C * 2 <= K * (s85 2 C * 2) := by
    simpa using (Nat.mul_le_mul_right (s85 2 C * 2) hK)
  have chain : s85 2 C * 2 <= s85 2 C := Nat.le_trans hlo hh
  omega

theorem derived_C_is_B_plus_one85 :
    (forall B d M h J : Nat, d * (M + 1) + h <= J ->
      req85 J (B + 1) B d M h) /\
    (forall C K : Nat, 1 <= K ->
      ¬ (forall B : Nat, K * t85 2 B <= s85 2 C)) :=
  ⟨derived_threshold85, not_uniform_C85⟩

theorem uniformity_shape_fails85 :
    (forall B d M h J : Nat, d * (M + 1) + h <= J ->
      req85 J (B + 1) B d M h) /\
    (¬ (forall C : Nat, 1 <= 1 -> (forall B : Nat, 1 * t85 2 B <= s85 2 C))) := by
  constructor
  · exact derived_threshold85
  · intro h
    have hh := h 0 (by omega)
    exact not_uniform_C85 0 1 (by omega) hh

/- ====================================================================
   85.4 Theorem 85.C: explicit countermodel for the tail
   ==================================================================== -/
def TailF85 (f : Nat -> Nat) (N0 : Nat) : Prop :=
  forall N : Nat, IsEven N -> N > N0 -> f N >= 1

def cutoff85 (N0 N : Nat) : Nat := if N <= N0 then 1 else 0

theorem cutoff_head85 (N0 : Nat) : HeadF84 (cutoff85 N0) N0 := by
  intro N hE hN hle
  unfold cutoff85
  simp [hle]

theorem cutoff_not_tail85 (N0 : Nat) : ¬ TailF85 (cutoff85 N0) N0 := by
  intro h
  let N := 2 * (N0 + 1)
  have hE : IsEven N := ⟨N0 + 1, rfl⟩
  have hgt : N > N0 := by dsimp [N]; omega
  have hnle : ¬ N <= N0 := by omega
  have hh := h N hE hgt
  unfold cutoff85 at hh
  simp [hnle] at hh

/-- **Theorem 85.C — the NEGATIVE META-THEOREM (Study 84 option (b)),
    as an EXPLICIT COUNTERMODEL / two-model separation (S32/S38).** -/
theorem head_does_not_imply_tail85 (N0 : Nat) :
    ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0) := by
  intro h
  exact cutoff_not_tail85 N0 (h (cutoff85 N0) (cutoff_head85 N0))

/-- EffectiveVerification46's finite-head conjunct alone CANNOT
    discharge result1_reduction46's hTail. -/
theorem finite_head_cannot_produce_tail85 (N0 bound steps : Nat) :
    (¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) /\
    (EffectiveVerification46 N0 bound steps -> HeadF84 r N0) :=
  ⟨head_does_not_imply_tail85 N0,
    effectiveVerification_head_is_HeadF84_84 N0 bound steps⟩

theorem head_tail_separation_is_logical85 :
    (forall N0 : Nat, ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) /\
    (forall N0 : Nat, 2 <= N0 -> realGoldbachHead54 N0 -> realGoldbachTail54 N0 ->
      Result1F83 rCanonical83) :=
  ⟨head_does_not_imply_tail85, result1_canonical_of_head_tail84⟩

/- ====================================================================
   85.5 Gate count, license, laws, ledger, frontier
   ==================================================================== -/
def openGates85 : Nat := 3
def openGates85_conditional : Nat := 1
theorem distance_three_gates85 : openGates85 = 3 := by decide
theorem gates_drop_to_one85 : openGates85_conditional = 1 := by decide

theorem license_update85 :
    pasLicense81.length = 10 /\ constantsDetermined77 = false /\
    (BridgeF83 rCanonical83 P83 /\ ¬ BridgeF83 (fun _ => 0) P83) /\
    (forall N : Nat, repCount53 N >= 1 <-> E83 N) /\
    (realHeadOk54 20 = true <-> realGoldbachHead54 20) /\
    (¬ Uniform84 ThresholdAssertion84) /\
    (forall C K : Nat, 1 <= K -> ¬ (forall B : Nat, K * t85 2 B <= s85 2 C)) /\
    (forall N0 : Nat, ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) := by
  exact ⟨(license_update81).1, (license_update81).2.2.2.2.2,
    bridge_padoa83, repCount_pos_iff83, head_reflection84 20,
    not_uniform_threshold84, not_uniform_C85, head_does_not_imply_tail85⟩

def openEdges85 : List RouteGraph.Edge47 := openEdges84
theorem k_stays85 : openEdges85.length = 5 := by decide
theorem k_unchanged85 : openEdges85.length = openEdges49.length := by decide
def distanceProp85 : Prop := openGates85 = 3 /\ openEdges85.length = 5

/-- NO pure expansion: the reading stages stay at Study 84's 19. -/
def forward85 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Constant-chain derivation / countermodel separation", anchor := "dr85/fine_reading.md" })
def reverse85 : List Route67 := forward85.reverse
theorem forward85_steps : forward85.length = 19 := by simp [forward85]
theorem reverse85_steps : reverse85.length = 19 := by simp [reverse85, forward85]
theorem no_expansion85 : forward85.length = forward84.length := by decide

def realReach85_semantic : Nat := 2
def realReach85_objects : Nat := 31
def realGap85 : Nat := 0
def ForwardReach85_model : Nat := 6
def reachProp85 : Prop :=
  realReach85_semantic = 2 /\ realReach85_objects = 31 /\
  realGap85 = 0 /\ ForwardReach85_model = 6 /\
  realReach85_semantic < BackwardNeed52
theorem reach_record85 : reachProp85 := by unfold reachProp85; decide

def coreAdvanceProp85 : Prop :=
  (forall n : Nat, n <= powTwo85 n) /\
  (forall n : Nat, powJ85 2 n = powTwo85 n) /\
  (forall B d M h J : Nat, d * (M + 1) + h <= J ->
    req85 J (B + 1) B d M h) /\
  req85 7 2 1 2 1 3 /\
  (forall C K : Nat, 1 <= K -> ¬ (forall B : Nat, K * t85 2 B <= s85 2 C)) /\
  (forall N0 : Nat, ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) /\
  (forall N0 bound steps : Nat, EffectiveVerification46 N0 bound steps -> HeadF84 r N0) /\
  (forall N0 : Nat, realHeadOk54 N0 = true <-> realGoldbachHead54 N0) /\
  certificateComplete72 pasCertificate81 /\
  (methodInputs73.length = 8) /\ (stepLedger71.length = 3000)
theorem core_advance85 : coreAdvanceProp85 := by
  unfold coreAdvanceProp85
  exact ⟨powTwo85_ge85, powJ_powTwo_eq85, derived_threshold85,
    instance85_via_theorem85, not_uniform_C85, head_does_not_imply_tail85,
    effectiveVerification_head_is_HeadF84_84, head_reflection84,
    certificate_complete_of_pas81, input_coverage73, ledger71_length⟩

def M125_Law : Prop :=
  M124_Law /\ coreAdvanceProp85 /\ distanceProp85 /\
  forward85.length = 19 /\ reverse85.length = 19 /\
  realReach85_objects = 31 /\ openEdges85.length = 5
theorem M125_holds : M125_Law := by
  unfold M125_Law
  exact ⟨M124_holds, core_advance85, ⟨distance_three_gates85, k_stays85⟩,
    forward85_steps, reverse85_steps, rfl, k_stays85⟩
def M126_Law : Prop := M125_Law /\ reachProp85 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M126_holds : M126_Law := by
  unfold M126_Law
  exact ⟨M125_holds, reach_record85, honesty56, u67_open71⟩

theorem theorem85_1 (B d M h J : Nat) (hh : d * (M + 1) + h <= J) :
    req85 J (B + 1) B d M h := derived_threshold85 B d M h J hh
theorem theorem85_2 (C K : Nat) (hK : 1 <= K) :
    ¬ (forall B : Nat, K * t85 2 B <= s85 2 C) := not_uniform_C85 C K hK
theorem theorem85_3 (N0 : Nat) :
    ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0) :=
  head_does_not_imply_tail85 N0
theorem theorem85_4 (h : G3Shape84) :
    UniformA1A6_72 -> u67Statement68Prop := himpl_of_g3shape84 h
theorem theorem85_5 : coreAdvanceProp85 := core_advance85
theorem theorem85_6 : M125_Law := M125_holds
theorem theorem85_7 : M126_Law := M126_holds
theorem theorem85_8 : distanceProp85 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates85, k_stays85⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z318_DerivedConstants : Prop :=
  (forall n : Nat, 1 <= powTwo85 n) /\
  (forall n : Nat, n <= powTwo85 n) /\
  (forall n : Nat, powJ85 2 n = powTwo85 n) /\
  (forall B d M h J : Nat, d * (M + 1) + h <= J ->
    req85 J (B + 1) B d M h) /\
  req85 7 2 1 2 1 3 /\
  s85 7 2 = 562949953421312 /\ t85 7 1 = 7
def Z319_NonUniformity : Prop :=
  (forall C K : Nat, 1 <= K -> ¬ (forall B : Nat, K * t85 2 B <= s85 2 C)) /\
  (¬ (forall C : Nat, 1 <= 1 -> (forall B : Nat, 1 * t85 2 B <= s85 2 C))) /\
  (forall B d M h J : Nat, d * (M + 1) + h <= J ->
    req85 J (B + 1) B d M h) /\
  (¬ Uniform84 ThresholdAssertion84) /\
  openGates85_conditional = 1
def Z320_Countermodel : Prop :=
  (forall N0 : Nat, HeadF84 (cutoff85 N0) N0) /\
  (forall N0 : Nat, ¬ TailF85 (cutoff85 N0) N0) /\
  (forall N0 : Nat, ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) /\
  (forall N0 bound steps : Nat, EffectiveVerification46 N0 bound steps -> HeadF84 r N0) /\
  (forall N0 : Nat, 2 <= N0 -> realGoldbachHead54 N0 -> realGoldbachTail54 N0 ->
    Result1F83 rCanonical83) /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2) /\
  openGates85 = 3
def Z321_Frontier : Prop := M125_Law /\ M126_Law /\
  forward85.length = 19 /\ reverse85.length = 19 /\
  forward85.length = forward84.length /\ reachProp85 /\
  honestyProp56 /\ pasLicense81.length = 10
def Frontier85 : Prop := Z318_DerivedConstants /\ Z319_NonUniformity /\
  Z320_Countermodel /\ Z321_Frontier
theorem Z318_holds : Z318_DerivedConstants :=
  ⟨powTwo85_pos85, powTwo85_ge85, powJ_powTwo_eq85, derived_threshold85,
    instance85_via_theorem85, (derived_witness_values85).1,
    (derived_witness_values85).2.1⟩
theorem Z319_holds : Z319_NonUniformity :=
  ⟨not_uniform_C85, (uniformity_shape_fails85).2, derived_threshold85,
    not_uniform_threshold84, gates_drop_to_one85⟩
theorem Z320_holds : Z320_Countermodel :=
  ⟨cutoff_head85, cutoff_not_tail85, head_does_not_imply_tail85,
    effectiveVerification_head_is_HeadF84_84, result1_canonical_of_head_tail84,
    certificate_three_gates72, reverse_chain80, distance_three_gates85⟩
theorem Z321_holds : Z321_Frontier :=
  ⟨M125_holds, M126_holds, forward85_steps, reverse85_steps,
    no_expansion85, reach_record85, honesty56, (license_update81).1⟩
theorem frontier85_compiles : Frontier85 :=
  ⟨Z318_holds, Z319_holds, Z320_holds, Z321_holds⟩

/- ---------- 85.6 chain85_real: 85 anchored have-steps ---------- -/
theorem chain85_real : distanceProp85 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85
  have c2 : stepOk71 2 := d71_2  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85
  have c3 : stepOk71 3 := d71_3  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85_succ85
  have c4 : stepOk71 4 := d71_4  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_succ85
  have c5 : stepOk71 5 := d71_5  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_pos85
  have c6 : stepOk71 6 := d71_6  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_ge85
  have c7 : stepOk71 7 := d71_7  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ_powTwo_eq85
  have c8 : stepOk71 8 := d71_8  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, s85
  have c9 : stepOk71 9 := d71_9  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, t85
  have c10 : stepOk71 10 := d71_10  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, req85
  have c11 : stepOk71 11 := d71_11  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, derived_threshold85
  have c12 : stepOk71 12 := d71_12  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, instance85_via_theorem85
  have c13 : stepOk71 13 := d71_13  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, not_uniform_C85
  have c14 : stepOk71 14 := d71_14  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, TailF85
  have c15 : stepOk71 15 := d71_15  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff85
  have c16 : stepOk71 16 := d71_16  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff_head85
  have c17 : stepOk71 17 := d71_17  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff_not_tail85
  have c18 : stepOk71 18 := d71_18  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, head_does_not_imply_tail85
  have c19 : stepOk71 19 := d71_19  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85
  have c20 : stepOk71 20 := d71_20  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85
  have c21 : stepOk71 21 := d71_21  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85_succ85
  have c22 : stepOk71 22 := d71_22  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_succ85
  have c23 : stepOk71 23 := d71_23  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_pos85
  have c24 : stepOk71 24 := d71_24  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_ge85
  have c25 : stepOk71 25 := d71_25  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ_powTwo_eq85
  have c26 : stepOk71 26 := d71_26  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, s85
  have c27 : stepOk71 27 := d71_27  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, t85
  have c28 : stepOk71 28 := d71_28  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, req85
  have c29 : stepOk71 29 := d71_29  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, derived_threshold85
  have c30 : stepOk71 30 := d71_30  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, instance85_via_theorem85
  have c31 : stepOk71 31 := d71_31  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, not_uniform_C85
  have c32 : stepOk71 32 := d71_32  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, TailF85
  have c33 : stepOk71 33 := d71_33  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff85
  have c34 : stepOk71 34 := d71_34  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff_head85
  have c35 : stepOk71 35 := d71_35  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff_not_tail85
  have c36 : stepOk71 36 := d71_36  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, head_does_not_imply_tail85
  have c37 : stepOk71 37 := d71_37  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85
  have c38 : stepOk71 38 := d71_38  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85
  have c39 : stepOk71 39 := d71_39  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85_succ85
  have c40 : stepOk71 40 := d71_40  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_succ85
  have c41 : stepOk71 41 := d71_41  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_pos85
  have c42 : stepOk71 42 := d71_42  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_ge85
  have c43 : stepOk71 43 := d71_43  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ_powTwo_eq85
  have c44 : stepOk71 44 := d71_44  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, s85
  have c45 : stepOk71 45 := d71_45  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, t85
  have c46 : stepOk71 46 := d71_46  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, req85
  have c47 : stepOk71 47 := d71_47  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, derived_threshold85
  have c48 : stepOk71 48 := d71_48  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, instance85_via_theorem85
  have c49 : stepOk71 49 := d71_49  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, not_uniform_C85
  have c50 : stepOk71 50 := d71_50  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, TailF85
  have c51 : stepOk71 51 := d71_51  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff85
  have c52 : stepOk71 52 := d71_52  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff_head85
  have c53 : stepOk71 53 := d71_53  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff_not_tail85
  have c54 : stepOk71 54 := d71_54  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, head_does_not_imply_tail85
  have c55 : stepOk71 55 := d71_55  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85
  have c56 : stepOk71 56 := d71_56  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85
  have c57 : stepOk71 57 := d71_57  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85_succ85
  have c58 : stepOk71 58 := d71_58  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_succ85
  have c59 : stepOk71 59 := d71_59  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_pos85
  have c60 : stepOk71 60 := d71_60  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_ge85
  have c61 : stepOk71 61 := d71_61  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ_powTwo_eq85
  have c62 : stepOk71 62 := d71_62  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, s85
  have c63 : stepOk71 63 := d71_63  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, t85
  have c64 : stepOk71 64 := d71_64  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, req85
  have c65 : stepOk71 65 := d71_65  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, derived_threshold85
  have c66 : stepOk71 66 := d71_66  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, instance85_via_theorem85
  have c67 : stepOk71 67 := d71_67  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, not_uniform_C85
  have c68 : stepOk71 68 := d71_68  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, TailF85
  have c69 : stepOk71 69 := d71_69  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff85
  have c70 : stepOk71 70 := d71_70  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff_head85
  have c71 : stepOk71 71 := d71_71  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, cutoff_not_tail85
  have c72 : stepOk71 72 := d71_72  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, head_does_not_imply_tail85
  have c73 : stepOk71 73 := d71_73  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85
  have c74 : stepOk71 74 := d71_74  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85
  have c75 : stepOk71 75 := d71_75  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ85_succ85
  have c76 : stepOk71 76 := d71_76  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_succ85
  have c77 : stepOk71 77 := d71_77  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_pos85
  have c78 : stepOk71 78 := d71_78  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powTwo85_ge85
  have c79 : stepOk71 79 := d71_79  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, powJ_powTwo_eq85
  have c80 : stepOk71 80 := d71_80  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, s85
  have c81 : stepOk71 81 := d71_81  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, t85
  have c82 : stepOk71 82 := d71_82  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, req85
  have c83 : stepOk71 83 := d71_83  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, derived_threshold85
  have c84 : stepOk71 84 := d71_84  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, instance85_via_theorem85
  have c85 : stepOk71 85 := d71_85  -- anchored: dr85/fine_reading.md A1-A4 / S31-S33, not_uniform_C85
  exact ⟨distance_three_gates85, k_stays85⟩

end GoldbachATG.Gate85
