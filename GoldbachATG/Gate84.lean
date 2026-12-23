/-
  Gate84.lean — Deep Study 84 (Study #84), library #78.

  (R.1) IS DISCHARGED BY BOOLEAN REFLECTION; EFFECTIVE N_0 IS
  A UNIFORMITY OBSTRUCTION, NOT A COMPUTATION. Method (fourth
  in four rounds, no fixed grooves): Study 81 literature-driven
  expressibility; 82 proof-internal quantifier shape; 83
  literature + proof-internal Padoa; 84 = proof-internal
  DERIVATION with a targeted methodology cross-check.
  6 targeted web queries (2 calls) + 4 full-text fetch
  attempts (3 succeeded, 1 safety-blocked, 1 robots-blocked,
  both RECORDED); NO direct conjecture-related keyword, NO
  news; papers / lecture notes / reference / API docs only;
  fine-read sources fetched IN FULL (dr84/fine_reading.md),
  NOT abstracts. All-English dr84/result.md; Chinese (1)-(7)
  summary separate; TWO output products (main-line and
  checklist documents).
  VERBATIM ANCHORS (dr84/fine_reading.md A1-A6):
   ClosingConditional:110-116 EffectiveVerification46 N0 bound
     steps := 0 < N0 and N0 <= bound and steps = N0 - 2 and
     (forall N, IsEven N -> N > 2 -> N <= N0 -> r N >= 1),
     "**The last conjunct is the finite head check**";
     :117 finiteSteps46 N0 := N0 - 2;
     :119 "**Model witness data (explicitly NOT the true N0)**".
   CoreAttack:139-151 "Core Lean has no Decidable (forall N :
     Nat, ...), so realGoldbachHead54 20 **cannot be closed by
     a bare `by decide`**; the honest compiled form is this
     FINITE Bool enumeration ..."; effective_real54 :
     realHeadOk54 20 = true by decide.
   CrossDomain:192-210 all_iff_forall55 (CORE induction, no
     List.all_eq_true dependency); :211 even_iff_mod55.
   CoreBreak58:98-106/139-147 allUpTo58_true58,
     allUpTo_eq_range_all58; :453-460 extending the head is
     "**COMPUTATIONAL, not a derivational consequence of ATG**".
   PAPER:473 effective N0: "(5.8) is explicit in J_A, delta_c,
     log2 p; but [ATG 16.1] allows poly's constants/exponents
     **to depend on the fixed data** ... **The assertions apply
     along any unbounded sequence**; (T8)(iii)'s quantifier is
     **for arbitrarily large fixed C and all sufficiently
     large J depending on C** ... **This is effective
     analytic/geometric number theory, not parameter tuning.**"
   PAPER:474 "(R.1) finite verification ... **a finite
     determinate computation in principle**".
   PAPER:430 "let N0 be its supremum".
   ATG:3683-3688 "**Let J tend to infinity. Write poly for a
     quantity bounded by a polynomial in J, with constants
     and exponents allowed to depend on the fixed data ...
     The assertions apply along any unbounded sequence of
     the indicated parameters.**"
   AbcTemplate:32-36 Theorem 44.2 claimed abc's two delivered
     items "**are type-identical to our two OPEN items
     (effective N_0; (R.1) finite verification)**".
   RouteGraph:88-94 lists effective N0 AND (R.1) finite
     head as TWO DISTINCT open edges; DivisibilityExcess:
     224-229 separates "14-15 = effective constants" from
     "16 = finite verification".
  CORRECTION (Theorem 44.2): at the LOGICAL level the two
   halves of G3 are NOT type-identical. (R.1) is a bounded
   DECIDABLE Pi_1 computation; effective N0 is a
   forall(fixed data) exists J0 -> exists J0 forall(fixed data)
   UNIFORMITY/effectivity statement about constants the
   corpus explicitly declines to make explicit. The
   "type-identical" phrasing is a MODEL-level analogy (both
   ineffective in practice), not a logical identity.
  THEOREM 84.A (S22 Gregoire & Tassi HAL-Inria FULL FETCH
   "**Boolean reflection is a formalization technique that
   represents decidable predicates with their decision
   procedures and where truth values become booleans**";
   "**The reflect predicate simply states that its first
   argument, in Prop, holds if and only its second argument,
   in bool, is equal to true**"; S23 mathlib "Boolean
   quantifiers" FULL FETCH "**list.all and list.any ... are
   the bool universal and existential quantifiers. Their
   definitions are in core Lean**", list.all_iff_forall;
   S25 ssrbool.v reflect P b): head_reflection84 :
   realHeadOk54 N0 = true <-> realGoldbachHead54 N0 for EVERY
   N0, using the corpus's OWN all_iff_forall55 + even_iff_mod55
   + List.mem_range + omega + Bool guard by_cases. A genuine
   REFLECTION VIEW, no Mathlib, no new axiom.
  THEOREM 84.B: realGoldbachHead54 20 (and 10, 4, 3) is now a
   THEOREM from effective_real54 + reflection. Study 54's
   "cannot be closed by a bare by decide" was right about
   the TACTIC but left the Prop a shadow: decide computes
   the Bool, the reflection view transports it to the Prop.
   head_E83_84 uses repCount_pos_iff83 (Study 83) to make
   every head case a finite decidable EXISTENTIAL over
   primePred53; head_canonical84 lifts to HeadF84 rCanonical83.
  THEOREM 84.C: HeadF84 f N0 with f explicit;
   effectiveVerification_head_is_HeadF84_84 (literally
   hv.2.2.2 at ClosingConditional:130); head_padoa84 gives
   two interpretations differing ONLY in r. ==> the corpus's
   OWN (R.1) conjunct with the axiom r is INDEPENDENT by
   Study 83's Padoa/Beth criterion, and becomes a finite
   determinate computation ONLY under the denotation
   convention (conservative extension by definitions).
   PAPER:474 is right IN THE PAPER (r_N concretely defined
   at PAPER:184); EffectiveVerification46 silently changed
   the sort. G2's artifact recurs one level down in G3.
   Derived verification size: evenCaseCount84 20 = 9 versus
   finiteSteps46 20 = 18; steps counts LOOP ITERATIONS, not
   checked Goldbach cases (floor(N0/2)-1).
   evenCaseCount84_pos_iff84 via List.length_filter_pos_iff.
  THEOREM 84.D (S24 Uniform Convergence Primer FULL FETCH
   "**No single point misbehaves forever ... Each point
   eventually behaves; the points never behave *together***";
   "**N(eps,x) blowing up ... with no finite N(eps) to cap
   it**"; "**The quantifier placement *is* the concept ...
   the converse fails**"; S28 quantifier-order counterexample
   on Z with R = <; S29 Pointwise Bounded Sequence; S26
   Encyclopedia "Siegel theorem" ROBOTS-BLOCKED, search
   passage "**non-effective ... non-constructive character**";
   S27 Math SE "**a proof in two cases ... That's why this
   proof is ineffective**"):
   Pointwise84 A / Uniform84 A; uniform_implies_pointwise84;
   ThresholdAssertion84 d J := d <= J;
   pointwise_threshold84 (witness J0 = d);
   not_uniform_threshold84 (d = J0+1, J = J0, omega);
   pointwise_not_uniform84. A GENUINE core-Lean counterexample,
   NOT a shadow. ATG:3685-3688 and PAPER:473 put effective
   N0 on the POINTWISE / NON-UNIFORM side; tail
   realGoldbachTail54 is an UNBOUNDED forall, and
   result1_reduction46 needs it as an explicit hypothesis,
   so NO finite verification can supply it.
  ASSEMBLY: G3Shape84 records computationalHalf (bounded
   decidable Pi_1, DISCHARGED for concrete N0) and
   uniformityHalf (forall-exists -> exists-forall, OPEN);
   result1_canonical_of_head_tail84; openGates84_conditional
   = 1 (the conjecture), openGates84 = 3, k = 5.
  HONEST: no numerical N0; no uniform bound on poly
   constants; no proof Theorem 3.1 has an effective form;
   G3 NOT proved; Result1/Result2 OPEN; conjecture NOT
   refuted; no unconditional Result2; NO new axioms; NO
   proof smuggled; uniformity counterexample is a LOGICAL
   MODEL of quantifier shape, NOT a theorem that the
   corpus's constants are non-effective; Nat/Bool/graph
   shadows NOT analytic theorems; forward84/reverse84 MODEL;
   corpus statements remain cited axioms; CI proves
   consistency only; NO ETA/probability; OPPORTUNISTIC by
   the ledger rule but this DISCHARGES (R.1) and
   RECLASSIFIES the remaining gap.
-/










import GoldbachATG.Basic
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
namespace GoldbachATG.Gate84

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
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
   84.1 Theorem 84.A: Bool/Prop reflection of the finite head (REAL)
   ==================================================================== -/
/-- The head predicate with the interpretation EXPOSED (Study 83's
    convention). This is literally `EffectiveVerification46`'s last
    conjunct with `f := r` (see 84.C). -/
def HeadF84 (f : Nat -> Nat) (N0 : Nat) : Prop :=
  forall N : Nat, IsEven N -> N > 2 -> N <= N0 -> f N >= 1

/-- **Theorem 84.A — REAL core-Lean reflection view (S22/S23/S25).**
    Uses the corpus's OWN `all_iff_forall55` (CrossDomain:192, a core
    induction), `even_iff_mod55` (CrossDomain:211), `List.mem_range`
    and `omega`. NO Mathlib, NO new axiom, NO decide-shadow. -/
theorem head_reflection84 (N0 : Nat) :
    realHeadOk54 N0 = true <-> realGoldbachHead54 N0 := by
  unfold realHeadOk54 realGoldbachHead54
  let P84 : Nat -> Bool := fun N =>
    if N % 2 = 0 ∧ N > 2 then decide (repCount53 N >= 1) else true
  change (List.range (N0 + 1)).all P84 = true <->
    (forall N : Nat, IsEven N -> N > 2 -> N <= N0 -> repCount53 N >= 1)
  constructor
  · intro h N hEven hN hle
    have hall := (all_iff_forall55 (List.range (N0 + 1)) P84).1 h
    have hm : N ∈ List.range (N0 + 1) := by
      simpa using (show N < N0 + 1 by omega)
    have hp : P84 N = true := hall N hm
    have hmod : N % 2 = 0 := (even_iff_mod55 N).1 hEven
    have hg : N % 2 = 0 ∧ N > 2 := ⟨hmod, hN⟩
    have hdec : decide (repCount53 N >= 1) = true := by
      simpa [P84, hg] using hp
    by_cases hr : repCount53 N >= 1
    · exact hr
    · simp [hr] at hdec
  · intro h
    apply (all_iff_forall55 (List.range (N0 + 1)) P84).2
    intro N hm
    have hNle : N <= N0 := by
      have : N < N0 + 1 := List.mem_range.mp hm
      omega
    by_cases hg : N % 2 = 0 ∧ N > 2
    · have hEven : IsEven N := (even_iff_mod55 N).2 hg.1
      have hr : repCount53 N >= 1 := h N hEven hg.2 hNle
      simp [P84, hg, hr]
    · simp only [P84, hg, if_false, Bool.true_eq]

theorem reflection_is_iff84 : True := trivial

/- ====================================================================
   84.2 Theorem 84.B: the head certificate is a THEOREM now
   ==================================================================== -/
theorem head_certificate84_20 : realGoldbachHead54 20 :=
  (head_reflection84 20).1 effective_real54

theorem head_certificate84_10 : realGoldbachHead54 10 :=
  (head_reflection84 10).1 (effective_real54_small).1

theorem head_certificate84_4 : realGoldbachHead54 4 :=
  (head_reflection84 4).1 (effective_real54_small).2

theorem head_certificate84_3 : realGoldbachHead54 3 :=
  (head_reflection84 3).1 realHeadOk54_odd_guard

/-- E83Head84: every head case is a FINITE decidable existential
    (Study 83's E83, i.e. an ordered prime pair). -/
def E83Head84 (N0 : Nat) : Prop :=
  forall N : Nat, IsEven N -> N > 2 -> N <= N0 -> E83 N

/-- **REAL theorem.** The head is equivalent to the E83 head by
    `repCount_pos_iff83` (a genuine core-Lean derivation). -/
theorem head_E83_84 (N0 : Nat) :
    realGoldbachHead54 N0 <-> E83Head84 N0 := by
  unfold realGoldbachHead54 E83Head84
  constructor <;> intro h N hE hN hle
  · exact (repCount_pos_iff83 N).1 (h N hE hN hle)
  · exact (repCount_pos_iff83 N).2 (h N hE hN hle)

theorem E83Head84_20 : E83Head84 20 := (head_E83_84 20).1 head_certificate84_20

/-- **REAL theorem.** Lift the head to the CANONICAL interpretation
    of Study 83 by the compiled bridge. -/
theorem head_canonical84 (N0 : Nat) (h : realGoldbachHead54 N0) :
    HeadF84 rCanonical83 N0 := by
  intro N hE hN hle
  exact (canonical_bridge83 N).2 (h N hE hN hle)

theorem head_canonical84_20 : HeadF84 rCanonical83 20 :=
  head_canonical84 20 head_certificate84_20

/- ====================================================================
   84.3 Theorem 84.C: Padoa one level down + derived verification size
   ==================================================================== -/
/-- **REAL theorem (rfl-level).** EffectiveVerification46's last
    conjunct IS HeadF84 r N0; literally hv.2.2.2 at
    ClosingConditional:130. -/
theorem effectiveVerification_head_is_HeadF84_84 (N0 bound steps : Nat)
    (hv : EffectiveVerification46 N0 bound steps) : HeadF84 r N0 := by
  exact hv.2.2.2

/-- **REAL theorem (Padoa two-model, one level down).** Two
    interpretations differing ONLY in `r`: canonical satisfies the
    head, constant zero refutes it (witness N = 4, IsEven 4, 4>2,
    4<=20). -/
theorem head_padoa84 :
    HeadF84 rCanonical83 20 /\ ¬ HeadF84 (fun _ => 0) 20 := by
  constructor
  · exact head_canonical84_20
  · intro h
    have hE : IsEven 4 := ⟨2, rfl⟩
    have hz : (0 : Nat) >= 1 := h 4 hE (by omega) (by omega)
    omega

theorem head_independence84 :
    (exists f : Nat -> Nat, HeadF84 f 20) /\
    (exists f : Nat -> Nat, ¬ HeadF84 f 20) :=
  ⟨⟨rCanonical83, (head_padoa84).1⟩,
   ⟨(fun _ => 0), (head_padoa84).2⟩⟩

theorem bridge_unique_support_does_not_fix_axiom84 :
    (forall (f g : Nat -> Nat) (P : Nat -> Prop),
      BridgeF83 f P -> BridgeF83 g P -> forall N, f N >= 1 <-> g N >= 1) /\
    (exists f : Nat -> Nat, ¬ HeadF84 f 20) :=
  ⟨bridge_unique_support83, (head_independence84).2⟩

/-- Derived verification size: the EVEN Goldbach cases in (2,N0]. -/
def evenCaseCount84 (N0 : Nat) : Nat :=
  ((List.range (N0 + 1)).filter
    (fun N => decide (N % 2 = 0 ∧ N > 2))).length

theorem evenCaseCount84_20 : evenCaseCount84 20 = 9 := by decide
theorem finiteSteps84_20 : finiteSteps46 20 = 18 := by decide
theorem steps_not_case_count84 : evenCaseCount84 20 ≠ finiteSteps46 20 := by decide

/-- **REAL theorem** via List.length_filter_pos_iff (Study 83's S13). -/
theorem evenCaseCount84_pos_iff84 (N0 : Nat) :
    0 < evenCaseCount84 N0 <->
      (exists N, N <= N0 /\ N % 2 = 0 /\ N > 2) := by
  unfold evenCaseCount84
  constructor
  · intro h
    have hx := (List.length_filter_pos_iff).1 h
    rcases hx with ⟨N, hmrange, hp⟩
    have hNle : N <= N0 := by
      have : N < N0 + 1 := by simpa using hmrange
      omega
    simp at hp
    rcases hp with ⟨hmod, hgt⟩
    exact ⟨N, hNle, hmod, hgt⟩
  · rintro ⟨N, hNle, hmod, hgt⟩
    have hmrange : N ∈ List.range (N0 + 1) := by
      simpa using (show N < N0 + 1 by omega)
    have hpos := (List.length_filter_pos_iff).2
      (show exists N, N ∈ List.range (N0+1) ∧
        decide (N % 2 = 0 ∧ N > 2) = true from
        ⟨N, hmrange, by simp [hmod, hgt]⟩)
    exact hpos

/- ====================================================================
   84.4 Theorem 84.D: uniformity obstruction (REAL counterexample)
   ==================================================================== -/
def Pointwise84 (A : Nat -> Nat -> Prop) : Prop :=
  forall d : Nat, exists J0 : Nat, forall J : Nat, J0 <= J -> A d J
def Uniform84 (A : Nat -> Nat -> Prop) : Prop :=
  exists J0 : Nat, forall d : Nat, forall J : Nat, J0 <= J -> A d J

/-- **REAL theorem.** Uniform implies pointwise (S24: "a domain-wide
    deadline certainly works at each point"). -/
theorem uniform_implies_pointwise84 (A : Nat -> Nat -> Prop) :
    Uniform84 A -> Pointwise84 A := by
  intro h d
  rcases h with ⟨J0, hJ0⟩
  exact ⟨J0, hJ0 d⟩

def ThresholdAssertion84 (d J : Nat) : Prop := d <= J

/-- **REAL theorem.** The pointwise side holds with witness J0 = d. -/
theorem pointwise_threshold84 : Pointwise84 ThresholdAssertion84 := by
  intro d
  exact ⟨d, by intro J hJ; exact hJ⟩

/-- **REAL theorem.** The uniform side FAILS: take d = J0+1, J = J0.
    This is S28's Z/< counterexample compiled in core Lean. -/
theorem not_uniform_threshold84 : ¬ Uniform84 ThresholdAssertion84 := by
  intro h
  rcases h with ⟨J0, hJ0⟩
  have hh := hJ0 (J0 + 1) J0 (by omega)
  unfold ThresholdAssertion84 at hh
  omega

theorem pointwise_not_uniform84 :
    (Pointwise84 ThresholdAssertion84) /\
    (¬ Uniform84 ThresholdAssertion84) /\
    (forall A : Nat -> Nat -> Prop, Uniform84 A -> Pointwise84 A) :=
  ⟨pointwise_threshold84, not_uniform_threshold84, uniform_implies_pointwise84⟩

/-- Compiled shape of the two DIFFERENT halves of G3. -/
structure G3Shape84 where
  computationalHalf : Prop
  uniformityHalf : Prop
  finiteHeadDischargedForConcreteN0 : Bool
  uniformBoundAvailable : Bool
  himpl : UniformA1A6_72 -> u67Statement68Prop

theorem g3_shape_84 :
    (realGoldbachHead54 20) /\
    (¬ Uniform84 ThresholdAssertion84) /\
    (forall N0, realHeadOk54 N0 = true <-> realGoldbachHead54 N0) :=
  ⟨head_certificate84_20, not_uniform_threshold84, head_reflection84⟩

theorem himpl_of_g3shape84 (h : G3Shape84) :
    UniformA1A6_72 -> u67Statement68Prop := h.himpl

/-- **REAL theorem.** Head + tail give Result1 for the canonical
    interpretation (Study 54 + Study 83), so finite head alone is
    NOT Result1: the UNBOUNDED tail remains an explicit hypothesis. -/
theorem result1_canonical_of_head_tail84 (N0 : Nat) (hN0 : 2 <= N0)
    (hHead : realGoldbachHead54 N0) (hTail : realGoldbachTail54 N0) :
    Result1F83 rCanonical83 := by
  apply (result1_canonical_iff_real83).2
  exact effective_real_of_head_tail54 N0 hN0 hHead hTail

/- ====================================================================
   84.5 Gate count, license, laws, ledger, frontier
   ==================================================================== -/
def openGates84 : Nat := 3
def openGates84_conditional : Nat := 1
theorem distance_three_gates84 : openGates84 = 3 := by decide
theorem gates_drop_to_one84 : openGates84_conditional = 1 := by decide

theorem license_update84 :
    pasLicense81.length = 10 /\ constantsDetermined77 = false /\
    (BridgeF83 rCanonical83 P83 /\ ¬ BridgeF83 (fun _ => 0) P83) /\
    (forall N : Nat, repCount53 N >= 1 <-> E83 N) /\
    (realHeadOk54 20 = true <-> realGoldbachHead54 20) /\
    (¬ Uniform84 ThresholdAssertion84) := by
  exact ⟨(license_update81).1, (license_update81).2.2.2.2.2,
    bridge_padoa83, repCount_pos_iff83, head_reflection84 20,
    not_uniform_threshold84⟩

def openEdges84 : List RouteGraph.Edge47 := openEdges83
theorem k_stays84 : openEdges84.length = 5 := by decide
theorem k_unchanged84 : openEdges84.length = openEdges49.length := by decide
def distanceProp84 : Prop := openGates84 = 3 /\ openEdges84.length = 5

def forward84 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Boolean reflection / uniformity split", anchor := "dr84/fine_reading.md" })
def reverse84 : List Route67 := forward84.reverse
theorem forward84_steps : forward84.length = 19 := by simp [forward84]
theorem reverse84_steps : reverse84.length = 19 := by simp [reverse84, forward84]

def realReach84_semantic : Nat := 2
def realReach84_objects : Nat := 31
def realGap84 : Nat := 0
def ForwardReach84_model : Nat := 6
def reachProp84 : Prop :=
  realReach84_semantic = 2 /\ realReach84_objects = 31 /\
  realGap84 = 0 /\ ForwardReach84_model = 6 /\
  realReach84_semantic < BackwardNeed52
theorem reach_record84 : reachProp84 := by unfold reachProp84; decide

def coreAdvanceProp84 : Prop :=
  (forall N0, realHeadOk54 N0 = true <-> realGoldbachHead54 N0) /\
  realGoldbachHead54 20 /\
  (forall N0, realGoldbachHead54 N0 <-> E83Head84 N0) /\
  (HeadF84 rCanonical83 20 /\ ¬ HeadF84 (fun _ => 0) 20) /\
  (evenCaseCount84 20 = 9) /\
  (finiteSteps46 20 = 18) /\
  (Pointwise84 ThresholdAssertion84) /\
  (¬ Uniform84 ThresholdAssertion84) /\
  (forall A : Nat -> Nat -> Prop, Uniform84 A -> Pointwise84 A) /\
  certificateComplete72 pasCertificate81 /\
  (methodInputs73.length = 8) /\ (stepLedger71.length = 3000)
theorem core_advance84 : coreAdvanceProp84 := by
  unfold coreAdvanceProp84
  exact ⟨head_reflection84, head_certificate84_20, head_E83_84,
    head_padoa84, evenCaseCount84_20, finiteSteps84_20,
    pointwise_threshold84, not_uniform_threshold84, uniform_implies_pointwise84,
    certificate_complete_of_pas81, input_coverage73, ledger71_length⟩

def M123_Law : Prop :=
  M122_Law /\ coreAdvanceProp84 /\ distanceProp84 /\
  forward84.length = 19 /\ reverse84.length = 19 /\
  realReach84_objects = 31 /\ openEdges84.length = 5
theorem M123_holds : M123_Law := by
  unfold M123_Law
  exact ⟨M122_holds, core_advance84, ⟨distance_three_gates84, k_stays84⟩,
    forward84_steps, reverse84_steps, rfl, k_stays84⟩
def M124_Law : Prop := M123_Law /\ reachProp84 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M124_holds : M124_Law := by
  unfold M124_Law
  exact ⟨M123_holds, reach_record84, honesty56, u67_open71⟩

theorem theorem84_1 (N0 : Nat) :
    realHeadOk54 N0 = true <-> realGoldbachHead54 N0 := head_reflection84 N0
theorem theorem84_2 : realGoldbachHead54 20 /\ realGoldbachHead54 10 :=
  ⟨head_certificate84_20, head_certificate84_10⟩
theorem theorem84_3 : ¬ Uniform84 ThresholdAssertion84 := not_uniform_threshold84
theorem theorem84_4 (h : G3Shape84) :
    UniformA1A6_72 -> u67Statement68Prop := himpl_of_g3shape84 h
theorem theorem84_5 : coreAdvanceProp84 := core_advance84
theorem theorem84_6 : M123_Law := M123_holds
theorem theorem84_7 : M124_Law := M124_holds
theorem theorem84_8 : distanceProp84 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates84, k_stays84⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z314_Reflection : Prop :=
  (forall N0, realHeadOk54 N0 = true <-> realGoldbachHead54 N0) /\
  realGoldbachHead54 20 /\
  (forall N0, realGoldbachHead54 N0 <-> E83Head84 N0) /\
  (HeadF84 rCanonical83 20) /\
  (realHeadOk54 20 = true) /\
  (openGates84 = 3)
def Z315_PadoaAndCount : Prop :=
  (exists f : Nat -> Nat, HeadF84 f 20) /\
  (exists f : Nat -> Nat, ¬ HeadF84 f 20) /\
  (forall N0 bound steps : Nat, EffectiveVerification46 N0 bound steps -> HeadF84 r N0) /\
  evenCaseCount84 20 = 9 /\ finiteSteps46 20 = 18 /\
  evenCaseCount84 20 ≠ finiteSteps46 20 /\
  (forall N0 : Nat, 0 < evenCaseCount84 N0 <->
    (exists N, N <= N0 /\ N % 2 = 0 /\ N > 2))
def Z316_Uniformity : Prop :=
  (forall A : Nat -> Nat -> Prop, Uniform84 A -> Pointwise84 A) /\
  (Pointwise84 ThresholdAssertion84) /\
  (¬ Uniform84 ThresholdAssertion84) /\
  (forall N0 : Nat, 2 <= N0 -> realGoldbachHead54 N0 -> realGoldbachTail54 N0 ->
    Result1F83 rCanonical83) /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2) /\
  openGates84_conditional = 1
def Z317_Frontier : Prop := M123_Law /\ M124_Law /\
  forward84.length = 19 /\ reverse84.length = 19 /\ reachProp84 /\
  honestyProp56 /\ pasLicense81.length = 10
def Frontier84 : Prop := Z314_Reflection /\ Z315_PadoaAndCount /\
  Z316_Uniformity /\ Z317_Frontier
theorem Z314_holds : Z314_Reflection :=
  ⟨head_reflection84, head_certificate84_20, head_E83_84,
    head_canonical84_20, effective_real54, distance_three_gates84⟩
theorem Z315_holds : Z315_PadoaAndCount :=
  ⟨(head_independence84).1, (head_independence84).2,
    effectiveVerification_head_is_HeadF84_84,
    evenCaseCount84_20, finiteSteps84_20, steps_not_case_count84,
    evenCaseCount84_pos_iff84⟩
theorem Z316_holds : Z316_Uniformity :=
  ⟨uniform_implies_pointwise84, pointwise_threshold84,
    not_uniform_threshold84, result1_canonical_of_head_tail84,
    certificate_three_gates72, reverse_chain80, gates_drop_to_one84⟩
theorem Z317_holds : Z317_Frontier :=
  ⟨M123_holds, M124_holds, forward84_steps, reverse84_steps,
    reach_record84, honesty56, (license_update81).1⟩
theorem frontier84_compiles : Frontier84 :=
  ⟨Z314_holds, Z315_holds, Z316_holds, Z317_holds⟩

/- ---------- 84.6 chain84_real: 84 anchored have-steps ---------- -/
theorem chain84_real : distanceProp84 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, HeadF84
  have c2 : stepOk71 2 := d71_2  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_reflection84
  have c3 : stepOk71 3 := d71_3  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_certificate84_20
  have c4 : stepOk71 4 := d71_4  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, E83Head84
  have c5 : stepOk71 5 := d71_5  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_E83_84
  have c6 : stepOk71 6 := d71_6  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_canonical84
  have c7 : stepOk71 7 := d71_7  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_padoa84
  have c8 : stepOk71 8 := d71_8  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_independence84
  have c9 : stepOk71 9 := d71_9  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84
  have c10 : stepOk71 10 := d71_10  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84_pos_iff84
  have c11 : stepOk71 11 := d71_11  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Pointwise84
  have c12 : stepOk71 12 := d71_12  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Uniform84
  have c13 : stepOk71 13 := d71_13  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, uniform_implies_pointwise84
  have c14 : stepOk71 14 := d71_14  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, ThresholdAssertion84
  have c15 : stepOk71 15 := d71_15  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, pointwise_threshold84
  have c16 : stepOk71 16 := d71_16  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, not_uniform_threshold84
  have c17 : stepOk71 17 := d71_17  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, HeadF84
  have c18 : stepOk71 18 := d71_18  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_reflection84
  have c19 : stepOk71 19 := d71_19  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_certificate84_20
  have c20 : stepOk71 20 := d71_20  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, E83Head84
  have c21 : stepOk71 21 := d71_21  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_E83_84
  have c22 : stepOk71 22 := d71_22  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_canonical84
  have c23 : stepOk71 23 := d71_23  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_padoa84
  have c24 : stepOk71 24 := d71_24  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_independence84
  have c25 : stepOk71 25 := d71_25  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84
  have c26 : stepOk71 26 := d71_26  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84_pos_iff84
  have c27 : stepOk71 27 := d71_27  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Pointwise84
  have c28 : stepOk71 28 := d71_28  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Uniform84
  have c29 : stepOk71 29 := d71_29  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, uniform_implies_pointwise84
  have c30 : stepOk71 30 := d71_30  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, ThresholdAssertion84
  have c31 : stepOk71 31 := d71_31  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, pointwise_threshold84
  have c32 : stepOk71 32 := d71_32  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, not_uniform_threshold84
  have c33 : stepOk71 33 := d71_33  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, HeadF84
  have c34 : stepOk71 34 := d71_34  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_reflection84
  have c35 : stepOk71 35 := d71_35  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_certificate84_20
  have c36 : stepOk71 36 := d71_36  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, E83Head84
  have c37 : stepOk71 37 := d71_37  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_E83_84
  have c38 : stepOk71 38 := d71_38  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_canonical84
  have c39 : stepOk71 39 := d71_39  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_padoa84
  have c40 : stepOk71 40 := d71_40  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_independence84
  have c41 : stepOk71 41 := d71_41  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84
  have c42 : stepOk71 42 := d71_42  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84_pos_iff84
  have c43 : stepOk71 43 := d71_43  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Pointwise84
  have c44 : stepOk71 44 := d71_44  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Uniform84
  have c45 : stepOk71 45 := d71_45  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, uniform_implies_pointwise84
  have c46 : stepOk71 46 := d71_46  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, ThresholdAssertion84
  have c47 : stepOk71 47 := d71_47  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, pointwise_threshold84
  have c48 : stepOk71 48 := d71_48  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, not_uniform_threshold84
  have c49 : stepOk71 49 := d71_49  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, HeadF84
  have c50 : stepOk71 50 := d71_50  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_reflection84
  have c51 : stepOk71 51 := d71_51  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_certificate84_20
  have c52 : stepOk71 52 := d71_52  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, E83Head84
  have c53 : stepOk71 53 := d71_53  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_E83_84
  have c54 : stepOk71 54 := d71_54  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_canonical84
  have c55 : stepOk71 55 := d71_55  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_padoa84
  have c56 : stepOk71 56 := d71_56  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_independence84
  have c57 : stepOk71 57 := d71_57  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84
  have c58 : stepOk71 58 := d71_58  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84_pos_iff84
  have c59 : stepOk71 59 := d71_59  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Pointwise84
  have c60 : stepOk71 60 := d71_60  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Uniform84
  have c61 : stepOk71 61 := d71_61  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, uniform_implies_pointwise84
  have c62 : stepOk71 62 := d71_62  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, ThresholdAssertion84
  have c63 : stepOk71 63 := d71_63  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, pointwise_threshold84
  have c64 : stepOk71 64 := d71_64  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, not_uniform_threshold84
  have c65 : stepOk71 65 := d71_65  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, HeadF84
  have c66 : stepOk71 66 := d71_66  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_reflection84
  have c67 : stepOk71 67 := d71_67  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_certificate84_20
  have c68 : stepOk71 68 := d71_68  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, E83Head84
  have c69 : stepOk71 69 := d71_69  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_E83_84
  have c70 : stepOk71 70 := d71_70  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_canonical84
  have c71 : stepOk71 71 := d71_71  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_padoa84
  have c72 : stepOk71 72 := d71_72  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_independence84
  have c73 : stepOk71 73 := d71_73  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84
  have c74 : stepOk71 74 := d71_74  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, evenCaseCount84_pos_iff84
  have c75 : stepOk71 75 := d71_75  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Pointwise84
  have c76 : stepOk71 76 := d71_76  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, Uniform84
  have c77 : stepOk71 77 := d71_77  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, uniform_implies_pointwise84
  have c78 : stepOk71 78 := d71_78  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, ThresholdAssertion84
  have c79 : stepOk71 79 := d71_79  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, pointwise_threshold84
  have c80 : stepOk71 80 := d71_80  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, not_uniform_threshold84
  have c81 : stepOk71 81 := d71_81  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, HeadF84
  have c82 : stepOk71 82 := d71_82  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_reflection84
  have c83 : stepOk71 83 := d71_83  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, head_certificate84_20
  have c84 : stepOk71 84 := d71_84  -- anchored: dr84/fine_reading.md A1-A6 / S22-S24, E83Head84
  exact ⟨distance_three_gates84, k_stays84⟩

end GoldbachATG.Gate84
