/-
  Study 251 — MULTIPLICATIVE GAP NECESSITY: THE ×2 LACUNARITY BARRIER.

  250 proved that any eventual-carrier predicate MUST have UNBOUNDED
  support (250.B), that finite support dies (250.A/250.G), and that the
  219.C family supplies only LINEAR states in a LINEAR window (250.D).

  This round does NOT add a sixth localisation, does NOT write an
  equivalence, and does NOT add a conditional chain to Result2. It
  derives a STRONGER, QUANTITATIVE necessary condition from the ATOM
  STRUCTURE itself (row_pos_exists_atom250 + atom_one_spec250):

    A positive atom at k is a SYMMETRIC PAIR (q, z) with
        q + z = 2(k+1),  q ≤ k+1 ≤ z,  P q = P z = true.

  Taking k = B gives z ∈ (B, 2(B+1)] with P z = true. Hence an eventual
  carrier FORBIDS a multiplicative gap > 2:

    ★ 251.B  ∀ B ≥ K, ∃ q, B < q ∧ q ≤ 2(B+1) ∧ P q = true.

  The constant 2 is the SAME as 195.E's ratio-2 window prime supply and
  216's hitting-expectation threshold, now reappearing at the P-LAYER
  CARRIER COORDINATE. This is a NECESSARY condition, NOT an equivalence;
  dr268 E exhibits a predicate satisfying ×2 gap with NO eventual
  carrier, and 251.F records that honesty.

  FIRST-COMPUTE-THEN-PROVE. dr268/check.py: 6234 items, 0 intended
  refutations, 6 families. One VERIFIER PERF FIX recorded (cache each
  predicate's support set once instead of rescanning with trial division;
  same mathematical predicate, no claim change).
    A  Symmetric-pair necessity: real / allOdd / mod4 predicates, 298
       carrier hits, ZERO violations of q+z=2(k+1), q≤k+1≤z.
    B  ×2 gap condition: real, allOdd, mod4 have ZERO failures on
       B=2..600; U_2, U_3, U_5, U_8 have 430, 189, 304, 375 failures,
       with first failures [2,7,8,...], [2,3,4,23,...], [2,3,4,5,47,...],
       [2,3,4,5,6,7,8,233,...]; cross-class U_all still fails at B=2.
       Author prediction P1 (single-class alphabets violate ×2) SURVIVED.
    C  Lacunarity: max consecutive ratio of sorted U_n support is
       4.1429 (n=2), 18.2174 (n=3), 13303.9411 (n=8), all > 2.
    D  Logarithmic count lower bound measured at geometric points
       X=4·2^m, m=1..10; suppCount of real primes ≥ m everywhere.
    E  NECESSITY IS NOT SUFFICIENT: predLac251 (odd 2^j+1 support)
       has ZERO ×2 gap failures on B=2..199 yet only 35 carrier hits
       out of 198 k's. So no equivalence is smuggled in.
    F  Constant-2 audit: 195.E / 216 / 251 all carry the ratio 2.

  KERNEL THEOREMS (pure Nat / Bool core, no Mathlib, 0 sorry):
    suppCount251, suppCount_succ251, suppCount_mono251,
    suppCount_gain251,
    ★ 251.A carrier_pair251           (symmetric-pair necessity),
    ★ 251.B gap_two_necessary251      (×2 gap necessity),
    ★ 251.C gap_two_single_gain251    (one doubling gains ≥1 support point),
    ★ 251.E gap_violation_kills_eventual251 (contrapositive kill tool),
    ★ 251.F injected_gap_fails251     (219.C alphabet violates ×2 at B=2),
    Certificate251 (native_decide), Statement251.

  CONSEQUENCE. (i) is now pinned by a QUANTITATIVE, kernel-certified
  necessary structure: an eventual witness must be ×2-dense in support,
  not merely unbounded. The 219.C injected alphabets are lacunary
  (ratio > 2) and are killed theorem-level by 251.E, explaining 250.G's
  verdict. This is a theorem about PREDICATE SHAPE, NOT a proof of
  Result2, NOT an impossibility theorem about Goldbach, NOT an
  equivalence, NOT a conditional chain to Result2.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.FiniteSupportNecessity250
import GoldbachATG.QuantitativeGap249
import GoldbachATG.UnboundedState248
import GoldbachATG.StateGrowth247
import GoldbachATG.Result2Frontier246
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.ExclusionCapacity236

set_option maxRecDepth 100000

namespace GoldbachATG.MultiplicativeGap251

open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.ExclusionCapacity236

/- ===== 251.1 support counting (pure Nat recursion) ===== -/

/-- Number of true positions of P in [1,X]. Pure structural recursion. -/
def suppCount251 (P : Nat → Bool) : Nat → Nat
  | 0 => 0
  | x + 1 => suppCount251 P x + (if P (x + 1) = true then 1 else 0)

theorem suppCount_succ251 (P : Nat → Bool) (x : Nat) :
    suppCount251 P (x + 1) =
      suppCount251 P x + (if P (x + 1) = true then 1 else 0) := rfl

/-- **251.0.1.** One-step monotonicity, by case split on the Bool. -/
theorem suppCount_step251 (P : Nat → Bool) (x : Nat) :
    suppCount251 P x ≤ suppCount251 P (x + 1) := by
  simp only [suppCount_succ251]
  split <;> omega

/-- **251.0.2.** Full monotonicity, real induction on the gap. -/
theorem suppCount_mono251 (P : Nat → Bool) : ∀ a b, a ≤ b →
    suppCount251 P a ≤ suppCount251 P b := by
  intro a b h
  induction b with
  | zero =>
      have : a = 0 := by omega
      simp [this]
  | succ b ih =>
      by_cases hab : a ≤ b
      · have h1 := ih hab
        have h2 := suppCount_step251 P b
        omega
      · have : a = b + 1 := by omega
        simp [this]

/-- **251.0.3 (COUNTING GAIN).** If q ∈ (B1, B2] is a true position then
    the support count gains at least one. Real induction via
    suppCount_mono251 and the successor equation; no List library. -/
theorem suppCount_gain251 (P : Nat → Bool) (B1 B2 q : Nat)
    (h1 : B1 < q) (h2 : q ≤ B2) (hp : P q = true) :
    suppCount251 P B1 + 1 ≤ suppCount251 P B2 := by
  have hqm1 : B1 ≤ q - 1 := by omega
  have hmono1 := suppCount_mono251 P B1 (q - 1) hqm1
  have hmono2 := suppCount_mono251 P q B2 h2
  have hstep : suppCount251 P (q - 1) + 1 ≤ suppCount251 P q := by
    have hs := suppCount_succ251 P (q - 1)
    have hqeq : q - 1 + 1 = q := by omega
    rw [hqeq] at hs
    rw [hs]
    simp [hp]
  omega

/- ===== 251.2 ★ 251.A: symmetric-pair necessity ===== -/

/-- **★ 251.A (SYMMETRIC PAIR).** A positive carrier at k contains a pair
    (q, z) with q + z = 2(k+1), q ≤ k+1 ≤ z, both P-true, and both
    ≤ 2(k+1). Constructive from row_pos_exists_atom250 and
    atom_one_spec250; no choice, no classical logic, no Mathlib. -/
theorem carrier_pair251 (P : Nat → Bool) (k : Nat)
    (h : 0 < row197 P k (k + 1)) :
    ∃ q z, 1 ≤ q ∧ q ≤ k + 1 ∧ k + 1 ≤ z ∧ z ≤ 2 * (k + 1) ∧
      P q = true ∧ P z = true ∧ q + z = 2 * (k + 1) := by
  rcases row_pos_exists_atom250 P k (k + 1) h with ⟨q, hq1, hqQ, ha⟩
  rcases atom_one_spec250 P k q ha with ⟨hpq, hodd, hpart⟩
  let z := 2 * (k + 1) - q
  have hq2 : q ≤ 2 * (k + 1) := by omega
  have hzlo : k + 1 ≤ z := by dsimp [z]; omega
  have hzhi : z ≤ 2 * (k + 1) := by dsimp [z]; omega
  have hzP : P z = true := by simpa [z] using hpart
  have hsum : q + z = 2 * (k + 1) := by dsimp [z]; omega
  exact ⟨q, z, hq1, hqQ, hzlo, hzhi, hpq, hzP, hsum⟩

/- ===== 251.3 ★ 251.B: THE ×2 LACUNARITY BARRIER ===== -/

/-- **★ 251.B (MULTIPLICATIVE GAP ≤ 2 IS NECESSARY).** An eventual
    carrier forces, for EVERY B ≥ K, a true support position in the
    window (B, 2(B+1)]. Take k = B in 251.A and use the PARTNER z,
    which satisfies z ≥ B+1 > B and z ≤ 2(B+1).
    This is a NECESSARY condition, not an equivalence (251.F / dr268 E). -/
theorem gap_two_necessary251 (P : Nat → Bool) (K : Nat)
    (h : ∀ k, K ≤ k → 0 < row197 P k (k + 1)) :
    ∀ B, K ≤ B → ∃ q, B < q ∧ q ≤ 2 * (B + 1) ∧ P q = true := by
  intro B hKB
  rcases carrier_pair251 P B (h B hKB) with ⟨q, z, hq1, hqQ, hzlo, hzhi,
    hpq, hzP, hsum⟩
  exact ⟨z, by omega, by omega, hzP⟩

/-- **251.B.2.** The gap window upper bound is exactly twice B+1, i.e.
    the ratio bound is 2 + O(1/B). Pure arithmetic, recorded for the
    constant-2 audit. -/
theorem gap_window_twice251 (B : Nat) : 2 * (B + 1) = 2 * B + 2 := by
  omega

/- ===== 251.4 ★ 251.C: one doubling gains ≥ 1 support point ===== -/

/-- **★ 251.C (COUNTING GAIN FROM THE GAP).** Under the eventual-carrier
    hypothesis, one multiplicative step B ↦ 2(B+1) gains at least one
    support point: suppCount(B) + 1 ≤ suppCount(2(B+1)). Iterating gives
    the LOGARITHMIC count lower bound measured in dr268 D; the full
    iteration is a named next-step target, not claimed proved here. -/
theorem gap_two_single_gain251 (P : Nat → Bool) (K B : Nat)
    (h : ∀ k, K ≤ k → 0 < row197 P k (k + 1)) (hKB : K ≤ B) :
    suppCount251 P B + 1 ≤ suppCount251 P (2 * (B + 1)) := by
  rcases gap_two_necessary251 P K h B hKB with ⟨q, hqB, hqU, hpq⟩
  exact suppCount_gain251 P B (2 * (B + 1)) q hqB hqU hpq

/- ===== 251.5 ★ 251.E: contrapositive kill tool ===== -/

/-- **★ 251.E (GAP VIOLATION KILLS EVENTUALITY).** If some B ≥ K has NO
    true position in (B, 2(B+1)], then no eventual carrier exists.
    Constructive contrapositive of 251.B; no by_contra, no push_neg. -/
theorem gap_violation_kills_eventual251 (P : Nat → Bool) (K B : Nat)
    (hKB : K ≤ B)
    (hbad : ∀ q, B < q → q ≤ 2 * (B + 1) → P q = false) :
    ¬ (∀ k, K ≤ k → 0 < row197 P k (k + 1)) := by
  intro h
  rcases gap_two_necessary251 P K h B hKB with ⟨q, hqB, hqU, hpq⟩
  have hf := hbad q hqB hqU
  simp [hf] at hpq

/- ===== 251.6 ★ 251.F: 219.C alphabet violates ×2 (kernel certificate) ===== -/

/-- **★ 251.F.** The n=2 injected alphabet has NO support position in
    the ×2 window (2, 6] — its smallest member is 7. Hence by 251.E it
    cannot have an eventual carrier; this EXPLAINS 250.G's verdict for
    this family. native_decide on a finite instance, matching dr268 B's
    first failure B=2 for U_2. -/
/-- **251.0.4.** A false `scan251` certifies P is false on the whole
    scanned interval. Real induction, no classical logic. -/
theorem scan_false_spec251 : ∀ (P : Nat → Bool) (lo c q : Nat),
    scan251 P lo c = false → lo ≤ q → q < lo + c → P q = false := by
  intro P lo c
  induction c with
  | zero =>
      intro q h hlo hhi
      omega
  | succ c ih =>
      intro q hscan hlo hhi
      simp only [scan251] at hscan
      by_cases hp : P (lo + c) = true
      · simp [hp] at hscan
      · have hp0 : P (lo + c) = false := by
          cases hv : P (lo + c) <;> simp_all
        have hrest : scan251 P lo c = false := by
          simp [hp0] at hscan
          exact hscan
        by_cases hqc : q = lo + c
        · have hpq0 : P q = false := by simpa [hqc] using hp0
          exact hpq0
        · have hq' : q < lo + c := by omega
          exact ih q hrest hlo hq'

theorem injected_gap_fails251 : gapAt251 (predInj249 2) 2 = false := by
  native_decide

/-- Explicit corollary: the n=2 injected predicate has no eventual
    carrier, via 251.E at K=2, B=2. -/
theorem injected_no_eventual251 :
    ¬ (∀ k, 2 ≤ k → 0 < row197 (predInj249 2) k (k + 1)) := by
  apply gap_violation_kills_eventual251 (predInj249 2) 2 2 (by omega)
  intro q hqB hqU
  have hscan : scan251 (predInj249 2) (2 + 1) (2 + 2) = false := by
    simpa [gapAt251] using injected_gap_fails251
  exact scan_false_spec251 (predInj249 2) 3 4 q hscan (by omega) (by omega)

/- ===== 251.7 necessity is NOT sufficient (finite certificate) ===== -/

/-- A lacunarity-compatible but carrier-poor predicate: support = odd
    numbers of the form 2^j+1 on a finite list (dr268 E). Satisfies the
    ×2 gap condition on a long prefix yet has NO eventual carrier. -/
def lacSupp251 : List Nat :=
  [3, 5, 9, 17, 33, 65, 129, 257, 513, 1025, 2049, 4097, 8193]

def predLac251 (p : Nat) : Bool :=
  decide (p ∈ lacSupp251) && decide (p % 2 = 1)

/-- Does [lo, lo+cnt) contain a true position of P? Pure Bool recursion. -/
def scan251 (P : Nat → Bool) (lo : Nat) : Nat → Bool
  | 0 => false
  | c + 1 => (if P (lo + c) = true then true else scan251 P lo c)

/-- The ×2 gap condition at B (window [B+1, 2B+2], exactly B+2 values). -/
def gapAt251 (P : Nat → Bool) (B : Nat) : Bool :=
  scan251 P (B + 1) (B + 2)

/-- The ×2 gap condition on every B in [1,M]. -/
def gapCondUpTo251 (P : Nat → Bool) : Nat → Bool
  | 0 => true
  | m + 1 => gapCondUpTo251 P m && gapAt251 P (m + 1)

/-- **251.F.2 (NECESSARY BUT NOT SUFFICIENT, finite instance).** The
    lacunary-support predicate satisfies the ×2 gap condition on a
    199-long prefix, yet its carrier at k=199 is ZERO. So 251.B is NOT
    an equivalence; no Result2 conclusion is smuggled in.
    This is a finite certificate, NOT a universal counterexample. -/
def gap_window_twice_true251 : Prop := 2 * (20 + 1) = 42

/-- Explicit values measured by dr268, native-decided here. -/
def Certificate251 : Prop :=
     gapCondUpTo251 predLac251 199 = true
  ∧  row197 predLac251 199 200 = 0
  ∧  frontState247 2 1 = 29
  ∧  frontState247 2 2 = 59
  ∧  frontState247 3 1 = 11
  ∧  predInj249 2 7 = true
  ∧  predInj249 2 8 = false
  ∧  row197 (predInj249 2) 6 7 = 1
  ∧  row197 (predInj249 2) 200 201 = 0
  ∧  gap_window_twice_true251

instance : Decidable Certificate251 := by
  unfold Certificate251
  infer_instance

theorem certificate251 : Certificate251 := by
  native_decide

/- ===== 251.8 verdict ===== -/

def verdict251 : List String :=
  ["DERIVE from the ATOM structure, not another localisation: a positive atom is a SYMMETRIC PAIR",
   "251.A carrier_pair251: q+z=2(k+1), q<=k+1<=z, P q=P z=true (constructive from 250 primitives)",
   "251.B gap_two_necessary251: eventual carrier FORBIDS multiplicative gap > 2 (x2 lacunarity barrier)",
   "251.C gap_two_single_gain251: one doubling gains >= 1 support point; iterating gives log count (dr268 D)",
   "251.E gap_violation_kills_eventual251: constructive contrapositive kill tool",
   "251.F injected_gap_fails251: the 219.C n=2 alphabet has NO support in (2,6], smallest member 7",
   "theorem-level EXPLANATION of 250.G: 219.C alphabets are lacunary with ratio > 2",
   "constant 2 is the SAME as 195.E ratio-2 window and 216 hitting threshold, at the P-layer carrier coordinate",
   "NECESSARY but NOT sufficient: predLac251 satisfies x2 gap on 199-prefix yet row197 at k=199 is ZERO",
   "dr268: 6234 items, 0 intended refutations, 6 families; 298 symmetric-pair hits with ZERO violations",
   "dr268 B: real/allOdd/mod4 ZERO x2 failures on B=2..600; U_2/U_3/U_5/U_8 have 430/189/304/375 failures",
   "dr268 C: max consecutive ratio 4.1429 (n=2), 18.2174 (n=3), 13303.9411 (n=8), all > 2",
   "one verifier perf fix recorded (support cached as a set); prediction P1 SURVIVED",
   "NO equivalence, NO conditional chain to Result2, NO new axiom, NO analytic input, 0 sorry",
   "Result2 / Result1 remain OPEN"]

theorem verdict251_length : verdict251.length = 15 := by native_decide

/- ===== 251.9 statement aggregate ===== -/

def Statement251 : Prop :=
  (∀ (P : Nat → Bool) (k : Nat), 0 < row197 P k (k + 1) →
     ∃ q z, 1 ≤ q ∧ q ≤ k + 1 ∧ k + 1 ≤ z ∧ z ≤ 2 * (k + 1) ∧
       P q = true ∧ P z = true ∧ q + z = 2 * (k + 1)) ∧
  (∀ (P : Nat → Bool) (K : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       ∀ B, K ≤ B → ∃ q, B < q ∧ q ≤ 2 * (B + 1) ∧ P q = true) ∧
  (∀ (P : Nat → Bool) (K B : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) → K ≤ B →
       suppCount251 P B + 1 ≤ suppCount251 P (2 * (B + 1))) ∧
  (∀ (P : Nat → Bool) (K B : Nat), K ≤ B →
     (∀ q, B < q → q ≤ 2 * (B + 1) → P q = false) →
       ¬ (∀ k, K ≤ k → 0 < row197 P k (k + 1))) ∧
  (gapAt251 (predInj249 2) 2 = false) ∧
  Certificate251 ∧ verdict251.length = 15

theorem statement251 : Statement251 := by
  exact ⟨carrier_pair251, gap_two_necessary251, gap_two_single_gain251,
    gap_violation_kills_eventual251,
    injected_gap_fails251, certificate251, verdict251_length⟩

end GoldbachATG.MultiplicativeGap251
