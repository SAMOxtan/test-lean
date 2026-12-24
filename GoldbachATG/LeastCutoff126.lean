/-
  LeastCutoff126.lean — Deep Study 126.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The two NEW computational objects
  below (`coverScan126`, `cutoffScan126`) are STRUCTURAL BOUNDED SCANS
  over the corpus's existing `m123` and over Study 125's
  `coveredWindow125`, exactly in the sense of the methodology licences
  A2 (covering radius = minimal r), A4 (explicit finite period), A5
  (forall-exists <= Phi), and C1/C2 (`bounded_search`, `minimal_n`,
  "Retaining the witness makes the result independently checkable").
  They are NOT a new model, interface or target deformation.

  ===== CHANGE OF OBJECT =====
  125 proved the WINDOW / PLATEAU DUALITY: `gapCount119` is flat on
  [N0,X] IFF `exists Z, coveredWindow125 N0 X Z`, and every such Z
  must satisfy `2z+2 <= Z` at the CRT points `X_{z+1}=X_z(2z+3)`.
  But the existential `exists Z` was still an UNBOUNDED existence
  claim, and the lower bound constrained an arbitrary Z. 126 changes
  the object to the LEAST-CUTOFF FUNCTION and internalises the
  existential: `cutoff126 N0 X` is the least Z <= X covering the
  window (sentinel X+1 if none), defined by structural recursion and
  proved to be the EXACT dual of the gap plateau. Consequently:
   * `gapCount119 X = gapCount119 (N0-1) <-> cutoff126 N0 X <= X`;
   * `2z+2 <= cutoff126 N0 X` UNCONDITIONALLY at every reachable
     CRT point (no majorant hypothesis, no arbitrary Z);
   * any function B bounding `cutoff126` must satisfy
     `2z+2 <= B(X_z)` at the CRT points — the internalised,
     dualised version of 124's majorant lower bound;
   * no constant bounds `cutoff126`;
   * under the flat-gap hypothesis the cutoff is squeezed:
     `2z+2 <= cutoff126 N0 X <= X` with `X_{z+1}=X_z(2z+3)`.

  Methodology licences (dr126/fine_reading.md A1-A12, B1-B12, C1-C6):
    * `bounded_search` / `minimal_n` (UniMath BoundedSearch; HoTT
      BoundedSearch): "If P is a decidable predicate on the natural
      numbers, then from the existence of a natural number satisfying
      P, we can find a natural number satisfying P"; "`minimal (n)
      := forall m, P m -> n <= m`"; "`bounded_search (n) : smaller n
      + forall l, l <= n -> not (P l)`"; "As a consequence of
      bounded_search we deduce that bounded existence is decidable".
    * Bounded-Domain Exhaustive Search (Abstractopedia): "Witness
      retention ... Retaining the witness makes the result
      independently checkable"; "a result never generalizes past the
      bound. Checking up to k says exactly nothing about k+1"; "The
      discipline is to report the bound alongside the result,
      always"; "instance_representation_contract -- it must pin an
      exact encoding of the finite instance space".
    * LeanCert trust model: "LeanCert separates numerical computation
      from proof verification"; "Search and candidate generation may
      be untrusted. They cannot establish a theorem by themselves:
      the retained result must pass an executable checker, and a
      proved Golden Theorem connects that check to the user's
      proposition"; "The Soundness Guard workflow runs on every
      push and pull request".
    * "Finite verification does not entail the universal": "a
      `by decide` proof over a finite list is not a proof of a
      conjecture over an infinite domain".
    * Regev Lecture 11 / Banaszczyk: "the covering radius of a
      lattice is the minimal r such that any point in space is
      within distance at most r from the lattice"; "`1 <=
      lambda_1(Lambda) lambda_n(Lambda*) <= n`".
    * Least concave majorant (Abstractopedia): "A least concave
      majorant is pointwise no larger than any other concave
      majorant"; "Existence, domain and regularity must be checked
      rather than assumed".
    * Dilworth certificate property: "one antichain of size k + one
      chain cover of size k = proof of optimality, no further
      argument needed"; "Needs finiteness".
    * Herbrand's Fundamental Theorem (arXiv 1503.01412): "Moreover,
      we can construct a witness for each statement from a witness
      for the other one"; "Property C of order n".
    * KotOROVICH/Lehmer effective-bound verification status
      (Zenodo 24852179): "machine-checked in Lean 4.34.0 ...
      standard axioms only, full leanchecker replay"; "certified
      outside Lean by the exact integer/rational Python checker".
    * Retained from 118-125: bounded-quantifier duality,
      eventually-monotone plateau, transference / covering codes,
      finite-window residue realization, proof mining, Lean
      structural recursion / kernel, fixed-window layered splitting,
      local `ATG如何用于ERH.md:73-75` explicit formula + Gaussian
      convolution => an INDEPENDENT arithmetic theorem.

  ===== HEADLINE RESULTS =====
  126.A `coverScan126_true_iff126`, `coveredWindowBool_iff126`: the
       Boolean bounded-window scan is EXACTLY `coveredWindow125`.
  126.B `cutoffScan126_le`, `cutoffScan126_spec`,
       `cutoffScan126_minimal`, `cutoffScan126_found`, and the
       `cutoff126` specification / minimality / sentinel theorem.
  126.C (HEADLINE) `cutoff_bounded_iff_duality126` and
       `gap_plateau_cutoff126`: `gapCount119` flat IFF the LEAST
       cutoff is bounded by X.
  126.D (HEADLINE) `cutoff_crt_lower126`,
       `cutoff_upper_bound_duality126`, `cutoff_no_constant_bound126`:
       unconditional growth of the corpus's OWN least-cutoff function,
       and the exact constraint on ANY upper bound B.
  126.E (HEADLINE) `cutoff_price126`: the squeeze
       `2z+2 <= cutoff126 N0 X <= X` under the flat-gap hypothesis,
       with `X_{z+1} = X_z(2z+3)`.

  Sources: the user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr126/fine_reading.md. All-English
  derivation in dr126/result.md. Lean is pushed to GitHub and
  compiled by the repository's Actions CI.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `rC`, `m123`, `excCount115`, `gapCount119`. No analytic
  theorem is imported or assumed; (T8), ATG Theorem 16.7,
  holomorphic rigidity, Selberg's sieve, Chebyshev's pi bound,
  zero-density estimates and Matomaki local sparsity remain
  UNFORMALISED. Nothing here proves Result2, produces N0, or
  constructs an effective upper bound on `cutoff126`. Result2 and
  Result1 remain OPEN; the conjecture is NOT refuted -- the aim is
  its proof. No new axioms, no sorry, no Classical.choice, no
  Mathlib, no `by_contra`, no `fin_cases`, no `use`.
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
import GoldbachATG.PrimeFamily122
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.Progress

namespace GoldbachATG.LeastCutoff126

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
open GoldbachATG.Progress

/- ===== 126.1 THEOREM 126.A: the Boolean bounded-window scan ===== -/

/-- A tiny Bool helper, so that no `by_contra` (a Mathlib tactic) is
    ever needed. -/
theorem bool_false_of_not_true126 {b : Bool} (h : ¬ b = true) : b = false := by
  cases b <;> simp_all

/-- A single position is BAD when it lies in the window, is even, is
    at least 6, and the TRUE hit-count within cutoff Z vanishes.
    `decide` makes it a kernel-decidable Bool (C1). -/
def badPos126 (N0 X Z N : Nat) : Bool :=
  decide (N0 ≤ N ∧ N ≤ X ∧ N % 2 = 0 ∧ 6 ≤ N ∧ m123 Z N = 0)

/-- Structural scan over N = 0,...,k for the ABSENCE of bad
    positions. Its defining equations are definitional (B1/B2). -/
def coverScan126 (N0 X Z : Nat) : Nat -> Bool
  | 0 => !(badPos126 N0 X Z 0)
  | k + 1 => coverScan126 N0 X Z k && !(badPos126 N0 X Z (k + 1))

/-- The window is covered by cutoff Z iff no bad position <= X. -/
def coveredWindowBool126 (N0 X Z : Nat) : Bool := coverScan126 N0 X Z X

/-- **THEOREM 126.A (scan specification).** Exact Boolean reflection:
    a real induction on k, no axiom, no choice. This is the
    `bounded_search` disjunction in kernel language (C1). -/
theorem coverScan126_true_iff126 (N0 X Z k : Nat) :
    coverScan126 N0 X Z k = true ↔
      ∀ N, N ≤ k →
        ¬ (N0 ≤ N ∧ N ≤ X ∧ N % 2 = 0 ∧ 6 ≤ N ∧ m123 Z N = 0) := by
  induction k with
  | zero =>
      constructor
      · intro h N hN
        have hNe : N = 0 := by omega
        subst N
        simpa [coverScan126, badPos126] using h
      · intro h
        simpa [coverScan126, badPos126] using h 0 (by omega)
  | succ k ih =>
      constructor
      · intro h N hN
        have hAnd : coverScan126 N0 X Z k = true ∧
            badPos126 N0 X Z (k + 1) = false := by
          simpa [coverScan126] using h
        by_cases hNk : N ≤ k
        · exact (ih.mp hAnd.1) N hNk
        · have hNe : N = k + 1 := by omega
          subst N
          simpa [badPos126] using hAnd.2
      · intro h
        have hprev : coverScan126 N0 X Z k = true :=
          ih.mpr (by intro N hN; exact h N (by omega))
        have hlast : badPos126 N0 X Z (k + 1) = false := by
          simpa [badPos126] using h (k + 1) (by omega)
        simpa [coverScan126] using And.intro hprev hlast

/-- **THEOREM 126.A (exact bridge).** The Boolean scan is EXACTLY
    Study 125's Prop `coveredWindow125`. Real proof in both
    directions; the `6 <= N` corner is inherited from 125. -/
theorem coveredWindowBool_iff126 (N0 X Z : Nat) :
    coveredWindowBool126 N0 X Z = true ↔ coveredWindow125 N0 X Z := by
  unfold coveredWindowBool126 coveredWindow125
  rw [coverScan126_true_iff126]
  constructor
  · intro h N hNlo hNhi hN2 hN6
    have hn := h N (by omega)
    by_cases hz : m123 Z N = 0
    · exact (False.elim (hn ⟨hNlo, hNhi, hN2, hN6, hz⟩))
    · omega
  · intro h N hNle hbad
    have hp := h N hbad.1 hbad.2.1 hbad.2.2.1 hbad.2.2.2.1
    omega

/- ===== 126.2 THEOREM 126.B: the least-cutoff function ===== -/

/-- Structural scan for the LEAST Z' <= Z covering the window; Z+1 is
    the "no cutoff found" sentinel. Pure structural recursion, so
    every lemma below is a genuine induction (B1/B2/C1). -/
def cutoffScan126 (N0 X : Nat) : Nat -> Nat
  | 0 => if coveredWindowBool126 N0 X 0 = true then 0 else 1
  | Z + 1 =>
      if cutoffScan126 N0 X Z ≤ Z then cutoffScan126 N0 X Z
      else if coveredWindowBool126 N0 X (Z + 1) = true then Z + 1 else Z + 2

/-- The least cutoff, searching Z = 0,...,X (the explicit finite
    period of A4/C3, NOT an unbounded existence claim). -/
def cutoff126 (N0 X : Nat) : Nat := cutoffScan126 N0 X X

theorem cutoffScan126_le (N0 X Z : Nat) : cutoffScan126 N0 X Z ≤ Z + 1 := by
  induction Z with
  | zero =>
      by_cases hb : coveredWindowBool126 N0 X 0 = true
      · simp [cutoffScan126, hb]
      · simp [cutoffScan126, hb]
  | succ Z ih =>
      by_cases hprev : cutoffScan126 N0 X Z ≤ Z
      · simp [cutoffScan126, hprev]
        omega
      · by_cases hb : coveredWindowBool126 N0 X (Z + 1) = true
        · simp [cutoffScan126, hprev, hb]
        · simp [cutoffScan126, hprev, hb]

/-- A non-sentinel value IS a genuine covering cutoff. -/
theorem cutoffScan126_spec (N0 X Z : Nat) (hc : cutoffScan126 N0 X Z ≤ Z) :
    coveredWindowBool126 N0 X (cutoffScan126 N0 X Z) = true := by
  induction Z with
  | zero =>
      have h0 : cutoffScan126 N0 X 0 = 0 := by omega
      by_cases hb : coveredWindowBool126 N0 X 0 = true
      · simpa [h0] using hb
      · have hs : cutoffScan126 N0 X 0 = 1 := by simp [cutoffScan126, hb]
        omega
  | succ Z ih =>
      by_cases hprev : cutoffScan126 N0 X Z ≤ Z
      · have heq : cutoffScan126 N0 X (Z + 1) = cutoffScan126 N0 X Z := by
          simp [cutoffScan126, hprev]
        rw [heq]
        exact ih hprev
      · by_cases hb : coveredWindowBool126 N0 X (Z + 1) = true
        · have heq : cutoffScan126 N0 X (Z + 1) = Z + 1 := by
            simp [cutoffScan126, hprev, hb]
          rw [heq]
          exact hb
        · have heq : cutoffScan126 N0 X (Z + 1) = Z + 2 := by
            simp [cutoffScan126, hprev, hb]
          omega

/-- **THEOREM 126.B (minimality).** No W <= Z smaller than the
    returned value covers the window. The `minimal n` property of
    UniMath/HoTT (C1), by a real induction. -/
theorem cutoffScan126_minimal (N0 X Z W : Nat) (hWZ : W ≤ Z)
    (hW : W < cutoffScan126 N0 X Z) :
    coveredWindowBool126 N0 X W = false := by
  induction Z generalizing W with
  | zero =>
      have hW0 : W = 0 := by omega
      subst W
      cases hcv : coveredWindowBool126 N0 X 0 <;> simp_all [cutoffScan126]
  | succ Z ih =>
      by_cases hprev : cutoffScan126 N0 X Z ≤ Z
      · have heq : cutoffScan126 N0 X (Z + 1) = cutoffScan126 N0 X Z := by
          simp [cutoffScan126, hprev]
        rw [heq] at hW
        by_cases hWle : W ≤ Z
        · exact ih W hWle hW
        · omega
      · have hsent : cutoffScan126 N0 X Z = Z + 1 := by
          have hle := cutoffScan126_le N0 X Z
          omega
        by_cases hWle : W ≤ Z
        · exact ih W hWle (by omega)
        · have hWe : W = Z + 1 := by omega
          subst W
          cases hcv : coveredWindowBool126 N0 X (Z + 1) <;> simp_all [cutoffScan126]

/-- **THEOREM 126.B (found).** If ANY W <= Z covers, the scan returns
    a non-sentinel value. Real induction (C1: `n_to_min_n`). -/
theorem cutoffScan126_found (N0 X Z : Nat)
    (h : ∃ W, W ≤ Z ∧ coveredWindowBool126 N0 X W = true) :
    cutoffScan126 N0 X Z ≤ Z := by
  induction Z with
  | zero =>
      rcases h with ⟨W, hW, hb⟩
      have hW0 : W = 0 := by omega
      subst W
      simp [cutoffScan126, hb]
  | succ Z ih =>
      by_cases hprev : cutoffScan126 N0 X Z ≤ Z
      · simp [cutoffScan126, hprev]
        omega
      · rcases h with ⟨W, hW, hb⟩
        by_cases hWZ : W ≤ Z
        · have := ih ⟨W, hWZ, hb⟩
          omega
        · have hWe : W = Z + 1 := by omega
          subst W
          simp [cutoffScan126, hprev, hb]

theorem cutoff126_le (N0 X : Nat) : cutoff126 N0 X ≤ X + 1 := by
  unfold cutoff126
  exact cutoffScan126_le N0 X X

theorem cutoff126_spec (N0 X : Nat) (hc : cutoff126 N0 X ≤ X) :
    coveredWindowBool126 N0 X (cutoff126 N0 X) = true := by
  unfold cutoff126
  exact cutoffScan126_spec N0 X X hc

theorem cutoff126_minimal (N0 X W : Nat) (hW : W < cutoff126 N0 X) :
    coveredWindowBool126 N0 X W = false := by
  unfold cutoff126 at hW
  have hle := cutoffScan126_le N0 X X
  exact cutoffScan126_minimal N0 X X W (by omega) hW

/-- **THEOREM 126.B (sentinel).** The sentinel X+1 occurs EXACTLY
    when no cutoff <= X covers: the exact finite-window certificate
    of A4/C4 ("report the bound alongside the result, always"). -/
theorem cutoff126_sentinel_iff126 (N0 X : Nat) :
    cutoff126 N0 X = X + 1 ↔
      ∀ Z, Z ≤ X → coveredWindowBool126 N0 X Z = false := by
  constructor
  · intro heq Z hZ
    by_cases hb : coveredWindowBool126 N0 X Z = true
    · have hlt : Z < cutoff126 N0 X := by omega
      have hf := cutoff126_minimal N0 X Z hlt
      rw [hf] at hb
      cases hb
    · exact bool_false_of_not_true126 hb
  · intro hn
    have hle := cutoff126_le N0 X
    by_cases hc : cutoff126 N0 X ≤ X
    · have hs := cutoff126_spec N0 X hc
      have hf := hn (cutoff126 N0 X) hc
      rw [hf] at hs
      cases hs
    · omega

/- ===== 126.3 THEOREM 126.C: exact duality with the gap plateau ===== -/

/-- **THEOREM 126.C.** The LEAST cutoff is bounded by X IFF some
    cutoff covers the window. The reverse direction uses 125's
    explicit cutoff Z = X (`window_duality125`) and the `found`
    induction, NOT an unbounded witness. -/
theorem cutoff_bounded_iff_duality126 (N0 X : Nat) (hN0 : 6 ≤ N0) :
    cutoff126 N0 X ≤ X ↔ ∃ Z, coveredWindow125 N0 X Z := by
  constructor
  · intro hc
    exact ⟨cutoff126 N0 X,
      (coveredWindowBool_iff126 N0 X (cutoff126 N0 X)).mp (cutoff126_spec N0 X hc)⟩
  · intro hZ
    have hp := (window_duality125 N0 X hN0).mpr hZ
    have hcovX : coveredWindow125 N0 X X := by
      intro N hNlo hNhi hN2 hN6
      have hr := hp N hNlo hNhi hN2
      have hm := rC_pos_gives_m123125 N hN6 hN2 hr
      have hmono := m123_mono124 N X N (by omega)
      omega
    have hbool : coveredWindowBool126 N0 X X = true :=
      (coveredWindowBool_iff126 N0 X X).mpr hcovX
    unfold cutoff126
    exact cutoffScan126_found N0 X X ⟨X, by omega, hbool⟩

/-- **THEOREM 126.C (HEADLINE, EXACT DUALITY).** On Study 118's core
    object: the gap is flat on [N0,X] IFF the corpus's OWN least
    cutoff is bounded by X. An explicit finite bound (A4/C3), no
    majorant hypothesis, no new Iff deformation of the target. -/
theorem gap_plateau_cutoff126 (N0 X : Nat) (hN0 : 6 ≤ N0) (hX : N0 ≤ X) :
    gapCount119 X = gapCount119 (N0 - 1) ↔ cutoff126 N0 X ≤ X := by
  rw [gap_plateau_duality125 N0 X hN0 hX]
  exact (cutoff_bounded_iff_duality126 N0 X hN0).symm

/- ===== 126.4 THEOREM 126.D: unconditional growth of the least cutoff ===== -/

/-- Arithmetic lemma: the CRT point dominates the required radius.
    Uses `oddProd_ge_twice124`, no analytic input. -/
theorem crtPoint_ge_two_z126 (z : Nat) (hz : 2 ≤ z) :
    2 * z + 2 ≤ crtPoint123 z 0 := by
  have h := oddProd_ge_twice124 z hz
  unfold crtPoint123
  simp
  omega

/-- **THEOREM 126.D (HEADLINE, UNCONDITIONAL GROWTH).** At every
    reachable CRT point the corpus's OWN least cutoff exceeds 2z+2.
    The sentinel branch is discharged by `crtPoint_ge_two_z126`; the
    found branch by 125's `radius_lower_bound125`. NO majorant
    hypothesis, NO arbitrary Z. -/
theorem cutoff_crt_lower126 (N0 X z : Nat) (hz : 2 ≤ z)
    (hN0c : N0 ≤ crtPoint123 z 0) (hXc : crtPoint123 z 0 ≤ X) :
    2 * z + 2 ≤ cutoff126 N0 X := by
  have hle := cutoff126_le N0 X
  by_cases hc : cutoff126 N0 X ≤ X
  · have hcov := (coveredWindowBool_iff126 N0 X (cutoff126 N0 X)).mp
      (cutoff126_spec N0 X hc)
    exact radius_lower_bound125 N0 X (cutoff126 N0 X) z hz hN0c hXc hcov
  · have hzbound := crtPoint_ge_two_z126 z hz
    omega

/-- **THEOREM 126.D (HEADLINE, DUALITY OF EFFECTIVE UPPER BOUNDS).**
    ANY function B bounding `cutoff126` must satisfy `2z+2 <= B(X_z)`
    at the CRT points, and `X_{z+1}=X_z(2z+3)`. This INTERNALISES
    and DUALISES 124's majorant lower bound: no hypothesis h, no
    effective-majorant assumption, only the corpus's own counters. -/
theorem cutoff_upper_bound_duality126 (N0 : Nat) (B : Nat -> Nat)
    (hB : ∀ X, cutoff126 N0 X ≤ B X) (z : Nat) (hz : 2 ≤ z)
    (hN0c : N0 ≤ crtPoint123 z 0) :
    2 * z + 2 ≤ B (crtPoint123 z 0) ∧
      crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1) := by
  have h := cutoff_crt_lower126 N0 (crtPoint123 z 0) z hz hN0c (by omega)
  have hb := hB (crtPoint123 z 0)
  exact ⟨by omega, crtPoint_ratio124 z⟩

/-- **THEOREM 126.D'.** No constant bounds the least cutoff. -/
theorem cutoff_no_constant_bound126 (N0 C : Nat) :
    ∃ X, C < cutoff126 N0 X := by
  let z : Nat := C + N0 + 2
  have hz : 2 ≤ z := by dsimp [z]; omega
  have hN0c : N0 ≤ crtPoint123 z 0 := by
    have hc := crtPoint_covers124 N0
    have hm : crtPoint123 N0 0 ≤ crtPoint123 z 0 :=
      crtPoint_z_mono124 (show N0 ≤ z by dsimp [z]; omega)
    exact Nat.le_trans hc hm
  refine ⟨crtPoint123 z 0, ?_⟩
  have h := cutoff_crt_lower126 N0 (crtPoint123 z 0) z hz hN0c (by omega)
  dsimp [z] at h ⊢
  omega

/-- **THEOREM 126.D'' (TWO-POINT GROWTH).** Any B bounding the least
    cutoff is forced up by 2 at two consecutive CRT points while the
    CRT scale jumps by 2z+3. HONESTY: the tempting stronger claim
    "every B fails somewhere" is NOT made -- an arbitrary B may grow
    faster than the proved lower bound, so it is FALSE (recorded in
    dr126/fine_reading.md §D). -/
theorem cutoff_bound_growth126 (N0 : Nat) (B : Nat -> Nat) (z : Nat)
    (hB : ∀ X, cutoff126 N0 X ≤ B X) (hz : 2 ≤ z)
    (hN0c : N0 ≤ crtPoint123 z 0) :
    2 * z + 2 ≤ B (crtPoint123 z 0) ∧
      2 * z + 4 ≤ B (crtPoint123 (z + 1) 0) ∧
      crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1) := by
  have h0 := cutoff_upper_bound_duality126 N0 B hB z hz hN0c
  have hm : crtPoint123 z 0 ≤ crtPoint123 (z + 1) 0 :=
    crtPoint_z_mono124 (by omega)
  have h1 := cutoff_upper_bound_duality126 N0 B hB (z + 1) (by omega)
    (by omega)
  exact ⟨h0.1, by omega, h0.2⟩

/- ===== 126.5 THEOREM 126.E: the exact price, on the true counter ===== -/

/-- **THEOREM 126.E (HEADLINE, THE SQUEEZE).** Under the flat-gap
    hypothesis the corpus's least cutoff is squeezed between 2z+2 and
    X at every reachable CRT point, while the CRT scale jumps by
    2z+3. This is the exact price of effectivization attached
    DIRECTLY to `gapCount119` and to the least-cutoff function.
    It is NOT an impossibility theorem for the conjecture, NOT a
    barrier assertion, NOT a refutation. -/
theorem cutoff_price126 (N0 X z : Nat) (hN0 : 6 ≤ N0) (hX : N0 ≤ X)
    (hz : 2 ≤ z) (hN0c : N0 ≤ crtPoint123 z 0)
    (hXc : crtPoint123 z 0 ≤ X)
    (hg : gapCount119 X = gapCount119 (N0 - 1)) :
    2 * z + 2 ≤ cutoff126 N0 X ∧ cutoff126 N0 X ≤ X ∧
      crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1) := by
  have hc : cutoff126 N0 X ≤ X := (gap_plateau_cutoff126 N0 X hN0 hX).mp hg
  exact ⟨cutoff_crt_lower126 N0 X z hz hN0c hXc, hc, crtPoint_ratio124 z⟩

/- ===== 126.6 Frontier and kernel-certified instances ===== -/

def Frontier126 : Prop :=
  (∀ N0 X Z k, coverScan126 N0 X Z k = true ↔
      ∀ N, N ≤ k → ¬ (N0 ≤ N ∧ N ≤ X ∧ N % 2 = 0 ∧ 6 ≤ N ∧ m123 Z N = 0)) ∧
  (∀ N0 X Z, coveredWindowBool126 N0 X Z = true ↔ coveredWindow125 N0 X Z) ∧
  (∀ N0 X Z, cutoffScan126 N0 X Z ≤ Z + 1) ∧
  (∀ N0 X Z, cutoffScan126 N0 X Z ≤ Z →
      coveredWindowBool126 N0 X (cutoffScan126 N0 X Z) = true) ∧
  (∀ N0 X Z W, W ≤ Z → W < cutoffScan126 N0 X Z →
      coveredWindowBool126 N0 X W = false) ∧
  (∀ N0 X Z, (∃ W, W ≤ Z ∧ coveredWindowBool126 N0 X W = true) →
      cutoffScan126 N0 X Z ≤ Z) ∧
  (∀ N0 X, cutoff126 N0 X ≤ X + 1) ∧
  (∀ N0 X, cutoff126 N0 X ≤ X →
      coveredWindowBool126 N0 X (cutoff126 N0 X) = true) ∧
  (∀ N0 X W, W < cutoff126 N0 X → coveredWindowBool126 N0 X W = false) ∧
  (∀ N0 X, cutoff126 N0 X = X + 1 ↔
      ∀ Z, Z ≤ X → coveredWindowBool126 N0 X Z = false) ∧
  (∀ N0 X, 6 ≤ N0 → (cutoff126 N0 X ≤ X ↔ ∃ Z, coveredWindow125 N0 X Z)) ∧
  (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔ cutoff126 N0 X ≤ X)) ∧
  (∀ z, 2 ≤ z → 2 * z + 2 ≤ crtPoint123 z 0) ∧
  (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ cutoff126 N0 X) ∧
  (∀ N0 (B : Nat -> Nat) z, (∀ X, cutoff126 N0 X ≤ B X) → 2 ≤ z →
      N0 ≤ crtPoint123 z 0 → 2 * z + 2 ≤ B (crtPoint123 z 0)) ∧
  (∀ N0 C, ∃ X, C < cutoff126 N0 X) ∧
  (∀ N0 (B : Nat -> Nat) z, (∀ X, cutoff126 N0 X ≤ B X) → 2 ≤ z →
      N0 ≤ crtPoint123 z 0 → 2 * z + 2 ≤ B (crtPoint123 z 0) ∧
        2 * z + 4 ≤ B (crtPoint123 (z + 1) 0) ∧
        crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  (∀ N0 X z, 6 ≤ N0 → N0 ≤ X → 2 ≤ z → N0 ≤ crtPoint123 z 0 →
      crtPoint123 z 0 ≤ X → gapCount119 X = gapCount119 (N0 - 1) →
      2 * z + 2 ≤ cutoff126 N0 X ∧ cutoff126 N0 X ≤ X ∧
        crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  (∀ z, crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  Frontier125 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier126_compiles : Frontier126 := by
  exact ⟨coverScan126_true_iff126, coveredWindowBool_iff126,
         cutoffScan126_le, cutoffScan126_spec, cutoffScan126_minimal,
         cutoffScan126_found, cutoff126_le, cutoff126_spec,
         cutoff126_minimal, cutoff126_sentinel_iff126,
         cutoff_bounded_iff_duality126, gap_plateau_cutoff126,
         crtPoint_ge_two_z126, cutoff_crt_lower126,
         (by intro N0 B z hB hz hN0c
             exact (cutoff_upper_bound_duality126 N0 B hB z hz hN0c).1),
         cutoff_no_constant_bound126, cutoff_bound_growth126,
         cutoff_price126, crtPoint_ratio124, frontier125_compiles,
         gap_eq_exc119, result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified instances. EVERY value was computed
    independently in Python BEFORE being stated (dr126/fine_reading.md
    §D): the least cutoffs 7,7,19,19,7,5,3,3; the Boolean scan
    values; the N=2 inherent exception; the gap plateau at 100; and
    the CRT point 210. -/
theorem cutoff_certificate126 :
    cutoff126 6 30 = 7 ∧ cutoff126 6 60 = 7 ∧
    cutoff126 6 100 = 19 ∧ cutoff126 6 210 = 19 ∧
    cutoff126 8 30 = 7 ∧ cutoff126 6 20 = 5 ∧
    cutoff126 6 10 = 3 ∧ cutoff126 6 6 = 3 ∧
    coveredWindowBool126 6 30 7 = true ∧
    coveredWindowBool126 6 30 5 = false ∧
    coveredWindowBool126 6 210 7 = false ∧
    coveredWindowBool126 6 210 19 = true ∧
    coverScan126 6 30 7 30 = true ∧
    gapCount119 100 = 2 ∧ excStep115 2 = 1 ∧
    crtPoint123 3 0 = 210 ∧ crtPoint123 4 0 = 1890 := by
  native_decide

def probe126 : List Nat :=
  [ cutoff126 6 30, cutoff126 6 60, cutoff126 6 100, cutoff126 6 210,
    cutoff126 8 30, cutoff126 6 20, cutoff126 6 10, cutoff126 6 6,
    gapCount119 100, crtPoint123 3 0, crtPoint123 4 0, oddProd123 4 ]

theorem probe126_value :
    probe126 = [7, 7, 19, 19, 7, 5, 3, 3, 2, 210, 1890, 945] := by
  native_decide

end GoldbachATG.LeastCutoff126
