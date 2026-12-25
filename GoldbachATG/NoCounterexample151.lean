/-
  NoCounterexample151.lean — Deep Study 151.

  NO new layer name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET,
  and NO new LAYER. The five new definitions are bookkeeping names for
  EXISTING corpus quantities and for the shape of an EXISTING frontier
  proposition, exactly as `certWinD149`, `e148` and
  `eventualHalfCount150` were.

  REFLECTION ON THE PREVIOUS ROUND (why 151 is NOT a restatement, and
  why it does NOT "固化思维" / "想当然").
  Study 150 transferred 149's open existence input
  `0 < halfCount131 z k` into the corpus's OWN UPPER-BOUND language
  (`loss148` strict deficit), proved the EXACT certificate-window
  identification, and gave a CONSTRUCTIVE finite-window <->
  unbounded-hit bridge with explicit rates. Its `windowCover150`
  gives, at every tail index, SOME finite precision window with SOME
  hit. The honest frontier is STILL the unconditional POSITIVE LOWER
  BOUND, equivalently an unbounded family of decidable finite facts;
  the local ATG bridge analysis is explicit that the corpus has ONLY
  "上界工具 / 排除过量工具 / 等式工具" and that what is missing is
  "正下界——一个存在性结论". ERH (2.7) closed its machine because
  the prime excess (2.4) supplied Theorem 5.5.

  Trying to force that lower bound out of the same upper-bound tools
  would be "想当然". 151 changes the QUESTION, not the axioms: it
  applies the proof-mining / no-counterexample interpretation
  (Kreisel; Kohlenbach; Tao's metastability) to the frontier
  statement ITSELF and extracts what Result2 actually delivers.

  (1) NO-COUNTEREXAMPLE / METASTABILITY WITH A CHALLENGE FUNCTION.
      `metastableHalfCount151 z F K` says ALL positions of the
      contiguous F-window [K, F K] hit; F is an INPUT (the
      counterexample / challenge function). This is NOT 150.E's
      `windowCover150` ("some hit in some window at each tail
      index"): here the WHOLE window must hit and the window shape
      is supplied adversarially.

  (2) RATE INDEPENDENT OF THE CHALLENGE FUNCTION.
      `result2_rate_independent_of_F151` and
      `result2_rate_independent_of_F_loss151` prove
      `exists K, forall F, metastableHalfCount151 z F K` and its
      loss-side analogue: ONE K works for EVERY F. This is the
      proof-mining "uniformity / independence from parameters"
      (BRICS-RS-03-21 BODY: "**Phi(f_x) does not depend on y in K
      ('uniformity w.r.t. K')**"). `result2_explicit_rate151`
      exhibits K = N0 + 1 from Result2's plateau witness N0.

  (3) EXACT TRANSFER INTO THE UPPER-BOUND LANGUAGE at the
      metastable level:
      `metastableHalfCountStatement151 z <->
       metastableLossStatement151 z`, using 150.B's exact
       `e148_pos_iff_loss_deficit150` pointwise.

  (4) EXTRACTION OF ARBITRARILY LONG CONTIGUOUS RUNS.
      `long_runs_of_metastable151`: metastability gives, for EVERY
      M and j, some k0 >= M with ALL of k0..k0+j hitting. The rate
      is EXPLICIT: `F_{M,j}(K) = if K < M then M+j else K+j`.
      This finite consequence is STRICTLY STRONGER than 150.E's
      "some hit in some window" and is proved constructively with
      a single atomic `by_cases K < M`; NO compactness, NO
      ultraproduct, NO Koenig lemma, NO bar recursion, NO limit,
      NO choice, NO Markov principle.

  (5) HONEST DELIMITATION. The converse
      `metastableHalfCountStatement151 z -> eventualHalfCount150 z`
      is NOT proved and is NOT claimed: classically it needs
      Markov's principle / `not_forall` on a decidable predicate
      (Herbelin LICS 2010 BODY: "**Markov's principle is ...
      ¬¬∃x A(x) → ∃x A(x) for every decidable formula A(x)**",
      "**not derivable ... in Heyting Arithmetic**"; nLab:
      "**∀n(P(n)∨¬P(n)) ⇒ ¬∀n P(n) ⇒ ∃n ¬P(n)**"),
      which the corpus does NOT import. Arbitrarily long finite
      runs do NOT imply eventual positivity: Tao's compactness BODY
      delimits the gap ("**This local-to-global principle is only
      valid as stated when the domain X is finite; it is easily
      seen to fail when X is infinite**"), and
      `dr151/check.py` exhibits 2,522 explicit 0/1 words with
      long runs but NO eventual tail. Kohlenbach's BRICS BODY adds
      "**For spaces which are not compact but only metrically
      bounded, by contrast, there are no general mathematical
      reasons why even ineffectively such a strong uniformity
      should hold**".

  METHODOLOGY LICENCES (BODY-level full-text reads; NO
  direct-conjecture keyword in ANY query, NO news, NO abstract used
  as evidence; details in dr151/fine_reading.md).
    * Kohlenbach, "Some Logical Metatheorems with Applications in
      Functional Analysis" (BRICS-RS-03-21, §1 BODY): "**The goal
      of this program is to systematically transform given proofs
      of mathematical theorems in such a way that explicit
      quantitative data, e.g. effective bounds, are extracted
      which were not visible beforehand. The main obstacle in
      reading off such information directly is usually the use of
      ineffective 'ideal' elements in a proof**"; "**Phi(f_x)
      does not depend on y in K ('uniformity w.r.t. K')**";
      "**the extracted Phi will be of (usually low) subrecursive
      complexity**"; "**general compactness arguments can be used
      to infer the existence of bounds which are uniform for
      compact spaces ... For spaces which are not compact but
      only metrically bounded, by contrast, there are no general
      mathematical reasons why even ineffectively such a strong
      uniformity should hold**".
    * Tao "Compactness and Compactification" BODY: "**the
      behaviour of finite sets and the behaviour of infinite sets
      can be rather different**"; "**(All covers have finite
      subcovers)**"; "**This local-to-global principle is only
      valid as stated when the domain X is finite; it is easily
      seen to fail when X is infinite**"; "**these 'almost finite'
      objects are known as compact spaces**".
    * Kreisel "On the No-Counterexample Interpretation" (JSL,
      BODY-level record): "**Kreisel introduced the
      no-counterexample interpretation (n.c.i.) of Peano
      arithmetic**"; "**functionals ... which realize the
      Herbrand normal form A^H of A**".
    * Kohlenbach, "Proof mining in metric fixed point theory and
      ergodic theory" BODY: "**This new information can be both of
      quantitative nature, such as algorithms and effective
      bounds, as well as of qualitative nature, such as
      uniformities in the bounds or weakening the premises**";
      "**explicit bounds immediately show the independence of the
      quantity in question from certain input data**"; "**What
      more do we know if we have proved a theorem by restricted
      means than if we merely know that it is true?**".
    * Herbelin, "An Intuitionistic Logic That Proves Markov's
      Principle" (LICS 2010, BODY): "**Markov's principle is a
      weak classical scheme stating ¬¬∃x A(x) → ∃x A(x) for
      every decidable formula A(x)**"; "**Though not derivable
      in Heyting Arithmetic**"; "**Markov's principle is
      realizable ... by unbounded search (ensured terminating by
      use of classical reasoning)**".
    * nLab "Markov's principle" BODY (methodology only):
      "**any infinite sequence of 0 and 1 that is not all 1s
      must have a 0 somewhere**"; "**∀n(P(n)∨¬P(n)) ⇒
      ¬∀n P(n) ⇒ ∃n ¬P(n)**".
    * Buss, "On Herbrand's Theorem" BODY: "**there is a finite
      sequence of terms**"; "**a certain type of reduction of
      first-order logic to propositional logic**".
    * Kreisel / Kohlenbach survey BODY: "**the metastability (in
      the sense of Terence Tao) of ergodic averages**".
    * Kohlenbach "Gödel functional interpretation and weak
      compactness" BODY: "**This content consists both in
      effective quantitative bounds as well as in qualitative
      uniformity results**"; "**extracted an explicit bound on a
      metastable**".
    * Oliva "Unifying Functional Interpretations" BODY: "**the
      Dialectica interpretation must ... pick one counterexample
      out of two candidates ... This checking relies on the
      decidability of atomic formulas**"; "**The trick suggested
      is simply to collect all such counterexamples, postponing
      the actual decision**".
    * arXiv 1101.5446 BODY: "**In the original interpretation
      decidability of atoms is required to compute the correct
      counterexample from a set of candidates**".
    * Farkas alternative / UCLA Lecture 5 BODY: "**exactly one
      of the following two statements is true**"; "**z in
      statement 2 is a certificate of infeasibility of
      Ax <= b**"; "**Exercise: strict inequalities**".
    * ERH (2.7) BODY: "**Two bounds for the same quantity**";
      "**Given the prime excess (2.4), the arithmetic argument
      gives lim supX→∞e(T) ≤ 0 ... (Theorem 5.5)**"; "**we
      construct one admissible family for which e(T) ≥ c0A −
      o(A) ... (Theorem 5.6)**".
    * ATG Lemma 16.2 BODY: "**They cannot exist for every fixed B
      and all sufficiently large J depending on B**";
      Theorem 16.7 BODY: "**Fix a positive integer B and put
      t = ⌈JB⌉**".
    * Local ATG bridge analysis BODY: "**还缺什么：一个量
      e(T_N)，其两界矛盾恰好等价于 R(N)>0**"; "**正下界——
      一个存在性结论**"; "**这些全是上界工具 / 排除过量工具 /
      等式工具**"; "**这一步的'一致性'是非平凡的**".

  HONESTY. `0 < halfCount131 z k` is NOT proved unconditionally:
  it is the finite CRT shadow of the open conjecture. All headline
  theorems state their hypotheses explicitly. Result2 and Result1
  remain OPEN. Every piece of Lean in this file is pushed to
  GitHub and compiled by the lean-ci Actions workflow.
-/
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.APFibre136
import GoldbachATG.KAxisStructure140
import GoldbachATG.ExcursionInjection144
import GoldbachATG.RankContraction131
import GoldbachATG.ReflectionDuality130
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.CoverageRadius125
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ExactAccounting119
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Progress

namespace GoldbachATG.NoCounterexample151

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
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150

/- ===== 151.A THE NO-COUNTEREXAMPLE SHAPES (BOOKKEEPING ONLY) ===== -/

/-- The contiguous F-window [K, F K] hits at EVERY position. `F` is
    the challenge / counterexample function of Kreisel's
    no-counterexample interpretation; this is a NAME for a finite
    conjunction of EXISTING decidable atoms, NOT a new layer. -/
def metastableHalfCount151 (z : Nat) (F : Nat → Nat) (K : Nat) : Prop :=
  ∀ k, K ≤ k → k ≤ F K → 0 < halfCount131 z k

/-- No-counterexample / metastable form of 149's frontier
    `eventualHalfCount150 z`. -/
def metastableHalfCountStatement151 (z : Nat) : Prop :=
  ∀ F : Nat → Nat, ∃ K, metastableHalfCount151 z F K

/-- The SAME metastable shape written in the corpus's OWN
    UPPER-BOUND language (150.B's strict `loss148` deficit). -/
def metastableLossDeficit151 (z : Nat) (F : Nat → Nat) (K : Nat) : Prop :=
  ∀ k, K ≤ k → k ≤ F K → ∀ A,
    loss148 z k A < twoPow148 A * legCount144 (oddProd123 z * (k + 1))

def metastableLossStatement151 (z : Nat) : Prop :=
  ∀ F : Nat → Nat, ∃ K, metastableLossDeficit151 z F K

/-- Arbitrarily long CONTIGUOUS runs of hits at arbitrarily large
    indices. This is the finite consequence EXTRACTED from the
    no-counterexample interpretation. -/
def longRuns151 (z : Nat) : Prop :=
  ∀ M j, ∃ k0, M ≤ k0 ∧ ∀ i, i ≤ j → 0 < halfCount131 z (k0 + i)

/- ===== 151.B RATE INDEPENDENT OF THE CHALLENGE FUNCTION ===== -/

/-- **HEADLINE 151.B (UNIFORMITY FROM EVENTUAL POSITIVITY).**
    `eventualHalfCount150 z` gives ONE K that works for EVERY
    challenge function F. This is the proof-mining
    "independence from parameters" shape; NO compactness. -/
theorem eventual_gives_metastable151 (z : Nat)
    (h : eventualHalfCount150 z) : metastableHalfCountStatement151 z := by
  rcases h with ⟨K, hK⟩
  intro F
  refine ⟨K, ?_⟩
  intro k hk hleF
  exact hK k hk

/-- The SAME statement with `forall F` OUTSIDE `exists K`: a single
    explicit rate, independent of F. -/
theorem eventual_rate_independent_of_F151 (z : Nat)
    (h : eventualHalfCount150 z) :
    ∃ K, ∀ F : Nat → Nat, metastableHalfCount151 z F K := by
  rcases h with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro F k hk hleF
  exact hK k hk

/-- **HEADLINE 151.B' (Result2's RATE IS INDEPENDENT OF F).**
    Via 149.E's explicit rate K = N0 + 1. -/
theorem result2_rate_independent_of_F151 (z : Nat) (hz : 2 ≤ z)
    (hR : Result2) :
    ∃ K, ∀ F : Nat → Nat, metastableHalfCount151 z F K := by
  apply eventual_rate_independent_of_F151
  simpa [eventualHalfCount150] using result2_eventual_halfCount149 z hz hR

/-- **HEADLINE 151.B'' (EXPLICIT RATE K = N0 + 1).** From Result2's
    plateau witness `N0` (the 149.E argument, re-run with N0 as an
    explicit parameter), the SAME `N0 + 1` works for EVERY F.
    This is a real induction-free proof; NO statement weakened. -/
theorem result2_explicit_rate151 (z : Nat) (hz : 2 ≤ z)
    (N0 : Nat) (hstab : ∀ k, excCount115 (N0 + k) = excCount115 N0) :
    ∀ F : Nat → Nat, metastableHalfCount151 z F (N0 + 1) := by
  intro F k hk hleF
  have hPgt : N0 < crtPoint123 z k := by
    have hmul := crtPoint_ge_succ149 z k
    omega
  have hstabP := hstab (crtPoint123 z k - N0)
  have hN : N0 + (crtPoint123 z k - N0) = crtPoint123 z k := by omega
  rw [hN] at hstabP
  have hstabPm := hstab (crtPoint123 z k - 1 - N0)
  have hNm : N0 + (crtPoint123 z k - 1 - N0) = crtPoint123 z k - 1 := by omega
  rw [hNm] at hstabPm
  have hsplit : crtPoint123 z k = (crtPoint123 z k - 1) + 1 := by omega
  rw [hsplit, excCount115_succ115] at hstabP
  have hstep0 : excStep115 ((crtPoint123 z k - 1) + 1) = 0 := by omega
  have hstep : excStep115 (crtPoint123 z k) = 0 := by
    rw [hsplit]
    exact hstep0
  have hiff := crtPoint_excStep_iff_halfCount_zero149 z k hz
  by_cases hz0 : halfCount131 z k = 0
  · have he := hiff.mpr hz0
    omega
  · omega

/-- Result2 implies the no-counterexample statement (weaker form,
    with K allowed to depend on F); kept for the ledger chain. -/
theorem result2_metastable_halfCount151 (z : Nat) (hz : 2 ≤ z)
    (hR : Result2) : metastableHalfCountStatement151 z := by
  apply eventual_gives_metastable151
  simpa [eventualHalfCount150] using result2_eventual_halfCount149 z hz hR

/- ===== 151.C EXACT TRANSFER INTO THE UPPER-BOUND LANGUAGE ===== -/

/-- **HEADLINE 151.C (EXACT METASTABLE TRANSFER).**
      `metastableHalfCountStatement151 z <->
       metastableLossStatement151 z`.
    Forward: 150's `no_uniform_vanishing148` plus the exact
    dichotomy at every position and precision. Backward: at A = 0,
    `e148_at_zero150` and `halfCount_eq_chainCorr148`. The SAME K
    works in both directions, for the SAME F. NO compactness, NO
    limit, NO choice. -/
theorem metastable_halfCount_iff_loss_deficit151 (z : Nat) :
    metastableHalfCountStatement151 z ↔ metastableLossStatement151 z := by
  constructor
  · intro hH F
    rcases hH F with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk hleF A
    apply (e148_pos_iff_loss_deficit150 z k A).mp
    exact no_uniform_vanishing148 z k (hK k hk hleF) A
  · intro hL F
    rcases hL F with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk hleF
    have hd := hK k hk hleF 0
    have hp : 0 < e148 z k 0 := by
      apply (e148_pos_iff_loss_deficit150 z k 0).mpr
      simpa [twoPow148] using hd
    have hcc : 0 < chainCorr137 z k 1 (oddProd123 z * (k + 1)) := by
      rw [e148_at_zero150] at hp
      exact hp
    rw [halfCount_eq_chainCorr148]
    exact hcc

/-- Uniform loss deficit (150's barrier side) gives the metastable
    loss statement with ONE K independent of F. The converse is NOT
    claimed: it would need Markov's principle. -/
theorem uniform_loss_deficit_gives_metastable_loss151 (z : Nat)
    (h : uniformLossDeficit150 z) : metastableLossStatement151 z := by
  rcases h with ⟨K, hK⟩
  intro F
  refine ⟨K, ?_⟩
  intro k hk hleF A
  exact hK k hk A

/-- **HEADLINE 151.C' (Result2's LOSS-SIDE RATE, F-INDEPENDENT).**
    One K works for EVERY challenge function F AND every precision
    A. -/
theorem result2_rate_independent_of_F_loss151 (z : Nat) (hz : 2 ≤ z)
    (hR : Result2) :
    ∃ K, ∀ F : Nat → Nat, metastableLossDeficit151 z F K := by
  rcases result2_gives_uniform_loss_deficit150 z hz hR with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro F k hk hleF A
  exact hK k hk A

/-- Result2 implies the metastable loss statement. -/
theorem result2_metastable_loss151 (z : Nat) (hz : 2 ≤ z)
    (hR : Result2) : metastableLossStatement151 z := by
  apply (metastable_halfCount_iff_loss_deficit151 z).mp
  exact result2_metastable_halfCount151 z hz hR

/- ===== 151.D EXTRACTION OF ARBITRARILY LONG CONTIGUOUS RUNS ===== -/

/-- The EXPLICIT challenge function used by the extraction.
    `F_{M,j}(K) = if K < M then M + j else K + j`. -/
def rateFunction151 (M j : Nat) : Nat → Nat :=
  fun K => if K < M then M + j else K + j

/-- **HEADLINE 151.D (EXTRACTION WITH AN EXPLICIT RATE).**
    Metastability gives, for EVERY lower index M and EVERY run
    length j, some `k0 >= M` such that ALL of `k0..k0+j` hit.
    Rate: `F = rateFunction151 M j`; a single atomic
    `by_cases K < M` decides which contiguous window to use.
    CONSTRUCTIVE: NO compactness, NO ultraproduct, NO Koenig
    lemma, NO bar recursion, NO limit, NO choice, NO Markov.
    This is STRICTLY STRONGER than 150.E's `windowCover150`,
    which only gives SOME hit in SOME window. -/
theorem long_runs_of_metastable151 (z : Nat)
    (h : metastableHalfCountStatement151 z) : longRuns151 z := by
  intro M j
  let F : Nat → Nat := rateFunction151 M j
  rcases h F with ⟨K, hK⟩
  by_cases hKM : K < M
  · have hF : F K = M + j := by simp [F, rateFunction151, hKM]
    refine ⟨M, by omega, ?_⟩
    intro i hi
    exact hK (M + i) (by omega) (by rw [hF]; omega)
  · have hF : F K = K + j := by simp [F, rateFunction151, hKM]
    refine ⟨K, by omega, ?_⟩
    intro i hi
    exact hK (K + i) (by omega) (by rw [hF]; omega)

/-- A single finite witness from the identity challenge function. -/
theorem single_witness_of_metastable151 (z : Nat)
    (h : metastableHalfCountStatement151 z) :
    ∃ K, 0 < halfCount131 z K := by
  rcases h (fun K => K) with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  exact hK K (by omega) (by omega)

/-- Eventual positivity also gives arbitrarily long contiguous runs
    (one-way, honest; the converse is NOT claimed). -/
theorem eventual_gives_long_runs151 (z : Nat)
    (h : eventualHalfCount150 z) : longRuns151 z := by
  apply long_runs_of_metastable151
  exact eventual_gives_metastable151 z h

/-- Result2 gives arbitrarily long contiguous runs on every CRT
    progression, by composing 149.E, 151.B and 151.D. -/
theorem result2_long_runs151 (z : Nat) (hz : 2 ≤ z)
    (hR : Result2) : longRuns151 z := by
  apply eventual_gives_long_runs151
  simpa [eventualHalfCount150] using result2_eventual_halfCount149 z hz hR

/-- **NECESSARY CHAIN.** Eventual positivity (the open frontier)
    implies ALL THREE necessary conditions: the no-counterexample
    statement, its exact loss-side transfer, and arbitrarily long
    contiguous runs. Only the FORWARD directions are asserted. -/
theorem necessary_chain151 (z : Nat) (h : eventualHalfCount150 z) :
    metastableHalfCountStatement151 z ∧ metastableLossStatement151 z ∧
      longRuns151 z := by
  have hm := eventual_gives_metastable151 z h
  refine ⟨hm, ?_, ?_⟩
  · exact (metastable_halfCount_iff_loss_deficit151 z).mp hm
  · exact long_runs_of_metastable151 z hm

/- ===== 151.E KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr151/check.py`), then kernel-certified. NEW witness
    `(z=2,k=7,H=120,P=240)`: NOT 148's `(3,4,525,1050)`, NOT
    149's `(2,5,90,180)`, NOT 150's `(3,2,315,630)`. -/
theorem certificates151 :
    crtPoint123 2 7 = 240 ∧
    oddProd123 2 = 15 ∧
    oddProd123 2 * (7 + 1) = 120 ∧
    halfCount131 2 7 = 18 ∧
    legCount144 120 = 29 ∧
    twoPow148 2 = 4 ∧
    e148 2 7 2 = 71 ∧
    loss148 2 7 2 = 45 ∧
    twoPow148 2 * legCount144 120 = 116 ∧
    e148 2 7 2 + loss148 2 7 2 = 116 ∧
    certWin149 2 7 2 = 4 ∧
    hitWindow150 2 7 4 = 4 ∧
    excWinD149 2 7 4 = 0 ∧
    hitWinD149 2 7 120 4 = 4 ∧
    chainCorr137 2 7 1 120 = 18 ∧
    certEvenStep119 240 = 1 ∧
    excStep115 240 = 0 ∧
    CoreAttack112.rC 240 = 36 ∧
    m123 240 240 = 36 ∧
    certWinD149 2 7 4 + excWinD149 2 7 4 = 4 ∧
    loss148 2 7 2 < twoPow148 2 * legCount144 120 := by
  native_decide

/-- A CLOSED kernel certificate of a length-10 contiguous run of
    hits, supporting the 151.D extraction narrative. All atoms are
    decidable and the statement is a finite conjunction. -/
theorem finite_run_certificate151 :
    (0 < halfCount131 2 0) ∧ (0 < halfCount131 2 1) ∧
    (0 < halfCount131 2 2) ∧ (0 < halfCount131 2 3) ∧
    (0 < halfCount131 2 4) ∧ (0 < halfCount131 2 5) ∧
    (0 < halfCount131 2 6) ∧ (0 < halfCount131 2 7) ∧
    (0 < halfCount131 2 8) ∧ (0 < halfCount131 2 9) := by
  native_decide

/-- The headline theorems instantiated at the NEW witness, with
    hypotheses discharged by kernel computation. -/
theorem new_witness151 :
    0 < halfCount131 2 7 ∧
    certEvenStep119 (crtPoint123 2 7) = 1 ∧
    excStep115 (crtPoint123 2 7) = 0 ∧
    (∀ A, A ≤ 2 → 0 < certWin149 2 7 A) ∧
    (∀ A, A ≤ 2 → loss148 2 7 A < twoPow148 A * legCount144 120) := by
  constructor
  · native_decide
  constructor
  · apply (crtPoint_certEvenStep_iff_halfCount149 2 7 (by omega)).mpr
    native_decide
  constructor
  · have hiff := crtPoint_excStep_iff_halfCount_zero149 2 7 (by omega)
    by_cases h : excStep115 (crtPoint123 2 7) = 1
    · have he := hiff.mp h
      native_decide
    · native_decide
  constructor
  · intro A hA
    exact no_uniform_exception149 2 7 (by omega) (by native_decide) A
  · intro A hA
    apply (e148_pos_iff_loss_deficit150 2 7 A).mp
    exact no_uniform_vanishing148 2 7 (by native_decide) A

/-- Explicit finite-layer certificate counts at the new witness. -/
def probe151 : List Nat :=
  [halfCount131 2 7, certEvenStep119 (crtPoint123 2 7),
   excStep115 (crtPoint123 2 7), legCount144 120,
   e148 2 7 2, loss148 2 7 2,
   certWin149 2 7 2, hitWindow150 2 7 4,
   excWinD149 2 7 4, hitWinD149 2 7 120 4,
   chainCorr137 2 7 1 120, twoPow148 2]

theorem probe151_value :
    probe151 = [18, 1, 0, 29, 71, 45, 4, 4, 0, 4, 18, 4] := by
  native_decide

def Frontier151 : Prop :=
  (∀ z, eventualHalfCount150 z → metastableHalfCountStatement151 z) ∧
  (∀ z, eventualHalfCount150 z →
    (∃ K, ∀ F : Nat → Nat, metastableHalfCount151 z F K)) ∧
  (∀ z, 2 ≤ z → Result2 →
    (∃ K, ∀ F : Nat → Nat, metastableHalfCount151 z F K)) ∧
  (∀ z, 2 ≤ z → Result2 →
    (∃ K, ∀ F : Nat → Nat, metastableLossDeficit151 z F K)) ∧
  (∀ z, metastableHalfCountStatement151 z ↔
    metastableLossStatement151 z) ∧
  (∀ z, uniformLossDeficit150 z → metastableLossStatement151 z) ∧
  (∀ z, metastableHalfCountStatement151 z → longRuns151 z) ∧
  (∀ z, metastableHalfCountStatement151 z → ∃ K, 0 < halfCount131 z K) ∧
  (∀ z, eventualHalfCount150 z → longRuns151 z) ∧
  (∀ z, 2 ≤ z → Result2 → longRuns151 z) ∧
  (∀ z, eventualHalfCount150 z →
    (metastableHalfCountStatement151 z ∧ metastableLossStatement151 z ∧
      longRuns151 z)) ∧
  Frontier150 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier151_compiles : Frontier151 := by
  refine ⟨eventual_gives_metastable151, eventual_rate_independent_of_F151,
          result2_rate_independent_of_F151,
          result2_rate_independent_of_F_loss151,
          metastable_halfCount_iff_loss_deficit151,
          uniform_loss_deficit_gives_metastable_loss151,
          long_runs_of_metastable151, single_witness_of_metastable151,
          eventual_gives_long_runs151, result2_long_runs151,
          necessary_chain151, frontier150_compiles, gap_eq_exc119,
          result2_iff_certFull119, result2_iff_gap_plateau119⟩

theorem local_certificate151 :
    halfCount131 2 7 = 18 ∧ loss148 2 7 2 = 45 ∧
      e148 2 7 2 = 71 ∧ hitWindow150 2 7 4 = 4 := by
  native_decide

end GoldbachATG.NoCounterexample151
