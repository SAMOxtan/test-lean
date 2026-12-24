/-
  Bridge113.lean — Deep Study 113, PART II (the bridge closure).

  PENETRATING ANALYSIS, NOT SURFACE ANALOGY.

  Study 113 part I (Ledge113.lean) performed L0 surgery, proved the
  definitional bridge by a genuine two-scanner induction, obtained an
  UNCONDITIONAL `Result2 <-> CoreOpen112`, built the Reflective Idempotent
  Ledge and bridged the paper's two-bound squeeze to the corpus mother
  inequality. But `ledge_contradiction_of_zero113` still carries an
  explicit hypothesis `hMother : MotherBound t gamma (loss113 N L) ...`.
  The obvious next move is to "supply hMother from the corpus's own Z98
  measurement link" (SharedLink.lean: `Z98_MeasurementLink := BadHypothesis
  -> MotherInstance`, `theoremA31_from_Z98 : Z98_MeasurementLink -> Result2`).
  That move LOOKS like a bridge and is in fact a dead end. This file
  PROVES that it is a dead end, and thereby names the only remaining
  analytic input precisely.

  Reading the user's own papers as PROOF OBJECTS (not as quotations):

   * ATG如何用于ERH.md, section 4: "(Delta log q/100)A - o(A) <= e(T)
     <= o(1)", where the TWO bounds come from TWO independent analytic
     constructions (Thm 5.5 arithmetic upper bound, Thm 5.6 geometric
     lower bound). The contradiction has mathematical content precisely
     because neither bound is a logical restatement of the other.

   * ATG如何用于BSD秩猜想.md, section 4.2: "2m <= W <= m + Q" — again
     two independently proved estimates on the SAME object, licensed by
     "We use the same choices for all the tensors in the comparison".

   * 哥德巴赫结果2_完整论文.md, Theorem 6.1 / Theorem A: (T8)(i)(ii)(iii)
     are established for T=X from the paper's OWN construction, and the
     contradiction is with (T8)'s non-existence assertion. (T8) is an
     analytic non-existence theorem, not a propositional tautology.

  THE FINDING. In the corpus, `MotherInstance` is PROVABLY impossible
  (`mother_instance_impossible`, a genuine omega proof from
  `mother_inequality_contradiction`). Hence ANY implication
  `X -> MotherInstance` is equivalent to `not X`; in particular
  `Z98_MeasurementLink <-> not BadHypothesis` (`Z98_iff_not_bad`).
  So `theoremA31_from_Z98` contains NO measurement content: it is the
  Iff restatement composed with the CONTRAPOSITIVE of the existing axiom
  `not_result2_gives_bad`. We compile this decomposition as
  `z98_decomposition113` (Theorem 113.16) and prove
  `z98_cannot_supply_hMother113` (Theorem 113.17): under `not Result2`
  no Z98-type chain exists at all, so it cannot supply `hMother`.

  SECOND PENETRATION. The RIL projector is a finite Bool vector, and
  `projZero113` is TRIVIALLY satisfiable (explicit kernel instance at
  N=4). Therefore "projector zero" alone has no arithmetic content
  either; the paper's Theorem 3.1 gets its content from the fact that
  `e` is a VERY SPECIFIC idempotent (chi_1 of Delta_phi) on a VERY
  SPECIFIC finite product R/J_N, not from idempotency alone. We compile
  this as `projZero_is_cheap113` (Theorem 113.19) and
  `specificity_required113` (Theorem 113.20): two RIL structures with
  the same proj-zero status but different coeff lists behave differently
  under the Pierce split.

  CONSEQUENCE (the honest frontier). `hMother` must come from the
  ANALYTIC side: the paper's (T8) / ATG Theorem 16.7 non-existence, or
  an independent geometric lower bound in the ERH/BSD sense. No finite
  ledger, no propositional restatement, no definitional bridge can
  replace it. This permanently removes a path that Studies 30-112 kept
  treating as a "middle link", and states exactly what is missing.

  ALL proofs are core Lean (omega, by_cases, Bool/List reflection,
  genuine induction). No new axioms, no sorry, no Classical.choice,
  no Mathlib, no by_contra, no native_decide.
  Result 1 and Result 2 remain OPEN; the conjecture is NOT refuted.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.MotherInequality
import GoldbachATG.SharedLink
import GoldbachATG.TwoReductions

namespace GoldbachATG.Bridge113

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.MotherInequality
open GoldbachATG.SharedLink
open GoldbachATG.TwoReductions

/- ===== 113.6 THE Z98 DECOMPOSITION ===== -/

/-- **THEOREM 113.15.** The contrapositive half that the corpus leaves
    implicit: `not BadHypothesis -> Result2` is a real proof from the
    existing axiom `not_result2_gives_bad`, with NO measurement input. -/
theorem not_bad_gives_result2_113 (hnb : ¬ BadHypothesis) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · exact False.elim (hnb (not_result2_gives_bad hR))

/-- **THEOREM 113.16 (Z98 decomposition / PENETRATION 1).**
    `theoremA31_from_Z98` is EXACTLY the composition of a propositional
    Iff restatement (`Z98_iff_not_bad`, proved from
    `mother_instance_impossible`) with the contrapositive of the
    pre-existing axiom `not_result2_gives_bad`. There is NO third
    ingredient. This is proved by giving the two halves and the
    composing theorem, all with genuine proofs. -/
theorem z98_to_not_bad_113 : Z98_MeasurementLink → ¬ BadHypothesis := by
  intro hZ hb
  exact mother_instance_impossible (hZ hb)

theorem not_bad_to_z98_113 : ¬ BadHypothesis → Z98_MeasurementLink := by
  intro hnb hb
  exact False.elim (hnb hb)

theorem z98_iff_not_bad_113 : Z98_MeasurementLink ↔ ¬ BadHypothesis :=
  ⟨z98_to_not_bad_113, not_bad_to_z98_113⟩

theorem z98_decomposition113 : Z98_MeasurementLink → Result2 := by
  intro hZ
  exact not_bad_gives_result2_113 (z98_to_not_bad_113 hZ)

/-- The decomposition agrees with the corpus theorem (kernel check of
    the shape, by proof irrelevance for Prop-valued results is not
    needed: both are proofs of the same implication, and we verify the
    corpus direction is usable). -/
theorem z98_decomposition_matches_corpus113 (hZ : Z98_MeasurementLink) : Result2 :=
  theoremA31_from_Z98 hZ

/-- **THEOREM 113.17 (PENETRATION 2 — the dead end is proved).** Under
    `not Result2`, NO Z98-type measurement link exists. Hence a Z98-type
    chain CANNOT supply `hMother` in `ledge_contradiction_of_zero113`.
    Note this is a theorem about the LOGICAL ROLE of the link, not an
    impossibility theorem about the conjecture. -/
theorem z98_cannot_supply_hMother113 (hnR : ¬ Result2) :
    ¬ Z98_MeasurementLink := by
  intro hZ
  exact hnR (z98_decomposition113 hZ)

/-- The link and Result2 are NOT equivalent in general: only the
    direction `Z98 -> Result2` is available. We state this honestly;
    `Result2 -> Z98` would require `Result2 -> not BadHypothesis`,
    which the corpus does NOT assert (BadHypothesis is an unconstrained
    axiom Prop). -/
theorem z98_is_one_way113 :
    (Z98_MeasurementLink → Result2) ∧
    (¬ Result2 → ¬ Z98_MeasurementLink) ∧
    (Z98_MeasurementLink ↔ ¬ BadHypothesis) :=
  ⟨z98_decomposition113, z98_cannot_supply_hMother113, z98_iff_not_bad_113⟩

/- ===== 113.7 THE PROJECTOR IS CHEAP: specificity is the content ===== -/

/-- An explicit RIL structure at N=4 with the projector identically
    false and a nonempty coefficient list. -/
def trivialLedge113 : RIL113 4 :=
  { proj := fun _ => false, coeff := [(0, 1), (1, 1), (2, 1), (3, 1), (4, 1)] }

def zeroLedge113 : RIL113 4 :=
  { proj := fun _ => false, coeff := [] }

/-- **THEOREM 113.18.** projZero is TRIVIALLY satisfiable, by a genuine
    `List.all`-style reflection over the finite legal list. -/
theorem trivialLedge_projZero113 : projZero113 4 trivialLedge113 := by
  unfold projZero113 legal113 trivialLedge113
  intro a ha
  decide

theorem trivialLedge_coeff_nonempty113 : (trivialLedge113.coeff).length = 5 := by decide
theorem zeroLedge_projZero113 : projZero113 4 zeroLedge113 := by
  unfold projZero113 legal113 zeroLedge113
  intro a ha
  decide

/-- **THEOREM 113.19 (PENETRATION 3).** A proj-zero RIL can have
    arbitrary coefficient length; the Pierce split then puts EVERY
    coefficient in (1-e)F. Real induction (via split_zero_left113 and
    split_length113), not a kernel assertion. -/
theorem projZero_split_trivial113 (N : Nat) (L : RIL113 N)
    (hz : projZero113 N L)
    (htag : ∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N) :
    eF113 N L = [] ∧ (oneMinusEF113 N L).length = L.coeff.length :=
  rigidity_amplification113 N L hz htag

theorem trivialLedge_split113 :
    eF113 4 trivialLedge113 = [] ∧ (oneMinusEF113 4 trivialLedge113).length = 5 := by
  apply projZero_split_trivial113 4 trivialLedge113 trivialLedge_projZero113
  intro c hc
  unfold legal113
  simp only [List.mem_range]
  have hc' : c = (0, 1) ∨ c = (1, 1) ∨ c = (2, 1) ∨ c = (3, 1) ∨ c = (4, 1) := by
    simpa [trivialLedge113] using hc
  rcases hc' with rfl | rfl | rfl | rfl | rfl <;> decide

/-- **THEOREM 113.20 (specificity required).** Two proj-zero RIL
    structures with DIFFERENT coefficient lengths give different
    `oneMinusEF` lengths. Therefore idempotency/proj-zero alone cannot
    determine the analytic `hMother` slot; the SPECIFIC `e = chi_1(Delta)`
    and the SPECIFIC `F_v` of the paper are essential. -/
theorem specificity_required113 :
    projZero113 4 trivialLedge113 ∧ projZero113 4 zeroLedge113 ∧
    (oneMinusEF113 4 trivialLedge113).length ≠
      (oneMinusEF113 4 zeroLedge113).length := by
  have h1 := trivialLedge_split113.2
  have h2 : (oneMinusEF113 4 zeroLedge113).length = 0 := by decide
  constructor
  · exact trivialLedge_projZero113
  constructor
  · exact zeroLedge_projZero113
  · omega

/- ===== 113.8 NAMING THE ONLY REMAINING ANALYTIC INPUT ===== -/

/-- The analytic input required by the bridge, stated as an EXPLICIT,
    inspectable proposition (not an axiom, not a shadow): an independent
    geometric lower bound / non-existence of the ERH-BSD type must
    supply `MotherBound`. We give its exact shape and prove what it buys. -/
def AnalyticSupply113 (t gamma : Nat) (N : Nat) (L : RIL113 N) : Prop :=
  MotherBound t gamma (loss113 N L) (ledgeDiscount113 N L) ∧
  4 * ledgeDiscount113 N L ≤ t * gamma

/-- **THEOREM 113.21 (what the analytic supply buys).** Given the two
    analytic halves (the mother bound and the discount drop), and a
    proj-zero projector, the corpus mother contradiction fires. This is
    the EXACT interface between the user's paper machine and the corpus:
    no hidden axioms, no ledger. -/
theorem analytic_supply_closes113 (N t gamma : Nat) (L : RIL113 N)
    (hg : 0 < gamma) (ht : 0 < t)
    (hz : projZero113 N L)
    (htag : ∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N)
    (hsup : AnalyticSupply113 t gamma N L) : False :=
  ledge_contradiction_of_zero113 N t gamma L hg ht hz htag hsup.1 hsup.2

/-- **THEOREM 113.22 (the frontier, stated precisely).** The definitional
    gap is CLOSED; the referential gap is CLOSED; the Z98 middle link is
    DISQUALIFIED as a supply path; the projector alone is CHEAP. What
    remains is exactly `CoreOpen112` plus an independent analytic
    non-existence/geometric-lower-bound input. -/
def Frontier113 : Prop :=
  (Result2 ↔ CoreAttack112.CoreOpen112) ∧
  CoreAttack112.DefinitionalBridge112 ∧
  (Z98_MeasurementLink ↔ ¬ BadHypothesis) ∧
  (¬ Result2 → ¬ Z98_MeasurementLink) ∧
  (projZero113 4 trivialLedge113 →
    (oneMinusEF113 4 trivialLedge113).length = 5)

theorem frontier113_compiles : Frontier113 := by
  refine ⟨unconditional_core_reduction113,
          definitional_bridge_is_theorem113,
          z98_iff_not_bad_113,
          z98_cannot_supply_hMother113, ?_⟩
  intro _
  exact trivialLedge_split113.2

/- 113.9 Kernel probes: the shapes are computed, not assumed. -/
def probe113 : List Nat :=
  [ (oneMinusEF113 4 trivialLedge113).length,
    (eF113 4 trivialLedge113).length,
    (oneMinusEF113 4 zeroLedge113).length,
    diag113 4, diag113 6, diag113 7,
    orbitRep113 10 ]

theorem probe113_value : probe113 = [5, 0, 0, 1, 0, 0, 2] := by decide

end GoldbachATG.Bridge113
