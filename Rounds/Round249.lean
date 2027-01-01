/-
  Round 249 (English). QUANTITATIVE CAPACITY GAP, AND THE
  CRITICAL-PREDICATE SUPPLY ATTACKED FORWARD AND BACKWARD.

  248 joined 247's (ii)+(iii) positively; the ONLY remaining open item
  is (i). This round attacks (i) with several directions and makes the
  join QUANTITATIVE. 249.B: the 219.C injected alphabet is a GENUINE
  prime subpredicate (front_minDiv_new219), not a shape law. 249.C:
  scale dilemma -- below 2n+1 the injected predicate is EMPTY. 249.D:
  evolving-predicate sufficiency (247.A generalised to P(k)). 249.F:
  forall S exists n, injected capacity 2n+2 strictly exceeds S with
  full injectivity (227.F direction realised POSITIVELY, stronger than
  248.D). 249.G: constant model separates nothing.

  dr266 (1478 items / 0 intended refutations / 7 families) computed
  first; one verifier defect, one computable-scale limit (n <= 8), and
  the 8th author-prediction refutation (weak positive capacity/carrier
  correlation, still never eventual) recorded. (i) NOT discharged.

  NO new axiom, NO analytic input, NO Mathlib, NO equivalence, NO
  conditional chain to Result2, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.QuantitativeGap249
import Rounds.Round248

namespace GoldbachATG.Rounds.Round249

open GoldbachATG.QuantitativeGap249
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.IndependentScale182

def chain249 : List String :=
  ["attack (i) directly, forward and backward, no fourth localisation",
   "dr266 compute first: 1478 items, 7 families, one verifier defect, one scale limit",
   "249.A prove inAlphabet_spec249 by real induction",
   "249.B prove predInj_sub249: injected alphabet is GENUINE prime subpredicate",
   "249.C prove predInj_false_below249 and injected_scale_dilemma249",
   "249.D prove var_sufficiency249 (evolving-predicate sufficient condition)",
   "249.E prove finite_state_alphabet_bound249",
   "249.F prove capacity_gap249 and gap_unbounded249 (QUANTITATIVE)",
   "249.G model contrast, Certificate249 by native_decide",
   "record 8th author-prediction refutation; (i) NOT discharged",
   "Result2 / Result1 remain OPEN"]

theorem chain249_length : chain249.length = 11 := by native_decide

def Z249_QuantitativeGap : Prop :=
  (∀ (n p : Nat), 2 ≤ n → predInj249 n p = true → primePred182 p = true) ∧
  (∀ (n k : Nat), 2 ≤ n → k + 1 ≤ 2 * n + 1 →
     ∀ q, q ≤ k + 1 → predInj249 n q = false) ∧
  (∀ S : Nat, ∃ n, 2 ≤ n ∧ S < 2 * n + 2 ∧
     (∀ u v, 1 ≤ u → u < v → v ≤ 2 * n + 2 →
       frontState247 n u ≠ frontState247 n v)) ∧
  Certificate249 ∧ verdict249.length = 13 ∧ chain249.length = 11

theorem Z249_holds : Z249_QuantitativeGap := by
  exact ⟨predInj_sub249, injected_scale_dilemma249, capacity_gap249,
    certificate249, verdict249_length, chain249_length⟩

end GoldbachATG.Rounds.Round249
