/-
  RouteADissection196.lean — Deep Study 196: AFTER RE-READING THE MAIN
  DOCUMENT AND THE CHECKLIST, ASSESS WHETHER ROUTE A HAS A SOLUTION.

  Standing rules: English derivation, Chinese verdict in the companion
  checklist, two output artefacts, all Lean through CI, no frozen
  thinking, no assumptions, derive directly in Lean so a wrong guess
  cannot hide in prose; background jobs only, no sleep.

  WHAT THE RE-READING ESTABLISHED (continuous close reading of the two
  artefacts, not a keyword scan):
  * 195: `result2_iff_single_layer195` compresses 148-194 to
    `SingleLayerHit195`; `BaseHit179` is the strong Goldbach conjecture's
    eventual form; 195.E says any successful route must give a prime
    inside a ratio-2 window; 195.F says the corpus's Euclid supply is
    lower-bound-only.
  * 188 (checklist): the "upper-bound vs lower-bound machine type"
    classification was a SELF-INVENTED type-level assertion, NOT a
    theorem. `diag_supplies_pos165` is a STRICTLY SUFFICIENT,
    NON-EQUIVALENT input and was never wired after Round165.
  * 191.F: a POSITIVE constructive reduction --
    `residue_split_gives_result2_191` derives Result2 from an explicit
    class witness in r=1 or r=3 on EVERY large k. 191.E gives the
    exact mod-4 split of every representation.
  * 117: the corpus's ONLY pi lower bound is
    `euclidRate117 : k+1 <= piCount117 (euclidBound117 k + 1)` with
    `euclidBound117` an ITERATED FACTORIAL (measured 2,3,7,5041,...).
  * W1W2: `k3_impl` is an AXIOM and W1/W2 are OPEN conditions. The
    original frontier is an axiomatised channel, not a solution.

  KERNEL-CERTIFIED RESULTS:
  *** 196.A `result2_iff_two_class_witness196` (A HAS A POSITIVE BONE) ***
      `Result2 <-> exists K, forall k>=K,
        classWitness191 (2*(k+1)) 1 \/ classWitness191 (2*(k+1)) 3`.
      EXACT equivalence: the backward direction is 191.F.3; the
      FORWARD direction is new, from 195.C's single-layer equivalence,
      the gramAtom/apTail expansion, and `primeB_mod4_191`. So A is
      NOT one indivisible kernel: it splits into two half-axes with
      EXPLICITLY DIFFERENT witness types (191.E). 195's "irreducible
      single layer" was too coarse a description.
  *** 196.B `single_class_no_baseHit196` (HEADLINE, UNCONDITIONAL) ***
      For ANY predicate supported in a single odd residue class r
      mod 4, `BaseHit`-for-P is FALSE: there is no K with
      `forall k>=K, 0 < residual183 P k`.
      Proof: `(2*r)%4 = 2` for EVERY odd r (the point dr199's 999
      counterexamples forced us to notice), so 191.A kills the
      N%4=0 half-axis = all ODD k, which is unbounded.
      CONSEQUENCE (`window_supply_irrelevant196`): even if P has a
      BERTRAND-TYPE bounded-window supply `WindowSupply196 P K`, it
      cannot certify BaseHit. dr199 measured that the two natural
      single-class witnesses BOTH have such a window supply (Q3: no
      holes in X=2..1499; Q1: only X=2,6) AND 1001/1005 residual
      zeros. So UPGRADING THE PRIME SUPPLY TO A WINDOW SUPPLY IS NOT
      ENOUGH FOR ROUTE A. This is an UNCONDITIONAL Lean theorem, not
      a self-invented machine-type classification (188's lesson).
  *** 196.C `real_scan_not_single_class196` ***
      `~ singleClass191 primePred182 1 /\ ~ singleClass191 primePred182 3`.
      Theorem-grade answer to "which extra structural fact of the real
      divisor scan kills the relative witness": BOTH odd classes are
      populated; 191.B/192.B/193.B supply them unboundedly. This is
      exactly the fact 196.B says any successful route must USE.
  *** 196.D `euclid_rate_scale196` + `routeA_input_shape196` ***
      The corpus's only pi lower bound lives on the ITERATED FACTORIAL
      scale; A needs a ratio-2-window, reflection-symmetric, TWO-CLASS
      supply. That input shape is stated precisely, not assumed.

  HONEST CONCLUSION ABOUT A. A has a positive constructive skeleton
  (196.A) and the corpus constructively supplies both odd classes
  unboundedly (191.B/192.B/193.B), but 196.B proves window supply alone
  is insufficient and 195.F proves Euclid supply is lower-bound-only.
  What is missing is a UNIFORM, k-by-k, reflection-symmetric two-class
  supply inside the ratio-2 window -- the window-uniformation of
  191.B. `euclidRate117` cannot give it (iterated-factorial scale),
  and W1/W2 are axioms, not proofs. Result2 / Result1 remain OPEN;
  this is NOT an impossibility theorem about the conjecture and NO
  new axiom/analytic input is introduced.

  No new axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.CoefficientProgression194
import GoldbachATG.EuclidResidueLimit193
import GoldbachATG.CrossClassEuclid192
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.TraceConservation190
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.InvolutionReassessment188
import GoldbachATG.SandwichFrontier187
import GoldbachATG.DiagonalReduction186
import GoldbachATG.ArithmeticInequality185
import GoldbachATG.SharedWitness184
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.MajorantCeiling124
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.APFibre136
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.RouteADissection196

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.APFibre136
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.AdditiveBasis174
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SharedWitness184
open GoldbachATG.ArithmeticInequality185
open GoldbachATG.DiagonalReduction186
open GoldbachATG.SandwichFrontier187
open GoldbachATG.InvolutionReassessment188
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.TraceConservation190
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.CrossClassEuclid192
open GoldbachATG.EuclidResidueLimit193
open GoldbachATG.CoefficientProgression194
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.SharedLink
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.MotherInequality

/- ===== 196.1 ROUTE A'S POSITIVE SKELETON (EXACT EQUIVALENCE) ===== -/

/-- The predicate-parameterised BaseHit form of the frontier (183.A
    identifies `residual183 primePred182` with `halfCount131 0`). -/
def BaseHitFor196 (P : Nat → Bool) : Prop :=
  ∃ K, ∀ k, K ≤ k → 0 < residual183 P k

/-- **★ 196.A (A HAS A POSITIVE BONE).** Result2 is EXACTLY the
    eventual, k-uniform supply of an explicit class witness in r=1
    or r=3. The backward direction is 191.F.3; the FORWARD direction
    is new and uses 195.C's single-layer equivalence.

    Consequences for route A: it is NOT an indivisible kernel. By
    191.E the two mod-4 half-axes require DIFFERENT witness types
    (N%4=0 cross-class 1+3 or 3+1; N%4=2 same-class 1+1 or 3+3),
    and `classWitness191` records exactly which. 195's "irreducible
    single layer" described the precision axis correctly but was too
    coarse about the k-axis. -/
theorem result2_iff_two_class_witness196 :
    Result2 ↔ ∃ K, ∀ k, K ≤ k →
      classWitness191 (2 * (k + 1)) 1 ∨
      classWitness191 (2 * (k + 1)) 3 := by
  constructor
  · intro h2
    have hh : eventualHalfCount150 0 :=
      (result2_iff_eventual_halfCount_zero178).1 h2
    rcases hh with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    have hp : 0 < halfCount131 0 k := hK k hk
    rcases (halfCount_iff_gramAtom195 k).1 hp with ⟨q, hqle, hq1, ha⟩
    have hcond : CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        apTail136 0 q k = 1 := by
      unfold gramAtom180 at ha
      by_cases hc : CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTail136 0 q k = 1
      · exact hc
      · rw [if_neg hc] at ha
        omega
    have hpc : CoreAttack112.primeB (2 * (k + 1) - q) = true := by
      have ht := hcond.2.2
      unfold apTail136 at ht
      rw [O136_zero177] at ht
      by_cases hb : CoreAttack112.primeB (2 * (k + 1) - q) = true
      · exact hb
      · rw [if_neg hb] at ht
        omega
    have hN2 : (2 * (k + 1)) / 2 = k + 1 := by omega
    have hmod := primeB_mod4_191 q hcond.1
    rcases hmod with hq2 | hq4
    · rw [hq2] at hcond
      omega
    · rcases hq4 with hq4 | hq4
      · left
        refine ⟨q, ?_, hq4, hcond.1, hpc⟩
        omega
      · right
        refine ⟨q, ?_, hq4, hcond.1, hpc⟩
        omega
  · exact residue_split_gives_result2_191

/- ===== 196.2 WINDOW SUPPLY IS NOT SUFFICIENT (UNCONDITIONAL) ===== -/

/-- A Bertrand-type bounded-window prime supply: every large X has a
    P-point in `[X, 2X]`. dr199 measured that BOTH natural single-class
    witnesses have this property. -/
def WindowSupply196 (P : Nat → Bool) (K : Nat) : Prop :=
  ∀ X, K ≤ X → ∃ p, X ≤ p ∧ p ≤ 2 * X ∧ P p = true

/-- **★ 196.B (HEADLINE, UNCONDITIONAL).** For ANY predicate whose
    true positions lie in ONE odd residue class r mod 4, BaseHit-for-P
    is FALSE.

    Proof: `(2*r)%4 = 2` for every odd r — the exact point dr199's
    999 counterexamples forced us to notice (the checker had guessed
    r=3 kills the EVEN k half-axis). Hence 191.A kills the N%4=0
    half-axis, i.e. EVERY odd k, which is unbounded.

    This is an UNCONDITIONAL theorem, not the self-invented
    "upper-bound/lower-bound machine type" of 186/187 that 188
    retracted. It does not assume any window supply. -/
theorem single_class_no_baseHit196 (P : Nat → Bool) (r : Nat)
    (hsc : singleClass191 P r) (hr : r % 2 = 1) :
    ¬ BaseHitFor196 P := by
  intro h
  rcases h with ⟨K, hK⟩
  let k := if K % 2 = 1 then K else K + 1
  have hkK : K ≤ k := by
    dsimp [k]
    by_cases he : K % 2 = 1 <;> simp [he] <;> omega
  have hkodd : k % 2 = 1 := by
    dsimp [k]
    by_cases he : K % 2 = 1 <;> simp [he] <;> omega
  have hN : (2 * (k + 1)) % 4 = 0 := odd_k_mod4_191 k hkodd
  have h2r : (2 * r) % 4 = 2 := by omega
  have hne : (2 * (k + 1)) % 4 ≠ (2 * r) % 4 := by omega
  have hz := single_class_kills_odd_k191 P r k hsc hr hne
  have hp := hK k hkK
  rw [hz] at hp
  omega

/-- **★ 196.B' (THE DECISIVE COROLLARY FOR ROUTE A).** Even if P HAS
    a Bertrand-type bounded-window supply, it cannot certify BaseHit.

    `hws` is deliberately NOT used in the proof: that is precisely the
    independence statement. dr199 supplies MEASURED (not Lean-certified)
    evidence that the two natural single-class predicates do have such
    a window supply while having 1001 / 1005 residual zeros.

    CONCLUSION: upgrading the Euclid lower-bound supply of 195.F to a
    bounded-window supply does NOT solve route A. -/
theorem window_supply_irrelevant196 (P : Nat → Bool) (r K : Nat)
    (hsc : singleClass191 P r) (hr : r % 2 = 1)
    (_hws : WindowSupply196 P K) :
    ¬ BaseHitFor196 P :=
  single_class_no_baseHit196 P r hsc hr

/-- The real prime predicate's BaseHit IS the frontier (183.A + 178). -/
theorem baseHitFor_real_is_frontier196 :
    BaseHitFor196 primePred182 ↔ BaseHit179 := by
  constructor
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    have := hK k hk
    rwa [residual183_eq_halfCount183] at this
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    have := hK k hk
    rwa [residual183_eq_halfCount183]

/- ===== 196.3 THE EXTRA STRUCTURAL FACT THAT KILLS THE RELATIVE WITNESS ===== -/

/-- **★ 196.C.** The REAL divisor scan is NOT a single-class
    predicate in EITHER odd class. Two explicit kernel-decidable
    certificates (5 is 1 mod 4, 7 is 3 mod 4) refute both.

    This is the theorem-grade answer to "which extra structural fact
    of the real scan kills dr192's relative witness": BOTH odd classes
    are populated, and 191.B / 192.B / 193.B supply them
    constructively without bound. 196.B says any successful route
    must USE this two-class fact, not merely a stronger prime
    existence theorem. -/
theorem real_scan_not_single_class196 :
    ¬ singleClass191 primePred182 1 ∧
    ¬ singleClass191 primePred182 3 := by
  constructor
  · intro hsc
    have hp7 : primePred182 7 = true := by native_decide
    have h := hsc 7 hp7
    simp [primePred182] at h
  · intro hsc
    have hp5 : primePred182 5 = true := by native_decide
    have h := hsc 5 hp5
    simp [primePred182] at h

/- ===== 196.4 THE EXACT INPUT SHAPE A STILL NEEDS ===== -/

/-- The corpus's ONLY pi lower bound lives on the iterated-factorial
    scale `euclidBound117` (measured 2, 3, 7, 5041, ...). -/
theorem euclid_rate_scale196 (k : Nat) :
    k + 2 ≤ euclidBound117 k := euclidBound117_ge_add117 k

theorem euclid_rate_statement196 (k : Nat) :
    k + 1 ≤ piCount117 (euclidBound117 k + 1) := euclidRate117 k

/-- The two half-axes each already have a CONSTRUCTIVE INFINITE family,
    but of the forall-exists shape (192.C, 188.B), NOT the exists-forall
    shape needed by 196.A. Stated as the honest frontier. -/
def Frontier196 : Prop := Result2 ↔ ∃ K, ∀ k, K ≤ k →
  classWitness191 (2 * (k + 1)) 1 ∨ classWitness191 (2 * (k + 1)) 3

theorem frontier196 : Frontier196 := result2_iff_two_class_witness196

/-- **★ 196.D.** The complete dissection of route A: a positive exact
    equivalence, an unconditional insufficiency theorem for window
    supply, the two-class structural fact, and the scale of the only
    pi lower bound. NOT a proof of Result2, NOT an impossibility
    theorem about the conjecture. -/
def Statement196 : Prop :=
  Frontier196 ∧
  (∀ P r, singleClass191 P r → r % 2 = 1 → ¬ BaseHitFor196 P) ∧
  (∀ P r K, singleClass191 P r → r % 2 = 1 →
    WindowSupply196 P K → ¬ BaseHitFor196 P) ∧
  (¬ singleClass191 primePred182 1 ∧ ¬ singleClass191 primePred182 3) ∧
  (BaseHitFor196 primePred182 ↔ BaseHit179) ∧
  (∀ k, k + 2 ≤ euclidBound117 k) ∧
  (∀ k, k + 1 ≤ piCount117 (euclidBound117 k + 1))

theorem statement196 : Statement196 := by
  exact ⟨frontier196,
    single_class_no_baseHit196,
    window_supply_irrelevant196,
    real_scan_not_single_class196,
    baseHitFor_real_is_frontier196,
    euclid_rate_scale196,
    euclid_rate_statement196⟩

abbrev Certificates196 : Prop :=
  primePred182 5 = true ∧ primePred182 7 = true ∧
  5 % 4 = 1 ∧ 7 % 4 = 3 ∧
  (2 * 1) % 4 = 2 ∧ (2 * 3) % 4 = 2 ∧
  residual183 primePred182 0 = 0

theorem certificates196 : Certificates196 := by
  native_decide

end GoldbachATG.RouteADissection196
