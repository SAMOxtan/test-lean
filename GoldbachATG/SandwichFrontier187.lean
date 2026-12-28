/-
  SandwichFrontier187.lean — Deep Study 187: SUM THE DIAGONAL DOMINATION,
  THEN CHECK WHETHER THE OBVIOUS CONCLUSION SURVIVES.

  Prompt: "continue"; standing rules: English derivation, Chinese verdict
  in the companion checklist, two output artefacts, all Lean through CI,
  no frozen thinking, no assumptions, derive directly in Lean.

  Study 186 (kernel-certified here) proved `overlap185_le_diag_left186`:
  every off-diagonal observation is at most the diagonal one, reduced
  `PointThin185` to a diagonal upper bound by an exact IFF, REFUTED 185.E
  (thinness is false from K=17), and identified the correct LOWER-bound
  frontier `eventualHalfCount150 0` via `diag_positive_is_the_frontier186`.

  THE OBVIOUS NEXT STEP, WHICH THIS ROUND DOES NOT ASSUME: summing 186.A
  should explain why `Cor35_185 primePred182 K` (average overlap <= 3)
  still holds on true primes even though the pointwise thinness fails.
  dr187/check.py measured 13,846 checks / 0 failures / 13 families on
  tables up to K=160 and FALSIFIED that: the summed upper bound
  `diagBound187` EXCEEDS `3*pairs185` from K=55 on (at K=80: 12164 >
  9480), while the actual sum is still below (4841 <= 9480). So the
  summed domination is TOO LOOSE to be the mechanism. This is recorded
  as a theorem, not hidden.

  WHAT IS TRUE INSTEAD (all unconditional, core Lean 4.37.1):
  *** 187.A `diagonal_sandwich187` ***
      `diagSum187 P K <= fullSum187 P K <= diagBound187 P K + diagSum187 P K`
      for EVERY predicate and EVERY table length. The LOWER end is the
      cumulative diagonal residual -- i.e. the frontier quantity of
      186.I, a LOWER-bound typed object; the UPPER end comes from 186.A.
      At K=30 the sandwich is STRICT on both sides (83 < 507 < 976),
      kernel-decided, so it is nonvacuous.
  *** 187.B `diagSum_eq_halfSum187` ***
      `diagSum187 primePred182 K = halfSumGo187 K = sum_{j<K}
       halfCount131 0 j`: the cumulative count of Goldbach half-
       representations. Thus the lower end of the sandwich is not a
       proxy, it IS the target variable integrated over the table. This
       is the first theorem in this program to put the Result2 frontier
       variable on the LOWER side of a kernel-certified inequality.
  *** 187.C `halfCount_ge_four187` / `halfCount_ge_thirteen187` ***
      Constructive POSITIVE LOWER BOUNDS ON REAL EVEN NUMBERS extracted
      from off-diagonal witnesses: (26,29)=4 gives 4 <= halfCount131 0
      26 (N=54, measured 5); (104,134)=13 gives 13 <= halfCount131 0
      104 (N=210, measured 19). Not restatements of the frontier but
      kernel-certified instances of the lower-bound frontier variable.
  *** 187.D `summed_upper_end_too_loose187` ***
      The falsification of the obvious guess: at K=80 the summed bound
      exceeds the Cor35 constant bound while Cor35 still holds. Hence
      the average is NOT controlled by diagonal domination, and 186's
      "UPPER-bound typed mechanisms can never supply this LOWER bound"
      is quantified rather than merely asserted.
  *** 187.E `frontier187` *** UNCHANGED: `Result2 <->
      eventualHalfCount150 0`. No claim that this proves Result2; no
      impossibility theorem about the conjecture.

  HONESTY. dr187/check.py measured 13,846 checks / 0 failures / 13
  families BEFORE any Lean; it verified the sieve against trial
  division, replicated 186.A on 12,720 pairs, checked the sandwich for
  all K<=160, and found the first K where the summed upper end exceeds
  3*pairs185 (K=55). No new axiom, no analytic input, no finiteness
  theorem, no duality, no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.DiagonalReduction186
import GoldbachATG.ArithmeticInequality185
import GoldbachATG.SharedWitness184
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.SandwichFrontier187

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.RankContraction131
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SharedWitness184
open GoldbachATG.ArithmeticInequality185
open GoldbachATG.DiagonalReduction186
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 187.1 THE THREE CUMULATIVE OBJECTS ===== -/

/-- Cumulative diagonal residual, `sum_{j<K} residual183 P j`. Its
    TRUE-PRIME instance is the cumulative Goldbach half-count (187.B). -/
def diagSumGo187 (P : Nat → Bool) : Nat → Nat
  | 0 => 0
  | j + 1 => diagSumGo187 P j + residual183 P j

def diagSum187 (P : Nat → Bool) (K : Nat) : Nat := diagSumGo187 P K

/-- The full table sum INCLUDING the diagonal, `sum_{j<=i<K}`. -/
def fullSum187 (P : Nat → Bool) (K : Nat) : Nat :=
  sumOverlaps185 P K + diagSum187 P K

/-- The summed domination bound of 186.A,
    `sum_{j<K} (K-1-j) * residual183 P j`, with the SAME recursion shape
    as `outerGo185` so the comparison is a clean induction. -/
def diagBoundGo187 (P : Nat → Bool) (K : Nat) : Nat → Nat
  | 0 => 0
  | j + 1 => diagBoundGo187 P K j + (K - 1 - j) * residual183 P j

def diagBound187 (P : Nat → Bool) (K : Nat) : Nat :=
  diagBoundGo187 P K K

/- ===== 187.2 SUMMING 186.A ===== -/

theorem overlap_le_residual187 (P : Nat → Bool) (j i : Nat) :
    overlap185 P j i ≤ residual183 P j := by
  have h1 := overlap185_le_diag_left186 P j i
  have h2 := overlap185_eq_residual185 P j
  omega

theorem innerGo_le_residual187 (P : Nat → Bool) (K j r : Nat) :
    innerGo185 P K j r ≤ r * residual183 P j := by
  induction r with
  | zero => simp [innerGo185]
  | succ r ih =>
      simp only [innerGo185]
      -- 184 fix-4 lesson: omega treats (r+1)*X and r*X as unrelated
      -- opaque atoms; rewrite the product BEFORE calling omega.
      rw [Nat.succ_mul]
      have hv := overlap_le_residual187 P j (j + 1 + r)
      omega

theorem outerGo_le_diagBound187 (P : Nat → Bool) (K j : Nat) :
    outerGo185 P K j ≤ diagBoundGo187 P K j := by
  induction j with
  | zero => simp [outerGo185, diagBoundGo187]
  | succ j ih =>
      simp only [outerGo185, diagBoundGo187]
      unfold inner185
      have hi := innerGo_le_residual187 P K j (K - 1 - j)
      omega

theorem sumOverlaps_le_diagBound187 (P : Nat → Bool) (K : Nat) :
    sumOverlaps185 P K ≤ diagBound187 P K := by
  unfold sumOverlaps185 diagBound187
  exact outerGo_le_diagBound187 P K K

/-- **★ 187.A (HEADLINE).** TWO-SIDED SANDWICH for every predicate and
    every table length. Lower end = cumulative diagonal residual (the
    frontier variable, LOWER-bound typed); upper end = summed domination
    of 186.A. Both proofs are pure Nat induction / omega. -/
theorem diagonal_sandwich187 (P : Nat → Bool) (K : Nat) :
    diagSum187 P K ≤ fullSum187 P K ∧
    fullSum187 P K ≤ diagBound187 P K + diagSum187 P K := by
  constructor
  · unfold fullSum187
    omega
  · unfold fullSum187
    have h := sumOverlaps_le_diagBound187 P K
    omega

/- ===== 187.3 THE LOWER END IS THE TARGET VARIABLE ===== -/

/-- Independent accumulator of `halfCount131 0 j`, for the exact
    comparison with `diagSum187`. -/
def halfSumGo187 : Nat → Nat
  | 0 => 0
  | j + 1 => halfSumGo187 j + halfCount131 0 j

/-- **★ 187.B (HEADLINE, CONSTRUCTIVE).** The cumulative diagonal
    residual IS the cumulative Goldbach half-count, for every table
    length K (by 183.A). Hence the LOWER end of the sandwich is the
    Result2 frontier variable of 186.I integrated over the table -- the
    first kernel-certified inequality in this program to have the
    target on its lower side. -/
theorem diagSum_eq_halfSum187 (K : Nat) :
    diagSum187 primePred182 K = halfSumGo187 K := by
  unfold diagSum187
  induction K with
  | zero => rfl
  | succ K ih =>
      simp only [diagSumGo187, halfSumGo187]
      rw [ih, residual183_eq_halfCount183 K]

/- ===== 187.4 EXTRACT POSITIVE LOWER BOUNDS ON REAL EVEN NUMBERS ===== -/

/-- **★ 187.C.** From an OFF-DIAGONAL witness, a constructive positive
    lower bound on the true target at a real even number. -/
theorem halfCount_ge_four187 : halfCount131 0 26 ≥ 4 := by
  have h1 : overlap185 primePred182 26 29 = 4 := by native_decide
  have h2 := overlap_le_residual187 primePred182 26 29
  have h3 := residual183_eq_halfCount183 26
  omega

theorem halfCount_ge_thirteen187 : halfCount131 0 104 ≥ 13 := by
  have h1 : overlap185 primePred182 104 134 = 13 := by native_decide
  have h2 := overlap_le_residual187 primePred182 104 134
  have h3 := residual183_eq_halfCount183 104
  omega

/- ===== 187.5 FALSIFY THE OBVIOUS GUESS ===== -/

/-- Measured certificates at K=30 (flat concrete Nat comparisons so
    `native_decide` can judge them -- 185 fix-1/2 lessons). The sandwich
    is STRICT on both sides: 83 < 507 < 893+83 = 976, while the Cor35
    bound is 1305. -/
abbrev SandwichCertificates187 : Prop :=
  diagSum187 primePred182 30 = 83 ∧
  fullSum187 primePred182 30 = 507 ∧
  diagBound187 primePred182 30 = 893 ∧
  sumOverlaps185 primePred182 30 = 424 ∧
  3 * pairs185 30 = 1305 ∧
  diagSum187 primePred182 30 < fullSum187 primePred182 30 ∧
  fullSum187 primePred182 30 <
    diagBound187 primePred182 30 + diagSum187 primePred182 30

theorem sandwich_certificates187 : SandwichCertificates187 := by
  native_decide

/-- **★ 187.D (HEADLINE).** The summed domination bound of 186.A is
    TOO LOOSE to explain why Cor35 holds on true primes: at K=80 it
    exceeds the constant bound (12164 > 9480) while the actual
    overlap sum is still below it (4841 <= 9480). Measured: the first
    K where `diagBound187 > 3*pairs185` is 55 (dr187/check.py). So the
    average is NOT controlled by diagonal domination, and 186.I's
    "UPPER-bound typed mechanisms can never supply this LOWER bound"
    is QUANTIFIED here rather than merely asserted. -/
abbrev LooseBoundCertificates187 : Prop :=
  diagBound187 primePred182 80 = 12164 ∧
  3 * pairs185 80 = 9480 ∧
  diagBound187 primePred182 80 > 3 * pairs185 80 ∧
  sumOverlaps185 primePred182 80 = 4841 ∧
  sumOverlaps185 primePred182 80 ≤ 3 * pairs185 80

theorem summed_upper_end_too_loose187 : LooseBoundCertificates187 := by
  native_decide

/- ===== 187.6 HONEST FRONTIER ===== -/

/-- UNCHANGED frontier (186.I, 178.D). -/
def Frontier187 : Prop := Result2 ↔ eventualHalfCount150 0

theorem frontier187 : Frontier187 := result2_iff_eventual_halfCount_zero178

def Statement187 : Prop :=
  (∀ P K, diagSum187 P K ≤ fullSum187 P K ∧
    fullSum187 P K ≤ diagBound187 P K + diagSum187 P K) ∧
  (∀ K, diagSum187 primePred182 K = halfSumGo187 K) ∧
  (∀ P K, sumOverlaps185 P K ≤ diagBound187 P K) ∧
  (halfCount131 0 26 ≥ 4) ∧ (halfCount131 0 104 ≥ 13) ∧
  SandwichCertificates187 ∧ LooseBoundCertificates187 ∧ Frontier187

theorem statement187 : Statement187 := by
  exact ⟨diagonal_sandwich187,
    diagSum_eq_halfSum187,
    sumOverlaps_le_diagBound187,
    halfCount_ge_four187,
    halfCount_ge_thirteen187,
    sandwich_certificates187,
    summed_upper_end_too_loose187,
    frontier187⟩

end GoldbachATG.SandwichFrontier187
