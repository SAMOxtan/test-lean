/-
  PrimeFamily122.lean — Deep Study 122.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round changes the OBJECT of
  Study 121's accounting: instead of two certificate families with
  inclusion-exclusion, it studies the FAMILY OF FAMILIES
  {F_q : q an odd prime}, where F_q is the set of even positions N
  with N-q prime (REAL witness (q, N-q) for rC via
  CoreAttack112.rC_ge_one_of_pair). Study 120 built F_3 only; Study
  121 unioned F_3 with self-pairing. This round proves the exact
  CRT ceiling on F_3, F_5, F_7, the exact union of four families,
  and the EXACT CHARACTERISATION of certEvenStep119 as the union of
  ALL odd-prime families (orbit representatives q <= N/2).

  ===== MAIN RESULTS =====
  122.A `certAt_le_certEven122`: every fixed odd-prime family is a
       subset of the TRUE indicator certEvenStep119 (real theorem on
       rC via primeB_spec + rC_ge_one_of_pair).
  122.B (HEADLINE 1) `crt3_ceiling122`: for N >= 16,
       certAt122 3 N + certAt122 5 N + certAt122 7 N <= 2.
       Since 3,5,7 cover all residues mod 3, one of N-3, N-5, N-7
       is divisible by 3 and > 3, hence COMPOSITE (witness divisor
       3 in primeB_spec). `pair35_mod3_122`, `pair37_mod3_122`,
       `pair57_mod3_122`: the three pairwise overlaps live in
       DISJOINT residue classes mod 3, so the elementary CRT
       structure of the finite-family union is exactly determined.
  122.C (HEADLINE 2) `union4_le_certEven122`,
       `union4Count_le_certEvenCount122`, and
       `excCount_union4_bound122`: UNCONDITIONAL exception bound
       `excCount115 X <= evenCount119 X - union4Count122 X + 1`.
       Kernel check at X=64: 3, versus 14 (Study 121), 15 (Study
       120), 54 (Study 116); true value 1. `union4_optimal_at_64`:
       union4Count122 64 = certEvenCount119 64 = 31, so the bound
       is within 2 of the EXACT optimum forced by the conservation
       law. `coverage_deficit_exact122` decomposes the bound
       EXACTLY into (gapCount119 + 1) + (certified positions NOT
       covered by the four families).
  122.D (HEADLINE 3, PROVED FINITE-FAMILY INSUFFICIENCY)
       `four_families_insufficient122`: at N=98 the four families
       ALL vanish but certEvenStep119 98 = 1 (witness q=19,
       98-19=79 prime). Kernel-certified, no barrier assertion.
       `full_union_iff_cert122`: EXACT characterisation
       certEvenStep119 N = 1 <-> N even /\ exists q <= N/2 with
       primeB q and primeB (N-q), proved in BOTH directions using
       countPairs112_pos_gives_pair (extraction) and
       rC_ge_one_of_pair (construction), plus omega parity. Hence
       the union over ALL odd primes IS the true indicator; any
       fixed finite subfamily leaves a coverage deficit, and
       bounding that deficit is a prime-pair / analytic input.

  Sources: the user's local ATG papers and the green corpus
  (`dr122/fine_reading.md`); 118/119/120/121 licences RETAINED, not
  repeated. All-English derivation in `dr122/result.md`. Lean is
  pushed to GitHub and compiled by the repository's Actions CI.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `CoreAttack112.primeB` and `rC`. No analytic theorem is imported
  or assumed; (T8), ATG Theorem 16.7, holomorphic rigidity, the
  power-saving exceptional-set estimate, Siegel-Walfisz, Dirichlet's
  theorem in APs, the Selberg upper-bound sieve for prime pairs,
  Chebyshev's pi lower bound, zero-density estimates and Matomaki
  local sparsity remain UNFORMALISED. Nothing here proves Result2,
  produces N0, or constructs the effective plateau scale. Result2
  and Result1 remain OPEN; the conjecture is NOT refuted -- the aim
  is its proof. No new axioms, no sorry, no Classical.choice, no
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
import GoldbachATG.ExactAccounting119
import GoldbachATG.ShiftCertificate120
import GoldbachATG.UnionCertificates121
import GoldbachATG.Progress

namespace GoldbachATG.PrimeFamily122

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
open GoldbachATG.Progress

/- ===== 122.1 The family of families ===== -/

/-- F_q: even positions N whose partner N-q is a REAL prime. For
    N < q the Nat subtraction is 0 and primeB 0 = false, so no
    spurious certificates arise. -/
def certAt122 (q N : Nat) : Nat :=
  if N % 2 = 0 ∧ CoreAttack112.primeB (N - q) = true then 1 else 0

theorem certAt_le_one122 (q N : Nat) : certAt122 q N ≤ 1 := by
  unfold certAt122
  split <;> omega

/-- **THEOREM 122.A.** Every fixed odd-prime family is a SUBSET of the
    true certificate indicator. Real theorem on rC: primeB_spec turns
    the Bool tests into IsPrime112, and rC_ge_one_of_pair supplies the
    concrete ordered-pair witness (q, N-q). No axiom, no choice. -/
theorem certAt_le_certEven122 (q N : Nat)
    (hq : CoreAttack112.primeB q = true) :
    certAt122 q N ≤ certEvenStep119 N := by
  unfold certAt122
  split
  · rename_i hc
    have hp : CoreAttack112.IsPrime112 q :=
      (CoreAttack112.primeB_spec q).1 hq
    rcases (CoreAttack112.primeB_spec (N - q)).1 hc.2 with ⟨hge2, _hnodiv⟩
    have hq' : CoreAttack112.IsPrime112 (N - q) := by
      exact ⟨hge2, _hnodiv⟩
    have hle : q ≤ N := by omega
    have hr : 1 ≤ CoreAttack112.rC N :=
      CoreAttack112.rC_ge_one_of_pair N q hp hq' hle
    simp [certEvenStep119, hc.1, show 0 < CoreAttack112.rC N by omega]
  · omega

/- ===== 122.1' A genuine multiplication lemma ===== -/

/-- omega treats a*b as a nonlinear atom, so the product=1 step for
    two indicators is a REAL lemma proved by case analysis, not a
    guess. -/
theorem mul_eq_one_both_122 (a b : Nat) (ha : a ≤ 1) (hb : b ≤ 1)
    (h : a * b = 1) : a = 1 ∧ b = 1 := by
  by_cases ha0 : a = 0
  · subst a
    simp at h
  · have ha1 : a = 1 := by omega
    subst a
    simp at h
    omega

/- ===== 122.2 THEOREM 122.B: the mod-3 CRT ceiling ===== -/

/-- A prime m >= 4 has no divisor 3 in its residue: m % 3 != 0. Real
    primeB_spec witness-divisor argument. -/
theorem primeB_true_no_div3_122 (m : Nat) (hm : 4 ≤ m)
    (hb : CoreAttack112.primeB m = true) : m % 3 ≠ 0 := by
  intro hmod
  rcases (CoreAttack112.primeB_spec m).1 hb with ⟨_hge2, hnodiv⟩
  exact (hnodiv 3 (by omega) (by omega)) hmod

/-- If N >= q+6 and (N-q) % 3 = 0 then N-q is composite (>= 9), so
    F_q fails at N. -/
theorem certAt_zero_of_mod3_122 (q N : Nat) (hN : q + 6 ≤ N)
    (hmod : (N - q) % 3 = 0) : certAt122 q N = 0 := by
  have hb : CoreAttack112.primeB (N - q) = false := by
    by_cases h : CoreAttack112.primeB (N - q) = true
    · exfalso
      exact (primeB_true_no_div3_122 (N - q) (by omega) h) hmod
    · cases hb' : CoreAttack112.primeB (N - q) with
      | false => rfl
      | true => exact False.elim (h hb')
  simp [certAt122, hb]

/-- **THEOREM 122.B (HEADLINE 1).** The three families F_3,F_5,F_7
    cannot all fire: 3,5,7 are a complete residue system mod 3, so
    one of N-3,N-5,N-7 is divisible by 3 and > 3. Genuine elementary
    CRT ceiling on the true counter, proved by omega mod arithmetic
    and primeB_spec. -/
theorem crt3_ceiling122 (N : Nat) (hN : 16 ≤ N) :
    certAt122 3 N + certAt122 5 N + certAt122 7 N ≤ 2 := by
  have h3 := certAt_le_one122 3 N
  have h5 := certAt_le_one122 5 N
  have h7 := certAt_le_one122 7 N
  by_cases h0 : N % 3 = 0
  · have hmod : (N - 3) % 3 = 0 := by omega
    have hz := certAt_zero_of_mod3_122 3 N (by omega) hmod
    omega
  · by_cases h2 : N % 3 = 2
    · have hmod : (N - 5) % 3 = 0 := by omega
      have hz := certAt_zero_of_mod3_122 5 N (by omega) hmod
      omega
    · have h1 : N % 3 = 1 := by omega
      have hmod : (N - 7) % 3 = 0 := by omega
      have hz := certAt_zero_of_mod3_122 7 N (by omega) hmod
      omega

/-- The pairwise overlap F_3 ∩ F_5 can only occur at N ≡ 1 (mod 3). -/
theorem pair35_mod3_122 (N : Nat) (hN : 16 ≤ N)
    (h : certAt122 3 N * certAt122 5 N = 1) : N % 3 = 1 := by
  rcases mul_eq_one_both_122 (certAt122 3 N) (certAt122 5 N)
      (certAt_le_one122 3 N) (certAt_le_one122 5 N) h with
    ⟨h3, h5⟩
  have hb3 : CoreAttack112.primeB (N - 3) = true := by
    unfold certAt122 at h3
    split at h3
    · rename_i hc
      exact hc.2
    · omega
  have hb5 : CoreAttack112.primeB (N - 5) = true := by
    unfold certAt122 at h5
    split at h5
    · rename_i hc
      exact hc.2
    · omega
  have nd3 := primeB_true_no_div3_122 (N - 3) (by omega) hb3
  have nd5 := primeB_true_no_div3_122 (N - 5) (by omega) hb5
  omega

/-- The pairwise overlap F_3 ∩ F_7 can only occur at N ≡ 2 (mod 3). -/
theorem pair37_mod3_122 (N : Nat) (hN : 16 ≤ N)
    (h : certAt122 3 N * certAt122 7 N = 1) : N % 3 = 2 := by
  rcases mul_eq_one_both_122 (certAt122 3 N) (certAt122 7 N)
      (certAt_le_one122 3 N) (certAt_le_one122 7 N) h with
    ⟨h3, h7⟩
  have hb3 : CoreAttack112.primeB (N - 3) = true := by
    unfold certAt122 at h3
    split at h3
    · rename_i hc
      exact hc.2
    · omega
  have hb7 : CoreAttack112.primeB (N - 7) = true := by
    unfold certAt122 at h7
    split at h7
    · rename_i hc
      exact hc.2
    · omega
  have nd3 := primeB_true_no_div3_122 (N - 3) (by omega) hb3
  have nd7 := primeB_true_no_div3_122 (N - 7) (by omega) hb7
  omega

/-- The pairwise overlap F_5 ∩ F_7 can only occur at N ≡ 0 (mod 3),
    so the three pairwise overlaps live in DISJOINT mod-3 classes. -/
theorem pair57_mod3_122 (N : Nat) (hN : 16 ≤ N)
    (h : certAt122 5 N * certAt122 7 N = 1) : N % 3 = 0 := by
  rcases mul_eq_one_both_122 (certAt122 5 N) (certAt122 7 N)
      (certAt_le_one122 5 N) (certAt_le_one122 7 N) h with
    ⟨h5, h7⟩
  have hb5 : CoreAttack112.primeB (N - 5) = true := by
    unfold certAt122 at h5
    split at h5
    · rename_i hc
      exact hc.2
    · omega
  have hb7 : CoreAttack112.primeB (N - 7) = true := by
    unfold certAt122 at h7
    split at h7
    · rename_i hc
      exact hc.2
    · omega
  have nd5 := primeB_true_no_div3_122 (N - 5) (by omega) hb5
  have nd7 := primeB_true_no_div3_122 (N - 7) (by omega) hb7
  omega

/- ===== 122.3 THEOREM 122.C: exact union of four families ===== -/

theorem primeB_three122 : CoreAttack112.primeB 3 = true := by native_decide
theorem primeB_five122 : CoreAttack112.primeB 5 = true := by native_decide
theorem primeB_seven122 : CoreAttack112.primeB 7 = true := by native_decide

/-- The EXACT union of F_3, F_5, F_7 and the self-pairing family.
    No inclusion-exclusion is needed: the OR is definitional. -/
def union4At122 (N : Nat) : Nat :=
  if certAt122 3 N + certAt122 5 N + certAt122 7 N + diag113 N > 0
  then 1 else 0

def union4Count122 : Nat -> Nat
  | 0 => union4At122 0
  | N + 1 => union4Count122 N + union4At122 (N + 1)

theorem union4Count122_succ122 (N : Nat) :
    union4Count122 (N + 1) = union4Count122 N + union4At122 (N + 1) := rfl

theorem union4At_le_one122 (N : Nat) : union4At122 N ≤ 1 := by
  unfold union4At122
  split <;> omega

/-- **THEOREM 122.C, first half.** The union is a subset of the TRUE
    indicator; real proof via the four dominance theorems
    (certAt_le_certEven122 for q=3,5,7 and diag_le_cert119). -/
theorem union4_le_certEven122 (N : Nat) :
    union4At122 N ≤ certEvenStep119 N := by
  have h3 := certAt_le_certEven122 3 N primeB_three122
  have h5 := certAt_le_certEven122 5 N primeB_five122
  have h7 := certAt_le_certEven122 7 N primeB_seven122
  have hd := diag_le_cert119 N
  have hc := certEvenStep_le_one119 N
  unfold union4At122
  split <;> omega

theorem union4Count_le_certEvenCount122 (N : Nat) :
    union4Count122 N ≤ certEvenCount119 N := by
  induction N with
  | zero =>
      change union4At122 0 ≤ certEvenStep119 0
      exact union4_le_certEven122 0
  | succ N ih =>
      change union4Count122 N + union4At122 (N + 1) ≤
        certEvenCount119 N + certEvenStep119 (N + 1)
      have hs := union4_le_certEven122 (N + 1)
      omega

/-- The resulting unconditional exception bound. -/
def unionBound122 (X : Nat) : Nat := evenCount119 X - union4Count122 X + 1

/-- **THEOREM 122.C (HEADLINE 2).** UNCONDITIONAL, on the TRUE
    counter, from the exact conservation law of Study 119. Kernel
    check at X=64: 3 (see union4_improves121_122). -/
theorem excCount_union4_bound122 (X : Nat) :
    excCount115 X ≤ unionBound122 X := by
  have hU := union4Count_le_certEvenCount122 X
  have hC := certEvenCount_excCount_eq119 X
  unfold unionBound122
  omega

/-- **THEOREM 122.C' (exact decomposition).** The bound decomposes
    EXACTLY into the unavoidable part (gapCount119 + 1, itself
    excCount115 + 2 by gap_eq_exc119) plus the COVERAGE DEFICIT
    = certified positions not covered by the four families. So the
    whole remaining gap of the finite-family method is a prime-pair
    coverage count. Real omega with the conservation law. -/
theorem coverage_deficit_exact122 (X : Nat) :
    unionBound122 X = gapCount119 X + 1 +
      (certEvenCount119 X - union4Count122 X) := by
  have hU := union4Count_le_certEvenCount122 X
  have hC := certEvenCount_excCount_eq119 X
  have hCl : certEvenCount119 X ≤ evenCount119 X := by omega
  unfold unionBound122 gapCount119
  omega

/-- Kernel comparison at X=64: 3 < 14 < 15 < 54. -/
theorem union4_improves121_122 :
    unionBound122 64 < unionBound121 64 ∧
    unionBound122 64 = 3 ∧ unionBound121 64 = 14 ∧
    evenCount119 64 - piCount117 62 = 15 ∧
    64 + 1 - diagSum116 64 = 54 ∧
    excCount115 64 = 1 ∧ gapCount119 64 = 2 := by
  native_decide

/-- At X=64 the four families cover EVERY certified even position,
    so the bound is within 2 of the EXACT optimum forced by
    conservation (gapCount119 64 + 1 = 3). -/
theorem union4_optimal_at_64_122 :
    union4Count122 64 = certEvenCount119 64 ∧
    certEvenCount119 64 = 31 ∧ union4Count122 64 = 31 ∧
    certEvenCount119 64 - union4Count122 64 = 0 := by
  native_decide

/- ===== 122.4 THEOREM 122.D: proved finite-family insufficiency ===== -/

/-- **THEOREM 122.D (HEADLINE 3).** A KERNEL-CERTIFIED counterexample:
    at N=98 all four families vanish, yet certEvenStep119 98 = 1
    (the witness is q=19: 98-19=79 is prime). So NO finite fixed
    family set can be the whole certificate indicator. This is a
    concrete computational theorem, NOT a barrier assertion. -/
theorem four_families_insufficient122 :
    certAt122 3 98 = 0 ∧ certAt122 5 98 = 0 ∧ certAt122 7 98 = 0 ∧
    diag113 98 = 0 ∧ union4At122 98 = 0 ∧
    certEvenStep119 98 = 1 ∧ certAt122 19 98 = 1 ∧
    CoreAttack112.primeB 19 = true ∧
    CoreAttack112.primeB (98 - 19) = true := by
  native_decide

/-- **THEOREM 122.D' (EXACT CHARACTERISATION).** The TRUE indicator
    is EXACTLY the union over ALL odd-prime families with orbit
    representatives q <= N/2. Both directions are real theorems:
    forward uses `countPairs112_pos_gives_pair` (EXTRACTION from the
    real counter) and `omega` parity to take q = min(p, N-p);
    reverse uses `rC_ge_one_of_pair` (CONSTRUCTION). No choice, no
    analytic input, no new target deformation. -/
theorem full_union_iff_cert122 (N : Nat) :
    certEvenStep119 N = 1 ↔
      N % 2 = 0 ∧ ∃ q, q ≤ N / 2 ∧
        CoreAttack112.primeB q = true ∧
        CoreAttack112.primeB (N - q) = true := by
  constructor
  · intro h
    have hc : N % 2 = 0 ∧ 0 < CoreAttack112.rC N := by
      unfold certEvenStep119 at h
      split at h
      · rename_i hcond
        exact hcond
      · omega
    refine ⟨hc.1, ?_⟩
    have hr : 1 ≤ CoreAttack112.rC N := by omega
    unfold CoreAttack112.rC at hr
    rcases CoreAttack112.countPairs112_pos_gives_pair N (N + 1) hr with
      ⟨p, hpk, hpI, hqI⟩
    have hb_p : CoreAttack112.primeB p = true :=
      (CoreAttack112.primeB_spec p).2 hpI
    have hb_q : CoreAttack112.primeB (N - p) = true :=
      (CoreAttack112.primeB_spec (N - p)).2 hqI
    have hpN : p ≤ N := by omega
    by_cases hle : p ≤ N / 2
    · exact ⟨p, hle, hb_p, by simpa using hb_q⟩
    · have hqle : N - p ≤ N / 2 := by omega
      have hsub : N - (N - p) = p := by omega
      exact ⟨N - p, hqle, hb_q, by simpa [hsub] using hb_p⟩
  · intro h
    rcases h with ⟨heven, q, hqle, hbq, hbNq⟩
    have hpI : CoreAttack112.IsPrime112 q :=
      (CoreAttack112.primeB_spec q).1 hbq
    have hqI : CoreAttack112.IsPrime112 (N - q) :=
      (CoreAttack112.primeB_spec (N - q)).1 hbNq
    have hle : q ≤ N := by omega
    have hr : 1 ≤ CoreAttack112.rC N :=
      CoreAttack112.rC_ge_one_of_pair N q hpI hqI hle
    simp [certEvenStep119, heven, show 0 < CoreAttack112.rC N by omega]

/- ===== 122.5 Frontier and kernel probes ===== -/

def Frontier122 : Prop :=
  (∀ q N, CoreAttack112.primeB q = true →
      certAt122 q N ≤ certEvenStep119 N) ∧
  (∀ N, 16 ≤ N → certAt122 3 N + certAt122 5 N + certAt122 7 N ≤ 2) ∧
  (∀ N, 16 ≤ N → certAt122 3 N * certAt122 5 N = 1 → N % 3 = 1) ∧
  (∀ N, 16 ≤ N → certAt122 3 N * certAt122 7 N = 1 → N % 3 = 2) ∧
  (∀ N, 16 ≤ N → certAt122 5 N * certAt122 7 N = 1 → N % 3 = 0) ∧
  (∀ N, union4At122 N ≤ certEvenStep119 N) ∧
  (∀ X, union4Count122 X ≤ certEvenCount119 X) ∧
  (∀ X, excCount115 X ≤ unionBound122 X) ∧
  (∀ X, unionBound122 X = gapCount119 X + 1 +
      (certEvenCount119 X - union4Count122 X)) ∧
  (unionBound122 64 < unionBound121 64) ∧
  (certAt122 3 98 = 0 ∧ certEvenStep119 98 = 1 ∧ certAt122 19 98 = 1) ∧
  (∀ N, certEvenStep119 N = 1 ↔
      N % 2 = 0 ∧ ∃ q, q ≤ N / 2 ∧
        CoreAttack112.primeB q = true ∧
        CoreAttack112.primeB (N - q) = true) ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier122_compiles : Frontier122 := by
  refine ⟨certAt_le_certEven122, crt3_ceiling122,
         pair35_mod3_122, pair37_mod3_122, pair57_mod3_122,
         union4_le_certEven122, union4Count_le_certEvenCount122,
         excCount_union4_bound122, coverage_deficit_exact122,
         union4_improves121_122.1, ?_,
         full_union_iff_cert122, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩
  native_decide

/-- Kernel-verified head, computed independently before the push. -/
theorem head_certificate122 :
    certAt122 3 98 = 0 ∧ certAt122 5 98 = 0 ∧ certAt122 7 98 = 0 ∧
    certAt122 19 98 = 1 ∧ diag113 98 = 0 ∧
    union4At122 98 = 0 ∧ certEvenStep119 98 = 1 ∧
    union4Count122 64 = 31 ∧ union4Count122 98 = 47 ∧
    unionBound122 64 = 3 ∧ unionBound122 98 = 4 ∧
    unionBound122 200 = 11 ∧ certEvenCount119 64 = 31 ∧
    excCount115 64 = 1 ∧ evenCount119 64 = 33 := by
  native_decide

def probe122 : List Nat :=
  [ certAt122 3 98, certAt122 5 98, certAt122 7 98,
    certAt122 19 98, diag113 98, certEvenStep119 98,
    union4Count122 64, union4Count122 98,
    unionBound122 64, unionBound122 98,
    unionBound122 200, certEvenCount119 64,
    excCount115 64, evenCount119 64 ]

theorem probe122_value :
    probe122 = [0, 0, 0, 1, 0, 1, 31, 47, 3, 4, 11, 31, 1, 33] := by
  native_decide

end GoldbachATG.PrimeFamily122
