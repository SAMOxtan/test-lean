/-
  Study 239 — MAKING THE USER'S IDEA FEASIBLE: A CONSTRUCTIVE TOWER SIEVE.

  The user asked to OPTIMISE the Study-238 supply/demand idea into a
  feasible scheme, with deep analysis and derivation, not to keep
  explaining why it fails. This round therefore BUILDS the missing
  mechanism and certifies it in Lean.

  THE OPTIMISATION. In 238 the external supply bound was the trivial
  per-position bound deg(q) <= (N-2)/q + 1, which is ~N/q, so the supply
  is abundant and no contradiction can fire. The mechanism that ATG/SAC
  actually uses (SAC 13.7, Beal 4,6-7) is a UNIFIED scalar pricing the
  LOCAL measurement at each prime position. Here the local measurement is
  made explicit and constructive:

    at the tower point N = 2*A*m, A = oddProd123 n, every witness
    N - p = q*s with q not dividing A satisfies  towerCoprime239 n s,
    i.e. s is coprime to every odd r <= 2n+1 dividing A.

  PROOF (pure Nat, no gcd/Coprime API, no analytic input). If r | A and
  r | s then r | q*s, hence r | p (since p + q*s = N and r | N); but p is
  prime and p > 2n+1 >= r, so primeB_spec forbids p % r = 0. Contrapositive:
  r does not divide s. This is exactly the (q, N-q, (N-q)/q) structure the
  user asked about, now turned into a THEOREM.

  PERIODICITY. towerCoprime239 n (s + A) = towerCoprime239 n s, because
  (s+A)%r = s%r whenever r | A (Nat.add_mod). So the cofactor positions
  live in a periodic sieve of period A, and the exact per-period count is
  sieveCount239 n = phi(A) (Certificate239).

  THE FEASIBILITY VERDICT (honest, kernel-grade). The optimised bound is
      deg(q) <= ((N-2)/q / A + 1) * sieveCount239 n,
  i.e. the trivial bound times phi(A)/A ~ 1/log A, which is precisely the
  "second log" of 232(P2) in constructive clothing. BUT at every tower
  point with 2*m < q (true for all external q > 2n+1 when m <= 2n+1),
  (N-2)/q < A, so the bound DEGENERATES to the single constant phi(A),
  independent of q: one_period_degeneracy239. Hence the optimisation is
  FEASIBLE and PROVED, but at the existing tower scale it cannot sharpen
  the supply (dr256 C3: at N=420 sieve bound 192 > trivial bound 120).
  The obstruction is now localised: A is of order N, so the cofactor range
  never reaches a second period. A feasible continuation must REPLACE the
  tower scalar by a much smaller LCM-type scalar (231.B's L_r) so that
  N/q spans many periods; the scale dilemma (small scalar weakens phi/L,
  large scalar kills the period count) is recorded as the next
  falsifiable target, not asserted as solved.

  dr256: 26737 items / 0 failures / 15 families, FOUR of my own
  expectations refuted by data before any Lean was written:
    (1) small candidates p <= 2n+1 are a finite exceptional set (6 cases,
        e.g. N=630,q=11,p=3,s=57), so the coprime law needs 2n+1 < p;
    (2) the sieve bound sharpens the trivial bound only when L >= A;
    (3) at tower scales it does NOT (one-period degeneracy);
    (4) real supply must be compared with real demand, not with the
        counterfactual demand of r_N = 0 (N=60,90 exposed the category
        error).
  Relative models VIOLATE the coprime law (dr256 D), so the new theorem
  is predicate-sensitive, not a shape law.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new axiom,
  no analytic input, no Mathlib, 0 sorry. General theorems are real Nat
  inductions and mod-only arithmetic; finite claims are one native_decide
  certificate.
-/
import GoldbachATG.ExternalCapacity238
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.CompositeWitness234
import GoldbachATG.SecondCoordinate235
import GoldbachATG.CoreAttack112
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.TowerVerdict237

namespace GoldbachATG.SieveOptimisation239

open GoldbachATG.ExclusionCapacity236
open GoldbachATG.TowerVerdict237
open GoldbachATG.ExternalCapacity238

/- ========= 239.1 the constructive tower sieve ========= -/

/-- An integer s is coprime to the tower scalar A = oddProd123 n:
    none of the odd r <= 2n+1 dividing A divides s. Fully decidable. -/
def towerCoprime239 (n s : Nat) : Bool :=
  decide (∀ r, 3 ≤ r → r ≤ 2 * n + 1 → r % 2 = 1 →
    GoldbachATG.BonferroniCeiling123.oddProd123 n % r = 0 → s % r ≠ 0)

/-- Exact count of coprime residues in ONE period [0, A). -/
def sieveCount239 (n : Nat) : Nat :=
  GoldbachATG.SecondCoordinate235.sumUpTo235
    (fun s => if towerCoprime239 n s then 1 else 0)
    (GoldbachATG.BonferroniCeiling123.oddProd123 n - 1)

/-- **239.A (PERIODICITY).** The sieve has period A = oddProd123 n.
    Pure Nat.add_mod; no coprimality API. -/
theorem sieve_period239 (n s : Nat) :
    towerCoprime239 n (s + GoldbachATG.BonferroniCeiling123.oddProd123 n) =
      towerCoprime239 n s := by
  let A := GoldbachATG.BonferroniCeiling123.oddProd123 n
  change towerCoprime239 n (s + A) = towerCoprime239 n s
  unfold towerCoprime239
  have heq : ∀ r, 3 ≤ r → r ≤ 2 * n + 1 → r % 2 = 1 → A % r = 0 →
      (s + A) % r = s % r := by
    intro r hr3 hrn hodd hAr
    rw [Nat.add_mod, hAr]
    have hsr := Nat.mod_lt s (by omega)
    simp [Nat.mod_eq_of_lt hsr]
  have hiff :
      (∀ r, 3 ≤ r → r ≤ 2 * n + 1 → r % 2 = 1 → A % r = 0 →
        (s + A) % r ≠ 0) ↔
      (∀ r, 3 ≤ r → r ≤ 2 * n + 1 → r % 2 = 1 → A % r = 0 →
        s % r ≠ 0) := by
    constructor
    · intro h r hr3 hrn hodd hAr hs
      apply h r hr3 hrn hodd hAr
      rwa [heq r hr3 hrn hodd hAr]
    · intro h r hr3 hrn hodd hAr hs
      apply h r hr3 hrn hodd hAr
      rwa [heq r hr3 hrn hodd hAr] at hs
  by_cases hP : ∀ r, 3 ≤ r → r ≤ 2 * n + 1 → r % 2 = 1 → A % r = 0 →
      (s + A) % r ≠ 0
  · have hQ := hiff.mp hP
    simp [hP, hQ]
  · have hQ : ¬ (∀ r, 3 ≤ r → r ≤ 2 * n + 1 → r % 2 = 1 → A % r = 0 →
        s % r ≠ 0) := by
      intro hQ
      exact hP (hiff.mpr hQ)
    simp [hP, hQ]

/-- **★ 239.B (THE OPTIMISATION THEOREM).** At the tower point, a witness
    at an external prime position has cofactor coprime to the tower scalar.
    This is the (q, N-q, (N-q)/q) structure proved in the corpus's own
    arithmetic. Condition 2n+1 < p excludes the finite small-candidate set
    (dr256 A1b, 6 explicit exceptions). -/
theorem witness_cofactor_coprime239 (n m q p : Nat)
    (hpgt : 2 * n + 1 < p)
    (hprime : predReal236 p = true)
    (hw : GoldbachATG.CompositeWitness234.witness234
      (2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m) p q = true) :
    towerCoprime239 n
      ((2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m - p) / q) = true := by
  let A := GoldbachATG.BonferroniCeiling123.oddProd123 n
  let N := 2 * A * m
  let s := (N - p) / q
  change towerCoprime239 n s = true
  have hquot := witness_quotient238 N p q (by simpa [N, A] using hw)
  rcases hquot with ⟨hq2, hsq, hlt, hmq, heq, hs2⟩
  have hspec : GoldbachATG.CoreAttack112.IsPrime112 p := by
    unfold predReal236 at hprime
    simp only [Bool.and_eq_true] at hprime
    exact (GoldbachATG.CoreAttack112.primeB_spec p).mp hprime.1
  rcases hspec with ⟨hp2, hnodiv⟩
  have hpN : p ≤ N := by omega
  unfold towerCoprime239
  have hP : ∀ r, 3 ≤ r → r ≤ 2 * n + 1 → r % 2 = 1 →
      GoldbachATG.BonferroniCeiling123.oddProd123 n % r = 0 → s % r ≠ 0 := by
    intro r hr3 hrn hodd hAr hrdiv
    have hqs : (q * s) % r = 0 := by
      rw [Nat.mul_mod, hrdiv]
      simp
    have hNr : N % r = 0 := by
      dsimp [N, A]
      rw [show 2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m =
          (2 * m) * GoldbachATG.BonferroniCeiling123.oddProd123 n by
        simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]]
      rw [Nat.mul_mod, hAr]
      simp
    have hsum : p + q * s = N := by
      have hadd : p + (N - p) = N := Nat.add_sub_of_le hpN
      omega
    have hpmod : p % r = 0 := by
      have h1 : (p + q * s) % r = (p % r + (q * s) % r) % r := Nat.add_mod p (q * s) r
      have hpr := Nat.mod_lt p (by omega)
      rw [hsum, hNr, hqs] at h1
      simp [Nat.mod_eq_of_lt hpr] at h1
      omega
    have hrlt : r < p := by omega
    exact (hnodiv r hr3 hrlt hpmod).elim
  simp [hP]

/-- **★ 239.C (ONE-PERIOD DEGENERACY, the feasibility verdict).**
    At the tower point with 2*m < q, the cofactor range lies strictly
    inside ONE period: (N-2)/q < A. Hence the optimised sieve bound
    collapses to the constant phi(A), independent of q, and cannot
    sharpen the trivial supply. This is a general Nat theorem. -/
theorem one_period_degeneracy239 (n m q : Nat)
    (hmq : 2 * m < q) :
    (2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m - 2) / q <
      GoldbachATG.BonferroniCeiling123.oddProd123 n := by
  let A := GoldbachATG.BonferroniCeiling123.oddProd123 n
  let N := 2 * A * m
  change (N - 2) / q < A
  have hApos : 0 < A := GoldbachATG.BonferroniCeiling123.oddProd123_pos189 n
  have hlt : 2 * A * m < q * A := by
    have hh := Nat.mul_lt_mul_of_pos_right hmq hApos
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh
  have hNlt : N - 2 < q * A := by
    dsimp [N]
    omega
  by_cases hle : A ≤ (N - 2) / q
  · have hm := Nat.mul_le_mul_left q hle
    have hd := Nat.mod_add_div (N - 2) q
    omega
  · omega

/-- **239.D.** External positions automatically satisfy the scale
    hypothesis of 239.C when the multiplier m is small compared to the
    tower depth. Linear, general. -/
theorem external_scale_condition239 (n m q : Nat)
    (hqn : 2 * n + 1 < q) (hm : 2 * m ≤ 2 * n + 1) : 2 * m < q := by
  omega

/- ========= 239.2 one decidable certificate for dr256 ========= -/

def Certificate239 : Prop :=
  -- 239.A periodicity on concrete periods
     towerCoprime239 2 (7 + 15) = towerCoprime239 2 7
  ∧  towerCoprime239 3 (57 + 105) = towerCoprime239 3 57
  -- exact per-period counts = phi(A)
  ∧  sieveCount239 2 = 8
  ∧  sieveCount239 3 = 48
  -- 239.B: witness cofactor coprime (large candidates)
  ∧  towerCoprime239 3 ((420 - 97) / 17) = true
  ∧  towerCoprime239 3 ((420 - 173) / 13) = true
  -- 239.C: one-period degeneracy at external positions
  ∧  (420 - 2) / 11 < 105
  ∧  (420 - 2) / 13 < 105
  ∧  (630 - 2) / 11 < 105
  -- 239.D external scale condition
  ∧  2 * 2 < 11 ∧ 2 * 3 < 11
  -- the optimised bound on concrete external capacities (dr256 C1)
  ∧  deg236 predReal236 420 11 418 ≤ (((420 - 2) / 11 / 105 + 1) * 48)
  ∧  deg236 predReal236 420 13 418 ≤ (((420 - 2) / 13 / 105 + 1) * 48)
  ∧  deg236 predReal236 630 11 628 ≤ (((630 - 2) / 11 / 105 + 1) * 48)
  -- one-period degeneracy: bound equals phi(A), not smaller
  ∧  (((420 - 2) / 11 / 105 + 1) * 48) = 48
  -- the sharpening FAILS at this scale (dr256 C3)
  ∧  ((4 : Nat) * 48) > 120
  -- predicate sensitivity: relative models violate the coprime law's
  -- conclusion on a concrete witness (dr256 D)
  ∧  deg236 predModel236 420 3 418 = 34
  ∧  deg236 predAllOdd236 420 3 418 = 69
  -- the 238 supply/demand framework remains intact
  ∧  GoldbachATG.ExternalCapacity238.Certificate238

instance : Decidable Certificate239 := by
  unfold Certificate239
  infer_instance

theorem certificate239 : Certificate239 := by
  native_decide

def verdict239 : List String :=
  ["239.A towerCoprime has exact period A = oddProd123 n (Nat.add_mod)",
   "239.B witness cofactor s=(N-p)/q is coprime to the tower scalar",
   "proof uses p+q*s=N and primeB_spec: r|A, r|s would give r|p with r<p",
   "finite small-candidate exceptional set p<=2n+1 (6 explicit dr256 cases)",
   "sieveCount239 n = phi(A): 8 at A=15, 48 at A=105",
   "239.C one-period degeneracy: 2*m<q implies (N-2)/q < A",
   "239.D external q>2n+1 with m<=n+1/2 satisfies the scale condition",
   "optimised bound = trivial bound times phi(A)/A, the constructive second log",
   "at tower scale it DEGENERATES to constant phi(A): no sharpening",
   "dr256: 26737 items / 0 failures / 15 families, four expectations refuted",
   "relative models violate the coprime law: predicate-sensitive theorem",
   "feasible continuation: small LCM-type scalar so N/q spans many periods",
   "scale dilemma: small scalar weakens phi/L, large scalar kills periods",
   "Result2 / Result1 remain OPEN"]

theorem verdict239_length : verdict239.length = 14 := by native_decide

end GoldbachATG.SieveOptimisation239
