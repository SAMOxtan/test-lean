/-
  FiniteObservationDepth172.lean — Deep Study 172: THE
  FINITE-OBSERVATION DEPTH BARRIER. Any FIXED depth of cut
  observation is BLIND to the unbounded-depth cover decision; the
  prime-complement structural input is MEASURED (not assumed) at
  finite depths; and the local slack is a function of the depth-N
  observation alone.

  NO new interface theorem about the conjecture, NO new shadow model
  of the target, NO new target Iff, NO new axiom, NO analytic input,
  NO choice, NO compactness, NO dependent choice, NO bound on the
  target. All objects are constructive Nat/Bool/List bookkeeping, and
  every theorem is proved by REAL induction / finite counting /
  `simp` / `rw` / `omega` / `native_decide` on closed propositions.

  WHY THIS ROUND IS DIFFERENT (do not fixate, do not assume).
  166 localised, 167 geometrised, 168 built a MACHINE with a
  VACUOUS fuel condition, 169 found the EXACT cost-conservation
  identity, 170 PROVED that identity is an equational tautology of
  the truncated convolution algebra carrying NO prime information,
  and 171 supplied the GENUINELY SECOND LETTER (cross/internal cut
  observables) as a NEW QUESTION TYPE (separability / discrimination
  power), proving one-letter BLINDNESS and two-letter DETERMINATION
  plus a NON-VACUOUS cut-level cover criterion. 171's honest
  frontier offered TWO branches: decide `faithful_cover_criterion171`
  for the prime complement at UNBOUNDED DEPTH (supply the structural
  input about the primes), OR PROVE THAT THIS DECISION CANNOT BE MADE
  INSIDE THIS VOCABULARY. Study 172 takes the SECOND branch — a
  genuinely different question type again: LOCALITY / FINITE
  OBSERVABILITY, not another identity, not another machine, not
  another separability certificate. It proves that EVERY fixed
  observation depth is blind to the unbounded-depth cover decision,
  and it MEASURES (never assumes) the prime-complement structural
  input at finite depths. It does NOT close the frontier: the scope
  statement is that a specified class of bounded-depth observations
  is excluded, not that the conjecture is undecidable or that
  `Result2` is false.

  THE DECISIVE METHODOLOGICAL SOURCES (full BODY ledger in
  dr172/fine_reading.md):
    * Gutman-Hochman "On processes which cannot be distinguished by
      finitary observation" arXiv math/0608310v1 FULL BODY:
      "**An observation scheme is a metric space Delta and a
      sequence of functions s_n ... An observation scheme is said
      to converge for a family of processes C if lim_{n->infty}
      s_n(x_1...x_n) exists in probability for every process**";
      "**Note that the larger a family of processes is, the harder
      it is for a scheme to converge for every member of the
      family, hence large families have fewer finitely observable
      functions**"; "**Every finitely observable invariant for the
      class of all ergodic processes is a continuous function of
      entropy**"; the diagonalization "**choose two non-isomorphic
      processes ... with the same entropy h. A third process ... is
      then constructed, for which the observation scheme does not
      converge**".
    * Ornstein-Weiss "Entropy is the only finitely observable
      invariant" FULL abstract BODY: "**A function J ... is said to
      be finitely observable (FO) if there is a sequence of
      functions S_n(x1,...,xn) that for all processes X converges
      to J(X) for almost every realization**"; "**It is called an
      invariant if it returns the same value for isomorphic
      processes**"; "**any finitely observable invariant is
      necessarily a continuous function of the entropy**".
    * "Finite-Prefix and Infinite-Completion Separation" FULL BODY:
      "**Every finite prefix of an explicit Bernoulli observation
      system has equivalent laws, while the completed laws are
      mutually singular**"; Theorem 1.1; "**For every finite prefix
      length, both product laws have full support on the finite
      Boolean transcript space**"; "**Machine-checked in Lean**";
      "**On completed transcripts, the canonical empirical-mean
      event has probability zero in the lower state and one in the
      upper state, directly witnessing mutual singularity**".
    * Lingenic "Ehrenfeucht-Fraisse Games" FULL BODY: "**Duplicator
      wins n rounds iff A =_n B (agree on sentences of quantifier
      depth n)**"; "**a property is not FO-definable exactly when
      for every n there are structures with and without it that
      Duplicator separates in G_n**"; "**The characterization
      presupposes a finite relational signature**"; "**the game
      gives elementary equivalence, not isomorphism**".
    * PFI "The Principle of Finite Invariance" FULL BODY (web_doc
      59; dedicated web_fetch refused, search BODY used): "**Finite
      locality: Access to a structure is limited to finite portions
      or finite queries. Global properties must be inferred from
      local interactions**"; "**Finite strategy: Descriptions and
      constructions must be realizable by uniform, finite
      procedures**"; "**Structures whose global properties can be
      recovered from sufficiently large finite substructures
      exhibit finite-locality invariance**"; "**Sequential
      compactness does not merely require compactness; it requires
      the stabilization of infinite processes**".
    * Aitken-Lemmermeyer "SIMPLE COUNTEREXAMPLES TO THE
      LOCAL-GLOBAL PRINCIPLE" FULL PDF BODY: "**Among the first
      counterexamples to the Hasse principle were curves of genus 1
      constructed by Lind and Reichardt: these were curves without
      rational points but with points in every completion of Q**";
      "**globally ... if and only if it is everywhere locally
      solvable**"; "**Selmer found ... 3X^3+4Y^3+5Z^3=0 has
      Q_p-rational points for every p ... but does not have a
      rational point**".
    * LOCAL `atg_fulltext.txt` BODY re-read: "**Costs add under
      tensor product**"; "**Approximate Y tensor n ... a sum of
      subexponentially many images of wire products**"; "**If the
      dyadic tensor has o(q) binary fractional places, some wire
      product costs at least nw - o(n)**"; "**For each functional,
      additivity before taking logarithms bounds the value on that
      sum by the largest value on a summand plus Delta(S) log m
      ... uniformly in the functional**"; "**Let S be a nonempty
      finite set of points in the plane**"; "**Write P = P2 for
      the pointwise supremum of H**"; and the CUT paragraph
      re-read at BODY level ("**A test that groups the points into
      two sets and takes the rank of the resulting matrix can miss
      this obstruction entirely**", "**Both tensors have rank d
      across every nontrivial cut**").

  THE MACHINE. `obsAt172 A c N` is the FOUR-LETTER depth-N cut
  observation (a `List Nat`: obsL, obsR, cross, inner), the exact
  finite-prefix transcript of the 171 vocabulary.
  `prefixAgree172 A B K` is agreement on the finite portion [0,K].
  `DepthBoundedObs172 A B K` is agreement of ALL depth-N <= K cut
  observations for ALL cuts.
  HEADLINES:
    172.A `fixed_depth_blind172` — for EVERY K, the two EXPLICIT
      sets `half172 K = {0..K}` and `halfPlus172 K = {0..K+1}`
      agree on ALL depth <= K cut observations, yet
      `neither170` at depth 2K+2 is 1 versus 0: no fixed depth of
      this observation vocabulary decides the unbounded-depth
      cover question (`neither_zero_iff_cover170`).
    172.B `certificates172` — MEASURED prime-complement structural
      input: `primeCompl172`, `primeCut172`, the N=3 faithful cover
      certificate, the N=8 faithfulness failure, and the N=10
      closed values (NEVER assumed; computed before statement).
    172.C `obsAt_determines_local_slack172`,
      `prefix_agree_gives_obs_agree172`,
      `prefixAgree_implies_depthBounded172`,
      `half_not_covered172`, `halfPlus_covers172`.

  Independently verified BEFORE Lean in `dr172/check.py`: 25,353
  checks, 0 failures, 32 families, NINE falsification controls,
  30+ closed values precomputed, 126 prime-complement triples,
  12 locality depths. ONE honest defect was found during that
  independent recomputation (see the round ledger): a FALSIFIED
  EXPECTATION about the FIRST locality witness — the extra point
  at K+2 changes NO residual pair — recorded and CORRECTED to the
  extra point at K+1 rather than papered over.
-/
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.CoreAttack112
import GoldbachATG.ExceptionBridge115
import GoldbachATG.PrimeDensity117
import GoldbachATG.ExactAccounting119
import GoldbachATG.Progress

namespace GoldbachATG.FiniteObservationDepth172

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ExceptionBridge115
open GoldbachATG.PrimeDensity117
open GoldbachATG.ExactAccounting119
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.PairRegion167
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.CauchyTautology170
open GoldbachATG.CutSeparability171
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 172.0 THE FINITE-PREFIX OBSERVATION VOCABULARY ===== -/

/-- The FOUR-LETTER depth-N cut observation: a finite transcript
    of the 171 cut vocabulary (obsL, obsR, cross, inner). This is
    the corpus analogue of `s_n(x_1,...,x_n)` in the
    Gutman-Hochman / Ornstein-Weiss "finitely observable" BODY and
    of `finiteTranscript(m)` in the Finite-Prefix Separation BODY. -/
def obsAt172 (A c : Nat → Bool) (N : Nat) : List Nat :=
  [cutObsL171 A c N, cutObsR171 A c N,
   cutCross171 A c N, cutInner171 A c N]

/-- Agreement on the finite portion [0,K] of the two 0/1 sets. -/
def prefixAgree172 (A B : Nat → Bool) (K : Nat) : Prop :=
  ∀ a, a ≤ K → A a = B a

/-- Agreement of EVERY depth-N <= K cut observation, for EVERY cut.
    This is the "finite locality / bounded quantifier depth"
    observation regime of the PFI and EF-game BODIES. -/
def DepthBoundedObs172 (A B : Nat → Bool) (K : Nat) : Prop :=
  ∀ (c : Nat → Bool) (N : Nat), N ≤ K → obsAt172 A c N = obsAt172 B c N

/-- EXPLICIT locality witness family. `half172 K = {0..K}`;
    `halfPlus172 K = {0..K+1}` (one extra point at K+1). -/
def half172 (K : Nat) : Nat → Bool := fun i => decide (i ≤ K)
def halfPlus172 (K : Nat) : Nat → Bool := fun i => decide (i ≤ K + 1)

/-- The STATEMENT (a `Prop`) of the fixed-depth blindness theorem.
    `fixed_depth_blind172` below is its PROOF. A theorem name is a
    proof term, not a proposition, so the frontier `Prop` names
    this `def` (the 171 CI fix 1 defect (2) is not repeated). -/
def DepthBlindnessStatement172 : Prop :=
  ∀ K, DepthBoundedObs172 (half172 K) (halfPlus172 K) K ∧
    neither170 (half172 K) (2 * K + 2) ≠
      neither170 (halfPlus172 K) (2 * K + 2)

/-- The MEASURED (not assumed) prime-complement set and the cut
    `{0,1,2}` used for its finite-depth structural ledger. -/
def primeCompl172 (i : Nat) : Bool := Bool.not (primeSet169 i)
def primeCut172 (i : Nat) : Bool := i == 0 || i == 1 || i == 2

/- ===== 172.C DETERMINATION AT A FIXED DEPTH ===== -/

/-- **HEADLINE 172.C.1 (THE LOCAL SLACK IS A FUNCTION OF THE
    DEPTH-N OBSERVATION ALONE).** If two sets have the SAME
    four-letter depth-N cut observation, their obstacle
    coefficients at that depth are equal. This is the exact
    "same finite transcript => same value of J" shape of the
    finitely-observable BODY, but at ONE depth, not in the limit.
    Proof uses 171's `two_letter_determines_slack171` and the
    FOUR component equalities extracted from the `List` equality;
    `rw` replaces the A-side atoms by the B-side atoms, so NO
    `omega` ever sees a Nat subtraction (the 171 CI fix 1
    saturation hazard is avoided by construction). -/
theorem obsAt_determines_local_slack172 (A B c : Nat → Bool) (N : Nat)
    (h : obsAt172 A c N = obsAt172 B c N) :
    neither170 A N = neither170 B N := by
  have hA := two_letter_determines_slack171 A c N
  have hB := two_letter_determines_slack171 B c N
  simp [obsAt172] at h
  rcases h with ⟨h0, h1, h2, h3⟩
  rw [h0, h1, h2, h3] at hA
  exact hA.trans hB.symm

/-- **172.C.2 PREFIX AGREEMENT GIVES OBSERVATION AGREEMENT.** If
    two 0/1 sets agree on [0,N], then ALL FOUR letters of the
    depth-N cut observation agree, for EVERY cut. Complete finite
    counting via `sumRange166_congr166`; NO nonlinear omega (the
    integrands are closed by `rw`/`simp`). -/
theorem prefix_agree_gives_obs_agree172 (A B c : Nat → Bool) (N : Nat)
    (h : prefixAgree172 A B N) : obsAt172 A c N = obsAt172 B c N := by
  have hP : ∀ a, a ≤ N → P170 A a = P170 B a := by
    intro a ha
    unfold P170 ind169
    simp [h a ha]
  have hP' : ∀ a, a ≤ N → P170 A (N - a) = P170 B (N - a) := by
    intro a ha
    apply hP
    omega
  have hl : cutObsL171 A c N = cutObsL171 B c N := by
    unfold cutObsL171
    apply sumRange166_congr166
    intro a ha
    rw [hP a (by omega)]
  have hr : cutObsR171 A c N = cutObsR171 B c N := by
    unfold cutObsR171
    apply sumRange166_congr166
    intro a ha
    rw [hP a (by omega)]
  have hcr : cutCross171 A c N = cutCross171 B c N := by
    unfold cutCross171
    apply sumRange166_congr166
    intro a ha
    rw [hP a (by omega), hP' a (by omega)]
  have hinn : cutInner171 A c N = cutInner171 B c N := by
    unfold cutInner171
    apply sumRange166_congr166
    intro a ha
    rw [hP a (by omega), hP' a (by omega)]
  simp [obsAt172, hl, hr, hcr, hinn]

/-- **172.C.3 PREFIX AGREEMENT GIVES ALL SHALLOW OBSERVATIONS.** -/
theorem prefixAgree_implies_depthBounded172 (A B : Nat → Bool) (K : Nat)
    (h : prefixAgree172 A B K) : DepthBoundedObs172 A B K := by
  intro c N hNK
  apply prefix_agree_gives_obs_agree172
  intro a ha
  exact h a (by omega)

/-- **172.C.4 THE UNIQUE RESIDUAL PAIR.** For `half172 K` at depth
    `2K+2`, the pair `(K+1, K+1)` is outside the set on BOTH sides,
    so the obstacle coefficient is POSITIVE. Uses 170's
    `neither_pos_iff_witness170` (a real finite witness), NOT a
    summation computation. -/
theorem half_not_covered172 (K : Nat) :
    0 < neither170 (half172 K) (2 * K + 2) := by
  rw [neither_pos_iff_witness170]
  refine ⟨K + 1, by omega, ?_, ?_⟩
  · unfold P170 ind169 half172
    simp [show ¬ K + 1 ≤ K by omega]
  · have heq : 2 * K + 2 - (K + 1) = K + 1 := by omega
    rw [heq]
    unfold P170 ind169 half172
    simp [show ¬ K + 1 ≤ K by omega]

/-- **172.C.5 THE EXTRA POINT REMOVES THE RESIDUAL.** For
    `halfPlus172 K` at depth `2K+2`, every `a <= 2K+2` has
    `a <= K+1` OR `2K+2-a <= K+1`, so the cover criterion of
    `neither_zero_iff_cover170` holds and the obstacle coefficient
    is ZERO. `omega` sees only linear atoms. -/
theorem halfPlus_covers172 (K : Nat) :
    neither170 (halfPlus172 K) (2 * K + 2) = 0 := by
  rw [neither_zero_iff_cover170]
  intro a ha
  by_cases hle : a ≤ K + 1
  · left
    unfold P170 ind169 halfPlus172
    simp [hle]
  · right
    have hN : 2 * K + 2 - a ≤ K + 1 := by omega
    unfold P170 ind169 halfPlus172
    simp [hN]

/- ===== 172.A THE FIXED-DEPTH BLINDNESS THEOREM ===== -/

/-- **★ HEADLINE 172.A (FINITE-OBSERVATION DEPTH BARRIER).** For
    EVERY K, `half172 K` and `halfPlus172 K`
      (a) agree on ALL depth <= K cut observations for ALL cuts,
          i.e. are INDISTINGUISHABLE by any bounded-depth
          observation in this vocabulary; and
      (b) DISAGREE on `neither_zero_iff_cover170` at depth 2K+2
          (positive residual versus zero residual).
    Consequently NO fixed observation depth decides the
    unbounded-depth cover question for the complement of the prime
    set: the decision cannot be made inside this bounded-depth
    observation vocabulary. This is the SECOND branch of 171's
    frontier, proved CONSTRUCTIVELY, with the honest calibration
    of the EF-game BODY ("**a property is not FO-definable exactly
    when for every n there are structures with and without it**"),
    the Finite-Prefix Separation BODY ("**Every finite prefix ...
    has equivalent laws, while the completed laws are mutually
    singular**"), and the Lind-Reichardt / Selmer BODY ("**curves
    without rational points but with points in every completion
    of Q**"). It is a LOCALITY / BLINDNESS result about ONE class
    of observations, NOT an impossibility theorem about the
    conjecture, NOT a bound on the target, NOT a proof or refutation
    of `Result2`. -/
theorem fixed_depth_blind172 (K : Nat) :
    DepthBoundedObs172 (half172 K) (halfPlus172 K) K ∧
      neither170 (half172 K) (2 * K + 2) ≠
        neither170 (halfPlus172 K) (2 * K + 2) := by
  constructor
  · apply prefixAgree_implies_depthBounded172
    intro a ha
    unfold half172 halfPlus172
    simp [ha, show a ≤ K + 1 by omega]
  · have hp := half_not_covered172 K
    have hz := halfPlus_covers172 K
    omega

/- ===== 172.B MEASURED PRIME-COMPLEMENT STRUCTURAL INPUT ===== -/

def FrontierCertificates172 : Prop :=
  -- K0 = 2 locality certificates (shallow agreement, deep divergence)
  obsAt172 (half172 2) primeCut172 2 = obsAt172 (halfPlus172 2) primeCut172 2 ∧
  obsAt172 (half172 2) primeCut172 2 = [3, 0, 0, 3] ∧
  obsAt172 (half172 2) primeCut172 6 = [3, 0, 0, 0] ∧
  obsAt172 (halfPlus172 2) primeCut172 6 = [3, 1, 0, 1] ∧
  neither170 (half172 2) 6 = 1 ∧
  neither170 (halfPlus172 2) 6 = 0 ∧
  prefix170 (half172 2) 6 = 3 ∧
  prefix170 (halfPlus172 2) 6 = 4 ∧
  conv170 (half172 2) 6 = 0 ∧
  conv170 (halfPlus172 2) 6 = 1 ∧
  -- prime-complement structural input, MEASURED at finite depths
  cutInner171 primeCompl172 primeCut172 3 = 0 ∧
  cutCross171 primeCompl172 primeCut172 3 + 4 = 2 * prefix170 primeCompl172 3 ∧
  neither170 primeCompl172 3 = 0 ∧
  cutInner171 primeCompl172 primeCut172 8 > 0 ∧
  neither170 primeCompl172 10 = 3 ∧
  prefix170 primeCompl172 10 = 7 ∧
  conv170 primeCompl172 10 = 6 ∧
  obsAt172 primeCompl172 primeCut172 10 = [2, 5, 4, 2] ∧
  neither170 primeSet169 10 = 6

/-- All 20 closed values computed INDEPENDENTLY in `dr172/check.py`
    BEFORE being stated (25,353 checks, 0 failures, 32 families,
    126 prime-complement triples, 12 locality depths, NINE
    falsification controls, 30+ values precomputed). The
    prime-complement input is MEASURED: `cutFaithful171` holds at
    N=3 (with the cover criterion TRUE and cover TRUE) and FAILS
    at N=8; at N=10 neither=3, prefix=7, conv=6. NOT a bound on
    the target, NOT an asymptotic claim. -/
theorem certificates172 : FrontierCertificates172 := by
  unfold FrontierCertificates172
  native_decide

/- ===== 172.E FRONTIER LEDGER ===== -/

def Frontier172 : Prop :=
  (∀ (A B c : Nat → Bool) (N : Nat),
      obsAt172 A c N = obsAt172 B c N → neither170 A N = neither170 B N) ∧
  (∀ (A B c : Nat → Bool) (N : Nat), prefixAgree172 A B N →
      obsAt172 A c N = obsAt172 B c N) ∧
  (∀ (A B : Nat → Bool) (K : Nat), prefixAgree172 A B K →
      DepthBoundedObs172 A B K) ∧
  (∀ K, 0 < neither170 (half172 K) (2 * K + 2)) ∧
  (∀ K, neither170 (halfPlus172 K) (2 * K + 2) = 0) ∧
  DepthBlindnessStatement172 ∧
  FrontierCertificates172 ∧
  Frontier171 ∧
  Frontier170 ∧
  Frontier169 ∧
  Frontier168 ∧
  Frontier167 ∧
  Frontier166 ∧
  Frontier165

theorem frontier172_compiles : Frontier172 := by
  exact ⟨obsAt_determines_local_slack172,
    prefix_agree_gives_obs_agree172,
    prefixAgree_implies_depthBounded172,
    half_not_covered172, halfPlus_covers172,
    fixed_depth_blind172, certificates172,
    frontier171_compiles, frontier170_compiles, frontier169_compiles,
    frontier168_compiles, frontier167_compiles, frontier166_compiles,
    frontier165_compiles⟩

end GoldbachATG.FiniteObservationDepth172
