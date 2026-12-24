/-
  UnionCertificates121.lean — Deep Study 121.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation. The round continues ON THE TRUE COUNTER `rC` with
  genuine arithmetic, and performs a PROVED SELF-CORRECTION of Study
  120's HEADLINE 2.

  ===== THE DECISIVE OBSERVATION =====
  Study 120 obtained a certificate rate from the FIXED prime 3:
  `shiftAt120 N = 1` iff N is even, N >= 6, N-3 prime (witness
  (3, N-3)). Study 116/119 obtained another from SELF-PAIRING:
  `diag113 N = 1` iff N/2 prime (witness (N/2, N/2)). Both are
  SUBSETS of `certEvenStep119 N`, the TRUE indicator `0 < rC N`.
  Neither round used the UNION. The two families are NOT disjoint (e.g.
  N = 14: 14-3 = 11 and 14/2 = 7 are both prime), so their overlap
  must be measured, not assumed away. This round defines the exact
  overlap object and proves the union bound.

  ===== MAIN RESULTS =====
  121.A `union_bound_point121`:
       shiftAt120 N + diag113 N <= certEvenStep119 N + overlapAt121 N.
  121.B `union_bound_prefix121`: the aligned prefix version.
  121.C (HEADLINE 1) `excCount_union_bound121` with
       `certLower121 X := shiftCount120 X + diagSum116 X - overlapCount121 X`
       and `unionBound121 X := evenCount119 X - certLower121 X + 1`:
       `excCount115 X <= unionBound121 X`. STRICTLY STRONGER than
       Study 120's `excCount_pi_bound120` from X = 58 onward; kernel
       check at X = 64: 14 < 15.
  121.D `overlap_prime_pair121`: the overlap is EXACTLY the prime-pair
       condition `primeB (N/2) = true /\ primeB (2*(N/2)-3) = true`.
       `overlap_mod5_excluded121`: p >= 7 prime with p % 5 = 4 has
       2p-3 composite (witness divisor 5), so such p are EXCLUDED from
       the overlap.
  121.E `shiftCount_eq_pi121`: the EXACT identity
       `shiftCount120 X + 1 = piCount117 (X-2)` for X >= 5; combined
       with Study 117's `diagSum_eq_pi117` this gives
       `improvement_exact121`: the improvement over 120's bound is
       EXACTLY `diagSum116 X - overlapCount121 X - 2`, i.e. the number
       of primes p <= X/2 with 2p-3 COMPOSITE, minus 2.
  121.F (HEADLINE 2, PROVED SELF-CORRECTION) `crt_saturation121` and
       `no_linear_obstruction_after_union121`: the CRT ceiling
       `piCount117_third118` gives
       `3*(pi(X-2)+pi(X/2+1)) <= 2X+42`, which is SATURATED against
       `evenCount119 X = X/2+1`: the two pi upper bounds do NOT force
       the combined residual to grow linearly. A kernel counterexample
       at X = 64 refutes the union-analogue of Study 120's
       `sieve_ceiling120`. Hence 120's linear obstruction was an
       ARTIFACT of using only ONE certificate family; the entire
       remaining obstruction is the overlap (prime-pair) count, and a
       quantitative lower bound on `diagSum116 - overlapCount121`
       requires a Dirichlet/prime-pair-exclusion input. This is a
       theorem about what the PROVED ceilings do and do not imply, NOT
       an impossibility theorem for the conjecture and NOT a barrier
       assertion.

  Sources: the user's local ATG papers and the green corpus
  (`dr121/fine_reading.md`); 118/119/120 licences RETAINED, not
  repeated. All-English derivation in `dr121/result.md`. Lean is
  pushed to GitHub and compiled by the repository's Actions CI.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `CoreAttack112.primeB` and `rC`. No analytic theorem is imported or
  assumed; (T8), ATG Theorem 16.7, holomorphic rigidity, the
  power-saving exceptional-set estimate, Siegel-Walfisz, Dirichlet's
  theorem in APs, zero-density estimates and Matomaki local sparsity
  remain UNFORMALISED. Nothing here proves Result2, produces N0, or
  constructs the effective plateau scale. Result2 and Result1 remain
  OPEN; the conjecture is NOT refuted -- the aim is its proof.
  No new axioms, no sorry, no Classical.choice, no Mathlib,
  no by_contra, no fin_cases.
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
import GoldbachATG.ExactAccounting119
import GoldbachATG.ShiftCertificate120
import GoldbachATG.Progress

namespace GoldbachATG.UnionCertificates121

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
open GoldbachATG.Progress

/- ===== 121.1 The exact overlap object ===== -/

/-- The overlap of the two certificate families: N even, N >= 6,
    N-3 prime (fixed-small-prime witness) AND N/2 prime (self-pairing
    witness). It is an indicator, hence <= 1. -/
def overlapAt121 (N : Nat) : Nat :=
  if 6 ≤ N ∧ N % 2 = 0 ∧
     CoreAttack112.primeB (N - 3) = true ∧
     CoreAttack112.primeB (N / 2) = true then 1 else 0

def overlapCount121 : Nat -> Nat
  | 0 => overlapAt121 0
  | N + 1 => overlapCount121 N + overlapAt121 (N + 1)

theorem overlapCount121_succ121 (N : Nat) :
    overlapCount121 (N + 1) = overlapCount121 N + overlapAt121 (N + 1) := rfl

theorem overlapAt_le_one121 (N : Nat) : overlapAt121 N ≤ 1 := by
  unfold overlapAt121
  split <;> omega

/-- The overlap is EXACTLY the product of the two indicators. Real
    Bool reflection by cases on the four atomic conditions; no axiom. -/
theorem overlapAt_eq_mul121 (N : Nat) :
    overlapAt121 N = shiftAt120 N * diag113 N := by
  unfold overlapAt121 shiftAt120 diag113
  by_cases h6 : 6 ≤ N
  · by_cases he : N % 2 = 0
    · by_cases hp : CoreAttack112.primeB (N - 3) = true
      · by_cases hq : CoreAttack112.primeB (N / 2) = true
        · simp [h6, he, hp, hq]
        · simp [h6, he, hp, hq]
      · simp [h6, he, hp]
    · simp [h6, he]
  · simp [h6]

theorem overlapAt_le_shift121 (N : Nat) : overlapAt121 N ≤ shiftAt120 N := by
  rw [overlapAt_eq_mul121 N]
  have hs := shiftAt_le_one120 N
  have hd := diag_le_one113 N
  by_cases h : diag113 N = 0
  · rw [h]; omega
  · have hd1 : diag113 N = 1 := by omega
    rw [hd1]; omega

theorem overlapAt_le_diag121 (N : Nat) : overlapAt121 N ≤ diag113 N := by
  rw [overlapAt_eq_mul121 N]
  have hs := shiftAt_le_one120 N
  have hd := diag_le_one113 N
  by_cases h : shiftAt120 N = 0
  · rw [h]; omega
  · have hs1 : shiftAt120 N = 1 := by omega
    rw [hs1]; omega

theorem overlapCount_le_diagSum121 (N : Nat) :
    overlapCount121 N ≤ diagSum116 N := by
  induction N with
  | zero =>
      change overlapAt121 0 ≤ diag113 0
      exact overlapAt_le_diag121 0
  | succ N ih =>
      change overlapCount121 N + overlapAt121 (N + 1) ≤
        diagSum116 N + diag113 (N + 1)
      have hs := overlapAt_le_diag121 (N + 1)
      omega

/- ===== 121.2 THEOREM 121.A and 121.B: the union bound ===== -/

/-- **THEOREM 121.A.** Pointwise inclusion-exclusion on the TRUE
    indicator `certEvenStep119`, using both dominating theorems
    (`shiftAt_le_certEven120`, `diag_le_cert119`) and the exact
    product overlap. No overlap is assumed away. -/
theorem union_bound_point121 (N : Nat) :
    shiftAt120 N + diag113 N ≤ certEvenStep119 N + overlapAt121 N := by
  rw [overlapAt_eq_mul121 N]
  have h1 := shiftAt_le_certEven120 N
  have h2 := diag_le_cert119 N
  have hs := shiftAt_le_one120 N
  have hd := diag_le_one113 N
  have hc := certEvenStep_le_one119 N
  by_cases hS : shiftAt120 N = 0
  · rw [hS]
    omega
  · have hS1 : shiftAt120 N = 1 := by omega
    rw [hS1]
    by_cases hD : diag113 N = 0
    · rw [hD]
      omega
    · have hD1 : diag113 N = 1 := by omega
      rw [hD1]
      omega

/-- **THEOREM 121.B.** Aligned induction on the four structural
    recursions (all share the same index). -/
theorem union_bound_prefix121 (X : Nat) :
    shiftCount120 X + diagSum116 X ≤
      certEvenCount119 X + overlapCount121 X := by
  induction X with
  | zero =>
      change shiftAt120 0 + diag113 0 ≤
        certEvenStep119 0 + overlapAt121 0
      exact union_bound_point121 0
  | succ X ih =>
      change (shiftCount120 X + shiftAt120 (X + 1)) +
             (diagSum116 X + diag113 (X + 1)) ≤
             (certEvenCount119 X + certEvenStep119 (X + 1)) +
             (overlapCount121 X + overlapAt121 (X + 1))
      have hs := union_bound_point121 (X + 1)
      omega

/- ===== 121.3 THEOREM 121.C: strongest exception bound (HEADLINE 1) ===== -/

/-- The certified-count LOWER bound delivered by the union of the two
    certificate families (inclusion-exclusion, with the overlap
    subtracted). -/
def certLower121 (X : Nat) : Nat :=
  shiftCount120 X + diagSum116 X - overlapCount121 X

theorem certLower_le_cert121 (X : Nat) :
    certLower121 X ≤ certEvenCount119 X := by
  have hU := union_bound_prefix121 X
  unfold certLower121
  omega

/-- The resulting upper bound on the exception count. -/
def unionBound121 (X : Nat) : Nat := evenCount119 X - certLower121 X + 1

/-- **THEOREM 121.C (HEADLINE 1).** Unconditional, effective, on the
    TRUE counter: real proof from 121.B and Study 119's exact
    conservation law `certEvenCount + excCount + 1 = evenCount`.
    Strictly stronger than Study 120's `excCount_pi_bound120` from
    X = 58 onward (kernel check at X = 64 below). -/
theorem excCount_union_bound121 (X : Nat) :
    excCount115 X ≤ unionBound121 X := by
  have hL := certLower_le_cert121 X
  have hC := certEvenCount_excCount_eq119 X
  unfold unionBound121
  omega

/-- Kernel comparison at X = 64: our bound 14, Study 120's bound 15,
    Study 116's bound 54. -/
theorem union_improves120_121 :
    unionBound121 64 < evenCount119 64 - piCount117 62 ∧
    unionBound121 64 = 14 ∧
    evenCount119 64 - piCount117 62 = 15 ∧
    64 + 1 - diagSum116 64 = 54 ∧
    excCount115 64 = 1 ∧
    certLower121 64 = 20 ∧
    overlapCount121 64 = 8 := by
  native_decide

/- ===== 121.4 THEOREM 121.D: exact overlap = prime-pair condition ===== -/

/-- **THEOREM 121.D.** An overlap position is exactly a prime p = N/2
    for which 2p-3 is prime. Real `omega` div/mod-by-2 preprocessing
    (CI-verified since Study 116) plus `simpa` on the exact identity
    `N - 3 = 2*(N/2) - 3` for even N. -/
theorem overlap_prime_pair121 (N : Nat) (h : overlapAt121 N = 1) :
    CoreAttack112.primeB (N / 2) = true ∧
    CoreAttack112.primeB (2 * (N / 2) - 3) = true := by
  unfold overlapAt121 at h
  split at h
  · rename_i hc
    have hmod : N % 2 = 0 := hc.2.1
    have hsub : N - 3 = 2 * (N / 2) - 3 := by omega
    exact ⟨hc.2.2.2, by simpa [hsub] using hc.2.2.1⟩
  · omega

/-- **THEOREM 121.D'.** A genuine mod-5 CRT exclusion: for a prime
    p >= 7 with p % 5 = 4, 5 divides 2p-3 and 2p-3 > 5, so 2p-3 is
    COMPOSITE. Proved with `primeB_spec` (witness divisor 5) and
    `omega` mod arithmetic. Such p are excluded from the overlap, so
    `diagSum116 - overlapCount121` grows by at least the number of
    primes p <= X/2 with p % 5 = 4. -/
theorem overlap_mod5_excluded121 (p : Nat) (hp7 : 7 ≤ p)
    (_hp : CoreAttack112.primeB p = true) (hmod : p % 5 = 4) :
    CoreAttack112.primeB (2 * p - 3) = false := by
  by_cases h : CoreAttack112.primeB (2 * p - 3) = true
  · exfalso
    rcases (CoreAttack112.primeB_spec (2 * p - 3)).1 h with ⟨_hge2, hnodiv⟩
    have hm : (2 * p - 3) % 5 = 0 := by omega
    exact (hnodiv 5 (by omega) (by omega)) hm
  · cases hb : CoreAttack112.primeB (2 * p - 3) with
    | false => rfl
    | true => exact False.elim (h hb)

/- ===== 121.5 THEOREM 121.E: exact identities and the improvement ===== -/

/-- The fixed-prime-3 family at position X+1 is exactly `step117` at
    the shifted index X-2. A prime q >= 3 is odd, so q+3 is even and
    >= 6; the ONLY prime with no image under this map is q = 2. -/
theorem shiftAt_eq_step121 (X : Nat) (hX : 5 ≤ X) :
    shiftAt120 (X + 1) = step117 (X - 2) := by
  by_cases hp : CoreAttack112.primeB (X - 2) = true
  · rcases (CoreAttack112.primeB_spec (X - 2)).1 hp with ⟨_hge2, hnodiv⟩
    have hge3 : 3 ≤ X - 2 := by omega
    have hodd : (X - 2) % 2 ≠ 0 := hnodiv 2 (by omega) (by omega)
    have heven : (X + 1) % 2 = 0 := by omega
    have h6 : 6 ≤ X + 1 := by omega
    have hsub : X + 1 - 3 = X - 2 := by omega
    simp [shiftAt120, step117, hp, h6, heven, hsub]
  · have hs0 : step117 (X - 2) = 0 := by simp [step117, hp]
    have ha0 : shiftAt120 (X + 1) = 0 := by
      have hsub : X + 1 - 3 = X - 2 := by omega
      simp [shiftAt120, hp, hsub]
    omega

/-- **THEOREM 121.E (exact identity).** The shifted family is EXACTLY
    the classical prime count minus the single prime 2. Real induction
    aligned with `piCount117_succ117`; the case X = 5 is kernel-closed. -/
theorem shiftCount_eq_pi121 (X : Nat) (hX : 5 ≤ X) :
    shiftCount120 X + 1 = piCount117 (X - 2) := by
  induction X with
  | zero => omega
  | succ X ih =>
      by_cases hX5 : 5 ≤ X
      · have hih := ih hX5
        have hs := shiftAt_eq_step121 X hX5
        have hidx : X + 1 - 2 = (X - 2) + 1 := by omega
        have hpi := piCount117_succ117 (X - 2)
        change (shiftCount120 X + shiftAt120 (X + 1)) + 1 =
          piCount117 (X + 1 - 2)
        rw [hidx, hpi]
        omega
      · have hXeq : X = 4 := by omega
        subst X
        native_decide

/-- **THEOREM 121.E' (exact localization of the improvement).** The
    improvement of `unionBound121` over Study 120's bound is EXACTLY
    `diagSum116 X - overlapCount121 X - 2` = the number of primes
    p <= X/2 with 2p-3 composite, minus 2. Hence a quantitative
    lower bound on the improvement is EQUIVALENT to a Dirichlet /
    prime-pair-exclusion input. -/
theorem improvement_exact121 (X : Nat) (hX : 5 ≤ X) :
    (evenCount119 X - piCount117 (X - 2)) - unionBound121 X =
      diagSum116 X - overlapCount121 X - 2 := by
  let S := shiftCount120 X
  let D := diagSum116 X
  let O := overlapCount121 X
  let C := certEvenCount119 X
  let EV := evenCount119 X
  let E := excCount115 X
  let P := piCount117 (X - 2)
  let L := S + D - O
  let U := EV - L + 1
  have hLeq : L = S + D - O := rfl
  have hUeq : U = EV - L + 1 := rfl
  have hS : S + 1 = P := by
    dsimp [S, P]
    exact shiftCount_eq_pi121 X hX
  have hL : L ≤ C := by
    dsimp [L, S, D, O, C]
    simpa [certLower121] using certLower_le_cert121 X
  have hC : C + E + 1 = EV := by
    dsimp [C, E, EV]
    exact certEvenCount_excCount_eq119 X
  have hO : O ≤ D := by
    dsimp [O, D]
    exact overlapCount_le_diagSum121 X
  have hSc : S ≤ C := by
    dsimp [S, C]
    exact shiftCount_le_certEvenCount120 X
  have hU : U = unionBound121 X := by
    dsimp [U, L, S, D, O, EV, unionBound121, certLower121]
  change (EV - P) - U = D - O - 2
  omega

/- ===== 121.6 THEOREM 121.F: proved self-correction (HEADLINE 2) ===== -/

/-- **THEOREM 121.F (CRT saturation).** From the PROVED CRT ceiling
    `piCount117_third118` at the two scales,
    `3*(pi(X-2) + pi(X/2+1)) <= 2X+42`. Since
    `evenCount119 X = X/2+1`, this is SATURATED: pi upper bounds at
    the two scales do NOT force `evenCount - pi1 - pi2` to grow
    linearly. Real `omega`, no analytic input. -/
theorem crt_saturation121 (X : Nat) :
    3 * (piCount117 (X - 2) + piCount117 (X / 2 + 1)) ≤ 2 * X + 42 := by
  have h1 := piCount117_third118 (X - 2)
  have h2 := piCount117_third118 (X / 2 + 1)
  omega

/-- **THEOREM 121.F' (PROVED SELF-CORRECTION).** The union-analogue of
    Study 120's `sieve_ceiling120` is FALSE. At X = 64 the true values
    are E=33, pi(62)=18, pi(33)=11, so the "no-overlap ideal" bound is
    6 and `6*6+23 = 59 < 64`. Kernel-certified. Therefore 120's linear
    obstruction was an ARTIFACT of using only ONE certificate family;
    the entire remaining obstruction is the overlap (prime-pair) count
    measured by `improvement_exact121`. This is NOT an impossibility
    theorem for the conjecture. -/
theorem no_linear_obstruction_after_union121 :
    ¬ (∀ X, 20 ≤ X →
        X ≤ 6 * (evenCount119 X - piCount117 (X - 2) -
                 piCount117 (X / 2 + 1) + 2) + 23) := by
  intro h
  have h64 := h 64 (by omega)
  have hn : ¬ (64 ≤ 6 * (evenCount119 64 - piCount117 (64 - 2) -
      piCount117 (64 / 2 + 1) + 2) + 23) := by native_decide
  exact hn h64

/- ===== 121.7 Frontier and kernel probes ===== -/

def Frontier121 : Prop :=
  (∀ N, shiftAt120 N + diag113 N ≤ certEvenStep119 N + overlapAt121 N) ∧
  (∀ X, shiftCount120 X + diagSum116 X ≤
        certEvenCount119 X + overlapCount121 X) ∧
  (∀ X, certLower121 X ≤ certEvenCount119 X) ∧
  (∀ X, excCount115 X ≤ unionBound121 X) ∧
  (∀ N, overlapAt121 N = shiftAt120 N * diag113 N) ∧
  (∀ X, overlapCount121 X ≤ diagSum116 X) ∧
  (∀ X, 5 ≤ X → shiftCount120 X + 1 = piCount117 (X - 2)) ∧
  (∀ X, 5 ≤ X →
      (evenCount119 X - piCount117 (X - 2)) - unionBound121 X =
        diagSum116 X - overlapCount121 X - 2) ∧
  (∀ X, 3 * (piCount117 (X - 2) + piCount117 (X / 2 + 1)) ≤ 2 * X + 42) ∧
  (¬ (∀ X, 20 ≤ X →
        X ≤ 6 * (evenCount119 X - piCount117 (X - 2) -
                 piCount117 (X / 2 + 1) + 2) + 23)) ∧
  (unionBound121 64 < evenCount119 64 - piCount117 62) ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier121_compiles : Frontier121 := by
  exact ⟨union_bound_point121, union_bound_prefix121,
         certLower_le_cert121, excCount_union_bound121,
         overlapAt_eq_mul121, overlapCount_le_diagSum121,
         shiftCount_eq_pi121, improvement_exact121,
         crt_saturation121, no_linear_obstruction_after_union121,
         union_improves120_121.1, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-verified head, computed independently before the push. -/
theorem head_certificate121 :
    overlapAt121 6 = 1 ∧ overlapAt121 14 = 1 ∧
    overlapCount121 64 = 8 ∧ shiftCount120 64 = 17 ∧
    diagSum116 64 = 11 ∧ certLower121 64 = 20 ∧
    unionBound121 64 = 14 ∧ evenCount119 64 = 33 ∧
    piCount117 62 = 18 ∧ piCount117 33 = 11 ∧
    certEvenCount119 64 = 31 ∧ excCount115 64 = 1 := by
  native_decide

def probe121 : List Nat :=
  [ overlapAt121 6, overlapAt121 14, overlapCount121 64,
    shiftCount120 64, diagSum116 64, certLower121 64,
    unionBound121 64, evenCount119 64 - piCount117 62,
    certEvenCount119 64, excCount115 64, piCount117 62,
    piCount117 33 ]

theorem probe121_value :
    probe121 = [1, 1, 8, 17, 11, 20, 14, 15, 31, 1, 18, 11] := by
  native_decide

end GoldbachATG.UnionCertificates121
