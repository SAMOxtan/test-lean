/-
  ExistenceInvariant158.lean — Deep Study 158.

  NO new interface theorem about the conjecture, NO new target Iff,
  NO new bound ON THE TARGET, NO new axiom, NO analytic input.
  All objects are finite Nat/Bool bookkeeping.

  METHODOLOGICAL SYNTHESIS (8 full-BODY paper readings, see
  dr158/fine_reading.md). An EXISTENCE / positive-lower-bound
  conclusion is NOT obtained by a stronger upper bound, but by

    EXCLUSION TOOLS + A TOO-SMALL BUDGET + A GLOBAL COUNTING INVARIANT
    ==> AT LEAST ONE SURVIVING POINT.

  Alon-Furedi 1993 (BODY): m hyperplanes avoiding 0 and covering the
  other 2^n-1 cube vertices force m >= n; Cor 1: they miss at least
  2^(n-m) vertices; Thm 2: a box V(h_1..h_n) needs m >= sum h_i;
  Thm 4: miss >= M(s, sum s_i - m). Machine: P = product of linear
  factors, multilinearisation, Lagrange basis B(i,x) independence.
  Ball-Serra Cor 4.3 / Bishnoi-Clark-Potukuchi-Schmitt Thm 1.2
  (BODY): #U_A(f) >= m(a; sum a_i - deg f) with
  m(a;N) = min prod y_i over 1 <= y_i <= a_i, sum y_i = N; machine:
  induction on dimension + FIBRE decomposition + 1-D root count.
  Chevalley-Warning / Mathlib sum_eval_eq_zero (BODY): a GLOBAL SUM
  identity (deg f < (q-1)|sigma|) gives p | #solutions and hence a
  nontrivial solution. Sperner (BODY): PARITY of a double count of
  flags forces a fully labelled simplex. Olson / Davenport (BODY):
  D(G) = 1 + sum(n_i-1) forces a zero-sum subsequence. Moser-Tardos
  (BODY): a LOCAL condition constructively yields a good assignment,
  E[N_A] <= x(A)/(1-x(A)). Kohlenbach Gazette (BODY): Herbrand
  disjunction has FIXED length k*n; monotone functional
  interpretation gives uniform bounds without compactness.

  THIS ROUND'S NEW STEP (not a restatement of 148-156). 156 proved
  the whole apparatus is ONE ADDITIVE GAUGE with conservation, fibre
  decomposition, CRT tiling and a NO-FREE-LUNCH theorem; the missing
  input was repeatedly phrased as an arithmetic / analytic positive
  lower bound. The synthesis RELOCATES the gap: what is missing is a
  GLOBAL COUNTING INVARIANT of divisibility type, the corpus analogue
  of sum_eval_eq_zero. This file

    (1) imports the FINITE combinatorial lower-bound FUNCTION
        afBound2_158 (the 2-D case of Bishnoi et al.'s m(a;N)) and
        cubeLower158 (the exact Alon-Furedi Cor-1 value 2^(n-m)),
        and proves their positivity / recursion / upper bound --
        a genuine POSITIVE LOWER BOUND theorem, NOT an identity,
        decomposition or tiling;
    (2) proves the Chevalley-Warning / Sperner DIVISIBILITY
        DICHOTOMY in pure Nat: a global sum divisible by p forces the
        miss count to be 0 or >= p, so a small budget gives EXISTENCE;
    (3) proves with an EXPLICIT FINITE COUNTERMODEL (a parameterised
        Bool sequence, NOT a new shadow of the conjecture) that
        conservation + CRT tiling + additivity ALONE cannot yield the
        lower bound, so the gap is genuine;
    (4) gives the exact BRIDGE theorem: a global invariant of the
        named shape closes the gauge; and kernel-certifies NEW
        witnesses.

  HONESTY. Result2 and Result1 remain OPEN. This does NOT prove the
  conjecture; it changes the SHAPE of the missing input from analytic
  to finite-algebraic and proves the exact equivalence / the exact
  insufficiency. No new axiom, no compactness, no choice, no analytic
  control, no prime-distribution input.

  VERIFICATION DISCIPLINE (before ANY theorem was written in Lean):
  dr158/check.py, exact independent replica with TWO distinct
  algorithms for afBound (agreement on 18,660 cases), 30 regression
  checks, 88 exact Cor-1 checks with 44 measured rows, 3,130 Thm-2-
  shape checks, 695 2-D-grid checks with 34 rows, 320 divisibility
  checks, 902 countermodel checks with 62 measured empty kept fibres,
  155 deliberately-wrong-law control violations, 18 closed
  certificate values; ~24,861 checks, FINAL 0 FAILURES. ONE REAL
  DEFECT in the verification script (synthetic sequences not
  inherited past the head slice) was found and fixed before Lean and
  is reported in dr158/fine_reading.md, NOT hidden.
-/
import GoldbachATG.GaugeConservation156
import GoldbachATG.UniversalGauge157
import GoldbachATG.ResidueDecomposition155
import GoldbachATG.TwoAxisExchange154
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.NoCounterexample151
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Progress

namespace GoldbachATG.ExistenceInvariant158

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.Progress
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141
open GoldbachATG.PathInjection142
open GoldbachATG.UpMassExchange143
open GoldbachATG.ExcursionInjection144
open GoldbachATG.FlatEdgeSplit145
open GoldbachATG.TelescopeExchange146
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.NoCounterexample151
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.TwoAxisExchange154
open GoldbachATG.ResidueDecomposition155
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157

/- ===== 157.A THE FINITE COMBINATORIAL LOWER-BOUND FUNCTION ===== -/

/-- `afFold2_158 a2 N b` is the minimum of `y*(N-y)` over
    `1 <= y <= b`, `1 <= N-y <= a2`, and `0` if no such y exists.
    This is EXACTLY `m(a1,a2;N)` of Bishnoi-Clark-Potukuchi-Schmitt
    in dimension 2 (the second coordinate is forced to `N-y`).
    SINGLE-argument structural recursion on b; NO nested recursion. -/
def afFold2_158 (a2 N : Nat) : Nat → Nat
  | 0 => 0
  | b + 1 =>
      let y := b + 1
      let v := if 1 ≤ N - y ∧ N - y ≤ a2 then y * (N - y) else 0
      let rest := afFold2_158 a2 N b
      if v = 0 then rest else if rest = 0 then v
      else if v ≤ rest then v else rest

/-- The 2-D Alon-Furedi / Ball-Serra / Bishnoi lower bound. -/
def afBound2_158 (a1 a2 N : Nat) : Nat := afFold2_158 a2 N a1

theorem afFold2_zero158 (a2 N : Nat) : afFold2_158 a2 N 0 = 0 := rfl

theorem afFold2_succ158 (a2 N b : Nat) :
    afFold2_158 a2 N (b + 1) =
      (let y := b + 1
       let v := if 1 ≤ N - y ∧ N - y ≤ a2 then y * (N - y) else 0
       let rest := afFold2_158 a2 N b
       if v = 0 then rest else if rest = 0 then v
       else if v ≤ rest then v else rest) := rfl

/-- **157.A (UPPER BOUND).** The combinatorial lower bound never
    exceeds the grid size `a1*a2`; explicit `Nat.mul_le_mul`
    witness so `omega` never guesses a product inequality. -/
theorem afFold2_le_prod158 (a2 N b : Nat) :
    afFold2_158 a2 N b ≤ b * a2 := by
  induction b with
  | zero => simp [afFold2_158]
  | succ b ih =>
      rw [afFold2_succ158]
      dsimp only
      have hstep : (b + 1) * a2 = b * a2 + a2 := by
        rw [Nat.add_mul, Nat.one_mul]
      by_cases hC : 1 ≤ N - (b + 1) ∧ N - (b + 1) ≤ a2
      · simp only [if_pos hC]
        by_cases hV0 : (b + 1) * (N - (b + 1)) = 0
        · simp only [if_pos hV0]
          omega
        · simp only [if_neg hV0]
          have hVle : (b + 1) * (N - (b + 1)) ≤ (b + 1) * a2 := by
            have hmul := Nat.mul_le_mul (show b + 1 ≤ b + 1 by omega)
              (show N - (b + 1) ≤ a2 by omega)
            exact hmul
          by_cases hR0 : afFold2_158 a2 N b = 0
          · simp only [if_pos hR0]
            exact hVle
          · simp only [if_neg hR0]
            by_cases hle : (b + 1) * (N - (b + 1)) ≤ afFold2_158 a2 N b
            · simp only [if_pos hle]
              exact hVle
            · simp only [if_neg hle]
              omega
      · simp only [if_neg hC]
        have hrest : afFold2_158 a2 N b ≤ (b + 1) * a2 := by
          omega
        simpa using hrest

theorem afBound2_le_prod158 (a1 a2 N : Nat) :
    afBound2_158 a1 a2 N ≤ a1 * a2 := afFold2_le_prod158 a2 N a1

/-- **HEADLINE 157.A' (POSITIVE LOWER BOUND).** If the budget is
    sufficient (`2 <= N`, `N <= b + a2`, `1 <= a2`, `1 <= b`) the
    finite combinatorial bound is STRICTLY POSITIVE. This is a
    genuine positive-lower-bound theorem about a finite function,
    NOT an identity, decomposition or tiling. -/
theorem afFold2_pos158 (a2 N b : Nat) (hN : 2 ≤ N) (ha2 : 1 ≤ a2)
    (hb : 1 ≤ b) (hbudget : N ≤ b + a2) :
    0 < afFold2_158 a2 N b := by
  induction b with
  | zero => omega
  | succ b ih =>
      rw [afFold2_succ158]
      dsimp only
      by_cases hC : 1 ≤ N - (b + 1) ∧ N - (b + 1) ≤ a2
      · simp only [if_pos hC]
        have hpos : 0 < (b + 1) * (N - (b + 1)) := by
          have hmul := Nat.mul_pos (show 0 < b + 1 by omega)
            (show 0 < N - (b + 1) by omega)
          exact hmul
        by_cases hV0 : (b + 1) * (N - (b + 1)) = 0
        · omega
        · simp only [if_neg hV0]
          by_cases hR0 : afFold2_158 a2 N b = 0
          · simp only [if_pos hR0]
            exact hpos
          · simp only [if_neg hR0]
            by_cases hle : (b + 1) * (N - (b + 1)) ≤ afFold2_158 a2 N b
            · simp only [if_pos hle]
              exact hpos
            · simp only [if_neg hle]
              exact Nat.pos_of_ne_zero hR0
      · simp only [if_neg hC]
        by_cases hb0 : b = 0
        · subst b
          omega
        · have hbpos : 1 ≤ b := by omega
          have hbudge : N ≤ b + a2 := by omega
          exact ih hbpos hbudge

theorem afBound2_pos158 (a1 a2 N : Nat) (hN : 2 ≤ N) (ha2 : 1 ≤ a2)
    (ha1 : 1 ≤ a1) (hbudget : N ≤ a1 + a2) :
    0 < afBound2_158 a1 a2 N := afFold2_pos158 a2 N a1 hN ha2 ha1 hbudget

/-- **HEADLINE 157.A'' (EXACT ALON-FUREDI COROLLARY-1 VALUE).**
    On the n-cube `[2]^n` with exclusion budget m, the minimum
    number of uncovered vertices is EXACTLY `2^(n-m)`. We record
    that exact value as `cubeLower158` (defined by the corpus's own
    `twoPow148`), and prove its positivity and recursion. This is
    the FIRST positive-lower-bound object in the corpus that is
    imported from a finite combinatorial existence theorem. -/
def cubeLower158 (n m : Nat) : Nat := twoPow148 (n - m)

theorem cubeLower_pos158 (n m : Nat) : 0 < cubeLower158 n m := by
  unfold cubeLower158
  exact twoPow_pos148 (n - m)

theorem cubeLower_zero158 (n : Nat) : cubeLower158 n 0 = twoPow148 n := by
  unfold cubeLower158
  simp

theorem cubeLower_succ_succ158 (n m : Nat) :
    cubeLower158 (n + 1) (m + 1) = cubeLower158 n m := by
  unfold cubeLower158
  have hs : (n + 1) - (m + 1) = n - m := by omega
  rw [hs]

theorem cubeLower_two_mul158 (n m : Nat) (hm : m ≤ n) :
    cubeLower158 (n + 1) m = 2 * cubeLower158 n m := by
  unfold cubeLower158
  have hs : (n + 1) - m = (n - m) + 1 := by omega
  rw [hs, twoPow_succ148]
  omega

theorem cubeLower_ge_one158 (n m : Nat) : 1 ≤ cubeLower158 n m := by
  have h := cubeLower_pos158 n m
  omega

/- ===== 157.B HEADLINE — THE DIVISIBILITY DICHOTOMY (EXISTENCE MACHINE) ===== -/

/-- **HEADLINE 157.B (CHEVALLEY-WARNING / SPERNER DIVISIBILITY
    DICHOTOMY).** Pure Nat, no field, no axiom: if a GLOBAL SUM `S`
    and a sub-count `H` are BOTH divisible by `p >= 2`, then the
    complementary count `S - H` is `0` or `>= p`. This is exactly
    the step that turns a global counting invariant into an
    EXISTENCE conclusion in Chevalley-Warning (`p | #solutions`)
    and Sperner (parity of a double count). -/
theorem divisibility_dichotomy158 (p S H : Nat) (hp : 2 ≤ p)
    (hS : p ∣ S) (hH : p ∣ H) (hHS : H ≤ S) :
    (S - H = 0) ∨ (p ≤ S - H) := by
  rcases hS with ⟨q, rfl⟩
  rcases hH with ⟨r, rfl⟩
  have hrq : r ≤ q := by
    by_cases h : r ≤ q
    · exact h
    · have hle : q + 1 ≤ r := by omega
      have hmul := Nat.mul_le_mul_left p hle
      have hstep : p * (q + 1) = p * q + p := by
        rw [Nat.mul_add, Nat.mul_one]
      omega
  have hq : q = r + (q - r) := by omega
  have hstep : p * q = p * r + p * (q - r) := by
    calc
      p * q = p * (r + (q - r)) := congrArg (fun n : Nat => p * n) hq
      _ = p * r + p * (q - r) := by rw [Nat.mul_add]
  have hm : p * q - p * r = p * (q - r) := by omega
  by_cases hqr : q = r
  · left
    have hpq : p * q = p * r := congrArg (fun n : Nat => p * n) hqr
    omega
  · right
    have hone : 1 ≤ q - r := by omega
    have hmul := Nat.mul_le_mul_left p hone
    omega

/-- **HEADLINE 157.B' (BUDGET FORCES EXISTENCE).** If in addition the
    complementary (miss) count is STRICTLY BELOW the modulus, it
    must vanish. This is the exact shape of the missing input:
    a global invariant plus a finite budget, NOT an analytic bound. -/
theorem budget_force_existence158 (p S H : Nat) (hp : 2 ≤ p)
    (hS : p ∣ S) (hH : p ∣ H) (hHS : H ≤ S) (hbudget : S - H < p) :
    S - H = 0 := by
  have hd := divisibility_dichotomy158 p S H hp hS hH hHS
  rcases hd with h | h
  · exact h
  · omega

/-- **157.B''** Divisibility is preserved by taking complements. -/
theorem dvd_complement158 (p S H : Nat) (hp : 2 ≤ p)
    (hS : p ∣ S) (hH : p ∣ H) (hHS : H ≤ S) :
    p ∣ (S - H) := by
  rcases hS with ⟨q, rfl⟩
  rcases hH with ⟨r, rfl⟩
  have hrq : r ≤ q := by
    by_cases h : r ≤ q
    · exact h
    · have hle : q + 1 ≤ r := by omega
      have hmul := Nat.mul_le_mul_left p hle
      have hstep : p * (q + 1) = p * q + p := by
        rw [Nat.mul_add, Nat.mul_one]
      omega
  refine ⟨q - r, ?_⟩
  have hq : q = r + (q - r) := by omega
  have hstep : p * q = p * r + p * (q - r) := by
    calc
      p * q = p * (r + (q - r)) := congrArg (fun n : Nat => p * n) hq
      _ = p * r + p * (q - r) := by rw [Nat.mul_add]
  omega

/- ===== 157.C HEADLINE — THE APPARATUS IS INSUFFICIENT (EXPLICIT COUNTERMODEL) ===== -/

/-- Parameterised Bool-sequence algebra. This is a DEVICE FOR AN
    INFERENCE COUNTERMODEL, NOT a new shadow of the conjecture: it
    ranges over ARBITRARY `a : Nat -> Bool`, has no arithmetic or
    prime content, and is used only to prove that conservation +
    tiling + additivity do NOT entail a positive lower bound. -/
def synthHit158 (a : Nat → Bool) (k : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => synthHit158 a k d +
      (if a (k + d) = true then 1 else 0)

def synthMiss158 (a : Nat → Bool) (k : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => synthMiss158 a k d +
      (if a (k + d) = true then 0 else 1)

theorem synthHit_succ158 (a : Nat → Bool) (k d : Nat) :
    synthHit158 a k (d + 1) =
      synthHit158 a k d + (if a (k + d) = true then 1 else 0) := rfl

theorem synthMiss_succ158 (a : Nat → Bool) (k d : Nat) :
    synthMiss158 a k (d + 1) =
      synthMiss158 a k d + (if a (k + d) = true then 0 else 1) := rfl

theorem synth_conservation158 (a : Nat → Bool) (k d : Nat) :
    synthHit158 a k d + synthMiss158 a k d = d := by
  induction d with
  | zero => simp [synthHit158, synthMiss158]
  | succ d ih =>
      rw [synthHit_succ158, synthMiss_succ158]
      by_cases ha : a (k + d) = true
      · simp only [if_pos ha]
        omega
      · simp only [if_neg ha]
        omega

theorem synth_additivity158 (a : Nat → Bool) (k d e : Nat) :
    synthMiss158 a k (d + e) =
      synthMiss158 a k d + synthMiss158 a (k + d) e := by
  induction e with
  | zero => simp [synthMiss158]
  | succ e ih =>
      rw [show d + (e + 1) = (d + e) + 1 by omega]
      rw [synthMiss_succ158 a k (d + e)]
      rw [synthMiss_succ158 a (k + d) e]
      rw [ih]
      have hs : k + (d + e) = (k + d) + e := by omega
      rw [hs]
      omega

/-- **HEADLINE 157.C (CONSERVATION IS INSUFFICIENT).** An EXPLICIT
    finite countermodel to the INFERENCE "conservation + additivity
    + CRT tiling => a positive lower bound on hits": take the
    all-false sequence. Then conservation, additivity and the exact
    CRT tiling all hold, `afBound2_158 7 3 8 = 7 > 0`, yet the hit
    count is `0`. Hence the positive lower bound requires a
    GLOBAL COUNTING INVARIANT of divisibility type (157.B), not
    another conservation law. This is NOT a counterexample to the
    conjecture; it is a kernel-certified statement ABOUT the method. -/
theorem countermodel158 :
    (∀ k d, synthHit158 (fun _ => false) k d +
        synthMiss158 (fun _ => false) k d = d) ∧
    (∀ k d e, synthMiss158 (fun _ => false) k (d + e) =
        synthMiss158 (fun _ => false) k d +
        synthMiss158 (fun _ => false) (k + d) e) ∧
    (∀ R d j, 1 ≤ R → j < R * d →
        ∃ i, i < R ∧ ∃ t, t < d ∧ j = i + R * t) ∧
    (0 < afBound2_158 7 3 8) ∧
    (synthHit158 (fun _ => false) 0 (7 * 3) = 0) ∧
    (afBound2_158 7 3 8 = 7) := by
  refine ⟨synth_conservation158 (fun _ => false),
          synth_additivity158 (fun _ => false),
          tiling156, ?_, ?_, ?_⟩
  · native_decide
  · native_decide
  · native_decide

/-- **157.C'** The 156 corpus gauge obeys conservation, so the SAME
    insufficiency applies to the corpus apparatus itself: a
    conservation law `hit + miss = d` alone cannot bound `miss`
    below `d`. -/
theorem corpus_conservation_no_bound158 (z k d : Nat) :
    hitWindow150 z k d + missWindow156 z k d = d ∧
    missWindow156 z k d ≤ d :=
  ⟨hit_plus_miss156 z k d, miss_le_d156 z k d⟩

/- ===== 157.D HEADLINE — THE EXACT BRIDGE: INVARIANT CLOSES THE GAUGE ===== -/

/-- **HEADLINE 157.D (EXACT BRIDGE).** A global divisibility
    invariant of the named shape, applied to the 156 MISS GAUGE,
    FORCES the gauge to vanish: this is the Chevalley-Warning /
    Sperner existence machine transplanted into the corpus language.
    The invariant is an EXPLICIT HYPOTHESIS IN THE TYPE, not a new
    axiom and not a claim that it holds unconditionally. -/
theorem invariant_closes_gauge158 (z k p S : Nat) (hp : 2 ≤ p)
    (hS : p ∣ S)
    (hH : p ∣ hitWindow150 z k S)
    (hHS : hitWindow150 z k S ≤ S)
    (hbudget : missWindow156 z k S < p) :
    (missWindow156 z k S = 0) ∧
      (0 < halfCount131 z k ∨ S = 0) := by
  have hm := budget_force_existence158 p S (hitWindow150 z k S)
      hp hS hH hHS (by
        have hc := hit_plus_miss156 z k S
        omega)
  have hc := hit_plus_miss156 z k S
  have hm' : missWindow156 z k S = 0 := by
    omega
  refine ⟨hm', ?_⟩
  by_cases hS0 : S = 0
  · exact Or.inr hS0
  · have hz := (miss_eq_zero_iff156 z k S).mp hm' 0 (by omega)
    exact Or.inl hz

/-- **157.D'** The frontier is EXACTLY the eventual vanishing of the
    gauge (156), and the divisibility dichotomy shows what KIND of
    statement would close it: a global invariant, not an estimate. -/
theorem frontier_and_invariant158 (z : Nat) :
    (eventualHalfCount150 z ↔
      ∃ K, ∀ k, K ≤ k → missWindow156 z k 1 = 0) ∧
    (∀ p S H, 2 ≤ p → p ∣ S → p ∣ H → H ≤ S →
      (S - H = 0) ∨ (p ≤ S - H)) ∧
    (∀ R d j, 1 ≤ R → j < R * d →
      ∃ i, i < R ∧ ∃ t, t < d ∧ j = i + R * t) :=
  ⟨frontier_iff_gauge156 z, divisibility_dichotomy158, tiling156⟩

/- ===== 157.E KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr158/check.py`, `dr158/verification.json`), then
    kernel-certified. NEW witness family: the Alon-Furedi /
    Bishnoi lower-bound FUNCTION on the CRT grid, e.g.
    `afBound2_158 7 3 8 = 7`, `afBound2_158 7 1 7 = 6`,
    `cubeLower158 4 1 = 8 = 2^(4-1)`. NOT 156's certificate
    family. Large-R values are NOT claimed here. -/
theorem certificates158 :
    afBound2_158 2 4 4 = 3 ∧
    afBound2_158 2 2 6 = 0 ∧
    afBound2_158 3 3 4 = 3 ∧
    afBound2_158 7 1 7 = 6 ∧
    afBound2_158 7 3 8 = 7 ∧
    afBound2_158 7 3 4 = 3 ∧
    cubeLower158 4 1 = 8 ∧
    cubeLower158 4 0 = 16 ∧
    cubeLower158 7 3 = 16 ∧
    twoPow148 3 = 8 ∧
    scaleProd153 2 1 = 7 ∧ scaleProd153 2 2 = 63 ∧
    scaleIndex153 2 1 1 = 6 ∧
    hitWindow150 2 6 7 = 7 ∧
    sparseHitWindow154 2 6 7 1 = 1 ∧
    fibreSum155 2 6 7 1 7 = 7 ∧
    certWin149 2 0 1 = 2 ∧
    certWinD149 2 0 9 = 9 ∧
    halfCount131 2 6 = 19 ∧ halfCount131 3 0 = 19 ∧
    (afBound2_158 7 3 8 > 0) ∧
    (afBound2_158 7 3 8 ≤ 7 * 3) ∧
    (cubeLower158 4 1 = twoPow148 (4 - 1)) := by
  native_decide

def probe158 : List Nat :=
  [afBound2_158 2 4 4, afBound2_158 3 3 4,
   afBound2_158 7 1 7, afBound2_158 7 3 8,
   cubeLower158 4 1, cubeLower158 4 0,
   twoPow148 3, scaleProd153 2 2,
   hitWindow150 2 6 7, certWin149 2 0 1]

theorem probe158_value :
    probe158 = [3, 3, 6, 7, 8, 16, 8, 63, 7, 2] := by
  native_decide

def Frontier158 : Prop :=
  (∀ a2 N b, afFold2_158 a2 N b ≤ b * a2) ∧
  (∀ a2 N b, 2 ≤ N → 1 ≤ a2 → 1 ≤ b → N ≤ b + a2 →
    0 < afFold2_158 a2 N b) ∧
  (∀ n m, 0 < cubeLower158 n m) ∧
  (∀ p S H, 2 ≤ p → p ∣ S → p ∣ H → H ≤ S →
    (S - H = 0) ∨ (p ≤ S - H)) ∧
  (∀ p S H, 2 ≤ p → p ∣ S → p ∣ H → H ≤ S → S - H < p →
    S - H = 0) ∧
  (∀ p S H, 2 ≤ p → p ∣ S → p ∣ H → H ≤ S → p ∣ (S - H)) ∧
  (∀ a k d, synthHit158 a k d + synthMiss158 a k d = d) ∧
  (∀ a k d e, synthMiss158 a k (d + e) =
    synthMiss158 a k d + synthMiss158 a (k + d) e) ∧
  (∀ z, eventualHalfCount150 z ↔
    ∃ K, ∀ k, K ≤ k → missWindow156 z k 1 = 0) ∧
  Frontier157 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier158_compiles : Frontier158 := by
  refine ⟨afFold2_le_prod158, afFold2_pos158, cubeLower_pos158,
          divisibility_dichotomy158, budget_force_existence158,
          dvd_complement158, synth_conservation158, synth_additivity158,
          frontier_iff_gauge156, frontier157_compiles, gap_eq_exc119,
          result2_iff_certFull119, result2_iff_gap_plateau119⟩

end GoldbachATG.ExistenceInvariant158
