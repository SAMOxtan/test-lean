/-
  LocalCutoff127.lean — Deep Study 127.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round changes the OBJECT once
  more: 126 internalised 125's unbounded existential cutoff into the
  corpus's OWN least-cutoff function `cutoff126`. 127 LOCALISES that
  function: it defines, by the SAME generic structural bounded-search
  kernel (A1/A2's `least-witness` / `minimal_n`, generic over the
  decidable predicate P), a per-instance least witness `localCut127 N`
  and proves the UNCONDITIONAL EXACT IDENTITY

        cutoff126 N0 X = maxDemand127 N0 X

  where `maxDemand127` is a finite max over N <= X of the local
  "demands". This is the finite-expansion equivalence of A3/A6/A10
  ("A quantifier whose bound variables range over a *concrete,
  finite* set is not really a quantifier at all: it is shorthand for a
  finite conjunction (`forall`) or disjunction (`exists`)"; "The
  rewrite emits the **whole substituted body**, guard included"; "An
  empty interval (`l > u`) is likewise exact: `forall` collapses to
  `true` ... and `exists` to `false`"), the least-upper-envelope /
  max-equals-an-operand pattern of A4/A5/A8, and the `∀x∃y <= Φ(x)`
  shape of proof mining (retained A12 of 126).

  The generic kernel is NOT a shadow model: theorem
  `leastBy127_eq_cutoffScan126` proves, by induction on the recursion
  index, that instantiating it at `coveredWindowBool126 N0 X` IS
  126's `cutoffScan126`. So no second copy of the corpus is created.

  ===== HEADLINE RESULTS =====
  127.A `leastBy127` and its four generic laws (`le`, `spec`,
       `minimal`, `found`), plus the cross-check with `cutoffScan126`.
  127.B `localOK127`, `localCut127`, its four laws, and
       `localCut127_le_iff_rC127` (local cutoff bounded by N <=> the
       REAL count rC N is positive, for even N >= 6).
  127.C `m123_saturate127`, `maxOf127` and its three laws, the generic
       `leastBy_eq_maxOf127`, `demand127`, `demand_le_iff_ok127`,
       `demand_cover_iff127`, and the HEADLINE UNCONDITIONAL EXACT
       IDENTITY `cutoff_eq_maxDemand127`.
  127.D `maxDemand_le_iff_local127`, `gap_plateau_local127` (the EXACT
       localization of 118's gap plateau onto a conjunction of
       per-instance local existential facts), `localCut_crt_lower127`,
       `maxDemand_crt_lower127`, and the HEADLINE
       `cutoff_crt_local_witness127`: 126's constraint on ANY upper
       bound B is WITNESSED BY ONE LOCAL DEMAND.
  127.E `Frontier127`, `local_certificate127`, `probe127`.

  Methodology licences (dr127/fine_reading.md A1-A12, B1-B12, C1-C6):
    * Agda `General-Properties` (Tom de Jong), BODY: "`least-witness :
      (P : ℕ → Type) → (∀ n → isProp (P n)) → (∀ n → Dec (P n)) →
      ∥ Σ ℕ P ∥ → Σ ℕ P`"; "`least-P n = P n × ((m : ℕ) → m < n →
      ¬ (P m))`"; "`boundedSearch-aux : (n k : ℕ) → P n → Σ ℕ
      least-P ⊎ ((m : ℕ) → m ≤ k → ¬ (P m))`" — generic over P, and
      minimality as the strengthening that makes the proof work.
    * ProofWiki "Max Operation Equals an Operand", BODY: "`∃ i ∈
      [1..n] : x_i = max {x_1,...,x_n}`"; "We will prove the result by
      induction on the number of operands n"; "`max {x_1,...,x_k,
      x_{k+1}} = max {max {x_1,...,x_k}, x_{k+1}}`".
    * `finite_expand.rs` (oxiz), BODY: "Exact finite-range expansion
      of quantifiers over a finite box"; "`(forall ((i Int)) ...)) ≡
      ⋀_{v=l..u} body(v)`"; "# Why this is an *equivalence*, not an
      approximation"; "Declining costs completeness only, never
      soundness".
    * Lean "Theorem Proving in Lean 4", BODY: "The constructors and
      the recursors provide the only means of defining functions on
      these types"; "The equations used to define these functions
      hold definitionally"; Lean reference "递归定义", BODY:
      "实现结构递归所用的构造本身仍是基于递归器实现的".
    * "The True Concurrency of Herbrand's Theorem" (LACL), BODY:
      "there is a finite set of witnesses ... s.t. ⊨ φ(t̄_1) ∨ ... ∨
      φ(t̄_n)"; "A 1st order formula φ is valid in classical logic
      iff it has a Herbrand proof".
    * LLVM "Data flow analysis", BODY: "we join the information from
      all predecessor basic blocks"; "`out = transfer(basic_block,
      join(in_1, ..., in_n))`"; "If the lattice has a finite height
      and transfer functions are monotonic the algorithm is
      guaranteed to terminate".
    * "Quantifier factoring", BODY: "∀y Spec(x,y) ⟺ ¬∃y
      ¬Spec(x,y)"; "This is the central factorization. The universal
      obligation is rewritten as failed counterexample search";
      "One counterexample is decisive. No counterexample is only
      corroboration unless the search is complete".
    * "Supremum" (Control Education), BODY: "The supremum ... is the
      smallest number that no element of the set exceeds"; "If a set
      has a largest element, this maximum is also the supremum".
    * Bounded-Domain Exhaustive Search (Abstractopedia), BODY:
      "Witness retention ... Retaining the witness makes the result
      independently checkable"; "Checking up to k says exactly
      nothing about k+1"; "The discipline is to report the bound
      alongside the result, always".
    * Retained 118-126: bounded-quantifier duality,
      eventually-monotone plateau, transference / covering codes,
      finite-window residue realization, proof mining, Lean
      structural recursion / kernel, fixed-window layered splitting,
      local `ATG如何用于ERH.md:73-75` explicit formula + Gaussian
      convolution => an INDEPENDENT arithmetic theorem, and 126's
      least-cutoff duality.

  Sources: the user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr127/fine_reading.md. All-English
  derivation in dr127/result.md. Lean is pushed to GitHub and
  compiled by the repository's Actions CI.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `rC`, `m123`, `gapCount119`, `cutoff126`. No analytic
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
import GoldbachATG.LeastCutoff126
import GoldbachATG.Progress

namespace GoldbachATG.LocalCutoff127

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

/- ===== 127.1 THEOREM 127.A: the GENERIC bounded-search kernel ===== -/

/-- The generic least witness of an arbitrary kernel-decidable Bool
    predicate P, searched over 0,...,Z, with Z+1 as the honest
    sentinel. Structural recursion in the LAST argument (B1/B2), so
    every law below is a genuine induction. This is exactly the
    `least-witness` / `boundedSearch` shape of A1/A2, but in core
    Lean over Bool. -/
def leastBy127 (P : Nat -> Bool) : Nat -> Nat
  | 0 => if P 0 = true then 0 else 1
  | Z + 1 =>
      if leastBy127 P Z ≤ Z then leastBy127 P Z
      else if P (Z + 1) = true then Z + 1 else Z + 2

theorem leastBy127_le (P : Nat -> Bool) (Z : Nat) : leastBy127 P Z ≤ Z + 1 := by
  induction Z with
  | zero =>
      by_cases h : P 0 = true
      · simp [leastBy127, h]
      · simp [leastBy127, h]
  | succ Z ih =>
      by_cases hc : leastBy127 P Z ≤ Z
      · simp [leastBy127, hc]
        omega
      · by_cases h : P (Z + 1) = true
        · simp [leastBy127, hc, h]
        · simp [leastBy127, hc, h]

theorem leastBy127_spec (P : Nat -> Bool) (Z : Nat) (hc : leastBy127 P Z ≤ Z) :
    P (leastBy127 P Z) = true := by
  induction Z with
  | zero =>
      have h0 : leastBy127 P 0 = 0 := by omega
      by_cases h : P 0 = true
      · simpa [h0] using h
      · have hs : leastBy127 P 0 = 1 := by simp [leastBy127, h]
        omega
  | succ Z ih =>
      by_cases hcZ : leastBy127 P Z ≤ Z
      · have heq : leastBy127 P (Z + 1) = leastBy127 P Z := by
          simp [leastBy127, hcZ]
        rw [heq]
        exact ih hcZ
      · by_cases h : P (Z + 1) = true
        · have heq : leastBy127 P (Z + 1) = Z + 1 := by
            simp [leastBy127, hcZ, h]
          rw [heq]
          exact h
        · have heq : leastBy127 P (Z + 1) = Z + 2 := by
            simp [leastBy127, hcZ, h]
          omega

/-- The `least-P n = P n × (∀ m < n, ¬ P m)` property (A1/A2). -/
theorem leastBy127_minimal (P : Nat -> Bool) (Z W : Nat) (hWZ : W ≤ Z)
    (hW : W < leastBy127 P Z) : P W = false := by
  induction Z generalizing W with
  | zero =>
      have hW0 : W = 0 := by omega
      subst W
      cases h : P 0 <;> simp_all [leastBy127]
  | succ Z ih =>
      by_cases hcZ : leastBy127 P Z ≤ Z
      · have heq : leastBy127 P (Z + 1) = leastBy127 P Z := by
          simp [leastBy127, hcZ]
        rw [heq] at hW
        by_cases hWZ' : W ≤ Z
        · exact ih W hWZ' hW
        · omega
      · have hsent : leastBy127 P Z = Z + 1 := by
          have hle := leastBy127_le P Z
          omega
        by_cases hWZ' : W ≤ Z
        · exact ih W hWZ' (by omega)
        · have hWe : W = Z + 1 := by omega
          subst W
          cases h : P (Z + 1) <;> simp_all [leastBy127]

theorem leastBy127_found (P : Nat -> Bool) (Z : Nat)
    (h : ∃ W, W ≤ Z ∧ P W = true) : leastBy127 P Z ≤ Z := by
  induction Z with
  | zero =>
      rcases h with ⟨W, hW, hb⟩
      have hW0 : W = 0 := by omega
      subst W
      simp [leastBy127, hb]
  | succ Z ih =>
      by_cases hcZ : leastBy127 P Z ≤ Z
      · simp [leastBy127, hcZ]
        omega
      · rcases h with ⟨W, hW, hb⟩
        by_cases hWZ : W ≤ Z
        · have := ih ⟨W, hWZ, hb⟩
          omega
        · have hWe : W = Z + 1 := by omega
          subst W
          simp [leastBy127, hcZ, hb]

/-- **HONEST CROSS-CHECK.** The generic kernel at the Boolean window
    predicate IS 126's `cutoffScan126`; no shadow model was created. -/
theorem leastBy127_eq_cutoffScan126 (N0 X Z : Nat) :
    leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z := by
  induction Z with
  | zero => simp [leastBy127, cutoffScan126]
  | succ Z ih => simp [leastBy127, cutoffScan126, ih]

/- ===== 127.2 THEOREM 127.B: the local least witness ===== -/

/-- Local acceptance: a genuinely positive hit-count inside cutoff Z. -/
def localOK127 (Z N : Nat) : Bool := decide (0 < m123 Z N)

/-- `localCut127 N` is the LEAST cutoff Z <= N with a positive
    `m123 Z N`; sentinel N+1 if none. For an even N >= 6 this is the
    least odd prime in a genuine Goldbach representation of N. -/
def localCut127 (N : Nat) : Nat := leastBy127 (fun Z => localOK127 Z N) N

theorem localCut127_le (N : Nat) : localCut127 N ≤ N + 1 := by
  unfold localCut127
  exact leastBy127_le _ N

theorem localCut127_spec (N : Nat) (hc : localCut127 N ≤ N) :
    0 < m123 (localCut127 N) N := by
  unfold localCut127 at hc ⊢
  have hs := leastBy127_spec (fun Z => localOK127 Z N) N hc
  by_cases h : 0 < m123 (leastBy127 (fun Z => localOK127 Z N) N) N
  · exact h
  · simp [localOK127, h] at hs

theorem localCut127_minimal (N W : Nat) (hWN : W ≤ N)
    (hW : W < localCut127 N) : m123 W N = 0 := by
  unfold localCut127 at hW
  have hf := leastBy127_minimal (fun Z => localOK127 Z N) N W hWN hW
  by_cases h : 0 < m123 W N
  · simp [localOK127, h] at hf
  · omega

/-- Any Z <= N that locally works dominates the local least witness. -/
theorem localCut127_le_of_ok127 (N Z : Nat) (hZ : Z ≤ N)
    (hok : 0 < m123 Z N) : localCut127 N ≤ Z := by
  by_cases hlt : Z < localCut127 N
  · have hf := localCut127_minimal N Z hZ hlt
    omega
  · omega

/-- **THEOREM 127.B.** The local witness is bounded by N EXACTLY when
    the REAL count `rC N` is positive (even N >= 6). Both directions
    use 125's bridges `m123_pos_gives_rC125` and
    `rC_pos_gives_m123125`; NO analytic input. -/
theorem localCut127_le_iff_rC127 (N : Nat) (hN : 6 ≤ N) (hN2 : N % 2 = 0) :
    localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N := by
  constructor
  · intro hc
    exact m123_pos_gives_rC125 (localCut127 N) N (localCut127_spec N hc)
  · intro hr
    exact localCut127_le_of_ok127 N N (by omega)
      (rC_pos_gives_m123125 N hN hN2 hr)

/- ===== 127.3 THEOREM 127.C: saturation, max envelope, exact identity ===== -/

/-- `m123` saturates at Z = N: for q > N, `N - q = 0` and
    `primeB 0 = false`, so the extra summands vanish. Real induction
    using `m123_succ123`, NO assumption about the primes. -/
theorem m123_saturate127 (Z N : Nat) (h : N ≤ Z) : m123 Z N = m123 N N := by
  induction Z generalizing N with
  | zero =>
      have hN0 : N = 0 := by omega
      subst N
      rfl
  | succ Z ih =>
      by_cases hNZ : N ≤ Z
      · rw [m123_succ123]
        have ih' := ih N hNZ
        rw [ih']
        have hsub : N - (Z + 1) = 0 := by omega
        have hb : CoreAttack112.primeB (N - (Z + 1)) = false := by
          rw [hsub]
          native_decide
        simp [hb]
      · have heq : Z + 1 = N := by omega
        rw [heq]

/-- Finite maximum of a weight function over 0,...,X (A5/A8/A11:
    join = least upper bound; max equals an operand). -/
def maxOf127 (f : Nat -> Nat) : Nat -> Nat
  | 0 => f 0
  | X + 1 => max (maxOf127 f X) (f (X + 1))

theorem maxOf_ge127 (f : Nat -> Nat) (X N : Nat) (hN : N ≤ X) :
    f N ≤ maxOf127 f X := by
  induction X generalizing N with
  | zero =>
      have hN0 : N = 0 := by omega
      subst N
      simp [maxOf127]
  | succ X ih =>
      by_cases hNX : N ≤ X
      · exact Nat.le_trans (ih N hNX) (Nat.le_max_left _ _)
      · have hNe : N = X + 1 := by omega
        subst N
        exact Nat.le_max_right _ _

theorem maxOf_le127 (f : Nat -> Nat) (X Z : Nat)
    (h : ∀ N, N ≤ X → f N ≤ Z) : maxOf127 f X ≤ Z := by
  induction X with
  | zero =>
      change f 0 ≤ Z
      exact h 0 (by omega)
  | succ X ih =>
      change max (maxOf127 f X) (f (X + 1)) ≤ Z
      exact (Nat.max_le).2
        ⟨ih (by intro N hN; exact h N (by omega)), h (X + 1) (by omega)⟩

/-- ProofWiki "Max Operation Equals an Operand", in kernel language:
    if W is below the finite max, some operand exceeds W. -/
theorem maxOf_witness127 (f : Nat -> Nat) (X W : Nat)
    (hW : W < maxOf127 f X) : ∃ N, N ≤ X ∧ W < f N := by
  induction X generalizing W with
  | zero =>
      change W < f 0 at hW
      exact ⟨0, by omega, hW⟩
  | succ X ih =>
      change W < max (maxOf127 f X) (f (X + 1)) at hW
      by_cases ha : maxOf127 f X ≤ W
      · by_cases hb : f (X + 1) ≤ W
        · have hm := (Nat.max_le).2 ⟨ha, hb⟩
          omega
        · exact ⟨X + 1, by omega, by omega⟩
      · have hWa : W < maxOf127 f X := by omega
        rcases ih W hWa with ⟨N, hNX, hWN⟩
        exact ⟨N, by omega, hWN⟩

/-- **GENERIC MAX-ENVELOPE THEOREM.** If P is exactly the threshold
    predicate "all weights f N (N <= X) are <= Z", then the least
    witness of P over 0,...,X is exactly the finite maximum of f.
    This is the finite-expansion equivalence (A3) plus the
    least-upper-envelope characterisation (A4/A11), proved once and
    for all by the kernel laws. -/
theorem leastBy_eq_maxOf127 (P : Nat -> Bool) (f : Nat -> Nat) (X : Nat)
    (hP : ∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z))
    (hf : ∀ N, N ≤ X → f N ≤ X + 1) :
    leastBy127 P X = maxOf127 f X := by
  have hMle : maxOf127 f X ≤ X + 1 := maxOf_le127 f X (X + 1) hf
  by_cases hMX : maxOf127 f X ≤ X
  · have hPM : P (maxOf127 f X) = true :=
      (hP (maxOf127 f X) hMX).2 (by intro N hN; exact maxOf_ge127 f X N hN)
    have hfound : leastBy127 P X ≤ X :=
      leastBy127_found P X ⟨maxOf127 f X, hMX, hPM⟩
    have hspec : P (leastBy127 P X) = true := leastBy127_spec P X hfound
    have hall : ∀ N, N ≤ X → f N ≤ leastBy127 P X :=
      (hP (leastBy127 P X) hfound).1 hspec
    have hM_le_c : maxOf127 f X ≤ leastBy127 P X :=
      maxOf_le127 f X (leastBy127 P X) hall
    have hc_le_M : leastBy127 P X ≤ maxOf127 f X := by
      by_cases hlt : maxOf127 f X < leastBy127 P X
      · have hf' := leastBy127_minimal P X (maxOf127 f X) hMX hlt
        rw [hf'] at hPM
        cases hPM
      · omega
    omega
  · have hMeq : maxOf127 f X = X + 1 := by omega
    have hcle := leastBy127_le P X
    have hc_eq : leastBy127 P X = X + 1 := by
      by_cases hcf : leastBy127 P X ≤ X
      · have hspec := leastBy127_spec P X hcf
        have hall : ∀ N, N ≤ X → f N ≤ leastBy127 P X :=
          (hP (leastBy127 P X) hcf).1 hspec
        have := maxOf_le127 f X (leastBy127 P X) hall
        omega
      · omega
    omega

/-- Eligible positions: inside the window, even, at least 6. The
    EXACT encoding contract of A12 for the finite instance space. -/
def eligible127 (N0 N : Nat) : Bool := decide (N0 ≤ N ∧ N % 2 = 0 ∧ 6 ≤ N)

/-- The saturated local demand. A local sentinel (`localCut127 N =
    N+1`, i.e. NO local witness) is CLAMPED to the global sentinel
    X+1, so the finite max never lies about the window. Non-eligible
    positions contribute 0. -/
def demand127 (N0 X N : Nat) : Nat :=
  if eligible127 N0 N = false then 0
  else if localCut127 N ≤ N then localCut127 N else X + 1

def maxDemand127 (N0 X : Nat) : Nat := maxOf127 (demand127 N0 X) X

/-- **KEY LEMMA.** Inside the bound Z <= X, the demand at a position
    is <= Z EXACTLY when that position is locally accepted at Z. The
    sentinel branch uses `m123_saturate127`; the found branch uses
    `localCut127_spec` / `m123_mono124` /
    `localCut127_le_of_ok127`. -/
theorem demand_le_iff_ok127 (N0 X Z N : Nat) (hZ : Z ≤ X) (_hN : N ≤ X) :
    demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N) := by
  unfold demand127
  by_cases he : eligible127 N0 N = false
  · simp [he]
  · have heT : eligible127 N0 N = true := by
      cases h' : eligible127 N0 N <;> simp_all
    simp [he]
    by_cases hlc : localCut127 N ≤ N
    · simp [hlc]
      constructor
      · intro hle
        have hs := localCut127_spec N hlc
        have hm := m123_mono124 (localCut127 N) Z N hle
        omega
      · intro hok
        by_cases hZN : Z ≤ N
        · exact localCut127_le_of_ok127 N Z hZN hok
        · have hsat := m123_saturate127 Z N (by omega)
          have hokN : 0 < m123 N N := by omega
          have hcN := localCut127_le_of_ok127 N N (by omega) hokN
          omega
    · simp [hlc]
      constructor
      · intro hbad
        omega
      · intro hok
        have hzero : m123 Z N = 0 := by
          by_cases hZN : Z ≤ N
          · exact localCut127_minimal N Z hZN (by omega)
          · have hsat := m123_saturate127 Z N (by omega)
            have hzNN := localCut127_minimal N N (by omega) (by omega)
            omega
        omega

/-- **THEOREM 127.C (finite expansion).** The Boolean window scan is
    EXACTLY the conjunction of the local demands. This is the
    `∀` half of the finite-expansion equivalence (A3/A6/A10),
    discharged by 126's `coverScan126_true_iff126`. -/
theorem demand_cover_iff127 (N0 X Z : Nat) (hZ : Z ≤ X) :
    coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z := by
  unfold coveredWindowBool126
  rw [coverScan126_true_iff126]
  constructor
  · intro h N hN
    apply (demand_le_iff_ok127 N0 X Z N hZ hN).2
    intro heT
    have helig : N0 ≤ N ∧ N % 2 = 0 ∧ 6 ≤ N := by
      simpa [eligible127] using heT
    have hn := h N hN
    by_cases hm : m123 Z N = 0
    · exact (False.elim (hn ⟨helig.1, hN, helig.2.1, helig.2.2, hm⟩))
    · omega
  · intro hd N hN hbad
    rcases hbad with ⟨h1, _h2, h3, h4, h5⟩
    have heT : eligible127 N0 N = true := by
      simp [eligible127, h1, h3, h4]
    have hpos := (demand_le_iff_ok127 N0 X Z N hZ hN).1 (hd N hN) heT
    omega

/-- **HEADLINE 127.C: UNCONDITIONAL EXACT IDENTITY.** The global
    least-cutoff function of 126 IS the finite maximum of the
    saturated local demands. No hypothesis, no majorant, no
    assumption that any covering cutoff exists, no target Iff. -/
theorem cutoff_eq_maxDemand127 (N0 X : Nat) :
    cutoff126 N0 X = maxDemand127 N0 X := by
  unfold cutoff126 maxDemand127
  rw [← leastBy127_eq_cutoffScan126 N0 X X]
  apply leastBy_eq_maxOf127
  · intro Z hZ
    exact demand_cover_iff127 N0 X Z hZ
  · intro N hN
    unfold demand127
    by_cases he : eligible127 N0 N = false
    · simp [he]
    · by_cases hlc : localCut127 N ≤ N
      · simp [he, hlc]
        have hle := localCut127_le N
        omega
      · simp [he, hlc]

/- ===== 127.4 THEOREM 127.D: localization and the one-witness constraint ===== -/

theorem maxDemand_le_iff_local127 (N0 X : Nat) :
    maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N := by
  constructor
  · intro hM N hN heT
    have hdN : demand127 N0 X N ≤ X :=
      Nat.le_trans (maxOf_ge127 (demand127 N0 X) X N hN) hM
    by_cases hlc : localCut127 N ≤ N
    · exact hlc
    · exfalso
      have heF : ¬ eligible127 N0 N = false := by
        cases h' : eligible127 N0 N <;> simp_all
      simp [demand127, heF, hlc] at hdN
      omega
  · intro hall
    apply maxOf_le127
    intro N hN
    unfold demand127
    by_cases he : eligible127 N0 N = false
    · simp [he]
    · have heT : eligible127 N0 N = true := by
        cases h' : eligible127 N0 N <;> simp_all
      have hlc := hall N hN heT
      simp [he, hlc]
      omega

/-- **HEADLINE 127.D: LOCALIZATION OF THE GAP PLATEAU.** 126's exact
    duality plus the max identity: the gap is flat on [N0,X] IFF EVERY
    eligible even N <= X has its own local least witness bounded by N.
    A global forall-exists statement becomes a finite conjunction of
    per-instance existential facts -- with an EXPLICIT bound, no
    majorant, no new Iff of the target. -/
theorem gap_plateau_local127 (N0 X : Nat) (hN0 : 6 ≤ N0) (hX : N0 ≤ X) :
    gapCount119 X = gapCount119 (N0 - 1) ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N := by
  rw [gap_plateau_cutoff126 N0 X hN0 hX]
  rw [cutoff_eq_maxDemand127 N0 X]
  exact maxDemand_le_iff_local127 N0 X

/-- **LOCAL CRT LOWER BOUND.** At the CRT point itself the local least
    witness exceeds 2z+1: `crt_zero_all124` gives no witness up to
    2z+1, and the local `minimal` law plus `m123_mono124` convert that
    into a genuine local growth statement. -/
theorem localCut_crt_lower127 (z : Nat) (hz : 2 ≤ z) :
    2 * z + 2 ≤ localCut127 (crtPoint123 z 0) := by
  have hbound : 2 * z + 1 ≤ crtPoint123 z 0 := by
    have h := crtPoint_ge_two_z126 z hz
    omega
  have hz0 : m123 (2 * z + 1) (crtPoint123 z 0) = 0 :=
    crt_zero_all124 z 0 hz
  by_cases hle : localCut127 (crtPoint123 z 0) ≤ 2 * z + 1
  · have hs := localCut127_spec (crtPoint123 z 0) (by omega)
    have hm := m123_mono124 (localCut127 (crtPoint123 z 0)) (2 * z + 1)
      (crtPoint123 z 0) hle
    omega
  · omega

/-- Consistency: the identity CONSERVES 126's unconditional growth. -/
theorem maxDemand_crt_lower127 (N0 X z : Nat) (hz : 2 ≤ z)
    (hN0c : N0 ≤ crtPoint123 z 0) (hXc : crtPoint123 z 0 ≤ X) :
    2 * z + 2 ≤ maxDemand127 N0 X := by
  rw [← cutoff_eq_maxDemand127 N0 X]
  exact cutoff_crt_lower126 N0 X z hz hN0c hXc

/-- Any function B bounding `cutoff126` bounds the whole finite
    demand envelope. The localized version of 126's constraint on B. -/
theorem cutoff_upper_bound_local127 (N0 : Nat) (B : Nat -> Nat) (X : Nat)
    (hB : ∀ X, cutoff126 N0 X ≤ B X) :
    maxDemand127 N0 X ≤ B X := by
  rw [← cutoff_eq_maxDemand127 N0 X]
  exact hB X

/-- **HEADLINE 127.D': THE CONSTRAINT IS WITNESSED BY ONE LOCAL
    DEMAND.** 126 proved `2z+2 <= B(X_z)` for ANY upper bound B. The
    max identity shows the constraint is not a diffuse global fact
    but is carried by a SINGLE eligible even position N <= X_z. This
    is the exact localized shape of the missing effective bound. -/
theorem cutoff_crt_local_witness127 (N0 : Nat) (B : Nat -> Nat) (z : Nat)
    (hB : ∀ X, cutoff126 N0 X ≤ B X) (hz : 2 ≤ z)
    (hN0c : N0 ≤ crtPoint123 z 0) :
    ∃ N, N ≤ crtPoint123 z 0 ∧ eligible127 N0 N = true ∧
      2 * z + 2 ≤ demand127 N0 (crtPoint123 z 0) N ∧
      demand127 N0 (crtPoint123 z 0) N ≤ B (crtPoint123 z 0) := by
  let X : Nat := crtPoint123 z 0
  have hXc : X = crtPoint123 z 0 := rfl
  have hlow : 2 * z + 2 ≤ cutoff126 N0 X := by
    dsimp [X]
    exact cutoff_crt_lower126 N0 (crtPoint123 z 0) z hz hN0c (by omega)
  have hMlow : 2 * z + 1 < maxDemand127 N0 X := by
    rw [← cutoff_eq_maxDemand127 N0 X]
    omega
  change 2 * z + 1 < maxOf127 (demand127 N0 X) X at hMlow
  rcases maxOf_witness127 (demand127 N0 X) X (2 * z + 1) hMlow with
    ⟨N, hNX, hWN⟩
  have hMleB : maxDemand127 N0 X ≤ B (crtPoint123 z 0) := by
    dsimp [X]
    exact cutoff_upper_bound_local127 N0 B (crtPoint123 z 0) hB
  have hdem_le : demand127 N0 X N ≤ B (crtPoint123 z 0) := by
    have hg := maxOf_ge127 (demand127 N0 X) X N hNX
    have heq : maxOf127 (demand127 N0 X) X = maxDemand127 N0 X := rfl
    omega
  have heT : eligible127 N0 N = true := by
    by_cases he : eligible127 N0 N = false
    · have hd : demand127 N0 X N = 0 := by simp [demand127, he]
      omega
    · cases h' : eligible127 N0 N <;> simp_all
  refine ⟨N, ?_, heT, ?_, ?_⟩
  · dsimp [X] at hNX ⊢
    exact hNX
  · dsimp [X] at hWN ⊢
    omega
  · dsimp [X] at hdem_le ⊢
    exact hdem_le

/- ===== 127.5 Frontier and kernel-certified instances ===== -/

def Frontier127 : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) ∧
  (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
  (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
  (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
  (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) ∧
  (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
      (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
      (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
  (∀ N0 X Z N, Z ≤ X → N ≤ X →
      (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
  (∀ N0 X Z, Z ≤ X →
      (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) ∧
  (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
  (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) ∧
  (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
  (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
  (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) ∧
  (∀ N0 (B : Nat -> Nat) X, (∀ X, cutoff126 N0 X ≤ B X) →
      maxDemand127 N0 X ≤ B X) ∧
  (∀ N0 (B : Nat -> Nat) z, (∀ X, cutoff126 N0 X ≤ B X) → 2 ≤ z →
      N0 ≤ crtPoint123 z 0 →
      ∃ N, N ≤ crtPoint123 z 0 ∧ eligible127 N0 N = true ∧
        2 * z + 2 ≤ demand127 N0 (crtPoint123 z 0) N ∧
        demand127 N0 (crtPoint123 z 0) N ≤ B (crtPoint123 z 0)) ∧
  Frontier126 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier127_compiles : Frontier127 := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127, m123_saturate127,
         maxOf_le127, maxOf_ge127, maxOf_witness127,
         leastBy_eq_maxOf127, demand_le_iff_ok127,
         demand_cover_iff127, cutoff_eq_maxDemand127,
         maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127,
         frontier126_compiles, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified instances. EVERY value was computed
    independently in Python BEFORE being stated (dr127/fine_reading.md
    §D): the local least witnesses 3,3,3,5,3,3,5,3,7,3,11; the
    maxDemand values 7,19,19,7; the eligibility and saturation
    checks. -/
theorem local_certificate127 :
    localCut127 6 = 3 ∧ localCut127 8 = 3 ∧ localCut127 10 = 3 ∧
    localCut127 12 = 5 ∧ localCut127 14 = 3 ∧ localCut127 16 = 3 ∧
    localCut127 18 = 5 ∧ localCut127 20 = 3 ∧ localCut127 30 = 7 ∧
    localCut127 100 = 3 ∧ localCut127 210 = 11 ∧
    maxDemand127 6 30 = 7 ∧ maxDemand127 6 100 = 19 ∧
    maxDemand127 6 210 = 19 ∧ maxDemand127 8 30 = 7 ∧
    leastBy127 (fun Z => localOK127 Z 30) 30 = 7 ∧
    eligible127 6 30 = true ∧ eligible127 6 31 = false ∧
    m123 40 30 = m123 30 30 := by
  native_decide

def probe127 : List Nat :=
  [ localCut127 6, localCut127 8, localCut127 10, localCut127 12,
    localCut127 14, localCut127 16, localCut127 18, localCut127 20,
    localCut127 30, localCut127 100, localCut127 210,
    maxDemand127 6 30, maxDemand127 6 100, maxDemand127 6 210,
    crtPoint123 3 0, cutoff126 6 100 ]

theorem probe127_value :
    probe127 = [3, 3, 3, 5, 3, 3, 5, 3, 7, 3, 11, 7, 19, 19, 210, 19] := by
  native_decide

end GoldbachATG.LocalCutoff127
