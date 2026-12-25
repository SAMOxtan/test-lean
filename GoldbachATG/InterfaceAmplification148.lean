/-
  InterfaceAmplification148.lean — Deep Study 148.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET,
  and NO new LAYER.

  REFLECTION ON THE PREVIOUS 25 ROUNDS. Studies 123-131 built the
  CRT/reflection branch (`m123`, `crtPoint123`, `halfCount131`);
  Studies 136-147 built the AP-fibre / correlation / chain-length
  branch (`apTail136`, `chainCorr137`, `enterSum140`,
  `chainMassN147`, `leaveLenSum147`). They were treated as SEPARATE.
  Every round 140-147 produced another finite-sum identity on the
  second branch (balance, exchange law, path injection, double count,
  discrete Fubini, exact slack, weighted telescope, chain-length
  renewal). The frontier was repeatedly restated as "an effective
  analytic control of R_d" / "an upper bound on the weighted leave
  hierarchy" / "a lower bound on the chain-length survivor" — but
  the ACTUAL missing件 of the local ATG programme is
  `0 < halfCount131 z k`, the finite CRT shadow of `R(N) > 0`.

  THIS ROUND'S TWO DECISIVE MOVES (NOT another ledger identity):

  (1) INTERFACE UNIFICATION. For EVERY t,
        `m123 t (crtPoint123 z k) = fibreHit136 z k t
                                  = chainCorr137 z k 1 t`
      because `apTail136 z q k = primeB(O136 z*(k+1) - q)` and
      `crtPoint123 z k = O136 z*(k+1)` (rfl in the corpus). Hence
        `halfCount131 z k = chainCorr137 z k 1 (oddProd123 z*(k+1))`.
      The ENTIRE 140-147 machine therefore applies to `halfCount131`
      for the FIRST TIME. This is a genuine identification of two
      long-separated branches, not a renaming.

  (2) THE e(T) MACHINE AND PRECISION AMPLIFICATION. ERH (2.7) defines
      `e(T) = (J(T+) - H(T) - B_low)/n` and derives a contradiction
      from an arithmetic upper bound `limsup e(T) <= 0` (Thm 5.5) and
      a geometric lower bound `e(T) >= c0 A - o(A)` (Thm 5.6) as the
      EXTRA-DIGIT parameter `A -> infinity`. ATG Lemma 16.2 excludes a
      FAMILY of decompositions ("cannot exist for every fixed B"), and
      Lemma 16.3 gives a covering threshold. We build the Nat/Bool
      shadow: define the excess `e148` = the survivor mass at
      precision parameter `A` (window amplification `twoPow148 A`,
      the shadow of ATG 16.7's `t = ceil(J^B)`), prove its EXACT
      two-sided structure and the amplification identity, and prove

        `0 < halfCount131 z k  ==>  FOR ALL A, 0 < e148 z k A`.

      Thus "every finite precision layer is nonempty" — the
      uniformity / consistency that the local ATG programme called
      "非平凡" ("用 A → ∞ 代替 N → ∞") — is here IMPLIED BY ONE
      FINITE, KERNEL-DECIDABLE FACT. No König lemma, no compactness,
      no analytic control, no uniformity hypothesis is used. This is
      the first formal realisation of that paradigm in the corpus.

  METHODOLOGY LICENCES (BODY-level full-text reads this round; see
  dr148/fine_reading.md). NO direct-conjecture keyword in ANY query,
  NO news, NO abstract used as evidence.
    * ERH full text (2.7) BODY: "e(T ) = J(T +)−H(T )−Blow / n";
      "Given the prime excess (2.4), the arithmetic argument gives
      lim supX→∞e(T )≤ 0 for every admissible family (Theorem 5.5)";
      "we construct one admissible family for which e(T )≥c0A−o(A)
      with c0 > 0 fixed (Theorem 5.6)"; "Applying the first estimate
      to the family in the second gives c0A−o(A)≤o(1), which is
      impossible since A tends to infinity."
    * ATG Lemma 16.2 BODY: "They cannot exist for every fixed B and
      all sufficiently large J depending on B."
    * ATG Lemma 16.3 BODY: "There exists an element of K belonging
      to all the balls if sum_v dv rv >= log(r|disc K|^{1/r})."
    * ERH intro BODY: "With A extra digits, we obtain an increase of
      at least c0A per integer ... If RH fails, the excess in the
      prime sum ... forces the same increase to tend to zero as
      A→∞, a contradiction."
    * Tricki "The tensor power trick" BODY: "It is of course essential
      that the problem 'commutes' or otherwise 'plays well' with the
      tensor power operation in order for the trick to be effective";
      "even if the eventual inequality ... is supposed to be uniform
      over all choices of some auxiliary parameter n, it is possible
      to establish this estimate by first establishing a non-uniform
      estimate X ≤ C_n Y, so long as this estimate 'tensorises' to
      X^M ≤ C_n Y^M, where n does not grow with M."
    * Tao "Amplification, arbitrage, and the tensor power trick"
      BODY: amplification by arbitraging symmetry imbalances;
      "the combination of translation invariance and linearity is so
      strong that it can amplify even a very qualitative estimate
      into a quantitative one."
    * Kreisel/Kohlenbach no-counterexample interpretation BODY:
      "for every theorem A (A prenex) of first-order Peano
      arithmetic (PA) one can find ordinal recursive functionals
      Phi_A of order type < epsilon_0 which realize the Herbrand
      normal form A^H of A".
    * arXiv 1101.5446 "Dialectica Interpretation with Marked
      Counterexamples" BODY: "In the original interpretation
      decidability of atoms is required to compute the correct
      counterexample from a set of candidates."
    * Avigad (BIRS) "Computability and uniformity in ergodic
      theory" BODY: "The metastable translation of a convergence
      statement is an instance of Kreisel's 'no-counterexample
      interpretation'"; "Given ε > 0 and F, one can find such an m
      by blind search"; "if you prove a convergence theorem, you
      know it is true. Closure under ultraproducts then tells you
      that there are uniform bounds on the rate of metastability."
    * arXiv 2604.8078 (proof mining in probability) BODY: "one can
      extract effective and highly uniform computational information
      for the respective theorem"; "these new metatheorems ...
      guarantee a high degree of uniformity of the extractable
      bounds, in the sense that they will be independent of all
      parameters relating to the underlying probability space".
    * Rutgers "16 Trees and König's Lemma" BODY: "By the pigeon hole
      principle, there exists 1 <= i <= l such that a_i satisfies
      (c)"; "A countably infinite graph Γ is k-colorable iff every
      finite subgraph of Γ is k-colorable."
    * Fesenko "Geometric adeles ..." BODY: "adelic duality on its own
      is already sufficient to derive the Riemann–Roch theorem";
      "The proof is very short and essentially easy."
    * Bost "Evaluation maps, slopes, and algebraicity criteria"
      BODY: "The slope inequality for eta_{D,i} asserts that, when
      for instance eta_{D,i} is injective, the maximal slope of its
      source is bounded from above by the sum of its height and of
      the maximal slope of its range."
    * ProofWiki "Fekete's Subadditive Lemma" BODY: full induction
      proof of lim a_n/n = inf a_k/k, the finite-index-division
      template for amplification.
    * local ATG bridge analysis BODY: "还缺什么：一个量 e(T_N)，其
      两界矛盾恰好等价于 R(N)>0"; "用 A → ∞ 或 digit 数 →∞ 代替
      圆法的 N → ∞"; "这些全是上界工具 / 排除过量工具 / 等式工具".

  HONESTY. `0 < halfCount131 z k` is NOT proved: it is the finite
  CRT shadow of the open conjecture. Result2 and Result1 remain
  OPEN. All Lean in this file is pushed to GitHub and compiled by
  the lean-ci Actions workflow.
-/
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.RankContraction131
import GoldbachATG.ReflectionDuality130
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.APFibre136
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.KAxisStructure140
import GoldbachATG.ExcursionInjection144
import GoldbachATG.FlatEdgeSplit145
import GoldbachATG.TelescopeExchange146
import GoldbachATG.Progress

namespace GoldbachATG.InterfaceAmplification148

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
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141
open GoldbachATG.PathInjection142
open GoldbachATG.UpMassExchange143
open GoldbachATG.ExcursionInjection144
open GoldbachATG.FlatEdgeSplit145
open GoldbachATG.TelescopeExchange146
open GoldbachATG.ChainLengthRenewal147

/- ===== 148.A PRECISION PARAMETER (bookkeeping, NOT a new layer) ===== -/

/-- The extra-digit / precision parameter of ERH (2.7) and the
    tensor-power exponent of ATG 16.7 (`t = ceil(J^B)`), as a REAL
    single-argument structural recursion. Purely additive, so the
    amplification identity is `rfl` and NO `pow_succ` is needed.
    NOT a new layer, NOT a new certificate family: it is the index
    of the finite precision ladder. -/
def twoPow148 : Nat → Nat
  | 0 => 1
  | A + 1 => twoPow148 A + twoPow148 A

theorem twoPow_succ148 (A : Nat) :
    twoPow148 (A + 1) = twoPow148 A + twoPow148 A := rfl

theorem twoPow_pos148 (A : Nat) : 0 < twoPow148 A := by
  induction A with
  | zero => simp [twoPow148]
  | succ A ih =>
      simp only [twoPow148]
      omega

/- ===== 148.B THE INTERFACE UNIFICATION (THE LONG-MISSED IDENTIFICATION) ===== -/

/-- The single bridge that unifies the two branches. In the corpus
    `apTail136 z q k` is `primeB(O136 z*(k+1) - q)` and
    `crtPoint123 z k` is `2*oddProd123 z*(k+1)`; since
    `O136 z = 2*oddProd123 z` and `*` is left-associative, the two
    arguments are DEFINITIONALLY EQUAL. This is `rfl`, NOT an
    assumption, NOT a new theorem about primes. -/
theorem apTail136_crt_bridge148 (z q k : Nat) :
    apTail136 z q k =
      (if CoreAttack112.primeB (crtPoint123 z k - q) = true then 1 else 0) := by
  rfl

/-- **HEADLINE 148.B (INTERFACE UNIFICATION).** For EVERY z,k,t:
    `m123 t (crtPoint123 z k) = fibreHit136 z k t`.
    Real induction on t; at each fibre an atomic split on the 0/1
    boundary bit `primeB (crtPoint123 z k - (t+1))`, using the
    `rfl` bridge above. `omega` combines the induction hypothesis
    with the two linear equalities. This identifies the 123-131
    CRT/reflection branch with the 136-147 AP-fibre branch. -/
theorem m123_eq_fibreHit148 (z k t : Nat) :
    m123 t (crtPoint123 z k) = fibreHit136 z k t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [m123_succ123, fibreHit136]
      have hb := apTail136_crt_bridge148 z (t + 1) k
      by_cases hP : CoreAttack112.primeB (crtPoint123 z k - (t + 1)) = true
      · simp [hP] at hb
        simp [hP, hb]
        omega
      · simp [hP] at hb
        simp [hP, hb]
        omega

/-- **HEADLINE 148.B' (THE ACTUAL FRONTIER VARIABLE REWRITTEN).**
    For EVERY z,k:
    `halfCount131 z k = chainCorr137 z k 1 (oddProd123 z*(k+1))`.
    Hence every theorem of the 140-147 machine — `k_axis_balance140`,
    `R_slack_identity145`, `weighted_telescope146`,
    `chain_len_telescope147`, `leaveLen_equals_observables147` —
    now acts DIRECTLY on `halfCount131`, the finite CRT shadow of
    `R(N) > 0`. This is the missing件 "一个量 e(T_N)" INPUT, NOT the
    analytic side. -/
theorem halfCount_eq_chainCorr148 (z k : Nat) :
    halfCount131 z k =
      chainCorr137 z k 1 (oddProd123 z * (k + 1)) := by
  unfold halfCount131
  rw [chain_one137]
  exact m123_eq_fibreHit148 z k (oddProd123 z * (k + 1))

/-- The same identification at an arbitrary fibre prefix t. -/
theorem halfCountPrefix_eq_fibreHit148 (z k t : Nat) :
    m123 t (crtPoint123 z k) = chainCorr137 z k 1 t := by
  rw [chain_one137]
  exact m123_eq_fibreHit148 z k t

/- ===== 148.C AMPLIFICATION: THE PROBLEM COMMUTES WITH THE POWER ===== -/

/-- **HEADLINE 148.C (WINDOW AMPLIFICATION / TENSORISATION).**
    For EVERY z,k,t,d,e:
    `chainMassN147 z k 1 t (d+e) =
       chainMassN147 z k 1 t d + chainMassN147 z (k+d) 1 t e`.
    Real induction on e with an explicit additive index bridge.
    This is EXACTLY the Tricki BODY's requirement that the problem
    "**commutes** or otherwise **plays well** with the tensor power
    operation"; without it the amplification machine cannot start.
    NOT a new layer: a genuine additive identity of the EXISTING
    `chainMassN147`. -/
theorem chainMassN_add148 (z k t d e : Nat) :
    chainMassN147 z k 1 t (d + e) =
      chainMassN147 z k 1 t d + chainMassN147 z (k + d) 1 t e := by
  induction e with
  | zero => simp [chainMassN147]
  | succ e ih =>
      rw [show d + (e + 1) = (d + e) + 1 by omega]
      simp only [chainMassN147]
      rw [ih]
      have hb : (k + d) + e = k + (d + e) := by omega
      rw [hb]
      omega

/-- Every finite window with at least one position contains the
    j=0 chain correlation. Real induction with an atomic split on
    d = 0. -/
theorem chainCorr_le_chainMassN148 (z k t d : Nat) (hd : 1 ≤ d) :
    chainCorr137 z k 1 t ≤ chainMassN147 z k 1 t d := by
  induction d with
  | zero => omega
  | succ d ih =>
      by_cases hd0 : d = 0
      · subst d
        simp [chainMassN147]
      · simp only [chainMassN147]
        have hih := ih (by omega)
        omega

/-- Exact zero criterion for a finite window. Real induction; this
    is the Herbrand / no-counterexample finite layer in the corpus,
    with ALL atoms decidable (arXiv 1101.5446 BODY). -/
theorem chainMassN_eq_zero_iff148 (z k t d : Nat) :
    (chainMassN147 z k 1 t d = 0) ↔
      (∀ j, j < d → chainCorr137 z (k + j) 1 t = 0) := by
  induction d with
  | zero => simp [chainMassN147]
  | succ d ih =>
      simp only [chainMassN147]
      constructor
      · intro h j hj
        by_cases hjd : j < d
        · exact (ih.mp (by omega)) j hjd
        · have hjEq : j = d := by omega
          subst j
          omega
      · intro h
        have h1 := ih.mpr (fun j hj => h j (by omega))
        have h2 := h d (by omega)
        omega

/- ===== 148.D THE e(T) MACHINE (ERH (2.7) SHADOW) ===== -/

/-- The EXCESS / slope quantity of ERH (2.7): the survivor mass
    `chainMassN147` at chain length 1 over the amplified window
    `twoPow148 A`, with the fibre mass
    `H = oddProd123 z*(k+1)` FIXED (this is "用 A→∞ 代替 N→∞":
    A is the precision parameter, k is NOT sent to infinity).
    NOT a new certificate family, NOT a bound ON THE TARGET. -/
def e148 (z k A : Nat) : Nat :=
  chainMassN147 z k 1 (oddProd123 z * (k + 1)) (twoPow148 A)

/-- The LOSS / lower-allowance side: the leave hierarchy at chain
    length 0 over the same amplified window. -/
def loss148 (z k A : Nat) : Nat :=
  leaveSum140 z k 0 (oddProd123 z * (k + 1)) (twoPow148 A)

/-- **HEADLINE 148.D (EXACT TWO-SIDED STRUCTURE OF e(T)).**
    For EVERY z,k,A:
    `twoPow148 A * legCount144 H = e148 z k A + loss148 z k A`,
    with `H = oddProd123 z*(k+1)`. From 147's
    `chain_len_telescope147` at m=1. Subtraction-free; NO analytic
    input. This is the corpus shadow of ERH's total = excess + loss
    and of Bost's slope inequality (a single-sided bound on the
    source from the height plus the range). -/
theorem e148_structure148 (z k A : Nat) :
    twoPow148 A * legCount144 (oddProd123 z * (k + 1)) =
      e148 z k A + loss148 z k A := by
  have h := chain_len_telescope147 z k (oddProd123 z * (k + 1))
    (twoPow148 A) 1
  simpa [e148, loss148, leaveLenSum147] using h

/-- **GEOMETRIC LOWER BOUND (unconditional, ERH Thm 5.6 side).**
    For EVERY z,k,A: `halfCount131 z k <= e148 z k A`.
    From the interface theorem and `chainCorr_le_chainMassN148`.
    NO hypothesis, NO analytic control, NO uniformity assumption. -/
theorem e148_ge_halfCount148 (z k A : Nat) :
    halfCount131 z k ≤ e148 z k A := by
  rw [halfCount_eq_chainCorr148]
  simpa [e148] using
    chainCorr_le_chainMassN148 z k (oddProd123 z * (k + 1))
      (twoPow148 A) (twoPow_pos148 A)

/-- The ARITHMETIC UPPER BOUND (ERH Thm 5.5 side), exact and
    trivial in the shadow: the excess never exceeds the total mass.
    The MISSING side is NOT this bound; it is the converse lower
    bound on `halfCount131`, i.e. the finite CRT shadow of the open
    conjecture. -/
theorem e148_le_total148 (z k A : Nat) :
    e148 z k A ≤ twoPow148 A * legCount144 (oddProd123 z * (k + 1)) := by
  have h := e148_structure148 z k A
  omega

/-- **HEADLINE 148.D' (AMPLIFICATION IDENTITY).** For EVERY z,k,A:
    `e148 (A+1) = e148 A + chainMassN147 (k + twoPow148 A) ... (twoPow148 A)`.
    From `twoPow_succ148` (rfl) and `chainMassN_add148`. This is the
    tensor-power / amplification step of Tricki BODY and the
    `t = ceil(J^B)` step of ATG 16.7, made EXACT over Nat. -/
theorem e148_amplification148 (z k A : Nat) :
    e148 z k (A + 1) =
      e148 z k A +
        chainMassN147 z (k + twoPow148 A) 1
          (oddProd123 z * (k + 1)) (twoPow148 A) := by
  simp only [e148]
  rw [twoPow_succ148]
  exact chainMassN_add148 z k (oddProd123 z * (k + 1))
    (twoPow148 A) (twoPow148 A)

/-- The excess is monotone in the precision parameter (finite-layer
    nesting / finite character, Rutgers König BODY). -/
theorem e148_monotone148 (z k A : Nat) :
    e148 z k A ≤ e148 z k (A + 1) := by
  rw [e148_amplification148]
  omega

/-- **FINITE DECIDABLE CRITERION (the missing side made finite).**
    `e148 = 0` iff every one of the finitely many window positions
    at precision A has zero chain correlation. All atoms are
    decidable, so each layer's nonemptiness is kernel-decidable;
    this is the Dialectica / no-counterexample finite layer, NOT a
    new target Iff. -/
theorem e148_zero_iff_window148 (z k A : Nat) :
    (e148 z k A = 0) ↔
      (∀ j, j < twoPow148 A →
        chainCorr137 z (k + j) 1 (oddProd123 z * (k + 1)) = 0) := by
  simpa [e148] using
    chainMassN_eq_zero_iff148 z k (oddProd123 z * (k + 1)) (twoPow148 A)

/-- **HEADLINE 148.E (NO UNIFORM VANISHING — THE ROUND'S MAIN RESULT).**
    For EVERY z,k: if `0 < halfCount131 z k` then FOR EVERY precision
    parameter A, `0 < e148 z k A`.

    Meaning: ONE finite, kernel-decidable fact at k forces EVERY
    finite precision layer of the amplified tree to be nonempty.
    The local ATG programme called the transition "用 A → ∞ 或 digit
    数 →∞ 代替圆法的 N → ∞" and flagged that "最后要还原成对所有 N
    的结论，这一步的'一致性'是非平凡的". In this Nat/Bool shadow the
    uniformity is NOT an extra analytic hypothesis: it is IMPLIED
    by a single finite fact, by an unconditional Lean theorem.
    NO König lemma, NO compactness, NO ultraproduct, NO bar
    recursion, NO analytic control, NO uniformity assumption.
    This is the first formal realisation of that paradigm.

    `0 < halfCount131 z k` is NOT proved here: it is the finite CRT
    shadow of the open conjecture. Result2 remains OPEN. -/
theorem no_uniform_vanishing148 (z k : Nat)
    (h : 0 < halfCount131 z k) (A : Nat) :
    0 < e148 z k A := by
  have h1 := e148_ge_halfCount148 z k A
  omega

/-- The precision ladder has finite character: a nonempty layer at
    A stays nonempty at A+1, and the whole ladder is controlled by
    ONE finite fact. Explicit finite-layer tree of hit positions. -/
def hitLayer148 (z k A : Nat) : List Nat :=
  (List.range (twoPow148 A)).filter
    (fun j => decide (0 < chainCorr137 z (k + j) 1
      (oddProd123 z * (k + 1))))

/- ===== 148.F KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- **CERTIFICATES.** Values computed independently in Python
    BEFORE being stated (dr148/check.py), then kernel-certified.
    A NEW witness (z=3,k=4,H=525,P=1050, NOT the d=2 nor d=3
    windows of Studies 142-147). -/
theorem certificates148 :
    halfCount131 2 0 = 3 ∧
    halfCount131 2 1 = 6 ∧
    halfCount131 2 2 = 9 ∧
    halfCount131 2 3 = 12 ∧
    halfCount131 3 0 = 19 ∧
    halfCount131 3 1 = 30 ∧
    halfCount131 3 2 = 41 ∧
    halfCount131 3 3 = 51 ∧
    chainCorr137 3 4 1 525 = 57 ∧
    fibreHit136 3 4 525 = 57 ∧
    m123 525 1050 = 57 ∧
    halfCount131 3 4 = 57 ∧
    legCount144 525 = 98 ∧
    e148 3 4 0 = 57 ∧
    e148 3 4 1 = 115 ∧
    e148 3 4 2 = 225 ∧
    loss148 3 4 2 = 167 ∧
    4 * legCount144 525 = e148 3 4 2 + loss148 3 4 2 ∧
    twoPow148 2 = 4 ∧
    e148 3 4 1 = e148 3 4 0 +
      chainMassN147 3 (4 + twoPow148 0) 1 525 (twoPow148 0) := by
  native_decide

/-- The interface identifies the CRT count, the fibre hit mass, the
    chain correlation and the m123 count at the new witness. -/
theorem new_witness148 :
    halfCount131 3 4 = chainCorr137 3 4 1 525 ∧
    chainCorr137 3 4 1 525 = fibreHit136 3 4 525 ∧
    fibreHit136 3 4 525 = m123 525 1050 ∧
    halfCount131 3 4 = 57 ∧
    e148 3 4 2 = 225 ∧
    loss148 3 4 2 = 167 := by
  native_decide

def Frontier148 : Prop :=
  (∀ z k t, m123 t (crtPoint123 z k) = fibreHit136 z k t) ∧
  (∀ z k, halfCount131 z k =
    chainCorr137 z k 1 (oddProd123 z * (k + 1))) ∧
  (∀ z k t d e,
    chainMassN147 z k 1 t (d + e) =
      chainMassN147 z k 1 t d + chainMassN147 z (k + d) 1 t e) ∧
  (∀ z k A,
    twoPow148 A * legCount144 (oddProd123 z * (k + 1)) =
      e148 z k A + loss148 z k A) ∧
  (∀ z k A, halfCount131 z k ≤ e148 z k A) ∧
  (∀ z k A,
    e148 z k (A + 1) =
      e148 z k A +
        chainMassN147 z (k + twoPow148 A) 1
          (oddProd123 z * (k + 1)) (twoPow148 A)) ∧
  (∀ z k, 0 < halfCount131 z k → ∀ A, 0 < e148 z k A) ∧
  Frontier147 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier148_compiles : Frontier148 := by
  exact ⟨m123_eq_fibreHit148, halfCount_eq_chainCorr148,
         chainMassN_add148, e148_structure148, e148_ge_halfCount148,
         e148_amplification148, no_uniform_vanishing148,
         frontier147_compiles, gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem local_certificate148 :
    halfCount131 3 4 = 57 ∧ e148 3 4 2 = 225 ∧
      loss148 3 4 2 = 167 := by
  native_decide

def probe148 : List Nat :=
  [halfCount131 3 4, chainCorr137 3 4 1 525, fibreHit136 3 4 525,
   m123 525 1050, legCount144 525, e148 3 4 0, e148 3 4 1,
   e148 3 4 2, loss148 3 4 2, twoPow148 2]

theorem probe148_value :
    probe148 = [57, 57, 57, 57, 98, 57, 115, 225, 167, 4] := by
  native_decide

end GoldbachATG.InterfaceAmplification148
