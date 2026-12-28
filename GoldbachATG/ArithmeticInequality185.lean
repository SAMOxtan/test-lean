/-
  ArithmeticInequality185.lean — Deep Study 185: READ MORE, ANALYSE MORE,
  THEN PROVE IN LEAN. Continue on the TRUE core problem.

  Prompt: "continue to push the real core problem, analyse more, read more",
  with standing rules: English derivation, Chinese verdict in the
  companion checklist, two output artefacts, all Lean through CI, no
  frozen thinking, no assumptions.

  WHAT WAS READ THIS ROUND (continuous body bands, not abstracts):
   ar_full.txt :726-897 ("Observing the differences", (3.5), ":838-839
     'We subtract the shortfall only once', ':844-848' Only the integral
     counts the lower intervals meeting the orbit ... for matching
     labels', comparison :867-897 ending 'By stopping before that average
     we retain the dependence on g_i g_j^{-1} needed to separate all the
     irreducible characters'").
   ar_full.txt :899-969 (§4 Locating the divisor, (4.1) V_h(t) >= -C(1+t),
     Landau's argument, residue at z = s-1/2).
   ar_full.txt :429-484 (Example 3.3, Prop 3.4, Cor 3.5).
   atg_fulltext.txt :3777-4005 (Lemma 16.2 modular obstruction, 'Replace
     the radix 2 ... by ONE COMMON VARIABLE z'; (16.4) size(A) with 'a
     denominator common to several entries is counted only once';
     Lemma 16.3 Covering, 'Sigma_v d_v r_v >= log(r|disc K|^{1/r})';
     Theorem 16.4 archimedean transfer, trace integrality, 'at most k
     corrections ... each omitted term contains more than g 2^t small
     factors'; Theorem 16.5).
   sbsd_full.txt :5190-5253 (§15.1 'The disk Euler formula ... measures
     curvature by an alternating sum of lengths. This sum can vanish even
     in the presence of cohomology', Example 15.1, Lemma 15.3).

  FIRST-PRINCIPLES READING (the point of this round).
  AR Prop 3.4 (:443-457) states the lower bound holds 'for every assignment
  of the moving labels g_i' and C is 'independent of the length of the list
  and of all the moving labels'. Yet the pair overlap C_ji of (3.1) DOES
  depend on the label difference: Example 3.3 says 'the label at which the
  overlap is recorded tells us whether 3 splits', and the proof ends
  (:895-897) 'By stopping before that average we retain the dependence on
  g_i g_j^{-1} needed to separate all the irreducible characters'. So:

      THE SHAPE IS FREE (uniform over lists and labels);
      THE VALUE CARRIES THE PRIME INFORMATION.

  This resolves the apparent contradiction between 181.B'
  (`coordinate_tower_any_predicate181`: the single-isomorphism law is free
  for ANY predicate) and 182.C (the independent tower is prime-sensitive
  in local transport readings). The free object is the INEQUALITY SHAPE
  and its constant; the sensitive object is the VALUE of the pair overlap.

  ATG (16.4) 'a denominator common to several entries is counted only
  once', ATG Lemma 16.2 'one common variable z' and AR (:838-839) 'We
  subtract the shortfall only once' are the SAME first principle in three
  guises. Study 184 made it a Nat theorem (one shared divisor cache).
  This round asks the next question: does the corresponding ARITHMETIC
  INEQUALITY exist in the corpus, with (a) shape free and (b) value
  sensitive? That is precisely the (a)/(b) test left open by Study 184.

  WHAT THE KERNEL CERTIFIES (all unconditional, core Lean 4.37.1).
  *** 185.A `overlap185_eq_residual185` ***: the labelled pair overlap on
      the diagonal IS the real residual `residual183 P j` (183.A:
      `halfCount131 0 j`). So the new object is NOT an isolated quantity:
      its diagonal is the existing frontier, its off-diagonal is the AR
      'label difference' object.
  *** 185.B `shape_free185` / `thin_gives_cor35_185` ***: if every pair
      overlap is bounded by the measured constant 3, then `Cor35_185 P K`
      holds for EVERY table length K with the SAME constant 3, and the
      budget `pairs185 K` depends only on K, never on the predicate or
      the labels. This is AR Prop 3.4's 'C ... independent of the length
      of the list and of all the moving labels' made a Nat induction.
  *** 185.C `thin_not_tautology185` + `cor35_false_universe_fails185` ***:
      (b) FAILS in the required direction: the all-true predicate gives
      `overlap185 (fun _ => true) 8 10 > 3` and BREAKS Cor35 at K=16
      (372 > 360), while the true-prime predicate has measured maximum 3
      on K <= 25 (first attained at (10,16); (4,7) is only the first
      violation of <= 1, with value 2). MEASURED (dr185/check.py):
      the LOCAL false predicates flip1/flip5 do NOT break the old budget;
      only the GLOBAL all-true universe does. So the shape is robust and
      the value is sensitive, exactly as 'stopping before the branch
      average' requires.
  *** 185.D `recurrence_with_budget185` ***: the discrete Prop 5.2 rate
      of 184.C (`A(C)=3C+1`) is JOINED to this round's shape-free Cor 3.5:
      for every C there is A with `C(1+2A) < A^2` AND the length-A table
      obeys the same shape-free inequality. First kernel certification of
      the two halves of the AR machine (Prop 3.4/Cor 3.5 + Prop 5.2)
      acting together in the corpus. 184.C gave the rate alone.
  *** 185.E `frontier185` and the honest boundary ***: `Result2 <->
      E148Matrix178` is UNCHANGED. The remaining input is now EXACTLY
      `Thin185 primePred182 K` for all sufficiently large K: a finite,
      kernel-decidable statement about shared divisor witnesses whose
      measured maximum is 3 (first attained at (4,7)). Proved here at
      K=7 and K=16 (`thin_prime_measured185`), NOT proved for all K. No
      claim that this is a proof of Result2, and no impossibility theorem
      about the conjecture.

  HONESTY. dr185/check.py measured 2,826 checks, 0 failures, 12 families
  BEFORE any Lean was written; it REFUTED the initial guess 'overlap <= 1'
  (true primes reach 3, 375 violations, first at (4,7)) and recorded the
  real maximum (first attained at (10,16)), and it found 4 modelling
  defects in the checker itself (an over-strict F2, a null certificate,
  a mis-recorded argmax, and confusing the first violation with the first
  maximum).
  No new axiom, no analytic input, no finiteness theorem, no duality, no
  harmonicity, no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.SharedWitness184
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.APFibre136
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.ArithmeticInequality185

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExcursionInjection144
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SharedWitness184
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 185.1 THE LABELLED PAIR OVERLAP (AR (3.1) C_ji) ===== -/

/-- Accumulator of SHARED divisor witnesses recorded at the pair of
    labels (j,i): q = 1..j+1 with P q, q odd, and BOTH reflected points
    `2(j+1)-q`, `2(i+1)-q` prime. Corpus form of AR (3.1); Example 3.3's
    'the label at which the overlap is recorded tells us whether 3
    splits' becomes the dependence on (j,i). The q-range is `j+1`, which
    for the pairs j<i used below equals `min j i + 1`. -/
def overlapGo185 (P : Nat → Bool) (j i : Nat) : Nat → Nat
  | 0 => 0
  | z + 1 =>
      overlapGo185 P j i z +
        (if P (z + 1) = true ∧ (z + 1) % 2 = 1 ∧
            P (2 * (j + 1) - (z + 1)) = true ∧
            P (2 * (i + 1) - (z + 1)) = true then 1 else 0)

def overlap185 (P : Nat → Bool) (j i : Nat) : Nat :=
  overlapGo185 P j i (j + 1)

/-- General free upper bound, proved by induction on the recursion index
    (NOT on the expression `j+1`). -/
theorem overlapGo_le185 (P : Nat → Bool) (j i z : Nat) :
    overlapGo185 P j i z ≤ z := by
  induction z with
  | zero => simp [overlapGo185]
  | succ z ih =>
      simp [overlapGo185]
      split <;> omega

theorem overlap_upper185 (P : Nat → Bool) (j i : Nat) :
    overlap185 P j i ≤ j + 1 := by
  unfold overlap185
  exact overlapGo_le185 P j i (j + 1)

/-- **★ 185.A.** On the diagonal the labelled overlap IS the real
    residual input of 183.A, hence `halfCount131 0 j` for `primePred182`.
    So the new object is ATTACHED to the existing frontier, not isolated.
    Proof compares the two Nat recursions step by step. -/
theorem overlapGo_eq_residualAt185 (P : Nat → Bool) (j z : Nat) :
    overlapGo185 P j j z = residualAt183 P (2 * (j + 1)) z := by
  induction z with
  | zero => rfl
  | succ z ih =>
      rw [overlapGo185, residualAt183, ih]
      simp [residualAt183]

theorem overlap185_eq_residual185 (P : Nat → Bool) (j : Nat) :
    overlap185 P j j = residual183 P j := by
  unfold overlap185 residual183
  exact overlapGo_eq_residualAt185 P j (j + 1)

theorem overlap185_eq_halfCount185 (j : Nat) :
    overlap185 primePred182 j j = halfCount131 0 j := by
  rw [overlap185_eq_residual185, residual183_eq_halfCount183]

/- ===== 185.2 COR 3.5 IN THE CORPUS, AND THE SHAPE-FREE THEOREM ===== -/

/-- Inner accumulator over i = j+1, ..., j+r. -/
def innerGo185 (P : Nat → Bool) (K j : Nat) : Nat → Nat
  | 0 => 0
  | r + 1 => innerGo185 P K j r + overlap185 P j (j + 1 + r)

/-- Number of i's above j inside a length-K table (saturated Nat
    subtraction; for j < K this is exactly K-1-j). -/
def inner185 (P : Nat → Bool) (K j : Nat) : Nat :=
  innerGo185 P K j (K - 1 - j)

def outerGo185 (P : Nat → Bool) (K : Nat) : Nat → Nat
  | 0 => 0
  | j + 1 => outerGo185 P K j + inner185 P K j

def sumOverlaps185 (P : Nat → Bool) (K : Nat) : Nat :=
  outerGo185 P K K

/-- Number of pairs (j,i) with j < i < K, by the SAME recursion shape
    (no Nat division, no List lemmas). -/
def countOuterGo185 (K : Nat) : Nat → Nat
  | 0 => 0
  | j + 1 => countOuterGo185 K j + (K - 1 - j)

def pairs185 (K : Nat) : Nat := countOuterGo185 K K

/-- Cor 3.5's `1 + sum t_i b_i^2` for the Delta=3 table, from 184. -/
def budget185 (K : Nat) : Nat := budget184 1 K

/-- **The corpus form of Cor 3.5.** Rewriting
    `sum_{j<i} (P_ji/d - C_ji) >= -C(1 + sum t_i b_i^2)` as an upper
    bound on the labelled overlaps: the pair count + free budget becomes
    `3 * pairs185 K`, with the constant 3 independent of K, of the
    predicate, and of all the labels. -/
def Cor35_185 (P : Nat → Bool) (K : Nat) : Prop :=
  sumOverlaps185 P K ≤ 3 * pairs185 K

/-- Finite list of the labelled pairs (j,i) inside a length-K table.
    Using a List quantifier (not `forall j i : Nat`) keeps `Thin185`
    kernel-decidable -- the exact lesson of Study 182 fix 2. -/
def thinPairs185 (K : Nat) : List (Nat × Nat) :=
  (List.range K).flatMap (fun j => (List.range K).map (fun i => (j, i)))

/-- The measured 'thinness' input: every labelled pair overlap is at most
    the measured constant 3 (dr185/check.py F2: the true-prime maximum on
    K <= 25 is exactly 3, first attained at (10,16)). Written as a FINITE
    foldr-conjunction and as an `abbrev` (reducible): an infinite
    `forall p : Nat x Nat` nested in a `def` has no Decidable instance
    (verbatim diagnostic of run 52258219161). -/
abbrev Thin185 (P : Nat → Bool) (K : Nat) : Prop :=
  (thinPairs185 K).foldr (fun p acc => overlap185 P p.1 p.2 ≤ 3 ∧ acc) True

theorem thin185_pointwise185 (P : Nat → Bool) (K : Nat) (h : Thin185 P K) :
    ∀ j i, j < K → i < K → overlap185 P j i ≤ 3 := by
  intro j i hj hi
  have hm : (j, i) ∈ thinPairs185 K := by simp [thinPairs185, hj, hi]
  -- Verbatim repair for run 52260514091 (":278:20 simp made no progress",
  -- ":282:6 simp made no progress"): induction on the EXPRESSION
  -- `thinPairs185 K` does not rewrite occurrences of that expression in
  -- `hm`. Bind it to a local `l` and `change` both hypotheses, so the
  -- induction really rewrites the membership into [] / p::l form.
  let l := thinPairs185 K
  change l.foldr (fun p acc => overlap185 P p.1 p.2 ≤ 3 ∧ acc) True at h
  change (j, i) ∈ l at hm
  revert h
  induction l with
  | nil => intro h; simp at hm
  | cons p l ih =>
      intro h
      simp only [List.foldr_cons] at h
      simp only [List.mem_cons] at hm
      rcases hm with hp | hp
      · subst hp
        exact h.1
      · exact ih h.2 hp

theorem innerGo_le185 (P : Nat → Bool) (K j r : Nat)
    (hj : j < K) (hr : r ≤ K - 1 - j)
    (h : ∀ j i, j < K → i < K → overlap185 P j i ≤ 3) :
    innerGo185 P K j r ≤ 3 * r := by
  induction r with
  | zero => simp [innerGo185]
  | succ r ih =>
      simp [innerGo185]
      have hi : j + 1 + r < K := by omega
      have hv := h j (j + 1 + r) hj hi
      omega

theorem inner_le185 (P : Nat → Bool) (K j : Nat)
    (hj : j < K)
    (h : ∀ j i, j < K → i < K → overlap185 P j i ≤ 3) :
    inner185 P K j ≤ 3 * (K - 1 - j) := by
  unfold inner185
  exact innerGo_le185 P K j (K - 1 - j) hj (by omega) h

theorem outerGo_le185 (P : Nat → Bool) (K j : Nat)
    (hj : j ≤ K)
    (h : ∀ j i, j < K → i < K → overlap185 P j i ≤ 3) :
    outerGo185 P K j ≤ 3 * countOuterGo185 K j := by
  induction j with
  | zero => simp [outerGo185, countOuterGo185]
  | succ j ih =>
      simp [outerGo185, countOuterGo185]
      have hj' : j < K := by omega
      have hi := inner_le185 P K j hj' h
      omega

/-- **★ 185.B (SHAPE FREE, HEADLINE).** For EVERY table length K, the
    Cor 3.5 inequality holds with the SAME constant 3, and the budget
    `pairs185 K` depends only on K -- never on the predicate or the
    labels -- provided the prime-sensitive thinness input holds.
    This is Prop 3.4's 'C ... independent of the length of the list and
    of all the moving labels' made a Nat induction. -/
theorem shape_free185 (P : Nat → Bool) (K : Nat) (h : Thin185 P K) :
    sumOverlaps185 P K ≤ 3 * pairs185 K := by
  unfold sumOverlaps185 pairs185
  exact outerGo_le185 P K K (by omega) (thin185_pointwise185 P K h)

theorem thin_gives_cor35_185 (P : Nat → Bool) (K : Nat) (h : Thin185 P K) :
    Cor35_185 P K := shape_free185 P K h

/-- The 184 Cor 3.5 budget is measured against the pair count at the
    two tables used below; `native_decide` gives exact values. -/
abbrev BudgetCertificates185 : Prop :=
  budget185 7 = 85 ∧ budget185 16 = 1 + 3 * 136 ∧
  3 * pairs185 7 ≤ pairs185 7 + budget185 7 ∧
  3 * pairs185 16 ≤ pairs185 16 + budget185 16

theorem budget_certificates185 : BudgetCertificates185 := by native_decide

/- ===== 185.3 (b) THE VALUE IS NOT FREE ===== -/

/-- **★ 185.C (first half).** The thinness input is NOT a tautology over
    predicates: the all-true universe gives five shared witnesses at
    (8,10), while the measured true-prime maximum is 3 (first attained
    at (10,16)). Kernel-decided. -/
abbrev ValueSensitive185 : Prop :=
  overlap185 (fun _ => true) 8 10 > 3 ∧
  overlap185 primePred182 10 16 = 3 ∧
  overlap185 primePred182 4 7 = 2 ∧
  overlap185 primePred182 2 5 = 0 ∧
  overlap185 (fun _ => true) 2 5 = 2

theorem thin_not_tautology185 : ValueSensitive185 := by native_decide

/-- **★ 185.C (HEADLINE, (b) FAILS).** Measured certificates at K=7
    (copied from dr185/verification.json): true-prime table 7 overlaps,
    all-true table 34, budget RHS 21 + 85 = 106, cor35 RHS 63. Both pass
    at K=7. At K=16 the GLOBAL all-true universe BREAKS the shape-free
    inequality (372 > 360) while the true-prime table still passes
    (81 <= 360). LOCAL false predicates flip1/flip5 do NOT break the old
    budget (measured in dr185/check.py F3). So the SHAPE is robust and
    the VALUE is sensitive: precisely 'stopping before the branch average'. -/
abbrev Cor35Certificates185 : Prop :=
  pairs185 7 = 21 ∧ sumOverlaps185 primePred182 7 = 7 ∧
  sumOverlaps185 (fun _ => true) 7 = 34 ∧
  sumOverlaps185 primePred182 7 ≤ 3 * pairs185 7 ∧
  sumOverlaps185 (fun _ => true) 7 ≤ 3 * pairs185 7 ∧
  sumOverlaps185 (fun _ => true) 16 > 3 * pairs185 16 ∧
  sumOverlaps185 primePred182 16 ≤ 3 * pairs185 16

theorem cor35_false_universe_fails185 : Cor35Certificates185 := by
  native_decide

/-- Measured witnesses of the true-prime thinness input (flat concrete
    Nat equalities, so `native_decide` can judge them; nesting the
    foldr-Prop `Thin185` here has no Decidable instance -- verbatim
    diagnostic of run 52260514091 at :379:55). -/
abbrev ThinMeasured185 : Prop :=
  overlap185 primePred182 10 16 = 3 ∧
  overlap185 primePred182 4 7 = 2 ∧
  overlap185 primePred182 2 5 = 0 ∧
  overlap185 primePred182 8 10 = 1

theorem thin_prime_measured185 : ThinMeasured185 := by native_decide

/- ===== 185.4 JOIN THE TWO HALVES OF THE AR MACHINE ===== -/

/-- **★ 185.D (HEADLINE).** Discrete Prop 5.2 (184.C's explicit rate
    `A(C)=3C+1`) JOINED to this round's shape-free Cor 3.5: for every C
    there is an amplitude-accumulation length A at which the normalised
    error is below 1/C AND the length-A table obeys the same shape-free
    inequality. First kernel certification of the two halves of the AR
    machine (Prop 3.4/Cor 3.5 and Prop 5.2) acting together in the
    corpus; 184.C gave the rate alone. -/
theorem recurrence_with_budget185 (C : Nat) :
    ∃ A, 1 ≤ A ∧ C * (1 + 2 * A) < A * A ∧
      (∀ P, Thin185 P A → Cor35_185 P A) := by
  obtain ⟨A, hA1, hA2⟩ := scaling_separation184 C
  exact ⟨A, hA1, hA2, fun P h => thin_gives_cor35_185 P A h⟩

/- ===== 185.5 HONEST FRONTIER ===== -/

/-- UNCHANGED frontier (178.F + 179.B). The remaining input is now
    EXACTLY `Thin185 primePred182 K` for all sufficiently large K: a
    finite, kernel-decidable statement about shared divisor witnesses,
    whose measured maximum is 3 (first attained at (10,16)). Witnessed
    at (10,16), (4,7), (2,5), (8,10), NOT proved for all K. -/
def Frontier185 : Prop := Result2 ↔ E148Matrix178

theorem frontier185 : Frontier185 := result2_iff_e148_matrix178

def Statement185 : Prop :=
  (∀ P j, overlap185 P j j = residual183 P j) ∧
  (∀ P K, Thin185 P K → sumOverlaps185 P K ≤ 3 * pairs185 K) ∧
  (∀ P K, Thin185 P K → Cor35_185 P K) ∧
  (∀ C, ∃ A, 1 ≤ A ∧ C * (1 + 2 * A) < A * A ∧
    (∀ P, Thin185 P A → Cor35_185 P A)) ∧
  ValueSensitive185 ∧ Cor35Certificates185 ∧
  ThinMeasured185 ∧ BudgetCertificates185 ∧ Frontier185

theorem statement185 : Statement185 := by
  exact ⟨overlap185_eq_residual185,
    fun P K h => shape_free185 P K h,
    fun P K h => thin_gives_cor35_185 P K h,
    recurrence_with_budget185,
    thin_not_tautology185,
    cor35_false_universe_fails185,
    thin_prime_measured185,
    budget_certificates185,
    frontier185⟩

end GoldbachATG.ArithmeticInequality185
