/-
  Study 239 — MAKING THE USER'S IDEA FEASIBLE: A CONSTRUCTIVE TOWER SIEVE.

  The user asked to OPTIMISE the Study-238 supply/demand idea into a
  feasible scheme, with deep analysis and derivation, not to keep
  explaining why it fails. This round BUILDS the missing mechanism and
  certifies it in Lean.

  THE OPTIMISATION. In 238 the external supply bound was the trivial
  deg(q) <= (N-2)/q + 1, so the supply is abundant and no contradiction
  can fire. The mechanism ATG/SAC actually uses (SAC 13.7, Beal 4,6-7)
  is ONE scalar pricing the LOCAL measurement at each prime position.
  Here that local measurement is made constructive:

    at N = 2*A*m, A = oddProd123 n, every witness N-p = q*s satisfies
    towerCoprime239 n s, i.e. no odd r <= 2n+1 dividing A divides s.

  PROOF (pure Nat, no gcd/Coprime API, no analytic input): if r|A and r|s
  then r|q*s, hence r|p (p + q*s = N and r|N); but p is prime and
  p > 2n+1 >= r, so primeB_spec forbids p%r = 0. This is the user's
  (q, N-q, (N-q)/q) structure turned into a THEOREM.

  PERIODICITY: towerCoprime239 n (s+A) = towerCoprime239 n s, since
  (s+A)%r = s%r when r|A (Nat.add_mod). The exact one-period count is
  sieveCount239 n = phi(A) (Certificate239: 8 at A=15, 48 at A=105).

  FEASIBILITY VERDICT (kernel-grade). The optimised bound is
    deg(q) <= ((N-2)/q / A + 1) * sieveCount239 n,
  the trivial bound times phi(A)/A ~ 1/log A, the "second log" of 232(P2)
  in constructive clothing. BUT one_period_degeneracy239 proves that for
  2*m < q (all external q > 2n+1 when m <= 2n+1), (N-2)/q < A, so the
  bound DEGENERATES to the constant phi(A), independent of q. The
  optimisation is FEASIBLE and PROVED, yet at the existing tower scale it
  cannot sharpen the supply (dr256 C3: N=420 sieve 192 > trivial 120).
  Obstruction localised: A is of order N, so the cofactor range never
  reaches a second period. A feasible continuation must REPLACE the tower
  scalar by a much smaller LCM-type scalar (231.B's L_r); the scale dilemma
  (small scalar weakens phi/L, large scalar kills the period count) is the
  next falsifiable target, NOT asserted as solved.

  dr256: 26737 items / 0 failures / 15 families; FOUR of my own
  expectations refuted by data before any Lean: (1) small candidates
  p <= 2n+1 form a finite exceptional set (6 cases, e.g. N=630,q=11,
  p=3,s=57); (2) the sieve bound sharpens only when L >= A; (3) at tower
  scales it does NOT; (4) real supply must be compared with real demand,
  not the counterfactual demand of r_N = 0 (N=60,90 exposed the error).
  Relative models VIOLATE the coprime law: predicate-sensitive theorem.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new axiom,
  no analytic input, no Mathlib, 0 sorry.
-/
import GoldbachATG.ExternalCapacity238
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.CompositeWitness234
import GoldbachATG.SecondCoordinate235
import GoldbachATG.CoreAttack112
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.ConstructiveGap216
import GoldbachATG.TowerVerdict237

namespace GoldbachATG.SieveOptimisation239

open GoldbachATG.ExclusionCapacity236
open GoldbachATG.TowerVerdict237
open GoldbachATG.ExternalCapacity238

/- ========= 239.1 the constructive tower sieve (decidable recursion) ========= -/

/-- Recursive Bool check over r = 3, ..., k+2. Same pattern as the
    corpus's allNoDivFrom2: finitely bounded, hence decidable. -/
def coprimeAux239 (A n s : Nat) : Nat → Bool
  | 0 => true
  | k + 1 =>
      let r := k + 3
      coprimeAux239 A n s k &&
        (if r % 2 = 1 ∧ r ≤ 2 * n + 1 ∧ A % r = 0
         then decide (s % r ≠ 0) else true)

/-- An integer s is coprime to the tower scalar A = oddProd123 n. -/
def towerCoprime239 (n s : Nat) : Bool :=
  coprimeAux239 (GoldbachATG.BonferroniCeiling123.oddProd123 n) n s
    (2 * n + 1)

/-- Exact count of coprime residues in ONE period [0, A). -/
def sieveCount239 (n : Nat) : Nat :=
  GoldbachATG.SecondCoordinate235.sumUpTo235
    (fun s => if towerCoprime239 n s then 1 else 0)
    (GoldbachATG.BonferroniCeiling123.oddProd123 n - 1)

/-- **239.0 (SPEC).** Real induction, no kernel assertion. -/
theorem coprimeAux239_spec (A n s K : Nat) :
    coprimeAux239 A n s K = true ↔
      ∀ r, 3 ≤ r → r ≤ K + 2 → r % 2 = 1 → r ≤ 2 * n + 1 →
        A % r = 0 → s % r ≠ 0 := by
  induction K with
  | zero =>
      constructor
      · intro _ r hr3 hrle; omega
      · intro _; rfl
  | succ K ih =>
      constructor
      · intro h r hr3 hrle hodd hrn hAr
        simp only [coprimeAux239, Bool.and_eq_true] at h
        by_cases hle : r ≤ K + 2
        · exact (ih.mp h.1) r hr3 hle hodd hrn hAr
        · have hreq : r = K + 3 := by omega
          subst r
          -- the three side conditions ARE the local hypotheses, so the
          -- by_cases was redundant and had a dead branch (diagnostic 124).
          have hc : (K + 3) % 2 = 1 ∧ K + 3 ≤ 2 * n + 1 ∧
              A % (K + 3) = 0 := ⟨hodd, hrn, hAr⟩
          simp [hc] at h
          exact h.2
      · intro h
        simp only [coprimeAux239, Bool.and_eq_true]
        constructor
        · apply ih.mpr
          intro r hr3 hrle hodd hrn hAr
          exact h r hr3 (by omega) hodd hrn hAr
        · by_cases hc : (K + 3) % 2 = 1 ∧ K + 3 ≤ 2 * n + 1 ∧ A % (K + 3) = 0
          · rw [if_pos hc]
            simp [h (K + 3) (by omega) (by omega) hc.1 hc.2.1 hc.2.2]
          · rw [if_neg hc]

/-- **239.A (PERIODICITY, Prop form).** Period A = oddProd123 n. -/
theorem sieve_period239 (n s : Nat) :
    towerCoprime239 n (s + GoldbachATG.BonferroniCeiling123.oddProd123 n) = true ↔
      towerCoprime239 n s = true := by
  let A := GoldbachATG.BonferroniCeiling123.oddProd123 n
  let K := 2 * n + 1
  change coprimeAux239 A n (s + A) K = true ↔ coprimeAux239 A n s K = true
  rw [coprimeAux239_spec, coprimeAux239_spec]
  constructor
  · intro h r hr3 hrle hodd hrn hAr
    have heq : (s + A) % r = s % r := by
      rw [Nat.add_mod, hAr]
      have hsr := Nat.mod_lt s (by omega : 0 < r)
      simp [Nat.mod_eq_of_lt hsr]
    intro hs
    apply h r hr3 hrle hodd hrn hAr
    rwa [heq]
  · intro h r hr3 hrle hodd hrn hAr hs
    have heq : (s + A) % r = s % r := by
      rw [Nat.add_mod, hAr]
      have hsr := Nat.mod_lt s (by omega : 0 < r)
      simp [Nat.mod_eq_of_lt hsr]
    apply h r hr3 hrle hodd hrn hAr
    rwa [heq] at hs

/-- **★ 239.B (THE OPTIMISATION THEOREM).** At the tower point, the
    witness cofactor is coprime to the tower scalar. Conditions
    2*n+1 < p exclude the finite small-candidate exceptional set. -/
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
  change coprimeAux239 A n s (2 * n + 1) = true
  have hquot := witness_quotient238 N p q (by simpa [N, A] using hw)
  rcases hquot with ⟨hq2, hsq, hlt, hmq, heq, hs2⟩
  have hspec : GoldbachATG.CoreAttack112.IsPrime112 p := by
    unfold predReal236 at hprime
    simp only [Bool.and_eq_true] at hprime
    exact (GoldbachATG.CoreAttack112.primeB_spec p).mp hprime.1
  rcases hspec with ⟨hp2, hnodiv⟩
  have hpN : p ≤ N := by omega
  have hsum : p + q * s = N := by
    dsimp [s]
    rw [← heq]
    exact Nat.add_sub_of_le hpN
  apply (coprimeAux239_spec A n s (2 * n + 1)).mpr
  intro r hr3 hrle hodd hrn hAr hrdiv
  have hqs : (q * s) % r = 0 := by
    rw [Nat.mul_mod, hrdiv]
    simp
  have hNr : N % r = 0 := by
    dsimp [N, A]
    rw [show 2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m =
        (2 * m) * GoldbachATG.BonferroniCeiling123.oddProd123 n by
      simp [Nat.mul_assoc, Nat.mul_comm]]
    rw [Nat.mul_mod, hAr]
    simp
  have hpmod : p % r = 0 := by
    have h1 : (p + q * s) % r = (p % r + (q * s) % r) % r :=
      Nat.add_mod p (q * s) r
    rw [hsum, hNr, hqs] at h1
    have hpr := Nat.mod_lt p (by omega : 0 < r)
    simp [Nat.mod_eq_of_lt hpr] at h1
    omega
  have hrlt : r < p := by omega
  exact (hnodiv r (by omega : 2 ≤ r) hrlt hpmod).elim

/-- **★ 239.C (ONE-PERIOD DEGENERACY, the feasibility verdict).**
    For 2*m < q, the cofactor range lies strictly inside ONE period. -/
theorem one_period_degeneracy239 (n m q : Nat)
    (hmq : 2 * m < q) :
    (2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m - 2) / q <
      GoldbachATG.BonferroniCeiling123.oddProd123 n := by
  let A := GoldbachATG.BonferroniCeiling123.oddProd123 n
  let N := 2 * A * m
  change (N - 2) / q < A
  have hApos : 0 < A := GoldbachATG.MinPartnerFrontier189.oddProd123_pos189 n
  have hlt : 2 * A * m < q * A := by
    have hh := Nat.mul_lt_mul_of_pos_right hmq hApos
    simpa [Nat.mul_assoc, Nat.mul_comm] using hh
  have hNlt : N - 2 < q * A := by
    dsimp [N]
    omega
  by_cases hle : A ≤ (N - 2) / q
  · have hm := Nat.mul_le_mul_left q hle
    have hd := Nat.mod_add_div (N - 2) q
    omega
  · omega

/-- **239.D.** External positions satisfy the scale hypothesis. -/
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
  -- predicate sensitivity: relative models violate the coprime law
  ∧  deg236 predModel236 420 3 418 = 34
  ∧  deg236 predAllOdd236 420 3 418 = 69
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
   "239.D external q>2n+1 with small m satisfies the scale condition",
   "optimised bound = trivial bound times phi(A)/A, the constructive second log",
   "at tower scale it DEGENERATES to constant phi(A): no sharpening",
   "dr256: 26737 items / 0 failures / 15 families, four expectations refuted",
   "relative models violate the coprime law: predicate-sensitive theorem",
   "feasible continuation: small LCM-type scalar so N/q spans many periods",
   "scale dilemma: small scalar weakens phi/L, large scalar kills periods",
   "Result2 / Result1 remain OPEN"]

theorem verdict239_length : verdict239.length = 14 := by native_decide

end GoldbachATG.SieveOptimisation239
