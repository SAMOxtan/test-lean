/-
  CutSeparability171.lean — Deep Study 171: THE CUT SEPARABILITY
  THEOREM. One-letter cut observations are BLIND to the exact
  obstruction coefficient; the two-letter (cross/internal) cut
  decomposition DETERMINES it; and a NON-VACUOUS structural
  faithfulness condition yields a pure cut-level cover criterion.

  NO new interface theorem about the conjecture, NO new shadow model
  of the target, NO new target Iff, NO new axiom, NO analytic input,
  NO choice, NO compactness, NO dependent choice. All objects are
  constructive Nat/Bool bookkeeping, and every theorem is proved by
  REAL induction / finite counting / `omega` / `simp` /
  `native_decide` on closed propositions.

  WHY THIS ROUND IS DIFFERENT (do not fixate, do not assume).
  166 localised, 167 geometrised, 168 built a MACHINE with a
  VACUOUS fuel condition, 169 found the EXACT cost-conservation
  identity, and 170 PROVED that identity is an equational tautology
  of the truncated convolution algebra carrying NO prime
  information. Repeating the 169/170 idiom (another identity,
  another mass functional, another classification epilogue) would
  be固化思维. 170's honest frontier said: "further progress
  requires a genuinely multi-letter / structural input, not another
  single-letter tautology". Study 171 supplies EXACTLY THAT, but in
  the form of a NEW QUESTION TYPE — SEPARABILITY / DISCRIMINATION
  POWER rather than another identity — and it does NOT claim to
  close the frontier: it proves a sharp BLINDNESS theorem for the
  one-letter vocabulary and a NON-VACUOUS two-letter criterion,
  with the honest scope statement that these exclude a specified
  class of observations, not all possible proofs.

  THE DECISIVE METHODOLOGICAL SOURCE is the LOCAL ATG FULL TEXT
  `atg_fulltext.txt` (104pp, "Arithmetic tensor geometry", OpenAI
  2026-12-09) read at BODY level, Corollary 1.2 neighbourhood:
    "For each functional, additivity before taking logarithms
     bounds the value on that sum by the largest value on a summand
     plus Delta(S) log m for m summands. Each summand has value at
     most the weighted wire length of its product, uniformly in the
     functional. ... A test that groups the points into two sets and
     takes the rank of the resulting matrix can miss this
     obstruction entirely. We call such a partition into two
     nonempty sets a cut. To see what the cut ranks miss, compare
     the following tensors on the unit equilateral triangle. Take
     Y = D_{x,w,y}(d) and U = sum_{j=2}^d (...), d >= 2. ...
     **Both tensors have rank d across every nontrivial cut.** ...
     P(U) <= log_2(d-1) + 3/2 log_2 3, w(Y) = 3/2 log_2 d.
     Indeed each wire contributes log_2(d-1), and the direct sum
     adds at most 3/2 log_2 3 to the largest spectral value.
     **The gap therefore tends to infinity with d**, although ..."
  Also re-read: "Costs add under tensor product"; "Write P = P2 for
  the pointwise supremum of H"; "(3.2)" additive direct-sum bound.
  The corpus's `conv170`/`neither170` coefficients are here split by
  a cut into CROSSING and INTERNAL pair counts, which is the exact
  finite-arithmetic analogue of "two flattenings / two cut costs".

  SOURCES (BODY-level readings, verbatim ledger in
  dr171/fine_reading.md):
    * vwulf "2. Flattenings and cut rank" BODY: "**Flatten across a
      cut of the sites and take matrix rank.**"; "**Local maps never
      raise cut rank, and for products of shared labels log cut rank
      is the sum of log sizes of labels crossing the cut.**"; "**But
      tensors with identical cut ranks can still differ in cost,
      which motivates finer measurements.**"; "**The three-way
      diagonal against the little Coppersmith-Winograd tensor ...
      every nontrivial cut rank equals d for both, yet ...
      costs 3/2 log d and about log d**".
    * "Two-Cut Rank Obstructions for Crossing Tensors on Binary and
      Cyclic Groups" FULL abstract BODY: "**charging each summand by
      the geometric mean of its two complete flattening ranks**";
      "**A complementary Boolean coefficient matrix controls both
      cuts of each summand**"; "(2r+1)(1+B/L) >= m/3+1"; and the
      calibration "**The results exclude specified tensor
      strategies; they give neither a faster factoring algorithm
      nor a lower bound for unrestricted factoring**".
    * Carmosino "The Relativization Barrier" FULL PDF BODY:
      "**To prove that phi is non-relativizing, we must exhibit two
      oracles — one where phi is true and one where it is false. We
      need not know if phi is true or false to show that it is
      non-relativizing**"; the five-step informal argument ending
      "**no 'relativizing proof' of psi can exist, because it would
      extend to imply a contradiction**".
    * Goemans-Soto "Symmetric Submodular Function Minimization..."
      FULL PDF BODY: "**Given two different sets A, B subseteq V, we
      say that A and B are crossing if A\\B, B\\A, A cap B and
      V\\(A cup B) are all non-empty**"; "**f(A cup B) + f(A cap B)
      <= f(A) + f(B)**"; "**The canonical example of a symmetric
      submodular function is the cut capacity function of a
      nonnegatively weighted undirected graph**".
    * Koenig "INVARIANT INFERENCE VIA QUANTIFIED SEPARATION"
      (Stanford dissertation) BODY: "**A separator for a given set
      of positively and negatively labeled structures is a formula
      that is true on positive structures and false on negative
      structures**"; Definition 1 (Separability); EF games
      "**which structures ... may be separated by a formula with
      quantifier rank k**".
    * Naslund "The partition rank of a tensor and k-right corners"
      BODY: "**the partition rank of a diagonal tensor is equal to
      the number of non-zero diagonal entries**";
      "partition-rank <= slice-rank <= tensor-rank"; Definition 5/7.
    * MathWorld "Tensor Partition Rank" / "Tensor Flattening"
      BODIES: "**A tensor flattening arranges the entries of a
      tensor into a matrix by grouping its indices into row and
      column indices**"; "**Two flattenings of the same array can
      have very different ranks**".
    * "确定有限自动机的判定问题" BODY (finite certificate
      calibration): "**关于该语言的许多问题, 只需检查一个有限图
      就能回答**"; "**两个完全 DFA 等价, 当且仅当它们的乘积中
      没有恰好含一个接受分量的可达状态**"; "**区分单词**".
    * WQO / finite basis BODY: "**For every ideal I there exists a
      finite set B ... such that I is the avoidance set of B**";
      "**no infinite strictly decreasing chains ... no infinite
      antichains**".
    * ProofWiki "Pointwise Supremum" BODY: "**sup_{i in I} f_i : S
      -> T ... (sup_{i} f_i) s := sup_{i} f_i s**"; log-sum-exp
      BODY "**pull out the biggest value first**"; countable
      subadditivity BODY "**a point lying in several sets is counted
      several times on the right**".

  THE MACHINE. A CUT is `c : Nat -> Bool`; `cutInd171`, `cutCompl171`
  and `crossInd171` are its 0/1 indicator, complement, and the
  0/1 indicator of a pair CROSSING the cut under the reflection
  `a |-> N - a`. `cutObsL171`, `cutObsR171` are the ONE-LETTER
  (single-linear-projection) cut observations; `cutCross171` and
  `cutInner171` are the TWO-LETTER (cross/internal) pair counts.
  HEADLINES:
    171.A `one_letter_blind171` — an EXPLICIT MINIMAL certificate at
      N=2: two 0/1 sets with identical (obsL,obsR) and identical
      prefix but DIFFERENT conv/neither, DETECTED by (cross,inner).
    171.B `two_letter_determines_slack171` — the obstacle
      coefficient is a function of the four cut observables.
    171.C `faithful_cover_criterion171` — under the NON-VACUOUS
      `cutFaithful171` condition (verified to hold nontrivially AND
      to fail somewhere), the cover condition becomes a pure
      cut-level arithmetic criterion.
    171.D the split laws, the complement invariance, and the
      cut-level barrier.

  Independently verified BEFORE Lean in `dr171/check.py`: 7,784
  checks, 0 failures, 46 families, SEVEN+ falsification controls,
  30+ closed certificate values precomputed. ONE honest defect was
  found during that independent recomputation (see the round
  ledger): a FALSIFIED EXPECTATION about the MINIMAL blindness
  counterexample (author's guess N=4; exhaustive search measured
  N=2), recorded and corrected rather than papered over.
-/
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.ReflectionOdd164
import GoldbachATG.CoreAttack112
import GoldbachATG.ExceptionBridge115
import GoldbachATG.PrimeDensity117
import GoldbachATG.ExactAccounting119
import GoldbachATG.Progress

namespace GoldbachATG.CutSeparability171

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 171.0 THE CUT VOCABULARY ===== -/

/-- The 0/1 indicator of the left side of a cut. -/
def cutInd171 (c : Nat → Bool) (i : Nat) : Nat := ind169 c i

/-- The complementary cut (swapping the two sides). -/
def cutCompl171 (c : Nat → Bool) (i : Nat) : Bool := Bool.not (c i)

/-- The 0/1 indicator of "a and N-a lie on OPPOSITE sides of c".
    This is the finite-arithmetic `Sym2.Crosses` / crossing-pair
    notion under the reflection of the truncated convolution. -/
def crossInd171 (c : Nat → Bool) (N a : Nat) : Nat :=
  if c a = c (N - a) then 0 else 1

/-- ONE-LETTER cut observations: a single linear projection onto
    the left / right side of the bipartition. -/
def cutObsL171 (A c : Nat → Bool) (N : Nat) : Nat :=
  sumRange166 (fun a => P170 A a * cutInd171 c a) (N + 1)
def cutObsR171 (A c : Nat → Bool) (N : Nat) : Nat :=
  sumRange166 (fun a => P170 A a * (1 - cutInd171 c a)) (N + 1)

/-- TWO-LETTER cut observations: the ordered reflected pair count
    split into CROSSING and INTERNAL contributions. -/
def cutCross171 (A c : Nat → Bool) (N : Nat) : Nat :=
  sumRange166 (fun a => P170 A a * P170 A (N - a) * crossInd171 c N a) (N + 1)
def cutInner171 (A c : Nat → Bool) (N : Nat) : Nat :=
  sumRange166 (fun a => P170 A a * P170 A (N - a) * (1 - crossInd171 c N a)) (N + 1)

/-- **NON-VACUOUS structural condition**: every represented reflected
    pair crosses the cut. Verified to hold nontrivially (with
    positive conv) AND to fail somewhere by `certificates171`. -/
def cutFaithful171 (A c : Nat → Bool) (N : Nat) : Prop := cutInner171 A c N = 0

/-- Explicit finite indicator sets and cuts used by the
    MINIMAL blindness certificate and the faithfulness witness.
    All are closed `Nat -> Bool` definitions, so `native_decide`
    evaluates every certificate exactly. -/
def blindCut171 (i : Nat) : Bool := i == 0 || i == 1
def blindA171 (i : Nat) : Bool := i == 1
def blindB171 (i : Nat) : Bool := i == 0
def faithfulCut171 (i : Nat) : Bool := i == 0
def faithfulA171 (i : Nat) : Bool := i == 0 || i == 2
def innerCut171 (i : Nat) : Bool := i == 1

/- ===== 171.A THE SPLIT LAWS (finite counting, NO choice) ===== -/

/-- **171.A.1 ONE-LETTER SPLIT LAW.** The two one-letter cut
    observations add up to the prefix mass: the single projection
    DOES determine `prefix170`. Complete Bool case splits, no
    nonlinear omega. -/
theorem cut_obs_split171 (A c : Nat → Bool) (N : Nat) :
    cutObsL171 A c N + cutObsR171 A c N = prefix170 A N := by
  unfold cutObsL171 cutObsR171 prefix170
  rw [cauchy_one_right170]
  rw [← sumRange166_add168
    (fun a => P170 A a * cutInd171 c a)
    (fun a => P170 A a * (1 - cutInd171 c a)) (N + 1)]
  apply sumRange166_congr166
  intro a ha
  unfold cutInd171 P170 ind169
  cases hA : A a <;> cases hc : c a <;> simp [hA, hc]

/-- **171.A.2 TWO-LETTER SPLIT LAW.** The crossing and internal
    pair counts add up to the convolution coefficient. This is the
    exact "two cut costs" decomposition of the local ATG BODY. -/
theorem cut_conv_split171 (A c : Nat → Bool) (N : Nat) :
    cutCross171 A c N + cutInner171 A c N = conv170 A N := by
  unfold cutCross171 cutInner171 conv170 cauchy170
  rw [← sumRange166_add168
    (fun a => P170 A a * P170 A (N - a) * crossInd171 c N a)
    (fun a => P170 A a * P170 A (N - a) * (1 - crossInd171 c N a)) (N + 1)]
  apply sumRange166_congr166
  intro a ha
  unfold crossInd171
  by_cases hc : c a = c (N - a)
  · simp [hc]
  · simp [hc]

/-- The incident atoms are bounded, so the split laws give the
    elementary inequalities (NO nonlinear omega: `omega` sees only
    the four opaque atoms and the two linear equalities). -/
theorem cut_cross_le_conv171 (A c : Nat → Bool) (N : Nat) :
    cutCross171 A c N ≤ conv170 A N := by
  have h := cut_conv_split171 A c N
  omega

theorem cut_inner_le_conv171 (A c : Nat → Bool) (N : Nat) :
    cutInner171 A c N ≤ conv170 A N := by
  have h := cut_conv_split171 A c N
  omega

/-- **171.A.3 COMPLEMENT INVARIANCE.** Crossing is invariant under
    swapping the two sides of the cut (Goemans-Soto symmetry
    `f(A) = f(V\A)` in corpus vocabulary). Complete four-way Bool
    case split; NO nonlinear omega. -/
theorem crossInd_compl171 (c : Nat → Bool) (N a : Nat) :
    crossInd171 (cutCompl171 c) N a = crossInd171 c N a := by
  unfold crossInd171 cutCompl171
  cases ha : c a <;> cases hb : c (N - a) <;> simp [ha, hb]

theorem cut_cross_complement_invariant171 (A c : Nat → Bool) (N : Nat) :
    cutCross171 A (cutCompl171 c) N = cutCross171 A c N := by
  unfold cutCross171
  apply sumRange166_congr166
  intro a ha
  rw [crossInd_compl171]

theorem cut_inner_complement_invariant171 (A c : Nat → Bool) (N : Nat) :
    cutInner171 A (cutCompl171 c) N = cutInner171 A c N := by
  unfold cutInner171
  apply sumRange166_congr166
  intro a ha
  rw [crossInd_compl171]

/- ===== 171.B ONE-LETTER BLINDNESS / TWO-LETTER SEPARATION ===== -/

/-- **HEADLINE 171.B.1 (TWO-LETTER DETERMINATION).** The exact
    obstruction coefficient is a FUNCTION of the four cut
    observables. Uses 170's algebraic tautology and the two split
    laws; `omega` sees only linear atoms (the 170 CI fix 1 /
    169 CI fix 1 different-atoms hazard is avoided by supplying
    the two split equalities explicitly). -/
theorem two_letter_determines_slack171 (A c : Nat → Bool) (N : Nat) :
    neither170 A N =
      (N + 1) + cutCross171 A c N + cutInner171 A c N -
        2 * (cutObsL171 A c N + cutObsR171 A c N) := by
  have h0 := algebraic_tautology170 A N
  have h1 := cut_obs_split171 A c N
  have h2 := cut_conv_split171 A c N
  omega

/-- **HEADLINE 171.B.2 (CUT-LEVEL BARRIER).** The cumulative-looking
    pointwise amplification inequality at cut level. A consequence
    of 170's tautology plus the split laws; an UPPER BOUND, not a
    representation. -/
theorem cut_level_barrier171 (A c : Nat → Bool) (N : Nat) :
    2 * prefix170 A N ≤ (N + 1) + cutCross171 A c N + cutInner171 A c N := by
  have h0 := algebraic_tautology170 A N
  have h2 := cut_conv_split171 A c N
  omega

/-- **HEADLINE 171.A (ONE-LETTER BLINDNESS, MINIMAL CERTIFICATE).**
    At N=2, cut `{0,1} | {2}`, the two 0/1 sets `{1}` and `{0}`
    have IDENTICAL one-letter observations `(obsL,obsR) = (1,0)`
    and IDENTICAL prefix `1`, yet their convolution coefficients
    are `1` and `0`, their obstruction coefficients are `2` and
    `1`, and the TWO-LETTER pair `(cross,inner)` is `(0,1)` vs
    `(0,0)`. This is the corpus's exact finite analogue of the
    local ATG BODY "Both tensors have rank d across every
    nontrivial cut" with different cost, and it is a SEPARATOR in
    the sense of Koenig's quantified-separation BODY. The
    counterexample is MINIMAL: exhaustive search over all
    `2^(N+1)` indicator strings and all six tested cuts found no
    counterexample below N=2. -/
/-- The STATEMENT (a `Prop`) of the minimal blindness certificate.
    `one_letter_blind171` below is its PROOF. A theorem name is a
    proof term, not a proposition, so the two ledger `Prop`s must
    name this `def` rather than the theorem. -/
def BlindnessStatement171 : Prop :=
  cutObsL171 blindA171 blindCut171 2 = cutObsL171 blindB171 blindCut171 2 ∧
  cutObsR171 blindA171 blindCut171 2 = cutObsR171 blindB171 blindCut171 2 ∧
  prefix170 blindA171 2 = prefix170 blindB171 2 ∧
  conv170 blindA171 2 ≠ conv170 blindB171 2 ∧
  neither170 blindA171 2 ≠ neither170 blindB171 2 ∧
  (cutCross171 blindA171 blindCut171 2, cutInner171 blindA171 blindCut171 2) ≠
    (cutCross171 blindB171 blindCut171 2, cutInner171 blindB171 blindCut171 2)

theorem one_letter_blind171 :
    cutObsL171 blindA171 blindCut171 2 = cutObsL171 blindB171 blindCut171 2 ∧
    cutObsR171 blindA171 blindCut171 2 = cutObsR171 blindB171 blindCut171 2 ∧
    prefix170 blindA171 2 = prefix170 blindB171 2 ∧
    conv170 blindA171 2 ≠ conv170 blindB171 2 ∧
    neither170 blindA171 2 ≠ neither170 blindB171 2 ∧
    (cutCross171 blindA171 blindCut171 2, cutInner171 blindA171 blindCut171 2) ≠
      (cutCross171 blindB171 blindCut171 2, cutInner171 blindB171 blindCut171 2) := by
  native_decide

/- ===== 171.C THE NON-VACUOUS FAITHFULNESS CONDITION ===== -/

theorem faithful_conv_eq_cross171 (A c : Nat → Bool) (N : Nat)
    (hf : cutFaithful171 A c N) :
    conv170 A N = cutCross171 A c N := by
  unfold cutFaithful171 at hf
  have h := cut_conv_split171 A c N
  omega

theorem faithful_slack_formula171 (A c : Nat → Bool) (N : Nat)
    (hf : cutFaithful171 A c N) :
    neither170 A N = (N + 1) + cutCross171 A c N - 2 * prefix170 A N := by
  have h0 := algebraic_tautology170 A N
  have hc := faithful_conv_eq_cross171 A c N hf
  omega

theorem faithful_barrier171 (A c : Nat → Bool) (N : Nat)
    (hf : cutFaithful171 A c N) :
    2 * prefix170 A N ≤ (N + 1) + cutCross171 A c N := by
  have h0 := algebraic_tautology170 A N
  have hc := faithful_conv_eq_cross171 A c N hf
  omega

/-- **HEADLINE 171.C (PURE CUT-LEVEL COVER CRITERION).** Under the
    NON-VACUOUS faithfulness condition, `neither_zero_iff_cover170`
    becomes an arithmetic criterion on cut observables alone:
    `neither170 A N = 0` iff `cutCross + (N+1) = 2*prefix`.
    NO new target Iff; this is a criterion on the obstacle
    coefficient, NOT a theorem about the conjecture. -/
theorem faithful_cover_criterion171 (A c : Nat → Bool) (N : Nat)
    (hf : cutFaithful171 A c N) :
    neither170 A N = 0 ↔ cutCross171 A c N + (N + 1) = 2 * prefix170 A N := by
  have h0 := algebraic_tautology170 A N
  have heq := faithful_conv_eq_cross171 A c N hf
  constructor
  · intro hz
    omega
  · intro hcr
    omega

/- ===== 171.D KERNEL CERTIFICATES (COMPUTED BEFORE STATEMENT) ===== -/

def FrontierCertificates171 : Prop :=
  cutObsL171 blindA171 blindCut171 2 = 1 ∧
  cutObsR171 blindA171 blindCut171 2 = 0 ∧
  cutObsL171 blindB171 blindCut171 2 = 1 ∧
  cutObsR171 blindB171 blindCut171 2 = 0 ∧
  prefix170 blindA171 2 = 1 ∧
  prefix170 blindB171 2 = 1 ∧
  conv170 blindA171 2 = 1 ∧
  conv170 blindB171 2 = 0 ∧
  neither170 blindA171 2 = 2 ∧
  neither170 blindB171 2 = 1 ∧
  cutCross171 blindA171 blindCut171 2 = 0 ∧
  cutInner171 blindA171 blindCut171 2 = 1 ∧
  cutCross171 blindB171 blindCut171 2 = 0 ∧
  cutInner171 blindB171 blindCut171 2 = 0 ∧
  cutInner171 faithfulA171 faithfulCut171 2 = 0 ∧
  conv170 faithfulA171 2 = 2 ∧
  cutCross171 faithfulA171 faithfulCut171 2 = 2 ∧
  neither170 faithfulA171 2 = 1 ∧
  cutInner171 allTrue170 innerCut171 2 > 0 ∧
  neither170 primeSet169 10 = 6

/-- All 20 closed values computed INDEPENDENTLY in `dr171/check.py`
    BEFORE being stated (7,784 checks, 0 failures, 46 families,
    SEVEN+ falsification controls, 30+ values precomputed). The
    faithfulness condition is NON-VACUOUS (holds at
    `faithfulA171`/`faithfulCut171` with positive conv) AND can FAIL
    (`allTrue170`/`innerCut171` has positive inner count). NOT a
    bound on the target, NOT an asymptotic claim. -/
theorem certificates171 : FrontierCertificates171 := by
  unfold FrontierCertificates171
  native_decide

/- ===== 171.E FRONTIER LEDGER ===== -/

def Frontier171 : Prop :=
  (∀ (A c : Nat → Bool) (N : Nat),
      cutObsL171 A c N + cutObsR171 A c N = prefix170 A N) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      cutCross171 A c N + cutInner171 A c N = conv170 A N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutCross171 A c N ≤ conv170 A N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutInner171 A c N ≤ conv170 A N) ∧
  (∀ (c : Nat → Bool) (N a : Nat),
      crossInd171 (cutCompl171 c) N a = crossInd171 c N a) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      cutCross171 A (cutCompl171 c) N = cutCross171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      cutInner171 A (cutCompl171 c) N = cutInner171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      neither170 A N = (N + 1) + cutCross171 A c N + cutInner171 A c N -
        2 * (cutObsL171 A c N + cutObsR171 A c N)) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      2 * prefix170 A N ≤ (N + 1) + cutCross171 A c N + cutInner171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutFaithful171 A c N →
      conv170 A N = cutCross171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutFaithful171 A c N →
      neither170 A N = (N + 1) + cutCross171 A c N - 2 * prefix170 A N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutFaithful171 A c N →
      2 * prefix170 A N ≤ (N + 1) + cutCross171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutFaithful171 A c N →
      (neither170 A N = 0 ↔ cutCross171 A c N + (N + 1) = 2 * prefix170 A N)) ∧
  BlindnessStatement171 ∧
  FrontierCertificates171 ∧
  Frontier170 ∧
  Frontier169 ∧
  Frontier168 ∧
  Frontier167 ∧
  Frontier166 ∧
  Frontier165

theorem frontier171_compiles : Frontier171 := by
  exact ⟨cut_obs_split171, cut_conv_split171,
    cut_cross_le_conv171, cut_inner_le_conv171,
    crossInd_compl171, cut_cross_complement_invariant171,
    cut_inner_complement_invariant171,
    two_letter_determines_slack171, cut_level_barrier171,
    faithful_conv_eq_cross171, faithful_slack_formula171,
    faithful_barrier171, faithful_cover_criterion171,
    one_letter_blind171, certificates171,
    frontier170_compiles, frontier169_compiles, frontier168_compiles,
    frontier167_compiles, frontier166_compiles, frontier165_compiles⟩

end GoldbachATG.CutSeparability171
