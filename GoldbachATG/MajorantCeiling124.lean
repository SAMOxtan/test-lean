/-
  MajorantCeiling124.lean — Deep Study 124.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. This round attacks the EXACT object
  named by Study 123: "an effective upper bound on the LEAST WITNESS
  function N |-> min{q prime : N-q prime}". It does NOT supply such a
  bound (that is the quantitative conjecture); it proves, in core
  Lean on the TRUE counter, an UNCONDITIONAL lower bound on EVERY
  candidate majorant, i.e. the exact price of effectivization.

  ===== CHANGE OF OBJECT =====
  123 changed the object to the truncated inclusion-exclusion
  structure and proved a METHOD CEILING (no fixed family set gives a
  constant bound). 124 changes the object to the MAJORANT-CONSTRAINT
  / DUALITY STRUCTURE: the family of candidate effective bounds and
  the growth constraint they must satisfy. Methodology licences
  (dr124/fine_reading.md A1-A12, B1-B10):
    * Parikh's theorem (Buss, "Bounded Arithmetic, Proof Complexity
      and Two Papers of Parikh"): bounded formula + forall-exists =>
      `forall x exists y (y < x^k + ell ∧ A(x,y))`; the Skolem/Herbrand
      term-bound proof; "the conclusion is false if A is not
      restricted to bounded formulas".
    * Shen, "Complexity of majorants" arXiv:2004.02844: "f weakly
      exceeds g if f(n)>g(n) for all sufficiently large n"; the
      minimal complexity of a majorant of all low-complexity total
      functions is n+O(1) / 2^{n+O(1)}.
    * Kohlenbach, "Quantitative results on Fejer monotone sequences":
      "essentially Psi is the gamma(k)-times iterate of Phi o chi o g
      (starting from 0)"; "a primitive recursive iteration of g is
      unavoidable"; "the number of iterations of the function g
      needed cannot be better than gamma(k)".
    * Simpson / Crittenden-Vanden Eynden, Cambridge: if n arithmetic
      progressions cover [1, 2^n] they cover Z; the extremal
      collection covering [1, k 2^{n-k+1} - 1] but not Z; "the
      conjecture would not hold if ... replaced by any shorter
      interval".
    * Erdos's effective Bertrand proof (Montreal App5A): explicit
      inequality for n >= 2349 PLUS a finite verification list of
      primes for 1 <= n <= 5000 -- the two-part effective pattern.
    * Kohlenbach "Godel functional interpretation and weak
      compactness": bar-recursive majorant Omega* (T4).
    * survey methodology: R = N^delta major arc parameter,
      "the difficulty lies entirely on the major arcs",
      "O(X/R + X^{3/5}) exceptional values from the minor arcs".
    * Gaussian tail explicit bound (arXiv:2506.22634, search BODY):
      R_tail(x) < (alpha+Delta)e^{-alpha^2}.
    * Zenodo 24408484 "Reflected sieve counts at the primorial
      boundary": complementary-divisor pairing, a=1 two-term
      expansion in z/log z and z/(log z)^2.
    * local `ATG如何用于ERH.md:73-75`: explicit formula + Gaussian
      convolution => an INDEPENDENT arithmetic theorem (prime
      surplus), and the squeeze on ONE object.

  ===== HEADLINE RESULTS =====
  124.A `oddProd_pos124`, `oddProd_ge_three124`,
       `oddProd_ge_self124`, `oddProd_ge_twice124`, `oddProd_step124`,
       `oddProd_mono124`, `crtPoint_covers124`,
       `crtPoint_z_mono124`, `crtPoint_ratio124`: the exact discrete
       growth law X_z = 2*oddProd123 z, X_{z+1} = X_z*(2z+3).
  124.B `primeB_odd_or_two124`, `m123_pos_of_witness124`,
       `m123_mono124`: real witness-extraction and cutoff-monotonicity
       lemmas on the TRUE hit-count.
  124.C (HEADLINE 1) `crt_zero_all124`: for ALL z >= 2 and ALL k,
       `m123 (2z+1) (crtPoint123 z k) = 0`. This REPLACES 123's
       `native_decide` head certificate at z=3 by a GENERAL THEOREM,
       proved by induction on the cutoff using `oddProd_factor123`,
       `crt_composite123` and an explicit c >= 2 bound. Hence 123's
       `family_bound_diverges123` hypothesis is DISCHARGED for every
       z: `unconditional_divergence124`.
  124.D (HEADLINE 2, THE ATTACK ON THE BOTTLENECK)
       `majorant_lower_bound124`: ANY effective witness majorant f
       valid from N0 satisfies `2z+2 <= f (crtPoint123 z 0)` for
       every z >= 2 with `crtPoint123 z 0 >= N0`.
       `no_constant_majorant124`: constant majorants are IMPOSSIBLE.
       `majorant_unbounded124`: every such f is unbounded.
       `majorant_discrete_rate124`: the explicit discrete rate,
       f(X_z) >= 2z+2 while X_{z+1} = X_z*(2z+3).
       These are the "price of effectivization" theorems: they
       constrain, from BELOW and unconditionally, the very object
       123 named as the missing input. This is NOT an impossibility
       theorem for the conjecture, NOT a barrier assertion, NOT a
       proof of Result2.

  Sources: the user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr124/fine_reading.md. All-English
  derivation in dr124/result.md. Lean is pushed to GitHub and
  compiled by the repository's Actions CI.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `CoreAttack112.primeB` and `rC`. No analytic theorem is imported or
  assumed; (T8), ATG Theorem 16.7, holomorphic rigidity, Selberg's
  sieve, Chebyshev's pi bound, zero-density estimates and Matomaki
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
import GoldbachATG.PrimeFamily122
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Progress

namespace GoldbachATG.MajorantCeiling124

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
open GoldbachATG.Progress

/- ===== 124.1 THEOREM 124.A: the exact discrete growth law ===== -/

theorem oddProd_pos124 (z : Nat) : 1 ≤ oddProd123 z := by
  induction z with
  | zero => simp [oddProd123]
  | succ z ih =>
      rw [oddProd123_succ123]
      have hp : 0 < oddProd123 z * (2 * (z + 1) + 1) :=
        Nat.mul_pos (by omega) (by omega)
      omega

theorem oddProd_ge_three124 (z : Nat) (hz : 1 ≤ z) : 3 ≤ oddProd123 z := by
  cases z with
  | zero => omega
  | succ n =>
      rw [oddProd123_succ123]
      have hm : 2 * (n + 1) + 1 ≤ oddProd123 n * (2 * (n + 1) + 1) := by
        simpa using Nat.mul_le_mul_right (2 * (n + 1) + 1) (oddProd_pos124 n)
      omega

theorem oddProd_ge_self124 (z : Nat) : z ≤ oddProd123 z := by
  induction z with
  | zero => simp [oddProd123]
  | succ z ih =>
      rw [oddProd123_succ123]
      have h3 : oddProd123 z * 3 ≤ oddProd123 z * (2 * (z + 1) + 1) :=
        Nat.mul_le_mul_left (oddProd123 z) (by omega)
      have hp := oddProd_pos124 z
      omega

/-- The key doubling bound used to force the quotient c >= 2. -/
theorem oddProd_ge_twice124 (z : Nat) (hz : 2 ≤ z) :
    2 * (2 * z + 1) ≤ oddProd123 z := by
  induction z with
  | zero => omega
  | succ z ih =>
      by_cases hz2 : 2 ≤ z
      · have ih' := ih hz2
        rw [oddProd123_succ123]
        have hA : 2 * (2 * z + 1) * (2 * (z + 1) + 1) ≤
            oddProd123 z * (2 * (z + 1) + 1) :=
          Nat.mul_le_mul_right (2 * (z + 1) + 1) ih'
        have hB : 2 * (2 * (z + 1) + 1) ≤
            2 * (2 * z + 1) * (2 * (z + 1) + 1) :=
          Nat.mul_le_mul_right (2 * (z + 1) + 1) (by omega)
        omega
      · have hz1 : z = 1 := by omega
        subst z
        native_decide

theorem oddProd_step124 (z : Nat) : oddProd123 z ≤ oddProd123 (z + 1) := by
  rw [oddProd123_succ123]
  have h := Nat.mul_le_mul_left (oddProd123 z) (show 1 ≤ 2 * (z + 1) + 1 by omega)
  simpa using h

theorem oddProd_mono124 {a b : Nat} (h : a ≤ b) :
    oddProd123 a ≤ oddProd123 b := by
  induction h with
  | refl => omega
  | step h ih => exact Nat.le_trans ih (oddProd_step124 _)

/-- For every threshold N0 the CRT point at z = N0 already exceeds it. -/
theorem crtPoint_covers124 (N0 : Nat) : N0 ≤ crtPoint123 N0 0 := by
  unfold crtPoint123
  have h := oddProd_ge_self124 N0
  simp
  omega

theorem crtPoint_z_mono124 {a b : Nat} (h : a ≤ b) :
    crtPoint123 a 0 ≤ crtPoint123 b 0 := by
  unfold crtPoint123
  have hm := oddProd_mono124 h
  simp
  omega

/-- **THEOREM 124.A.** The exact discrete rate: X_{z+1} = X_z*(2z+3). -/
theorem crtPoint_ratio124 (z : Nat) :
    crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1) := by
  unfold crtPoint123
  rw [oddProd123_succ123]
  simp [Nat.mul_comm, Nat.mul_left_comm]

/- ===== 124.2 THEOREM 124.B: witness extraction and monotonicity ===== -/

/-- A prime is either odd or exactly 2 (real proof from primeB_spec). -/
theorem primeB_odd_or_two124 (q : Nat) (hb : CoreAttack112.primeB q = true) :
    q % 2 = 1 ∨ q = 2 := by
  rcases (CoreAttack112.primeB_spec q).1 hb with ⟨hq2, hnodiv⟩
  have hm : q % 2 < 2 := Nat.mod_lt q (by omega)
  by_cases h : q % 2 = 1
  · exact Or.inl h
  · have h0 : q % 2 = 0 := by omega
    by_cases hq : q = 2
    · exact Or.inr hq
    · exfalso
      exact (hnodiv 2 (by omega) (by omega)) h0

/-- A concrete witness INCREASES the true hit-count: real induction
    on the cutoff, no axioms. -/
theorem m123_pos_of_witness124 (Z N q : Nat) (hq : q ≤ Z) (hodd : q % 2 = 1)
    (hbq : CoreAttack112.primeB q = true)
    (hbNq : CoreAttack112.primeB (N - q) = true) :
    0 < m123 Z N := by
  induction Z generalizing q with
  | zero => omega
  | succ Z ih =>
      rw [m123_succ123]
      by_cases heq : q = Z + 1
      · subst q
        have hs : (if CoreAttack112.primeB (Z + 1) = true ∧
              (Z + 1) % 2 = 1 ∧ CoreAttack112.primeB (N - (Z + 1)) = true
            then 1 else 0) = 1 := by simp [hbq, hodd, hbNq]
        rw [hs]
        omega
      · have hqZ : q ≤ Z := by omega
        have ih' := ih q hqZ hodd hbq hbNq
        omega

/-- The true hit-count is monotone in the cutoff: real induction on
    the proof of `a <= b`. -/
theorem m123_mono124 (a b N : Nat) (h : a ≤ b) : m123 a N ≤ m123 b N := by
  induction h with
  | refl => omega
  | step h ih =>
      rw [m123_succ123]
      omega

/- ===== 124.3 THEOREM 124.C: the CRT uncovered class for ALL z ===== -/

/-- **THEOREM 124.C (HEADLINE 1).** For every z >= 2 and every k,
    the family with cutoff 2z+1 has NO hit at the CRT point
    `2*oddProd123 z*(k+1)`. This is a GENERAL THEOREM replacing
    Study 123's `native_decide` head certificate at z=3.
    Proof: induction on the cutoff; at each candidate q the explicit
    quotient `oddProd123 z = q*c`, the doubling bound forcing
    `c >= 2`, and `crt_composite123` supply a genuine witness divisor
    q for `primeB (N-q) = false`. NO analytic input. -/
theorem crt_zero_all124 (z k : Nat) (hz : 2 ≤ z) :
    m123 (2 * z + 1) (crtPoint123 z k) = 0 := by
  have hstep : ∀ j, j ≤ 2 * z + 1 → m123 j (crtPoint123 z k) = 0 := by
    intro j
    induction j with
    | zero =>
        intro _
        rfl
    | succ j ih =>
        intro hj
        rw [m123_succ123]
        have ih' : m123 j (crtPoint123 z k) = 0 := ih (by omega)
        rw [ih']
        have hnot : ¬ (CoreAttack112.primeB (j + 1) = true ∧
            (j + 1) % 2 = 1 ∧
            CoreAttack112.primeB (crtPoint123 z k - (j + 1)) = true) := by
          intro hc
          let q : Nat := j + 1
          have hqle : q ≤ 2 * z + 1 := by dsimp [q]; omega
          have hqodd : q % 2 = 1 := by simpa [q] using hc.2.1
          have hbq : CoreAttack112.primeB q = true := by simpa [q] using hc.1
          have hbNq : CoreAttack112.primeB (crtPoint123 z k - q) = true := by
            simpa [q] using hc.2.2
          have hq3 : 3 ≤ q := by
            rcases (CoreAttack112.primeB_spec q).1 hbq with ⟨h2, _⟩
            omega
          rcases oddProd_factor123 z q hqle hqodd with ⟨c, hP⟩
          have hA := oddProd_ge_twice124 z hz
          have hc2 : 2 ≤ c := by
            by_cases hc' : 2 ≤ c
            · exact hc'
            · exfalso
              have hc1 : c ≤ 1 := by omega
              have hm : q * c ≤ q * 1 := Nat.mul_le_mul_left q hc1
              omega
          have hck : 2 ≤ c * (k + 1) := by
            have hm : 2 * (k + 1) ≤ c * (k + 1) :=
              Nat.mul_le_mul_right (k + 1) hc2
            omega
          have heq : 2 * oddProd123 z * (k + 1) = q * (2 * c * (k + 1)) := by
            rw [hP]
            simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
          have hN : crtPoint123 z k = 2 * oddProd123 z * (k + 1) := rfl
          have hsub : crtPoint123 z k - q = q * (2 * c * (k + 1)) - q := by
            rw [hN, heq]
          have hcomp := crt_composite123 q c (k + 1) hq3 (by omega) hck
          rw [hsub] at hbNq
          rw [hcomp] at hbNq
          cases hbNq
        simp [hnot]
  exact hstep (2 * z + 1) (by omega)

/-- **THEOREM 124.C'.** 123's divergence hypothesis is DISCHARGED for
    EVERY z >= 2: the family bound diverges UNCONDITIONALLY in z. -/
theorem unconditional_divergence124 (z K : Nat) (hz : 2 ≤ z) :
    K + 1 ≤ evenCount119 (crtPoint123 z K) -
      unionZCount123 z (crtPoint123 z K) := by
  have hz' : 1 ≤ oddProd123 z := oddProd_pos124 z
  have hzero : ∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0 := by
    intro k hk
    have h1 := crt_zero_all124 z k hz
    have hm := m123_mono124 z (2 * z + 1) (crtPoint123 z k) (by omega)
    omega
  exact family_bound_diverges123 z K hz' hzero

/- ===== 124.4 THEOREM 124.D: the price of effectivization ===== -/

/-- **THEOREM 124.D (HEADLINE 2, THE ATTACK ON THE BOTTLENECK).**
    Write the missing effective input INLINE (no new named interface):
    `h` says that from N0 onwards every even N has a prime witness
    q <= f N. Then f must satisfy `2z+2 <= f (crtPoint123 z 0)` at
    EVERY CRT point beyond N0. This is an UNCONDITIONAL lower bound
    on every candidate majorant of the least-witness function -- the
    exact price of effectivization. NOT an impossibility theorem for
    the conjecture. -/
theorem majorant_lower_bound124 (f : Nat -> Nat) (N0 z : Nat)
    (hz : 2 ≤ z) (hN : N0 ≤ crtPoint123 z 0)
    (h : ∀ N, N0 ≤ N → N % 2 = 0 →
        ∃ q, q ≤ f N ∧ CoreAttack112.primeB q = true ∧
          CoreAttack112.primeB (N - q) = true) :
    2 * z + 2 ≤ f (crtPoint123 z 0) := by
  let N : Nat := crtPoint123 z 0
  have hN2 : N % 2 = 0 := by
    have he := crtPoint_even123 z 0
    exact evenStep_one_even123 N (by simpa [N] using he)
  rcases h N (by simpa [N] using hN) hN2 with ⟨q, hqf, hbq, hbNq⟩
  change 2 * z + 2 ≤ f N
  have hzero := crt_zero_all124 z 0 hz
  rcases primeB_odd_or_two124 q hbq with hodd | hq2
  · have hqbig : 2 * z + 2 ≤ q := by
      by_cases hle : q ≤ 2 * z + 1
      · have hp := m123_pos_of_witness124 (2 * z + 1) N q hle hodd hbq hbNq
        have hz' : m123 (2 * z + 1) N = 0 := by simpa [N] using hzero
        omega
      · omega
    omega
  · subst q
    exfalso
    have hge3 := oddProd_ge_three124 z (by omega)
    have hk : 2 ≤ oddProd123 z - 1 := by omega
    have heq : N - 2 = 2 * (oddProd123 z - 1) := by
      simp [N, crtPoint123]
      symm
      rw [Nat.mul_sub_left_distrib, Nat.mul_one]
    have hfalse := primeB_even_false117 (oddProd123 z - 1) hk
    rw [heq] at hbNq
    rw [hfalse] at hbNq
    cases hbNq

/-- **THEOREM 124.D'.** No constant majorant exists, for ANY N0 and
    ANY constant C. -/
theorem no_constant_majorant124 (N0 C : Nat)
    (h : ∀ N, N0 ≤ N → N % 2 = 0 →
        ∃ q, q ≤ C ∧ CoreAttack112.primeB q = true ∧
          CoreAttack112.primeB (N - q) = true) :
    False := by
  let z : Nat := N0 + C + 3
  have hz : 2 ≤ z := by dsimp [z]; omega
  have hzN : N0 ≤ z := by dsimp [z]; omega
  have hcov : N0 ≤ crtPoint123 z 0 := by
    have h1 := crtPoint_covers124 N0
    have h2 := crtPoint_z_mono124 hzN
    omega
  have hb := majorant_lower_bound124 (fun _ => C) N0 z hz hcov h
  dsimp [z] at hb
  omega

/-- **THEOREM 124.D''.** Every effective majorant is unbounded. -/
theorem majorant_unbounded124 (f : Nat -> Nat) (N0 : Nat)
    (h : ∀ N, N0 ≤ N → N % 2 = 0 →
        ∃ q, q ≤ f N ∧ CoreAttack112.primeB q = true ∧
          CoreAttack112.primeB (N - q) = true) :
    ∀ C, ∃ X, C < f X := by
  intro C
  let z : Nat := N0 + C + 3
  have hz : 2 ≤ z := by dsimp [z]; omega
  have hzN : N0 ≤ z := by dsimp [z]; omega
  have hcov : N0 ≤ crtPoint123 z 0 := by
    have h1 := crtPoint_covers124 N0
    have h2 := crtPoint_z_mono124 hzN
    omega
  have hb := majorant_lower_bound124 f N0 z hz hcov h
  refine ⟨crtPoint123 z 0, ?_⟩
  dsimp [z] at hb ⊢
  omega

/-- **THEOREM 124.D''' (explicit discrete rate).** f(X_z) >= 2z+2
    while X_{z+1} = X_z*(2z+3). -/
theorem majorant_discrete_rate124 (f : Nat -> Nat) (N0 z : Nat)
    (hz : 2 ≤ z) (hN : N0 ≤ crtPoint123 z 0)
    (h : ∀ N, N0 ≤ N → N % 2 = 0 →
        ∃ q, q ≤ f N ∧ CoreAttack112.primeB q = true ∧
          CoreAttack112.primeB (N - q) = true) :
    2 * z + 2 ≤ f (crtPoint123 z 0) ∧
      crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1) := by
  exact ⟨majorant_lower_bound124 f N0 z hz hN h, crtPoint_ratio124 z⟩

/- ===== 124.5 Frontier and kernel-certified instances ===== -/

def Frontier124 : Prop :=
  (∀ z, 1 ≤ oddProd123 z) ∧
  (∀ z, z ≤ oddProd123 z) ∧
  (∀ z, 2 ≤ z → 2 * (2 * z + 1) ≤ oddProd123 z) ∧
  (∀ {a b}, a ≤ b → oddProd123 a ≤ oddProd123 b) ∧
  (∀ N0, N0 ≤ crtPoint123 N0 0) ∧
  (∀ z, crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  (∀ q, CoreAttack112.primeB q = true → q % 2 = 1 ∨ q = 2) ∧
  (∀ a b N, a ≤ b → m123 a N ≤ m123 b N) ∧
  (∀ z k, 2 ≤ z → m123 (2 * z + 1) (crtPoint123 z k) = 0) ∧
  (∀ z K, 2 ≤ z → K + 1 ≤ evenCount119 (crtPoint123 z K) -
      unionZCount123 z (crtPoint123 z K)) ∧
  (∀ N0 C,
      (∀ N, N0 ≤ N → N % 2 = 0 → ∃ q, q ≤ C ∧
        CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true)
      → False) ∧
  Frontier123 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier124_compiles : Frontier124 := by
  exact ⟨oddProd_pos124, oddProd_ge_self124, oddProd_ge_twice124,
         @oddProd_mono124, crtPoint_covers124, crtPoint_ratio124,
         primeB_odd_or_two124, m123_mono124, crt_zero_all124,
         unconditional_divergence124, no_constant_majorant124,
         frontier123_compiles, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified instances of the GENERAL theorem at small z,
    and the exact discrete ratio. All values computed independently
    before the push. -/
theorem head_certificate124 :
    crtPoint123 3 0 = 210 ∧
    m123 7 (crtPoint123 3 0) = 0 ∧
    m123 7 (crtPoint123 3 1) = 0 ∧
    m123 7 (crtPoint123 3 2) = 0 ∧
    crtPoint123 4 0 = crtPoint123 3 0 * 9 ∧
    oddProd123 4 = 945 ∧
    crtPoint123 5 0 = 20790 ∧
    coverCount123 3 210 = 61 ∧
    unionZCount123 3 210 + coverCount123 3 210 = evenCount119 210 := by
  native_decide

def probe124 : List Nat :=
  [ oddProd123 2, oddProd123 3, oddProd123 4,
    crtPoint123 2 0, crtPoint123 3 0, crtPoint123 4 0,
    m123 5 (crtPoint123 2 0), m123 7 (crtPoint123 3 0),
    m123 9 (crtPoint123 4 0),
    coverCount123 3 210, evenCount119 210 ]

theorem probe124_value :
    probe124 = [15, 105, 945, 30, 210, 1890, 0, 0, 0, 61, 106] := by
  native_decide

end GoldbachATG.MajorantCeiling124
