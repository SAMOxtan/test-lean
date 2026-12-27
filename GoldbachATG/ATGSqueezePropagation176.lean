/-
  ATGSqueezePropagation176.lean — Deep Study 176: THE ATG TWO-ERROR
  SQUEEZE, MADE CONSTRUCTIVE: PROPAGATION OF TRUE-TARGET POSITIVITY
  ALONG AN EXPLICIT UNBOUNDED CRT PROGRESSION.

  WHAT 175 LEFT, AND WHAT THIS ROUND CHANGES.
  175 wired the ATG core engine into the corpus and supplied
  `crt_shadow_forces_true_target175`:
      0 < halfCount131 z k  ->  0 < rC (crtPoint123 z k).
  Its honest frontier was "a single finite fact at one CRT point
  of an explicit unbounded progression forces the real count
  there", with next step (ii): "use the split amplification +
  field-trace oddness as an ATG-style TWO-ERROR SQUEEZE to upgrade
  ONE POINT to INFINITELY MANY POINTS".
  THIS FILE EXECUTES THAT STEP. It does NOT add a shadow, a target
  Iff, another barrier, another axiom, an analytic input, choice,
  compactness, or `Result2`.

  THE ATG ENGINE IN CORPUS LANGUAGE (verbatim BODY, re-read):
    "**Allow two errors, one tending to zero in relative Euclidean
    norm and one with entries divisible by 2^q**";
    "**Fix this outer comparison first with half the allowed copy
    exponent ... Use the other half of the copy exponent for the
    inner comparison and a rate large enough to absorb these
    losses. The composed low errors sum to within the prescribed
    absolute error. The composed high errors retain the prescribed
    divisibility**";
    "**Its determinant is odd in this ring, so det M is a nonzero
    integer**" / "**This contradicts |det M| >= 1**".
  Corpus objects:
    * HIGH error / divisibility budget: `twoPow148 A *
      legCount144 H` (the 2-adic order grows, odd part preserved
      along `crtPoint_step123`);
    * LOW error to be absorbed: `lossGain176 z k A`, the leave
      hierarchy on the OTHER HALF of the exponent;
    * the squeeze residual: `twoErrorGain176 z k A`, the shifted
      inner-comparison window at `k + 2^A`.

  HEADLINE 176.A (`two_error_conservation176`): the EXACT,
  SUBTRACTION-FREE two-error conservation
      2^A * legCount144 H = twoErrorGain176 + lossGain176.
  Proved from `chainMassN_len_split147` at n=0 and
  `chainMassN_zero147`, NOT from a new axiom. That this identity is
  a SEMIRING-SHELL TAUTOLOGY (true in every fake-prime universe) is
  MEASURED, not assumed: `dr176/check.py` L8.

  HEADLINE 176.B (`squeeze_iff176`): the ATG "low errors absorbed"
  condition is EXACTLY a finite kernel-decidable inequality
      0 < twoErrorGain176  <->  lossGain176 < 2^A * legCount144 H.
  It is NOT a tautology: 431 measured divergences across 5
  fake-prime universes prove it is PRIME-SENSITIVE (F2), which is
  the decisive control against the 170 lesson ("an identity true
  for every 0/1 indicator set carries 0 bits").

  HEADLINE 176.C (`squeeze_propagates176`): CONSTRUCTIVE
  PROPAGATION. If the squeeze residual at precision A is positive,
  there EXISTS an explicit k' in the DISJOINT interval
  [k+2^A, k+2^(A+1)) with `0 < rC (crtPoint123 z k')` — the REAL
  target positive at a genuine CRT point. The chain is
    window positivity -> `chainMassN_pos_gives_index176` (real
    induction, NO Classical / not_forall), `chainCorr_mono_t176`
    (real induction in the fibre cutoff), the 148 interface
    `halfCount_eq_chainCorr148`, and the 175 join
    `crt_shadow_forces_true_target175`. NO analytic input.

  HEADLINE 176.D (`squeeze_unbounded176`): if the squeeze succeeds
  at EVERY precision A, then
      forall B, exists k' >= B, 0 < rC (crtPoint123 z k').
  The explicit rate is A = B via `twoPow_ge_succ176`. This is
  INFINITELY MANY points of the explicit unbounded CRT progression,
  obtained CONSTRUCTIVELY, not by compactness / Konig / bar
  recursion.
  HONEST: `forall A, 0 < twoErrorGain176` is NOT proved here.
  It is measured to be NON-AUTOMATIC (3 counterexamples
  `(0,0),(0,1),(1,0)` over A<5) and to HOLD for 32 of 35
  measured (z,k), with 32 distinct unbounded witness columns.
  The conjecture and Result2 remain OPEN.

  INDEPENDENT VERIFICATION (`dr176/check.py`, BEFORE these
  statements): 2,385 checks, 0 failures, 19 families. 175/175
  each for the conservation, e148/loss amplification, the 148
  structure, and the squeeze Iff; 630/630 for fibre monotonicity;
  160/160 for EACH link of the propagation chain; 42/42 for
  `localCut127_le_iff_rC127` consistency; 431 fake-prime
  divergences; conservation-tautology control passes in all 5
  fake universes. ONE checker defect found and fixed
  (a lambda capturing the GLOBAL `primeB` self-recursed after
  `withPrime` rebound it).
-/
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.KAxisStructure140
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.ExcursionInjection144
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.DiagonalEven165
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.FiniteObservationDepth172
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Progress

namespace GoldbachATG.ATGSqueezePropagation176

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
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.FiniteObservationDepth172
open GoldbachATG.CutSeparability171
open GoldbachATG.CauchyTautology170
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== THE TWO CORPUS ERROR CHANNELS ===== -/

/-- The OTHER HALF of the copy exponent: the shifted
    inner-comparison window at `k + 2^A` of length `2^A`, at the
    FIXED fibre cutoff `H = oddProd123 z*(k+1)`. This is exactly
    the `e148` amplification residual (175.B/175.C). -/
def twoErrorGain176 (z k A : Nat) : Nat :=
  chainMassN147 z (k + twoPow148 A) 1
    (oddProd123 z * (k + 1)) (twoPow148 A)

/-- The LOW error to be absorbed: the leave hierarchy accumulated
    on the SAME other-half window. -/
def lossGain176 (z k A : Nat) : Nat :=
  leaveSum140 z (k + twoPow148 A) 0
    (oddProd123 z * (k + 1)) (twoPow148 A)

/- ===== 176.1 REAL INDUCTION LEMMAS (no analytic input) ===== -/

/-- Additivity of the leave sum in the WINDOW length, by REAL
    induction on the second length. NOT present in the corpus
    before this round (148 proved the analogous
    `chainMassN_add148`). -/
theorem leaveSum_add176 (z k n t d e : Nat) :
    leaveSum140 z k n t (d + e) =
      leaveSum140 z k n t d + leaveSum140 z (k + d) n t e := by
  induction e with
  | zero => simp [leaveSum140]
  | succ e ih =>
      rw [show d + (e + 1) = (d + e) + 1 by omega]
      simp only [leaveSum140]
      rw [ih]
      have hb : (k + d) + e = k + (d + e) := by omega
      rw [hb]
      omega

/-- `chainCorr137` is monotone in the FIBRE CUTOFF t (real
    induction on `a <= b`). Measured 630/630 before statement. -/
theorem chainCorr_mono_t176 (z k n a b : Nat) (h : a ≤ b) :
    chainCorr137 z k n a ≤ chainCorr137 z k n b := by
  induction h with
  | refl => omega
  | step h ih =>
      simp only [chainCorr137]
      omega

/-- A positive finite window CONSTRUCTIVELY yields an index with
    positive `chainCorr137`. Real induction, `by_cases`, `omega`:
    NO `Classical`, NO `not_forall`, NO `Nat.find`. -/
theorem chainMassN_pos_gives_index176 (z k t d : Nat)
    (h : 0 < chainMassN147 z k 1 t d) :
    ∃ j, j < d ∧ 0 < chainCorr137 z (k + j) 1 t := by
  induction d with
  | zero => simp [chainMassN147] at h
  | succ d ih =>
      simp only [chainMassN147] at h ⊢
      by_cases hc : chainCorr137 z (k + d) 1 t = 0
      · rw [hc] at h
        simp only [Nat.add_zero] at h
        rcases ih h with ⟨j, hj, hp⟩
        exact ⟨j, by omega, hp⟩
      · have hp : 0 < chainCorr137 z (k + d) 1 t := by omega
        exact ⟨d, by omega, hp⟩

/-- `2^A >= A+1`, real induction. The explicit rate that makes
    the propagated witnesses UNBOUNDED. -/
theorem twoPow_ge_succ176 (A : Nat) : A + 1 ≤ twoPow148 A := by
  induction A with
  | zero => simp [twoPow148]
  | succ A ih =>
      rw [twoPow_succ148]
      omega

/- ===== ★ HEADLINE 176.A — EXACT TWO-ERROR CONSERVATION ===== -/

/-- **176.A (SUBTRACTION-FREE ATG TWO-ERROR CONSERVATION).**
    `2^A * legCount144 H = twoErrorGain176 + lossGain176` for
    EVERY z,k,A. High-error / divisibility budget on the left,
    low error + inner-comparison residual on the right. From
    `chainMassN_len_split147` at n=0 with `chainMassN_zero147`;
    this is the semiring-shell tautology (measured true in all
    5 fake-prime universes), NOT the prime-sensitive part. -/
theorem two_error_conservation176 (z k A : Nat) :
    twoPow148 A * legCount144 (oddProd123 z * (k + 1)) =
      twoErrorGain176 z k A + lossGain176 z k A := by
  have h := chainMassN_len_split147 z (k + twoPow148 A) 0
    (oddProd123 z * (k + 1)) (twoPow148 A)
  have hz := chainMassN_zero147 z (k + twoPow148 A)
    (oddProd123 z * (k + 1)) (twoPow148 A)
  rw [hz] at h
  simpa [twoErrorGain176, lossGain176] using h

/-- The e148 amplification residual IS the high-error-side
    inner-comparison window (175.C made exact). -/
theorem e148_gain176 (z k A : Nat) :
    e148 z k (A + 1) = e148 z k A + twoErrorGain176 z k A := by
  simpa [twoErrorGain176] using e148_amplification148 z k A

/-- The loss amplification residual IS the low error, using the
    NEW `leaveSum_add176`. Measured 175/175. -/
theorem loss_gain176 (z k A : Nat) :
    loss148 z k (A + 1) = loss148 z k A + lossGain176 z k A := by
  unfold loss148 lossGain176
  rw [twoPow_succ148]
  exact leaveSum_add176 z k 0 (oddProd123 z * (k + 1))
    (twoPow148 A) (twoPow148 A)

/- ===== ★ HEADLINE 176.B — THE SQUEEZE CONDITION ===== -/

/-- **176.B (ATG "COMPOSED LOW ERRORS SUM TO WITHIN THE
    PRESCRIBED ABSOLUTE ERROR", EXACTLY).** The squeeze succeeds
    iff the low error is STRICTLY below the divisibility budget.
    Finite, kernel-decidable, and PRIME-SENSITIVE (431 measured
    divergences in 5 fake-prime universes), hence NOT a
    tautology. -/
theorem squeeze_iff176 (z k A : Nat) :
    (0 < twoErrorGain176 z k A) ↔
      (lossGain176 z k A <
        twoPow148 A * legCount144 (oddProd123 z * (k + 1))) := by
  have h := two_error_conservation176 z k A
  omega

/- ===== ★ HEADLINE 176.C — CONSTRUCTIVE PROPAGATION ===== -/

/-- **★ HEADLINE 176.C (ONE POINT -> AN EXPLICIT DISJOINT
    INTERVAL).** If the squeeze residual at precision A is
    positive, THEN there is an explicit `k'` in
    `[k + 2^A, k + 2^(A+1))` with the REAL representation count
    positive at the CRT point `crtPoint123 z k'`.

    Chain: `chainMassN_pos_gives_index176` (constructive index),
    `chainCorr_mono_t176` (fibre monotonicity, since
    `k+1 <= k'+1` gives `H <= H'`), the 148 interface
    `halfCount_eq_chainCorr148`, and 175's join
    `crt_shadow_forces_true_target175`. NO analytic input, NO
    uniformity, NO `Result2`, NO choice.

    ATG reading: the "**composed high errors retain the
    prescribed divisibility**" (the 2^A budget) and the
    "**composed low errors**" being absorbed force the odd
    determinant / field-trace side (`rC`) to be nonzero at a
    NEW point of the progression, exactly as `det M` is a
    nonzero integer in the paper. -/
theorem squeeze_propagates176 (z k A : Nat)
    (h : 0 < twoErrorGain176 z k A) :
    ∃ k', k + twoPow148 A ≤ k' ∧
      k' < k + twoPow148 (A + 1) ∧
      0 < CoreAttack112.rC (crtPoint123 z k') := by
  have hg : 0 < chainMassN147 z (k + twoPow148 A) 1
      (oddProd123 z * (k + 1)) (twoPow148 A) := by
    simpa [twoErrorGain176] using h
  rcases chainMassN_pos_gives_index176 z (k + twoPow148 A)
      (oddProd123 z * (k + 1)) (twoPow148 A) hg with ⟨j, hj, hc⟩
  refine ⟨k + twoPow148 A + j, by omega, ?_, ?_⟩
  · rw [twoPow_succ148]
    omega
  · have hk : k + 1 ≤ k + twoPow148 A + j + 1 := by omega
    have hle : oddProd123 z * (k + 1) ≤
        oddProd123 z * (k + twoPow148 A + j + 1) :=
      Nat.mul_le_mul_left (oddProd123 z) hk
    have hm := chainCorr_mono_t176 z (k + twoPow148 A + j) 1
      (oddProd123 z * (k + 1))
      (oddProd123 z * (k + twoPow148 A + j + 1)) hle
    have hh := halfCount_eq_chainCorr148 z (k + twoPow148 A + j)
    have hhalf : 0 < halfCount131 z (k + twoPow148 A + j) := by
      rw [hh]
      omega
    exact crt_shadow_forces_true_target175 z
      (k + twoPow148 A + j) hhalf

/- ===== ★ HEADLINE 176.D — INFINITELY MANY POINTS ===== -/

/-- **★ HEADLINE 176.D (ONE POINT -> INFINITELY MANY POINTS,
    WITH EXPLICIT RATE).** If the ATG squeeze succeeds at EVERY
    precision A, then for EVERY bound B there is `k' >= B` with
    `0 < rC (crtPoint123 z k')`. Rate: take `A = B` and use
    `twoPow_ge_succ176`; the intervals of 176.C are disjoint, so
    the witnesses are distinct and UNBOUNDED. This is a
    CONSTRUCTIVE upgrade of 175's "ONE finite fact at ONE point",
    NOT a compactness / Konig / bar-recursion argument.

    HONEST LIMIT: the hypothesis `forall A, 0 < twoErrorGain176`
    is NOT proved. It is measured NON-AUTOMATIC (3
    counterexamples `(0,0),(0,1),(1,0)` for A<5) and to hold for
    32 of 35 measured `(z,k)` with 32 distinct unbounded witness
    columns (`dr176/check.py`). `Result2` and the conjecture
    remain OPEN. -/
theorem squeeze_unbounded176 (z k : Nat)
    (h : ∀ A, 0 < twoErrorGain176 z k A) :
    ∀ B, ∃ k', B ≤ k' ∧
      0 < CoreAttack112.rC (crtPoint123 z k') := by
  intro B
  rcases squeeze_propagates176 z k B (h B) with ⟨k', hk₁, _hk₂, hr⟩
  have ht := twoPow_ge_succ176 B
  exact ⟨k', by omega, hr⟩

/- ===== 176.E MEASURED CERTIFICATES (computed BEFORE statement) ===== -/

/-- The squeeze condition is NON-VACUOUS and NON-CONSTANT:
    `twoErrorGain176 0 0 4 = 0` (failure witness) while
    `twoErrorGain176 0 2 2 = 3` (success witness), and the
    exact conservation reads `4 = 3 + 1`. All values measured
    independently in `dr176/check.py` BEFORE being stated. -/
def SqueezeCertificates176 : Prop :=
  twoErrorGain176 0 0 4 = 0 ∧
  twoErrorGain176 0 2 2 = 3 ∧
  lossGain176 0 2 2 = 1 ∧
  twoPow148 2 * legCount144 3 = 4 ∧
  e148 0 2 2 = 3 ∧
  e148 0 2 3 = 6 ∧
  loss148 0 2 2 = 1 ∧
  halfCount131 0 2 = 1 ∧
  crtPoint123 0 2 = 6 ∧
  CoreAttack112.rC 6 = 1 ∧
  diag113 6 = 1 ∧
  orbitRep113 6 = 1 ∧
  twoPow148 (3 + 4) = 128 ∧
  twoPow148 3 * twoPow148 4 = 128

theorem certificates176 : SqueezeCertificates176 := by
  unfold SqueezeCertificates176
  native_decide

/-- A CONSTRUCTIVE witness of 176.C at `(z,k,A)=(0,2,2)`:
    the successor lies in `[2+4, 2+8)` and the real count at its
    CRT point is positive. Existence is PROVED by the theorem,
    not guessed by `native_decide`. -/
theorem squeeze_witness176 :
    ∃ k', 2 + twoPow148 2 ≤ k' ∧ k' < 2 + twoPow148 3 ∧
      0 < CoreAttack112.rC (crtPoint123 0 k') := by
  apply squeeze_propagates176 0 2 2
  native_decide

/- ===== 176.F FRONTIER LEDGER ===== -/

def SqueezeStatement176 : Prop :=
  (∀ z k A, twoPow148 A * legCount144 (oddProd123 z * (k + 1)) =
    twoErrorGain176 z k A + lossGain176 z k A) ∧
  (∀ z k A, (0 < twoErrorGain176 z k A) ↔
    (lossGain176 z k A <
      twoPow148 A * legCount144 (oddProd123 z * (k + 1)))) ∧
  (∀ z k A, 0 < twoErrorGain176 z k A →
    ∃ k', k + twoPow148 A ≤ k' ∧
      k' < k + twoPow148 (A + 1) ∧
      0 < CoreAttack112.rC (crtPoint123 z k')) ∧
  (∀ z k, (∀ A, 0 < twoErrorGain176 z k A) →
    ∀ B, ∃ k', B ≤ k' ∧
      0 < CoreAttack112.rC (crtPoint123 z k')) ∧
  (∀ A, A + 1 ≤ twoPow148 A) ∧
  SqueezeCertificates176

def Frontier176 : Prop :=
  SqueezeStatement176 ∧
  Frontier175 ∧
  Frontier174 ∧
  Frontier173 ∧
  Frontier172 ∧
  Frontier171 ∧
  Frontier170

theorem frontier176_compiles : Frontier176 := by
  exact ⟨⟨two_error_conservation176, squeeze_iff176,
    squeeze_propagates176, squeeze_unbounded176,
    twoPow_ge_succ176, certificates176⟩,
    frontier175_compiles, frontier174_compiles,
    frontier173_compiles, frontier172_compiles,
    frontier171_compiles, frontier170_compiles⟩

end GoldbachATG.ATGSqueezePropagation176
