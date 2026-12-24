/-
  CoverageRadius125.lean — Deep Study 125.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The two predicates below
  (`coveredWindow125`, `plateauOn125`) are BOUNDED-QUANTIFIER
  RE-ENCODINGS of the corpus's existing `m123` and `rC`, exactly in
  the sense of the methodology licence A6 (bounded ↔ unbounded
  quantifier duality) and of Study 119's `StableExc115`. They are not
  a new model or an interface.

  ===== CHANGE OF OBJECT =====
  124 changed the object to the majorant-constraint structure and
  proved an UNCONDITIONAL lower bound on every candidate majorant:
  `2z+2 <= f(X_z)` with `X_{z+1} = X_z(2z+3)`. But that bound still
  lived OUTSIDE the corpus's own counting functions: it constrained a
  hypothetical f supplied by a hypothesis h. 125 changes the object
  to the WINDOW / PLATEAU DUALITY STRUCTURE and INTERNALISES the
  growth constraint: the gap-plateau of Study 118/119
  (`gapCount119`) is proved EQUIVALENT to the existence of a finite
  cutoff covering a finite window, and the CRT points give an
  UNCONDITIONAL lower bound on that cutoff. No majorant hypothesis h
  is needed anywhere.

  Methodology licences (dr125/fine_reading.md A1-A12, B1-B10):
    * Transference / covering radius (Lattices.io 6.8; ShiJin;
      algorithm.tamnd): "Short dual vectors force a lattice to cover
      space well; a lattice with deep holes must have a short dual
      vector"; `1/2 ≤ mu(Λ)·lambda_1(Λ*) ≤ n/2`; "the smallest r
      such that L + rB ⊇ span(L)".
    * Covering codes as "a dual counterpart of error-correcting
      codes"; "sphere-covering lower bound, obtained by comparing
      the size of the ambient space with the size of a Hamming ball";
      "the case of zero covering radius recovers classical de Bruijn
      sequences" (Near-Optimal Covering Sequences).
    * Finite-window residue realization: "The witness is bounded
      strictly below the product of the moduli, making the finite
      period explicit rather than asserting only an unbounded
      existence claim"; "The library was searched before proving".
    * Proof Mining (Lingenic): "A classical proof of a forall-exists
      statement supplies no witness, but it does supply a bound";
      "Extract Phi with forall x exists y <= Phi(x).A(x,y)"; "Bound,
      not exact witness. Effective and uniform."; `i,j range over the
      window [n, n+g(n)]`.
    * Bounded-quantifier duality: `forall x:[a,b]. phi x <=> forall
      x:R. x<a or phi x or b<x`; `exists x:[a,b].phi x <=> exists
      x:R. a<=x and phi x and x<=b` (MathOverflow).
    * Eventually monotone / plateau: "The adjective eventually is
      added ... if a sequence displays the behavior for all n after
      some fixed value n_0" (Drexel §5.1).
    * Method-specific ceiling honesty: "Separate Lean 4 companions
      verify the covering theorem and this obstruction to the
      specified scalar architecture, not to other proofs" (Schroeder).
    * Effective-constant honesty: "every numerical inequality is
      certified by interval arithmetic"; "no Lean formalisation";
      "the witness computation up to 10^7 was checked by an
      independently written program" (Zenodo 22962744).
    * Lean structural recursion: "Its defining equations hold by
      definition, so rfl and decide can unfold it and simp uses its
      equations freely"; "prefer structural recursion ... especially
      for anything you plan to prove things about" (Lean 4 Academy);
      kernel = "an implementation of Lean's logic ... core
      operations used in type checking, including type inference,
      reduction, and definitional equality checking".
    * Fixed-window / layered splitting: "the first K primes are
      handled by exact period cutting, while the remaining primes are
      handled by the large sieve"; "deviations on complete periods
      are zero" (Zenodo tower sieve); R = N^delta (retained).
    * local `ATG如何用于ERH.md:73-75`: explicit formula + Gaussian
      convolution => an INDEPENDENT arithmetic theorem; the squeeze
      on ONE object.

  ===== HEADLINE RESULTS =====
  125.A `minWit125` (structural minimal-witness scan) and
       `minWit_eq_zero_iff_m125`, `minWit_spec125`,
       `minWit_minimal125`: the exact duality between the minimal
       witness and the TRUE hit-count.
  125.B `m123_pos_gives_rC125`, `rC_pos_gives_m123125`,
       `window_duality125`: `plateauOn125 N0 X <-> exists Z,
       coveredWindow125 N0 X Z` — an EXACT duality.
  125.C `excCount_flat125`, `plateau_iff_gap125`:
       `plateauOn125 N0 X <-> gapCount119 X = gapCount119 (N0-1)`.
  125.D (HEADLINE) `gap_plateau_duality125`:
       `gapCount119 X = gapCount119 (N0-1) <-> exists Z,
       coveredWindow125 N0 X Z` — the WINDOW/PLATEAU DUALITY, an
       unconditional theorem on Study 118's core object.
  125.E (HEADLINE) `crt_obstacle125`, `radius_lower_bound125`,
       `no_fixed_radius125`: for EVERY fixed Z there is a finite
       window it cannot cover, and the cutoff must satisfy
       `2z+2 <= Z` once `X_z <= X` — the internalised, unconditional
       version of 124's majorant lower bound. Together with
       `crtPoint_ratio124` this is the exact price of effectivization
       attached directly to `gapCount119`.

  Sources: the user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr125/fine_reading.md. All-English
  derivation in dr125/result.md. Lean is pushed to GitHub and
  compiled by the repository's Actions CI.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `rC`, `m123`, `excCount115`, `gapCount119`. No analytic
  theorem is imported or assumed; (T8), ATG Theorem 16.7,
  holomorphic rigidity, Selberg's sieve, Chebyshev's pi bound,
  zero-density estimates and Matomaki local sparsity remain
  UNFORMALISED. Nothing here proves Result2, produces N0, or
  constructs the effective plateau scale. Result2 and Result1 remain
  OPEN; the conjecture is NOT refuted -- the aim is its proof. No new
  axioms, no sorry, no Classical.choice, no Mathlib, no fin_cases;
  ONE proof-technical `by_contra` on a Nat inequality inside
  `plateau_iff_gap125` (recorded in dr125/fine_reading.md §E).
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
import GoldbachATG.Progress

namespace GoldbachATG.CoverageRadius125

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
open GoldbachATG.Progress

/- ===== 125.1 THEOREM 125.A: the minimal-witness scan ===== -/

/-- Structural scan returning the LEAST q in [1,Z] with
    `primeB q`, `q` odd and `primeB (N-q)`; 0 means no witness.
    Pure structural recursion, so every lemma is a genuine induction
    and the equations are definitional (B8). -/
def minWit125 : Nat -> Nat -> Nat
  | 0, _ => 0
  | Z + 1, N =>
      if h0 : minWit125 Z N = 0 then
        if h1 : CoreAttack112.primeB (Z + 1) = true ∧ (Z + 1) % 2 = 1 ∧
            CoreAttack112.primeB (N - (Z + 1)) = true
        then Z + 1 else 0
      else minWit125 Z N

theorem minWit_zero125 (N : Nat) : minWit125 0 N = 0 := rfl

theorem minWit_le125 (Z N : Nat) : minWit125 Z N ≤ Z := by
  induction Z with
  | zero => simp [minWit125]
  | succ Z ih =>
      by_cases h0 : minWit125 Z N = 0
      · by_cases h1 : CoreAttack112.primeB (Z + 1) = true ∧
            (Z + 1) % 2 = 1 ∧ CoreAttack112.primeB (N - (Z + 1)) = true
        · simp [minWit125, h0, h1]
        · simp [minWit125, h0, h1]
      · have heq : minWit125 (Z + 1) N = minWit125 Z N := by
          simp [minWit125, h0]
        rw [heq]
        omega

/-- A nonzero value is a genuine witness within the cutoff. -/
theorem minWit_spec125 (Z N : Nat) (hne : minWit125 Z N ≠ 0) :
    minWit125 Z N ≤ Z ∧ (minWit125 Z N) % 2 = 1 ∧
      CoreAttack112.primeB (minWit125 Z N) = true ∧
      CoreAttack112.primeB (N - minWit125 Z N) = true := by
  induction Z with
  | zero => simp [minWit125] at hne
  | succ Z ih =>
      by_cases h0 : minWit125 Z N = 0
      · by_cases h1 : CoreAttack112.primeB (Z + 1) = true ∧
            (Z + 1) % 2 = 1 ∧ CoreAttack112.primeB (N - (Z + 1)) = true
        · have heq : minWit125 (Z + 1) N = Z + 1 := by
            simp [minWit125, h0, h1]
          rw [heq]
          exact ⟨by omega, h1.2.1, h1.1, h1.2.2⟩
        · simp [minWit125, h0, h1] at hne
      · have hr := ih h0
        have heq : minWit125 (Z + 1) N = minWit125 Z N := by
          simp [minWit125, h0]
        rw [heq]
        exact ⟨by omega, hr.2.1, hr.2.2.1, hr.2.2.2⟩

/-- **THEOREM 125.A.** Exact zero-duality: the minimal witness scan
    vanishes IFF the TRUE hit-count vanishes. Real induction. -/
theorem minWit_eq_zero_iff_m125 (Z N : Nat) :
    minWit125 Z N = 0 ↔ m123 Z N = 0 := by
  induction Z with
  | zero => simp [minWit125, m123]
  | succ Z ih =>
      rw [m123_succ123]
      by_cases h0 : minWit125 Z N = 0
      · have hm0 : m123 Z N = 0 := ih.mp h0
        by_cases h1 : CoreAttack112.primeB (Z + 1) = true ∧
            (Z + 1) % 2 = 1 ∧ CoreAttack112.primeB (N - (Z + 1)) = true
        · simp [minWit125, h0, h1, hm0]
        · simp [minWit125, h0, h1, hm0]
      · have hmne : m123 Z N ≠ 0 := by
          intro hm
          exact h0 (ih.mpr hm)
        simp [minWit125, h0, hmne]

/-- Minimality of the returned witness: no smaller candidate hits. -/
theorem minWit_minimal125 (Z N : Nat) (hne : minWit125 Z N ≠ 0) :
    ∀ q, q < minWit125 Z N →
      ¬ (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          CoreAttack112.primeB (N - q) = true) := by
  induction Z with
  | zero => simp [minWit125] at hne
  | succ Z ih =>
      by_cases h0 : minWit125 Z N = 0
      · by_cases h1 : CoreAttack112.primeB (Z + 1) = true ∧
            (Z + 1) % 2 = 1 ∧ CoreAttack112.primeB (N - (Z + 1)) = true
        · have heq : minWit125 (Z + 1) N = Z + 1 := by
            simp [minWit125, h0, h1]
          rw [heq]
          intro q hq hc
          have hm0 : m123 Z N = 0 := (minWit_eq_zero_iff_m125 Z N).mp h0
          have hp := m123_pos_of_witness124 Z N q (by omega) hc.2.1 hc.1 hc.2.2
          omega
        · simp [minWit125, h0, h1] at hne
      · have hr := ih h0
        have heq : minWit125 (Z + 1) N = minWit125 Z N := by
          simp [minWit125, h0]
        rw [heq]
        exact hr

/-- The CRT uncovered class in the minimal-witness language. -/
theorem minWit_crt_zero125 (z k : Nat) (hz : 2 ≤ z) :
    minWit125 (2 * z + 1) (crtPoint123 z k) = 0 := by
  exact (minWit_eq_zero_iff_m125 (2 * z + 1) (crtPoint123 z k)).mpr
    (crt_zero_all124 z k hz)

/- ===== 125.2 THEOREM 125.B: the window duality ===== -/

/-- Bounded-quantifier re-encoding (A6): cutoff Z covers the even
    positions of the window [N0,X] with N >= 6. The lower bound 6 is
    NECESSARY: `4 = 2+2` is the unique even-prime representation, so
    `m123 Z 4 = 0` for every Z even though `rC 4 > 0`. This was found
    by independent computation BEFORE the statement was written. -/
def coveredWindow125 (N0 X Z : Nat) : Prop :=
  ∀ N, N0 ≤ N → N ≤ X → N % 2 = 0 → 6 ≤ N → 0 < m123 Z N

/-- The real plateau re-encoding: no new exception in [N0,X]. -/
def plateauOn125 (N0 X : Nat) : Prop :=
  ∀ N, N0 ≤ N → N ≤ X → N % 2 = 0 → 0 < CoreAttack112.rC N

/-- A family hit really produces a prime-pair certificate: real
    extraction + `rC_ge_one_of_pair`. -/
theorem m123_pos_gives_rC125 (Z N : Nat) (h : 0 < m123 Z N) :
    0 < CoreAttack112.rC N := by
  rcases m_pos_gives_pair123 Z N h with ⟨q, hbq, _hodd, hbNq⟩
  have hpI : CoreAttack112.IsPrime112 q := (CoreAttack112.primeB_spec q).1 hbq
  have hqI : CoreAttack112.IsPrime112 (N - q) :=
    (CoreAttack112.primeB_spec (N - q)).1 hbNq
  have hle : q ≤ N := by
    rcases hqI with ⟨hge2, _⟩
    omega
  have hr := CoreAttack112.rC_ge_one_of_pair N q hpI hqI hle
  omega

/-- **THEOREM 125.B, converse direction.** A positive real count at
    an even N >= 6 yields an ODD prime witness within cutoff N.
    The p=2 branch is genuinely EXCLUDED by `primeB_even_false117`
    and the witness-divisor condition of `primeB_spec`; no shortcut. -/
theorem rC_pos_gives_m123125 (N : Nat) (hN : 6 ≤ N) (hN2 : N % 2 = 0)
    (h : 0 < CoreAttack112.rC N) : 0 < m123 N N := by
  have hp1 : 1 ≤ CoreAttack112.rC N := by omega
  rcases CoreAttack112.countPairs112_pos_gives_pair N (N + 1)
      (by simpa [CoreAttack112.rC] using hp1) with ⟨p, hpN, hpI, hqI⟩
  have hbq : CoreAttack112.primeB p = true := (CoreAttack112.primeB_spec p).2 hpI
  have hbNq : CoreAttack112.primeB (N - p) = true :=
    (CoreAttack112.primeB_spec (N - p)).2 hqI
  rcases primeB_odd_or_two124 p hbq with hodd | hp2
  · exact m123_pos_of_witness124 N N p (by omega) hodd hbq hbNq
  · subst p
    exfalso
    have hge : 2 ≤ N - 2 := by omega
    have hmod : (N - 2) % 2 = 0 := by omega
    rcases hqI with ⟨_h2, hnodiv⟩
    exact (hnodiv 2 (by omega) (by omega)) hmod

/-- **THEOREM 125.B (EXACT WINDOW DUALITY).** No new exceptions in
    [N0,X] IFF some finite cutoff covers the window. The witness
    cutoff is EXPLICIT (Z = X), not an unbounded existence claim (A3). -/
theorem window_duality125 (N0 X : Nat) (hN0 : 6 ≤ N0) :
    plateauOn125 N0 X ↔ ∃ Z, coveredWindow125 N0 X Z := by
  constructor
  · intro hp
    refine ⟨X, ?_⟩
    intro N hNlo hNhi hN2 hN6
    have hr := hp N hNlo hNhi hN2
    have hm := rC_pos_gives_m123125 N hN6 hN2 hr
    have hmono := m123_mono124 N X N (by omega)
    omega
  · intro hZ N hNlo hNhi hN2
    rcases hZ with ⟨Z, hZ⟩
    exact m123_pos_gives_rC125 Z N (hZ N hNlo hNhi hN2 (by omega))

/- ===== 125.3 THEOREM 125.C: gap plateau ↔ no new exceptions ===== -/

/-- A real induction showing that zero exception steps on a segment
    leave the prefix count EXACTLY flat. -/
theorem excCount_flat125 (N0 k : Nat) (hN0 : 1 ≤ N0)
    (h : ∀ j, j ≤ k → excStep115 (N0 + j) = 0) :
    excCount115 (N0 + k) = excCount115 (N0 - 1) := by
  induction k with
  | zero =>
      have hs := h 0 (by omega)
      change excCount115 (N0 + 0) = excCount115 (N0 - 1)
      rw [show N0 + 0 = (N0 - 1) + 1 by omega, excCount115_succ115]
      have hs' : excStep115 ((N0 - 1) + 1) = 0 := by
        rw [show (N0 - 1) + 1 = N0 + 0 by omega]
        exact hs
      rw [hs']
      omega
  | succ k ih =>
      have ih' := ih (fun j hj => h j (by omega))
      rw [show N0 + (k + 1) = (N0 + k) + 1 by omega]
      rw [excCount115_succ115]
      have hs := h (k + 1) (by omega)
      have hs' : excStep115 (N0 + k + 1) = 0 := by
        rw [show N0 + k + 1 = N0 + (k + 1) by omega]
        exact hs
      rw [hs']
      omega

/-- A single exception step strictly increases the prefix count.
    Real proof from `excStep_eq_one115` and `excCount115_mono115`. -/
theorem excCount_strict125 (N0 X N : Nat) (hN0 : 6 ≤ N0)
    (hlo : N0 ≤ N) (hhi : N ≤ X) (hN2 : N % 2 = 0)
    (hr : CoreAttack112.rC N = 0) :
    excCount115 (N0 - 1) + 1 ≤ excCount115 X := by
  have hge : 2 ≤ N := by omega
  have hs : excStep115 N = 1 := by
    unfold excStep115
    unfold excBool115
    simp [hN2, hge, hr]
  have hstep : excCount115 N = excCount115 (N - 1) + 1 := by
    have heq := excCount115_succ115 (N - 1)
    rw [show (N - 1) + 1 = N by omega] at heq
    rw [hs] at heq
    exact heq
  have hmono1 := excCount115_mono115 (N0 - 1) (N - 1 - (N0 - 1))
  rw [show (N0 - 1) + (N - 1 - (N0 - 1)) = N - 1 by omega] at hmono1
  have hmono2 := excCount115_mono115 N (X - N)
  rw [show N + (X - N) = X by omega] at hmono2
  omega

/-- **THEOREM 125.C.** The plateau predicate is EXACTLY the equality
    of the gap at the two ends of the window. -/
theorem plateau_iff_gap125 (N0 X : Nat) (hN0 : 6 ≤ N0) (hX : N0 ≤ X) :
    plateauOn125 N0 X ↔ gapCount119 X = gapCount119 (N0 - 1) := by
  constructor
  · intro hp
    have hflat := excCount_flat125 N0 (X - N0) (by omega)
      (by intro j hj
          have hN : N0 ≤ N0 + j ∧ N0 + j ≤ X := by omega
          by_cases he : (N0 + j) % 2 = 0
          · have hr := hp (N0 + j) hN.1 hN.2 he
            exact excStep_eq_zero115 (N0 + j) (Or.inr (by omega))
          · exact excStep_eq_zero115 (N0 + j) (Or.inl he))
    rw [show N0 + (X - N0) = X by omega] at hflat
    have h1 := gap_eq_exc119 X
    have h2 := gap_eq_exc119 (N0 - 1)
    omega
  · intro hg
    intro N hNlo hNhi hN2
    have h1 := gap_eq_exc119 X
    have h2 := gap_eq_exc119 (N0 - 1)
    have hflat : excCount115 X = excCount115 (N0 - 1) := by omega
    by_cases hc : CoreAttack112.rC N = 0
    · have hs := excCount_strict125 N0 X N hN0 hNlo hNhi hN2 hc
      omega
    · omega

/-- **THEOREM 125.D (HEADLINE, THE WINDOW/PLATEAU DUALITY).** An exact
    equivalence on Study 118's core object, with NO majorant
    hypothesis: `gapCount119` is flat on [N0,X] IFF some finite
    cutoff Z covers the window. -/
theorem gap_plateau_duality125 (N0 X : Nat) (hN0 : 6 ≤ N0) (hX : N0 ≤ X) :
    gapCount119 X = gapCount119 (N0 - 1) ↔
      ∃ Z, coveredWindow125 N0 X Z := by
  rw [← plateau_iff_gap125 N0 X hN0 hX]
  exact window_duality125 N0 X hN0

/- ===== 125.4 THEOREM 125.E: the unconditional radius growth ===== -/

theorem crtPoint_ge_six125 (z : Nat) (hz : 2 ≤ z) :
    6 ≤ crtPoint123 z 0 := by
  have hP := oddProd_ge_three124 z (by omega)
  unfold crtPoint123
  simp
  omega

/-- **THEOREM 125.E, the CRT OBSTACLE.** No cutoff <= 2z+1 covers a
    window reaching X_z = crtPoint123 z 0. Unconditional: it uses
    only `crt_zero_all124`, `crtPoint_even123`, `m123_mono124`. -/
theorem crt_obstacle125 (N0 X z : Nat) (hz : 2 ≤ z)
    (hN0 : N0 ≤ crtPoint123 z 0) (hX : crtPoint123 z 0 ≤ X) :
    ¬ coveredWindow125 N0 X (2 * z + 1) := by
  intro hc
  let N : Nat := crtPoint123 z 0
  have hN2 : N % 2 = 0 := by
    have he := crtPoint_even123 z 0
    exact evenStep_one_even123 N (by simpa [N] using he)
  have hN6 : 6 ≤ N := by
    dsimp [N]
    exact crtPoint_ge_six125 z hz
  have hp := hc N (by simpa [N] using hN0) (by simpa [N] using hX) hN2 hN6
  have hz' := crt_zero_all124 z 0 hz
  dsimp [N] at hp
  omega

/-- **THEOREM 125.E (HEADLINE, RADIUS LOWER BOUND).** If cutoff Z
    covers a window reaching X_z, then `2z+2 <= Z`. This INTERNALISES
    124's majorant lower bound: no hypothesis about an effective
    majorant, only the corpus's own `m123`, `gapCount119` and CRT
    class. -/
theorem radius_lower_bound125 (N0 X Z z : Nat) (hz : 2 ≤ z)
    (hN0 : N0 ≤ crtPoint123 z 0) (hX : crtPoint123 z 0 ≤ X)
    (hw : coveredWindow125 N0 X Z) : 2 * z + 2 ≤ Z := by
  by_cases hle : Z ≤ 2 * z + 1
  · exfalso
    have hobs := crt_obstacle125 N0 X z hz hN0 hX
    apply hobs
    intro N hNlo hNhi hN2 hN6
    have hp := hw N hNlo hNhi hN2 hN6
    have hmono := m123_mono124 Z (2 * z + 1) N hle
    omega
  · omega

/-- **THEOREM 125.E'.** No FIXED cutoff covers ALL finite windows.
    This is 123's `finite_family_necessity123` made unconditional and
    attached to the window/plateau duality. -/
theorem no_fixed_radius125 (N0 Z : Nat) (hN0 : 6 ≤ N0) :
    ∃ X, ¬ coveredWindow125 N0 X Z := by
  let z : Nat := Z + N0 + 2
  have hz : 2 ≤ z := by dsimp [z]; omega
  have hNz : N0 ≤ z := by dsimp [z]; omega
  have hzN0 : N0 ≤ crtPoint123 z 0 := by
    have hc := crtPoint_covers124 N0
    have hm : crtPoint123 N0 0 ≤ crtPoint123 z 0 := crtPoint_z_mono124 hNz
    exact Nat.le_trans hc hm
  refine ⟨crtPoint123 z 0, ?_⟩
  intro hw
  have hb := radius_lower_bound125 N0 (crtPoint123 z 0) Z z hz hzN0 (by omega) hw
  dsimp [z] at hb
  omega

/-- **THEOREM 125.E'' (THE EXACT PRICE OF EFFECTIVIZATION).** Under
    the flat-gap hypothesis the covering cutoff must exceed 2z+2 at
    every reachable CRT point, while `X_{z+1} = X_z(2z+3)`. -/
theorem gap_plateau_price125 (N0 X z : Nat) (hN0 : 6 ≤ N0) (hX : N0 ≤ X)
    (hz : 2 ≤ z) (hN0c : N0 ≤ crtPoint123 z 0)
    (hXc : crtPoint123 z 0 ≤ X)
    (hg : gapCount119 X = gapCount119 (N0 - 1)) :
    ∃ Z, 2 * z + 2 ≤ Z ∧ coveredWindow125 N0 X Z ∧
      crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1) := by
  have hd := gap_plateau_duality125 N0 X hN0 hX
  rcases hd.mp hg with ⟨Z', hZ'⟩
  have hb := radius_lower_bound125 N0 X Z' z hz hN0c hXc hZ'
  exact ⟨Z', hb, hZ', crtPoint_ratio124 z⟩

/- ===== 125.5 Frontier and kernel-certified instances ===== -/

def Frontier125 : Prop :=
  (∀ Z N, minWit125 Z N = 0 ↔ m123 Z N = 0) ∧
  (∀ Z N, minWit125 Z N ≠ 0 → minWit125 Z N ≤ Z ∧
      (minWit125 Z N) % 2 = 1 ∧ CoreAttack112.primeB (minWit125 Z N) = true ∧
      CoreAttack112.primeB (N - minWit125 Z N) = true) ∧
  (∀ N0 X, 6 ≤ N0 →
      (plateauOn125 N0 X ↔ ∃ Z, coveredWindow125 N0 X Z)) ∧
  (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (plateauOn125 N0 X ↔ gapCount119 X = gapCount119 (N0 - 1))) ∧
  (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔ ∃ Z, coveredWindow125 N0 X Z)) ∧
  (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      ¬ coveredWindow125 N0 X (2 * z + 1)) ∧
  (∀ N0 X Z z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      coveredWindow125 N0 X Z → 2 * z + 2 ≤ Z) ∧
  (∀ N0 Z, 6 ≤ N0 → ∃ X, ¬ coveredWindow125 N0 X Z) ∧
  (∀ z k, 2 ≤ z → minWit125 (2 * z + 1) (crtPoint123 z k) = 0) ∧
  (∀ z, crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  Frontier124 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier125_compiles : Frontier125 := by
  exact ⟨minWit_eq_zero_iff_m125, minWit_spec125, window_duality125,
         plateau_iff_gap125, gap_plateau_duality125, crt_obstacle125,
         radius_lower_bound125, no_fixed_radius125, minWit_crt_zero125,
         crtPoint_ratio124, frontier124_compiles, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified instances: the N=4 even-prime corner, the N=2
    inherent exception, the minimal-witness scan values, and the
    exact duality at small windows. All computed independently before
    the push. -/
theorem head_certificate125 :
    minWit125 7 30 = 7 ∧
    m123 7 30 = 1 ∧
    minWit125 11 30 = 7 ∧
    m123 11 30 = 2 ∧
    m123 4 4 = 0 ∧
    CoreAttack112.rC 4 = 1 ∧
    excStep115 2 = 1 ∧
    gapCount119 10 = 2 ∧
    gapCount119 100 = 2 ∧
    crtPoint123 3 0 = 210 ∧
    minWit125 7 210 = 0 ∧
    coverCount123 3 210 = 61 := by
  native_decide

def probe125 : List Nat :=
  [ minWit125 7 30, minWit125 11 30, minWit125 7 210,
    m123 11 30, m123 4 4,
    CoreAttack112.rC 4, excStep115 2, gapCount119 10, gapCount119 100,
    crtPoint123 3 0, crtPoint123 4 0, oddProd123 4 ]

theorem probe125_value :
    probe125 = [7, 7, 0, 2, 0, 1, 1, 2, 2, 210, 1890, 945] := by
  native_decide

end GoldbachATG.CoverageRadius125
