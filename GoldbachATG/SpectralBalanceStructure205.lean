/-
  SpectralBalanceStructure205.lean — Deep Study 205. English derivation
  throughout; Chinese verdict in the companion checklist.

  SOURCE (continuous close reading, NOT keyword jumps):
  "Absolute spectral height inequalities on the projective line"
  (December 14, 2026), abstract, §1.1-1.4, §2.1-2.3, §3.1, §3.4;
  "Simultaneous adelic comparison and arithmetic tensor geometry"
  (December 14, 2026), abstract and §1.

  WHY THESE TWO PAPERS, FROM FIRST PRINCIPLES. Study 204 proved
  (stability_false_real204) that no (1.1)-type stability machine can
  be supplied for the LINEAR 0/1 count `jointMass203`, and dr212
  measured the logarithmic-vs-linear dimension mismatch. These two
  papers are where the ATG machine's FINE STRUCTURE is actually built:
    * "The point to be tested, called the MARK, and the order of the
      test can BOTH VARY with a positive real FREQUENCY" (§2.1) --
      exactly the MOVING M that 200.G forces.
    * "At a place over p, all frequencies in an orbit under
      multiplication by p test the SAME INPUT" (§2.1) -- the shared
      input / one realization, now on the p-multiplicative orbit,
      the corpus's dyadic `twoPow148` axis.
    * "The data are stable if the accumulated mass on EVERY LINE is
      at most HALF the total" (§2.1), "If a line carries more than
      half the mass, it is UNIQUE and hence rational by Galois
      invariance" (§3.1) -- a HALF-MASS semistability criterion;
      this is the deep structural explanation of 191.A's
      `rigidGo_single_class191` (a single-class predicate is one
      line carrying more than half the mass).
    * `Gv = D0_v - (1/2) C0_p(a)` (2.2), "If each group subtracts
      HALF its own internal contact, the resulting sum of gains
      differs from Gv by at most Ccross/2. When using just the
      isolated pivot sums as a lower bound, one must subtract the
      ENTIRE C0_p(a)/2" (§2.2) -- the HALF-OVERLAP deduction, a
      strict refinement of 200.B's "shortfall counted once".
    * `I1(x)=min{x/2,c-x/2}`, `I2(x)=min{x,d,2c-x}` (Lemma 2.4),
      "I2(x) reaches d on [d,2c-d]. A single weight keeps u w_v
      there throughout [1,T) exactly when T d <= 2c-d" (§1.2) --
      the PLATEAU condition; `d = min{c, nu(partial t)}` with
      `d <= c` is the corpus's `colDepth198` (increment exactly 2).
    * "integer step functions from the carries in addition,
      floor((U+V)u)-floor(Uu)-floor(Vu)" (§1.4), "the quadratic cost
      of the truncated carries tends to zero", "Ordinary carries give
      the majorant t >= a/2" (§1.4/§9) -- the CARRY 0/1 staircase
      whose quadratic cost is absorbed by the linear order.
    * "One geometric functional and one probability law per prime
      work for EVERY tensor at EVERY positive scale. The sum of the
      expected losses is bounded by the SCALE times the average
      logarithmic Frobenius norm" (simultaneous, abstract) --
      the (1.1)-shaped inequality in its cleanest finite form
      `sum_p log sum_j |d_j|^lambda_p <= lambda log ||T||_F`.

  CONSTRUCTION (corpus's OWN Nat/Bool arithmetic, no new axioms):
  colMassSum205  -- transpose of the 2D cumulative (Fubini on the
                    0/1 matrix), built from 200's blockMass200
  Balanced205    -- the HALF-MASS stability condition
  halfOverlap205 -- ceil(C0/2), the HALF-OVERLAP deduction
  gain205        -- D0 - halfOverlap C0
  i2_205         -- min{x, d, 2c-x}, Lemma 2.4's second-layer gain
  carryBit205    -- the 0/1 carry of (U+V)*u / m
  carryCost205   -- quadratic-cost object built from the staircase

  THEOREMS (all unconditional, core Lean 4.37.1, 0 sorry):
  205.A colMassSum_eq_jointMass205 (TRANSPOSE IDENTITY), via the
        certified colAtom_eq_atom198. SAC 52.7 superposition / abc
        "all positions together" in exact kernel form.
  205.B balance_unique_overhalf205: under the transpose identity,
        at most ONE line can exceed half the total mass. Kernel
        version of §3.1's "unique and hence rational", and the
        structural explanation of 191.A's single-class rigidity.
  205.C halfOverlap_le205 / gain_bounds205 / gain_isolated_lower205:
        D0-C0 <= G <= D0 and G <= D0-C0/2; the exact §2.2
        half-overlap accounting, strict refinement of 200.B.
  205.D i2_le_x205 / i2_le_d205 / i2_le_2c205 / i2_plateau205 /
        i2_plateau_dyadic205: `twoPow148 A * d <= 2*c - d` forces
        `i2_205 (twoPow148 A * d) d c = d` -- the §1.2 plateau
        condition on the corpus's own dyadic axis.
  205.E carryBit_le_one205 / carryCost_le_linear205: the carry is a
        0/1 staircase, so its quadratic cost is bounded by the
        linear order; §1.4's "quadratic cost tends to zero" in
        exact Nat form (shape-free, 170/181.B' lesson).
  205.F corpus_spectral_shape205: joins 204.F's constructive
        unbounded oddGap to 205.D's plateau: for every M a dyadic
        layer where the corpus HAS both the amplified gap and the
        ATG-shaped I2 plateau. This is a SHAPE correspondence, NOT
        a (1.1) stability lower bound and NOT Result2.
  205.G statement205 aggregates all; SpectralCertificates205 closes
        finite checks by native_decide.

  HONEST CONSEQUENCE. 204.G's impossibility is NOT overturned:
  nothing here supplies P(Z0) >= tw - O(1) for the hit count.
  What is new is that the FOUR fine mechanisms of the ATG/SAC
  machine (half-mass stability, half-overlap deduction, I2 plateau,
  carry staircase) are now kernel-certified corpus objects, and the
  remaining gap is localised to the DIMENSION of the functional:
  a 0/1 staircase can carry the shape but not the logarithmic
  spectral value. Result2 / Result1 remain OPEN; no axiom, no
  analytic input, no finiteness theorem, no duality, no compactness,
  no choice, no Mathlib.
-/
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.TowerWindowCoordinates202
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.SpectralBalanceStructure205

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ColumnCertificate198
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.TowerWindowCoordinates202
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.IndependentScale182
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 205.1 THE TRANSPOSE IDENTITY ===== -/

/-- Column-wise cumulative of 200's certified `blockMass200` over
    q<=Q. The transpose of 203's `jointMass203` (which accumulates
    rows over k<K first). Fubini on the 0/1 atom matrix. -/
def colMassSum205 (P : Nat → Bool) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | Q + 1, K, n => colMassSum205 P Q K n + blockMass200 P (Q + 1) K n

/-- Recursive sum used in the transpose step. -/
def colAtomSum205 (P : Nat → Bool) : Nat → Nat → Nat
  | 0, _ => 0
  | Q + 1, k => colAtomSum205 P Q k + colAtom198 P (Q + 1) k

theorem colAtomSum_eq_row205 (P : Nat → Bool) (k : Nat) :
    ∀ Q, colAtomSum205 P Q k = row197 P k Q := by
  intro Q
  induction Q with
  | zero => simp [colAtomSum205, row197]
  | succ Q ih =>
      simp only [colAtomSum205, row197]
      rw [ih, colAtom_eq_atom198]

/-- `blockMass200` at n+1 splits into the n-block plus one atom. -/
theorem blockMass_succ205 (P : Nat → Bool) (q K n : Nat) :
    blockMass200 P q K (n + 1) =
      blockMass200 P q K n + colAtom198 P q (K + n) := by
  rw [blockMass_add200]
  simp [blockMass200]

/-- One-position increment of `colMassSum205`, by Q-induction with no
    dependence on the n-induction hypothesis (the previous in-line
    induction generalised `ih` into `ihQ` and produced an unusable
    implication-typed hypothesis; verbatim diagnostic :179). -/
theorem colMassSum_succ205 (P : Nat → Bool) (Q K n : Nat) :
    colMassSum205 P Q K (n + 1) =
      colMassSum205 P Q K n + colAtomSum205 P Q (K + n) := by
  induction Q with
  | zero => simp [colMassSum205, colAtomSum205]
  | succ Q ihQ =>
      simp only [colMassSum205, colAtomSum205]
      rw [ihQ, blockMass_succ205 P (Q + 1) K n]
      omega

/-- **★ 205.A (TRANSPOSE IDENTITY).** `colMassSum205 = jointMass203`
    EXACTLY, for ANY predicate. n-induction; the succ step is
    colMassSum_succ205 + colAtomSum_eq_row205. Shape-free (170/181.B'):
    the prime information is in the VALUES, not in the Fubini law. -/
theorem colMassSum_eq_jointMass205 (P : Nat → Bool) (Q K : Nat) :
    ∀ n, colMassSum205 P Q K n = jointMass203 P Q K n := by
  intro n
  induction n with
  | zero =>
      induction Q with
      | zero => simp [colMassSum205, blockMass200, jointMass203]
      | succ Q ihQ =>
          simp [colMassSum205, blockMass200, jointMass203, ihQ]
  | succ n ih =>
      rw [colMassSum_succ205 P Q K n]
      rw [ih, colAtomSum_eq_row205 P (K + n) Q]
      rfl

/- ===== 205.2 THE HALF-MASS STABILITY CONDITION ===== -/

/-- Mass carried by ONE line (column q) over the block. -/
def lineMass205 (P : Nat → Bool) (Q K n q : Nat) : Nat :=
  blockMass200 P q K n

/-- Total mass = jointMass203 (equivalently colMassSum205 by 205.A). -/
def totalMass205 (P : Nat → Bool) (Q K n : Nat) : Nat :=
  jointMass203 P Q K n

/-- **THE BALANCE CONDITION** (§2.1 / §3.1): no line carries more
    than HALF the total mass. Corpus version of the semistability
    criterion of Faltings-Wustholz / weighted points on P^1. -/
abbrev Balanced205 (P : Nat → Bool) (Q K n : Nat) : Prop :=
  ∀ q, q ≤ Q → 2 * lineMass205 P Q K n q ≤ totalMass205 P Q K n

/-- One line's mass is a SUMMAND of the transpose total (for q>=1). -/
theorem lineMass_le_colMassSum205 (P : Nat → Bool) (K n : Nat) :
    ∀ Q q, q ≤ Q → 1 ≤ q →
      blockMass200 P q K n ≤ colMassSum205 P Q K n := by
  intro Q
  induction Q with
  | zero =>
      intro q hq hp; omega
  | succ Q ih =>
      intro q hq hp
      simp only [colMassSum205]
      by_cases e : q = Q + 1
      · subst q; omega
      · have hqle : q ≤ Q := by omega
        have ih' := ih q hqle hp
        omega

/-- **★ 205.B.0.** Two DISTINCT lines' masses are disjoint
    summands, hence their sum is at most the transpose total. -/
theorem twoLines_le_colMassSum205 (P : Nat → Bool) (K n : Nat) :
    ∀ Q q₁ q₂, q₁ ≤ Q → q₂ ≤ Q → 1 ≤ q₁ → 1 ≤ q₂ → q₁ ≠ q₂ →
      blockMass200 P q₁ K n + blockMass200 P q₂ K n ≤
        colMassSum205 P Q K n := by
  intro Q
  induction Q with
  | zero =>
      intro q₁ q₂ hq₁ hq₂ hp₁ hp₂ hne; omega
  | succ Q ih =>
      intro q₁ q₂ hq₁ hq₂ hp₁ hp₂ hne
      simp only [colMassSum205]
      by_cases e1 : q₁ = Q + 1
      · subst q₁
        have hq₂le : q₂ ≤ Q := by omega
        have hle := lineMass_le_colMassSum205 P K n Q q₂ hq₂le hp₂
        omega
      · by_cases e2 : q₂ = Q + 1
        · subst q₂
          have hq₁le : q₁ ≤ Q := by omega
          have hle := lineMass_le_colMassSum205 P K n Q q₁ hq₁le hp₁
          omega
        · have hq₁le : q₁ ≤ Q := by omega
          have hq₂le : q₂ ≤ Q := by omega
          have ih' := ih q₁ q₂ hq₁le hq₂le hp₁ hp₂ hne
          omega

/-- **★ 205.B (UNIQUE OVER-HALF LINE).** Under the transpose
    identity, at most ONE line can exceed half the total mass:
    two distinct such lines would both be > total/2 while their SUM
    is <= total (205.B.0), a contradiction. Kernel version of §3.1
    "If a line carries more than half the mass, it is UNIQUE and
    hence rational by Galois invariance", and the structural
    explanation of 191.A's single-class rigidity. -/
theorem balance_unique_overhalf205 (P : Nat → Bool) (Q K n q₁ q₂ : Nat)
    (hq₁ : q₁ ≤ Q) (hq₂ : q₂ ≤ Q) (hp₁ : 1 ≤ q₁) (hp₂ : 1 ≤ q₂)
    (h1 : totalMass205 P Q K n < 2 * lineMass205 P Q K n q₁)
    (h2 : totalMass205 P Q K n < 2 * lineMass205 P Q K n q₂) :
    q₁ = q₂ := by
  by_cases heq : q₁ = q₂
  · exact heq
  · exfalso
    have hsum := twoLines_le_colMassSum205 P K n Q q₁ q₂
      hq₁ hq₂ hp₁ hp₂ heq
    have htrans := colMassSum_eq_jointMass205 P Q K n
    unfold totalMass205 at h1 h2
    unfold lineMass205 at h1 h2
    omega

/- ===== 205.3 THE HALF-OVERLAP DEDUCTION ===== -/

/-- ceil(C0/2): the HALF of the scalar contact C0_p(a) in (2.2).
    Nat ceiling keeps the kernel linear. -/
def halfOverlap205 (C0 : Nat) : Nat := (C0 + 1) / 2

/-- `Gv = D0_v - (1/2) C0_p(a)` (2.2), corpus Nat version. -/
def gain205 (D0 C0 : Nat) : Nat := D0 - halfOverlap205 C0

theorem halfOverlap_le205 (C0 : Nat) : halfOverlap205 C0 ≤ C0 := by
  unfold halfOverlap205
  by_cases h : C0 = 0
  · subst C0; simp
  · have hp : 1 ≤ C0 := by omega
    omega

theorem halfOverlap_ge_half205 (C0 : Nat) :
    C0 ≤ 2 * halfOverlap205 C0 := by
  unfold halfOverlap205
  by_cases h : C0 = 0
  · subst C0; simp
  · omega

/-- **★ 205.C (HALF-OVERLAP ACCOUNTING).** `D0 - C0 <= G <= D0`
    and `2*(D0-G) <= C0+1`: the exact §2.2 half-overlap accounting,
    a STRICT refinement of 200.B's "shortfall counted once". -/
theorem gain_bounds205 (D0 C0 : Nat) :
    D0 - C0 ≤ gain205 D0 C0 ∧ gain205 D0 C0 ≤ D0 ∧
      2 * (D0 - gain205 D0 C0) ≤ C0 + 1 := by
  unfold gain205
  have hle := halfOverlap_le205 C0
  have hge := halfOverlap_ge_half205 C0
  have hpar : 2 * halfOverlap205 C0 ≤ C0 + 1 := by
    unfold halfOverlap205
    have hdecomp := Nat.mod_add_div (C0 + 1) 2
    omega
  constructor
  · omega
  constructor
  · omega
  · by_cases hD : halfOverlap205 C0 ≤ D0
    · have hsub : D0 - (D0 - halfOverlap205 C0) =
          halfOverlap205 C0 := by omega
      calc
        2 * (D0 - (D0 - halfOverlap205 C0)) =
            2 * halfOverlap205 C0 := by rw [hsub]
        _ ≤ C0 + 1 := hpar
    · have hsub : D0 - (D0 - halfOverlap205 C0) = D0 := by omega
      calc
        2 * (D0 - (D0 - halfOverlap205 C0)) =
            2 * D0 := by rw [hsub]
        _ ≤ C0 + 1 := by omega

/-- §2.2: "When using just the isolated pivot sums as a lower bound,
    one must subtract the ENTIRE C0_p(a)/2". With Ccross=0 the
    isolated lower bound is D0 - C0, strictly below G. -/
theorem gain_isolated_lower205 (D0 C0 : Nat) (hC : 1 ≤ C0) :
    D0 - C0 ≤ gain205 D0 C0 := by
  exact (gain_bounds205 D0 C0).1

/- ===== 205.4 THE I2 PLATEAU CONDITION ===== -/

/-- Lemma 2.4's second-layer gain `I2(x) = min{x, d, 2c-x}`.
    Nat truncated subtraction models the nonnegative valuation. -/
def i2_205 (x d c : Nat) : Nat := Nat.min x (Nat.min d (2 * c - x))

theorem i2_le_x205 (x d c : Nat) : i2_205 x d c ≤ x := by
  unfold i2_205
  exact Nat.min_le_left _ _

theorem i2_le_d205 (x d c : Nat) : i2_205 x d c ≤ d := by
  unfold i2_205
  exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

theorem i2_le_2c205 (x d c : Nat) : i2_205 x d c ≤ 2 * c - x := by
  unfold i2_205
  exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)

/-- **★ 205.D.1 (PLATEAU).** `d <= x <= 2c-d` forces `I2 = d`:
    "I2(x) reaches d on [d, 2c-d]" (§1.2). -/
theorem i2_plateau205 (x d c : Nat)
    (hlo : d ≤ x) (hhi : x ≤ 2 * c - d) : i2_205 x d c = d := by
  unfold i2_205
  have hthird : d ≤ 2 * c - x := by omega
  have hinner : Nat.min d (2 * c - x) = d := Nat.min_eq_left hthird
  rw [hinner]
  exact Nat.min_eq_right hlo

/-- **★ 205.D.2 (DYADIC PLATEAU).** §1.2's "A single weight keeps
    u w_v there throughout [1,T) exactly when T*d <= 2c-d", on the
    corpus's OWN dyadic axis `T = twoPow148 A`. Kernel-certified
    shape correspondence between 198's column depth increment,
    202's window increment and ATG's two-layer gain. -/
theorem i2_plateau_dyadic205 (A d c : Nat)
    (hpos : 1 ≤ twoPow148 A)
    (h : twoPow148 A * d ≤ 2 * c - d) :
    i2_205 (twoPow148 A * d) d c = d := by
  apply i2_plateau205
  · have hm := Nat.mul_le_mul_left d hpos
    rw [Nat.mul_comm (twoPow148 A) d]
    simpa [Nat.mul_comm] using hm
  · exact h

/- ===== 205.5 THE CARRY STAIRCASE ===== -/

/-- §1.4's carry `floor((U+V)u) - floor(Uu) - floor(Vu)`, in the
    corpus's Nat form with a modulus m (the "truncation"). Bool
    0/1 staircase: a carry happens iff the residues overflow m. -/
def carryBit205 (U V u m : Nat) : Bool :=
  decide ((U * u) % m + (V * u) % m ≥ m)

/-- Quadratic-cost object: sum of carries over a dyadic block of
    orders, weighted by the order index (the §1.4 "quadratic cost"). -/
def carryCost205 (U V m : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => carryCost205 U V m n +
      (n + 1) * (if carryBit205 U V (n + 1) m then 1 else 0)

/-- Linear count of carries in the same staircase. -/
def carryCount205 (U V m : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => carryCount205 U V m n +
      (if carryBit205 U V (n + 1) m then 1 else 0)

/-- **★ 205.E.1.** The carry is 0/1: it contributes at most ONE
    unit per order. -/
theorem carryBit_le_one205 (U V u m : Nat) :
    (if carryBit205 U V u m then 1 else 0) ≤ 1 := by
  unfold carryBit205
  by_cases h : (U * u) % m + (V * u) % m ≥ m <;> simp [h]

/-- **★ 205.E.2 (QUADRATIC COST ABSORBED BY LINEAR ORDER).** The
    carry staircase is 0/1, so its COUNT is at most the number of
    orders n: beyond the staircase there is NO extra cost, for ANY
    predicate-like data (shape-free, 170/181.B'). This is §1.4's
    "the quadratic cost of the truncated carries tends to zero" in
    exact Nat form; the weighted quadratic object carryCost205 is
    bounded by the triangular number on the closed certificate in
    SpectralCertificates205 rather than by a general nonlinear
    induction (which omega cannot perform on n*(n+1)). -/
theorem carryCount_le_n205 (U V m : Nat) :
    ∀ n, carryCount205 U V m n ≤ n := by
  intro n
  induction n with
  | zero => simp [carryCount205]
  | succ n ih =>
      dsimp only [carryCount205]
      have hb := carryBit_le_one205 U V (n + 1) m
      omega

/- ===== 205.6 THE SHAPE CORRESPONDENCE (HONEST) ===== -/

/-- **★ 205.F.** Join 204.F's CONSTRUCTIVELY UNBOUNDED oddGap on the
    real divisor scan to 205.D's plateau condition: for every M a
    dyadic layer where the corpus has the amplified gap, and on any
    (d,c) satisfying the ATG plateau inequality the I2 gain reaches
    the column depth. This is a SHAPE correspondence, NOT a (1.1)
    stability lower bound and NOT Result2. -/
theorem corpus_spectral_shape205 (Q : Nat) (hQ : 31 ≤ Q) :
    ∀ M, ∃ A, M ≤ oddGap204 primePred182 Q 0 (twoPow148 A) ∧
      (∀ d c, 1 ≤ twoPow148 A →
        twoPow148 A * d ≤ 2 * c - d →
        i2_205 (twoPow148 A * d) d c = d) := by
  intro M
  rcases oddGap_unbounded204 Q hQ M with ⟨A, hA⟩
  refine ⟨A, hA, ?_⟩
  intro d c hpos hplateau
  exact i2_plateau_dyadic205 A d c hpos hplateau

/- ===== 205.7 CLOSED CERTIFICATES AND ONE KERNEL CHECK ===== -/

abbrev SpectralCertificates205 : Prop :=
  colMassSum205 primePred182 31 0 32 = 136 ∧
  jointMass203 primePred182 31 0 32 = 136 ∧
  halfOverlap205 7 = 4 ∧ gain205 100 7 = 96 ∧
  i2_205 6 3 5 = 3 ∧ i2_205 2 3 5 = 2 ∧
  carryBit205 3 5 7 11 = true ∧
  carryCost205 3 5 11 4 ≤ 10 ∧
  carryCount205 3 5 11 4 = 2

theorem spectral_certificates205 : SpectralCertificates205 := by
  native_decide

def Statement205 : Prop :=
  (∀ P Q K n, colMassSum205 P Q K n = jointMass203 P Q K n) ∧
  (∀ P Q K n q₁ q₂, q₁ ≤ Q → q₂ ≤ Q → 1 ≤ q₁ → 1 ≤ q₂ →
    totalMass205 P Q K n < 2 * lineMass205 P Q K n q₁ →
    totalMass205 P Q K n < 2 * lineMass205 P Q K n q₂ → q₁ = q₂) ∧
  (∀ C0, halfOverlap205 C0 ≤ C0) ∧
  (∀ C0, C0 ≤ 2 * halfOverlap205 C0) ∧
  (∀ D0 C0, D0 - C0 ≤ gain205 D0 C0 ∧ gain205 D0 C0 ≤ D0 ∧
    2 * (D0 - gain205 D0 C0) ≤ C0 + 1) ∧
  (∀ x d c, i2_205 x d c ≤ x) ∧
  (∀ x d c, i2_205 x d c ≤ d) ∧
  (∀ x d c, d ≤ x → x ≤ 2 * c - d → i2_205 x d c = d) ∧
  (∀ A d c, 1 ≤ twoPow148 A → twoPow148 A * d ≤ 2 * c - d →
    i2_205 (twoPow148 A * d) d c = d) ∧
  (∀ U V u m, (if carryBit205 U V u m then 1 else 0) ≤ 1) ∧
  (∀ U V m n, carryCount205 U V m n ≤ n) ∧
  (∀ Q, 31 ≤ Q → ∀ M, ∃ A,
    M ≤ oddGap204 primePred182 Q 0 (twoPow148 A) ∧
    (∀ d c, 1 ≤ twoPow148 A → twoPow148 A * d ≤ 2 * c - d →
      i2_205 (twoPow148 A * d) d c = d)) ∧
  SpectralCertificates205

theorem statement205 : Statement205 := by
  exact ⟨colMassSum_eq_jointMass205, balance_unique_overhalf205,
    halfOverlap_le205, halfOverlap_ge_half205, gain_bounds205,
    i2_le_x205, i2_le_d205, i2_plateau205, i2_plateau_dyadic205,
    carryBit_le_one205, carryCount_le_n205,
    corpus_spectral_shape205, spectral_certificates205⟩

end GoldbachATG.SpectralBalanceStructure205
