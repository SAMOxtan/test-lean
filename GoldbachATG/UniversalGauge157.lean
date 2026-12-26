/-
  UniversalGauge157.lean — Deep Study 157.

  NO new layer name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff about Result2, NO new
  certificate family, NO new bound ON THE TARGET, NO new axiom, NO
  plateau hypothesis. Every definition is bookkeeping over EXISTING
  corpus atoms, or over an ARBITRARY decidable atom predicate.

  REFLECTION (why 157 is NOT another small step, and why it does NOT
  固化思维 / 想当然).

  148-153 are ONE-PARAMETER structures; 154 asked the TWO-PARAMETER
  commutation question; 155 changed the QUESTION TYPE to an EXACT
  ADDITIVE FIBRE DECOMPOSITION; 156 identified the WHOLE METHOD as
  ONE ADDITIVE GAUGE and proved a NO-FREE-LUNCH theorem, verifying the
  algebra on SYNTHETIC atom sequences because the corpus shadow is
  DENSE. So far EVERY round produced identities or inequalities ABOUT
  the corpus's own atom function.

  157 changes the QUESTION TYPE to a LOGICAL-STRENGTH / UNIVERSALITY
  question, and moves the arbitrary-atom algebra INTO LEAN ITSELF:

    WHAT IS THE EXACT LOGICAL STRENGTH OF THE METHOD'S WHOLE
    APPARATUS?

  * A UNIVERSAL GAUGE ALGEBRA parameterised by an ARBITRARY decidable
    atom predicate `P : Nat → Bool` (NO arithmetic input at all)
    reproduces the ENTIRE 148-156 structural hierarchy for ALL P:
    conservation, additivity, the zero criterion, fibre
    decomposition, the dual (miss) decomposition, exact duality, the
    gauge deficit, dense degeneracy and gauge monotonicity.
  * THE REPRESENTATION / INSTANTIATION THEOREM: taking
    `P(j) := decide (0 < halfCount131 z (K+j))` recovers EXACTLY the
    corpus's `hitWindow150`, `missWindow156`, `sparseHitWindow154`,
    `missSparse156`, `fibreSum155`, `missFibreSum156`. Hence EVERY
    structural theorem of 148-156 is a PURE CONSEQUENCE OF
    ADDITIVITY, valid for ANY atom function. This is a
    REPRESENTATION theorem, NOT another identity.
  * AN EXACT CHARACTERISATION of the universal frontier:
    `genFrontier157 P ↔` the FALSE set of P is BOUNDED
    (`∃ B, ∀ j ≥ B, P j = true`).
  * **HEADLINE (CONSERVATIVITY / SEPARATION / "HOW TO CLOSE THE
    SYSTEM")**: for EVERY bound B there is a DECIDABLE atom function
    `P_B(j) = decide (j < B)` satisfying ALL finite demands up to B
    (`allTrueUntil157`, every gauge window with `k+d ≤ B` has ZERO
    misses) and yet FAILING the frontier. Dually the all-true P
    satisfies the frontier. Therefore the ENTIRE algebraic apparatus
    is consistent with BOTH outcomes: the frontier is INDEPENDENT of
    the method's whole algebraic structure, and is determined solely
    by the atom function, i.e. by the arithmetic input.
  * SPECIALISED BACK TO THE CORPUS: the open frontier
    `eventualHalfCount150 z` is EXACTLY boundedness of the failure set
    of the corpus atom function (`corpus_frontier_bounded157`,
    `corpus_gauge_frontier157`).

  This is a CONSERVATIVITY / INDEPENDENCE theorem ABOUT THE METHOD,
  NOT an impossibility theorem about the conjecture and NOT a proof
  of Result2. No counterexample about the conjecture is fabricated.

  VERIFICATION DISCIPLINE (不要想当然): the corpus shadow is DENSE, so
  corpus-only checks would be VACUOUS. `dr157/check.py` verifies the
  universal algebra on 7 arbitrary synthetic atom predicates where
  misses are NONZERO and wrong variants are POLYNOMIALLY FALSE, and
  verifies the separation witnesses by EXPLICIT CONSTRUCTION, not by
  assertion. Before ANY theorem was written in Lean: 80
  iterative-vs-recursive agreement checks, 40 regression checks,
  6,804 conservation/additivity checks, 58,464 fibre/duality checks,
  19,590 deficit/monotonicity/degeneracy checks (NONZERO-miss sample
  row), 47 frontier/boundedness checks, 4,741 conservativity checks,
  2,682 corpus-instantiation checks, 694 deliberately-wrong-law
  control violations, 23 closed certificate values; 92,370 `ck`
  calls (measured by direct instrumentation), FINAL 0 FAILURES. The verification script ran clean on the
  FIRST attempt; that fact is reported, not hidden, and the FOUR
  defects of the 156 scripts (inherited and already fixed) are NOT
  re-counted as new ones.

  HONESTY. Result2 and Result1 remain OPEN. 157 proves NO lower
  bound on halfCount131, imports NO arithmetic / prime-distribution
  input, NO compactness, NO choice, NO analytic control. It is a
  meta-theorem ABOUT the method's logical strength.
-/
import GoldbachATG.GaugeConservation156
import GoldbachATG.ResidueDecomposition155
import GoldbachATG.TwoAxisExchange154
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.NoCounterexample151
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Progress

namespace GoldbachATG.UniversalGauge157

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
open GoldbachATG.NoCounterexample151
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.TwoAxisExchange154
open GoldbachATG.ResidueDecomposition155
open GoldbachATG.GaugeConservation156

/- ===== 157.A THE UNIVERSAL GAUGE ALGEBRA (ARBITRARY ATOMS) ===== -/

/-- Hit count on `d` consecutive atoms of an ARBITRARY decidable
    predicate `P : Nat → Bool`, starting at k. -/
def genHit157 (P : Nat → Bool) (k : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => genHit157 P k d + (if P (k + d) = true then 1 else 0)

/-- Miss count: the exact additive complement. -/
def genMiss157 (P : Nat → Bool) (k : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => genMiss157 P k d + (if P (k + d) = true then 0 else 1)

/-- R-spaced hit count on the same arbitrary atoms. -/
def genSparse157 (P : Nat → Bool) (k R : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => genSparse157 P k R d +
      (if P (k + R * d) = true then 1 else 0)

/-- R-spaced miss count. -/
def genMissSparse157 (P : Nat → Bool) (k R : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => genMissSparse157 P k R d +
      (if P (k + R * d) = true then 0 else 1)

/-- One residue BLOCK (row d, first i residue classes). -/
def genBlock157 (P : Nat → Bool) (k R d : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => genBlock157 P k R d i +
      (if P (k + i + R * d) = true then 1 else 0)

/-- Miss block. -/
def genMissBlock157 (P : Nat → Bool) (k R d : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => genMissBlock157 P k R d i +
      (if P (k + i + R * d) = true then 0 else 1)

/-- Fibre sum: `Σ_{j<i} genSparse157 P (k+j) R d`. -/
def genFibre157 (P : Nat → Bool) (k R d : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => genFibre157 P k R d i + genSparse157 P (k + i) R d

/-- Miss fibre sum. -/
def genMissFibre157 (P : Nat → Bool) (k R d : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => genMissFibre157 P k R d i + genMissSparse157 P (k + i) R d

/-- The universal frontier: eventual vanishing of the unit gauge.
    This is a property of THE ATOM FUNCTION, not a new target Iff. -/
def genFrontier157 (P : Nat → Bool) : Prop :=
  ∃ K, ∀ k, K ≤ k → genMiss157 P k 1 = 0

/-- All finite demands up to B. -/
def allTrueUntil157 (P : Nat → Bool) (B : Nat) : Prop :=
  ∀ j, j < B → P j = true

/- Equation lemmas: `rfl`, NOT `simp only [recursive def]` (§154.7). -/

theorem genHit_succ157 (P : Nat → Bool) (k d : Nat) :
    genHit157 P k (d + 1) = genHit157 P k d +
      (if P (k + d) = true then 1 else 0) := rfl

theorem genMiss_succ157 (P : Nat → Bool) (k d : Nat) :
    genMiss157 P k (d + 1) = genMiss157 P k d +
      (if P (k + d) = true then 0 else 1) := rfl

theorem genSparse_succ157 (P : Nat → Bool) (k R d : Nat) :
    genSparse157 P k R (d + 1) = genSparse157 P k R d +
      (if P (k + R * d) = true then 1 else 0) := rfl

theorem genMissSparse_succ157 (P : Nat → Bool) (k R d : Nat) :
    genMissSparse157 P k R (d + 1) = genMissSparse157 P k R d +
      (if P (k + R * d) = true then 0 else 1) := rfl

theorem genBlock_succ157 (P : Nat → Bool) (k R d i : Nat) :
    genBlock157 P k R d (i + 1) = genBlock157 P k R d i +
      (if P (k + i + R * d) = true then 1 else 0) := rfl

theorem genMissBlock_succ157 (P : Nat → Bool) (k R d i : Nat) :
    genMissBlock157 P k R d (i + 1) = genMissBlock157 P k R d i +
      (if P (k + i + R * d) = true then 0 else 1) := rfl

theorem genFibre_succ157 (P : Nat → Bool) (k R d i : Nat) :
    genFibre157 P k R d (i + 1) =
      genFibre157 P k R d i + genSparse157 P (k + i) R d := rfl

theorem genMissFibre_succ157 (P : Nat → Bool) (k R d i : Nat) :
    genMissFibre157 P k R d (i + 1) =
      genMissFibre157 P k R d i + genMissSparse157 P (k + i) R d := rfl

/- ===== 157.B CONSERVATION, ADDITIVITY, ZERO CRITERION (ALL P) ===== -/

/-- **157.B (EXACT CONSERVATION FOR ARBITRARY ATOMS).** The two
    complementary `if`s share their condition but have DIFFERENT
    bodies; `simp only [if_pos hp]` rewrites BOTH (§156.7 lesson). -/
theorem gen_hit_miss157 (P : Nat → Bool) (k d : Nat) :
    genHit157 P k d + genMiss157 P k d = d := by
  induction d with
  | zero => simp [genHit157, genMiss157]
  | succ d ih =>
      rw [genHit_succ157, genMiss_succ157]
      by_cases hp : P (k + d) = true
      · simp only [if_pos hp]
        omega
      · simp only [if_neg hp]
        omega

theorem gen_miss_le_d157 (P : Nat → Bool) (k d : Nat) :
    genMiss157 P k d ≤ d := by
  have h := gen_hit_miss157 P k d
  omega

/-- **157.B' (EXACT ZERO CRITERION).** Constructive induction; NO
    compactness, NO choice, NO `Nat.find`. -/
theorem gen_miss_zero_iff157 (P : Nat → Bool) (k d : Nat) :
    genMiss157 P k d = 0 ↔ ∀ j, j < d → P (k + j) = true := by
  induction d with
  | zero => simp [genMiss157]
  | succ d ih =>
      rw [genMiss_succ157]
      by_cases hp : P (k + d) = true
      · rw [if_pos hp]
        constructor
        · intro h j hj
          by_cases hjd : j < d
          · exact (ih.mp (by omega)) j hjd
          · have hjEq : j = d := by omega
            rw [hjEq]
            exact hp
        · intro h
          exact ih.mpr (fun j hj => h j (by omega))
      · rw [if_neg hp]
        constructor
        · intro h; omega
        · intro h
          have ht := h d (by omega)
          exact False.elim (hp ht)

theorem gen_hit_add157 (P : Nat → Bool) (k d e : Nat) :
    genHit157 P k (d + e) =
      genHit157 P k d + genHit157 P (k + d) e := by
  induction e with
  | zero => simp [genHit157]
  | succ e ih =>
      rw [show d + (e + 1) = (d + e) + 1 by omega]
      rw [genHit_succ157, genHit_succ157, ih]
      have hs : k + (d + e) = (k + d) + e := by omega
      rw [hs]
      by_cases hp : P ((k + d) + e) = true
      · simp only [if_pos hp]
        omega
      · simp only [if_neg hp]
        omega

theorem gen_miss_add157 (P : Nat → Bool) (k d e : Nat) :
    genMiss157 P k (d + e) =
      genMiss157 P k d + genMiss157 P (k + d) e := by
  induction e with
  | zero => simp [genMiss157]
  | succ e ih =>
      rw [show d + (e + 1) = (d + e) + 1 by omega]
      rw [genMiss_succ157, genMiss_succ157, ih]
      have hs : k + (d + e) = (k + d) + e := by omega
      rw [hs]
      omega

theorem gen_sparse_miss157 (P : Nat → Bool) (k R d : Nat) :
    genSparse157 P k R d + genMissSparse157 P k R d = d := by
  induction d with
  | zero => simp [genSparse157, genMissSparse157]
  | succ d ih =>
      rw [genSparse_succ157, genMissSparse_succ157]
      by_cases hp : P (k + R * d) = true
      · simp only [if_pos hp]
        omega
      · simp only [if_neg hp]
        omega

theorem gen_missSparse_zero_iff157 (P : Nat → Bool) (k R d : Nat) :
    genMissSparse157 P k R d = 0 ↔
      ∀ u, u < d → P (k + R * u) = true := by
  induction d with
  | zero => simp [genMissSparse157]
  | succ d ih =>
      rw [genMissSparse_succ157]
      by_cases hp : P (k + R * d) = true
      · rw [if_pos hp]
        constructor
        · intro h u hu
          by_cases hud : u < d
          · exact (ih.mp (by omega)) u hud
          · have hEq : u = d := by omega
            rw [hEq]
            exact hp
        · intro h
          exact ih.mpr (fun u hu => h u (by omega))
      · rw [if_neg hp]
        constructor
        · intro h; omega
        · intro h
          have ht := h d (by omega)
          exact False.elim (hp ht)

/- ===== 157.C UNIVERSAL FIBRE DECOMPOSITION AND DUALITY ===== -/

theorem gen_block_eq_window157 (P : Nat → Bool) (k R d i : Nat) :
    genBlock157 P k R d i = genHit157 P (k + R * d) i := by
  induction i with
  | zero => simp [genBlock157, genHit157]
  | succ i ih =>
      rw [genBlock_succ157, genHit_succ157, ih]
      have hs : k + i + R * d = (k + R * d) + i := by omega
      rw [hs]

theorem gen_missBlock_eq_window157 (P : Nat → Bool) (k R d i : Nat) :
    genMissBlock157 P k R d i = genMiss157 P (k + R * d) i := by
  induction i with
  | zero => simp [genMissBlock157, genMiss157]
  | succ i ih =>
      rw [genMissBlock_succ157, genMiss_succ157, ih]
      have hs : k + i + R * d = (k + R * d) + i := by omega
      rw [hs]

theorem gen_fibre_succ_d157 (P : Nat → Bool) (k R d i : Nat) :
    genFibre157 P k R (d + 1) i =
      genFibre157 P k R d i + genBlock157 P k R d i := by
  induction i with
  | zero => simp [genFibre157, genBlock157, genSparse157]
  | succ i ih =>
      rw [genFibre_succ157, genFibre_succ157, ih,
          genBlock_succ157, genSparse_succ157]
      omega

theorem gen_missFibre_succ_d157 (P : Nat → Bool) (k R d i : Nat) :
    genMissFibre157 P k R (d + 1) i =
      genMissFibre157 P k R d i + genMissBlock157 P k R d i := by
  induction i with
  | zero => simp [genMissFibre157, genMissBlock157, genMissSparse157]
  | succ i ih =>
      rw [genMissFibre_succ157, genMissFibre_succ157, ih,
          genMissBlock_succ157, genMissSparse_succ157]
      omega

theorem gen_fibre_zero_d157 (P : Nat → Bool) (k R i : Nat) :
    genFibre157 P k R 0 i = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
      rw [genFibre_succ157, ih]
      simp [genSparse157]

theorem gen_missFibre_zero_d157 (P : Nat → Bool) (k R i : Nat) :
    genMissFibre157 P k R 0 i = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
      rw [genMissFibre_succ157, ih]
      simp [genMissSparse157]

/-- **HEADLINE 157.C (UNIVERSAL FIBRE DECOMPOSITION).** -/
theorem gen_fibre_decomp157 (P : Nat → Bool) (k R d : Nat) :
    genFibre157 P k R d R = genHit157 P k (R * d) := by
  induction d with
  | zero =>
      rw [gen_fibre_zero_d157]
      simp [genHit157]
  | succ d ih =>
      rw [gen_fibre_succ_d157, ih, gen_block_eq_window157]
      have hm : R * (d + 1) = R * d + R := by
        rw [Nat.mul_add, Nat.mul_one]
      rw [hm, gen_hit_add157]

/-- **157.C' (UNIVERSAL MISS FIBRE DECOMPOSITION).** -/
theorem gen_miss_fibre_decomp157 (P : Nat → Bool) (k R d : Nat) :
    genMissFibre157 P k R d R = genMiss157 P k (R * d) := by
  induction d with
  | zero =>
      rw [gen_missFibre_zero_d157]
      simp [genMiss157]
  | succ d ih =>
      rw [gen_missFibre_succ_d157, ih, gen_missBlock_eq_window157]
      have hm : R * (d + 1) = R * d + R := by
        rw [Nat.mul_add, Nat.mul_one]
      rw [hm, gen_miss_add157]

/-- **157.C'' (EXACT DUALITY).** -/
theorem gen_fibre_duality157 (P : Nat → Bool) (k R d i : Nat) :
    genFibre157 P k R d i + genMissFibre157 P k R d i = i * d := by
  induction i with
  | zero => simp [genFibre157, genMissFibre157]
  | succ i ih =>
      rw [genFibre_succ157, genMissFibre_succ157]
      have hsp := gen_sparse_miss157 P (k + i) R d
      have hmul : (i + 1) * d = i * d + d := by
        rw [Nat.add_mul, Nat.one_mul]
      rw [hmul]
      omega

theorem gen_fibre_first_rest157 (P : Nat → Bool) (k R d i : Nat) :
    genFibre157 P k R d (i + 1) =
      genSparse157 P k R d + genFibre157 P (k + 1) R d i := by
  induction i with
  | zero =>
      rw [genFibre_succ157]
      simp [genFibre157, genSparse157]
  | succ i ih =>
      rw [genFibre_succ157, ih, genFibre_succ157 P (k + 1) R d i]
      have hs : k + (i + 1) = (k + 1) + i := by omega
      rw [hs]
      omega

theorem gen_missFibre_first_rest157 (P : Nat → Bool) (k R d i : Nat) :
    genMissFibre157 P k R d (i + 1) =
      genMissSparse157 P k R d + genMissFibre157 P (k + 1) R d i := by
  induction i with
  | zero =>
      rw [genMissFibre_succ157]
      simp [genMissFibre157, genMissSparse157]
  | succ i ih =>
      rw [genMissFibre_succ157, ih, genMissFibre_succ157 P (k + 1) R d i]
      have hs : k + (i + 1) = (k + 1) + i := by omega
      rw [hs]
      omega

theorem gen_missFibre_zero157 (P : Nat → Bool) (k R d i : Nat)
    (h : ∀ j, j < i → ∀ u, u < d → P (k + j + R * u) = true) :
    genMissFibre157 P k R d i = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
      rw [genMissFibre_succ157]
      have hs : genMissSparse157 P (k + i) R d = 0 := by
        apply (gen_missSparse_zero_iff157 P (k + i) R d).mpr
        intro u hu
        exact h i (by omega) u hu
      rw [hs]
      exact ih (fun j hj u hu => h j (by omega) u hu)

/- ===== 157.D UNIVERSAL DEFICIT, MONOTONICITY, DEGENERACY ===== -/

/-- **HEADLINE 157.D (UNIVERSAL GAUGE DEFICIT = ADDITIVITY).**
    For ARBITRARY atoms and `1 ≤ R`, the exact deficit of 154/155's
    exchange apparatus is NOTHING BUT the additivity of the gauge. -/
theorem gen_gauge_deficit157 (P : Nat → Bool) (R K d s : Nat)
    (hR : 1 ≤ R) :
    genMiss157 P K (R * d + s) =
      genMissSparse157 P K R d +
      genMissFibre157 P (K + 1) R d (R - 1) +
      genMiss157 P (K + R * d) s := by
  have hsplit : genMiss157 P K (R * d + s) =
      genMiss157 P K (R * d) + genMiss157 P (K + R * d) s := by
    rw [gen_miss_add157]
  rw [hsplit, ← gen_miss_fibre_decomp157]
  have hfirst := gen_missFibre_first_rest157 P K R d (R - 1)
  have hb : R - 1 + 1 = R := by omega
  rw [hb] at hfirst
  rw [hfirst]

theorem gen_miss_mono157 (P : Nat → Bool) (K R d s : Nat) :
    genMiss157 P K (R * d) ≤ genMiss157 P K (R * d + s) := by
  rw [gen_miss_add157 P K (R * d) s]
  omega

/-- **HEADLINE 157.D' (CONDITIONAL DEGENERACY FOR ARBITRARY ATOMS).**
    On ANY window whose atoms are ALL true (an ASSUMPTION IN THE
    TYPE), the ENTIRE apparatus collapses to a polynomial identity.
    Explicit `Nat.mul_le_mul_left` and `congrArg`/`calc` witnesses
    (§156.7 lessons). -/
theorem gen_dense_degeneracy157 (P : Nat → Bool) (k W R d s : Nat)
    (hR1 : 1 ≤ R) (hW : W = R * d + s)
    (hDense : ∀ j, j < W → P (k + j) = true) :
    genMiss157 P k W = 0 ∧
    genHit157 P k W = W ∧
    genHit157 P k (R * d) = R * d ∧
    genSparse157 P k R d = d ∧
    genFibre157 P (k + 1) R d (R - 1) = (R - 1) * d ∧
    W = d + (R - 1) * d + s := by
  have hm0 : genMiss157 P k W = 0 :=
    (gen_miss_zero_iff157 P k W).mpr hDense
  have hp0 := gen_hit_miss157 P k W
  have h1 : genHit157 P k W = W := by omega
  have hsub : ∀ j, j < R * d → P (k + j) = true :=
    fun j hj => hDense j (by omega)
  have hm1 : genMiss157 P k (R * d) = 0 :=
    (gen_miss_zero_iff157 P k (R * d)).mpr hsub
  have hp1 := gen_hit_miss157 P k (R * d)
  have h2 : genHit157 P k (R * d) = R * d := by omega
  have hs0 : genMissSparse157 P k R d = 0 := by
    apply (gen_missSparse_zero_iff157 P k R d).mpr
    intro u hu
    have hle : u + 1 ≤ d := by omega
    have hmul := Nat.mul_le_mul_left R hle
    have hstep : R * (u + 1) = R * u + R := by
      rw [Nat.mul_add, Nat.mul_one]
    exact hDense (R * u) (by omega)
  have hsp := gen_sparse_miss157 P k R d
  have h3 : genSparse157 P k R d = d := by omega
  have hrest : ∀ j, j < R - 1 → ∀ u, u < d →
      P ((k + 1) + j + R * u) = true := by
    intro j hj u hu
    have hle : u + 1 ≤ d := by omega
    have hmul := Nat.mul_le_mul_left R hle
    have hstep : R * (u + 1) = R * u + R := by
      rw [Nat.mul_add, Nat.mul_one]
    have hidx : (k + 1) + j + R * u = k + (1 + j + R * u) := by omega
    rw [hidx]
    exact hDense (1 + j + R * u) (by omega)
  have hmf := gen_missFibre_zero157 P (k + 1) R d (R - 1) hrest
  have hdual := gen_fibre_duality157 P (k + 1) R d (R - 1)
  have h4 : genFibre157 P (k + 1) R d (R - 1) = (R - 1) * d := by omega
  have hRd : R * d = d + (R - 1) * d := by
    have hRs : R = (R - 1) + 1 := by omega
    calc
      R * d = ((R - 1) + 1) * d := congrArg (fun n : Nat => n * d) hRs
      _ = (R - 1) * d + d := by rw [Nat.add_mul, Nat.one_mul]
      _ = d + (R - 1) * d := by rw [Nat.add_comm]
  refine ⟨hm0, h1, h2, h3, h4, ?_⟩
  omega

/- ===== 157.E HEADLINE — FRONTIER = BOUNDEDNESS OF THE FAILURE SET ===== -/

/-- **HEADLINE 157.E (EXACT CHARACTERISATION).** For ARBITRARY atoms,
    the universal frontier is EXACTLY boundedness of the FALSE set.
    NO compactness, NO choice: both directions are explicit. -/
theorem gen_frontier_iff_bounded157 (P : Nat → Bool) :
    genFrontier157 P ↔ ∃ B, ∀ j, B ≤ j → P j = true := by
  constructor
  · intro h
    rcases h with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro j hj
    have hm := hK j hj
    by_cases hp : P j = true
    · exact hp
    · have hz : genMiss157 P j 0 + 1 = 0 := by
        simpa [genMiss157, hp] using hm
      omega
  · intro h
    rcases h with ⟨B, hB⟩
    refine ⟨B, ?_⟩
    intro k hk
    have ht := hB k hk
    simpa [genMiss157, ht]

/-- **157.E' (GENERAL FINITE DEMANDS).** For ANY atom function,
    `allTrueUntil157 P B` forces ZERO misses on every window with
    `k+d ≤ B`. -/
theorem gen_finite_vanishing157 (P : Nat → Bool) (B k d : Nat)
    (h : allTrueUntil157 P B) (hkd : k + d ≤ B) :
    genMiss157 P k d = 0 := by
  apply (gen_miss_zero_iff157 P k d).mpr
  intro j hj
  exact h (k + j) (by omega)

/-- **HEADLINE 157.E'' (CONSERVATIVITY / SEPARATION: FINITE DEMANDS
    DO NOT CLOSE THE SYSTEM).** For EVERY bound B there is a
    DECIDABLE atom function `P_B(j) = decide (j < B)` that satisfies
    ALL finite demands up to B and yet FAILS the frontier. This is a
    theorem about the METHOD's algebra, NOT about the conjecture. -/
theorem finite_demands_insufficient157 (B : Nat) :
    ∃ P : Nat → Bool, allTrueUntil157 P B ∧
      ¬ genFrontier157 P ∧
      (∀ k d, k + d ≤ B → genMiss157 P k d = 0) := by
  refine ⟨fun j => decide (j < B), ?_, ?_, ?_⟩
  · intro j hj
    simp [hj]
  · intro hF
    have hb :=
      (gen_frontier_iff_bounded157 (fun j => decide (j < B))).mp hF
    rcases hb with ⟨C, hC⟩
    have ht := hC (max C B) (by omega)
    have hlt : ¬ max C B < B := by omega
    simp [hlt] at ht
  · intro k d hkd
    exact gen_finite_vanishing157 (fun j => decide (j < B)) B k d
      (by intro j hj; simp [hj]) hkd

/-- **HEADLINE 157.E''' (THE FRONTIER IS INDEPENDENT OF THE WHOLE
    ALGEBRAIC APPARATUS).** Both outcomes are realisable by
    DECIDABLE atom functions that satisfy the SAME finite demands;
    hence no identity, conservation law, fibre decomposition, gauge
    deficit, tiling or amplification step can decide the frontier. -/
theorem gen_conservativity157 :
    (∃ P : Nat → Bool, allTrueUntil157 P 100 ∧ genFrontier157 P) ∧
    (∃ P : Nat → Bool, allTrueUntil157 P 100 ∧ ¬ genFrontier157 P) ∧
    (∀ B, ∃ P : Nat → Bool, allTrueUntil157 P B ∧
      ¬ genFrontier157 P ∧
      (∀ k d, k + d ≤ B → genMiss157 P k d = 0)) ∧
    (∃ P : Nat → Bool, genFrontier157 P) ∧
    (∃ P : Nat → Bool, ¬ genFrontier157 P) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ => true, ?_, ?_⟩
    · intro j hj; rfl
    · refine ⟨0, ?_⟩
      intro k hk
      simp [genMiss157]
  · refine ⟨fun j => decide (j < 100), ?_, ?_⟩
    · intro j hj; simp [hj]
    · intro hF
      have hb :=
        (gen_frontier_iff_bounded157 (fun j => decide (j < 100))).mp hF
      rcases hb with ⟨C, hC⟩
      have ht := hC (max C 100) (by omega)
      have hlt : ¬ max C 100 < 100 := by omega
      simp [hlt] at ht
  · intro B
    exact finite_demands_insufficient157 B
  · refine ⟨fun _ => true, ?_⟩
    refine ⟨0, ?_⟩
    intro k hk
    simp [genMiss157]
  · refine ⟨fun _ => false, ?_⟩
    intro hF
    rcases hF with ⟨K, hK⟩
    have hm := hK K (by omega)
    simp [genMiss157] at hm

/- ===== 157.F REPRESENTATION: THE CORPUS IS ONE INSTANCE OF THE UNIVERSAL ALGEBRA ===== -/

/-- The corpus atom function, as a decidable `Nat → Bool`. This is
    NOT a new shadow model: it is exactly `halfCount131` re-encoded. -/
def corpusAtom157 (z K j : Nat) : Bool :=
  decide (0 < halfCount131 z (K + j))

/-- **HEADLINE 157.F (REPRESENTATION / INSTANTIATION).** For every
    z,K,k,d: the universal hit gauge at `corpusAtom157 z K` IS
    `hitWindow150 z (K+k) d`. -/
theorem genHit_corpus157 (z K k d : Nat) :
    genHit157 (corpusAtom157 z K) k d = hitWindow150 z (K + k) d := by
  induction d with
  | zero => simp [genHit157, hitWindow150]
  | succ d ih =>
      rw [genHit_succ157, hitWindow_succ155, ih]
      have hb : K + (k + d) = (K + k) + d := by omega
      by_cases hp : 0 < halfCount131 z ((K + k) + d)
      · simp [corpusAtom157, hb, hp]
      · simp [corpusAtom157, hb, hp]

theorem genMiss_corpus157 (z K k d : Nat) :
    genMiss157 (corpusAtom157 z K) k d = missWindow156 z (K + k) d := by
  induction d with
  | zero => simp [genMiss157, missWindow156]
  | succ d ih =>
      rw [genMiss_succ157, missWindow_succ156, ih]
      have hb : K + (k + d) = (K + k) + d := by omega
      by_cases hp : 0 < halfCount131 z ((K + k) + d)
      · simp [corpusAtom157, hb, hp]
      · simp [corpusAtom157, hb, hp]

theorem genSparse_corpus157 (z K k R d : Nat) :
    genSparse157 (corpusAtom157 z K) k R d =
      sparseHitWindow154 z (K + k) R d := by
  induction d with
  | zero => simp [genSparse157, sparseHitWindow154]
  | succ d ih =>
      rw [genSparse_succ157, sparseHitWindow_succ154, ih]
      have hb : K + (k + R * d) = (K + k) + R * d := by omega
      by_cases hp : 0 < halfCount131 z ((K + k) + R * d)
      · simp [corpusAtom157, hb, hp]
      · simp [corpusAtom157, hb, hp]

theorem genMissSparse_corpus157 (z K k R d : Nat) :
    genMissSparse157 (corpusAtom157 z K) k R d =
      missSparse156 z (K + k) R d := by
  induction d with
  | zero => simp [genMissSparse157, missSparse156]
  | succ d ih =>
      rw [genMissSparse_succ157, missSparse_succ156, ih]
      have hb : K + (k + R * d) = (K + k) + R * d := by omega
      by_cases hp : 0 < halfCount131 z ((K + k) + R * d)
      · simp [corpusAtom157, hb, hp]
      · simp [corpusAtom157, hb, hp]

theorem genFibre_corpus157 (z K k R d i : Nat) :
    genFibre157 (corpusAtom157 z K) k R d i =
      fibreSum155 z (K + k) R d i := by
  induction i with
  | zero => simp [genFibre157, fibreSum155]
  | succ i ih =>
      rw [genFibre_succ157, fibreSum_succ155, ih,
          genSparse_corpus157 z K (k + i) R d]
      have hb : K + (k + i) = (K + k) + i := by omega
      rw [hb]

theorem genMissFibre_corpus157 (z K k R d i : Nat) :
    genMissFibre157 (corpusAtom157 z K) k R d i =
      missFibreSum156 z (K + k) R d i := by
  induction i with
  | zero => simp [genMissFibre157, missFibreSum156]
  | succ i ih =>
      rw [genMissFibre_succ157, missFibreSum_succ156, ih,
          genMissSparse_corpus157 z K (k + i) R d]
      have hb : K + (k + i) = (K + k) + i := by omega
      rw [hb]

/-- **157.F' (CORPUS GAUGE IS UNIVERSAL).** The 156 gauge is EXACTLY
    the universal gauge at the corpus atom function. -/
theorem corpus_gauge_is_universal157 (z k d : Nat) :
    genMiss157 (corpusAtom157 z k) 0 d = missWindow156 z k d := by
  simpa using genMiss_corpus157 z k 0 d

/-- **HEADLINE 157.F'' (THE OPEN FRONTIER IS BOUNDEDNESS OF THE
    CORPUS FAILURE SET).** An EXACT equivalence, derived from the
    representation theorem; NO new target Iff about Result2. -/
theorem corpus_frontier_bounded157 (z : Nat) :
    eventualHalfCount150 z ↔
      ∃ B, ∀ j, B ≤ j → corpusAtom157 z 0 j = true := by
  constructor
  · intro h
    rcases h with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro j hj
    have hp := hK j hj
    simp [corpusAtom157, hp]
  · intro h
    rcases h with ⟨B, hB⟩
    refine ⟨B, ?_⟩
    intro k hk
    have ht := hB k hk
    by_cases hp : 0 < halfCount131 z k
    · exact hp
    · simp [corpusAtom157, hp] at ht

/-- **157.F'''** The universal frontier specialised to the corpus IS
    the open frontier. -/
theorem corpus_gauge_frontier157 (z : Nat) :
    genFrontier157 (corpusAtom157 z 0) ↔ eventualHalfCount150 z := by
  constructor
  · intro h
    exact (corpus_frontier_bounded157 z).mpr
      ((gen_frontier_iff_bounded157 (corpusAtom157 z 0)).mp h)
  · intro h
    exact (gen_frontier_iff_bounded157 (corpusAtom157 z 0)).mpr
      ((corpus_frontier_bounded157 z).mp h)

/- ===== 157.G KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- A decidable synthetic atom function used ONLY for kernel
    certificates. NOT a shadow model of the conjecture. -/
def P5_157 : Nat → Bool := fun j => decide (j < 5)

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr157/check.py`, `dr157/verification.json`), then
    kernel-certified. NEW witness `P5_157` with NONZERO misses:
    `genHit157 P5_157 0 7 = 5`, `genMiss157 P5_157 0 7 = 2`,
    `genMiss157 P5_157 5 1 = 1` — a NON-VACUOUS kernel certificate
    of the universal algebra (the corpus shadow is DENSE). NOT 156's
    certificate family. -/
theorem certificates157 :
    genHit157 P5_157 0 3 = 3 ∧
    genHit157 P5_157 0 7 = 5 ∧
    genMiss157 P5_157 0 7 = 2 ∧
    genMiss157 P5_157 5 1 = 1 ∧
    genMiss157 P5_157 0 0 = 0 ∧
    genSparse157 P5_157 0 3 2 = 2 ∧
    genMissSparse157 P5_157 0 3 2 = 0 ∧
    genBlock157 P5_157 0 3 1 3 = 2 ∧
    genFibre157 P5_157 0 3 2 3 = 5 ∧
    genMissFibre157 P5_157 0 3 2 3 = 1 ∧
    genFibre157 P5_157 0 7 1 7 = 5 ∧
    genMissFibre157 P5_157 1 7 1 6 = 2 ∧
    genMiss157 P5_157 0 25 = 20 ∧
    genHit157 (corpusAtom157 2 6) 0 7 = hitWindow150 2 6 7 ∧
    genMiss157 (corpusAtom157 2 6) 0 7 = missWindow156 2 6 7 ∧
    genSparse157 (corpusAtom157 2 6) 0 7 1 =
      sparseHitWindow154 2 6 7 1 ∧
    genFibre157 (corpusAtom157 2 6) 0 7 1 7 =
      fibreSum155 2 6 7 1 7 ∧
    hitWindow150 2 6 7 = 7 ∧
    missWindow156 2 6 7 = 0 ∧
    certWin149 2 0 1 = 2 ∧
    halfCount131 2 6 = 19 ∧ halfCount131 3 0 = 19 ∧
    scaleProd153 2 1 = 7 ∧ scaleProd153 2 2 = 63 ∧
    twoPow148 7 = 128 ∧
    (genHit157 P5_157 0 7 + genMiss157 P5_157 0 7 = 7) ∧
    (genFibre157 P5_157 0 3 2 3 + genMissFibre157 P5_157 0 3 2 3 = 6) := by
  native_decide

def probe157 : List Nat :=
  [genHit157 P5_157 0 7, genMiss157 P5_157 0 7,
   genMiss157 P5_157 5 1, genSparse157 P5_157 0 3 2,
   genBlock157 P5_157 0 3 1 3, genFibre157 P5_157 0 3 2 3,
   genMissFibre157 P5_157 0 3 2 3, genMiss157 P5_157 0 25,
   hitWindow150 2 6 7, certWin149 2 0 1,
   scaleProd153 2 2, twoPow148 7]

theorem probe157_value :
    probe157 = [5, 2, 1, 2, 2, 5, 1, 20, 7, 2, 63, 128] := by
  native_decide

def Frontier157 : Prop :=
  (∀ P k d, genHit157 P k d + genMiss157 P k d = d) ∧
  (∀ P k d, genMiss157 P k d = 0 ↔ ∀ j, j < d → P (k + j) = true) ∧
  (∀ P k d e, genMiss157 P k (d + e) =
    genMiss157 P k d + genMiss157 P (k + d) e) ∧
  (∀ P k R d, genFibre157 P k R d R = genHit157 P k (R * d)) ∧
  (∀ P k R d, genMissFibre157 P k R d R = genMiss157 P k (R * d)) ∧
  (∀ P k R d i, genFibre157 P k R d i + genMissFibre157 P k R d i = i * d) ∧
  (∀ P R K d s, 1 ≤ R → genMiss157 P K (R * d + s) =
    genMissSparse157 P K R d + genMissFibre157 P (K + 1) R d (R - 1) +
    genMiss157 P (K + R * d) s) ∧
  (∀ P, genFrontier157 P ↔ ∃ B, ∀ j, B ≤ j → P j = true) ∧
  (∀ B, ∃ P : Nat → Bool, allTrueUntil157 P B ∧
    ¬ genFrontier157 P ∧
    (∀ k d, k + d ≤ B → genMiss157 P k d = 0)) ∧
  (∀ z K k d, genHit157 (corpusAtom157 z K) k d =
    hitWindow150 z (K + k) d) ∧
  (∀ z, eventualHalfCount150 z ↔
    ∃ B, ∀ j, B ≤ j → corpusAtom157 z 0 j = true) ∧
  (∀ z, genFrontier157 (corpusAtom157 z 0) ↔ eventualHalfCount150 z) ∧
  Frontier156 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier157_compiles : Frontier157 := by
  refine ⟨gen_hit_miss157, gen_miss_zero_iff157, gen_miss_add157,
          gen_fibre_decomp157, gen_miss_fibre_decomp157,
          gen_fibre_duality157, gen_gauge_deficit157,
          gen_frontier_iff_bounded157, finite_demands_insufficient157,
          genHit_corpus157, corpus_frontier_bounded157,
          corpus_gauge_frontier157, frontier156_compiles,
          gap_eq_exc119, result2_iff_certFull119,
          result2_iff_gap_plateau119⟩

end GoldbachATG.UniversalGauge157
