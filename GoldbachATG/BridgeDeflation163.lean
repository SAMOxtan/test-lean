/-
  BridgeDeflation163.lean — Deep Study 163: THE BRIDGE-5 SKELETON
  IS A LOGICAL NO-OP; THE REMAINING PREMISE IS NOT A FINITE
  KERNEL-DECIDABLE FACT BUT THE TARGET ITSELF.

  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family, NO new bound
  ON THE TARGET, NO new axiom, NO analytic input. All objects are
  constructive Nat / Prop bookkeeping of the ALREADY-EXISTING
  `bridge5_skeleton160`, `two_bounds_contradiction160`, `rC`, and
  the corpus's finite decidable comparison structure.

  WHY THIS ROUND IS NOT A REPEAT. 162 concluded "the remaining
  input is a finite kernel-decidable fact hbridge". This round
  CHECKS that conclusion instead of assuming it, and finds it
  FALSE. `bridge5_skeleton160` takes `hU : e <= U`, `hL : L <= e`,
  `hUL : U < L` as PREMISES; by `two_bounds_contradiction160`
  their conjunction C is impossible, so `¬C` is a TAUTOLOGY and
  `hbridge : ¬C -> Rpositive` is constructively EQUIVALENT to
  `Rpositive`. The "finite corpus certificate" is therefore a
  COUNTERMODEL, not a fact: the same finite (e,U,L) admit a premise
  for `Rpositive := True` and forbid one for `Rpositive := False`.

  The CORRECT machine is the CONTRAPOSITIVE one: derive the
  contradictory bounds from `¬Rpositive`. The exact missing lemma
  is `¬(0 < rC N) -> (e <= U ∧ L <= e ∧ U < L)`, and we prove it is
  EQUIVALENT to `0 < rC N` (for the corpus's decidable
  representation count). Hence no finite Nat data can supply it:
  it IS the positive target.

  Methodological licence (BODY-level readings, recorded in
  dr163/fine_reading.md): 5 methodology-only web_search calls / 20
  queries; arXiv 2604.8078 full BODY (proof mining metatheorems,
  uniformity of extracted bounds, majorization), ar5iv 1705.01163
  full BODY (parametricity, "Prop is too weak to ensure the
  uniformity of propositions", free theorem), Kohlenbach Gazette
  BODY (Herbrand/extractive proof theory, rates independent of
  parameters), the local bridge-5 analysis BODY (§4 bridge 5,
  §5 obstacle 1, §6 phase three), and the local corpus bodies
  (ATGPricing160 :378-410, CoreAttack112 :40-102,
  ExactAccounting119 :101-115, SpectralCrossing162 :270-286).
-/
import GoldbachATG.CoreAttack112
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ExactAccounting119
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.Result2Unwinding149
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.ATGPricing160
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.SpectralCrossing162
import GoldbachATG.Progress

namespace GoldbachATG.BridgeDeflation163

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159
open GoldbachATG.ATGPricing160
open GoldbachATG.ATGPricingFlow161
open GoldbachATG.SpectralCrossing162
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 163.A DEFLATION OF THE BRIDGE-5 SKELETON ===== -/

/-- The THREE bounds of `bridge5_skeleton160`, as ONE proposition. -/
def impossibleBounds163 (e U L : Nat) : Prop :=
  e ≤ U ∧ L ≤ e ∧ U < L

/-- `two_bounds_contradiction160` says exactly that this conjunction
    is impossible; no hypothesis on e,U,L is needed. -/
theorem impossibleBounds163_false (e U L : Nat) :
    ¬ impossibleBounds163 e U L := by
  intro h
  exact two_bounds_contradiction160 e U L h.1 h.2.1 h.2.2

/-- **HEADLINE 163.A (DEFLATION / NO-OP THEOREM).** The bridge
    premise `¬(contradiction) -> Rpositive` is constructively
    EQUIVALENT to `Rpositive`: apply it to the tautological
    non-contradiction, and conversely ignore the argument. No
    classical reasoning, no choice, no analytic input. -/
theorem bridge5_premise_iff163 (e U L : Nat) (Rpositive : Prop) :
    (¬ impossibleBounds163 e U L → Rpositive) ↔ Rpositive := by
  constructor
  · intro h
    exact h (impossibleBounds163_false e U L)
  · intro hp _
    exact hp

/-- The 160 skeleton's conclusion is exactly what was assumed. -/
theorem bridge5_skeleton_no_gain163 (e U L : Nat) (Rpositive : Prop)
    (hU : e ≤ U) (hL : L ≤ e) (hUL : U < L)
    (hbridge : ¬ (e ≤ U ∧ L ≤ e ∧ U < L) → Rpositive) :
    Rpositive :=
  bridge5_skeleton160 e U L Rpositive hU hL hUL hbridge

/-- Reverse direction of 163.A, spelled out as a PROOF TERM. -/
theorem bridge5_skeleton_reverse163 (e U L : Nat) (Rpositive : Prop)
    (hp : Rpositive) : ¬ (e ≤ U ∧ L ≤ e ∧ U < L) → Rpositive :=
  fun _ => hp

/- ===== 163.B COUNTERMODEL: THE SAME FINITE DATA, TWO TARGETS ===== -/

/-- At `Rpositive := True` the premise is trivially inhabited. -/
theorem bridge_premise_at_true163 (e U L : Nat) :
    (¬ impossibleBounds163 e U L → True) :=
  fun _ => True.intro

/-- At `Rpositive := False` NO premise can exist: it would produce
    False from the tautological non-contradiction. -/
theorem bridge_premise_at_false163 (e U L : Nat) :
    ¬ (¬ impossibleBounds163 e U L → False) := by
  intro h
  exact h (impossibleBounds163_false e U L)

/-- **HEADLINE 163.B (TRUE COUNTEREXAMPLE TO 162'S CLAIM).** For the
    SAME finite Nat triple (e,U,L), a bridge premise exists for one
    valuation of `Rpositive` and is impossible for another. The
    existence of `hbridge` is therefore NOT a finite kernel-decidable
    fact about e,U,L; it is the target `Rpositive` in disguise.
    This refutes 162.E's characterisation, not the conjecture. -/
theorem bridge_data_countermodel163 (e U L : Nat) :
    (¬ impossibleBounds163 e U L → True) ∧
    ¬ (¬ impossibleBounds163 e U L → False) :=
  ⟨bridge_premise_at_true163 e U L, bridge_premise_at_false163 e U L⟩

/- ===== 163.C BRIDGE-5'S CRITERION IS IMPOSSIBLE ===== -/

/-- **HEADLINE 163.C (CRITERION NO-GO).** Bridge 5 asks for a
    quantity `e(T_N)` whose "two bounds cannot both hold" is
    equivalent to `R(N) > 0`. In the corpus the positive target is
    `0 < rC N`. But `¬(e≤U ∧ L≤e ∧ U<L)` is unconditionally TRUE for
    ANY Nat functions e,U,L, so the criterion would force
    `0 < rC 0`, which is kernel-refuted. NO choice of e(T_N) can
    repair the 160 skeleton: the logical DIRECTION is backwards. -/
theorem bridge5_criterion_impossible163 (e U L : Nat → Nat) :
    ¬ (∀ N, (¬ (e N ≤ U N ∧ L N ≤ e N ∧ U N < L N)) ↔ 0 < rC N) := by
  intro h
  have hnotC : ¬ (e 0 ≤ U 0 ∧ L 0 ≤ e 0 ∧ U 0 < L 0) := by
    intro hc
    exact two_bounds_contradiction160 (e 0) (U 0) (L 0) hc.1 hc.2.1 hc.2.2
  have hpos : 0 < rC 0 := (h 0).1 hnotC
  have hzero : ¬ (0 < rC 0) := by native_decide
  exact hzero hpos

/- ===== 163.D THE CORRECT CONTRAPOSITIVE MACHINE AND THE EXACT MISSING LEMMA ===== -/

/-- The CORRECTED bridge-5 machine: from the NEGATION of the
    positive corpus target derive the three contradictory bounds.
    This is the contrapositive direction that ERH/BSD actually use;
    `bridge5_skeleton160` assumes the bounds INSTEAD. -/
def CorrectedBridge163 (N e U L : Nat) : Prop :=
  ¬ (0 < rC N) → (e ≤ U ∧ L ≤ e ∧ U < L)

/-- **HEADLINE 163.D (MISSING LEMMA = TARGET).** For the corpus's
    decidable representation count, the corrected contrapositive
    family exists IFF `0 < rC N`. The `by_cases` is supplied by the
    Nat `<` Decidable instance (NO `Classical.choice`); the negative
    branch is closed by `two_bounds_contradiction160`. This names
    the EXACT missing lemma and proves it cannot be manufactured
    from finite Nat comparisons: it is the positive target. -/
theorem corrected_bridge_iff163 (N e U L : Nat) :
    CorrectedBridge163 N e U L ↔ 0 < rC N := by
  constructor
  · intro hc
    by_cases hp : 0 < rC N
    · exact hp
    · have hbad := hc hp
      exact False.elim
        (two_bounds_contradiction160 e U L hbad.1 hbad.2.1 hbad.2.2)
  · intro hp
    intro hn
    exact False.elim (hn hp)

/-- The corrected machine is a genuine (but circular) implication:
    the contrapositive family yields the positive count. -/
theorem corrected_bridge_machine163 (N e U L : Nat)
    (h : CorrectedBridge163 N e U L) : 0 < rC N :=
  (corrected_bridge_iff163 N e U L).1 h

/-- **163.D' (CONSTRUCTIVE DOUBLE-NEGATION FORM, NO DECIDABILITY).**
    Even without `by_cases`, the contrapositive family yields
    `¬¬(0 < rC N)`; the step to `0 < rC N` uses only the corpus's
    Nat comparison Decidable instance, not an analytic estimate. -/
theorem corrected_bridge_dne163 (N e U L : Nat)
    (h : CorrectedBridge163 N e U L) : ¬ ¬ (0 < rC N) := by
  intro hn
  have hbad := h hn
  exact two_bounds_contradiction160 e U L hbad.1 hbad.2.1 hbad.2.2

/- ===== 163.E KERNEL CERTIFICATES (COMPUTED BEFORE STATEMENT) ===== -/

/-- Closed values computed INDEPENDENTLY in `dr163/check.py`
    BEFORE being stated; 61,028 checks, FINAL 0 FAILURES, with
    THREE verification-script modelling defects found and fixed.
    These are the corpus's concrete prime-pair counts, NOT a bound
    on the target and NOT an asymptotic claim. -/
theorem certificates163 :
    rC 0 = 0 ∧ rC 2 = 0 ∧ rC 4 = 1 ∧ rC 6 = 1 ∧ rC 8 = 2 ∧
    rC 10 = 3 ∧ rC 12 = 2 ∧ rC 14 = 3 ∧ rC 16 = 4 ∧ rC 20 = 4 ∧
    rC 30 = 6 ∧ rC 98 = 6 ∧ rC 100 = 12 ∧
    (¬ (0 < rC 0)) ∧ (0 < rC 4) ∧ (0 < rC 98) := by
  native_decide

/- ===== 163.F FRONTIER LEDGER ===== -/

def FrontierCertificates163 : Prop :=
    rC 0 = 0 ∧ rC 2 = 0 ∧ rC 4 = 1 ∧ rC 6 = 1 ∧ rC 8 = 2 ∧
    rC 10 = 3 ∧ rC 12 = 2 ∧ rC 14 = 3 ∧ rC 16 = 4 ∧ rC 20 = 4 ∧
    rC 30 = 6 ∧ rC 98 = 6 ∧ rC 100 = 12 ∧
    (¬ (0 < rC 0)) ∧ (0 < rC 4) ∧ (0 < rC 98)

def Frontier163 : Prop :=
  (∀ e U L (R : Prop), (¬ impossibleBounds163 e U L → R) ↔ R) ∧
  (∀ e U L, (¬ impossibleBounds163 e U L → True) ∧
    ¬ (¬ impossibleBounds163 e U L → False)) ∧
  (∀ (e U L : Nat → Nat),
    ¬ (∀ N, (¬ (e N ≤ U N ∧ L N ≤ e N ∧ U N < L N)) ↔ 0 < rC N)) ∧
  (∀ N e U L, CorrectedBridge163 N e U L ↔ 0 < rC N) ∧
  (∀ N e U L (h : CorrectedBridge163 N e U L), 0 < rC N) ∧
  FrontierCertificates163 ∧
  Frontier162

theorem frontier163_compiles : Frontier163 := by
  exact ⟨bridge5_premise_iff163, bridge_data_countermodel163,
    bridge5_criterion_impossible163, corrected_bridge_iff163,
    corrected_bridge_machine163,
    (by simpa [FrontierCertificates163] using certificates163),
    frontier162_compiles⟩

end GoldbachATG.BridgeDeflation163
