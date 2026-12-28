/-
  InvolutionReassessment188.lean — Deep Study 188: REASSESS THE MAP,
  NOT THE TERRITORY.

  Prompt questioned three things: (1) "Result2 is a pure LOWER-bound
  target" -- is that UNTRANSFORMABLE? (2) can other methods be invented?
  (3) were the subtleties of the supplied papers actually understood?

  HONEST ANSWER TO (3): NO, NOT FULLY. Study 186/187 asserted
  "UPPER-bound typed mechanisms can never supply this LOWER bound".
  That is a TYPE-LEVEL claim I manufactured, not a theorem. Re-reading
  the continuous body bands shows the opposite:
    * SAC IV §11: "If h != 0, Proposition 7.3 would then give an
      exponential LOWER bound ... By Proposition 11.1 the disk mean of
      |h| is O(e^{-aT}) ... Thus Proposition 7.3 forces h = 0".
      A LOWER-bound tool produces an EXCLUSION.
    * AR Prop 5.2: ONE lower-bound inequality of a specific shape
      (error quadratic, signal linear) produces NONNEGATIVITY, i.e.
      a LOWER-bound conclusion, without knowing the spectrum.
    * SAC II §15: "An isomorphism from a pro-object to an ind-system
      of finite objects factors through ONE OF ITS FINITE STAGES",
      Theorem 15.3 "Hfull -> Hcutoff -> Hfull" -- a finite stage
      CONSTRUCTS a representation of the infinite object.
    * ATG 16.4/16.7 transfer a NONZERO ODD INTEGER (det M), i.e.
      positivity/nonzeroness, from conjugated parameters.
  So lower/upper/exclusion/existence are NOT machine types; they are
  TWO DIRECTIONS OF USE of the same mechanisms. Treating them as a
  type system was the frozen thinking.

  HONEST ANSWER TO (1): the corpus has ALREADY transformed Result2
  several times (165.D' parity law; 165.E parity-implies-existence;
  175 CRT wiring; 177 DyadicPlatform Iff; 186.G dimensional
  reduction; 187.B frontier variable on the lower side). The label
  described the direction of theorems ALREADY PROVED, not the shape
  of proofs still possible.

  THE MOST CONCRETE MISREADING. Study 180 wrote that 165's
  `rC_pos_iff_orbitRep165` makes the "independent lower bound"
  equivalent to the target and therefore unsuppliable. But 165 ALSO
  has `diag_supplies_pos165`: `diag113 N = 1 -> 0 < rC N`, a
  STRICT (non-equivalent) SUFFICIENT condition whose input is a
  combinatorial INVOLUTION FIXED POINT (`N/2` prime), and 117 has
  `newPrime117`, a fully constructive effective Euclid theorem.
  `diag_supplies_pos165` is referenced ONLY inside Round165 across the
  entire repository -- 175/176/177/186/187 never wired it. That is a
  real missed connection, not a dead end.

  WHAT THE KERNEL CERTIFIES HERE (all unconditional, core Lean 4.37.1):
  *** 188.A `diag_input_strictly_sufficient188` ***: N=12 has
      `0 < rC 12` but `diag113 12 = 0`. So 165.E's input is NOT an
      equivalent restatement of the target; Study 180's blanket
      "unsuppliable because equivalent" is FALSE for this input.
  *** 188.B `euclid_constructive_infinite_positive188` ***:
      `forall B, exists N >= B, 0 < rC N`, proved by
      `newPrime117` + `diag_even_step166` + `diag_supplies_pos165`.
      This is an INDEPENDENT constructive route to infinitely many
      genuine positive target points: NO CRT shadow, NO
      `halfCount131`, NO `ATGSqueezePropagation176`, NO analytic
      input, NO compactness. It uses only the involution parity law
      and Euclid's divisor argument on the real corpus scan.
  *** 188.C `euclid_infinite_odd_count188` ***: at those points
      `rC N % 2 = 1` by 165.D' -- a MOD-2 invariant whose value is
      decided on a constructively unbounded set.
  *** 188.D `neither_fixed_point_dense188` ***: 174.D.2's involution
      on the COMPLEMENT sumset (`neither170 = U*U`) has an EXPLICIT
      fixed point at every even depth `2*(2m)` for m>=2, by
      `primeB_even_composite174`. That condition is DENSER than
      `primeB m = true`. 188.E shows both involutions are the same
      reflection a -> N-a on DIFFERENT counted sets, so "change the
      involution" precisely means "change the set being counted and
      transfer back", not "add precision layers" (153-156 excluded).
  *** 188.F `exists_infinite_does_not_give_eventual188` ***: a purely
      LOGICAL theorem, no arithmetic: `forall K, exists N >= K, ~Q N`
      defeats `exists K, forall N >= K, Q N`. So the remaining gap
      is a QUANTIFIER DIRECTION (excluding sparse exceptions), NOT a
      type barrier. This prevents premature optimism about 188.B.
  *** 188.G `frontier188` *** UNCHANGED: `Result2 <->
      eventualHalfCount150 0`.

  NO claim that Result2 is proved. NO impossibility theorem. The
  reassessment is: the barrier was in my classification, and the
  corpus contains at least one untried wiring (188.D + 188.B + the
  170 conservation) whose value must be measured, not asserted.

  No new axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.DiagonalEven165
import GoldbachATG.WitnessOrbit166
import GoldbachATG.PrimeDensity117
import GoldbachATG.AdditiveBasis174
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Progress

namespace GoldbachATG.InvolutionReassessment188

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.PrimeDensity117
open GoldbachATG.WitnessOrbit166
open GoldbachATG.CostConservation169
open GoldbachATG.CauchyTautology170
open GoldbachATG.AdditiveBasis174
open GoldbachATG.DiagonalEven165
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 188.1 THE MISCLASSIFIED INPUT ===== -/

/-- **★ 188.A.** 165.E's input is a STRICT SUFFICIENT condition, not
    an equivalent restatement: at N=12 the true target is positive
    while the diagonal invariant is 0. (165's own certificate records
    `rC 12 = 2`, `diag113 12 = 0`.) Hence Study 180's "the
    independent lower bound is equivalent to the target and cannot
    be supplied" is FALSE for this input. -/
theorem diag_input_strictly_sufficient188 :
    ∃ N, 0 < CoreAttack112.rC N ∧ diag113 N = 0 := by
  refine ⟨12, ?_, ?_⟩ <;> native_decide

theorem diag_input_not_necessary188 :
    ¬ (∀ N, 0 < CoreAttack112.rC N → diag113 N = 1) := by
  intro h
  have h12 : 0 < CoreAttack112.rC 12 := by native_decide
  have hd := h 12 h12
  -- Verbatim repair for run 52298144133 at :135:2
  -- "Tactic `native_decide` evaluated that the proposition False is
  -- false" and at :135:16 "unexpected token 'at'; expected command":
  -- core Lean 4.37.1 has NO `native_decide at h` syntax; the tactic
  -- was applied to the goal `False` and then `at hd` was parsed as a
  -- command. Bind the kernel-decided concrete value and close with
  -- omega instead.
  have hd0 : diag113 12 = 0 := by native_decide
  omega

/- ===== 188.2 THE UNWIRED ROUTE: EUCLID + INVOLUTION PARITY ===== -/

/-- `diag113 (2*p) = 1` whenever `primeB p` is true, from 166's
    `diag_even_step166` and the definition of `step117`. -/
theorem diag_twice_of_prime188 (p : Nat)
    (hp : CoreAttack112.primeB p = true) : diag113 (2 * p) = 1 := by
  rw [diag_even_step166 p]
  simp [step117, hp]

/-- **★ 188.B (HEADLINE).** Constructively INFINITELY MANY genuine
    positive target points, by a route the repository never wired:
    Euclid's effective new-prime theorem (`newPrime117`) supplies p
    with `p > max B 1` and `primeB p = true`; 166.C's
    `diag_even_step166` turns that into the involution fixed point
    `diag113 (2p) = 1`; 165.E's parity-implies-existence theorem
    turns THAT into `0 < rC (2p)`. No CRT shadow, no `halfCount131`,
    no squeeze propagation, no analytic input. -/
theorem euclid_constructive_infinite_positive188 (B : Nat) :
    ∃ N, B ≤ N ∧ 0 < CoreAttack112.rC N := by
  let n := max B 1
  have hn : 1 ≤ n := by
    dsimp [n]
    omega
  rcases newPrime117 n hn with ⟨p, hpgt, hpp, _hple⟩
  let N := 2 * p
  refine ⟨N, ?_, ?_⟩
  · dsimp [N, n] at *
    omega
  · have hd : diag113 N = 1 := by
      dsimp [N]
      exact diag_twice_of_prime188 p hpp
    exact (diag_supplies_pos165 N hd).1

/-- **★ 188.C.** At those constructively produced points the MOD-2
    invariant of 165.D' has value 1. -/
theorem euclid_infinite_odd_count188 (B : Nat) :
    ∃ N, B ≤ N ∧ CoreAttack112.rC N % 2 = 1 := by
  let n := max B 1
  have hn : 1 ≤ n := by
    dsimp [n]
    omega
  rcases newPrime117 n hn with ⟨p, hpgt, hpp, _hple⟩
  let N := 2 * p
  refine ⟨N, ?_, ?_⟩
  · dsimp [N, n] at *
    omega
  · have hd : diag113 N = 1 := by
      dsimp [N]
      exact diag_twice_of_prime188 p hpp
    have hodd := rC_odd_iff_diag165 N
    omega

/- ===== 188.3 THE SECOND INVOLUTION, PRECISELY IDENTIFIED ===== -/

/-- **★ 188.D.** 174.D.2's involution acts on the COMPLEMENT sumset
    (`neither170 = U*U`, not `conv170 = P*P`). There the explicit
    fixed point exists at EVERY even depth `2*(2m)` for `m >= 2`,
    because `primeB (2m) = false` (174's `primeB_even_composite174`).
    This fixed-point condition is DENSER than `primeB m = true`. -/
theorem neither_fixed_point_dense188 (m : Nat) (hm : 2 ≤ m) :
    witness174 primeSet169 (2 * (2 * m)) (2 * m) ∧
      2 * (2 * m) - 2 * m = 2 * m := by
  have hp := primeB_even_composite174 m hm
  have hU : U170 primeSet169 (2 * m) = 1 := by
    simp [U170, ind169, primeSet169, hp]
  constructor
  · exact witness_fixed174 primeSet169 (2 * m) hU
  · omega

/-- **★ 188.E.** Both involutions are the SAME reflection `a -> N-a`,
    on DIFFERENT counted sets. So a genuine "change of involution"
    means changing the SET being counted and transferring the answer
    back through the 170 conservation -- NOT adding precision layers
    (excluded by 153-156). This theorem makes that distinction exact
    rather than rhetorical. -/
theorem two_involutions_same_reflection188 :
    (∀ A N a, witness174 A N a → witness174 A N (N - a)) ∧
    (∀ N p, rho113 N p = N - p) := by
  constructor
  · intro A N a h
    exact witness_reflect174 A N a h
  · intro N p
    rfl

/- ===== 188.4 THE GAP IS A QUANTIFIER DIRECTION, NOT A TYPE ===== -/

/-- **★ 188.F (PURE LOGIC).** Infinitely many positive points do NOT
    give eventual positivity: any predicate with arbitrarily late
    exceptions defeats `exists K, forall N >= K, Q N`. Hence 188.B's
    `forall B exists N` is genuinely weaker than Result2 for a
    LOGICAL reason, not because of an upper/lower "type" barrier. -/
theorem exists_infinite_does_not_give_eventual188 (Q : Nat → Prop)
    (hsparse : ∀ K, ∃ N, K ≤ N ∧ ¬ Q N) :
    ¬ (∃ K, ∀ N, K ≤ N → Q N) := by
  intro h
  rcases h with ⟨K, hK⟩
  rcases hsparse K with ⟨N, hNK, hNQ⟩
  exact hNQ (hK N hNK)

/-- **★ 188.G.** UNCHANGED frontier (178.D, 186.I). -/
def Frontier188 : Prop := Result2 ↔ eventualHalfCount150 0

theorem frontier188 : Frontier188 := result2_iff_eventual_halfCount_zero178

def Statement188 : Prop :=
  (∃ N, 0 < CoreAttack112.rC N ∧ diag113 N = 0) ∧
  (∀ p, CoreAttack112.primeB p = true → diag113 (2 * p) = 1) ∧
  (∀ B, ∃ N, B ≤ N ∧ 0 < CoreAttack112.rC N) ∧
  (∀ B, ∃ N, B ≤ N ∧ CoreAttack112.rC N % 2 = 1) ∧
  (∀ m, 2 ≤ m → witness174 primeSet169 (2 * (2 * m)) (2 * m) ∧
      2 * (2 * m) - 2 * m = 2 * m) ∧
  (∀ A N a, witness174 A N a → witness174 A N (N - a)) ∧
  (∀ N p, rho113 N p = N - p) ∧
  (∀ Q : Nat → Prop,
      (∀ K, ∃ N, K ≤ N ∧ ¬ Q N) →
        ¬ (∃ K, ∀ N, K ≤ N → Q N)) ∧
  Frontier188

theorem statement188 : Statement188 := by
  exact ⟨diag_input_strictly_sufficient188,
    diag_twice_of_prime188,
    euclid_constructive_infinite_positive188,
    euclid_infinite_odd_count188,
    neither_fixed_point_dense188,
    two_involutions_same_reflection188.1,
    two_involutions_same_reflection188.2,
    exists_infinite_does_not_give_eventual188,
    frontier188⟩

end GoldbachATG.InvolutionReassessment188
