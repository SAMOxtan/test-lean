/-
  CauchyTautology170.lean — Deep Study 170: THE ALGEBRAIC TAUTOLOGY
  THEOREM. Bilinearity of the finite truncated Cauchy product, the
  generic conservation law for ARBITRARY 0/1 indicator sets, and the
  exact finite-type characterisation of the structural input.

  NO new interface theorem about the conjecture, NO new shadow model
  of the target, NO new target Iff, NO new axiom, NO analytic input,
  NO choice, NO compactness, NO dependent choice. All objects are
  constructive Nat/Bool bookkeeping, and every theorem is proved by
  REAL induction / finite counting / `omega` / `native_decide` on
  closed propositions.

  WHY THIS ROUND IS DIFFERENT (do not fixate, do not assume).
  168 built a machine with a VACUOUS fuel condition; 169 found the
  EXACT cost-conservation identity and QUANTIFIED the amplification
  barrier. Repeating the 169 idiom would be固化思维. Study 170 asks
  the structurally different question: WHAT IS THE INFORMATION
  CONTENT OF THE 169 IDENTITY ITSELF? The answer proved here is
  sharp: it is an IDENTITY IN THE EQUATIONAL THEORY OF THE TRUNCATED
  CONVOLUTION ALGEBRA (bilinear + complement + reflection), true for
  EVERY 0/1 indicator set, hence carrying NO arithmetic information
  about the primes. This turns 169's honest frontier into a proved
  BARRIER-TYPE theorem (in the sense of the complexity-theoretic
  barrier literature), and translates the remaining task into a
  FINITE, DECIDABLE, FINITE-TYPE condition on the complement's
  two-term sumset.

  SOURCES AND THE MACHINE (BODY-level readings, verbatim ledger in
  dr170/fine_reading.md):
    * LOCAL ATG FULL TEXT `atg_fulltext.txt` (104pp, "Arithmetic
      tensor geometry", OpenAI 2026-12-09), BODY re-read: "Costs add
      under tensor product"; "Write P = P2 for the pointwise
      supremum of H"; "additive on direct sums"; Corollary 1.2 FULL
      proof "For each functional, additivity before taking
      logarithms bounds the value on that sum by the largest value on
      a summand plus Delta(S) log m for m summands ... uniformly in
      the functional"; "A test that groups the points into two sets
      and takes the rank of the resulting matrix can miss this
      obstruction entirely. We call such a partition into two
      nonempty sets a cut".
    * Cîrnu "LINEAR DISCRETE CONVOLUTION AND ITS INVERSE. PART 2"
      BODY: "We call linear discrete convolution (or Cauchy product)
      ... c_k = sum_{j=0}^k a_j b_{k-j}"; "Truncated convolution is
      calculated by the same formula ... only for sequences that
      have the same length"; "This convolution is also commutative,
      associative, distributive with respect to the addition of the
      sequences and has the unit (1,0,...,0)=delta".
    * "Discrete Time Convolution Properties" BODY: associativity,
      commutativity via `k2 = n - k1`, distributivity and
      multilinearity ("linear in each of the two function
      variables").
    * Moser "AN APPLICATION OF GENERATING SERIES" FULL PDF BODY:
      "f(x) = sum x^{a_i}"; "the number of representations of each
      non-negative integer n ... will be the coefficient of x^n in
      the expansion of f(x)f(x^2)"; "f(x)=(1+x)f(x^4)".
    * UCSD "Generating Functions" / Prutor BODIES: "the coefficient
      of x^n in the generating function is exactly the number of
      configurations of weight n"; "[x^n]A(x)B(x) = sum_{i=0}^n a_i
      b_{n-i}. This sum is called the convolution"; "these are formal
      power series ... questions of convergence do not arise".
    * Universal algebra / Birkhoff BODIES: "An identity is a law
      that holds no matter what you plug in"; "both sides are built
      only from operation symbols and variables; no quantifiers, no
      relations, no negation appear inside an identity"; "The flip
      side is expressive weakness"; Birkhoff completeness: "every
      algebra of signature sigma that satisfies all identities of
      Sigma satisfies s approx t"; "each rule of equational logic
      preserves truth in every algebra".
    * Boolean ring / Boolean polynomial BODIES: "a and b = ab,
      a or b = a+b+ab, not a = 1+a"; "the substitutions x and y = xy
      and x -> y = 1-x(1-y)"; "In general, in a Boolean algebra it
      is not true that if equal terms appear on both sides of an
      equivalence, then we may 'cancel' them".
    * Ruzsa "EXACT ADDITIVE COMPLEMENTS" FULL PDF BODY: "Two sets A,
      B ... are called additive complements if their sumset A+B
      contains all but finitely many positive integers"; "A(x)B(x)
      >= x - r, where r is the number of positive integers not
      represented as a sum"; "The set of primes does not have
      either"; Theorem 1.2 with Ruzsa's exceptional function r(x).
    * Kiss-Rozgonyi-Sandor "On additive complement of a finite set"
      FULL PDF BODY: "Let R_{A+B}(n) denote the number of solutions
      of the equation a+b=n"; "R_{A+B}(n) >= 1 for n >= n0".
    * "On additive complements. IV" BODY: "r(x) is the number of
      positive integers n <= x which can not be represented as
      n=a+b"; "A(x)B(x)-x+r(x) >= ...".
    * "Barriers for Rank Methods in Arithmetic Complexity" FULL PDF
      BODY: "Such results formally encapsulate a set of lower bound
      methods, and then prove ... that these cannot solve basic
      questions"; "A barrier result ... simply asserts that mu(f) is
      small for every mu in Delta"; "relativization ... natural proof
      ... algebraization". Aaronson-Wigderson "Algebrization" BODY;
      "三道障碍" BODY: "每一道障碍排除的都是一类具体的证明技术,
      而不是所有可能的证明".
    * Long "ADDITION THEOREMS FOR SETS OF INTEGERS" BODY: "every c
      in C is uniquely represented in the sum C=A+B"; "A cap B={0}"
      and "1 in A union B"; "2 C(n) = sum_{d|n} C(d)".
    * "Additive covers of an initial interval" BODY: "N <= ab";
      "Necessity: N <= |A+B| <= |A||B|". MathWorld "Additive
      Complement" BODY: "no universal rate of divergence depending
      only on x can be imposed".

  THE MACHINE. `cauchy170 f g N` is the coefficient of x^N in the
  truncated product, i.e. the FINITE CAUCHY convolution; `P170`
  and `U170 = 1 - P170` are the 0/1 indicator and its complement;
  `prefix170`, `conv170`, `neither170` and their mass functionals
  are the three coefficient functionals of 169 RECOGNISED as
  instances of ONE bilinear operation. HEADLINES:
    170.A `algebraic_tautology170` — `neither170 A N +
      2*prefix170 A N = (N+1) + conv170 A N` for ARBITRARY A,
      from completeness + bilinearity + reflection.
    170.B `generic_conservation170` — the mass conservation law for
      ARBITRARY A; 170.C `generic_barrier170` and the exact slack.
    170.D `slack_step_zero_iff_no_change170` and
      `neither_zero_iff_cover170` — the FINITE-TYPE characterisation
      of the required structural input.
    170.E `tautology_recovers_169barrier` — an INDEPENDENT FOURTH
      PATH re-proving 169.E from the algebraic layer, showing that
      169's barrier carries NO prime information.

  Independently verified BEFORE Lean in `dr170/check.py`: 15,062
  checks, 0 failures, TWELVE falsification controls, 50+ closed
  certificate values precomputed. TWO honest defects were found and
  repaired during that independent recomputation (see the round
  ledger): (i) a FALSIFIED expectation `no_rate_from_tautology`
  with 52 counterexamples, root cause an OFF-BY-ONE index in the
  step condition; (ii) a VERIFICATION-TOOL BUG, `id()` used as a
  cache key, which CPython reuses after garbage collection, making
  the prime indicator wrongly hit the all-true indicator's cached
  array. Both are recorded rather than papered over.
-/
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

namespace GoldbachATG.CauchyTautology170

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 170.0 THE TRUNCATED CAUCHY ALGEBRA ===== -/

/-- The coefficient of x^N in the truncated product of two
    coefficient sequences (Cîrnu's truncated convolution). -/
def cauchy170 (f g : Nat → Nat) (N : Nat) : Nat :=
  sumRange166 (fun a => f a * g (N - a)) (N + 1)

def P170 (A : Nat → Bool) (i : Nat) : Nat := ind169 A i
def U170 (A : Nat → Bool) (i : Nat) : Nat := 1 - ind169 A i

def prefix170 (A : Nat → Bool) (N : Nat) : Nat :=
  cauchy170 (P170 A) (fun _ => 1) N
def conv170 (A : Nat → Bool) (N : Nat) : Nat :=
  cauchy170 (P170 A) (P170 A) N
def neither170 (A : Nat → Bool) (N : Nat) : Nat :=
  cauchy170 (U170 A) (U170 A) N

def prefixMass170 (A : Nat → Bool) (N : Nat) : Nat :=
  sumRange166 (prefix170 A) (N + 1)
def convMass170 (A : Nat → Bool) (N : Nat) : Nat :=
  sumRange166 (conv170 A) (N + 1)
def neitherMass170 (A : Nat → Bool) (N : Nat) : Nat :=
  sumRange166 (neither170 A) (N + 1)
def containerMass170 (N : Nat) : Nat :=
  sumRange166 (fun M => M + 1) (N + 1)

def allTrue170 (_ : Nat) : Bool := true
def allFalse170 (_ : Nat) : Bool := false
def even170 (p : Nat) : Bool := p % 2 = 0

/-- 170.0.A the 0/1 indicator is at most one, and its complement
    really is the complement (NO cancellation available). -/
theorem P_le_one170 (A : Nat → Bool) (i : Nat) : P170 A i ≤ 1 := by
  cases h : A i <;> simp [P170, ind169, h]

theorem P_add_U170 (A : Nat → Bool) (i : Nat) : P170 A i + U170 A i = 1 := by
  cases h : A i <;> simp [P170, U170, ind169, h]

theorem U_le_one170 (A : Nat → Bool) (i : Nat) : U170 A i ≤ 1 := by
  have h := P_add_U170 A i
  omega

/-- **170.0.B THE BOOLEAN COMPLEMENT PRODUCT IDENTITY.**
    `(1-x)(1-y) + x + y = 1 + xy` on x,y in {0,1}. `omega` splits
    the bounded naturals into 0/1; `decide` closes each of the four
    branches. NO nonlinear omega, NO Boolean-algebra import. -/
theorem bool_complement_product170 (x y : Nat) (hx : x ≤ 1) (hy : y ≤ 1) :
    (1 - x) * (1 - y) + x + y = 1 + x * y := by
  have hx' : x = 0 ∨ x = 1 := by omega
  have hy' : y = 0 ∨ y = 1 := by omega
  rcases hx' with rfl | rfl <;> rcases hy' with rfl | rfl <;> decide

/- ===== 170.A BILINEARITY AND REFLECTION OF THE TRUNCATED PRODUCT ===== -/

/-- **170.A.1 bilinearity in the first argument** (Cîrnu:
    "distributive with respect to the addition of the sequences").
    REAL finite congruence + `Nat.add_mul`, NO nonlinear omega. -/
theorem cauchy_add_left170 (f1 f2 g : Nat → Nat) (N : Nat) :
    cauchy170 (fun a => f1 a + f2 a) g N =
      cauchy170 f1 g N + cauchy170 f2 g N := by
  unfold cauchy170
  calc
    sumRange166 (fun a => (f1 a + f2 a) * g (N - a)) (N + 1)
        = sumRange166 (fun a => f1 a * g (N - a) + f2 a * g (N - a)) (N + 1) := by
            apply sumRange166_congr166
            intro a ha
            rw [Nat.add_mul]
    _ = sumRange166 (fun a => f1 a * g (N - a)) (N + 1) +
          sumRange166 (fun a => f2 a * g (N - a)) (N + 1) := by
            exact sumRange166_add168
              (fun a => f1 a * g (N - a)) (fun a => f2 a * g (N - a)) (N + 1)

/-- **170.A.2 bilinearity in the second argument.** -/
theorem cauchy_add_right170 (f g1 g2 : Nat → Nat) (N : Nat) :
    cauchy170 f (fun a => g1 a + g2 a) N =
      cauchy170 f g1 N + cauchy170 f g2 N := by
  unfold cauchy170
  calc
    sumRange166 (fun a => f a * (g1 (N - a) + g2 (N - a))) (N + 1)
        = sumRange166 (fun a => f a * g1 (N - a) + f a * g2 (N - a)) (N + 1) := by
            apply sumRange166_congr166
            intro a ha
            rw [Nat.mul_add]
    _ = sumRange166 (fun a => f a * g1 (N - a)) (N + 1) +
          sumRange166 (fun a => f a * g2 (N - a)) (N + 1) := by
            exact sumRange166_add168
              (fun a => f a * g1 (N - a)) (fun a => f a * g2 (N - a)) (N + 1)

/-- **170.A.3 COMMUTATIVITY via finite order reversal**
    (`k2 = n - k1` in the discrete-time convolution BODY). The
    explicit `change` avoids the one-sided `simpa` defect of 169's
    CI fix 1. -/
theorem cauchy_comm170 (f g : Nat → Nat) (N : Nat) :
    cauchy170 f g N = cauchy170 g f N := by
  unfold cauchy170
  have hr := sumRange166_reflect168 (fun a => f a * g (N - a)) N
  have hcong : sumRange166 (fun a => f (N - a) * g (N - (N - a))) (N + 1)
      = sumRange166 (fun a => g a * f (N - a)) (N + 1) := by
    apply sumRange166_congr166
    intro a ha
    have hle : a ≤ N := by omega
    have hsub : N - (N - a) = a := by omega
    rw [hsub, Nat.mul_comm]
  rw [← hcong]
  exact hr.symm

/-- **170.A.4 the unit delta** (Cîrnu: "has the unit (1,0,...,0)"). -/
theorem cauchy_one_right170 (f : Nat → Nat) (N : Nat) :
    cauchy170 f (fun _ => 1) N = sumRange166 f (N + 1) := by
  unfold cauchy170
  apply sumRange166_congr166
  intro a ha
  simp

theorem cauchy_one_left170 (g : Nat → Nat) (N : Nat) :
    cauchy170 (fun _ => 1) g N = sumRange166 g (N + 1) := by
  rw [cauchy_comm170]
  exact cauchy_one_right170 g N

theorem cauchy_one_one170 (N : Nat) :
    cauchy170 (fun _ => 1) (fun _ => 1) N = N + 1 := by
  rw [cauchy_one_right170]
  exact sumRange166_one169 (N + 1)

/- ===== 170.B THE POINTWISE ALGEBRAIC TAUTOLOGY ===== -/

/-- LHS expansion: the sum of the three terms is exactly
    `neither170 + prefix170 + prefix170`. DELIBERATE INSTANTIATION
    of `sumRange166_add168` (the lesson of 169's CI fix 1). -/
theorem cauchy_lhs_expand170 (A : Nat → Bool) (N : Nat) :
    sumRange166 (fun a => U170 A a * U170 A (N - a) +
      (P170 A a + P170 A (N - a))) (N + 1)
      = neither170 A N + prefix170 A N + prefix170 A N := by
  unfold neither170 prefix170 cauchy170
  rw [sumRange166_add168
    (fun a => U170 A a * U170 A (N - a))
    (fun a => P170 A a + P170 A (N - a)) (N + 1)]
  rw [sumRange166_add168 (P170 A) (fun a => P170 A (N - a)) (N + 1)]
  rw [sumRange166_reflect168 (P170 A) N]
  simp only [Nat.mul_one]
  have heta : sumRange166 (fun a => P170 A a) (N + 1) =
      sumRange166 (P170 A) (N + 1) := rfl
  omega

/-- RHS expansion: `sum (1 + P_a P_{N-a}) = (N+1) + conv170`. -/
theorem cauchy_rhs_expand170 (A : Nat → Bool) (N : Nat) :
    sumRange166 (fun a => 1 + P170 A a * P170 A (N - a)) (N + 1)
      = (N + 1) + conv170 A N := by
  unfold conv170 cauchy170
  rw [sumRange166_add168 (fun _ => 1)
    (fun a => P170 A a * P170 A (N - a)) (N + 1)]
  rw [sumRange166_one169]

/-- **170.B.1 THE COMPLEMENT IDENTITY** for the truncated product.
    This is the equational-theory core of the whole round. -/
theorem cauchy_complement170 (A : Nat → Bool) (N : Nat) :
    neither170 A N + prefix170 A N + prefix170 A N =
      (N + 1) + conv170 A N := by
  rw [← cauchy_lhs_expand170 A N, ← cauchy_rhs_expand170 A N]
  apply sumRange166_congr166
  intro a ha
  have hx := P_le_one170 A a
  have hy := P_le_one170 A (N - a)
  have h := bool_complement_product170 (P170 A a) (P170 A (N - a)) hx hy
  unfold U170 P170 at *
  omega

/-- **HEADLINE 170.A (THE ALGEBRAIC TAUTOLOGY).** For EVERY 0/1
    indicator set A, `neither170 A N + 2*prefix170 A N =
    (N+1) + conv170 A N`. This is an IDENTITY of the truncated
    convolution algebra, hence it carries NO arithmetic information
    about any particular A. -/
theorem algebraic_tautology170 (A : Nat → Bool) (N : Nat) :
    neither170 A N + 2 * prefix170 A N = (N + 1) + conv170 A N := by
  have h := cauchy_complement170 A N
  omega

theorem prefix_le_container170 (A : Nat → Bool) (N : Nat) :
    prefix170 A N ≤ N + 1 := by
  unfold prefix170
  rw [cauchy_one_right170]
  exact sumRange166_pair_le_one168 (P170 A) (N + 1)
    (fun i hi => P_le_one170 A i)

/- ===== 170.C THE GENERIC CONSERVATION LAW AND BARRIER ===== -/

/-- **HEADLINE 170.B (GENERIC CONSERVATION LAW).** Summing the
    pointwise algebraic tautology over all positions ≤ N gives,
    for EVERY 0/1 set A, the exact mass identity. DELIBERATE
    INSTANTIATION avoids the over-rewriting hazard of 169's CI
    fix 1 from the start. -/
theorem generic_conservation170 (A : Nat → Bool) (N : Nat) :
    neitherMass170 A N + 2 * prefixMass170 A N =
      containerMass170 N + convMass170 A N := by
  have hsum := sumRange166_congr166
    (fun M => neither170 A M + 2 * prefix170 A M)
    (fun M => (M + 1) + conv170 A M) (N + 1)
    (fun M _ => by
      have h := algebraic_tautology170 A M
      omega)
  have hA : sumRange166 (fun M => neither170 A M + 2 * prefix170 A M) (N + 1)
      = neitherMass170 A N + 2 * prefixMass170 A N := by
    unfold neitherMass170 prefixMass170
    rw [sumRange166_add168 (neither170 A) (fun M => 2 * prefix170 A M) (N + 1)]
    rw [sumRange166_const_mul169 2 (prefix170 A) (N + 1)]
  have hB : sumRange166 (fun M => (M + 1) + conv170 A M) (N + 1)
      = containerMass170 N + convMass170 A N := by
    unfold containerMass170 convMass170
    rw [sumRange166_add168 (fun M => M + 1) (conv170 A) (N + 1)]
  rw [hA] at hsum
  rw [hB] at hsum
  exact hsum

/-- **HEADLINE 170.C (GENERIC BARRIER).** The cumulative indicator
    mass can never exceed half of (container mass + convolution
    mass), for EVERY 0/1 set. Hence the 169 barrier is a formal
    consequence of bilinearity and reflection, not a prime fact. -/
theorem generic_barrier170 (A : Nat → Bool) (N : Nat) :
    2 * prefixMass170 A N ≤ containerMass170 N + convMass170 A N := by
  have h := generic_conservation170 A N
  omega

theorem slack_is_neitherMass170 (A : Nat → Bool) (N : Nat) :
    neitherMass170 A N =
      containerMass170 N + convMass170 A N - 2 * prefixMass170 A N := by
  have h := generic_conservation170 A N
  omega

/- ===== 170.D THE EXACT FINITE-TYPE CHARACTERISATION ===== -/

/-- Prefix recurrence (REAL induction substrate, NO choice). -/
theorem neitherMass_succ170 (A : Nat → Bool) (N : Nat) :
    neitherMass170 A (N + 1) = neitherMass170 A N + neither170 A (N + 1) := by
  unfold neitherMass170
  change sumRange166 (neither170 A) ((N + 1) + 1) =
    sumRange166 (neither170 A) (N + 1) + neither170 A (N + 1)
  simp [sumRange166]

theorem prefixMass_succ170 (A : Nat → Bool) (N : Nat) :
    prefixMass170 A (N + 1) = prefixMass170 A N + prefix170 A (N + 1) := by
  unfold prefixMass170
  change sumRange166 (prefix170 A) ((N + 1) + 1) =
    sumRange166 (prefix170 A) (N + 1) + prefix170 A (N + 1)
  simp [sumRange166]

theorem convMass_succ170 (A : Nat → Bool) (N : Nat) :
    convMass170 A (N + 1) = convMass170 A N + conv170 A (N + 1) := by
  unfold convMass170
  change sumRange166 (conv170 A) ((N + 1) + 1) =
    sumRange166 (conv170 A) (N + 1) + conv170 A (N + 1)
  simp [sumRange166]

/-- **HEADLINE 170.D.1 (CORRECTED STEP CONDITION).** The slack stops
    growing at N+1 EXACTLY when the (N+1)-st complement coefficient
    vanishes. The off-by-one predecessor of this statement was
    REFUTED with 52 counterexamples in `dr170/check.py`; see the
    round ledger. -/
theorem slack_step_zero_iff_no_change170 (A : Nat → Bool) (N : Nat) :
    neither170 A (N + 1) = 0 ↔ neitherMass170 A (N + 1) = neitherMass170 A N := by
  have h := neitherMass_succ170 A N
  omega

/-- **HEADLINE 170.D.2 (FINITE-TYPE COVER CONDITION).** A positive
    complement coefficient has a CONCRETE witness at which the set
    is absent at both a and N-a (constructive, NO choice). -/
theorem neither_pos_iff_witness170 (A : Nat → Bool) (N : Nat) :
    0 < neither170 A N ↔
      ∃ a, a ≤ N ∧ P170 A a = 0 ∧ P170 A (N - a) = 0 := by
  unfold neither170 cauchy170
  rw [sumRange166_pos_iff_exists169
    (fun a => U170 A a * U170 A (N - a)) (N + 1)]
  constructor
  · intro h
    rcases h with ⟨a, ha, hpos⟩
    have hu1 := U_le_one170 A a
    have hu2 := U_le_one170 A (N - a)
    have hp1 := P_add_U170 A a
    have hp2 := P_add_U170 A (N - a)
    have hu1p : U170 A a = 1 := by
      by_cases h0 : U170 A a = 0
      · rw [h0] at hpos
        simp at hpos
      · omega
    have hu2p : U170 A (N - a) = 1 := by
      by_cases h0 : U170 A (N - a) = 0
      · rw [h0] at hpos
        simp at hpos
      · omega
    exact ⟨a, by omega, by omega, by omega⟩
  · intro h
    rcases h with ⟨a, ha, hp1, hp2⟩
    have hp1' := P_add_U170 A a
    have hp2' := P_add_U170 A (N - a)
    have hu1 : U170 A a = 1 := by omega
    have hu2 : U170 A (N - a) = 1 := by omega
    exact ⟨a, by omega, by simp [hu1, hu2]⟩

/-- **HEADLINE 170.D.3** the obstacle coefficient vanishes EXACTLY
    when the two-term coverage condition holds at every position.
    This is the finite, decidable `R_{A+B}(n) >= 1` shape of
    Kiss-Rozgonyi-Sandor, in corpus vocabulary. -/
theorem neither_zero_iff_cover170 (A : Nat → Bool) (N : Nat) :
    neither170 A N = 0 ↔
      ∀ a, a ≤ N → P170 A a = 1 ∨ P170 A (N - a) = 1 := by
  constructor
  · intro hz a ha
    by_cases hp : P170 A a = 1
    · exact Or.inl hp
    · right
      by_cases hq : P170 A (N - a) = 1
      · exact hq
      · have hp0 : P170 A a = 0 := by have h := P_le_one170 A a; omega
        have hq0 : P170 A (N - a) = 0 := by have h := P_le_one170 A (N - a); omega
        have hw := neither_pos_iff_witness170 A N
        have hex : ∃ a', a' ≤ N ∧ P170 A a' = 0 ∧ P170 A (N - a') = 0 :=
          ⟨a, ha, hp0, hq0⟩
        have hpos : 0 < neither170 A N := hw.2 hex
        omega
  · intro hc
    by_cases hpos : 0 < neither170 A N
    · rcases (neither_pos_iff_witness170 A N).1 hpos with ⟨a, ha, hp0, hq0⟩
      have hc' := hc a ha
      rcases hc' with hp | hq <;> omega
    · omega

/- ===== 170.E INSTANTIATION: AN INDEPENDENT FOURTH PATH TO 169 ===== -/

theorem prefix170_prime_eq169 (N : Nat) :
    prefix170 primeSet169 N = piCount117 (N + 1) := by
  unfold prefix170
  rw [cauchy_one_right170]
  unfold P170
  simpa [prefix169] using prefix_prime_eq_piCount169 N

theorem conv170_prime_eq169 (N : Nat) :
    conv170 primeSet169 N = CoreAttack112.rC N := by
  rw [← convSum_prime_eq_rC169 N]
  unfold conv170 cauchy170 convSum169 convTerm169 P170 ind169 primeSet169
  apply sumRange166_congr166
  intro a ha
  cases hA : CoreAttack112.primeB a <;>
    cases hB : CoreAttack112.primeB (N - a) <;>
      simp [hA, hB]

theorem neither170_prime_eq169 (N : Nat) :
    neither170 primeSet169 N = neither169 N := by
  unfold neither169 neitherSum169 neither170 cauchy170 neitherTerm169 U170 ind169 primeSet169
  apply sumRange166_congr166
  intro a ha
  cases hA : CoreAttack112.primeB a <;>
    cases hB : CoreAttack112.primeB (N - a) <;>
      simp [hA, hB]

theorem prefixMass170_prime_eq169 (N : Nat) :
    prefixMass170 primeSet169 N = piMass169 N := by
  unfold prefixMass170 piMass169
  apply sumRange166_congr166
  intro M hM
  exact prefix170_prime_eq169 M

theorem convMass170_prime_eq169 (N : Nat) :
    convMass170 primeSet169 N = rcMass169 N := by
  unfold convMass170 rcMass169
  apply sumRange166_congr166
  intro M hM
  exact conv170_prime_eq169 M

theorem neitherMass170_prime_eq169 (N : Nat) :
    neitherMass170 primeSet169 N = neitherMass169 N := by
  unfold neitherMass170 neitherMass169
  apply sumRange166_congr166
  intro M hM
  exact neither170_prime_eq169 M

theorem containerMass170_eq169 (N : Nat) :
    containerMass170 N = containerMass169 N := rfl

/-- **HEADLINE 170.E (TAUTOLOGY CLASSIFICATION).** The 169
    amplification barrier is re-proved from the GENERIC algebraic
    layer by an INDEPENDENT FOURTH PATH. Because
    `generic_barrier170` holds for EVERY 0/1 set A, the 169
    barrier is an equational identity of the accounting algebra:
    it contains NO arithmetic information about the primes. -/
theorem tautology_recovers_169barrier (N : Nat) :
    2 * piMass169 N ≤ containerMass169 N + rcMass169 N := by
  have h := generic_barrier170 primeSet169 N
  rw [prefixMass170_prime_eq169 N] at h
  rw [convMass170_prime_eq169 N] at h
  rw [containerMass170_eq169 N] at h
  exact h

theorem tautology_recovers_169conservation (N : Nat) :
    neitherMass169 N + 2 * piMass169 N =
      containerMass169 N + rcMass169 N := by
  have h := generic_conservation170 primeSet169 N
  rw [neitherMass170_prime_eq169 N] at h
  rw [prefixMass170_prime_eq169 N] at h
  rw [convMass170_prime_eq169 N] at h
  rw [containerMass170_eq169 N] at h
  exact h

/- ===== 170.F KERNEL CERTIFICATES (COMPUTED BEFORE STATEMENT) ===== -/

def FrontierCertificates170 : Prop :=
  cauchy170 (fun _ => 1) (fun _ => 1) 10 = 11 ∧
  prefix170 primeSet169 10 = 4 ∧
  conv170 primeSet169 10 = 3 ∧
  neither170 primeSet169 10 = 6 ∧
  neither170 primeSet169 3 = 0 ∧
  neither170 primeSet169 20 = 9 ∧
  prefixMass170 primeSet169 20 = 91 ∧
  neitherMass170 primeSet169 20 = 85 ∧
  convMass170 primeSet169 20 = 36 ∧
  containerMass170 20 = 231 ∧
  prefix170 allTrue170 10 = 11 ∧
  conv170 allTrue170 10 = 11 ∧
  neither170 allTrue170 10 = 0 ∧
  neitherMass170 allTrue170 20 = 0 ∧
  neither170 allFalse170 10 = 11 ∧
  conv170 allFalse170 10 = 0 ∧
  neither170 even170 10 = 5 ∧
  conv170 even170 10 = 6 ∧
  piCount117 11 = 4 ∧
  CoreAttack112.rC 10 = 3

/-- All 20 closed values computed INDEPENDENTLY in `dr170/check.py`
    BEFORE being stated (15,062 checks, 0 failures, TWELVE
    falsification controls, 50+ values precomputed). NOT a bound on
    the target, NOT an asymptotic claim. -/
theorem certificates170 : FrontierCertificates170 := by
  unfold FrontierCertificates170
  native_decide

/- ===== 170.G FRONTIER LEDGER ===== -/

def Frontier170 : Prop :=
  (∀ (A : Nat → Bool) (i : Nat), P170 A i ≤ 1) ∧
  (∀ (A : Nat → Bool) (i : Nat), P170 A i + U170 A i = 1) ∧
  (∀ x y : Nat, x ≤ 1 → y ≤ 1 →
      (1 - x) * (1 - y) + x + y = 1 + x * y) ∧
  (∀ (f1 f2 g : Nat → Nat) (N : Nat),
      cauchy170 (fun a => f1 a + f2 a) g N =
        cauchy170 f1 g N + cauchy170 f2 g N) ∧
  (∀ (f g1 g2 : Nat → Nat) (N : Nat),
      cauchy170 f (fun a => g1 a + g2 a) N =
        cauchy170 f g1 N + cauchy170 f g2 N) ∧
  (∀ (f g : Nat → Nat) (N : Nat), cauchy170 f g N = cauchy170 g f N) ∧
  (∀ (f : Nat → Nat) (N : Nat),
      cauchy170 f (fun _ => 1) N = sumRange166 f (N + 1)) ∧
  (∀ (g : Nat → Nat) (N : Nat),
      cauchy170 (fun _ => 1) g N = sumRange166 g (N + 1)) ∧
  (∀ N, cauchy170 (fun _ => 1) (fun _ => 1) N = N + 1) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neither170 A N + prefix170 A N + prefix170 A N =
        (N + 1) + conv170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neither170 A N + 2 * prefix170 A N = (N + 1) + conv170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat), prefix170 A N ≤ N + 1) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neitherMass170 A N + 2 * prefixMass170 A N =
        containerMass170 N + convMass170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      2 * prefixMass170 A N ≤ containerMass170 N + convMass170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neitherMass170 A (N + 1) = neitherMass170 A N + neither170 A (N + 1)) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neither170 A (N + 1) = 0 ↔
        neitherMass170 A (N + 1) = neitherMass170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      0 < neither170 A N ↔
        ∃ a, a ≤ N ∧ P170 A a = 0 ∧ P170 A (N - a) = 0) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neither170 A N = 0 ↔
        ∀ a, a ≤ N → P170 A a = 1 ∨ P170 A (N - a) = 1) ∧
  (∀ N, prefix170 primeSet169 N = piCount117 (N + 1)) ∧
  (∀ N, conv170 primeSet169 N = CoreAttack112.rC N) ∧
  (∀ N, neither170 primeSet169 N = neither169 N) ∧
  (∀ N, 2 * piMass169 N ≤ containerMass169 N + rcMass169 N) ∧
  FrontierCertificates170 ∧
  Frontier169 ∧
  Frontier168 ∧
  Frontier167 ∧
  Frontier166 ∧
  Frontier165

theorem frontier170_compiles : Frontier170 := by
  exact ⟨P_le_one170, P_add_U170, bool_complement_product170,
    cauchy_add_left170, cauchy_add_right170, cauchy_comm170,
    cauchy_one_right170, cauchy_one_left170, cauchy_one_one170,
    cauchy_complement170, algebraic_tautology170, prefix_le_container170,
    generic_conservation170, generic_barrier170,
    neitherMass_succ170, slack_step_zero_iff_no_change170,
    neither_pos_iff_witness170, neither_zero_iff_cover170,
    prefix170_prime_eq169, conv170_prime_eq169, neither170_prime_eq169,
    tautology_recovers_169barrier, certificates170,
    frontier169_compiles, frontier168_compiles, frontier167_compiles,
    frontier166_compiles, frontier165_compiles⟩

end GoldbachATG.CauchyTautology170
