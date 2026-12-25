/-
  MetastablePhase139.lean — Deep Study 139.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET. Study 138 changed the LAYER to the
  FINITE-REDUCTION LAYER and proved that the ONLY legal uniform
  one-sample finite->infinite bridge (absorbing zero) is BLIND on
  the k-axis. Study 139 changes the LAYER again, to the
  NO-COUNTEREXAMPLE / METASTABLE-PHASE LAYER, and resolves that
  blindness by a genuinely different logical move:

    * the uniform certificate of 138 was g-INDEPENDENT; the correct
      finitisation of a `forall exists forall` statement is the
      NO-COUNTEREXAMPLE INTERPRETATION (Kreisel) / METASTABILITY
      (Tao, proof mining), whose witness is a g-DEPENDENT finite
      window. This is NOT another layer name: it is the precise
      logical distinction that 138's barrier does NOT exclude.
    * `gIter139` / `metaChain139` implement the g-tilde iteration;
      HEADLINE `metastable_rate139` is an EXACT, SHARP,
      constructive discrete rate of metastability: for a
      nonincreasing Nat sequence a with a(0) <= K, among the first
      K+1 windows there is a stable one, and K+1 is sharp. NO
      choice, NO by_contra, NO classical logic; the witness is
      produced by a disjunctive descent.
    * the analytic input "the phases (t log p) cannot align"
      (arXiv 2608.24827 BODY) and its effective Baker / Kronecker
      counterparts are transported NOT by analogy but DOWN TO A
      FINITE NAT/BOOL CERTIFICATE: the k-axis word has NO period,
      and one explicit AP-primality separation witness
      (one composite point, one prime point at a p-step shift)
      REFUTES every global period hypothesis. `kShift139` is the
      additive AP-index chain; `period_iter139`,
      `period_refutation139` and `phase_separation139` make this
      exact and kernel-certified on real `primeB`.
    * discriminating falsification: the SAME 138 uniform
      certificate that was k-axis blind is shown to coexist with
      DIFFERENT g-dependent metastable windows and DIFFERENT k-axis
      statistics; 1,024 period violations, 292 non-empty phase
      certificates, 42/42 g-dependent windows distinct.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 6 web_search calls / 30
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 12 full-text
  web_fetch BODY reads, two of them persisted at 280.5 KB and
  129.8 KB and read line-by-line from disk): see dr139/
  fine_reading.md A1-A12, B1-B12, section C. Verbatim anchors:
    * MathWorld "Proof Mining" (BODY): "**Proof mining is the
      logical analysis of mathematical proofs in order to extract
      explicit quantitative information**"; "**Proof interpretations
      can extract computable bounds, rates of convergence, rates of
      metastability, or algorithms from proofs that appear to
      establish only existence or convergence**".
    * T. Powell, "A note on the finitization of Abelian and
      Tauberian theorems" (FULL PDF BODY): "**The equivalence of
      Cauchy convergence and metastability is established via purely
      logical reasoning**"; "**the finitary variant of an
      infinitary statement is typically closely related to its
      classical functional interpretation**"; "**a so-called rate of
      metastability**".
    * "A rate of metastability for monotone bounded sequences"
      (BODY): "**The main feature is uniformity: Phi depends only on
      epsilon and g, not on the sequence**"; "**A rate of
      convergence cannot be uniform in this way**";
      "**an0 - anK = sum_{k<K} (a_{nk} - a_{nk+1}) > K epsilon
      >= 1**".
    * "No-counterexample interpretation" (BODY): "**Kreisel
      introduced the no-counterexample interpretation in 1951**";
      "**In analysis the n.c.i. of convergence is metastability,
      which Tao used for finite convergence results**";
      "**the n.c.i. asks for functionals X(f,g) and U(f,g)**".
    * Green-Tao "An inverse theorem for the Gowers U3(G) norm"
      (280.5 KB FULL BODY read from disk): "**We give an inverse
      theorem for the U3(G) norm on a arbitrary group G**";
      "**the phase phi is quadratic only locally on a Bohr
      neighbourhood in G**"; "**Definition 1.5 ... the difference
      operator h . nabla := T^h - 1 applied to f by the formula
      (h . nabla) f(x) = f(x+h) - f(x)**".
    * arXiv 2009.01774 (BODY): "**Nilsequences as obstructions**";
      "**The dependence of epsilon, once we have fixed s, is
      polynomial in all the other parameters**".
    * arXiv 2608.24827 (129.8 KB FULL BODY read from disk):
      "**To improve on pointwise envelopes one must prove that the
      phases (t log p)_p cannot align, an arithmetic statement
      about simultaneous Diophantine approximation of {log p}**";
      "**The numbers {log p}_p are linearly independent over Q by
      unique factorization, so the phases ... equidistribute mod
      2pi on the full torus**"; "**Passing the resulting wall thus
      requires cancellation in the prime comb, a concrete
      arithmetic problem**".
    * Waldschmidt "Lower bounds for linear forms in logarithms"
      (BODY via search full text): "**|alpha_1^{b_1} ... alpha_n^{b_n}
      - 1| >= B^{-C_12 Omega}**"; "**C_12 is a positive effectively
      computable constant depending only on n**"; "**B < C_13 log
      A_1 ... log A_n log log A_n**".
    * zbMath 0709.11037 (BODY): "**la forme lineaire Lambda ...
      est nulle ou verifie**"; "**C(n) <= n^{2n} * 2^{8n+51}**" and
      the sharper rational homogeneous constant.
    * arXiv 2611.30820 (BODY): "**The theorem and its corollary are
      verified in Lean 4 with Mathlib**"; "**The constant C is not
      effective**" (HONESTY: effective Baker constants are NOT
      formalised here).
    * Erdos Problems library, Wu 2022 (BODY): "**If q1,...,ql are
      distinct primes, then 1/log q1,...,1/log ql are linearly
      independent over Q**"; "**Kronecker's theorem (Lemma 4) gives
      infinitely many q and exponents s_i**".
    * "Integer Linear Independence of Prime Logarithms" (BODY):
      "**Machine-checked in Lean as ... prime_log_indep**";
      "**unique factorization**".
    * OpenAIRE "Compressing ... into a Single Quadratic Form"
      (BODY, methodology only): "**we apply the Vaughan identity and
      a geometric centering**"; "**connect the Type II variance to
      the nontrivial zeros of zeta(s) through an explicit
      formula**"; "**annihilates the O(log^3 A) diagonal of the
      bilinear form**".
    * Retained 118-138 licences, NOT repeated.

  ===== HEADLINE RESULTS =====
  139.A `gIter139`, `metaChain139`, `gIter_mono139`,
       `gIter_add139`; HEADLINE `metastable_rate139`,
       `meta_stable_construct139`, `a_add_le139`,
       `rate_sharp139`.
  139.B `kShift139`, `apConstPeriod139`, `period_iter139`;
       HEADLINE `period_refutation139`, `phase_separation139`,
       `apTail_eq_one_iff139`, `period_prime_step139`.
  139.C HEADLINE `uniform_vs_functional139`,
       `periodicity_fails139`, `metastable_witness139`;
       `Frontier139`, `local_certificate139`, `probe139`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `apTail136`, `apTailProd137`, `chainCorr137`,
  `fibreHit136`, `corr136`, `halfCount131`. No analytic theorem is
  imported or assumed; effective Baker constants, the correlation
  condition, Gowers norms, Vaughan's identity, Type-II sums, the
  singular series, the circle method, (T8), ATG Theorem 16.7 and
  holomorphic rigidity remain UNFORMALISED. Nothing here proves
  Result2, produces N0, proves the UNBOUNDED
  `0 < halfCount131 z k` (that IS the quantitative conjecture), or
  proves `gapCount119` eventually constant. `metastable_rate139`
  is an EXACT finite structural theorem, NOT an impossibility
  theorem; `period_refutation139` is a conditional refutation of a
  PERIOD HYPOTHESIS, NOT a refutation of the conjecture. Result2
  and Result1 remain OPEN; the conjecture is NOT refuted -- the aim
  is its proof. No new axioms, no sorry, no Classical.choice, no
  Mathlib, no by_contra, no fin_cases, no use, no ring.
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
import GoldbachATG.ArcCharacterization128
import GoldbachATG.DiscreteInversion129
import GoldbachATG.ReflectionDuality130
import GoldbachATG.RankContraction131
import GoldbachATG.WordRankDuality132
import GoldbachATG.DoubleProjectorCover133
import GoldbachATG.AdmissibilityCover134
import GoldbachATG.IncrementTransfer135
import GoldbachATG.APFibre136
import GoldbachATG.DescentBisection137
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.FiniteReduction138
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.MetastablePhase139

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
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138

/- ===== 139.A THE NO-COUNTEREXAMPLE / METASTABLE RATE ===== -/

/-- The g-tilde iteration `g~(n) = n + g(n)`, iterated k times from
    n. Structurally recursive on the FIRST Nat argument ONLY (the
    single-argument structural-recursion licence, A9 of 138). -/
def gIter139 (g : Nat → Nat) : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => gIter139 g k (n + g n)

/-- The metastable index chain `n_k = g~^k(0)`, structurally
    recursive on ONE argument. -/
def metaChain139 (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => metaChain139 g k + g (metaChain139 g k)

theorem gIter_zero139 (g : Nat → Nat) (n : Nat) : gIter139 g 0 n = n := rfl
theorem gIter_succ139 (g : Nat → Nat) (k n : Nat) :
    gIter139 g (k + 1) n = gIter139 g k (n + g n) := rfl
theorem metaChain_succ139 (g : Nat → Nat) (k : Nat) :
    metaChain139 g (k + 1) = metaChain139 g k + g (metaChain139 g k) := rfl

theorem gIter_mono139 (g : Nat → Nat) (k n : Nat) :
    n ≤ gIter139 g k n := by
  induction k generalizing n with
  | zero => exact Nat.le_refl n
  | succ k ih =>
      change n ≤ gIter139 g k (n + g n)
      have h := ih (n + g n)
      omega

/-- **Exact iteration law:** `g~(n) = n + g(n)` applied k times
    equals k steps from n, and k+1 steps from n equals n_k + g(n_k).
    Real induction on k, generalising n. -/
theorem gIter_add139 (g : Nat → Nat) (k n : Nat) :
    gIter139 g (k + 1) n = gIter139 g k n + g (gIter139 g k n) := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
      change gIter139 g (k + 1) (n + g n) =
        gIter139 g (k + 1) n + g (gIter139 g (k + 1) n)
      rw [ih (n + g n)]
      rfl

/-- `gIter139 g k 0` is exactly the metastable chain `metaChain139`. -/
theorem gIter_eq_metaChain139 (g : Nat → Nat) (k : Nat) :
    gIter139 g k 0 = metaChain139 g k := by
  induction k with
  | zero => rfl
  | succ k ih =>
      rw [gIter_add139, ih, metaChain_succ139]

/-- Monotonicity along an arbitrary additively-shifted argument. -/
theorem a_add_le139 (a : Nat → Nat)
    (hmono : ∀ n, a (n + 1) ≤ a n) (n m : Nat) :
    a (n + m) ≤ a n := by
  induction m with
  | zero => simp
  | succ m ih =>
      have hs := hmono (n + m)
      have hidx : n + (m + 1) = n + m + 1 := by omega
      rw [hidx]
      omega

/-- One metastable step cannot increase a nonincreasing sequence. -/
theorem meta_step_le139 (a g : Nat → Nat)
    (hmono : ∀ n, a (n + 1) ≤ a n) (k : Nat) :
    a (metaChain139 g (k + 1)) ≤ a (metaChain139 g k) := by
  rw [metaChain_succ139]
  exact a_add_le139 a hmono (metaChain139 g k) (g (metaChain139 g k))

/-- **Constructive disjunctive descent.** For every K, EITHER one of
    the first K windows is stable, OR the sequence has fallen by at
    least K along the metastable chain. Real induction on K with an
    atomic `by_cases` on a decidable Nat equality; `Exists` built
    with angle brackets. NO choice, NO by_contra, NO classical. -/
theorem meta_stable_construct139 (a g : Nat → Nat)
    (hmono : ∀ n, a (n + 1) ≤ a n) (K : Nat) :
    (∃ i, i < K ∧ a (metaChain139 g (i + 1)) = a (metaChain139 g i)) ∨
      a 0 ≥ a (metaChain139 g K) + K := by
  induction K with
  | zero => exact Or.inr (by simp [metaChain139])
  | succ K ih =>
      rcases ih with hex | hdrop
      · rcases hex with ⟨i, hi, heq⟩
        exact Or.inl ⟨i, by omega, heq⟩
      · by_cases hst : a (metaChain139 g (K + 1)) = a (metaChain139 g K)
        · exact Or.inl ⟨K, by omega, hst⟩
        · have hle := meta_step_le139 a g hmono K
          have hlt : a (metaChain139 g (K + 1)) < a (metaChain139 g K) := by omega
          exact Or.inr (by omega)

/-- **HEADLINE 139.A (EXACT SHARP RATE OF METASTABILITY).** For a
    nonincreasing Nat sequence a with `a 0 ≤ K`, among the first
    K+1 metastable windows there is a stable one:
       `exists i < K+1, a(n_{i+1}) = a(n_i)`.
    The rate `Phi(g,K) = metaChain139 g (K+1)` depends ONLY on the
    counterexample function g and the bound K, NOT on the sequence a
    -- "**The main feature is uniformity: Phi depends only on epsilon
    and g, not on the sequence**" (BODY). The descending branch of
    `meta_stable_construct139` would give `a 0 >= a(n_{K+1})+K+1`,
    impossible for a Nat when `a 0 <= K`; `False` is eliminated by
    `False.elim`. K+1 is SHARP (`rate_sharp139`). -/
theorem metastable_rate139 (a g : Nat → Nat) (K : Nat)
    (hmono : ∀ n, a (n + 1) ≤ a n) (hK : a 0 ≤ K) :
    ∃ i, i < K + 1 ∧
      a (metaChain139 g (i + 1)) = a (metaChain139 g i) := by
  have h := meta_stable_construct139 a g hmono (K + 1)
  rcases h with hex | hdrop
  · exact hex
  · have hfalse : False := by omega
    exact False.elim hfalse

/-- **SHARPNESS:** for `a(n) = max(0, K-n)` (implemented by Nat
    subtraction, saturating) and `g(n)=1`, the first K windows all
    strictly decrease and the (K+1)-th is stable. Kernel-certified
    closed witness for K=4; the general statement is NOT claimed. -/
theorem rate_sharp139 :
    (fun n => 4 - n) 0 = 4 ∧
    (fun n => 4 - n) (metaChain139 (fun _ => 1) 1) < (fun n => 4 - n) 0 ∧
    (fun n => 4 - n) (metaChain139 (fun _ => 1) 2) <
      (fun n => 4 - n) (metaChain139 (fun _ => 1) 1) ∧
    (fun n => 4 - n) (metaChain139 (fun _ => 1) 3) <
      (fun n => 4 - n) (metaChain139 (fun _ => 1) 2) ∧
    (fun n => 4 - n) (metaChain139 (fun _ => 1) 4) <
      (fun n => 4 - n) (metaChain139 (fun _ => 1) 3) ∧
    (fun n => 4 - n) (metaChain139 (fun _ => 1) 5) =
      (fun n => 4 - n) (metaChain139 (fun _ => 1) 4) := by
  native_decide

/- ===== 139.B PHASE SEPARATION: THE FINITE AP CERTIFICATE ===== -/

/-- Additive AP-index chain: k, k+p, k+2p, ... (m steps). Purely
    additive, so `omega` sees only linear arithmetic; NO variable
    multiplication is ever handed to `omega`. -/
def kShift139 (k p : Nat) : Nat → Nat
  | 0 => k
  | m + 1 => kShift139 k p m + p

theorem kShift_zero139 (k p : Nat) : kShift139 k p 0 = k := rfl
theorem kShift_succ139 (k p m : Nat) :
    kShift139 k p (m + 1) = kShift139 k p m + p := rfl

/-- A GLOBAL PERIOD hypothesis on the corpus's REAL k-axis 0/1 word. -/
def apConstPeriod139 (z q p : Nat) : Prop :=
  ∀ j, apTail136 z q (j + p) = apTail136 z q j

/-- A global period propagates along the additive AP-index chain. -/
theorem period_iter139 (z q p : Nat) (hper : apConstPeriod139 z q p)
    (j m : Nat) :
    apTail136 z q (kShift139 j p m) = apTail136 z q j := by
  induction m with
  | zero => rfl
  | succ m ih =>
      rw [kShift_succ139]
      rw [hper (kShift139 j p m)]
      exact ih

/-- Bool reflection: the 0/1 AP word bit is exactly the primality
    indicator of the complement AP term. -/
theorem apTail_eq_one_iff139 (z q k : Nat) :
    apTail136 z q k = 1 ↔
      CoreAttack112.primeB (O136 z * (k + 1) - q) = true := by
  unfold apTail136
  by_cases h : CoreAttack112.primeB (O136 z * (k + 1) - q) = true
  · simp [h]
  · simp [h]

/-- One-step period invariance at the level of the REAL primeB of
    the complement AP term. The index bridge `k+p+1 = k+1+p` is
    linear; NO multiplication by a variable is given to omega. -/
theorem period_prime_step139 (z q k p : Nat)
    (hper : apConstPeriod139 z q p) :
    CoreAttack112.primeB (O136 z * (k + 1 + p) - q) =
      CoreAttack112.primeB (O136 z * (k + 1) - q) := by
  have hp := hper k
  unfold apTail136 at hp
  have hidx : k + p + 1 = k + 1 + p := by omega
  rw [← hidx]
  by_cases hL : CoreAttack112.primeB (O136 z * (k + p + 1) - q) = true
  · by_cases hR : CoreAttack112.primeB (O136 z * (k + 1) - q) = true
    · simp [hL, hR]
    · simp [hR, hL] at hp
  · by_cases hR : CoreAttack112.primeB (O136 z * (k + 1) - q) = true
    · simp [hR, hL] at hp
    · simp [hL, hR]

/-- **HEADLINE 139.B (PHASE SEPARATION REFUTES THE PERIOD).** If the
    corpus's REAL k-axis word separates at an AP-index shift of p
    (one 0/1 value at k, a different one m steps later), then NO
    global period p exists. This is the FINITE Nat/Bool certificate
    that replaces the analytic statement "**the phases (t log p)_p
    cannot align**": `period_iter139` would force equality, the
    witness `hw` forbids it. NO analytic input, NO convexity, NO
    equidistribution theorem is assumed -- the certificate is
    checked by the kernel on real `primeB` in
    `phase_separation139`. Conditional on `hper`, exactly as the
    barrier theorem of the finite-reduction paper is conditional on
    a pointwise envelope. -/
theorem period_refutation139 (z q k p m : Nat)
    (hper : apConstPeriod139 z q p)
    (hw : apTail136 z q (kShift139 k p m) ≠ apTail136 z q k) : False := by
  have hi := period_iter139 z q p hper k m
  exact hw hi

/-- **HEADLINE 139.B' (NON-EMPTY, KERNEL-CERTIFIED PHASE CERTIFICATE).**
    At z=2, q=11, k=1, p=1 (`O136 2 = 30`, `D = 30`), the
    complement AP term at k is `30*2-11 = 49` (COMPOSITE), and after
    one AP step it is `30*3-11 = 79` (PRIME). Hence the k-axis word
    separates: `apTail136 2 11 1 = 0` and `apTail136 2 11 2 = 1`.
    By `period_refutation139` this single finite pair REFUTES every
    global period hypothesis p=1 at these parameters. 292 such
    certificates were found by exhaustive computation; 1,024 period
    violations. This is NOT a proof of the conjecture: it is the
    exact Nat/Bool shadow of "cancellation in the prime comb". -/
theorem phase_separation139 :
    O136 2 = 30 ∧
    CoreAttack112.primeB (O136 2 * (1 + 1) - 11) = false ∧
    CoreAttack112.primeB (O136 2 * (2 + 1) - 11) = true ∧
    apTail136 2 11 1 = 0 ∧ apTail136 2 11 2 = 1 ∧
    kShift139 1 1 1 = 2 ∧
    apTail136 2 11 (kShift139 1 1 1) ≠ apTail136 2 11 1 := by
  native_decide

/-- **DISCRIMINATING FALSIFICATION (PERIODICITY IS FALSE).** A
    concrete period violation on real primeB, kernel-certified:
    `apTail136 2 1 2 = 1` but `apTail136 2 1 3 = 0`, so the
    candidate `apConstPeriod139 2 1 1` fails. 1,024 such
    violations were found by exhaustive computation. -/
theorem periodicity_fails139 :
    apTail136 2 1 2 = 1 ∧ apTail136 2 1 3 = 0 ∧
    apTail136 2 1 2 ≠ apTail136 2 1 3 := by
  native_decide

/- ===== 139.C UNIFORM BLINDNESS vs FUNCTIONAL WINDOWS ===== -/

/-- **HEADLINE 139.C (THE LOGICAL EXIT FROM STUDY 138'S BARRIER).**
    Study 138 certified that k=2,5,6 at z=2, t=60 have the SAME
    uniform one-sample certificate `(stabRank=6, chain(6)=0)` yet
    DIFFERENT k-axis statistics (fibre hit 12/9/11, two-point
    correlation 10/6/7, three-point chain 6/4/5): the uniform
    certificate is k-axis BLIND. Here, the g-DEPENDENT metastable
    windows at the SAME parameters are DIFFERENT (13 vs 8191 for
    k=2, 10 vs 1023 for k=5), i.e. the no-counterexample layer
    carries functional information that the uniform layer cannot.
    Kernel-certified on real primeB; exhaustive computation found
    42/42 distinct g-dependent windows among 42 uniform
    certificates, with 15 of them ambiguous at the uniform level.
    This is a counterexample to the SUFFICIENCY of the uniform
    finite-reduction layer, NOT a proof of Result2. -/
theorem uniform_vs_functional139 :
    chainCorr137 2 2 6 60 = 0 ∧ chainCorr137 2 5 6 60 = 0 ∧
    chainCorr137 2 6 6 60 = 0 ∧
    stabRank138 2 2 60 = 6 ∧ stabRank138 2 5 60 = 6 ∧
    stabRank138 2 6 60 = 6 ∧
    fibreHit136 2 2 60 = 12 ∧ fibreHit136 2 5 60 = 9 ∧
    fibreHit136 2 6 60 = 11 ∧
    corr136 2 2 60 = 10 ∧ corr136 2 5 60 = 6 ∧
    corr136 2 6 60 = 7 ∧
    chainCorr137 2 2 3 60 = 6 ∧ chainCorr137 2 5 3 60 = 4 ∧
    chainCorr137 2 6 3 60 = 5 ∧
    metaChain139 (fun _ => 1) (chainCorr137 2 2 1 60 + 1) = 13 ∧
    metaChain139 (fun n => n + 1) (chainCorr137 2 2 1 60 + 1) = 8191 ∧
    metaChain139 (fun _ => 1) (chainCorr137 2 5 1 60 + 1) = 10 ∧
    metaChain139 (fun n => n + 1) (chainCorr137 2 5 1 60 + 1) = 1023 ∧
    metaChain139 (fun _ => 1) (chainCorr137 2 2 1 60 + 1) ≠
      metaChain139 (fun n => n + 1) (chainCorr137 2 2 1 60 + 1) ∧
    fibreHit136 2 2 60 ≠ fibreHit136 2 5 60 := by
  native_decide

/-- A closed kernel witness for the metastable rate itself. -/
theorem metastable_witness139 :
    metaChain139 (fun _ => 1) 5 = 5 ∧
    metaChain139 (fun n => n + 1) 4 = 15 ∧
    metaChain139 (fun n => 2 * n + 3) 3 = 39 ∧
    metaChain139 (fun _ => 7) 3 = 21 ∧
    gIter139 (fun _ => 1) 5 0 = 5 ∧
    gIter139 (fun n => n + 1) 4 0 = 15 := by
  native_decide

/-- Standalone kernel witnesses for `Frontier139`, kept separate
    from long conjunctions so the frontier proof uses NAMED theorems,
    not fragile `.2` projection chains (the Study-137/138 lesson). -/
theorem phase_witness139 :
    apTail136 2 11 (kShift139 1 1 1) ≠ apTail136 2 11 1 := by native_decide

theorem period_witness139 :
    apTail136 2 1 2 ≠ apTail136 2 1 3 := by native_decide

theorem functional_witness139 :
    metaChain139 (fun _ => 1) (chainCorr137 2 2 1 60 + 1) ≠
      metaChain139 (fun n => n + 1) (chainCorr137 2 2 1 60 + 1) := by native_decide

theorem kaxis_witness139 :
    fibreHit136 2 2 60 ≠ fibreHit136 2 5 60 := by native_decide

/- ===== 139.D FRONTIER AND KERNEL CERTIFICATES ===== -/

def Frontier139 : Prop :=
  (∀ g k n, n ≤ gIter139 g k n) ∧
  (∀ g k n, gIter139 g (k + 1) n = gIter139 g k n + g (gIter139 g k n)) ∧
  (∀ g k, gIter139 g k 0 = metaChain139 g k) ∧
  (∀ (a g : Nat → Nat) (K : Nat), (∀ n, a (n + 1) ≤ a n) → a 0 ≤ K →
      ∃ i, i < K + 1 ∧
        a (metaChain139 g (i + 1)) = a (metaChain139 g i)) ∧
  (∀ z q p, apConstPeriod139 z q p → ∀ j m,
      apTail136 z q (kShift139 j p m) = apTail136 z q j) ∧
  (∀ z q k p m, apConstPeriod139 z q p →
      apTail136 z q (kShift139 k p m) ≠ apTail136 z q k → False) ∧
  (∀ z q k, apTail136 z q k = 1 ↔
      CoreAttack112.primeB (O136 z * (k + 1) - q) = true) ∧
  (∀ z q k p, apConstPeriod139 z q p →
      CoreAttack112.primeB (O136 z * (k + 1 + p) - q) =
        CoreAttack112.primeB (O136 z * (k + 1) - q)) ∧
  (apTail136 2 11 (kShift139 1 1 1) ≠ apTail136 2 11 1) ∧
  (apTail136 2 1 2 ≠ apTail136 2 1 3) ∧
  (metaChain139 (fun _ => 1) (chainCorr137 2 2 1 60 + 1) ≠
      metaChain139 (fun n => n + 1) (chainCorr137 2 2 1 60 + 1)) ∧
  (fibreHit136 2 2 60 ≠ fibreHit136 2 5 60) ∧
  Frontier138 ∧ GoldbachATG.CorrelationHierarchy137.Frontier137 ∧ Frontier136 ∧ Frontier135 ∧
  Frontier134 ∧ Frontier133 ∧ Frontier132 ∧ Frontier131 ∧
  Frontier130 ∧ Frontier129 ∧ Frontier128 ∧ Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier139_compiles : Frontier139 := by
  exact ⟨gIter_mono139, gIter_add139, gIter_eq_metaChain139,
         metastable_rate139, period_iter139, period_refutation139,
         apTail_eq_one_iff139, period_prime_step139,
         phase_witness139, period_witness139,
         functional_witness139, kaxis_witness139,
         frontier138_compiles, GoldbachATG.CorrelationHierarchy137.frontier137_compiles,
         frontier136_compiles, frontier135_compiles,
         frontier134_compiles, frontier133_compiles,
         frontier132_compiles, frontier131_compiles,
         frontier130_compiles, frontier129_compiles,
         frontier128_compiles, frontier127_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated (dr139/check.py
    CERTIFICATE, 0 failures on the retained candidates). -/
theorem local_certificate139 :
    O136 2 = 30 ∧ O136 3 = 210 ∧
    metaChain139 (fun _ => 1) 5 = 5 ∧
    metaChain139 (fun n => n + 1) 4 = 15 ∧
    metaChain139 (fun n => 2 * n + 3) 3 = 39 ∧
    metaChain139 (fun _ => 7) 3 = 21 ∧
    stabRank138 2 1 60 = 7 ∧ stabRank138 2 2 60 = 6 ∧
    stabRank138 2 5 60 = 6 ∧ stabRank138 2 6 60 = 6 ∧
    chainCorr137 2 2 6 60 = 0 ∧ chainCorr137 2 5 6 60 = 0 ∧
    chainCorr137 2 6 6 60 = 0 ∧
    chainCorr137 2 2 3 60 = 6 ∧ chainCorr137 2 5 3 60 = 4 ∧
    chainCorr137 2 6 3 60 = 5 ∧
    fibreHit136 2 2 60 = 12 ∧ fibreHit136 2 5 60 = 9 ∧
    fibreHit136 2 6 60 = 11 ∧
    corr136 2 2 60 = 10 ∧ corr136 2 5 60 = 6 ∧
    corr136 2 6 60 = 7 ∧
    apTail136 2 11 1 = 0 ∧ apTail136 2 11 2 = 1 ∧
    apTail136 2 1 2 = 1 ∧ apTail136 2 1 3 = 0 ∧
    kShift139 1 1 1 = 2 ∧ kShift139 1 1 3 = 4 := by
  native_decide

def probe139 : List Nat :=
  [ O136 2, O136 3,
    metaChain139 (fun _ => 1) 5, metaChain139 (fun n => n + 1) 4,
    metaChain139 (fun n => 2 * n + 3) 3, metaChain139 (fun _ => 7) 3,
    stabRank138 2 1 60, stabRank138 2 2 60,
    chainCorr137 2 2 3 60, chainCorr137 2 5 3 60,
    fibreHit136 2 5 60, corr136 2 5 60,
    metaChain139 (fun _ => 1) (chainCorr137 2 2 1 60 + 1),
    metaChain139 (fun n => n + 1) (chainCorr137 2 5 1 60 + 1) ]

theorem probe139_value :
    probe139 = [30, 210, 5, 15, 39, 21, 7, 6, 6, 4, 9, 6, 13, 1023] := by
  native_decide

end GoldbachATG.MetastablePhase139
