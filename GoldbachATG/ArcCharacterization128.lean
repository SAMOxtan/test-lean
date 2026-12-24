/-
  ArcCharacterization128.lean — Deep Study 128.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. Study 127 localised the global least
  cutoff into a finite max of per-instance least witnesses. Study 128
  changes the OBJECT again: it goes BACK FROM THE ABSTRACT KERNEL TO
  THE ARITHMETIC of the corpus's own counting recursion `m123_succ123`,
  and derives a POSITIVE EXISTENCE RE-ENCODING and an ARC-COVERAGE
  theorem for the whole CRT family.

  Methodology licences read as BODY text this round (all methodology /
  axioms / lemmas / inspiration only, no news, no
  direct-conjecture keyword in any query):
    * CS173 "Sequence induction Lemma 1": "if a binary state change
      happens between the start and end of a sequence, there must be
      at least one specific location at which it happens"; "similar to
      the intermediate value theorem, except that we're dealing with
      discrete state changes rather than continuous numerical
      changes. The exact property does not matter".
    * TauCeti "Discrete intermediate values": "If a sequence increases
      by at most one successor at each step between a and b, then it
      attains every value between f a and f b at an index in [a,b]";
      "This separates finite level crossing from the limit argument".
    * DeepMind Formal Conjectures "A discrete intermediate value
      theorem": "An integer-valued sequence whose consecutive terms
      differ by at most 1 attains every integer value lying between
      two of its terms", proved by `Nat.le_induction` with the witness
      `b+1` in the crossing case.
    * Carleton "Minimization and Goedel numbering": "Theorem 7.1 ...
      f(x,y) = min_{t<=y} P(x,t), then f also belongs to C";
      "p_{n+1} = min_{t <= p_n!+1} (Prime(t) & t > p_n)"; "Theorem
      7.2 ... unbounded minimization (a.k.a. mu-recursion)".
    * Bounded Minimalization lecture (Comenius): "1.2.4 Theorem
      Primitive recursive functions are closed under bounded
      minimalization"; the THREE successor equations for f(x+1) and
      the primitive recursive definition using the case discriminator
      D.
    * UMass "Primitive Recursive Predicates and Minimalization":
      "g(y,...) = sum_{u=0}^y prod_{t=0}^u alpha(P(t,...))";
      "g(y,...) = sum_{u<t_0} 1 = t_0" -- the least value where P
      becomes TRUE.
    * Logicaffeine `certified_arithmetic.rs`: "Arithmetic acceleration
      certified from universally quantified recurrence equations";
      "No imported or prelude function name grants arithmetic
      semantics".
    * "Decomposition-Based Checking and Local Certification": "repeated
      application of the theorem reduces the initial entailment to the
      conjunction of the scoped obligations"; "A certificate stores
      kappa subseteq phi; its validity is the stage-specific replay
      condition".
    * "A Certified Lower Bound ...": "Lemma 1 (Inner-witness lower
      bound) ... A(v) >= L_B^wit"; "Proposition 1 (Finite-cover
      implication)".
    * "Lecture Notes on Harmony": "Local soundness ..."; "Global
      soundness and completeness are properties of whole deductive
      systems. Their proof must be carried out in a mathematical
      metalanguage".
    * arXiv 2510.08934: "Remark 4.1.2 Primitive recursiveness is an
      effectivity claim about the checker. It does not imply that
      short witnesses exist"; "Remark 4.3.1 ... does not yield ...
      global soundness or an internal theorem asserting the
      correctness of all accepted derivations".
    * Retained 118-127 licences (finite expansion with guard retained,
      least upper envelope attained by an operand, bounded-quantifier
      duality, `leastBy127` four generic laws, `m123_saturate127`,
      `cutoff_eq_maxDemand127`), NOT repeated.

  ===== HEADLINE RESULTS =====
  128.A The counting recursion is a UNIT-STEP sequence: `m123 Z N <= Z`,
       and `0 < m123 Z N <-> localCut127 N <= Z` for every Z <= N
       (the discrete-intermediate-value / first-state-change shape).
  128.B ARITHMETIC CHARACTERIZATION: the first nonzero increment is
       exactly an odd prime p with `primeB (N-p) = true`, and no
       smaller q has that property; equivalently
       `localCut127 N <= N <-> exists p, primeB p /\ p%2=1 /\
       primeB (N-p)`. A POSITIVE EXISTENCE conclusion re-encoded from
       the corpus's own recursion, with NO analytic input.
  128.C UNCONDITIONAL TWO-BRANCH SCAN CHARACTERIZATION:
       `leastBy127 (fun W => localOK127 W N) Z = if localCut127 N <= N
       then localCut127 N else Z+1` for N <= Z. Saturation freezes the
       found witness; the sentinel grows with the bound. This is the
       EXACT reason 127 clamps a local sentinel to the global X+1.
  128.D CRT FAMILY + ARC: `2z+2 <= localCut127 (crtPoint123 z k)` for
       ALL k; `crtIndex128` (an instance of 127's GENERIC kernel,
       hence NO second kernel) locates the LAST CRT point of any
       window, and `crt_arc_gap128` gives the effective density
       `X < crtPoint123 z k + 2*oddProd123 z`.
  128.E HEADLINE `crt_arc_demand128`: an UNCONDITIONAL localized
       lower bound on `maxDemand127`, proved WITHOUT 126's
       `cutoff_crt_lower126`, by sewing 124's whole CRT family to
       127's demand envelope.
  128.F HEADLINE `crt_plateau_witness128`: IF the gap plateau holds on
       [N0,X], THEN EVERY CRT point in the window MUST carry an odd
       prime witness p with `2z+2 <= p <= crtPoint123 z k` -- the
       POSITIVE LOWER-BOUND EXISTENCE shape that
       `ATG与强哥德巴赫猜想_搭桥深度分析.md:63` calls the missing
       machine, now obtained as an explicitly bounded, finitely
       checkable obligation. CONDITIONAL: it does NOT prove the
       plateau.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `rC`, `m123`, `gapCount119`, `cutoff126`, `localCut127`.
  No analytic theorem is imported or assumed; (T8), ATG Theorem
  16.7, holomorphic rigidity, Selberg's sieve, Chebyshev's pi bound,
  zero-density estimates and Matomaki local sparsity remain
  UNFORMALISED. Nothing here proves Result2, produces N0, or
  constructs the effective uniform bound on `localCut127`. Result2
  and Result1 remain OPEN; the conjecture is NOT refuted -- the aim
  is its proof. No new axioms, no sorry, no Classical.choice, no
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
import GoldbachATG.LocalCutoff127

namespace GoldbachATG.ArcCharacterization128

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

/- ===== 128.1 THEOREM 128.A: the unit-step counting sequence ===== -/

/-- The hit-count can never exceed the length of the scan. Genuine
    induction on the cutoff, using ONLY `m123_succ123`: each step adds
    exactly 0 or 1. This is the "increases by at most one successor"
    hypothesis of the discrete intermediate value licence, read off
    the corpus's OWN defining equation. -/
theorem m123_le_cutoff128 (Z N : Nat) : m123 Z N ≤ Z := by
  induction Z with
  | zero =>
      simp [m123]
  | succ Z ih =>
      rw [m123_succ123]
      have hinc : (if CoreAttack112.primeB (Z + 1) = true ∧
            (Z + 1) % 2 = 1 ∧ CoreAttack112.primeB (N - (Z + 1)) = true
          then 1 else 0) ≤ 1 := by
        by_cases h : (CoreAttack112.primeB (Z + 1) = true ∧
            (Z + 1) % 2 = 1 ∧ CoreAttack112.primeB (N - (Z + 1)) = true)
        · simp [h]
        · simp [h]
      omega

/-- **THEOREM 128.A.** For EVERY cutoff Z <= N the count is positive
    EXACTLY when the per-instance least witness is at most Z. So the
    unit-step sequence `m123 . N` stays at 0 up to `localCut127 N`
    and is positive from there on: the first state change is the
    least witness. Both directions use 127's four generic laws plus
    `m123_mono124`; NO analytic input, NO induction on Z here. -/
theorem m123_pos_iff_localCut128 (Z N : Nat) (hZ : Z ≤ N) :
    0 < m123 Z N ↔ localCut127 N ≤ Z := by
  constructor
  · intro h
    exact localCut127_le_of_ok127 N Z hZ h
  · intro h
    have hs := localCut127_spec N (by omega)
    have hm := m123_mono124 (localCut127 N) Z N h
    omega

/- ===== 128.2 THEOREM 128.B: arithmetic characterization ===== -/

/-- **THEOREM 128.B (FIRST NONZERO INCREMENT).** If the local least
    witness is found (<= N), then it IS an odd prime q and `N-q` is
    prime. Proof: `m123 (p-1) N = 0` by minimality, `m123 p N > 0`
    by the specification law, and `m123_succ123 (p-1) N` says the
    increment is `if primeB p & p%2=1 & primeB (N-p) then 1 else 0`.
    Hence that if-expression is 1 and its three conjuncts hold.
    This is "arithmetic acceleration certified from universally
    quantified recurrence equations": NO prelude name grants the
    arithmetic semantics. -/
theorem localCut_prime_witness128 (N : Nat) (hc : localCut127 N ≤ N) :
    CoreAttack112.primeB (localCut127 N) = true ∧
    (localCut127 N) % 2 = 1 ∧
    CoreAttack112.primeB (N - localCut127 N) = true := by
  have hs := localCut127_spec N hc
  have hp0 : 1 ≤ localCut127 N := by
    by_cases h : localCut127 N = 0
    · rw [h] at hs
      simp [m123] at hs
    · omega
  let p : Nat := localCut127 N
  have hp1 : 1 ≤ p := by simpa [p] using hp0
  have hpN : p ≤ N := by simpa [p] using hc
  have hmin : m123 (p - 1) N = 0 := by
    have hm := localCut127_minimal N (p - 1) (by omega) (by simpa [p] using (show p - 1 < p by omega))
    simpa [p] using hm
  have hpos : 0 < m123 p N := by simpa [p] using hs
  have hpe : p - 1 + 1 = p := by omega
  have heq := m123_succ123 (p - 1) N
  rw [hpe] at heq
  rw [hmin] at heq
  simp at heq
  by_cases hcond : (CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
      CoreAttack112.primeB (N - p) = true)
  · simpa [p] using hcond
  · simp [hcond] at heq
    omega

/-- **THEOREM 128.B'.** No q below the local least witness is an odd
    prime whose complement is prime. Genuine witness-extraction from
    `m123_pos_of_witness124` contradicting `localCut127_minimal`. -/
theorem localCut_no_witness128 (N q : Nat) (hq : q < localCut127 N) :
    ¬ (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        CoreAttack112.primeB (N - q) = true) := by
  intro h
  have hle := localCut127_le N
  have hqN : q ≤ N := by omega
  have hpos := m123_pos_of_witness124 q N q (by omega) h.2.1 h.1 h.2.2
  have hz := localCut127_minimal N q hqN hq
  omega

/-- **THEOREM 128.B'' (POSITIVE EXISTENCE RE-ENCODING).**
    `localCut127 N <= N` EXACTLY when an odd prime p with a prime
    complement exists. The (->) direction is the first nonzero
    increment; the (<-) direction is real witness extraction plus
    128.A. Together with `localCut127_le_iff_rC127` this closes the
    triangle: abstract least witness, arithmetic witness, real count.
    This is the "positive LOWER bound / existence conclusion" shape
    of `ATG与强哥德巴赫猜想_搭桥深度分析.md:63`, obtained WITHOUT any
    new interface and WITHOUT analytic input (but still NOT a proof
    that such a p exists for all even N). -/
theorem localCut_exists_prime128 (N : Nat) :
    localCut127 N ≤ N ↔
      ∃ p, CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (N - p) = true := by
  constructor
  · intro hc
    refine ⟨localCut127 N, ?_⟩
    exact localCut_prime_witness128 N hc
  · rintro ⟨p, hbq, hodd, hbNq⟩
    have hI := (CoreAttack112.primeB_spec (N - p)).1 hbNq
    have h2 : 2 ≤ N - p := hI.1
    have hple : p ≤ N := by omega
    have hpos := m123_pos_of_witness124 N N p hple hodd hbq hbNq
    exact (m123_pos_iff_localCut128 N N (by omega)).1 hpos

/- ===== 128.3 THEOREM 128.C: the two-branch scan characterization ===== -/

/-- **THEOREM 128.C (FOUND BRANCH STABILITY).** Once a local witness
    has been found, enlarging the search bound does not change the
    least witness. Proof uses ONLY the four generic 127 laws; the
    saturation `m123_saturate127` is NOT needed here because a found
    `leastBy127` is frozen by its own first recursion branch. -/
theorem localCut_scan_stable128 (N Z : Nat) (hNZ : N ≤ Z)
    (hf : localCut127 N ≤ N) :
    leastBy127 (fun W => localOK127 W N) Z = localCut127 N := by
  let P : Nat -> Bool := fun W => localOK127 W N
  have hP : P (localCut127 N) = true := by
    dsimp [P, localOK127]
    have hs := localCut127_spec N hf
    simp [hs]
  have hfound : leastBy127 P Z ≤ Z :=
    leastBy127_found P Z ⟨localCut127 N, by omega, hP⟩
  have hle : leastBy127 P Z ≤ localCut127 N := by
    by_cases hlt : localCut127 N < leastBy127 P Z
    · have hf2 := leastBy127_minimal P Z (localCut127 N) (by omega) hlt
      simp [hP] at hf2
    · omega
  have hLleN : leastBy127 P Z ≤ N := by omega
  by_cases hlt2 : leastBy127 P Z < localCut127 N
  · have hm := localCut127_minimal N (leastBy127 P Z) hLleN hlt2
    have hs := leastBy127_spec P Z hfound
    dsimp [P, localOK127] at hs
    have hp : 0 < m123 (leastBy127 P Z) N := of_decide_eq_true hs
    omega
  · have heq : leastBy127 P Z = localCut127 N := by omega
    simpa [P] using heq

/-- `localOK127` is CONSTANT from N onwards: this is exactly 127's
    saturation theorem, in Bool form. -/
theorem localOK_saturate128 (N W : Nat) (h : N ≤ W) :
    localOK127 W N = localOK127 N N := by
  unfold localOK127
  rw [m123_saturate127 W N h]

/-- **THEOREM 128.C (SENTINEL BRANCH).** If no local witness exists,
    the enlarged scan is EXACTLY the sentinel Z+1. Proof: `P N =
    false` (else `leastBy127_found` at N). For W >= N use saturation;
    for W < N use `leastBy127_minimal` at bound N. Hence P is false
    on the whole [0,Z], so `leastBy127_spec` forbids a found branch
    and `leastBy127_le` forces Z+1. -/
theorem localCut_scan_sentinel128 (N Z : Nat) (hNZ : N ≤ Z)
    (hs : ¬ localCut127 N ≤ N) :
    leastBy127 (fun W => localOK127 W N) Z = Z + 1 := by
  let P : Nat -> Bool := fun W => localOK127 W N
  have hlc : localCut127 N = N + 1 := by
    have hle := localCut127_le N
    omega
  have hPN : P N = false := by
    by_cases h : P N = true
    · have hf := leastBy127_found P N ⟨N, by omega, h⟩
      dsimp [P] at hf
      change localCut127 N ≤ N at hf
      exact False.elim (hs hf)
    · cases hp : P N <;> simp_all
  have hPfalse : ∀ W, W ≤ Z → P W = false := by
    intro W hWZ
    by_cases hNW : N ≤ W
    · have hsat := localOK_saturate128 N W hNW
      dsimp [P] at hPN ⊢
      rw [hsat]
      exact hPN
    · have hWlt : W < leastBy127 P N := by
        dsimp [P]
        change W < localCut127 N
        omega
      exact leastBy127_minimal P N W (by omega) hWlt
  have hnot : ¬ leastBy127 P Z ≤ Z := by
    intro hle
    have hs2 := leastBy127_spec P Z hle
    have hfalse := hPfalse (leastBy127 P Z) hle
    simp [hs2] at hfalse
  have hle := leastBy127_le P Z
  have heq : leastBy127 P Z = Z + 1 := by omega
  simpa [P] using heq

/-- **HEADLINE 128.C (UNCONDITIONAL TWO-BRANCH CHARACTERIZATION).**
    For N <= Z the saturated bounded search has a CLOSED FORM: either
    it freezes at the found local witness, or it grows as the exact
    sentinel Z+1. This is the bounded-minimization successor-equation
    trichotomy of the Comenius notes specialised to the corpus's
    saturated predicate, and it is the exact justification for 127's
    clamp of a local sentinel to the global X+1. -/
theorem localCut_scan_char128 (N Z : Nat) (hNZ : N ≤ Z) :
    leastBy127 (fun W => localOK127 W N) Z =
      (if localCut127 N ≤ N then localCut127 N else Z + 1) := by
  by_cases h : localCut127 N ≤ N
  · simp [h, localCut_scan_stable128 N Z hNZ h]
  · simp [h, localCut_scan_sentinel128 N Z hNZ h]

/- ===== 128.4 THEOREM 128.D: the CRT family and the arc ===== -/

/-- **THEOREM 128.D (CRT FAMILY, ALL k).** 127 proved the local CRT
    lower bound only at k=0. 124's `crt_zero_all124` already holds for
    EVERY k, so the whole arithmetic-progression family forces the
    local witness. Uses `crtPoint_ge_two_z126` and an explicit
    monotonicity of `crtPoint123 z .` in k; NO analytic input. -/
theorem localCut_crt_family128 (z k : Nat) (hz : 2 ≤ z) :
    2 * z + 2 ≤ localCut127 (crtPoint123 z k) := by
  have hbound : 2 * z + 1 ≤ crtPoint123 z k := by
    have h0 := crtPoint_ge_two_z126 z hz
    have hk : crtPoint123 z 0 ≤ crtPoint123 z k := by
      unfold crtPoint123
      have hm := Nat.mul_le_mul_left (2 * oddProd123 z) (show 1 ≤ k + 1 by omega)
      simpa using hm
    omega
  have hz0 : m123 (2 * z + 1) (crtPoint123 z k) = 0 :=
    crt_zero_all124 z k hz
  by_cases hle : localCut127 (crtPoint123 z k) ≤ 2 * z + 1
  · have hs := localCut127_spec (crtPoint123 z k) (by omega)
    have hm := m123_mono124 (localCut127 (crtPoint123 z k)) (2 * z + 1)
      (crtPoint123 z k) hle
    omega
  · omega

/-- The LAST CRT point of a window, located by 127's GENERIC kernel:
    the least k <= X with `X < crtPoint123 z k`. This is NOT a second
    kernel, NOT an interface and NOT a shadow model; it is one more
    INSTANCE of `leastBy127`, exactly as `leastBy127_eq_cutoffScan126`
    was one instance. -/
def crtIndex128 (z X : Nat) : Nat :=
  leastBy127 (fun k => decide (X < crtPoint123 z k)) X

theorem crtIndex_le128 (z X : Nat) : crtIndex128 z X ≤ X + 1 := by
  unfold crtIndex128
  exact leastBy127_le _ X

theorem crtIndex_spec128 (z X : Nat) (hc : crtIndex128 z X ≤ X) :
    X < crtPoint123 z (crtIndex128 z X) := by
  unfold crtIndex128 at hc ⊢
  have hs := leastBy127_spec (fun k => decide (X < crtPoint123 z k)) X hc
  exact of_decide_eq_true hs

theorem crtIndex_minimal128 (z X k : Nat) (hkX : k ≤ X)
    (hk : k < crtIndex128 z X) : crtPoint123 z k ≤ X := by
  unfold crtIndex128 at hk
  have hf := leastBy127_minimal (fun k => decide (X < crtPoint123 z k)) X k hkX hk
  by_cases h : X < crtPoint123 z k
  · simp [h] at hf
  · omega

/-- The CRT predicate is found at k = X: `crtPoint123 z X` is at least
    2*(X+1) because `oddProd123 z >= 1`. Pure linear order, no
    analytic input and NO nonlinear arithmetic. -/
theorem crtIndex_found_at128 (z X : Nat) :
    crtIndex128 z X ≤ X := by
  have hPX : decide (X < crtPoint123 z X) = true := by
    have hbig : X < crtPoint123 z X := by
      unfold crtPoint123
      have hp := oddProd_pos124 z
      have hm := Nat.mul_le_mul_right (X + 1) (show 2 ≤ 2 * oddProd123 z by omega)
      have hm' : 2 * (X + 1) ≤ 2 * oddProd123 z * (X + 1) := by
        simpa [Nat.mul_assoc] using hm
      omega
    simp [hbig]
  unfold crtIndex128
  exact leastBy127_found (fun k => decide (X < crtPoint123 z k)) X
    ⟨X, by omega, hPX⟩

/-- **THEOREM 128.D (ARC WITNESS).** ANY window whose end X reaches
    the first CRT point contains a LAST CRT point k, bracketed by
    `crtPoint123 z k <= X < crtPoint123 z (k+1)`. This is the discrete
    state-change / level-crossing lemma on the corpus's own
    arithmetic progression, proved with 127's generic least-witness
    laws only. -/
theorem crt_arc_witness128 (z X : Nat) (_hz : 2 ≤ z)
    (hX : crtPoint123 z 0 ≤ X) :
    ∃ k, k ≤ X ∧ crtPoint123 z k ≤ X ∧ X < crtPoint123 z (k + 1) := by
  have hile := crtIndex_found_at128 z X
  have hi0 : 1 ≤ crtIndex128 z X := by
    by_cases h : crtIndex128 z X = 0
    · have hs := crtIndex_spec128 z X (by omega)
      rw [h] at hs
      omega
    · omega
  let k : Nat := crtIndex128 z X - 1
  have hk1 : k + 1 = crtIndex128 z X := by dsimp [k]; omega
  refine ⟨k, ?_, ?_, ?_⟩
  · dsimp [k]
    omega
  · have hm := crtIndex_minimal128 z X k (by dsimp [k]; omega) (by dsimp [k]; omega)
    exact hm
  · have hs := crtIndex_spec128 z X hile
    rw [← hk1] at hs
    exact hs

/-- **THEOREM 128.D (EFFECTIVE ARC GAP / DENSITY).** The end of any
    window is within `2*oddProd123 z` of its last CRT point. This is
    the effective finite-window density statement, obtained from
    `crtPoint_step123`; it is NOT an impossibility theorem and NOT a
    global bound on the local witness. -/
theorem crt_arc_gap128 (z X : Nat) (hz : 2 ≤ z)
    (hX : crtPoint123 z 0 ≤ X) :
    ∃ k, crtPoint123 z k ≤ X ∧
      X < crtPoint123 z k + 2 * oddProd123 z := by
  rcases crt_arc_witness128 z X hz hX with ⟨k, _hkX, hle, hlt⟩
  have hstep := crtPoint_step123 z k
  rw [hstep] at hlt
  exact ⟨k, hle, hlt⟩

/-- The CRT points are even, read off `crtPoint_even123`/`evenStep119`. -/
theorem crtPoint_even_mod128 (z k : Nat) : crtPoint123 z k % 2 = 0 := by
  have h := crtPoint_even123 z k
  unfold evenStep119 at h
  by_cases he : crtPoint123 z k % 2 = 0
  · exact he
  · simp [he] at h

/-- The CRT points are monotone in k, with the exact step. -/
theorem crtPoint_mono_k128 (z k : Nat) : crtPoint123 z 0 ≤ crtPoint123 z k := by
  unfold crtPoint123
  have hm := Nat.mul_le_mul_left (2 * oddProd123 z) (show 1 ≤ k + 1 by omega)
  simpa using hm

/- ===== 128.5 THEOREM 128.E: unconditional localized lower bound ===== -/

/-- **HEADLINE 128.E (ARC DEMAND, INDEPENDENT OF 126's GROWTH).**
    If the window [N0,X] contains the first CRT point and N0 starts
    before it, then `2z+2 <= maxDemand127 N0 X`. 127 proved the same
    kind of statement by rewriting through 126's
    `cutoff_crt_lower126`; here the proof is LOCALIZED and
    INDEPENDENT: the arc witness supplies a CRT point inside the
    window, 128.D forces its local least witness above 2z+2, and
    127's `demand127`/`maxOf_ge127` envelope carries that fact. This
    SEWS 124's whole family to 127's exact identity. -/
theorem crt_arc_demand128 (N0 X z : Nat) (hz : 2 ≤ z)
    (hN0 : N0 ≤ crtPoint123 z 0) (hX : crtPoint123 z 0 ≤ X) :
    2 * z + 2 ≤ maxDemand127 N0 X := by
  rcases crt_arc_witness128 z X hz hX with ⟨k, _hkX, hP, _hlt⟩
  have hN0P : N0 ≤ crtPoint123 z k := by
    have hm := crtPoint_mono_k128 z k
    omega
  have hPeven := crtPoint_even_mod128 z k
  have hP6 : 6 ≤ crtPoint123 z k := by
    have h0 := crtPoint_ge_two_z126 z hz
    have hm := crtPoint_mono_k128 z k
    omega
  have helig : eligible127 N0 (crtPoint123 z k) = true := by
    simp [eligible127, hN0P, hPeven, hP6]
  have hlow := localCut_crt_family128 z k hz
  have hdem : 2 * z + 2 ≤ demand127 N0 X (crtPoint123 z k) := by
    unfold demand127
    by_cases hlc : localCut127 (crtPoint123 z k) ≤ crtPoint123 z k
    · simp [helig, hlc]
      exact hlow
    · simp [helig, hlc]
      have h0 := crtPoint_ge_two_z126 z hz
      omega
  have hg := maxOf_ge127 (demand127 N0 X) X (crtPoint123 z k) hP
  change 2 * z + 2 ≤ maxOf127 (demand127 N0 X) X
  omega

/- ===== 128.6 THEOREM 128.F: conditional positive existence ===== -/

/-- **HEADLINE 128.F (THE PLATEAU REQUIRES A LARGE PRIME WITNESS AT
    EVERY CRT POINT).** If `gapCount119` is flat on [N0,X], then for
    every CRT point `crtPoint123 z k` in that window there EXISTS an
    odd prime p with `2z+2 <= p <= crtPoint123 z k` and
    `primeB (crtPoint123 z k - p) = true`.

    This is a POSITIVE EXISTENCE / LOWER-BOUND conclusion -- the shape
    that the local ATG bridge paper identifies as the missing
    machine, since the ATG corpus only supplies upper-bound,
    exclusion and equality tools -- obtained here by RE-ENCODING the
    global plateau into an explicitly bounded, finitely checkable
    obligation at ONE position (decomposition-based local
    certification: "repeated application of the theorem reduces the
    initial entailment to the conjunction of the scoped
    obligations"; "its validity is the stage-specific replay
    condition").

    HONESTY: this is CONDITIONAL on the plateau. It does NOT prove
    the plateau, does NOT prove Result2, does NOT give N0, and is NOT
    an impossibility theorem. The witness p is produced as
    `localCut127 (crtPoint123 z k)`, i.e. the corpus's OWN least
    witness, no guess and no analytic input. -/
theorem crt_plateau_witness128 (N0 X z k : Nat) (hN0 : 6 ≤ N0)
    (hX : N0 ≤ X) (hz : 2 ≤ z)
    (hplateau : gapCount119 X = gapCount119 (N0 - 1))
    (hlo : N0 ≤ crtPoint123 z k) (hhi : crtPoint123 z k ≤ X) :
    ∃ p, 2 * z + 2 ≤ p ∧ p ≤ crtPoint123 z k ∧
      CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
      CoreAttack112.primeB (crtPoint123 z k - p) = true := by
  have hflat := (gap_plateau_local127 N0 X hN0 hX).1 hplateau
  have hPeven := crtPoint_even_mod128 z k
  have hP6 : 6 ≤ crtPoint123 z k := by omega
  have helig : eligible127 N0 (crtPoint123 z k) = true := by
    simp [eligible127, hlo, hPeven, hP6]
  have hlc : localCut127 (crtPoint123 z k) ≤ crtPoint123 z k :=
    hflat (crtPoint123 z k) hhi helig
  have hw := localCut_prime_witness128 (crtPoint123 z k) hlc
  have hI := (CoreAttack112.primeB_spec
    (crtPoint123 z k - localCut127 (crtPoint123 z k))).1 hw.2.2
  have h2 : 2 ≤ crtPoint123 z k - localCut127 (crtPoint123 z k) := hI.1
  have hlow := localCut_crt_family128 z k hz
  refine ⟨localCut127 (crtPoint123 z k), hlow, ?_, hw.1, hw.2.1, hw.2.2⟩
  omega

/- ===== 128.7 Frontier and kernel-certified instances ===== -/

def Frontier128 : Prop :=
  (∀ Z N, m123 Z N ≤ Z) ∧
  (∀ Z N, Z ≤ N → (0 < m123 Z N ↔ localCut127 N ≤ Z)) ∧
  (∀ N, localCut127 N ≤ N →
      CoreAttack112.primeB (localCut127 N) = true ∧
      (localCut127 N) % 2 = 1 ∧
      CoreAttack112.primeB (N - localCut127 N) = true) ∧
  (∀ N q, q < localCut127 N →
      ¬ (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          CoreAttack112.primeB (N - q) = true)) ∧
  (∀ N, localCut127 N ≤ N ↔
      ∃ p, CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (N - p) = true) ∧
  (∀ N Z, N ≤ Z → localCut127 N ≤ N →
      leastBy127 (fun W => localOK127 W N) Z = localCut127 N) ∧
  (∀ N W, N ≤ W → localOK127 W N = localOK127 N N) ∧
  (∀ N Z, N ≤ Z → ¬ localCut127 N ≤ N →
      leastBy127 (fun W => localOK127 W N) Z = Z + 1) ∧
  (∀ N Z, N ≤ Z →
      leastBy127 (fun W => localOK127 W N) Z =
        (if localCut127 N ≤ N then localCut127 N else Z + 1)) ∧
  (∀ z k, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z k)) ∧
  (∀ z X, crtIndex128 z X ≤ X + 1) ∧
  (∀ z X, crtIndex128 z X ≤ X → X < crtPoint123 z (crtIndex128 z X)) ∧
  (∀ z X k, k ≤ X → k < crtIndex128 z X → crtPoint123 z k ≤ X) ∧
  (∀ z X, crtIndex128 z X ≤ X) ∧
  (∀ z X, 2 ≤ z → crtPoint123 z 0 ≤ X →
      ∃ k, k ≤ X ∧ crtPoint123 z k ≤ X ∧ X < crtPoint123 z (k + 1)) ∧
  (∀ z X, 2 ≤ z → crtPoint123 z 0 ≤ X →
      ∃ k, crtPoint123 z k ≤ X ∧
        X < crtPoint123 z k + 2 * oddProd123 z) ∧
  (∀ z k, crtPoint123 z k % 2 = 0) ∧
  (∀ z k, crtPoint123 z 0 ≤ crtPoint123 z k) ∧
  (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) ∧
  (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∃ p, 2 * z + 2 ≤ p ∧ p ≤ crtPoint123 z k ∧
        CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (crtPoint123 z k - p) = true) ∧
  Frontier127 ∧ Frontier126 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier128_compiles : Frontier128 := by
  exact ⟨m123_le_cutoff128, m123_pos_iff_localCut128,
         localCut_prime_witness128, localCut_no_witness128,
         localCut_exists_prime128, localCut_scan_stable128,
         localOK_saturate128, localCut_scan_sentinel128,
         localCut_scan_char128, localCut_crt_family128,
         crtIndex_le128, crtIndex_spec128, crtIndex_minimal128,
         crtIndex_found_at128, crt_arc_witness128, crt_arc_gap128,
         crtPoint_even_mod128, crtPoint_mono_k128,
         crt_arc_demand128, crt_plateau_witness128,
         frontier127_compiles, frontier126_compiles, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified instances. EVERY value was computed independently
    in Python BEFORE being stated (dr128/fine_reading.md section D):
    localCut127 values, crtIndex values, arc brackets, the CRT
    family lower bounds and the plateau witnesses. -/
theorem local_certificate128 :
    localCut127 6 = 3 ∧ localCut127 8 = 3 ∧ localCut127 10 = 3 ∧
    localCut127 12 = 5 ∧ localCut127 30 = 7 ∧ localCut127 210 = 11 ∧
    crtIndex128 2 100 = 3 ∧ crtIndex128 2 210 = 7 ∧
    crtIndex128 3 1000 = 4 ∧
    crtPoint123 2 0 = 30 ∧ crtPoint123 3 0 = 210 ∧
    crtPoint123 3 4 % 2 = 0 ∧
    m123 7 30 = 1 ∧ m123 7 6 = 1 ∧
    leastBy127 (fun W => localOK127 W 6) 9 = 3 ∧
    leastBy127 (fun W => localOK127 W 11) 14 = 15 := by
  native_decide

def probe128 : List Nat :=
  [ localCut127 6, localCut127 30, localCut127 210,
    crtIndex128 2 100, crtIndex128 2 210, crtIndex128 3 1000,
    crtPoint123 2 0, crtPoint123 3 0,
    maxDemand127 6 30, maxDemand127 6 210,
    crtPoint123 2 3, crtPoint123 3 4, m123 7 30, m123 7 6 ]

theorem probe128_value :
    probe128 = [3, 7, 11, 3, 7, 4, 30, 210, 7, 19, 120, 1050, 1, 1] := by
  native_decide

end GoldbachATG.ArcCharacterization128
