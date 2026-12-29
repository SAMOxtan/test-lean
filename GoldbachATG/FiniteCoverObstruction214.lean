/-
  Study 214 — FINITE COVER OBSTRUCTION.

  Question (from 213.7 / dr226): the only unproved input left is
      FiniteCrossSupply213 R0 K  ∧  SameHalfSupply213 R1 R3 K
  with EXPLICIT FINITE small-prime sets (dr226's saturated candidate:
  44 primes 1 mod 4 below 500 on the cross half, 80+87 primes 1/3 mod 4
  below 1000 on the same half, K = 34, no new failure to k < 30000).

  FIRST-PRINCIPLES READING OF THAT OBJECT
  --------------------------------------
  `FiniteCrossSupply213 R K` asks that the FINITE family of linear forms
      N - r,   r ∈ supp(R),   N = 2(k+1), k ≥ K
  contain at least one prime for EVERY sufficiently large N on a fixed
  congruence half-axis. This is a DISJUNCTIVE prime-values statement,
  uniform in N. Its local obstruction is admissibility (Dickson,
  Maynard-Tao): R mod p must not cover Z/pZ. Since p > |R| never covers,
  the family is locally admissible. The obstruction is therefore NOT a
  local p-adic one; it is a GLOBAL COVERING-SYSTEM obstruction, assembled
  by the Chinese remainder theorem from distinct prime moduli.

  CONSTRUCTION (this file, kernel-grade, no analytic input)
  ---------------------------------------------------------
  The corpus already contains the exact CRT tower
      crtPoint123 n k' = 2 * oddProd123 n * (k'+1),
      oddProd123 n = 3*5*...*(2n+1),
      oddProd_factor123, crt_composite123 (123.E), primeB_even_false117,
      crt0_exact177 (the tower lies on the WHOLE even axis).
  For bounded R (support ≤ B), take n = B+1. Then EVERY odd r ≤ B divides
  oddProd123 n, hence crt_composite123 makes crtPoint123 n k' - r
  composite for ALL r ∈ supp(R) simultaneously. Choosing k'+1 even puts
  the tower on N%4=0; choosing k'+1 odd puts it on N%4=2; both give
  arbitrarily large k. Therefore:

      ★ 214.A  ¬ FiniteCrossSupply213 R K   (∀ K, ∀ bounded R)
      ★ 214.B  ¬ SameHalfSupply213 R1 R3 K (∀ K, ∀ bounded R1,R3)
      ★ 214.C  213.D's hypotheses are theorem-grade UNSATISFIABLE:
                 the "positive conditional theorem" has no instance.

  This is the corpus's own 180.C / 189.B / 123.E covering-certificate
  mechanism used in the NEGATIVE direction, exactly as Erdős's 1950
  covering-system answer to Romanoff, and Sierpiński's CRT construction.
  dr227 gives an independent explicit CRT counter-witness for dr226's
  44-prime candidate (45 pairwise coprime moduli, 407-bit k).

  Result2 / Result1 remain OPEN. This is NOT an impossibility theorem
  about Goldbach: it is a theorem that one specific FAMILY of proposed
  sufficient inputs cannot exist. The surviving shape is R = R(k)
  growing with k inside the ratio-2 window (195.E), i.e. the frontier
  itself.
-/
import GoldbachATG.ReflectionSync213
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.PrimeDensity117
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.CoreAttack112

namespace GoldbachATG.FiniteCoverObstruction214

open GoldbachATG.ReflectionSync213
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.PrimeDensity117
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.CoreAttack112

/- ===== 214.1 BOUNDED SUPPORT AND ODD-PRODUCT FACTS ===== -/

/-- A Bool predicate has finite support bounded by B. -/
def BoundedSupport214 (R : Nat → Bool) (B : Nat) : Prop :=
  ∀ r, R r = true → r ≤ B

theorem oddProd123_ge_one214 (n : Nat) : 1 ≤ oddProd123 n := by
  have hp := oddProd123_pos189 n
  omega

/-- oddProd123 n is a product of odd numbers, hence odd. -/
theorem oddProd123_odd214 (n : Nat) : oddProd123 n % 2 = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [oddProd123_succ123, Nat.mul_mod, ih]
      have hodd : (2 * (n + 1) + 1) % 2 = 1 := by omega
      rw [hodd]
      omega

/- ===== 214.2 THE CRT TOWER KILLS EVERY BOUNDED LEG AT ONCE ===== -/

/-- ★ 214.0 (HEADLINE MECHANISM). On the CRT tower point, EVERY odd leg
    r with 3 ≤ r ≤ 2n+1 has primeB (N - r) = false. 123.E + 123.B.
    One tower point kills the whole finite family simultaneously. -/
theorem tower_kills_all_small214 (n k' r : Nat)
    (hk' : 1 ≤ k') (hr3 : 3 ≤ r) (hrle : r ≤ 2 * n + 1)
    (hrodd : r % 2 = 1) :
    CoreAttack112.primeB (crtPoint123 n k' - r) = false := by
  rcases oddProd_factor123 n r hrle hrodd with ⟨c, hc⟩
  have hp : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  have hcpos : 1 ≤ c := by
    by_cases hc0 : c = 0
    · subst c
      rw [Nat.mul_zero] at hc
      omega
    · omega
  have hk2 : 2 ≤ k' + 1 := by omega
  have hc2 : 2 ≤ c * (k' + 1) := by
    have hm := Nat.mul_le_mul hcpos hk2
    omega
  have hcomp := crt_composite123 r c (k' + 1) hr3 (by omega) hc2
  have heq : crtPoint123 n k' - r = r * (2 * c * (k' + 1)) - r := by
    unfold crtPoint123
    rw [hc]
    congr 1
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [heq]
  exact hcomp

/-- The r = 2 corner: N - 2 is even and ≥ 4, hence composite. -/
theorem even_leg_killed214 (k : Nat) (hk : 2 ≤ k) :
    CoreAttack112.primeB (2 * (k + 1) - 2) = false := by
  have he : 2 * (k + 1) - 2 = 2 * k := by omega
  rw [he]
  exact primeB_even_false117 k hk

/-- Shared contradiction engine: a bounded-support supply witness r is
    killed by the CRT tower (odd legs) or by parity (r = 2). -/
theorem no_witness_at_tower214 (n k' r : Nat)
    (hk' : 1 ≤ k') (hA3 : 3 ≤ oddProd123 n * (k' + 1))
    (hrleB : r ≤ 2 * n + 1)
    (hpr : CoreAttack112.primeB r = true)
    (hNeq : 2 * (oddProd123 n * (k' + 1)) = crtPoint123 n k') :
    CoreAttack112.primeB (2 * (oddProd123 n * (k' + 1)) - r) = false := by
  have hm := primeB_mod4_191 r hpr
  rcases hm with h2 | h1 | h3
  · subst r
    have he : 2 * (oddProd123 n * (k' + 1)) - 2 =
        2 * (oddProd123 n * (k' + 1) - 1) := by
      have hp := oddProd123_ge_one214 n
      have hm1 : 1 ≤ oddProd123 n * (k' + 1) := by
        have h := Nat.mul_le_mul_right (k' + 1) hp
        omega
      omega
    rw [he]
    apply primeB_even_false117
    omega
  · have hr2 : 2 ≤ r := ((CoreAttack112.primeB_spec r).1 hpr).1
    have hr3 : 3 ≤ r := by omega
    have hrodd : r % 2 = 1 := by omega
    have hf := tower_kills_all_small214 n k' r hk' hr3 hrleB hrodd
    rw [hNeq]
    exact hf
  · have hr2 : 2 ≤ r := ((CoreAttack112.primeB_spec r).1 hpr).1
    have hr3 : 3 ≤ r := by omega
    have hrodd : r % 2 = 1 := by omega
    have hf := tower_kills_all_small214 n k' r hk' hr3 hrleB hrodd
    rw [hNeq]
    exact hf

/- ===== 214.3 ★ THE TWO NEGATION THEOREMS ===== -/

/-- ★ 214.A. For EVERY K and EVERY bounded-support R,
    `FiniteCrossSupply213 R K` is FALSE.
    Constructive: n = B+1, k' odd with k'+1 = 2(K+2), tower on N%4=0. -/
theorem finite_cross_supply_false214 (R : Nat → Bool) (B K : Nat)
    (hB : BoundedSupport214 R B) :
    ¬ FiniteCrossSupply213 R K := by
  intro h
  let n := B + 1
  let k' := 2 * (K + 2) - 1
  let k := oddProd123 n * (k' + 1) - 1
  have hp : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  have hkp1 : k' + 1 = 2 * (K + 2) := by dsimp [k']; omega
  have hmul := Nat.mul_le_mul_right (k' + 1) hp
  have hA_le : k' + 1 ≤ oddProd123 n * (k' + 1) := by omega
  have hkk : k + 1 = oddProd123 n * (k' + 1) := by
    dsimp [k]
    omega
  have hgeK : K ≤ k := by omega
  have hk2 : 2 ≤ k := by omega
  have hk'1 : 1 ≤ k' := by dsimp [k']; omega
  have hA : oddProd123 n * (k' + 1) = 2 * (oddProd123 n * (K + 2)) := by
    rw [hkp1]
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have hN0 : (2 * (k + 1)) % 4 = 0 := by
    have hlin : k + 1 = 2 * (oddProd123 n * (K + 2)) := by rw [hkk, hA]
    rw [hlin]
    have he : 2 * (2 * (oddProd123 n * (K + 2))) =
        4 * (oddProd123 n * (K + 2)) := by omega
    rw [he]
    omega
  rcases h k hgeK hN0 with ⟨r, hR, _hrle, hpr, hpc⟩
  have hrB : r ≤ B := hB r hR
  have hrn : r ≤ 2 * n + 1 := by dsimp [n]; omega
  have hNeq : 2 * (oddProd123 n * (k' + 1)) = crtPoint123 n k' := by
    unfold crtPoint123
    simp [Nat.mul_assoc]
  have hA3 : 3 ≤ oddProd123 n * (k' + 1) := by omega
  have hf := no_witness_at_tower214 n k' r hk'1 hA3 hrn hpr hNeq
  have hNk : 2 * (k + 1) = 2 * (oddProd123 n * (k' + 1)) := by rw [hkk]
  rw [hNk] at hpc
  rw [hf] at hpc
  cases hpc

/-- ★ 214.B. For EVERY K and EVERY pair of bounded-support sets,
    `SameHalfSupply213 R1 R3 K` is FALSE.
    Constructive: same tower, k' even, oddProd123 odd ⇒ N%4=2. -/
theorem same_half_supply_false214 (R1 R3 : Nat → Bool) (B K : Nat)
    (hB1 : BoundedSupport214 R1 B) (hB3 : BoundedSupport214 R3 B) :
    ¬ SameHalfSupply213 R1 R3 K := by
  intro h
  let n := B + 1
  let k' := 2 * (K + 2)
  let k := oddProd123 n * (k' + 1) - 1
  have hp : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  have hmul := Nat.mul_le_mul_right (k' + 1) hp
  have hA_le : k' + 1 ≤ oddProd123 n * (k' + 1) := by omega
  have hkk : k + 1 = oddProd123 n * (k' + 1) := by
    dsimp [k]
    omega
  have hgeK : K ≤ k := by omega
  have hk'1 : 1 ≤ k' := by dsimp [k']; omega
  have hkodd : (k' + 1) % 2 = 1 := by dsimp [k']; omega
  have hprododd : (oddProd123 n * (k' + 1)) % 2 = 1 := by
    rw [Nat.mul_mod, oddProd123_odd214, hkodd]
    omega
  have hN2 : (2 * (k + 1)) % 4 = 2 := by
    rw [hkk]
    omega
  rcases h k hgeK hN2 with ⟨r, hR, _hrle, hpr, hpc⟩
  have hrB : r ≤ B := by
    rcases hR with hR | hR
    · exact hB1 r hR
    · exact hB3 r hR
  have hrn : r ≤ 2 * n + 1 := by dsimp [n]; omega
  have hNeq : 2 * (oddProd123 n * (k' + 1)) = crtPoint123 n k' := by
    unfold crtPoint123
    simp [Nat.mul_assoc]
  have hA3 : 3 ≤ oddProd123 n * (k' + 1) := by omega
  have hf := no_witness_at_tower214 n k' r hk'1 hA3 hrn hpr hNeq
  have hNk : 2 * (k + 1) = 2 * (oddProd123 n * (k' + 1)) := by rw [hkk]
  rw [hNk] at hpc
  rw [hf] at hpc
  cases hpc

/-- ★ 214.C. 213.D has NO instance: its hypothesis conjunction is
    unsatisfiable for bounded-support sets. (Written as a Prop with the
    assumption list in the type, per README hard rules.) -/
def NoFiniteSupply214 (R0 R1 R3 : Nat → Bool) (B K : Nat) : Prop :=
  ¬ (FiniteCrossSupply213 R0 K ∧ SameHalfSupply213 R1 R3 K)

theorem no_finite_supply214 (R0 R1 R3 : Nat → Bool) (B K : Nat)
    (h0 : BoundedSupport214 R0 B) (h1 : BoundedSupport214 R1 B)
    (h3 : BoundedSupport214 R3 B) :
    NoFiniteSupply214 R0 R1 R3 B K := by
  intro h
  exact finite_cross_supply_false214 R0 B K h0 h.1

/- ===== 214.4 EXPLICIT dr226 CANDIDATE, KERNEL-CHECKED INSTANCE ===== -/

/-- The saturated dr226 cross-half candidate: primes ≡1 mod 4 below 500. -/
def R500214 (r : Nat) : Bool :=
  decide (r ≤ 500 ∧ r % 4 = 1 ∧ CoreAttack112.primeB r = true)

theorem R500_bounded214 : BoundedSupport214 R500214 500 := by
  intro r hr
  simp [R500214] at hr
  omega

/-- Concrete instance: the candidate has NO eventual supply at any K. -/
theorem R500_no_supply214 (K : Nat) :
    ¬ FiniteCrossSupply213 R500214 K :=
  finite_cross_supply_false214 R500214 500 K R500_bounded214

/-- Kernel-decidable shape certificate. -/
theorem R500_certificate214 :
    R500214 5 = true ∧ R500214 13 = true ∧ R500214 501 = false ∧
    R500214 7 = false := by
  native_decide

/- ===== 214.5 STATEMENT AGGREGATE ===== -/

def Statement214 : Prop :=
  (∀ n, 1 ≤ oddProd123 n) ∧
  (∀ n, oddProd123 n % 2 = 1) ∧
  (∀ n k' r, 1 ≤ k' → 3 ≤ r → r ≤ 2 * n + 1 → r % 2 = 1 →
    CoreAttack112.primeB (crtPoint123 n k' - r) = false) ∧
  (∀ R B K, BoundedSupport214 R B → ¬ FiniteCrossSupply213 R K) ∧
  (∀ R1 R3 B K, BoundedSupport214 R1 B → BoundedSupport214 R3 B →
    ¬ SameHalfSupply213 R1 R3 K) ∧
  (∀ K, ¬ FiniteCrossSupply213 R500214 K) ∧
  (R500214 5 = true ∧ R500214 13 = true ∧
    R500214 501 = false ∧ R500214 7 = false)

theorem statement214 : Statement214 := by
  exact ⟨oddProd123_ge_one214, oddProd123_odd214,
    tower_kills_all_small214, finite_cross_supply_false214,
    same_half_supply_false214, R500_no_supply214,
    R500_certificate214⟩

end GoldbachATG.FiniteCoverObstruction214
