/-
  ParitySplit116.lean — Deep Study 116.

  NOT a new method name, NOT an execution of Study 115 section 7's
  suggestion (that would be固化思维: it asked for an imported analytic
  exceptional-set estimate `E(X) <= X^{1-delta}`). This round changes
  the KIND of proof object: instead of another equivalence or another
  meta-level threshold, it performs an honest ARITHMETIC DECOMPOSITION
  of the corpus's own real counter `rC`, and derives a strictly
  stronger unconditional upper bound from the REAL primality predicate.

  Reading the user's own papers as proof objects (dr116/fine_reading.md):
   * ATG如何用于ERH.md, lines 77-90: one computable quantity, two
     independent bounds of OPPOSITE direction; the LOWER side is linear
     in the scaling parameter and is powered by the NEGATION of the
     target via the explicit formula + Gauss convolution (lines 73-75),
     i.e. by an INDEPENDENT theorem about the distribution of primes.
   * ATG与强哥德巴赫猜想_搭桥深度分析.md:63 (`R(N) > 0` is a POSITIVE
     LOWER bound), :347 方向性缺口.
   * 哥德巴赫结果2_完整论文.md:343 (algebraic projector replacing the
     analytic compatibility hypothesis), :462 (re-readings dissolve
     ill-chosen framings).

  THE ARITHMETIC FACT (the penetrating step).
  `diag113 N := if N % 2 = 0 ∧ primeB (N/2) = true then 1 else 0`
  is the SELF-PAIRING indicator: the index `p = N/2` in the ordered-pair
  counter is its own partner, since `N - N/2 = N/2` for even N. Hence
  `diag113 N = 1` FORCES `rC N >= 1`. So the two objects that Studies
  113/114/115 kept as separate shadows are connected by a REAL theorem
  about the counter, not by analogy:

      excStep115 N + diag113 N <= 1          (Theorem 116.C)

  Summing by genuine induction gives a STRICTLY STRONGER unconditional
  upper bound than Study 115.B's `excCount115 N <= N+1`:

      excCount115 N + diagSum116 N <= N + 1   (Theorem 116.D)
      excCount115 N <= N + 1 - diagSum116 N

  where `diagSum116 N = #{prime p : 2p <= N}` (a pi-type counting
  function over the real primality predicate), kernel-computable and
  monotone. `diagSum116 32 = 6`, so the bound at N=32 is 27 instead of
  33. This is a PROVED sharpening of the `hu` side of Study 115.D,
  obtained locally without importing any analytic estimate.

  THE SHARPENED GAP (Theorems 116.F-116.H).
  Any effective divergence rate `ExcRate115 f` forces
      diagSum116 (f B) <= f B + 1 - B               (Theorem 116.F)
  i.e. an effective rate forces the pi-type count to be SPARSE at those
  positions. `closing_threshold116` gives the exact integer condition
  that WOULD close the ERH engine:
      a*B <= excCount115 (f B)   (positive-density lower bound)
      and  f B + 1 - diagSum116 (f B) < a*B
  whose conjunction is impossible with Theorem 116.D. The second
  condition is precisely a LOWER bound on `diagSum116`, i.e. a
  prime-distribution lower bound of the kind ERH gets from the explicit
  formula. So the missing input is no longer the vague "positive lower
  bound" but is LOCATED as: a pi-type lower bound on `diagSum116`.
  This is the honest sharpening the previous rounds never produced.

  `Frontier116` packs the decomposition, the strict sharpening, the
  pi-type sparsity constraint and the exact closing threshold.

  HONESTY. Everything is about the corpus's real computable counter
  `rC` and the real `primeB`; no Bool model of a formula is introduced.
  But this is NOT ATG Theorem 16.7, NOT (T8), NOT holomorphic rigidity,
  NOT the analytic prime theorem, and NOT a proof of Result2. The
  reformulation `Result2 <-> StableExc115` is retained, not repeated.
  `excCount115` beyond the verified head remains exactly as open as the
  conjecture. Result2 and Result1 remain OPEN; the conjecture is NOT
  refuted -- the aim is its proof.
  Core Lean only: induction, omega (including its nat div/mod-by-2
  preprocessing, CHECKED BY CI rather than assumed), Bool reflection
  with names taken from green corpus files, native_decide on concrete
  data (already used in CoreAttack112 / Ledge113 / ExceptionBridge115).
  No new axioms, no sorry, no Classical.choice, no Mathlib, no
  by_contra, no fin_cases.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.Progress

namespace GoldbachATG.ParitySplit116

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.Progress

/- ===== 116.1 The self-pairing identity ===== -/

/-- For even N the index N/2 is its own partner in the ordered-pair
    counter. `omega`'s nat div/mod preprocessing is CHECKED BY CI;
    no core lemma name is assumed here. -/
theorem half_self_sub116 (N : Nat) (h : N % 2 = 0) : N - N / 2 = N / 2 := by
  omega

/-- **THEOREM 116.A (the real arithmetic connection).** A nonzero
    self-pairing indicator FORCES a real representation. This connects
    `diag113` (Studies 113/114) and `rC` (CoreAttack112 / Study 115) by
    a genuine theorem about the counter, not by a shadow analogy. -/
theorem diag_one_implies_rep116 (N : Nat) (hd : diag113 N = 1) :
    1 ≤ rC N := by
  unfold diag113 at hd
  split at hd
  · rename_i hcond
    have hmod : N % 2 = 0 := hcond.1
    have hb : CoreAttack112.primeB (N / 2) = true := hcond.2
    have hp : IsPrime112 (N / 2) := (primeB_spec (N / 2)).1 hb
    have hhalf : N - N / 2 = N / 2 := half_self_sub116 N hmod
    have hq : IsPrime112 (N - N / 2) := by simpa [hhalf] using hp
    unfold rC
    exact countPairs112_pos_of_index N (N / 2) (N + 1) (by omega) hp hq (by omega)
  · omega

/-- An exception cannot occur where the self-pairing indicator is 1. -/
theorem diag_one_implies_not_exception116 (N : Nat) (hd : diag113 N = 1) :
    rC N ≠ 0 := by
  have h := diag_one_implies_rep116 N hd
  omega

/-- `excBool115 N = true` gives the real vanishing of `rC N`. -/
theorem excBool_gives_zero116 (N : Nat) (hb : excBool115 N = true) :
    rC N = 0 := by
  unfold excBool115 at hb
  simp only [Bool.and_eq_true] at hb
  exact of_decide_eq_true hb.2

/- ===== 116.2 The pi-type counting function ===== -/

/-- Sum of the self-pairing indicator over 0..N. Structural recursion,
    so every lemma below is a genuine induction. -/
def diagSum116 : Nat -> Nat
  | 0 => diag113 0
  | N + 1 => diagSum116 N + diag113 (N + 1)

theorem diagSum116_succ116 (N : Nat) :
    diagSum116 (N + 1) = diagSum116 N + diag113 (N + 1) := rfl

theorem diagSum116_mono116 (N k : Nat) : diagSum116 N ≤ diagSum116 (N + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
      have hsucc : N + (k + 1) = N + k + 1 := by omega
      rw [hsucc]
      change diagSum116 N ≤ diagSum116 (N + k) + diag113 (N + k + 1)
      omega

/- ===== 116.3 The decomposition: excStep + diag <= 1 ===== -/

/-- **THEOREM 116.C.** The two contributions are mutually exclusive at
    every single position. Real proof using Theorem 116.A and Bool
    reflection; no Classical.choice, no by_contra. -/
theorem excStep_diag_le_one116 (N : Nat) :
    excStep115 N + diag113 N ≤ 1 := by
  have hdle : diag113 N ≤ 1 := diag_le_one113 N
  by_cases hb : excBool115 N = true
  · have hstep : excStep115 N = 1 := by
      unfold excStep115
      simp [hb]
    have hz : rC N = 0 := excBool_gives_zero116 N hb
    have hd0 : diag113 N = 0 := by
      by_cases hd1 : diag113 N = 1
      · have hrep := diag_one_implies_rep116 N hd1
        omega
      · omega
    omega
  · have hstep : excStep115 N = 0 := by
      unfold excStep115
      simp [hb]
    omega

/-- **THEOREM 116.D (strictly stronger unconditional upper bound).**
    Genuine induction over the common recursion. -/
theorem excCount_add_diag_le116 (N : Nat) :
    excCount115 N + diagSum116 N ≤ N + 1 := by
  induction N with
  | zero =>
      change excStep115 0 + diag113 0 ≤ 1
      exact excStep_diag_le_one116 0
  | succ N ih =>
      change (excCount115 N + excStep115 (N + 1)) +
             (diagSum116 N + diag113 (N + 1)) ≤ N + 1 + 1
      have hs := excStep_diag_le_one116 (N + 1)
      omega

theorem sharp_upper116 (N : Nat) :
    excCount115 N ≤ N + 1 - diagSum116 N := by
  have h := excCount_add_diag_le116 N
  omega

/-- `diagSum116` is genuinely positive from N=4 on (kernel-computed
    `diag113 4 = 1`, then monotonicity). -/
theorem diag113_four116 : diag113 4 = 1 := by native_decide

theorem diagSum116_ge_one116 (N : Nat) (hN : 4 ≤ N) :
    1 ≤ diagSum116 N := by
  have hmono := diagSum116_mono116 4 (N - 4)
  have hN' : 4 + (N - 4) = N := by omega
  rw [hN'] at hmono
  have h4 : diagSum116 4 = 1 := by native_decide
  omega

/-- **THEOREM 116.E (strict sharpening, kernel-certified).** The new
    bound is STRICTLY better than Study 115.B's `N+1` on real data. -/
theorem strictly_stronger116 :
    excCount115 32 = 1 ∧ diagSum116 32 = 6 ∧
    excCount115 32 ≤ 33 - diagSum116 32 ∧
    33 - diagSum116 32 < 33 := by
  native_decide

/- ===== 116.4 The sharpened directional gap ===== -/

/-- **THEOREM 116.F (pi-type sparsity forced by an effective rate).**
    Any effective divergence rate forces the pi-type count to be SPARSE
    at the positions `f B`. This is a genuine arithmetic constraint on
    prime distribution, not a meta-level assertion. -/
theorem rate_bounds_diagsum116 (f : Nat -> Nat) (hr : ExcRate115 f) :
    ∀ B, diagSum116 (f B) ≤ f B + 1 - B := by
  intro B
  have h1 := hr B
  have h2 := excCount_add_diag_le116 (f B)
  omega

/-- **THEOREM 116.G.** Even with the sharpened upper bound, the ERH
    engine's `upper < lower` condition cannot be met unconditionally. -/
theorem sharpened_upper_cannot_kill_rate116 (f : Nat -> Nat)
    (hr : ExcRate115 f)
    (hk : ∀ B, f B + 1 - diagSum116 (f B) < B) : False := by
  have h1 := hr 1
  have h2 := excCount_add_diag_le116 (f 1)
  have h3 := hk 1
  omega

/-- **THEOREM 116.H (exact closing threshold / located analytic gap).**
    The precise integer conjunction that WOULD close the engine:
    a positive-density LOWER bound on the exception count, together
    with a LOWER bound on `diagSum116` (a pi-type prime-distribution
    estimate). Their coexistence with Theorem 116.D is impossible. -/
theorem closing_threshold116 (f : Nat -> Nat) (a : Nat) (ha : 0 < a)
    (hl : ∀ B, a * B ≤ excCount115 (f B))
    (hs : ∀ B, f B + 1 - diagSum116 (f B) < a * B) : False := by
  have h1 := hl 1
  have h2 := excCount_add_diag_le116 (f 1)
  have h3 := hs 1
  omega

/-- A scaled version matching the shape of Study 115.D's `hu`. -/
theorem two_bound_squeeze_diagsum116 (f : Nat -> Nat) (err : Nat -> Nat)
    (a b : Nat) (ha : 0 < a)
    (hl : ∀ B, a * B ≤ b * excCount115 (f B))
    (hu : ∀ N, b * (excCount115 N + diagSum116 N) ≤ err N)
    (hs : ∀ B, err (f B) < a * B) : False := by
  have h1 := hl 1
  have h2 := hu (f 1)
  have h3 := hs 1
  have h4 := excCount_add_diag_le116 (f 1)
  have hmul : b * excCount115 (f 1) ≤
      b * (excCount115 (f 1) + diagSum116 (f 1)) := by
    apply Nat.mul_le_mul_left
    omega
  omega

/- ===== 116.5 Frontier ===== -/

def Frontier116 : Prop :=
  (∀ N, diag113 N = 1 → 1 ≤ rC N) ∧
  (∀ N, excStep115 N + diag113 N ≤ 1) ∧
  (∀ N, excCount115 N + diagSum116 N ≤ N + 1) ∧
  (∀ N, excCount115 N ≤ N + 1 - diagSum116 N) ∧
  (∀ (f : Nat -> Nat), ExcRate115 f →
     ∀ B, diagSum116 (f B) ≤ f B + 1 - B) ∧
  (∀ (f : Nat -> Nat) (a : Nat), 0 < a →
     (∀ B, a * B ≤ excCount115 (f B)) →
     (∀ B, f B + 1 - diagSum116 (f B) < a * B) → False) ∧
  (excCount115 32 = 1 ∧ diagSum116 32 = 6) ∧
  (Result2 ↔ StableExc115)

theorem frontier116_compiles : Frontier116 := by
  refine ⟨diag_one_implies_rep116, excStep_diag_le_one116,
          excCount_add_diag_le116, sharp_upper116, ?_, ?_, ?_,
          result2_iff_stable_exc115⟩
  · intro f hr
    exact rate_bounds_diagsum116 f hr
  · intro f a ha hl hs
    exact closing_threshold116 f a ha hl hs
  · exact ⟨strictly_stronger116.1, strictly_stronger116.2.1⟩

/- 116.6 Kernel probes: computed independently, not guessed. -/
def probe116 : List Nat :=
  [ diag113 2, diag113 4, diag113 6, diag113 8,
    diagSum116 2, diagSum116 4, diagSum116 8, diagSum116 32,
    excCount115 32, Gap114 8 1 4 trivialLedge113 ]

theorem probe116_value : probe116 = [0, 1, 1, 0, 0, 1, 2, 6, 1, 7] := by
  native_decide

end GoldbachATG.ParitySplit116
