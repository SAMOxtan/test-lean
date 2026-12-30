/-
  Study 236 — DEVELOPING THE NEW ARITHMETIC APPLICATION, NOT WAITING FOR IT.

  The user's demand: "construct and develop it yourself, do not wait / rely /
  ask; a macroscopic judgement is not a derivation or a proof." This round
  therefore builds the ATG/SAC application that was previously only named as
  a possibility, from corpus primitives, and proves its general theorems in
  Lean.

  THE MECHANISM THAT IS DEVELOPED
  SAC Theorem 13.7 / Beal Sections 4,6-7 use DIFFERENT measurement layers
  at different prime positions, with the local gains controlled by ONE
  global scalar. The Goldbach coordinate developed here is the WITNESS
  CAPACITY of a prime position:

      deg(N,P,q) = #{p in candidates : q is a PROPER divisor of N-p}

  using the exact proper-divisor encoding of 234.A and the true prime
  predicate predReal236. The new arithmetic law (236.A/B) is

      q | N  ==>  deg(N, real primes, q) <= 1,

  because q | N and q | N-p give q | p, while a prime p > q cannot be
  divisible by q; the only surviving witness is p = q itself. This is a
  pure Nat theorem (mod-only Euclid + Bool reflection of primeB), NO
  analytic input, NO new axiom, NO equidistribution.

  Consequently the CRT TOWER POINT N = 2*oddProd123 n*m (216's constructive
  prime gap) kills the capacity of EVERY small prime q <= 2n+1 at once
  (236.D), since oddProd_factor123 makes all of them divide N. The SAME
  scalar oddProd123 n therefore serves two domains simultaneously:
    * 216.B: every N-q with q <= 2n+1 is COMPOSITE (a witness exists);
    * 236.D: every such q has witness capacity <= 1 (no witness at that
      prime position).
  Hence the pigeonhole probe q* of 234.E/235 must escape BEYOND the tower
  whenever its degree exceeds 1 (236.E). This is the promised concrete
  instance of "local measurements at different primes, unified by one
  scalar" -- the application ATG/SAC had not developed for Goldbach.

  PREDICATE SENSITIVITY (the decisive improvement over 235)
  Both relative models VIOLATE the capacity law badly (dr253 D1): at
  N=21000 the divisors 3,5,7 have capacities 3499, 2099, 1499 in the
  all-odd model and 1749, 1050, 749 in the mod-4 model, versus 1,1,1
  for real primes. So 236.B is a genuine necessary condition that an
  arbitrary predicate does NOT satisfy; it uses the prime-factor structure
  of N (the CRT tower), which 235's single-prime exclusion did not.

  JOINT CERTIFICATE (236.C): summing over any list of prime divisors of N,
  total capacity <= the number of such primes. Pure induction, linear goal.
  One unified decidable certificate controls all positions.

  HONEST BOUNDARY. This is a density/capacity law, NOT pointwise
  positivity. The strict Omega>=3 margin (234.D), 227.F's quantifier
  direction, and ABC's missing constant-error side L_c are untouched.
  Result2 / Result1 remain OPEN.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new axiom,
  no analytic input, no Mathlib, 0 sorry. General theorems have linear or
  mod-only goals; finite claims are one decidable certificate.
-/
import GoldbachATG.SecondCoordinate235
import GoldbachATG.CompositeWitness234
import GoldbachATG.CoreAttack112
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.ConstructiveGap216

namespace GoldbachATG.ExclusionCapacity236

/- ========= 236.1 objects ========= -/

/-- True odd-prime predicate, reusing the corpus's computed primality. -/
def predReal236 (p : Nat) : Bool :=
  GoldbachATG.CoreAttack112.primeB p && decide (p % 2 = 1)

def predModel236 (p : Nat) : Bool := decide (p % 4 = 1 ∧ 2 ≤ p)
def predAllOdd236 (p : Nat) : Bool := decide (p % 2 = 1 ∧ 3 ≤ p)

/-- Witness capacity of prime position q, exact proper-divisor encoding. -/
def deg236 (P : Nat → Bool) (N q k : Nat) : Nat :=
  GoldbachATG.SecondCoordinate235.sumUpTo235
    (fun p => if P p && GoldbachATG.CompositeWitness234.witness234 N p q
              then 1 else 0) k

def sumList236 : List Nat → Nat
  | [] => 0
  | a :: t => a + sumList236 t

def capList236 (N k : Nat) : List Nat → List Nat
  | [] => []
  | q :: t => deg236 predReal236 N q k :: capList236 N k t

/- ========= 236.2 the mod-only Euclid step and witness uniqueness ========= -/

/-- **236.A (NEW CORPUS THEOREM).** If q divides both N and N-p then q
    divides p; a prime p>q cannot be divisible by q, so the ONLY possible
    witness is p=q. Pure mod arithmetic plus Bool-reflected primality. -/
theorem witness_unique236 (N p q : Nat)
    (hpN : p ≤ N) (hq2 : 2 ≤ q) (hp2 : 2 ≤ p)
    (hNq : N % q = 0) (hmq : (N - p) % q = 0)
    (hprime : ∀ d, 2 ≤ d → d < p → p % d ≠ 0)
    (hlt : q < N - p) : p = q := by
  have hsum : p + (N - p) = N := Nat.add_sub_of_le hpN
  have hmod : p % q = 0 := by
    calc
      p % q = (p % q + 0) % q := by simp
      _ = (p % q + (N - p) % q) % q := by rw [hmq]
      _ = (p + (N - p)) % q := (Nat.add_mod p (N - p) q).symm
      _ = N % q := by rw [hsum]
      _ = 0 := hNq
  by_cases hqp : q < p
  · have := hprime q hq2 hqp
    omega
  · by_cases hpq : p < q
    · have hpe : p % q = p := Nat.mod_eq_of_lt hpq
      omega
    · omega

/-- sum of a function vanishing on a prefix is zero (real induction). -/
theorem sumUpTo235_zero_of_le236 : ∀ (f : Nat → Nat) k,
    (∀ p, p ≤ k → f p = 0) →
    GoldbachATG.SecondCoordinate235.sumUpTo235 f k = 0 := by
  intro f k
  induction k with
  | zero =>
      intro h
      rw [show GoldbachATG.SecondCoordinate235.sumUpTo235 f 0 = f 0 by rfl]
      exact h 0 (by omega)
  | succ k ih =>
      intro h
      rw [show GoldbachATG.SecondCoordinate235.sumUpTo235 f (k + 1) =
          GoldbachATG.SecondCoordinate235.sumUpTo235 f k + f (k + 1) by rfl]
      have a := ih (fun p hp => h p (by omega))
      have b := h (k + 1) (by omega)
      omega

/-- a sum whose nonzero terms can occur only at ONE index is <= 1. -/
theorem singleton_sum236 : ∀ (f : Nat → Nat) (q k : Nat),
    (∀ p, f p ≠ 0 → p = q) →
    (∀ p, f p ≤ 1) →
    GoldbachATG.SecondCoordinate235.sumUpTo235 f k ≤ 1 := by
  intro f q k hu hle
  induction k with
  | zero =>
      rw [show GoldbachATG.SecondCoordinate235.sumUpTo235 f 0 = f 0 by rfl]
      exact hle 0
  | succ k ih =>
      rw [show GoldbachATG.SecondCoordinate235.sumUpTo235 f (k + 1) =
          GoldbachATG.SecondCoordinate235.sumUpTo235 f k + f (k + 1) by rfl]
      by_cases hz : f (k + 1) = 0
      · rw [hz]; omega
      · have heq : k + 1 = q := hu (k + 1) hz
        have hall : ∀ p, p ≤ k → f p = 0 := by
          intro p hp
          by_cases h0 : f p = 0
          · exact h0
          · have := hu p h0
            omega
        have hs := sumUpTo235_zero_of_le236 f k hall
        have hb := hle (k + 1)
        omega

/- ========= 236.3 the capacity law ========= -/

/-- **★ 236.B (MAIN THEOREM).** A prime position dividing N has witness
    capacity at most 1, for the TRUE prime predicate. -/
theorem divisor_capacity236 (N q k : Nat) (hq2 : 2 ≤ q)
    (hNq : N % q = 0) : deg236 predReal236 N q k ≤ 1 := by
  let f : Nat → Nat := fun p =>
    if predReal236 p && GoldbachATG.CompositeWitness234.witness234 N p q
    then 1 else 0
  change GoldbachATG.SecondCoordinate235.sumUpTo235 f k ≤ 1
  apply singleton_sum236 f q k
  · intro p hp
    have hif : predReal236 p = true ∧
        GoldbachATG.CompositeWitness234.witness234 N p q = true := by
      change (if predReal236 p &&
          GoldbachATG.CompositeWitness234.witness234 N p q then 1 else 0) ≠ 0 at hp
      by_cases hP : predReal236 p = true
      · by_cases hW : GoldbachATG.CompositeWitness234.witness234 N p q = true
        · exact ⟨hP, hW⟩
        · exfalso; simp [hP, hW] at hp
      · exfalso; simp [hP] at hp
    rcases hif with ⟨hP, hW⟩
    unfold predReal236 at hP
    simp only [Bool.and_eq_true] at hP
    have hpb : GoldbachATG.CoreAttack112.primeB p = true := hP.1
    have hspec := (GoldbachATG.CoreAttack112.primeB_spec p).mp hpb
    unfold GoldbachATG.CoreAttack112.IsPrime112 at hspec
    rcases hspec with ⟨hp2, hprime⟩
    unfold GoldbachATG.CompositeWitness234.witness234 at hW
    have hw := of_decide_eq_true hW
    rcases hw with ⟨hq2', hq2N, hlt, hmq⟩
    have hpN : p ≤ N := by omega
    exact witness_unique236 N p q hpN hq2 hp2 hNq hmq hprime hlt
  · intro p
    unfold f
    split <;> omega

/-- **236.C.** Joint certificate: over ANY list of prime divisors of N,
    the total capacity is at most the number of such positions. -/
theorem joint_capacity236 : ∀ (qs : List Nat) (N k : Nat),
    (∀ q, q ∈ qs → 2 ≤ q) →
    (∀ q, q ∈ qs → N % q = 0) →
    sumList236 (capList236 N k qs) ≤ qs.length := by
  intro qs
  induction qs with
  | nil =>
      intro N k h2 hN
      simp [capList236, sumList236]
  | cons q t ih =>
      intro N k h2 hN
      simp only [capList236, sumList236, List.length_cons]
      have hq2 : 2 ≤ q := h2 q (by simp)
      have hNq : N % q = 0 := hN q (by simp)
      have hc := divisor_capacity236 N q k hq2 hNq
      have ht := ih N k (fun x hx => h2 x (by simp [hx]))
                       (fun x hx => hN x (by simp [hx]))
      omega

/-- **★ 236.D.** The CRT tower point kills the capacity of EVERY small
    odd prime at once. oddProd_factor123 supplies q | oddProd123 n, hence
    q | N; then 236.B applies. This is the SAME scalar as 216.B's
    constructive prime gap. -/
theorem tower_kills_capacity236 (n m q k : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hq2 : 2 ≤ q) (hqn : q ≤ 2 * n + 1) (hodd : q % 2 = 1) :
    deg236 predReal236 (2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m)
      q k ≤ 1 := by
  let N := 2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m
  change deg236 predReal236 N q k ≤ 1
  apply divisor_capacity236 N q k hq2
  rcases GoldbachATG.BonferroniCeiling123.oddProd_factor123 n q hqn hodd
    with ⟨c, hc⟩
  have hN : N = q * (2 * c * m) := by
    dsimp [N]
    rw [hc]
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [hN, Nat.mul_mod]
  simp

/-- **236.E.** Any pigeonhole probe of degree > 1 MUST lie outside the
    prime divisors of N: the escape law, proved by 236.B. -/
theorem pigeonhole_escapes_divisor236 : ∀ (N q k : Nat), 2 ≤ q →
    1 < deg236 predReal236 N q k → N % q ≠ 0 := by
  intro N q k hq2 hd hNq
  have hc := divisor_capacity236 N q k hq2 hNq
  omega

/- ========= 236.4 one decidable certificate for every finite claim ========= -/

def Certificate236 : Prop :=
  -- 236.B on divisor positions: capacity exactly 1 (the p=q witness)
     deg236 predReal236 100 5 98 = 1
  ∧  deg236 predReal236 300 3 298 = 1
  ∧  deg236 predReal236 300 5 298 = 1
  ∧  deg236 predReal236 900 3 898 = 1
  ∧  deg236 predReal236 900 5 898 = 1
  ∧  deg236 predReal236 420 3 418 = 1
  ∧  deg236 predReal236 420 5 418 = 1
  ∧  deg236 predReal236 420 7 418 = 1
  ∧  deg236 predReal236 60 3 58 = 1
  ∧  deg236 predReal236 60 5 58 = 1
  -- NON-divisor positions have large capacity (the escape)
  ∧  deg236 predReal236 100 3 98 = 10
  ∧  deg236 predReal236 300 7 298 = 9
  ∧  deg236 predReal236 900 7 898 = 23
  ∧  deg236 predReal236 420 11 418 = 7
  -- ★ relative models VIOLATE the capacity law
  ∧  deg236 predModel236 100 5 98 = 5
  ∧  deg236 predAllOdd236 100 5 98 = 9
  ∧  deg236 predModel236 300 3 298 = 24
  ∧  deg236 predAllOdd236 300 3 298 = 49
  ∧  deg236 predModel236 420 3 418 = 34
  ∧  deg236 predAllOdd236 420 3 418 = 69
  -- 236.C joint certificate at the tower point N=420 (2*oddProd123 3*2)
  ∧  GoldbachATG.BonferroniCeiling123.oddProd123 3 = 105
  ∧  sumList236 (capList236 420 418 [3, 5, 7]) = 3
  ∧  sumList236 (capList236 900 898 [3, 5]) = 2
  -- 236.D / 216.B at the same scalar: capacity killed AND gap realised
  ∧  GoldbachATG.SecondCoordinate235.allUpTo235 (fun q => decide (2 ≤ q → q ≤ 7 →
        GoldbachATG.CoreAttack112.primeB (420 - q) = false)) 7 = true
  -- 236.E escape
  ∧  1 < deg236 predReal236 420 11 418
  ∧  420 % 11 ≠ 0
  ∧  GoldbachATG.SecondCoordinate235.Certificate235

instance : Decidable Certificate236 := by
  unfold Certificate236
  infer_instance

theorem certificate236 : Certificate236 := by
  native_decide

/-- Ledger of the developed application (NOT a chain of equivalences). -/
def agenda236 : List String :=
  ["236.A q|N and q|N-p force q|p; prime p>q forbids it; witness is p=q",
   "236.B prime position dividing N has witness capacity <= 1",
   "236.C joint capacity over any list of divisors <= number of positions",
   "236.D CRT tower point kills ALL small-prime capacities at once",
   "236.E pigeonhole probe of degree >1 escapes the tower divisors",
   "SAME oddProd123 scalar serves 216.B constructive gap and 236.D capacity",
   "relative models violate 236.B badly: predicate-sensitive necessary condition",
   "strict Omega>=3 margin and 227.F quantifier direction remain open",
   "ABC constant-error side L_c still has no Goldbach analogue",
   "Result2 / Result1 remain OPEN"]

theorem agenda236_length : agenda236.length = 10 := by native_decide

end GoldbachATG.ExclusionCapacity236
