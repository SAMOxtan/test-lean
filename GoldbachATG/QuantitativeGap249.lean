/-
  Study 249 — QUANTITATIVE CAPACITY GAP, AND THE CRITICAL-PREDICATE
  SUPPLY ATTACKED FORWARD AND BACKWARD.

  248 JOINED 247's (ii) finite-state readers and (iii) 219.C unbounded
  state into a POSITIVE theorem (state_injection_beyond248). The ONLY
  remaining open item is (i): a provable unbounded supply for a CRITICAL
  predicate. This round attacks (i) directly with several directions,
  forward AND backward, and makes the join QUANTITATIVE.

  FIRST-COMPUTE-THEN-PROVE. dr266/check.py: 1478 items, 0 intended
  refutations, 7 families. ONE verifier defect (v1: `q in P` crashed when
  A passed a function predicate while B/C passed a set) recorded and
  fixed; ONE scale limit recorded (oddProd123 n grows factorially, so
  frontState is computable only for n <= 8; schedules clamped at 8, the
  same computable-scale artefact as 241's r <= 10, NOT a claim about
  large n). ONE author prediction REFUTED BY DATA (the 8th since 235):
  the author expected NO correlation between injected capacity growth
  and carrier hits; dr266 G measures a WEAK POSITIVE correlation
  (fixed-predicate hits 9,9,10,15 as capacity 6,8,10,12; best evolving
  schedule 20 hits), still nowhere near an eventual carrier (58 hits).

  DIRECTIONS
  A FORWARD (generalise 247.A): let the subpredicate EVOLVE with k.
    varCarrier249 P k := 0 < row197 (P k) k (k+1). var_sufficiency249
    is a SUFFICIENT condition for Goal246, pointwise in k via
    carrier_mono246; no assumption contains the target, no equivalence.
  B FORWARD CONSTRUCTION: the injected alphabet of 219.C consists of
    ACTUAL PRIMES (front_minDiv_new219: primeB = true and > 2n+1), so
    predInj249 n is a GENUINE subpredicate of the real primes, not a
    shape law. dr266 B: n=2..8, all 2n+2 values primeB, odd, > 2n+1.
  C BACKWARD (scale dilemma): dr266 C, ALL FIVE evolving schedules
    (n=2, k/2, k/4, log2 k, k+1, clamped) fail to produce an eventual
    carrier on k=2..59 (hits 7,13,20,10,13 out of 58).
    injected_scale_dilemma249 is the kernel reason: below 2n+1 the
    injected predicate is EMPTY.
  D ★ QUANTITATIVE GAP: finite-state reader alphabet size <= states
    (stateAt_lt248), injected alphabet has exactly 2n+2 DISTINCT values
    (248.C / 219.C). capacity_gap249: for EVERY bound S there is a tower
    class n >= 2 whose injected capacity STRICTLY exceeds S, with the
    full injectivity certificate. This is the CORRECT forall-S-exists-n
    quantifier direction (227.F), positively realised, and strictly
    stronger than 248.D (which only produced ONE separated pair).
  E BACKWARD: constant relative-model alphabet has capacity 1 and
    separates nothing (248.E, dr266 E).
  F CRITICALITY: dr266 F, fixed injected predicates give 9,9,10,15 hits
    on k=2..79, no eventual carrier. So the quantitative theorem does
    NOT secretly discharge (i).

  KERNEL THEOREMS (pure Nat / Bool / List core, no Mathlib, 0 sorry):
    249.A  inAlphabet_spec249
    249.B  predInj_sub249        (GENUINE subpredicate of real primes)
    249.C  predInj_false_below249, injected_scale_dilemma249
    249.D  var_sufficiency249    (evolving-predicate sufficiency route)
    249.E  finite_state_alphabet_bound249
    ★ 249.F  capacity_gap249    (QUANTITATIVE, forall S exists n)
    Certificate249, Statement249.

  CONSEQUENCE. 248's join is now QUANTITATIVE and predicate-sensitive;
  the injected alphabet is a real prime subpredicate; the evolving
  generalisation of 247.A is a valid route. BUT (i) remains OPEN: every
  measured schedule fails the eventual carrier, and the kernel explains
  why (the injected predicate is empty on the computable window). This
  is a theorem about READERS, CAPACITY AND PRIME SUBPREDICATES; not a
  proof of Result2, not an impossibility theorem about Goldbach, not an
  equivalence, not a conditional chain to Result2.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.UnboundedState248
import GoldbachATG.StateGrowth247
import GoldbachATG.Result2Frontier246
import GoldbachATG.NewPrimeBatch219
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.IndependentScale182
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.CoreAttack112

set_option maxRecDepth 100000

namespace GoldbachATG.QuantitativeGap249

open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.NewPrimeBatch219
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.IndependentScale182
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ExclusionCapacity236

/- ===== 249.1 249.A: the injected alphabet as a Bool predicate ===== -/

/-- Membership test in the first `m` injected states of tower class n. -/
def inAlphabet249 (n p : Nat) : Nat → Bool
  | 0 => false
  | m + 1 => decide (frontState247 n (m + 1) = p) || inAlphabet249 n p m

/-- The injected predicate: exactly the 2n+2 states supplied by 219.C. -/
def predInj249 (n p : Nat) : Bool := inAlphabet249 n p (2 * n + 2)

/-- **249.A (Bool reflection).** `inAlphabet249 = true` gives back a real
    position u in [1,m] with frontState247 n u = p. Genuine induction,
    no choice, no classical logic. -/
theorem inAlphabet_spec249 : ∀ (n p m : Nat),
    inAlphabet249 n p m = true →
    ∃ u, 1 ≤ u ∧ u ≤ m ∧ frontState247 n u = p := by
  intro n p m
  induction m with
  | zero =>
      intro h
      simp [inAlphabet249] at h
  | succ m ih =>
      intro h
      simp only [inAlphabet249] at h
      by_cases heq : frontState247 n (m + 1) = p
      · exact ⟨m + 1, by omega, by omega, heq⟩
      · have hb : inAlphabet249 n p m = true := by
          cases hm : inAlphabet249 n p m <;> simp_all
        rcases ih hb with ⟨u, hu1, hum, huval⟩
        exact ⟨u, hu1, by omega, huval⟩

/- ===== 249.2 ★ 249.B: GENUINE subpredicate, not a shape law ===== -/

/-- **★ 249.B.** Every member of the injected alphabet is a REAL prime:
    front_minDiv_new219 (219.A') gives primeB = true on FrontMinDiv219
    (oddProd123 n) u, and predInj = true supplies a position u <= 2n+2.
    So predInj249 n is a subpredicate of primePred182. This is what
    distinguishes the 219.C mechanism from a free shape law. -/
theorem predInj_sub249 (n p : Nat) (hn : 2 ≤ n)
    (h : predInj249 n p = true) : primePred182 p = true := by
  rcases inAlphabet_spec249 n p (2 * n + 2) h with ⟨u, hu1, hum, huval⟩
  have hnew := front_minDiv_new219 n u hn hu1
  have hpB : CoreAttack112.primeB (FrontMinDiv219 (oddProd123 n) u) = true := hnew.1
  unfold frontState247 at huval
  rw [← huval]
  simpa [primePred182] using hpB

/- ===== 249.3 ★ 249.C: the scale dilemma (backward) ===== -/

/-- **249.C.1.** No injected state is at or below 2n+1: front_minDiv_new219
    gives > 2n+1, so predInj249 n p = false there. Bool case split, no
    by_contra. -/
theorem predInj_false_below249 (n p : Nat) (hn : 2 ≤ n)
    (hp : p ≤ 2 * n + 1) : predInj249 n p = false := by
  unfold predInj249
  by_cases h : inAlphabet249 n p (2 * n + 2) = true
  · rcases inAlphabet_spec249 n p (2 * n + 2) h with ⟨u, hu1, hum, huval⟩
    have hnew := front_minDiv_new219 n u hn hu1
    unfold frontState247 at huval
    rw [huval] at hnew
    omega
  · cases hh : inAlphabet249 n p (2 * n + 2) <;> simp_all

/-- **★ 249.C.2 (SCALE DILEMMA).** If the carrier window [1,k+1] lies
    below the first injected state 2n+1, the injected predicate is EMPTY
    on the whole window, hence the carrier is zero. This is the kernel
    reason dr266's five evolving schedules all fail: to get any injected
    state into the window one needs 2n+1 < k+1, but then only 2n+2 <= k+2
    states are supplied while 219.D bounds them by the factorial-scale
    tower modulus. Written as a theorem, not an explanation article. -/
theorem injected_scale_dilemma249 (n k : Nat) (hn : 2 ≤ n)
    (h : k + 1 ≤ 2 * n + 1) :
    ∀ q, q ≤ k + 1 → predInj249 n q = false := by
  intro q hq
  exact predInj_false_below249 n q hn (by omega)

/- ===== 249.4 ★ 249.D: evolving-predicate sufficiency (forward) ===== -/

/-- The carrier of an EVOLVING subpredicate family. -/
def varCarrier249 (P : Nat → Nat → Bool) (k : Nat) : Prop :=
  0 < row197 (P k) k (k + 1)

/-- **★ 249.D.** 247.A generalised to a predicate that changes with k:
    if P(k) is pointwise contained in the real primes and varCarrier P k
    holds eventually, then Goal246. Pointwise in k via carrier_mono246;
    SUFFICIENT condition, NOT an equivalence, and no assumption contains
    Goal246. -/
theorem var_sufficiency249 (P : Nat → Nat → Bool)
    (hsub : ∀ k p, P k p = true → primePred182 p = true)
    (hsup : ∃ K, ∀ k, K ≤ k → varCarrier249 P k) : Goal246 := by
  rcases hsup with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro k hk
  exact carrier_mono246 (P k) primePred182 (hsub k) k
    (by simpa [varCarrier249, Carrier246] using hK k hk)

/- ===== 249.5 ★ 249.F: THE QUANTITATIVE CAPACITY GAP ===== -/

/-- **249.E (finite-state alphabet bound).** Every state of a DFA is
    below d.states (248.A); if d.states <= S then the whole state alphabet
    is contained in {0,...,S-1}. This is the finite-state CAPACITY bound. -/
theorem finite_state_alphabet_bound249 (d : DFA247) (S L : Nat)
    (hd : d.states ≤ S) : stateAt248 d L < S := by
  have h := stateAt_lt248 d L
  omega

/-- **★ 249.F (QUANTITATIVE GAP, forall S exists n).** For EVERY bound S
    there is a tower class n >= 2 whose injected state alphabet has
    2n+2 DISTINCT values (248.C / 219.C) and STRICTLY exceeds S. The gap
    2n+2 - S can be made arbitrarily large. This realises 227.F's correct
    quantifier direction POSITIVELY and is strictly stronger than 248.D,
    which produced only ONE separated pair. -/
theorem capacity_gap249 : ∀ S : Nat, ∃ n, 2 ≤ n ∧ S < 2 * n + 2 ∧
    (∀ u v, 1 ≤ u → u < v → v ≤ 2 * n + 2 →
      frontState247 n u ≠ frontState247 n v) := by
  intro S
  refine ⟨S + 2, by omega, by omega, ?_⟩
  intro u v hu huv hv
  exact injected_distinct248 (S + 2) u v (by omega) hu huv (by omega)

/-- **249.F.2.** The gap is UNBOUNDED: for every bound G there are S, n
    with 2n+2 >= S + G. Pure arithmetic, no analytic input. -/
theorem gap_unbounded249 : ∀ G : Nat, ∃ S n, 2 ≤ n ∧ S < 2 * n + 2 ∧
    S + G ≤ 2 * n + 2 := by
  intro G
  refine ⟨2, G + 2, by omega, by omega, ?_⟩
  omega

/- ===== 249.6 249.G: model contrast and certificates ===== -/

/-- **249.G.** The constant relative-model alphabet separates nothing;
    the injected alphabet is injective. Cited scope theorem (248.E) plus
    248.C, no new mathematics. -/
def modelContrast249 : Prop :=
  (∀ a b, fakeSeparates248 a b = false) ∧
  (∀ u v, 1 ≤ u → u < v → v ≤ 2 * 2 + 2 →
    frontState247 2 u ≠ frontState247 2 v)

theorem model_contrast249 : modelContrast249 := by
  exact ⟨fake_alphabet_collapses248,
    fun u v hu huv hv => injected_distinct248 2 u v (by omega) hu huv hv⟩

/-- Explicit values measured by dr266, native-decided here. -/
def Certificate249 : Prop :=
     frontState247 2 1 = 29
  ∧  frontState247 2 2 = 59
  ∧  frontState247 3 1 = 11
  ∧  predInj249 2 7 = true
  ∧  predInj249 2 8 = false
  ∧  row197 predReal236 10 11 = 3
  ∧  row197 (predInj249 2) 10 11 = 0
  ∧  row197 (predInj249 2) 6 7 = 1
  ∧  stateAt248 witnessDFA247 0 = 0
  ∧  stateAt248 witnessDFA247 3 = 0
  ∧  fakeSeparates248 1 3 = false

instance : Decidable Certificate249 := by
  unfold Certificate249
  infer_instance

theorem certificate249 : Certificate249 := by
  native_decide

def verdict249 : List String :=
  ["ATTACK (i): the ONLY remaining open item, forward and backward, no fourth localisation",
   "249.B the 219.C injected alphabet is a GENUINE prime subpredicate (front_minDiv_new219), not a shape law",
   "249.C scale dilemma: below 2n+1 the injected predicate is EMPTY, so no eventual carrier on the computable window",
   "249.D evolving-predicate sufficiency: 247.A generalised to P(k), still a SUFFICIENT condition not an equivalence",
   "249.E finite-state alphabet bound from stateAt_lt248",
   "249.F QUANTITATIVE GAP: forall S exists n, injected capacity 2n+2 strictly exceeds S with full injectivity (227.F direction realised positively)",
   "249.F strictly stronger than 248.D (which gave only ONE separated pair); gap unbounded (249.F.2)",
   "249.G constant relative model separates nothing; contrast is predicate-sensitive",
   "dr266: 1478 items, 0 intended refutations, 7 families; one verifier defect and one computable-scale limit recorded",
   "AUTHOR PREDICTION REFUTED (8th): expected NO capacity/carrier correlation; data show WEAK POSITIVE (9,9,10,15 hits) but never eventual",
   "CRITICALITY (i) NOT discharged: all five evolving schedules fail; quantitative theorem does not prove an eventual carrier",
   "NO equivalence, NO conditional chain to Result2, NO new axiom, NO analytic input, 0 sorry",
   "Result2 / Result1 remain OPEN"]

theorem verdict249_length : verdict249.length = 13 := by native_decide

/- ===== 249.7 statement aggregate and verdict ===== -/

def Statement249 : Prop :=
  (∀ (n p : Nat), 2 ≤ n → predInj249 n p = true → primePred182 p = true) ∧
  (∀ (n k : Nat), 2 ≤ n → k + 1 ≤ 2 * n + 1 →
     ∀ q, q ≤ k + 1 → predInj249 n q = false) ∧
  (∀ (P : Nat → Nat → Bool),
     (∀ k p, P k p = true → primePred182 p = true) →
     (∃ K, ∀ k, K ≤ k → varCarrier249 P k) → Goal246) ∧
  (∀ d : DFA247, ∀ (S L : Nat), d.states ≤ S → stateAt248 d L < S) ∧
  (∀ S : Nat, ∃ n, 2 ≤ n ∧ S < 2 * n + 2 ∧
     (∀ u v, 1 ≤ u → u < v → v ≤ 2 * n + 2 →
       frontState247 n u ≠ frontState247 n v)) ∧
  modelContrast249 ∧ Certificate249 ∧ verdict249.length = 13

theorem statement249 : Statement249 := by
  exact ⟨predInj_sub249, injected_scale_dilemma249, var_sufficiency249,
    finite_state_alphabet_bound249, capacity_gap249, model_contrast249,
    certificate249, verdict249_length⟩

end GoldbachATG.QuantitativeGap249
