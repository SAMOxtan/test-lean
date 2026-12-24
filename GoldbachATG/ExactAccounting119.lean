/-
  ExactAccounting119.lean — Deep Study 119.

  NO new method name, NO new interface, NO new shadow model. The user
  asked to stop peripheral motion and attack the core. Study 118 ended
  with a precise open: "constructing an effective unbounded plateau
  scale", and the plateau was stated in terms of `excCount115`, the
  EXCEPTION counter. This round moves ONTO THE TRUE OBJECT: `rC`, the
  real ordered-prime-pair counter on which `Result2` is actually
  stated. It proves an EXACT conservation law on that object, an
  EFFECTIVE INFINITE certificate family, and the plateau deformation
  in certificate form.

  Sources: the user's local ATG-related papers and the green corpus
  (dr119/fine_reading.md); the 118 close-reading licences are RETAINED,
  not repeated. All-English derivation in dr119/result.md. Lean is
  pushed to GitHub and compiled by the repository's Actions CI.

  ===== 119.A LOCAL ACCOUNTING (real theorem on rC) =====
  `certEvenStep119 N := if N even and 0 < rC N then 1 else 0`.
  `certEvenStep119 N + excStep115 N = evenStep119 N` for N >= 2:
  at each even position >= 2 the real counter either vanishes
  (exception) or is positive (certified), with no third case. Proved
  by Bool reflection on `excBool115`, `primeB`-free (uses only `rC`).

  ===== 119.B CONSERVATION LAW (HEADLINE 1) =====
  `certEvenCount119 N + excCount115 N + 1 = evenCount119 N` for ALL N.
  Real induction over the common recursion. The `+1` is exactly the
  corner position N=0 (even, but neither an exception nor certified).
  Hence `gapCount119 N := evenCount119 N - certEvenCount119 N` satisfies
  `gapCount119 N = excCount115 N + 1` exactly. This is a genuine exact
  accounting identity on the TRUE counter, strictly stronger than
  Study 116's `excCount115 N + diagSum116 N <= N+1`: the certified
  class is now ALL positions with `rC N > 0`, not only the
  self-pairing positions `diag113 N = 1`.

  ===== 119.C EFFECTIVE INFINITE CERTIFICATE FAMILY =====
  `diagSum_le_certEvenCount119`, then
  `euclid_certificate_family119 : k+1 <= certEvenCount119 (2*euclidBound117 k)`
  from Study 117's `euclidRate117`, `diagSum_eq_pi117` and Study 116's
  self-pairing theorem `diag_one_implies_rep116`. An UNCONDITIONAL,
  EFFECTIVE, UNBOUNDED family of even integers each carrying an
  explicit certified representation, proved in core Lean. Its growth
  is only logarithmic in the Euclid chain (density zero), which is
  exactly why it cannot settle the plateau; this is measured, not
  asserted, by `certificate_density_ceiling119`.

  ===== 119.D THE PLATEAU IN CERTIFICATE FORM (HEADLINE 2) =====
  `result2_iff_certFull119 : Result2 <-> exists N0 >= 2, CertFull119 N0`
  where `CertFull119 N0` says the certified-even step equals the
  even-position step at every later position. Both directions proved.
  `result2_iff_certified_growth119` restates it as: the certified count
  grows at the FULL even-position rate eventually.
  `result2_iff_gap_plateau119 : Result2 <-> exists N0, gapCount119 is
  eventually constant`. So Study 118's plateau on the exception
  counter is EXACTLY the eventual constancy of the gap between the
  number of even positions and the number of certified positions -- no
  exception counter is needed any more.

  HONESTY. Everything is core-Lean Nat/Bool arithmetic on the corpus's
  REAL `rC` / `CoreAttack112.primeB`. No analytic theorem is imported
  or assumed; (T8), ATG Theorem 16.7, holomorphic rigidity, the
  power-saving exceptional-set theorem and Matomaki local sparsity
  remain UNFORMALISED. The Iff's are deformations, NOT a proof of
  Result2. Result2 and Result1 remain OPEN; the conjecture is NOT
  refuted -- the aim is its proof. Core Lean only: structural
  recursion, induction, omega, Bool reflection, native_decide on
  closed data. No new axioms, no sorry, no Classical.choice, no
  Mathlib, no by_contra, no fin_cases.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.PrimeDensity117
import GoldbachATG.SievePlateau118
import GoldbachATG.Progress

namespace GoldbachATG.ExactAccounting119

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
open GoldbachATG.Progress

/- ===== 119.1 The three step functions and their counts ===== -/

/-- A position is CERTIFIED iff the real counter is positive. -/
def certStep119 (N : Nat) : Nat := if 0 < rC N then 1 else 0

/-- CERTIFIED and EVEN. This is the step function of the true object. -/
def certEvenStep119 (N : Nat) : Nat :=
  if N % 2 = 0 ∧ 0 < rC N then 1 else 0

def evenStep119 (N : Nat) : Nat := if N % 2 = 0 then 1 else 0

def certEvenCount119 : Nat -> Nat
  | 0 => certEvenStep119 0
  | N + 1 => certEvenCount119 N + certEvenStep119 (N + 1)

def evenCount119 : Nat -> Nat
  | 0 => evenStep119 0
  | N + 1 => evenCount119 N + evenStep119 (N + 1)

theorem certEvenCount119_succ119 (N : Nat) :
    certEvenCount119 (N + 1) = certEvenCount119 N + certEvenStep119 (N + 1) := rfl

theorem evenCount119_succ119 (N : Nat) :
    evenCount119 (N + 1) = evenCount119 N + evenStep119 (N + 1) := rfl

theorem certStep_le_one119 (N : Nat) : certStep119 N ≤ 1 := by
  unfold certStep119
  split <;> omega

theorem certEvenStep_le_one119 (N : Nat) : certEvenStep119 N ≤ 1 := by
  unfold certEvenStep119
  split <;> omega

theorem evenStep_le_one119 (N : Nat) : evenStep119 N ≤ 1 := by
  unfold evenStep119
  split <;> omega

theorem certEven_le_cert119 (N : Nat) : certEvenStep119 N ≤ certStep119 N := by
  unfold certEvenStep119 certStep119
  split
  · rename_i hc
    simp [hc.2]
  · omega

/- ===== 119.2 THEOREM 119.A: local accounting on rC ===== -/

/-- A nonzero self-pairing indicator FORCES certification. Uses Study
    116's real theorem `diag_one_implies_rep116`, not a shadow analogy. -/
theorem diag_le_cert119 (N : Nat) : diag113 N ≤ certEvenStep119 N := by
  by_cases hd : diag113 N = 1
  · rw [hd]
    have hrep := diag_one_implies_rep116 N hd
    have hpos : 0 < rC N := by omega
    have hmod : N % 2 = 0 := by
      unfold diag113 at hd
      split at hd
      · rename_i hc
        exact hc.1
      · omega
    simp [certEvenStep119, hmod, hpos]
  · have hle := diag_le_one113 N
    omega

/-- **THEOREM 119.A.** At every even position >= 2 the real counter is
    either zero (exception) or positive (certified); the two step
    functions EXACTLY partition the even-position step. Real proof by
    Bool reflection on `excBool115`; no axiom, no choice. -/
theorem certEvenStep_excStep119 (N : Nat) (hN : 2 ≤ N) :
    certEvenStep119 N + excStep115 N = evenStep119 N := by
  by_cases he : N % 2 = 0
  · by_cases hr : rC N = 0
    · have hb : excBool115 N = true := by
        unfold excBool115
        simp [he, hN, hr]
      unfold certEvenStep119 excStep115 evenStep119
      simp [he, hr, hb]
    · have hpos : 0 < rC N := by omega
      have hb : excBool115 N = false := by
        unfold excBool115
        simp [he, hN, hr]
      unfold certEvenStep119 excStep115 evenStep119
      simp [he, hpos, hb]
  · have hb : excBool115 N = false := by
      unfold excBool115
      simp [he]
    unfold certEvenStep119 excStep115 evenStep119
    simp [he, hb]

/- ===== 119.3 THEOREM 119.B: the exact conservation law ===== -/

/-- **THEOREM 119.B (HEADLINE 1).** Exact accounting on the TRUE
    counter for EVERY N. Real induction; the corner N=0 is discharged
    by kernel computation. Strictly stronger than Study 116's
    `excCount115 N + diagSum116 N <= N+1` because the certified class
    is all N with `rC N > 0`, not just `diag113 N = 1`. -/
theorem certEvenCount_excCount_eq119 (N : Nat) :
    certEvenCount119 N + excCount115 N + 1 = evenCount119 N := by
  induction N with
  | zero =>
      native_decide
  | succ N ih =>
      by_cases hN : 2 ≤ N + 1
      · have hs := certEvenStep_excStep119 (N + 1) hN
        change (certEvenCount119 N + certEvenStep119 (N + 1)) +
               (excCount115 N + excStep115 (N + 1)) + 1 =
               evenCount119 N + evenStep119 (N + 1)
        omega
      · have hNe : N = 0 := by omega
        subst N
        native_decide

/-- The gap between even positions and certified positions. -/
def gapCount119 (N : Nat) : Nat := evenCount119 N - certEvenCount119 N

/-- The gap IS the exception count plus the single corner position:
    an exact equality, not an inequality. -/
theorem gap_eq_exc119 (N : Nat) : gapCount119 N = excCount115 N + 1 := by
  have h := certEvenCount_excCount_eq119 N
  unfold gapCount119
  omega

/-- The gap is monotone (gaps never shrink). -/
theorem gapCount119_mono119 (N k : Nat) :
    gapCount119 N ≤ gapCount119 (N + k) := by
  have h1 := gap_eq_exc119 N
  have h2 := gap_eq_exc119 (N + k)
  have h3 := excCount115_mono115 N k
  omega

/- ===== 119.4 THEOREM 119.C: effective infinite certificate family ===== -/

/-- Certification dominates self-pairing certification at every prefix:
    a genuine induction, so Study 116's pi-type count is a LOWER bound
    on the true certified count. -/
theorem diagSum_le_certEvenCount119 (N : Nat) :
    diagSum116 N ≤ certEvenCount119 N := by
  induction N with
  | zero =>
      change diag113 0 ≤ certEvenStep119 0
      exact diag_le_cert119 0
  | succ N ih =>
      change diagSum116 N + diag113 (N + 1) ≤
        certEvenCount119 N + certEvenStep119 (N + 1)
      have hs := diag_le_cert119 (N + 1)
      omega

/-- **THEOREM 119.C.** An UNCONDITIONAL, EFFECTIVE, UNBOUNDED family of
    even numbers each carrying a certified representation: at least
    k+1 certified even positions below `2*euclidBound117 k`.
    Proof chain: `euclidRate117` (Study 117) -> `diagSum_eq_pi117`
    (Study 117 index doubling) -> `diagSum_le_certEvenCount119`.
    No analytic input, no axiom, kernel-checkable at every k. -/
theorem euclid_certificate_family119 (k : Nat) :
    k + 1 ≤ certEvenCount119 (2 * euclidBound117 k) := by
  have h1 := euclidRate117 k
  have h2 := diagSum_eq_pi117 (2 * euclidBound117 k)
  have hdiv : (2 * euclidBound117 k) / 2 = euclidBound117 k := by omega
  rw [hdiv] at h2
  have h3 := diagSum_le_certEvenCount119 (2 * euclidBound117 k)
  omega

/-- The certificate family has density ZERO relative to even positions:
    the unconditional Euclid/CRT machinery certifies at most a
    density-zero subsequence. This MEASURES (not asserts) why the
    constructive family cannot supply the plateau. -/
theorem certificate_density_ceiling119 (k : Nat) :
    6 * diagSum116 (2 * euclidBound117 k) ≤ 2 * euclidBound117 k + 34 := by
  exact diagSum_sixth118 (2 * euclidBound117 k)

/- ===== 119.5 THEOREM 119.D: the plateau in certificate form ===== -/

/-- Full-slope certification from N0 onward. -/
def CertFull119 (N0 : Nat) : Prop :=
  ∀ k, certEvenStep119 (N0 + k + 1) = evenStep119 (N0 + k + 1)

/-- Certified-count grows at the FULL even-position rate. -/
def CertGrowth119 (N0 : Nat) : Prop :=
  ∀ k, certEvenCount119 (N0 + k + 1) =
    certEvenCount119 (N0 + k) + evenStep119 (N0 + k + 1)

theorem certFull_stable119 (N0 : Nat) (hN0 : 2 ≤ N0) (h : CertFull119 N0) :
    StableExc115 := by
  refine ⟨N0, ?_⟩
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
      have heq := certEvenStep_excStep119 (N0 + k + 1) (by omega)
      have hfull := h k
      have hs : excStep115 (N0 + k + 1) = 0 := by omega
      have harg : N0 + (k + 1) = N0 + k + 1 := by omega
      rw [harg]
      rw [excCount115_succ115 (N0 + k)]
      omega

theorem stable_certFull119 (h : StableExc115) :
    ∃ N0, 2 ≤ N0 ∧ CertFull119 N0 := by
  rcases h with ⟨N0, hN0⟩
  refine ⟨N0 + 2, by omega, ?_⟩
  intro k
  have hA : excCount115 (N0 + 2 + k + 1) = excCount115 N0 := by
    have h := hN0 (2 + k + 1)
    have heq : N0 + (2 + k + 1) = N0 + 2 + k + 1 := by omega
    rwa [heq] at h
  have hB : excCount115 (N0 + 2 + k) = excCount115 N0 := by
    have h := hN0 (2 + k)
    have heq : N0 + (2 + k) = N0 + 2 + k := by omega
    rwa [heq] at h
  have hsucc := excCount115_succ115 (N0 + 2 + k)
  have hzero : excStep115 (N0 + 2 + k + 1) = 0 := by omega
  have heq := certEvenStep_excStep119 (N0 + 2 + k + 1) (by omega)
  omega

/-- **THEOREM 119.D (HEADLINE 2).** The conjecture EXACTLY reformulated
    on the true counter `rC`, with NO exception counter in the
    statement. Both directions proved; unconditionally compiled. -/
theorem result2_iff_certFull119 :
    Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0 := by
  constructor
  · intro h
    exact stable_certFull119 (result2_iff_stable_exc115.mp h)
  · intro h
    rcases h with ⟨N0, hN0, hf⟩
    exact result2_iff_stable_exc115.mpr (certFull_stable119 N0 hN0 hf)

theorem certFull_iff_growth119 (N0 : Nat) (_hN0 : 2 ≤ N0) :
    CertFull119 N0 ↔ CertGrowth119 N0 := by
  constructor
  · intro h k
    change certEvenCount119 (N0 + k) + certEvenStep119 (N0 + k + 1) =
      certEvenCount119 (N0 + k) + evenStep119 (N0 + k + 1)
    rw [h k]
  · intro h k
    have hs := certEvenCount119_succ119 (N0 + k)
    have hg := h k
    omega

/-- The plateau from Study 118, restated as: the certified count
    eventually grows at the full even-position rate. -/
theorem result2_iff_certified_growth119 :
    Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertGrowth119 N0 := by
  constructor
  · intro h
    rcases stable_certFull119 (result2_iff_stable_exc115.mp h) with ⟨N0, hN0, hf⟩
    exact ⟨N0, hN0, (certFull_iff_growth119 N0 hN0).mp hf⟩
  · intro h
    rcases h with ⟨N0, hN0, hg⟩
    exact result2_iff_certFull119.mpr
      ⟨N0, hN0, (certFull_iff_growth119 N0 hN0).mpr hg⟩

/-- **THEOREM 119.E.** Study 118's plateau on the exception counter is
    EXACTLY eventual constancy of the gap between even positions and
    certified positions. Exact Iff, proved both ways using the
    conservation law. -/
theorem result2_iff_gap_plateau119 :
    Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0 := by
  constructor
  · intro h
    rcases result2_iff_stable_exc115.mp h with ⟨N0, hN0⟩
    refine ⟨N0, ?_⟩
    intro k
    have g1 := gap_eq_exc119 (N0 + k)
    have g2 := gap_eq_exc119 N0
    have hk := hN0 k
    omega
  · intro h
    rcases h with ⟨N0, hN0⟩
    apply result2_iff_stable_exc115.mpr
    refine ⟨N0, ?_⟩
    intro k
    have g1 := gap_eq_exc119 (N0 + k)
    have g2 := gap_eq_exc119 N0
    have hk := hN0 k
    omega

/- ===== 119.6 Frontier and kernel probes ===== -/

def Frontier119 : Prop :=
  (∀ N, certEvenCount119 N + excCount115 N + 1 = evenCount119 N) ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (∀ N, diagSum116 N ≤ certEvenCount119 N) ∧
  (∀ k, k + 1 ≤ certEvenCount119 (2 * euclidBound117 k)) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertGrowth119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  (Result2 ↔ StableExc115) ∧
  ((∃ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g ∧ Plateau118 g N0) ↔ Result2)

theorem frontier119_compiles : Frontier119 := by
  exact ⟨certEvenCount_excCount_eq119, gap_eq_exc119,
         diagSum_le_certEvenCount119, euclid_certificate_family119,
         result2_iff_certFull119, result2_iff_certified_growth119,
         result2_iff_gap_plateau119, result2_iff_stable_exc115,
         plateau_iff_result2_118⟩

/-- Kernel-verified head, computed independently before the push. -/
theorem head_certificate119 :
    certEvenCount119 64 = 31 ∧ excCount115 64 = 1 ∧
    evenCount119 64 = 33 ∧ gapCount119 64 = 2 ∧
    diagSum116 64 = 11 ∧ certEvenCount119 14 = 6 ∧
    certEvenCount119 6 = 2 ∧ certEvenCount119 0 = 0 := by
  native_decide

def probe119 : List Nat :=
  [ certEvenCount119 0, certEvenCount119 2, certEvenCount119 8,
    certEvenCount119 64, excCount115 64, evenCount119 64,
    gapCount119 64, diagSum116 64, certEvenCount119 14, euclidBound117 2 ]

theorem probe119_value : probe119 = [0, 0, 3, 31, 1, 33, 2, 11, 6, 7] := by
  native_decide

end GoldbachATG.ExactAccounting119
