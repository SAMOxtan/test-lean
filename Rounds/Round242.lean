/-
  Round 242 (English). A NEW ARITHMETIC INFORMATION SOURCE:
  FIRST-ORDER CAPACITY-GRADIENT INTERFERENCE. Self-initiated: instead of
  supplying 241's missing 1/log pi upper bound by analytic input, we
  CHANGE THE COUNTING OBJECT from zeroth-order capacity to the
  first-order SIGNED GRADIENT SPECTRUM on the prime-position axis
  (EMW first-order lift, length-two Witt carry, SAC 13.7 local layers).
  dr259 (99 items + 11-row alignment, 0 failures) shows both relative
  models monotone with ZERO reversals at all 11 computable points while
  the true predicate has up to 18; accumulated magnitude does NOT
  separate, so the new variable is sign-reversal structure.

  General unconditional theorems: grad_lower242, monotone_telescope242,
  monotone_zero_changes242, reversal_witness242, acc_ge_telescope242,
  interference242. Pure Nat, real induction, no classical logic.

  No theorem whose conclusion is Result2, no equivalence to Result2, no
  conditional typed-hypothesis chain to Result2, no new axiom, no analytic
  input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.GradientInterference242
import Rounds.Round241

namespace GoldbachATG.Rounds.Round242

open GoldbachATG.GradientInterference242

def chain242 : List String :=
  ["refuse 241's framing: do NOT import a 1/log pi upper bound",
   "close-read EMW first-order lift, abs CRT spacing, Witt carry, SAC 13.7",
   "define gradSigns242 / signChanges242 / gradList242 / weightSpec242",
   "dr259: monotone relative models => 0 reversals at all 11 points",
   "true predicate up to 18 reversals; acc/sumcap does NOT separate",
   "identify sign-reversal structure as the NEW predicate-sensitive variable",
   "find and CORRECT a false statement: exact telescope fails ([1,5,2])",
   "prove grad_lower242, monotone_telescope242, monotone_zero_changes242",
   "prove reversal_witness242 constructively (no by_contra)",
   "prove acc_ge_telescope242 and interference242",
   "pin dr259 separation by native_decide",
   "Result2 / Result1 remain OPEN"]

theorem chain242_length : chain242.length = 12 := by native_decide

def Z242_GradientInterference : Prop :=
  (∀ (cs : List Nat),
     cs.headD 0 - last242 cs ≤
       GoldbachATG.ExclusionCapacity236.sumList236 (gradList242 cs)) ∧
  (∀ (cs : List Nat), allMonotone242 cs = true →
     GoldbachATG.ExclusionCapacity236.sumList236 (gradList242 cs) =
       cs.headD 0 - last242 cs) ∧
  (∀ (cs : List Nat),
     (∀ p, p ∈ pairs242 cs → p.2 ≤ p.1) →
     signChanges242 (gradSigns242 cs) = 0) ∧
  (∀ (cs : List Nat), 0 < signChanges242 (gradSigns242 cs) →
     ∃ (u v : Nat), (u, v) ∈ pairs242 cs ∧ u < v) ∧
  (∀ (cs : List Nat),
     cs.headD 0 - last242 cs ≤
       GoldbachATG.ExclusionCapacity236.sumList236 (gradList242 cs)) ∧
  Certificate242 ∧
  verdict242.length = 14 ∧
  chain242.length = 12

theorem Z242_holds : Z242_GradientInterference := by
  exact ⟨grad_lower242, monotone_telescope242,
    monotone_zero_changes242, reversal_witness242,
    acc_ge_telescope242, certificate242,
    verdict242_length, chain242_length⟩

end GoldbachATG.Rounds.Round242
