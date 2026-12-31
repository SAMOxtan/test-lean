/-
  Study 237 — ATTACK THE UNFINISHED ITEMS, AND DELIVER A VERDICT.

  The user demanded: "keep attacking what is not yet achieved; at minimum
  produce a conclusion." The single falsifiable target written down at the
  end of Study 236 was:

    at the tower point N = 2*oddProd123 n*m, 216.B gives a witness for
    EVERY q <= 2n+1, while 236.D forbids any such q from carrying
    information; hence all witness primes must exceed 2n+1, and comparing
    this with sqrt(N) via 216.E/217.B might produce a genuine contradiction.

  THIS ROUND REFUTES THAT TARGET, KERNEL-GRADE. The inference was wrong,
  and Lean catches it: 236.D bounds the CAPACITY of a prime position (how
  many candidate p it can certify), NOT whether q itself is a factor of
  N-q. At the tower point oddProd123 n = q*c, so

      N - q = q*(2*c*m - 1),

  i.e. q itself IS a proper factor of N-q and IS the unique witness p=q.
  Concretely q=3 divides oddProd123 n for every n>=1, so

      witness234 N 3 3 = true,  deg236 predReal236 N 3 k = 1  (k>=3),

  with 3 <= 2n+1 and 3*3 <= N. So the proposed "all witness primes escape
  the tower" premise is FALSE and the 2n+1-vs-sqrt(N) contradiction cannot
  fire in that form. This is a theorem-level CLOSE of that route, not an
  "explanation of difficulty".

  POSITIVE CONCLUSION (what remains true after the refutation):
    237.A q=3 divides every tower scalar (general induction).
    237.B q=3 is a self-witness at every tower point.
    237.C the capacity at q=3 is EXACTLY 1 (not just <= 1).
    237.D the escape claim of 236.5 is refuted (explicit Prop).
    237.E a joint certificate whose members all have capacity 1 is exactly
          lossless: total = number of positions, for ANY list (List induction).
    237.F all capacity > 1 must come from ODD primes beyond the tower range;
          the unified scalar is lossless on the small prime positions.
    Certificate237: dr254's values, relative-model violations and the
          strict Omega>=3 indicator behaviour, all by native_decide.

  HONEST BOUNDARY. This is a verdict on ONE candidate contradiction, plus
  an exact losslessness theorem. It does NOT give pointwise positivity:
  234.D's strict Omega>=3 margin, 227.F's quantifier direction and ABC's
  missing constant-error side L_c are untouched. Result2/Result1 remain
  OPEN.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new axiom,
  no analytic input, no Mathlib, 0 sorry. General theorems have linear or
  mod-only goals; finite claims are one decidable certificate.
-/
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.CompositeWitness234
import GoldbachATG.SecondCoordinate235
import GoldbachATG.CoreAttack112
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.ConstructiveGap216

namespace GoldbachATG.TowerVerdict237

open GoldbachATG.ExclusionCapacity236
open GoldbachATG.BonferroniCeiling123

/- ========= 237.1 tower arithmetic ========= -/

/-- **237.A.** 3 divides EVERY tower scalar oddProd123 n, n>=1.
    Real induction using oddProd123_succ123; no primality input. -/
theorem three_dvd_oddProd237 : ∀ n, 1 ≤ n → oddProd123 n % 3 = 0 := by
  intro n
  induction n with
  | zero => intro h; omega
  | succ n ih =>
      intro h
      by_cases hn : 1 ≤ n
      · rw [oddProd123_succ123, Nat.mul_mod]
        have ho := ih hn
        simp [ho]
      · have hne : n = 0 := by omega
        subst n
        native_decide

/-- size of the scalar: 15 <= oddProd123 n for n>=2. -/
theorem oddProd_ge_15_237 : ∀ n, 2 ≤ n → 15 ≤ oddProd123 n := by
  intro n
  induction n with
  | zero => intro h; omega
  | succ n ih =>
      intro h
      by_cases hn : 2 ≤ n
      · have hi := ih hn
        rw [oddProd123_succ123]
        have hf : 3 ≤ 2 * (n + 1) + 1 := by omega
        have hm := Nat.mul_le_mul hi hf
        omega
      · have hne : n = 1 := by omega
        subst n
        native_decide

/-- **237.B (set-up).** At the tower point N = 2*oddProd123 n*m with
    n>=2, m>=2, the number 3 is a genuine self-witness:
    witness234 N 3 3 = true. All four conditions are linear/mod-only. -/
theorem tower_three_witness237 (n m : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m) :
    GoldbachATG.CompositeWitness234.witness234
      (2 * oddProd123 n * m) 3 3 = true := by
  let A := oddProd123 n
  let N := 2 * A * m
  change GoldbachATG.CompositeWitness234.witness234 N 3 3 = true
  have hA : 15 ≤ A := by dsimp [A]; exact oddProd_ge_15_237 n hn
  have hNmod : N % 3 = 0 := by
    have h3 := three_dvd_oddProd237 n (by omega)
    dsimp [N, A]
    rw [show 2 * oddProd123 n * m = (2 * m) * oddProd123 n by
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]]
    rw [Nat.mul_mod, h3]
    simp
  have hNlarge : 60 ≤ N := by
    have h4A : 60 ≤ 4 * A := Nat.mul_le_mul_left 4 hA
    have hmul := Nat.mul_le_mul_left (2 * A) hm
    have hmul' : 2 * A * 2 ≤ 2 * A * m := by
      simpa [Nat.mul_assoc] using hmul
    dsimp [N]
    calc
      60 ≤ 4 * A := h4A
      _ = 2 * A * 2 := by
        rw [show 4 = 2 * 2 by decide, Nat.mul_assoc]
        simp [Nat.mul_assoc, Nat.mul_comm]
      _ ≤ 2 * A * m := hmul'
  have hsub : 3 + (N - 3) = N := Nat.add_sub_of_le (by omega)
  have hN3 : (N - 3) % 3 = 0 := by
    have h1 : (3 + (N - 3)) % 3 = (N - 3) % 3 := by
      rw [Nat.add_mod]
      simp
    rw [hsub] at h1
    omega
  unfold GoldbachATG.CompositeWitness234.witness234
  have hP : 2 ≤ 3 ∧ 3 * 3 ≤ N ∧ 3 < N - 3 ∧ (N - 3) % 3 = 0 := by
    constructor
    · omega
    constructor
    · omega
    constructor
    · omega
    · exact hN3
  simp [hP]

/- ========= 237.2 exact capacity at q=3 ========= -/

/-- a sum is at least its value at any index <= k (real induction). -/
theorem sumUpTo235_ge_at237 : ∀ (f : Nat → Nat) (q k : Nat),
    q ≤ k → 1 ≤ f q → 1 ≤ GoldbachATG.SecondCoordinate235.sumUpTo235 f k := by
  intro f q k
  induction k with
  | zero =>
      intro hq hf
      have he : q = 0 := by omega
      subst q
      simpa [GoldbachATG.SecondCoordinate235.sumUpTo235] using hf
  | succ k ih =>
      intro hq hf
      rw [show GoldbachATG.SecondCoordinate235.sumUpTo235 f (k + 1) =
          GoldbachATG.SecondCoordinate235.sumUpTo235 f k + f (k + 1) by rfl]
      by_cases hqk : q ≤ k
      · have := ih hqk hf
        omega
      · have he : q = k + 1 := by omega
        subst q
        omega

/-- **★ 237.C.** The capacity at q=3 is EXACTLY 1 at every tower point.
    Upper bound: 236.B (q | N). Lower bound: the self-witness p=3. -/
theorem tower_three_capacity237 (n m k : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hk : 3 ≤ k) :
    deg236 predReal236 (2 * oddProd123 n * m) 3 k = 1 := by
  let N := 2 * oddProd123 n * m
  change deg236 predReal236 N 3 k = 1
  have hNmod : N % 3 = 0 := by
    have h3 := three_dvd_oddProd237 n (by omega)
    dsimp [N]
    rw [show 2 * oddProd123 n * m = (2 * m) * oddProd123 n by
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]]
    rw [Nat.mul_mod, h3]
    simp
  have hup := divisor_capacity236 N 3 k (by omega) hNmod
  let f : Nat → Nat := fun p =>
    if predReal236 p &&
       GoldbachATG.CompositeWitness234.witness234 N p 3 then 1 else 0
  have hf3 : f 3 = 1 := by
    dsimp [f]
    have hw : GoldbachATG.CompositeWitness234.witness234 N 3 3 = true := by
      dsimp [N]
      exact tower_three_witness237 n m hn hm
    have hp3 : predReal236 3 = true := by native_decide
    simp [hp3, hw]
  have hlo : 1 ≤ GoldbachATG.SecondCoordinate235.sumUpTo235 f k :=
    sumUpTo235_ge_at237 f 3 k hk (by omega)
  have hup' : GoldbachATG.SecondCoordinate235.sumUpTo235 f k ≤ 1 := by
    simpa [deg236, f] using hup
  change GoldbachATG.SecondCoordinate235.sumUpTo235 f k = 1
  omega

/- ========= 237.3 THE VERDICT ========= -/

/-- The escape claim written at the end of Study 236: no small prime
    position q <= 2n+1 is a self-witness at the tower point. -/
def EscapeClaim237 (n m : Nat) : Prop :=
  ∀ q, 2 ≤ q → q ≤ 2 * n + 1 →
    GoldbachATG.CompositeWitness234.witness234
      (2 * oddProd123 n * m) q q = false

/-- **★ 237.D (VERDICT).** The escape claim is FALSE at every tower point:
    q=3 is an explicit counterexample. Hence the proposed
    2n+1-vs-sqrt(N) contradiction cannot fire in that form. -/
theorem tower_escape_refuted237 (n m : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m) :
    ¬ EscapeClaim237 n m := by
  intro h
  have hw := tower_three_witness237 n m hn hm
  have he := h 3 (by omega) (by omega)
  rw [hw] at he
  contradiction

/-- **237.E.** Exact losslessness: if every position of a list has
    capacity exactly 1, the joint certificate equals the list length.
    General List induction, linear goal. -/
theorem joint_lossless237 : ∀ (qs : List Nat) (N k : Nat),
    (∀ q, q ∈ qs → deg236 predReal236 N q k = 1) →
    sumList236 (capList236 N k qs) = qs.length := by
  intro qs
  induction qs with
  | nil =>
      intro N k h
      simp [capList236, sumList236]
  | cons q t ih =>
      intro N k h
      simp only [capList236, sumList236, List.length_cons]
      have hq := h q (by simp)
      have ht := ih N k (fun x hx => h x (by simp [hx]))
      omega

/-- **237.F.** Any ODD prime position with capacity > 1 lies beyond the
    tower range. Correct form of 236.5's intended law. -/
theorem outer_odd_capacity237 (n m q k : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hodd : q % 2 = 1) (hq2 : 2 ≤ q)
    (hbig : 1 < deg236 predReal236 (2 * oddProd123 n * m) q k) :
    2 * n + 1 < q := by
  let N := 2 * oddProd123 n * m
  change 2 * n + 1 < q
  by_cases hlt : 2 * n + 1 < q
  · exact hlt
  · have hqn : q ≤ 2 * n + 1 := by omega
    have hc := tower_kills_capacity236 n m q k hn hm hq2 hqn hodd
    omega

/- ========= 237.4 one decidable certificate for dr254 ========= -/

def Certificate237 : Prop :=
  -- 237.C at the first three tower points (k = N-2)
     deg236 predReal236 60 3 58 = 1
  ∧  deg236 predReal236 420 3 418 = 1
  ∧  deg236 predReal236 3780 3 3778 = 1
  -- 237.B explicit self-witness
  ∧  GoldbachATG.CompositeWitness234.witness234 420 3 3 = true
  ∧  GoldbachATG.CompositeWitness234.witness234 60 3 3 = true
  -- 237.A
  ∧  oddProd123 1 % 3 = 0 ∧ oddProd123 5 % 3 = 0
  -- 237.E lossless joint certificate on small-prime lists (dr254 A8)
  ∧  sumList236 (capList236 420 418 [3, 5, 7]) = 3
  ∧  sumList236 (capList236 3780 3778 [3, 5, 7]) = 3
  ∧  sumList236 (capList236 60 58 [3, 5]) = 2
  -- relative models BREAK losslessness (dr254 C1)
  ∧  deg236 predModel236 420 3 418 = 34
  ∧  deg236 predAllOdd236 420 3 418 = 69
  ∧  deg236 predModel236 60 3 58 = 4
  ∧  deg236 predAllOdd236 60 3 58 = 9
  -- 216.B gap and 236.D capacity at the SAME scalar N=420
  ∧  GoldbachATG.SecondCoordinate235.allUpTo235 (fun q => decide (2 ≤ q → q ≤ 7 →
        GoldbachATG.CoreAttack112.primeB (420 - q) = false)) 7 = true
  -- 237.D verdict witness at concrete points (finite, decidable)
  ∧  GoldbachATG.CompositeWitness234.witness234 3780 3 3 = true
  -- 237.F at N=420: q=11 (beyond 2n+1=7) has capacity 7 > 1
  ∧  1 < deg236 predReal236 420 11 418
  ∧  7 < 11
  ∧  GoldbachATG.ExclusionCapacity236.Certificate236

instance : Decidable Certificate237 := by
  unfold Certificate237
  infer_instance

theorem certificate237 : Certificate237 := by
  native_decide

/-- Ledger: what is CLOSED and what is NOT. -/
def verdict237 : List String :=
  ["236.5 escape claim REFUTED: q=3 is a self-witness at every tower point",
   "237.A 3 divides every tower scalar (general induction)",
   "237.C capacity at q=3 is exactly 1, not merely <= 1",
   "237.E joint certificate is exactly lossless when all capacities are 1",
   "237.F capacity>1 requires an odd prime beyond the tower range",
   "236.D bounds CAPACITY, not the factor q of N-q: the conflation is fixed",
   "2n+1-vs-sqrt(N) contradiction cannot fire in the proposed form",
   "strict Omega>=3 margin and 227.F quantifier direction remain OPEN",
   "ABC constant-error side L_c still has no Goldbach analogue",
   "Result2 / Result1 remain OPEN"]

theorem verdict237_length : verdict237.length = 10 := by native_decide

end GoldbachATG.TowerVerdict237
