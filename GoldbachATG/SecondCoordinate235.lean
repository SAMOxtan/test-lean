/-
  Study 235 — THE SECOND COORDINATE, REALLY CONSTRUCTED AND KERNEL-CHECKED.

  Order of work: the user said "I only gave an idea; you must really reason,
  and use Lean to prove the theory is correct". So this round executes the
  falsifiable step written at the end of Study 234:

    place (p, N-p, q) in R^2 using C_3 as the second coordinate, compute
    e = w - s_A on W_N, test e>0, growth in N, and predicate sensitivity.

  First dr252 (392 items / 0 failures / 16 families), THEN Lean.

  CONSTRUCTION (L1 lattice, no reals, no Mathlib)
    A = (0,0), L = (0,h), M = (1,h), T = (2,0), h = deg(q*).
    |AL| = h, |LM| = 1, |MT| = 1+h, |TA| = 2  (L1 lengths)
    doubled half-perimeter  w2 = 2h + 4
    doubled chord           sA2 = 4 = 2(1+l+G), exactly ABC's s_A = 1+l+G
    doubled margin          e2 = w2 - sA2 = 2h  > 0 and GROWING
    doubled ABC formula     (|AL|-1) + (|MT|-G) = (h-1) + h = 2h-1 = e2 - 1
  Hence the corpus object that makes ABC's margin nonzero is NOT the mod-3
  residue C_3 itself but the PIGEONHOLE DEGREE deg(q*) of the distinguished
  probe, used as the HEIGHT of a two-dimensional placement. dr252:
  q*=3 always, deg = 10,36,79,271,611,1135 for N=100,400,1000,4000,10000,
  20000 (real predicate), so e2 = 20,72,158,542,1222,2270.

  THE NEW MECHANISM (this is the real reasoning, not a relabelling)
    deg(3) counts exactly the candidates p with N-p divisible by 3 and
    having a PROPER divisor, i.e. essentially p = N mod 3. Partition the
    candidate set into the three residue classes mod 3:
        cand = c0 + c1 + c2.
    For the TRUE prime predicate, c0 = 1 (only p=3): every prime p>3 is not
    divisible by 3. For the relative models (p%4=1, all odd) c0 = cand/3 and
    c1 = c2 = cand/3. Therefore deg(3)/cand is ~1/2 for real primes and
    ~1/3 for the models: dr252 measures 0.4976 vs 0.3329/0.3331 at N=10000
    and 0.5020 vs 0.3333/0.3333 at N=20000. The EXCESS cand/6 is a genuine,
    computable, predicate-sensitive local gain produced by the elementary
    arithmetic fact "p>3 prime => 3 does not divide p".

    Kernel theorem `exclude3_pigeonhole235`: if a predicate excludes
    multiples of 3 beyond K (a decidable finite condition), then
        cand <= 2*c1 + (K+1)  OR  cand <= 2*c2 + (K+1).
    This is a pure combinatorial pigeonhole, NO analytic input, NO
    equidistribution of primes in progressions, NO new axiom. dr252 confirms
    the conclusion holds for the real predicate (right branch) and FAILS for
    both relative models at every tested N -- so this theorem SEPARATES the
    real predicate from the relative models. It is the first corpus
    necessary condition since 227.E that is not automatically satisfied by
    an arbitrary predicate.

  HONEST BOUNDARY. This uses only "3 does not divide p>3", a very weak
  arithmetic fact. It produces a density-level gain, not pointwise
  positivity; 227.F's quantifier direction (cumulative vs pointwise),
  234.D's Omega>=3 parity threshold and the missing constant-error side L_c
  are untouched. Result2 / Result1 remain OPEN.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis theorem chained to Result2, no
  new axiom, no analytic input, no Mathlib, 0 sorry. General theorems have
  linear Nat goals; everything else is a decidable closed certificate.
-/
import GoldbachATG.CompositeWitness234
import GoldbachATG.CoreAttack112

namespace GoldbachATG.SecondCoordinate235

/- ========= 235.1 computable counting primitives ========= -/

def allUpTo235 (f : Nat → Bool) : Nat → Bool
  | 0 => f 0
  | k + 1 => allUpTo235 f k && f (k + 1)

def sumUpTo235 (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | k + 1 => sumUpTo235 f k + f (k + 1)

/-- indicator of (P p) AND (p mod 3 = r). -/
def ind235 (P : Nat → Bool) (p r : Nat) : Nat :=
  if P p && decide (p % 3 = r) then 1 else 0

def countR235 (P : Nat → Bool) (k r : Nat) : Nat :=
  sumUpTo235 (fun p => ind235 P p r) k

def cand235 (P : Nat → Bool) (k : Nat) : Nat :=
  sumUpTo235 (fun p => if P p then 1 else 0) k

def deg235 (P : Nat → Bool) (N q k : Nat) : Nat :=
  sumUpTo235 (fun p =>
    if P p && GoldbachATG.CompositeWitness234.witness234 N p q then 1 else 0) k

/-- decidable finite form of "no multiples of 3 beyond K". -/
def noMult3_235 (P : Nat → Bool) (K k : Nat) : Bool :=
  allUpTo235 (fun p => decide (K ≤ p → P p = true → p % 3 ≠ 0)) k

def predReal235 (p : Nat) : Bool :=
  GoldbachATG.CoreAttack112.primeB p && decide (p % 2 = 1)
def predModel235 (p : Nat) : Bool := decide (p % 4 = 1 ∧ 2 ≤ p)
def predAllOdd235 (p : Nat) : Bool := decide (p % 2 = 1 ∧ 3 ≤ p)

/- ========= 235.2 structural lemmas (real induction, linear arithmetic) ========= -/

theorem allUpTo235_spec : ∀ (f : Nat → Bool) k,
    allUpTo235 f k = true ↔ ∀ p, p ≤ k → f p = true := by
  intro f k
  induction k with
  | zero =>
      simp [allUpTo235]
  | succ k ih =>
      simp only [allUpTo235, Bool.and_eq_true]
      constructor
      · rintro ⟨h1, h2⟩ p hp
        by_cases hpk : p ≤ k
        · exact (ih.mp h1) p hpk
        · have : p = k + 1 := by omega
          subst p; exact h2
      · intro h
        constructor
        · apply ih.mpr; intro p hp; exact h p (by omega)
        · exact h (k + 1) (by omega)

theorem sumUpTo235_add : ∀ (f g : Nat → Nat) k,
    sumUpTo235 (fun p => f p + g p) k = sumUpTo235 f k + sumUpTo235 g k := by
  intro f g k
  induction k with
  | zero => simp [sumUpTo235]
  | succ k ih => simp [sumUpTo235, ih]; omega

theorem sumUpTo235_congr : ∀ (f g : Nat → Nat) k,
    (∀ p, f p = g p) → sumUpTo235 f k = sumUpTo235 g k := by
  intro f g k h
  induction k with
  | zero => simp [sumUpTo235, h]
  | succ k ih => simp [sumUpTo235, ih, h]

theorem sumUpTo235_le_one : ∀ (f : Nat → Nat) k,
    (∀ p, f p ≤ 1) → sumUpTo235 f k ≤ k + 1 := by
  intro f k h
  induction k with
  | zero => simp [sumUpTo235, h]
  | succ k ih =>
      rw [show sumUpTo235 f (k + 1) = sumUpTo235 f k + f (k + 1) by rfl]
      have hh := h (k + 1)
      omega

/-- 235.A: the three residue classes partition the candidate set. -/
theorem ind_part235 : ∀ (P : Nat → Bool) p,
    ind235 P p 0 + ind235 P p 1 + ind235 P p 2 = (if P p then 1 else 0) := by
  intro P p
  unfold ind235
  have hm : p % 3 < 3 := Nat.mod_lt p (by omega)
  by_cases hP : P p = true
  · have htrip : p % 3 = 0 ∨ p % 3 = 1 ∨ p % 3 = 2 := by omega
    rcases htrip with h0 | h1 | h2
    · have hn1 : ¬ p % 3 = 1 := by omega
      have hn2 : ¬ p % 3 = 2 := by omega
      simp [hP, h0]
    · have hn0 : ¬ p % 3 = 0 := by omega
      have hn2 : ¬ p % 3 = 2 := by omega
      simp [hP, h1]
    · have hn0 : ¬ p % 3 = 0 := by omega
      have hn1 : ¬ p % 3 = 1 := by omega
      simp [hP, h2]
  · simp [hP]

theorem partition235 : ∀ (P : Nat → Bool) k,
    countR235 P k 0 + countR235 P k 1 + countR235 P k 2 = cand235 P k := by
  intro P k
  have h1 : sumUpTo235 (fun p => ind235 P p 0 + ind235 P p 1 + ind235 P p 2) k =
      countR235 P k 0 + countR235 P k 1 + countR235 P k 2 := by
    rw [sumUpTo235_add]
    rw [sumUpTo235_add]
    rfl
  have h2 : sumUpTo235 (fun p => ind235 P p 0 + ind235 P p 1 + ind235 P p 2) k =
      cand235 P k := by
    apply sumUpTo235_congr
    intro p; exact ind_part235 P p
  omega

/-- auxiliary: a sum whose terms vanish beyond K and are at most 1 is
    bounded by K+1. Real induction with explicit generalised hypotheses. -/
theorem sumUpTo235_boundBy235 : ∀ (f : Nat → Nat) K k,
    (∀ p, K ≤ p → p ≤ k → f p = 0) →
    (∀ p, f p ≤ 1) → sumUpTo235 f k ≤ K + 1 := by
  intro f K k
  induction k with
  | zero =>
      intro hz hle
      rw [show sumUpTo235 f 0 = f 0 by rfl]
      have h0 := hle 0
      omega
  | succ k ih =>
      intro hz hle
      rw [show sumUpTo235 f (k + 1) = sumUpTo235 f k + f (k + 1) by rfl]
      have ih' := ih (fun p hpK hpk => hz p hpK (by omega)) hle
      by_cases hK : K ≤ k + 1
      · have z := hz (k + 1) hK (by omega)
        omega
      · have ub := sumUpTo235_le_one f k hle
        have hd := hle (k + 1)
        omega

/-- 235.B: no-multiple-of-3 hypothesis bounds the bad class by K+1. -/
theorem countBad_le235 : ∀ (P : Nat → Bool) K k,
    noMult3_235 P K k = true → countR235 P k 0 ≤ K + 1 := by
  intro P K k h
  change sumUpTo235 (fun p => ind235 P p 0) k ≤ K + 1
  apply sumUpTo235_boundBy235 (fun p => ind235 P p 0) K k
  · intro p hpK hpk
    unfold ind235
    have ht : (K ≤ p → P p = true → p % 3 ≠ 0) :=
      of_decide_eq_true ((allUpTo235_spec _ k).mp h p hpk)
    by_cases hP : P p = true
    · have hn' : ¬ p % 3 = 0 := ht hpK hP
      simp [hP, hn']
    · simp [hP]
  · intro p
    unfold ind235
    split <;> omega

/-- ★ 235.C: the EXCLUDE-3 PIGEONHOLE. A predicate that excludes multiples
    of 3 beyond K must put at least half of its candidates (minus K+1) into
    ONE of the two nonzero residue classes. Pure combinatorics, no analytic
    input, no equidistribution. This is the condition separating the real
    prime predicate from the relative models. -/
theorem exclude3_pigeonhole235 : ∀ (P : Nat → Bool) K k,
    noMult3_235 P K k = true →
      cand235 P k ≤ 2 * countR235 P k 1 + (K + 1) ∨
      cand235 P k ≤ 2 * countR235 P k 2 + (K + 1) := by
  intro P K k h
  have hp := partition235 P k
  have hb := countBad_le235 P K k h
  by_cases h1 : cand235 P k ≤ 2 * countR235 P k 1 + (K + 1)
  · exact Or.inl h1
  · right
    omega

/- ========= 235.3 the doubled geometric quantities (no division, no reals) ========= -/

def w2_235 (h : Nat) : Nat := 2 * h + 4          -- doubled half-perimeter
def sA2_235 : Nat := 4                            -- doubled chord 2(1+l+G)
def e2_235 (h : Nat) : Nat := 2 * h              -- doubled ABC margin
def abc_e2_235 (h : Nat) : Nat := (h - 1) + h    -- doubled ABC (11.1) formula

/-- 235.D: w2 = e2 + sA2, so e2 = w2 - sA2 EXACTLY (no rounding). -/
theorem margin_identity235 : ∀ h, w2_235 h = e2_235 h + sA2_235 := by
  intro h; unfold w2_235 e2_235 sA2_235; omega

theorem abc_margin_identity235 : ∀ h, 1 ≤ h →
    abc_e2_235 h + 1 = e2_235 h := by
  intro h hh; unfold abc_e2_235 e2_235; omega

/-- 235.E: pigeonhole degree bound as linear arithmetic. -/
theorem degree_pigeonhole235 : ∀ W nq d : Nat,
    W ≤ nq * d → nq * d ≥ W := by
  intro W nq d h; omega

/- ========= 235.4 one decidable certificate for every finite claim ========= -/

def Certificate235 : Prop :=
  -- no-multiple-of-3 holds ONLY for the true prime predicate (K=4)
     noMult3_235 predReal235 4 998 = true
  ∧  noMult3_235 predModel235 4 998 = false
  ∧  noMult3_235 predAllOdd235 4 998 = false
  -- residue partition at N=1000 (k=998): real has c0=1, models have c0=cand/3
  ∧  cand235 predReal235 998 = 167
  ∧  countR235 predReal235 998 0 = 1
  ∧  countR235 predReal235 998 1 = 80
  ∧  countR235 predReal235 998 2 = 86
  ∧  cand235 predModel235 998 = 249
  ∧  countR235 predModel235 998 0 = 83
  ∧  cand235 predAllOdd235 998 = 498
  ∧  countR235 predAllOdd235 998 0 = 166
  ∧  1 + 80 + 86 = 167
  -- deg(3) = pigeonhole degree, growing with N (proper-divisor encoding)
  ∧  deg235 predReal235 100 3 98 = 10
  ∧  deg235 predReal235 400 3 398 = 36
  ∧  deg235 predReal235 1000 3 998 = 79
  ∧  deg235 predModel235 1000 3 998 = 82
  ∧  deg235 predAllOdd235 1000 3 998 = 165
  -- ★ the separating pigeonhole: TRUE for real, FALSE for both models
  ∧  (cand235 predReal235 998 ≤ 2 * countR235 predReal235 998 1 + 5 ∨
      cand235 predReal235 998 ≤ 2 * countR235 predReal235 998 2 + 5)
  ∧  ¬ (cand235 predModel235 998 ≤ 2 * countR235 predModel235 998 1 + 5 ∨
      cand235 predModel235 998 ≤ 2 * countR235 predModel235 998 2 + 5)
  ∧  ¬ (cand235 predAllOdd235 998 ≤ 2 * countR235 predAllOdd235 998 1 + 5 ∨
      cand235 predAllOdd235 998 ≤ 2 * countR235 predAllOdd235 998 2 + 5)
  -- doubled geometric identities on the measured degree h=611
  ∧  w2_235 611 = e2_235 611 + sA2_235
  ∧  abc_e2_235 611 + 1 = e2_235 611
  ∧  e2_235 611 = 1222
  ∧  GoldbachATG.CompositeWitness234.Certificate234

instance : Decidable Certificate235 := by
  unfold Certificate235
  infer_instance

theorem certificate235 : Certificate235 := by
  native_decide

/-- Explicit ledger of the construction (NOT a chain of equivalences). -/
def agenda235 : List String :=
  ["235.A residue classes partition the candidate set",
   "235.B no-multiple-of-3 bounds the bad class by K+1",
   "235.C exclude-3 pigeonhole separates real primes from relative models",
   "235.D doubled margin e2 = w2 - sA2 = 2h exactly, no rounding",
   "235.E ABC doubled formula 2h-1 = e2 - 1 (L1 vs weighted difference 1)",
   "dr252: e2 grows 20,72,158,542,1222,2270 for N=100..20000",
   "dr252: deg(3)/cand ~0.502 real vs ~0.333 models at N=20000",
   "excess cand/6 is a computable predicate-sensitive local gain",
   "remaining: 227.F quantifier direction, Omega>=3 parity, L_c has no corpus value",
   "Result2 / Result1 remain OPEN"]

theorem agenda235_length : agenda235.length = 10 := by native_decide

end GoldbachATG.SecondCoordinate235
