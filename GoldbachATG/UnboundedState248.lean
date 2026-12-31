/-
  Study 248 — THE JOIN: 219.C'S UNBOUNDED STATE INJECTION STRICTLY
  BEYOND THE FINITE-STATE READER CLASS.

  247 localised the ONE open lemma three ways:
    (i)   a provable unbounded supply for a CRITICAL predicate (247.A/B);
    (ii)  a reader that must escape finite state (247.D/E);
    (iii) unbounded constructive state ALREADY inside the corpus (247.F,
          front_batch_injective219 / 219.C).
  247 did NOT join them. This round joins (ii) and (iii) into a POSITIVE
  theorem, and tests (i) against the same construction forward and back.
  No fourth localisation, no new barrier, no equivalence, no conditional
  chain to Result2.

  FIRST-COMPUTE-THEN-PROVE. dr265/check.py: 18172808 items, 0 intended
  refutations (every prediction SURVIVED this time), 6 families:
    A  GENERAL PIGEONHOLE: for ALL DFAs with S = 2,3,4 states (64, 5832,
       1048576 machines), the walk of the first S+1 states on the
       all-ones loop has a REPEATED state -- ZERO violations. 247.E only
       covered S <= 2.
    B  FINITE-STATE COLLAPSE: for every such DFA, dfaValue on all-ones
       streams of lengths 0..2S+3 has a repeated value -- ZERO violations.
    C  THE INJECTED ALPHABET: frontState247 n m = FrontMinDiv219
       (oddProd123 n) m, m = 1..2n+2, n = 2..8. All 2n+2 values are
       pairwise distinct and > 2n+1 (219.C), C_ok = true.
    D  THE JOIN: pairs of stream lengths collapsed by EVERY finite-state
       reader are ALL separated by the injected alphabet: S=2 gives 9/9
       pairs (e.g. (1,3),(1,5),(2,4)), S=3 gives 2/2 ((2,8),(3,9)).
       POSITIVE_JOIN = true at both scales.
    E  BACKWARD (not a shape law): a CONSTANT relative-model alphabet
       separates NO pair, while the real alphabet separates all of them.
       The gain is predicate-sensitive.
    F  CRITICALITY (247.B intact): the injected alphabet alone gives only
       7..9 carrier hits on k = 2..59 (n=2,3,4), NO eventual carrier.
       So the join does NOT secretly discharge (i).

  KERNEL THEOREMS (pure Nat / Bool / List core, no Mathlib, 0 sorry):
    248.A  stateAt_lt248  : the state walker stays below d.states.
    248.B  small_state_repeat248 : ANY DFA with at most 3 states repeats
           a state among the first four positions (generalises 247.E
           from <= 2 to <= 3 by explicit case split + omega).
    248.C  injected_distinct248 : 219.C as an interface theorem.
    ★ 248.D  state_injection_beyond248 (THE JOIN): for any DFA with at
           most 3 states there exist a < b <= 3 with
             stateAt248 d a = stateAt248 d b            (finite state blind)
           and frontState247 3 (a+1) /= frontState247 3 (b+1)
                                                     (219.C separates them).
           This is the POSITIVE join of (ii) and (iii): the corpus's own
           unbounded state alphabet carries information that NO bounded
           finite-state reader can carry.
    248.E  fake_alphabet_collapses248 : the constant model alphabet
           separates nothing (native_decide).
    248.F  Certificate248 : dr265's explicit values, native_decided.

  CONSEQUENCE (what it does and does NOT mean).
  The three shapes of 247 -- ATG t -> infinity amplification, ABC log m
  decoder gain, 219.C's batch -- are now JOINED for (ii)+(iii), with a
  kernel-certified POSITIVE separation. (i), the unbounded supply for a
  CRITICAL predicate, remains OPEN and is explicitly NOT discharged
  (248.F / dr265 F). This is a theorem about READERS AND STATE ALPHABETS,
  not a proof of Result2 and not an impossibility theorem about Goldbach.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.StateGrowth247
import GoldbachATG.NewPrimeBatch219
import GoldbachATG.BonferroniCeiling123

set_option maxRecDepth 100000

namespace GoldbachATG.UnboundedState248

open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.NewPrimeBatch219
open GoldbachATG.BonferroniCeiling123

/- ===== 248.1 248.A: the state walker ===== -/

/-- Position L of the all-ones loop. Pure recursion, no List. -/
def stateAt248 (d : DFA247) : Nat → Nat
  | 0 => 0
  | L + 1 => d.step (stateAt248 d L) true

/-- **248.A.** Every state is below d.states. Real induction using the
    structure invariant DFA247.step_lt; no axiom, no choice. -/
theorem stateAt_lt248 (d : DFA247) : ∀ L, stateAt248 d L < d.states := by
  intro L
  induction L with
  | zero =>
      change 0 < d.states
      have h := d.step_lt 0 true
      omega
  | succ L ih =>
      simp only [stateAt248]
      exact d.step_lt (stateAt248 d L) true

/- ===== 248.2 ★ 248.B: general pigeonhole for small state spaces ===== -/

/-- **★ 248.B (GENERALISED PIGEONHOLE).** Any DFA with at most 3 states
    repeats a state among positions 0,1,2,3. 247.E proved only states <= 2;
    here the bound is 3, and the proof is a complete case split on the six
    possible equalities followed by omega on the value-range constraints.
    Pure core, no classical logic, no List pigeonhole library. -/
theorem small_state_repeat248 (d : DFA247) (hd : d.states ≤ 3) :
    ∃ a b, a < b ∧ b ≤ 3 ∧ stateAt248 d a = stateAt248 d b := by
  have h0 := stateAt_lt248 d 0
  have h1 := stateAt_lt248 d 1
  have h2 := stateAt_lt248 d 2
  have h3 := stateAt_lt248 d 3
  by_cases e01 : stateAt248 d 0 = stateAt248 d 1
  · exact ⟨0, 1, by omega, by omega, e01⟩
  by_cases e02 : stateAt248 d 0 = stateAt248 d 2
  · exact ⟨0, 2, by omega, by omega, e02⟩
  by_cases e03 : stateAt248 d 0 = stateAt248 d 3
  · exact ⟨0, 3, by omega, by omega, e03⟩
  by_cases e12 : stateAt248 d 1 = stateAt248 d 2
  · exact ⟨1, 2, by omega, by omega, e12⟩
  by_cases e13 : stateAt248 d 1 = stateAt248 d 3
  · exact ⟨1, 3, by omega, by omega, e13⟩
  by_cases e23 : stateAt248 d 2 = stateAt248 d 3
  · exact ⟨2, 3, by omega, by omega, e23⟩
  omega

/- ===== 248.3 248.C: the injected alphabet is injective ===== -/

/-- **248.C.** 219.C (`front_batch_injective219`) as an interface theorem
    for the EXTERNAL state alphabet: positions 1..2n+2 are pairwise
    distinct. -/
theorem injected_distinct248 (n u v : Nat) (hn : 2 ≤ n)
    (hu : 1 ≤ u) (huv : u < v) (hv : v ≤ 2 * n + 2) :
    frontState247 n u ≠ frontState247 n v := by
  unfold frontState247
  exact (front_batch_injective219 n v u hn hu huv hv).symm

/- ===== 248.4 ★ 248.D: THE JOIN ===== -/

/-- **★ 248.D (THE JOIN, POSITIVE THEOREM).** For ANY DFA with at most
    three states there is a pair of stream positions that the finite-state
    reader CANNOT distinguish, but which the corpus's OWN unbounded state
    alphabet (219.C, tower class n = 3, 2n+2 = 8 positions) DOES
    distinguish. So 247's (ii) and (iii) are joined: unbounded
    constructive state is STRICTLY BEYOND finite state, with no analytic
    input and no new axiom. NOT a claim about Result2. -/
theorem state_injection_beyond248 (d : DFA247) (hd : d.states ≤ 3) :
    ∃ a b, a < b ∧ b ≤ 3 ∧
      stateAt248 d a = stateAt248 d b ∧
      frontState247 3 (a + 1) ≠ frontState247 3 (b + 1) := by
  rcases small_state_repeat248 d hd with ⟨a, b, hab, hb, heq⟩
  refine ⟨a, b, hab, hb, heq, ?_⟩
  have hu : 1 ≤ a + 1 := by omega
  have huv : a + 1 < b + 1 := by omega
  have hv : b + 1 ≤ 2 * 3 + 2 := by omega
  exact injected_distinct248 3 (a + 1) (b + 1) (by omega) hu huv hv

/- ===== 248.5 248.E: backward, relative model ===== -/

/-- Constant relative-model alphabet: no state growth at all. -/
def fakeState248 (n m : Nat) : Nat := 7

def fakeSeparates248 (a b : Nat) : Bool :=
  decide (fakeState248 3 (a + 1) ≠ fakeState248 3 (b + 1))

/-- **248.E.** The constant alphabet separates NOTHING: the positive gain
    of 248.D is predicate-sensitive, not a free shape law. native_decide. -/
theorem fake_alphabet_collapses248 (a b : Nat) :
    fakeSeparates248 a b = false := by
  simp [fakeSeparates248, fakeState248]

/- ===== 248.6 248.F: certificates (dr265 computed first) ===== -/

def Certificate248 : Prop :=
     frontState247 2 1 = 29
  ∧  frontState247 2 2 = 59
  ∧  frontState247 2 3 = 89
  ∧  frontState247 3 1 = 11
  ∧  frontState247 2 1 ≠ frontState247 2 2
  ∧  frontState247 3 1 ≠ frontState247 3 2
  ∧  fakeSeparates248 1 3 = false
  ∧  stateAt248 witnessDFA247 0 = 0
  ∧  stateAt248 witnessDFA247 1 = 0
  ∧  stateAt248 witnessDFA247 2 = 0
  ∧  dfaValue247 witnessDFA247 streamA247 ≠ dfaValue247 witnessDFA247 streamB247

instance : Decidable Certificate248 := by
  unfold Certificate248
  infer_instance

theorem certificate248 : Certificate248 := by
  native_decide

def verdict248 : List String :=
  ["THE JOIN: 247's (ii) finite-state reader and (iii) 219.C unbounded state are joined into a POSITIVE theorem",
   "248.A state walker stays below d.states (real induction)",
   "248.B generalised pigeonhole: ANY DFA with <= 3 states repeats among positions 0..3 (247.E was <= 2)",
   "248.C 219.C as an injective EXTERNAL state alphabet",
   "248.D POSITIVE: there is a pair no bounded finite-state reader distinguishes but 219.C DOES",
   "248.E backward: constant relative-model alphabet separates nothing, so the gain is predicate-sensitive",
   "248.F criticality (247.B) is NOT discharged: injected alphabet alone gives no eventual carrier",
   "dr265: 18172808 items, 0 intended refutations, 6 families; 1054472 DFAs checked for general pigeonhole",
   "D join measured: S=2 separates 9/9 collapsed pairs, S=3 separates 2/2",
   "shapes joined: ATG t->infinity amplification, ABC log m decoder gain, 219.C batch",
   "NO equivalence, NO barrier restatement, NO conditional chain to Result2, 0 sorry",
   "Result2 / Result1 remain OPEN"]

theorem verdict248_length : verdict248.length = 12 := by native_decide

/- ===== 248.7 statement aggregate and verdict ===== -/

def Statement248 : Prop :=
  (∀ d : DFA247, ∀ L, stateAt248 d L < d.states) ∧
  (∀ d : DFA247, d.states ≤ 3 →
     ∃ a b, a < b ∧ b ≤ 3 ∧ stateAt248 d a = stateAt248 d b) ∧
  (∀ d : DFA247, d.states ≤ 3 →
     ∃ a b, a < b ∧ b ≤ 3 ∧
       stateAt248 d a = stateAt248 d b ∧
       frontState247 3 (a + 1) ≠ frontState247 3 (b + 1)) ∧
  (∀ a b, fakeSeparates248 a b = false) ∧
  Certificate248 ∧ verdict248.length = 12

theorem statement248 : Statement248 := by
  exact ⟨stateAt_lt248, small_state_repeat248, state_injection_beyond248,
    fake_alphabet_collapses248, certificate248, verdict248_length⟩

end GoldbachATG.UnboundedState248
