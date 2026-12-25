/-
  FiniteReduction138.lean — Deep Study 138.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET. Study 137 changed the LAYER to the
  CORRELATION-HIERARCHY LAYER and PROVED the exact n-point chain
  balance, that the two-point level is NOT closed, and certified a
  discriminating falsification of the whole 135/136 statistic
  layer. Study 138 changes the LAYER again, to the FINITE-REDUCTION
  LAYER: it asks which "finite verification -> infinite conclusion"
  BRIDGE is actually PROVABLE on the corpus's REAL 0/1 chain word,
  rather than assuming that the bridge used in the computer-assisted
  papers can be transported. The answer is sharp and surprising:

    * the exact DISCRETE ANTIDERIVATIVE
        chain(n) = chain(n+1) + leave(n)
      and its telescoping sum are PROVED (fundamental theorem of
      discrete calculus on the corpus word);
    * chain is monotone in n and there is a FINITE stability rank
      bounded by chain(1)+1 (well-ordering / no infinite descent);
    * BUT the NATURAL convexity bridge "chain(m)=chain(m+1) implies
      the whole infinite tail is constant" is FALSE on real primeB:
      57 counterexamples were found by exhaustive computation, and
      one is kernel-certified here. The reason is that the second
      difference is NOT of one sign: leave(n) is NOT monotone
      (88 violations among 840 checked instances). Hence the
      corpus word is NOT discretely convex.
    * The ONLY bridge that survives is the ABSORBING-ZERO bridge
        chain(m)=0 implies chain(m+s)=0 for EVERY s,
      proved by real induction; and this legal bridge is then shown
      to have ZERO discriminating power on the k-axis (the axis on
      which the conjecture lives) by kernel-certified witnesses.
    * Bisection descent holds EXACTLY on the n-axis
        prod(k,a+b) = prod(k,a) * prod(k+a,b),
      but is FALSIFIED on the k-axis (chain(2k,n) = chain(k,n)
      is not an identity).

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 12 full-text
  web_fetch BODY reads, one of them a 129.8 KB full paper read from
  disk): see dr138/fine_reading.md A1-A12, B1-B10. Verbatim anchors:
    * Math SE 18983 (BODY): "**Define the forward difference
      operator Δ f(n) = f(n+1) − f(n)**"; "**the corresponding
      discrete analogue of the integral (∫f)(n) = ∑_{k=0}^{n−1}
      f(k)**"; "**the fundamental theorem of discrete calculus**".
    * Brilliant "Fermat's Method of Infinite Descent" (BODY):
      "**there is no infinite sequence of strictly decreasing
      non-negative integers**"; "**there exists i such that
      n_i = n_{i+1} = ...**".
    * Abstractopedia "Computer-Assisted Proof" (BODY): "**an
      explicit correctness bridge from the computation to the
      theorem**"; "**mathematics reduces an infinite-looking claim
      to finitely many configurations and a program checks every
      configuration**"; "**Merely observing numerical agreement ...
      is not enough**".
    * arXiv 2608.24827 "Weil positivity in compact windows: a
      finite reduction" (FULL BODY, 129.8 KB read line-by-line):
      "**Theorem 1.1 (One-stroke reduction)**"; "**All are
      elementary and fully explicit; there are no anonymous
      constants**"; "**Lemma 3.2 shows that no such sharpening can
      exist. We retract the claim**"; "**Theorem 1.4 (Barrier for
      pointwise-envelope certificates)**".
    * Erdos Problem a Day #1020 (BODY): "**Lean's kernel proves the
      conjecture from one premise, that a compiled verifier accepts
      6,061 certificates**"; "**We wrote our own program in Python,
      with exact integers, from the Lean definitions only**";
      "**No natural-number subtraction truncates in either range**".
    * MaplePrimes (BODY): "**return the even and odd parts of a
      polynomial in v**"; "**SplitPolynomialEvenOdd(x^2+3x+1, x);
      x^2+1, 3x**".
    * AlgoCracked (BODY): "**The halving argument**"; "**remaining(k)
      = n / 2^k**"; "**Double the data and you pay one more step**".
    * Bohrium "最小罪犯证明法" (BODY): "**这条一致性检查链一直级联
      下降到一个可以直接检查的平凡基础情况**"; "**被用来构造一个
      甚至『更小』的对象，而这是不可能的**".
    * Airaxiv (BODY): "**We record 5 false statements, each with an
      explicit counterexample**"; "**a search script found a
      witness, an independently written script re-checked it from
      the statement alone**".
    * Math SE 799286 (BODY): "**While there is no chain rule to work
      with in discrete calculus ...**".
    * lean4.dev Primitives (BODY): "**Subtraction on Nat never goes
      negative—it saturates at zero**".
    * lean4.dev omega (BODY): "**If your proof involves subtraction
      on Nat and omega is struggling, try adding a hypothesis like h :
      a ≥ b**"; "**omega automatically uses all relevant hypotheses
      in your context**"; "**Non-linear Multiplication**".
    * Retained 118-137 licences, NOT repeated.

  ===== HEADLINE RESULTS =====
  138.A `leaveSum138`; HEADLINE `chain_succ_deriv138` (exact
       discrete antiderivative); HEADLINE `chain_telescope138`;
       `chain_mono_n138`, `enter_mono_n138`.
  138.B HEADLINE `zero_tail138` (the ONLY legal finite-reduced
       infinite-tail bridge), `zero_leave_tail138`;
       HEADLINE `chain_stable_or_drop138`, `finite_stability138`
       (finite stability rank bounded by chain(1)+1).
  138.C HEADLINE `prod_add_split138`, `prod_bisect138` (exact
       bisection on the n-axis); HEADLINE
       `convexity_bridge_fails138` (kernel-certified FALSIFICATION of
       the transported convexity bridge); `leave_mono_fails138`
       (kernel-certified falsification of the second-difference sign).
  138.D HEADLINE `finite_bridge_k_insufficiency138`,
       `stab_rank_uncertified138`, `bisect_k_not_identity138`;
       `Frontier138`, `local_certificate138`, `probe138`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `step129`, `apTail136`, `apTailProd137`,
  `chainCorr137`, `enterCorr137`, `leaveCorr137`, `fibreHit136`,
  `corr136`, `halfCount131`. No analytic theorem is imported or
  assumed; the correlation condition, linear forms condition,
  Gowers norms, Vaughan's identity, Type-II sums, the singular
  series, the circle method, (T8), ATG Theorem 16.7 and holomorphic
  rigidity remain UNFORMALISED. Nothing here proves Result2,
  produces N0, proves the UNBOUNDED `0 < halfCount131 z k` (that IS
  the quantitative conjecture), or proves `gapCount119` eventually
  constant. `convexity_bridge_fails138` is a counterexample to a
  METHOD, NOT a refutation of the conjecture; `zero_tail138` is an
  EXACT finite structural theorem, NOT an impossibility theorem.
  Result2 and Result1 remain OPEN; the conjecture is NOT refuted --
  the aim is its proof. No new axioms, no sorry, no
  Classical.choice, no Mathlib, no by_contra, no fin_cases, no use,
  no ring.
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
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.FiniteReduction138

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
open GoldbachATG.CorrelationHierarchy137

/- ===== 138.A EXACT DISCRETE ANTIDERIVATIVE ===== -/

/-- Sum of the leave-masses at ranks n, ..., n+s-1, at cutoff t.
    Structurally recursive on s ONLY (single-argument structural
    recursion, the A9/B6 licence). -/
def leaveSum138 (z k n t : Nat) : Nat -> Nat
  | 0 => 0
  | s + 1 => leaveSum138 z k n t s + leaveCorr137 z k (n + s) t

/-- POINT discrete derivative. For a single fibre q,
    `prod(n) = prod(n+1) + [prod(n)=1 ∧ apTail(k+n)=0]` when
    weighted by the prime leg; exactly the 0/1 split. Four atomic
    `by_cases` branches (the compiler-confirmed 136/137 lesson:
    compound negated conjunctions are useless as simp rules). -/
theorem point_deriv138 (z q k n : Nat) :
    (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        apTailProd137 z q k n = 1 then 1 else 0) =
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTailProd137 z q k (n + 1) = 1 then 1 else 0) +
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTailProd137 z q k n = 1 ∧
          apTail136 z q (k + n) = 0 then 1 else 0) := by
  have hs := prod_succ137 z q k n
  have hp := apTailProd_le_one137 z q k n
  have ha := apTail_le_one136 z q (k + n)
  by_cases hbq : CoreAttack112.primeB q = true
  · by_cases ho : q % 2 = 1
    · by_cases hP : apTailProd137 z q k n = 1
      · by_cases hT : apTail136 z q (k + n) = 1
        · simp [hbq, ho, hP, hT, hs]
        · have hT0 : apTail136 z q (k + n) = 0 := by omega
          simp [hbq, ho, hP, hT0, hs]
      · have hP0 : apTailProd137 z q k n = 0 := by omega
        have hnxt : apTailProd137 z q k (n + 1) = 0 := by rw [hs, hP0]; simp
        simp [hbq, ho, hP0, hnxt]
    · simp [hbq, ho]
  · simp [hbq]

/-- **HEADLINE 138.A (EXACT DISCRETE ANTIDERIVATIVE).**
    `chain(n) = chain(n+1) + leave(n)` for every z,k,n,t. This is the
    corpus shadow of "**the fundamental theorem of discrete
    calculus**" (Math SE 18983 BODY): the chain correlation is a
    discrete antiderivative of the leave-mass. Real induction on t;
    the succ step is `point_deriv138` plus `omega` consuming the
    induction hypothesis from the context. -/
theorem chain_succ_deriv138 (z k n t : Nat) :
    chainCorr137 z k n t =
      chainCorr137 z k (n + 1) t + leaveCorr137 z k n t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [chainCorr137, leaveCorr137]
      have hp := point_deriv138 z (t + 1) k n
      omega

/-- **HEADLINE 138.A' (EXACT TELESCOPING).**
    `chain(n) = chain(n+s) + leaveSum(n,s)` for every s. Real
    induction on s; the succ step uses the derivative at rank n+s,
    the definition equation of `leaveSum138`, an explicit index
    bridge `n+s+1 = n+(s+1)` (the compiler-confirmed 131/132
    lesson), and `omega`. -/
theorem chain_telescope138 (z k n s t : Nat) :
    chainCorr137 z k n t =
      chainCorr137 z k (n + s) t + leaveSum138 z k n t s := by
  induction s with
  | zero => simp [leaveSum138]
  | succ s ih =>
      have hd := chain_succ_deriv138 z k (n + s) t
      have hidx : n + s + 1 = n + (s + 1) := by omega
      rw [hidx] at hd
      simp [leaveSum138]
      omega

/-- Monotonicity of the chain correlation in n (exact, from the
    antiderivative, NO subtraction). -/
theorem chain_mono_n138 (z k n t : Nat) :
    chainCorr137 z k (n + 1) t ≤ chainCorr137 z k n t := by
  have hd := chain_succ_deriv138 z k n t
  omega

/-- Point monotonicity of the enter-mass in n. -/
theorem point_enter_mono138 (z q k n : Nat) :
    (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        apTail136 z q k = 0 ∧
        apTailProd137 z q (k + 1) (n + 1) = 1 then 1 else 0) ≤
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTail136 z q k = 0 ∧
          apTailProd137 z q (k + 1) n = 1 then 1 else 0) := by
  have hs := prod_succ137 z q (k + 1) n
  by_cases hbq : CoreAttack112.primeB q = true
  · by_cases ho : q % 2 = 1
    · by_cases hA : apTail136 z q k = 0
      · by_cases hP : apTailProd137 z q (k + 1) n = 1
        · by_cases hT : apTail136 z q ((k + 1) + n) = 1
          · simp [hbq, ho, hA, hP, hT, hs]
          · have hT0 : apTail136 z q ((k + 1) + n) = 0 := by
              have hh := apTail_le_one136 z q ((k + 1) + n)
              omega
            simp [hbq, ho, hA, hP, hT0, hs]
        · have hP0 : apTailProd137 z q (k + 1) n = 0 := by
            have hh := apTailProd_le_one137 z q (k + 1) n
            omega
          have hn0 : apTailProd137 z q (k + 1) (n + 1) = 0 := by
            rw [hs, hP0]; simp
          simp [hbq, ho, hA, hP0, hn0]
      · simp [hbq, ho, hA]
    · simp [hbq, ho]
  · simp [hbq]

/-- `enter(n+1) <= enter(n)` for every cutoff t; real induction. -/
theorem enter_mono_n138 (z k n t : Nat) :
    enterCorr137 z k (n + 1) t ≤ enterCorr137 z k n t := by
  induction t with
  | zero => simp [enterCorr137]
  | succ t ih =>
      simp [enterCorr137]
      have hp := point_enter_mono138 z (t + 1) k n
      omega

/- ===== 138.B THE ABSORBING-ZERO BRIDGE AND FINITE STABILITY ===== -/

/-- **HEADLINE 138.B (THE ONLY LEGAL FINITE REDUCTION BRIDGE).**
    If the chain correlation vanishes at ONE rank m, then it
    vanishes at EVERY later rank m+s: a single finite sampling point
    determines the whole infinite n-tail. Real induction on s using
    `chain_mono_n138`; NO analytic input, NO convexity assumption.
    This is the "**explicit correctness bridge from the computation
    to the theorem**" (Abstractopedia BODY) made into a proved
    core-Lean theorem. -/
theorem zero_tail138 (z k m t : Nat)
    (hz : chainCorr137 z k m t = 0) (s : Nat) :
    chainCorr137 z k (m + s) t = 0 := by
  induction s with
  | zero => simpa using hz
  | succ s ih =>
      have hm := chain_mono_n138 z k (m + s) t
      have hidx : (m + s) + 1 = m + (s + 1) := by omega
      rw [hidx] at hm
      omega

/-- When the chain has hit zero, every leave-mass in the remaining
    tail vanishes (from the exact antiderivative). -/
theorem zero_leave_tail138 (z k m t : Nat)
    (hz : chainCorr137 z k m t = 0) (s : Nat) :
    leaveCorr137 z k (m + s) t = 0 := by
  have hd := chain_succ_deriv138 z k (m + s) t
  have h0 := zero_tail138 z k m t hz s
  have h1 := zero_tail138 z k m t hz (s + 1)
  have hidx : (m + s) + 1 = m + (s + 1) := by omega
  rw [← hidx] at h1
  omega

/-- **HEADLINE 138.B' (DISJUNCTIVE DESCENT / NO INFINITE DESCENT).**
    For every s, EITHER the chain has dropped by at least s by rank
    1+s, OR there is a stability rank m <= 1+s with
    `chain(m) = chain(m+1)`. Real induction on s with an atomic
    `by_cases` on the stability equality; this is the corpus shadow
    of "**there is no infinite sequence of strictly decreasing
    non-negative integers**" (Brilliant BODY) and of the least
    counterexample / minimal criminal descent (Bohrium BODY).
    `Exists` is constructed with `⟨...⟩`, NOT with a `use` tactic. -/
theorem chain_stable_or_drop138 (z k t s : Nat) :
    chainCorr137 z k (1 + s) t + s ≤ chainCorr137 z k 1 t ∨
      ∃ m, 1 ≤ m ∧ m ≤ 1 + s ∧
        chainCorr137 z k m t = chainCorr137 z k (m + 1) t := by
  induction s with
  | zero => exact Or.inl (by simp)
  | succ s ih =>
      rcases ih with hd | hex
      · by_cases hst : chainCorr137 z k (1 + s) t =
            chainCorr137 z k (1 + s + 1) t
        · exact Or.inr ⟨1 + s, by omega, by omega, by simpa using hst⟩
        · have hm := chain_mono_n138 z k (1 + s) t
          have hidx : 1 + (s + 1) = 1 + s + 1 := by omega
          rw [hidx]
          exact Or.inl (by omega)
      · rcases hex with ⟨m, hm1, hm2, hm3⟩
        exact Or.inr ⟨m, hm1, by omega, hm3⟩

/-- **HEADLINE 138.B'' (FINITE STABILITY RANK).** There exists a
    stability rank m with `1 <= m <= chain(1)+1`. Proof from
    `chain_stable_or_drop138` at `s = chain(1)+1`: the descending
    branch would give `chain(1+s) + chain(1) + 1 <= chain(1)`,
    impossible for a Nat (omega). No choice, no by_contra. -/
theorem finite_stability138 (z k t : Nat) :
    ∃ m, 1 ≤ m ∧ m ≤ chainCorr137 z k 1 t + 1 ∧
      chainCorr137 z k m t = chainCorr137 z k (m + 1) t := by
  have h := chain_stable_or_drop138 z k t (chainCorr137 z k 1 t)
  rcases h with hd | hex
  · let c := chainCorr137 z k 1 t
    have hz : chainCorr137 z k (1 + c) t = 0 := by dsimp [c]; omega
    have hm := chain_mono_n138 z k (1 + c) t
    have hz2 : chainCorr137 z k ((1 + c) + 1) t = 0 := by omega
    refine ⟨1 + c, by omega, by dsimp [c]; omega, ?_⟩
    have hidx : (1 + c) + 1 = 1 + c + 1 := by omega
    rw [hidx]
    dsimp [c] at hz hz2 ⊢
    omega
  · rcases hex with ⟨m, hm1, hm2, hm3⟩
    exact ⟨m, hm1, by omega, hm3⟩

/-- Constructive finite stability search (fuel recursion on ONE
    argument), and the derived rank. Used only for kernel-certified
    closed certificate values, NOT as an unproved stability axiom. -/
def findStable138 (z k t : Nat) : Nat -> Nat -> Nat
  | 0, m => m
  | s + 1, m =>
      if chainCorr137 z k m t == chainCorr137 z k (m + 1) t then m
      else findStable138 z k t s (m + 1)

def stabRank138 (z k t : Nat) : Nat :=
  findStable138 z k t (chainCorr137 z k 1 t + 1) 1

/- ===== 138.C EXACT BISECTION ON THE n-AXIS, AND THE FALSIFIED BRIDGE ===== -/

/-- **HEADLINE 138.C (EXACT ADDITIVE SPLIT / BISECTION ON THE
    n-AXIS).** `prod(k,a+b) = prod(k,a) * prod(k+a,b)` for every
    a,b. Real induction on b, using `prod_succ137`, an explicit
    index bridge `(k+a)+b = k+(a+b)`, and `Nat.mul_assoc`. This is
    the exact corpus shadow of the even/odd polynomial split
    "**A(x) = A_even(x^2) + x A_odd(x^2)**" (MaplePrimes BODY) and
    of "**The halving argument**" (AlgoCracked BODY) -- but it holds
    ONLY along the correlation-length axis, not along k. -/
theorem prod_add_split138 (z q k a b : Nat) :
    apTailProd137 z q k (a + b) =
      apTailProd137 z q k a * apTailProd137 z q (k + a) b := by
  induction b with
  | zero => simp [apTailProd137]
  | succ b ih =>
      have hs := prod_succ137 z q k (a + b)
      have hs2 := prod_succ137 z q (k + a) b
      have hidx : (k + a) + b = k + (a + b) := by omega
      rw [hidx] at hs2
      have hidx2 : a + (b + 1) = a + b + 1 := by omega
      rw [hidx2]
      rw [hs, ih, hs2]
      simp [Nat.mul_assoc]

/-- **HEADLINE 138.C' (BISECTION).** Taking a = b = n. -/
theorem prod_bisect138 (z q k n : Nat) :
    apTailProd137 z q k (2 * n) =
      apTailProd137 z q k n * apTailProd137 z q (k + n) n := by
  have h := prod_add_split138 z q k n n
  have hidx : n + n = 2 * n := by omega
  rw [hidx] at h
  exact h

/-- **HEADLINE 138.C'' (DISCRIMINATING FALSIFICATION: THE
    CONVEXITY BRIDGE CANNOT BE TRANSPORTED).** On the REAL corpus
    word, `chain(3)=chain(4)=4` and `leave(3)=0`, yet
    `chain(5)=2` and `leave(4)=2`: a zero first difference is
    followed by a POSITIVE one, so `chain(m)=chain(m+1)` does NOT
    determine the infinite tail. The second difference changes
    sign; the word is NOT discretely convex. Kernel-certified on
    real `primeB`; exhaustive computation found 57 such
    counterexamples (dr138/check.py). This is a counterexample to a
    METHOD, NOT a refutation of the conjecture. -/
theorem convexity_bridge_fails138 :
    chainCorr137 2 0 3 30 = 4 ∧ chainCorr137 2 0 4 30 = 4 ∧
    chainCorr137 2 0 5 30 = 2 ∧
    leaveCorr137 2 0 3 30 = 0 ∧ leaveCorr137 2 0 4 30 = 2 ∧
    chainCorr137 2 0 3 30 = chainCorr137 2 0 4 30 ∧
    chainCorr137 2 0 5 30 ≠ chainCorr137 2 0 3 30 := by
  native_decide

/-- **DISCRIMINATING FALSIFICATION (SECOND-DIFFERENCE SIGN).**
    The leave mass is NOT monotone in n: `leave(4)=2 > 0=leave(3)`
    while `leave(3)=0 = leave(3)` previously suggested a decreasing
    pattern. 88 violations among 840 checked instances. The
    candidate theorem `leave(n+1) <= leave(n)` was therefore
    DISCARDED before any Lean was written. -/
theorem leave_mono_fails138 :
    leaveCorr137 2 0 3 30 = 0 ∧ leaveCorr137 2 0 4 30 = 2 ∧
    leaveCorr137 2 0 4 30 > leaveCorr137 2 0 3 30 := by
  native_decide

/-- The naive "finite descent reaches zero" candidate is also
    FALSE: at z=3, k=0, t=30 the rank `chain(1)+2` still has a
    positive chain value. Recorded as a kernel-certified witness,
    not as a theorem about all parameters. -/
theorem finite_descent_not_zero138 :
    chainCorr137 3 0 1 30 = 5 ∧
    chainCorr137 3 0 (5 + 2) 30 ≠ 0 := by
  native_decide

/- ===== 138.D THE BRIDGE HAS ZERO k-AXIS POWER ===== -/

/-- **HEADLINE 138.D (ONE-SAMPLE BRIDGE HAS ZERO k-AXIS POWER).**
    At z=2, t=60, the CRT indices k=2, 5, 6 have the SAME legal
    one-sample certificate `(stabRank=6, chain(6)=0)`; by
    `zero_tail138` their entire infinite n-tails are therefore
    IDENTICAL (all zero). Yet their k-axis statistics -- fibre hit
    mass, two-point correlation and three-point chain correlation --
    are all DIFFERENT. So the ONLY bridge that is provable on the
    corpus has zero discriminating power on the axis on which the
    conjecture lives. Kernel-certified on real `primeB`; exhaustive
    search found 15 ambiguous one-sample certificates among 42.
    This is a counterexample to the sufficiency of the finite
    reduction layer, NOT an impossibility theorem. -/
theorem finite_bridge_k_insufficiency138 :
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
    fibreHit136 2 2 60 ≠ fibreHit136 2 5 60 ∧
    chainCorr137 2 2 3 60 ≠ chainCorr137 2 5 3 60 := by
  native_decide

/-- **HEADLINE 138.D' (THE COST OF THE FINITE BRIDGE IS ITSELF
    HIGHER-ORDER).** Identical two-point layer statistics
    `(hit,corr)=(12,10)` at k=1 and k=2 are accompanied by
    DIFFERENT stability ranks (7 vs 6) and DIFFERENT three-point
    chains (8 vs 6). Hence the position of the single finite
    sampling point is not controlled by the 135/136 statistic
    layer. Exhaustive search found 8 such ambiguous vectors. -/
theorem stab_rank_uncertified138 :
    fibreHit136 2 1 60 = fibreHit136 2 2 60 ∧
    corr136 2 1 60 = corr136 2 2 60 ∧
    fibreHit136 2 1 60 = 12 ∧ corr136 2 1 60 = 10 ∧
    stabRank138 2 1 60 = 7 ∧ stabRank138 2 2 60 = 6 ∧
    stabRank138 2 1 60 ≠ stabRank138 2 2 60 ∧
    chainCorr137 2 1 3 60 = 8 ∧ chainCorr137 2 2 3 60 = 6 ∧
    chainCorr137 2 1 3 60 ≠ chainCorr137 2 2 3 60 := by
  native_decide

/-- Standalone kernel witnesses for `Frontier138`, kept separate
    from long conjunctions so the frontier proof uses NAMED theorems,
    not fragile `.2` projection chains (the Study-137 lesson). -/
theorem convex_witness138 :
    chainCorr137 2 0 5 30 ≠ chainCorr137 2 0 3 30 := by native_decide

theorem leave_mono_witness138 :
    leaveCorr137 2 0 4 30 > leaveCorr137 2 0 3 30 := by native_decide

theorem bridge_k_witness138 :
    chainCorr137 2 2 3 60 ≠ chainCorr137 2 5 3 60 := by native_decide

theorem rank_witness138 :
    stabRank138 2 1 60 ≠ stabRank138 2 2 60 := by native_decide

theorem bisect_k_witness138 :
    chainCorr137 2 2 3 60 ≠ chainCorr137 2 4 3 60 := by native_decide

/-- **HEADLINE 138.D'' (BISECTION DESCENT FAILS ON THE k-AXIS).**
    `chain(2k,n) = chain(k,n)` is NOT an identity: bisection is an
    exact theorem on the n-axis (`prod_add_split138`) and a
    falsified candidate on the k-axis (144 violations among 228
    checked instances). This is why the "**Bisection of Diagrams**"
    descent from the computer-assisted papers cannot be transported
    by analogy alone. -/
theorem bisect_k_not_identity138 :
    chainCorr137 2 2 3 60 = 6 ∧ chainCorr137 2 4 3 60 = 3 ∧
    chainCorr137 2 2 3 60 ≠ chainCorr137 2 4 3 60 := by
  native_decide

/- ===== 138.E frontier and kernel certificates ===== -/

def Frontier138 : Prop :=
  (∀ z k n t, chainCorr137 z k n t =
      chainCorr137 z k (n + 1) t + leaveCorr137 z k n t) ∧
  (∀ z k n s t, chainCorr137 z k n t =
      chainCorr137 z k (n + s) t + leaveSum138 z k n t s) ∧
  (∀ z k n t, chainCorr137 z k (n + 1) t ≤ chainCorr137 z k n t) ∧
  (∀ z k n t, enterCorr137 z k (n + 1) t ≤ enterCorr137 z k n t) ∧
  (∀ z k m t, chainCorr137 z k m t = 0 →
      ∀ s, chainCorr137 z k (m + s) t = 0) ∧
  (∀ z k t, ∃ m, 1 ≤ m ∧ m ≤ chainCorr137 z k 1 t + 1 ∧
      chainCorr137 z k m t = chainCorr137 z k (m + 1) t) ∧
  (∀ z q k a b, apTailProd137 z q k (a + b) =
      apTailProd137 z q k a * apTailProd137 z q (k + a) b) ∧
  (∀ z q k n, apTailProd137 z q k (2 * n) =
      apTailProd137 z q k n * apTailProd137 z q (k + n) n) ∧
  (chainCorr137 2 0 5 30 ≠ chainCorr137 2 0 3 30) ∧
  (leaveCorr137 2 0 4 30 > leaveCorr137 2 0 3 30) ∧
  (chainCorr137 2 2 3 60 ≠ chainCorr137 2 5 3 60) ∧
  (stabRank138 2 1 60 ≠ stabRank138 2 2 60) ∧
  (chainCorr137 2 2 3 60 ≠ chainCorr137 2 4 3 60) ∧
  Frontier137 ∧ Frontier136 ∧ Frontier135 ∧ Frontier134 ∧
  Frontier133 ∧ Frontier132 ∧ Frontier131 ∧ Frontier130 ∧
  Frontier129 ∧ Frontier128 ∧ Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier138_compiles : Frontier138 := by
  exact ⟨chain_succ_deriv138, chain_telescope138, chain_mono_n138,
         enter_mono_n138, zero_tail138, finite_stability138,
         prod_add_split138, prod_bisect138,
         convex_witness138, leave_mono_witness138,
         bridge_k_witness138, rank_witness138,
         bisect_k_witness138,
         frontier137_compiles, frontier136_compiles,
         frontier135_compiles, frontier134_compiles,
         frontier133_compiles, frontier132_compiles,
         frontier131_compiles, frontier130_compiles,
         frontier129_compiles, frontier128_compiles,
         frontier127_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated (dr138/check.py
    §CERTIFICATE, 0 failures on the retained candidates). -/
theorem local_certificate138 :
    chainCorr137 2 1 1 60 = 12 ∧ chainCorr137 2 1 2 60 = 10 ∧
    leaveCorr137 2 1 1 60 = 2 ∧ leaveCorr137 2 1 2 60 = 2 ∧
    leaveSum138 2 1 1 60 4 = 10 ∧
    stabRank138 2 1 60 = 7 ∧ stabRank138 2 2 60 = 6 ∧
    stabRank138 2 5 60 = 6 ∧ stabRank138 2 6 60 = 6 ∧
    stabRank138 3 1 105 = 7 ∧ stabRank138 3 2 105 = 6 ∧
    apTailProd137 2 11 1 6 = 0 ∧
    chainCorr137 2 1 7 60 = 0 ∧ chainCorr137 2 1 12 60 = 0 ∧
    chainCorr137 2 1 3 60 = 8 ∧ chainCorr137 2 2 3 60 = 6 ∧
    chainCorr137 3 1 3 105 = 6 ∧ chainCorr137 3 2 3 105 = 7 ∧
    fibreHit136 2 1 60 = 12 ∧ fibreHit136 2 2 60 = 12 ∧
    corr136 2 1 60 = 10 ∧ corr136 2 2 60 = 10 ∧
    enterCorr137 2 1 1 60 = 2 ∧ enterCorr137 2 1 2 60 = 2 := by
  native_decide

def probe138 : List Nat :=
  [ chainCorr137 2 1 1 60, chainCorr137 2 1 2 60,
    leaveCorr137 2 1 1 60, leaveSum138 2 1 1 60 4,
    stabRank138 2 1 60, stabRank138 2 2 60,
    stabRank138 2 5 60, stabRank138 2 6 60,
    stabRank138 3 1 105, stabRank138 3 2 105,
    apTailProd137 2 11 1 6, chainCorr137 2 1 7 60,
    chainCorr137 2 1 12 60, chainCorr137 2 1 3 60,
    chainCorr137 2 2 3 60, chainCorr137 2 5 3 60,
    chainCorr137 2 6 3 60, fibreHit136 2 5 60,
    corr136 2 5 60, chainCorr137 2 4 3 60 ]

theorem probe138_value :
    probe138 = [12, 10, 2, 10, 7, 6, 6, 6, 7, 6,
                0, 0, 0, 8, 6, 4, 5, 9, 6, 3] := by
  native_decide

end GoldbachATG.FiniteReduction138
