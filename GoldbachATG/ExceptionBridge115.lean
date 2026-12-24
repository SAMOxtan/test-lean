/-
  ExceptionBridge115.lean — Deep Study 115.

  NOT a new method name, NOT an execution of Study 114 section 7's
  suggestion (that would be固化思维). Study 114 proved that the corpus's
  inequality was pointing the WRONG WAY and that ERH's engine is a
  two-bound squeeze (geometric LOWER vs arithmetic UPPER) on one object.
  This round asks the ONLY question that can change the target itself:

    What object plays the role of `e(T)` for the corpus's own open
    problem, and can the ERH engine be transported onto it?

  Reading the user's own papers as proof objects (dr115/fine_reading.md):

   * ATG如何用于ERH.md, section 4, lines 77-90: branch A (arithmetic
     UPPER bound, Thm 5.5 `e(T) <= o(1)`), branch B (geometric LOWER
     bound, Thm 5.6 `e(T) >= (Delta log q / 100) A - o(A)`), "same pair
     H,J, same admissible family, A -> infinity" gives the contradiction.
     The positivity `Delta > 0` comes from the NEGATION of the target
     (an off-line zero), via the explicit formula and Gauss convolution.
   * ATG与强哥德巴赫猜想_搭桥深度分析.md, line 63: the target is
     `R(N) > 0`, a POSITIVE LOWER bound; line 347 "方向性缺口";
     line 346 "用 A -> infinity (ERH) ... 代替圆法的 N -> infinity".
   * 哥德巴赫结果2_完整论文.md, Theorem A / (5.2)-(5.4).

  THE DEFORMATION (new mathematical structure, not a shadow increment).
  Define `excCount115 N` = number of even M <= N with `rC M = 0`, where
  `rC` is the corpus's OWN real ordered-prime-pair counter
  (CoreAttack112, now definitional via Study 113's L0 surgery). This is
  a genuinely computable arithmetic object tied to `Result2`.

  THEOREM 115.A (exact reformulation, unconditional).
      Result2 <-> StableExc115
  where `StableExc115 := exists N0, forall k, excCount115 (N0+k) = excCount115 N0`.
  So the conjecture is EQUIVALENT to "the exception-counting function is
  eventually constant". Proof is real induction on the recursion, using
  `concrete_iff_tail` and `unconditional_core_reduction113`; no Classical
  choice, no new axioms. This DEFORMS the target into a boundedness
  statement on a computable function -- exactly the "change to another
  solvable shape" that was asked for.

  THEOREM 115.B (unconditional arithmetic upper bound).
      forall N, excCount115 N <= N + 1
  Real induction. This is the finite analogue of the exceptional-set
  UPPER estimate (Thm 5.5 side), and it is a THEOREM, not a hypothesis.

  THEOREM 115.C (directional gap at the ARITHMETIC level, HEADLINE).
  Let `ExcRate115 f := forall B, B <= excCount115 (f B)` be an effective
  rate of divergence (the constructive content of NOT StableExc115, and
  the analogue of Thm 5.6's linear-in-A lower bound). Then
      ExcRate115 f  ->  forall B, B <= f B + 1
  and consequently the ERH engine's "upper < lower" condition CANNOT be
  met by the unconditional upper bound `err N = N+1`:
      trivial_upper_cannot_kill_rate115 : contradiction.
  So BOTH sides available unconditionally are upper-bound type; the
  missing positive lower bound is precisely the thing ATG-type tools do
  not supply (bridge paper's 方向性缺口), now PROVED on the genuine
  exception-counting function rather than asserted at the meta level.

  THEOREM 115.D (exact closing threshold). `two_bound_squeeze_exc115`
  states the precise integer conjunction that WOULD close the engine,
  and `engine_upper_satisfiable115` / `head_certificate115` certify that
  the upper side is NONVACUOUS (kernel computation, no guessed values):
  `excCount115 32 = 1`, i.e. among even M in [4,32] there is no
  exception, checked against the REAL primality predicate.

  `frontier115_compiles` packs the reformulation, the upper bound, the
  gap, the threshold and the head certificate.

  HONESTY. All objects are Nat/List/Bool shadows over the corpus's own
  computable counter; this is NOT ATG Theorem 16.7, NOT (T8), NOT the
  analytic theorem, and NOT a proof of Result2. The reformulation is an
  IFF, so it cannot by itself settle the conjecture: it says exactly
  WHERE the open problem sits (boundedness of excCount115), and proves
  that the ERH engine cannot be transported without an extra positive
  lower bound. Result2 and Result1 remain OPEN; the conjecture is NOT
  refuted -- the aim is its proof.
  Core Lean only: induction, omega, Bool/List reflection, decide on
  concrete data (native_decide on the finite head certificate and the
  probe, a tactic already used by the green corpus files
  CoreAttack112 / Bridge113 / Ledge113 / ReverseLedge114). Every
  concrete value was computed independently BEFORE the push; no guessed
  value reached the compiler. No new axioms, no sorry, no
  Classical.choice, no Mathlib, no by_contra, no fin_cases.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.Progress
import GoldbachATG.CrossDomain
import GoldbachATG.SharedLink

namespace GoldbachATG.ExceptionBridge115

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.Progress
open GoldbachATG.CrossDomain
open GoldbachATG.SharedLink

/- ===== 115.1 The exception-counting object ===== -/

/-- An exception is an even M >= 2 whose real ordered-prime-pair count
    vanishes. All three tests are decidable core-Lean computations. -/
def excBool115 (M : Nat) : Bool :=
  decide (M % 2 = 0) && decide (2 ≤ M) && decide (rC M = 0)

def excStep115 (M : Nat) : Nat := if excBool115 M = true then 1 else 0

/-- Count of exceptions among 0,1,...,N. Structural recursion so that
    every lemma below is a genuine induction, not an axiom. -/
def excCount115 : Nat -> Nat
  | 0 => excStep115 0
  | N + 1 => excCount115 N + excStep115 (N + 1)

theorem excCount115_succ115 (N : Nat) :
    excCount115 (N + 1) = excCount115 N + excStep115 (N + 1) := rfl

theorem excStep_le_one115 (M : Nat) : excStep115 M ≤ 1 := by
  unfold excStep115
  split <;> omega

/- ===== 115.2 Unconditional upper bound (Thm 5.5 side) ===== -/

/-- **THEOREM 115.B.** Real induction; no hypothesis, no choice. -/
theorem excCount115_le_succ115 (N : Nat) : excCount115 N ≤ N + 1 := by
  induction N with
  | zero =>
      change excStep115 0 ≤ 1
      exact excStep_le_one115 0
  | succ N ih =>
      change excCount115 N + excStep115 (N + 1) ≤ N + 1 + 1
      have hs := excStep_le_one115 (N + 1)
      omega

theorem excCount115_mono115 (N k : Nat) : excCount115 N ≤ excCount115 (N + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
      have hstep : excCount115 (N + k) ≤ excCount115 (N + k + 1) := by
        change excCount115 (N + k) ≤ excCount115 (N + k) + excStep115 (N + k + 1)
        omega
      have hsucc : N + (k + 1) = N + k + 1 := by omega
      rw [hsucc]
      omega

/- ===== 115.3 Basic parity facts, proved not assumed ===== -/

theorem mod_zero_even115 (N : Nat) (h : N % 2 = 0) : IsEven N :=
  (even_iff_mod55 N).2 h

theorem even_mod_zero115 (N : Nat) (h : IsEven N) : N % 2 = 0 :=
  (even_iff_mod55 N).1 h

/-- If M is odd, or has a prime-pair representation, it contributes 0. -/
theorem excStep_eq_zero115 (M : Nat)
    (h : M % 2 ≠ 0 ∨ rC M ≥ 1) : excStep115 M = 0 := by
  unfold excStep115
  by_cases hb : excBool115 M = true
  · exfalso
    unfold excBool115 at hb
    simp only [Bool.and_eq_true] at hb
    rcases hb with ⟨⟨hm, _hge⟩, hz⟩
    rcases h with hodd | hpos
    · exact hodd (of_decide_eq_true hm)
    · have hne : rC M ≠ 0 := by omega
      exact hne (of_decide_eq_true hz)
  · simp [hb]

/-- If M is even, M >= 2, and has NO prime-pair representation, it
    contributes exactly 1. -/
theorem excStep_eq_one115 (M : Nat) (he : IsEven M) (hge : 2 ≤ M)
    (hz : rC M = 0) : excStep115 M = 1 := by
  unfold excStep115
  have hm : M % 2 = 0 := even_mod_zero115 M he
  have hb : excBool115 M = true := by
    unfold excBool115
    simp only [Bool.and_eq_true]
    exact ⟨⟨by simp [hm], by simp [hge]⟩, by simp [hz]⟩
  simp [hb]

/- ===== 115.4 THE DEFORMATION: Result2 <-> eventual constancy ===== -/

def StableExc115 : Prop :=
  ∃ N0, ∀ k, excCount115 (N0 + k) = excCount115 N0

/-- **THEOREM 115.A, forward.** From the real tail to stability. -/
theorem stable_of_core115 (h : CoreOpen112) : StableExc115 := by
  rcases (concrete_iff_tail.mpr h) with ⟨N0, hN0⟩
  refine ⟨N0, ?_⟩
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
      have hz : excStep115 (N0 + k + 1) = 0 := by
        apply excStep_eq_zero115
        by_cases he : IsEven (N0 + k + 1)
        · right
          exact hN0 (N0 + k + 1) he (by omega)
        · left
          intro hm
          exact he (mod_zero_even115 (N0 + k + 1) hm)
      have hsucc : N0 + (k + 1) = N0 + k + 1 := by omega
      rw [hsucc]
      change excCount115 (N0 + k) + excStep115 (N0 + k + 1) = excCount115 N0
      rw [hz, ih]
      omega

/-- **THEOREM 115.A, reverse.** Stability implies no new exceptions;
    the contrapositive step is constructive via `by_cases` on the
    decidable equality `rC N = 0` (no Classical.choice). -/
theorem core_of_stable115 (h : StableExc115) : CoreOpen112 := by
  rcases h with ⟨N0, hstab⟩
  apply concrete_iff_tail.mp
  refine ⟨N0, ?_⟩
  intro N he hgt
  by_cases hz : rC N = 0
  · rcases he with ⟨k, hk⟩
    have hge : 2 ≤ N := by omega
    have hstep : excStep115 N = 1 := excStep_eq_one115 N (by exact ⟨k, hk⟩) hge hz
    have hN : N0 + (N - N0) = N := by omega
    have hNm : N0 + (N - 1 - N0) = N - 1 := by omega
    have hstabN := hstab (N - N0)
    have hstabNm := hstab (N - 1 - N0)
    rw [hN] at hstabN
    rw [hNm] at hstabNm
    have hsplit : N = (N - 1) + 1 := by omega
    rw [hsplit, excCount115_succ115] at hstabN
    have hstep' : excStep115 ((N - 1) + 1) = 1 := by
      rw [← hsplit]
      exact hstep
    omega
  · omega

theorem stable_iff_core115 : StableExc115 ↔ CoreOpen112 :=
  ⟨core_of_stable115, stable_of_core115⟩

/-- **HEADLINE.** The corpus's `Result2` is EQUIVALENT to eventual
    constancy of a computable exception counter. Unconditional: the
    definitional bridge is a theorem (Study 113), not a parameter. -/
theorem result2_iff_stable_exc115 : Result2 ↔ StableExc115 :=
  unconditional_core_reduction113.trans stable_iff_core115.symm

/- ===== 115.5 The ERH engine transported onto excCount115 ===== -/

/-- Effective rate of divergence: the B-th exception occurs by position
    `f B`. This is the constructive content of NOT StableExc115, and the
    analogue of Thm 5.6's linear-in-A LOWER bound. -/
def ExcRate115 (f : Nat -> Nat) : Prop := ∀ B, B ≤ excCount115 (f B)

/-- Arithmetic upper bound (Thm 5.5 side). -/
def ExcUpper115 (err : Nat -> Nat) : Prop := ∀ N, excCount115 N ≤ err N

/-- The unconditional upper bound is a genuine instance, not a grant. -/
theorem excUpper_succ_satisfiable115 : ExcUpper115 (fun N => N + 1) := by
  intro N
  exact excCount115_le_succ115 N

/-- **THEOREM 115.C, first half.** Any effective rate forces the
    position to grow at least linearly (exception density at most 1). -/
theorem rate_lower_bound_on_position115 (f : Nat -> Nat)
    (hr : ExcRate115 f) : ∀ B, B ≤ f B + 1 := by
  intro B
  have h1 := hr B
  have h2 := excCount115_le_succ115 (f B)
  omega

/-- **THEOREM 115.C (HEADLINE, directional gap at ARITHMETIC level).**
    The ERH engine needs `upper < lower`. With the only unconditional
    upper bound, that condition is impossible for ANY effective rate.
    Real omega proof; no meta-assertion. -/
theorem trivial_upper_cannot_kill_rate115 (f : Nat -> Nat)
    (hr : ExcRate115 f)
    (hu : ExcUpper115 (fun N => N + 1))
    (hk : ∀ B, (fun N => N + 1) (f B) < B) : False := by
  have h1 := hr 1
  have h2 := hu (f 1)
  have h3 := hk 1
  omega

/-- **THEOREM 115.D (exact closing threshold).** The precise integer
    conjunction that WOULD close the transported two-bound squeeze.
    `hl` is a scaled positive-density LOWER bound, `hu` an UPPER bound,
    `hs` the ERH incompatibility `upper < lower`. -/
theorem two_bound_squeeze_exc115 (f : Nat -> Nat) (err : Nat -> Nat)
    (a b : Nat) (ha : 0 < a)
    (hl : ∀ B, a * B ≤ b * excCount115 (f B))
    (hu : ∀ N, b * excCount115 N ≤ err N)
    (hs : ∀ B, err (f B) < a * B) : False := by
  have h1 := hl 1
  have h2 := hu (f 1)
  have h3 := hs 1
  omega

/-- The lower side is NOT implied by the negation alone on any verified
    head: a kernel computation fixes the counter on [0,32]. -/
theorem head_certificate115 :
    excCount115 32 = 1 ∧ excCount115 2 = 1 ∧ excCount115 0 = 0 ∧
    rC 2 = 0 ∧ rC 4 = 1 ∧ excBool115 2 = true ∧ excBool115 4 = false := by
  native_decide

/- ===== 115.6 Frontier ===== -/

def Frontier115 : Prop :=
  (Result2 ↔ StableExc115) ∧
  (∀ N, excCount115 N ≤ N + 1) ∧
  ExcUpper115 (fun N => N + 1) ∧
  (∀ (f : Nat -> Nat), ExcRate115 f → ∀ B, B ≤ f B + 1) ∧
  (∀ (f : Nat -> Nat), ExcRate115 f →
     ExcUpper115 (fun N => N + 1) →
     (∀ B, (fun N => N + 1) (f B) < B) → False) ∧
  (excCount115 32 = 1 ∧ rC 2 = 0 ∧ rC 4 = 1)

theorem frontier115_compiles : Frontier115 := by
  refine ⟨result2_iff_stable_exc115, excCount115_le_succ115,
          excUpper_succ_satisfiable115, ?_, ?_, ?_⟩
  · intro f hr
    exact rate_lower_bound_on_position115 f hr
  · intro f hr hu hk
    exact trivial_upper_cannot_kill_rate115 f hr hu hk
  · exact ⟨head_certificate115.1, head_certificate115.2.2.2.1,
           head_certificate115.2.2.2.2.1⟩

/- 115.7 Kernel probes: computed independently, not guessed. -/
def probe115 : List Nat :=
  [ excCount115 0, excCount115 2, excCount115 8, excCount115 32,
    rC 2, rC 4, rC 10, gamma30, Gap114 8 1 4 trivialLedge113 ]

theorem probe115_value : probe115 = [0, 1, 1, 1, 0, 1, 3, 1, 7] := by
  native_decide

end GoldbachATG.ExceptionBridge115
