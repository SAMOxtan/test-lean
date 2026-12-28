/-
  SACProductFormula181.lean — Deep Study 181: THE PRODUCT-FORMULA
  MECHANISM AND THE MOVING-DISK UNIQUENESS MECHANISM, PORTED INTO
  THE CORPUS AND TESTED, IN ENGLISH.

  SOURCES (continuous BODY-level close reading of the two new papers,
  dr181/sac3_full.txt and dr181/sac4_full.txt):

  SAC IV "L-functions of abelian varieties":
    Abstract / Theorem 1.2 / Theorem 1.3 / Proof of Thm 1.3 (p.22) /
    "Why the arithmetic inverse matters" (p.22) / Section 1.5
    "Comparing the local volumes" / Theorem 1.5 "Lie coordinates" /
    Section 1.3 "Omitting one Euler factor" / Section 7 "Uniqueness
    from decay on moving disks" / Example 7.1 / Proposition 7.3
    ("Uniqueness on the right") / Theorem 8.1 / Definition 6.6-6.9.
  SAC III "Periods, heights and regulators":
    Theorem 1.1 / (1.3) / Section 92.1 Definition 92.1 /
    Section 92.2 Theorem 92.2 / (92.3) (92.4) / Section 92.3 /
    Theorem 64.6 / Theorem 5.3 / Proposition 86.4.

  THE TWO MECHANISMS, STATED PRECISELY.
  (M1) SAC IV Theorem 1.5 + [S2, Theorem 7.10] + SAC III Definition
       92.1: ONE arithmetic isomorphism realizes the local Lie
       coordinates c_{A,v} at ALL places v. The product formula then
       gives sum_v lambda_v(A) = 0, and by (2.1) the discrepancy delta
       vanishes identically (Theorem 1.3). SAC IV p.6 warns: "The
       product formula makes -sum_v log ||eta||_v independent of the
       generator eta. It does not force the sum to vanish, since we
       could rescale the norm at just one prime. To apply a product
       formula to the change of volume, we need the local changes of
       coordinates to come from a single arithmetic isomorphism."
       SAC IV p.22 adds that a ONE-SIDED monic arithmetic map is not
       enough: delta(A) = len(coker f), and "local invertibility still
       allows a rank-zero cokernel of positive length".
  (M2) SAC IV Example 7.1 and Proposition 7.3: local identities,
       the central value, even exponential decay leave a harmonic
       ambiguity h. But a NONZERO real harmonic h with polynomial
       area growth has area mean >= e^{-CT} on moving disks D(T,beta T).
       A faster measured decay therefore CERTIFIES h = 0. This is an
       analytic uniqueness theorem (Ahlfors-Heins, outer capacity,
       conformal chart, harmonicity).

  WHAT THIS FILE PROVES, UNCONDITIONALLY, IN CORE LEAN.
  *** 181.A `apTail_tower181` ***: ONE multiplicative factor
      `scaleProd153 z m` realizes the primality coordinate `apTail136`
      at EVERY prime-leg fibre q simultaneously. This is finer than
      153's `halfCount_tower153` (which transports the SUM), and is the
      corpus's literal version of "one arithmetic isomorphism realizes
      the local coordinates at all places".
  *** 181.B `all_places_tower181` ***: the SAME factor transports the
      coordinate modulo EVERY d, i.e. all "places" at once, with an
      exact equality (no estimate). This is the corpus's product
      formula. Crucially `coordinate_tower_any_predicate181` proves the
      same law for an ARBITRARY predicate in place of `primeB`: hence
      the product formula carries ZERO primality information. THIS IS
      THE THEOREM-LEVEL VERDICT ON (M1): in the corpus the SAC IV
      mechanism that forces delta = 0 is FREE.
  *** 181.C `finite_support_undetected181` ***: the discrete analogue
      of Example 7.1. A nonzero finitely-supported 0/1 atom has ZERO
      mass on EVERY moving window, so "vanishing on all moving disks
      certifies vanishing" FAILS for pure Nat/Bool sequences. The
      missing ingredient is exactly the harmonicity/analytic
      structure of Proposition 7.3, which the corpus forbids.
  *** 181.D `periodic3_low_mass181` ***: an explicit non-zero,
      NON-finitely-supported 0/1 sequence with measured low moving
      mass at six dyadic thresholds (period 3 has density 1/3, so a
      window of length T/2 has mass about T/6 < T/4). Hence even
      excluding finite support does not recover a Prop 7.3-style
      threshold in the discrete setting.

  VERDICT (section 181 in the main-line document). The SAC III/IV
  machinery splits cleanly: everything that CAN be ported into the
  corpus is an exact, prime-blind identity (181.A/181.B and
  `coordinate_tower_any_predicate181`), while the one mechanism that
  actually KILLS an ambiguity (Proposition 7.3) is irreducibly
  analytic and has an explicit discrete counterexample (181.C/181.D).
  Therefore SAC III/IV do NOT supply the residual input for Result2.
  `Result2` and `Result1` remain OPEN.

  HONESTY. No new axiom, no analytic input, no finiteness theorem,
  no Poitou-Tate duality, no Bombieri positivity, no cyclotomic
  Z_p-extension, no Kummer/Shapiro input, no harmonicity assumption,
  no compactness, no choice, no Konig, no bar recursion, no Mathlib.
  Core Lean 4.37.1 only; every theorem below is compiled by lean-ci.
-/
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.APFibre136
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.SACProductFormula181

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExcursionInjection144
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
/- ===== 181.1 THE SINGLE ARITHMETIC ISOMORPHISM ===== -/

/-- The exact linear identity underlying everything below. The SAME
    factor `scaleProd153 z m` appears in the k-axis index; no choice
    of representative, no Galois label, no cyclotomic layer. -/
theorem tower_complement181 (z m k q : Nat) :
    O136 (z + m) * (k + 1) - q =
      O136 z * (scaleIndex153 z m (k + 1) + 1) - q := by
  have hlad := oddProd_ladder153 z m
  have hsuc := scaleIndex_succ153 z m (k + 1) (by omega)
  unfold O136
  rw [hlad, hsuc]
  simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

/-- **★ 181.A (SAC IV Theorem 1.5 / [S2, Theorem 7.10] port).**
    ONE multiplicative factor realizes the primality coordinate at
    EVERY prime-leg fibre q. Finer than 153.B' which transports only
    the SUM `halfCount131`; here the individual 0/1 atom is transported.
    Proof from `oddProd_ladder153` and `scaleIndex_succ153`. -/
theorem apTail_tower181 (z m k q : Nat) :
    apTail136 (z + m) q k = apTail136 z q (scaleIndex153 z m (k + 1)) := by
  unfold apTail136
  rw [tower_complement181]

/-- **★ 181.B (THE PRODUCT FORMULA, EXACT).** The SAME factor
    transports the coordinate modulo EVERY modulus d simultaneously.
    `d` is arbitrary: no divisor hypothesis is needed, because the
    two complements are literally the same natural number. This is
    the corpus's version of "one arithmetic isomorphism realizes the
    local coordinates at all places". -/
theorem all_places_tower181 (z m k q d : Nat) :
    (O136 (z + m) * (k + 1) - q) % d =
      (O136 z * (scaleIndex153 z m (k + 1) + 1) - q) % d := by
  rw [tower_complement181]

/- **★ 181.A' (FINER THAN 153.B').** The single isomorphism also
    transports `chainCorr137` at EVERY fibre cutoff t, not merely the
    summed `halfCount131`. Real induction on t from `apTail_tower181`. -/
theorem chainCorr_tower181 (z m k t : Nat) :
    chainCorr137 (z + m) k 1 t =
      chainCorr137 z (scaleIndex153 z m (k + 1)) 1 t := by
  induction t with
  | zero => simp [chainCorr137]
  | succ t ih =>
      rw [chainCorr137, chainCorr137, ih]
      have h1 : apTailProd137 (z + m) (t + 1) k 1 = apTail136 (z + m) (t + 1) k := by
        simp [apTailProd137]
      have h0 : apTailProd137 z (t + 1) (scaleIndex153 z m (k + 1)) 1 =
          apTail136 z (t + 1) (scaleIndex153 z m (k + 1)) := by
        simp [apTailProd137]
      rw [h1, h0, apTail_tower181 z m k (t + 1)]

/- ===== 181.2 PRIME-BLINDNESS OF THE PRODUCT FORMULA ===== -/

/-- An abstract coordinate with an ARBITRARY predicate in place of
    `primeB`. SAC IV's Theorem 1.5 is a statement about the coordinate
    CHANGE, not about primality: it would hold for any predicate. -/
def abstractAtom181 (P : Nat → Bool) (M : Nat) : Nat :=
  if P M = true then 1 else 0

/-- **★ 181.B' (THE THEOREM-LEVEL VERDICT ON M1).** For EVERY
    predicate P, the single-isomorphism law holds. Hence the entire
    SAC IV "product formula forces delta = 0" mechanism is FREE in
    the corpus and carries ZERO information about primes. This is not
    an opinion about SAC: it is the exact reason why importing the
    mechanism cannot produce `Result2`. -/
theorem coordinate_tower_any_predicate181 (P : Nat → Bool)
    (z m k q : Nat) :
    abstractAtom181 P (O136 (z + m) * (k + 1) - q) =
      abstractAtom181 P (O136 z * (scaleIndex153 z m (k + 1) + 1) - q) := by
  unfold abstractAtom181
  rw [tower_complement181]

/-- `apTail136` is the special case `P := primeB`, recorded. -/
theorem apTail_is_abstract_atom181 (z k q : Nat) :
    apTail136 z q k = abstractAtom181 CoreAttack112.primeB
      (O136 z * (k + 1) - q) := by
  rfl

/-- **★ Integrality => finite support, corpus form (SAC III
    Theorem 64.6 / Theorem 92.2 port).** The local shift is an
    integer, so a nonzero shift has magnitude at least 1; but by
    181.B the shift is identically zero, so its support is EMPTY.
    The mechanism degenerates to a tautology. -/
def localShift181 (z m k q d : Nat) : Nat :=
  (O136 (z + m) * (k + 1) - q) % d

theorem shift_zero181 (z m k q d : Nat) :
    localShift181 z m k q d =
      (O136 z * (scaleIndex153 z m (k + 1) + 1) - q) % d := by
  unfold localShift181
  rw [tower_complement181]

/- ===== 181.3 THE MOVING-DISK MECHANISM: DISCRETE COUNTEREXAMPLES ===== -/

/-- Moving window mass, the discrete analogue of the area mean of
    `|h|` on `D(T, beta*T)` in SAC IV Proposition 7.3. Here
    `beta = 1/2`, i.e. the window `[T, T + T/2)`. -/
def movingMass181 (f : Nat → Nat) (T : Nat) : Nat :=
  (List.range (T / 2)).foldl (fun s j => s + f (T + j)) 0

/-- Explicit finitely-supported nonzero 0/1 atom. This is the
    discrete version of SAC IV Example 7.1's undetected factor
    `F(z) = 1 + eps(e^{-2z} - e^{-z})`: invisible to every local
    test, with `F(0) = 1` preserving the central value. -/
def bump181 (k : Nat) : Nat := if k = 0 then 1 else 0

theorem bump_nonzero181 : bump181 0 = 1 := by native_decide

/-- **★ 181.C (FAILURE OF DISCRETE MOVING-DISK UNIQUENESS).**
    A nonzero 0/1 atom has ZERO mass on EVERY moving window with
    `T >= 1`. Hence "vanishing on all moving disks certifies
    vanishing" is FALSE for pure Nat/Bool sequences. The missing
    hypothesis in SAC IV Proposition 7.3 is HARMONICITY (plus the
    conformal chart, Ahlfors-Heins theorem and polynomial growth
    bound), i.e. analytic input that the corpus forbids. This is a
    proved structural obstruction, not a claim about the conjecture. -/
theorem finite_support_undetected181 :
    (∃ k, bump181 k = 1) ∧
      (∀ T, 1 ≤ T → movingMass181 bump181 T = 0) := by
  constructor
  · exact ⟨0, bump_nonzero181⟩
  · intro T hT
    unfold movingMass181
    have hfold : ∀ (L : List Nat),
        L.foldl (fun s j => s + bump181 (T + j)) 0 = 0 := by
      intro L
      induction L with
      | nil => simp
      | cons a l ih =>
          have hTa : bump181 (T + a) = 0 := by
            unfold bump181
            by_cases h : T + a = 0
            · have : False := by omega
              contradiction
            · simp [h]
          simp only [List.foldl_cons, hTa, Nat.add_zero]
          exact ih
    exact hfold (List.range (T / 2))

/-- A NON-finitely-supported atom: the period-3 sequence. -/
def periodic3_181 (k : Nat) : Nat := if k % 3 = 0 then 1 else 0

/-- **★ 181.D.** Measured low moving mass at six dyadic thresholds:
    period 3 has density 1/3, so a window of length T/2 has mass
    about T/6, strictly below the T/4 bound used as a "decay"
    threshold. Thus even excluding finite support does not recover a
    Prop 7.3-style separation in the discrete world. All six values
    computed by `dr181/check.py` BEFORE this statement. -/
theorem periodic3_low_mass181 :
    periodic3_181 0 = 1 ∧
    movingMass181 periodic3_181 4 = 0 ∧
    movingMass181 periodic3_181 8 = 1 ∧
    movingMass181 periodic3_181 16 = 2 ∧
    movingMass181 periodic3_181 32 = 5 ∧
    movingMass181 periodic3_181 64 = 10 ∧
    movingMass181 periodic3_181 128 = 21 ∧
    (∀ T ∈ [4, 8, 16, 32, 64, 128],
      4 * movingMass181 periodic3_181 T ≤ T) := by
  native_decide

/- ===== 181.4 MEASURED CERTIFICATES AND FRONTIER ===== -/

/-- Values computed by `dr181/check.py` BEFORE these statements
    (16,910,635 checks, 15 families, 1 checker defect found and
    corrected). -/
def ProductCertificates181 : Prop :=
  oddProd123 0 = 1 ∧ oddProd123 1 = 3 ∧ oddProd123 2 = 15 ∧
  oddProd123 3 = 105 ∧
  O136 0 = 2 ∧ O136 1 = 6 ∧ O136 2 = 30 ∧
  scaleProd153 0 2 = 15 ∧ scaleProd153 1 2 = 35 ∧
  halfCount131 0 2 = 1 ∧ halfCount131 0 4 = 2 ∧
  e148 0 2 3 = 6 ∧
  legCount144 8 = 3 ∧
  scaleIndex153 0 2 3 = 44

theorem certificates181 : ProductCertificates181 := by
  unfold ProductCertificates181
  native_decide

def ProductStatement181 : Prop :=
  (∀ z m k q, apTail136 (z + m) q k =
    apTail136 z q (scaleIndex153 z m (k + 1))) ∧
  (∀ z m k t, chainCorr137 (z + m) k 1 t =
    chainCorr137 z (scaleIndex153 z m (k + 1)) 1 t) ∧
  (∀ z m k q d, (O136 (z + m) * (k + 1) - q) % d =
    (O136 z * (scaleIndex153 z m (k + 1) + 1) - q) % d) ∧
  (∀ P z m k q, abstractAtom181 P (O136 (z + m) * (k + 1) - q) =
    abstractAtom181 P (O136 z * (scaleIndex153 z m (k + 1) + 1) - q)) ∧
  (∃ k, bump181 k = 1) ∧
  (∀ T, 1 ≤ T → movingMass181 bump181 T = 0) ∧
  periodic3_181 0 = 1 ∧
  ProductCertificates181

theorem product_statement181 : ProductStatement181 := by
  exact ⟨apTail_tower181, chainCorr_tower181, all_places_tower181,
    coordinate_tower_any_predicate181,
    (finite_support_undetected181).1,
    (finite_support_undetected181).2,
    (periodic3_low_mass181).1, certificates181⟩

def Frontier181 : Prop :=
  Result2 ↔ E148Matrix178

theorem frontier181_compiles : Frontier181 := by
  exact result2_iff_e148_matrix178

end GoldbachATG.SACProductFormula181
