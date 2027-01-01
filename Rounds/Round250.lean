/-
  Round 250 (English). FINITE-SUPPORT NECESSITY: WHAT SHAPE A RESULT2
  WITNESS MUST HAVE.

  Does NOT add a fifth localisation of the open item. Asks the
  structural question: what shape must a predicate have if its carrier
  is EVENTUAL? 250.A proves a finite-support predicate has ZERO carrier
  beyond max(supp); 250.G proves NO finite-support predicate can witness
  Goal246; 250.B proves an eventual evolving family MUST have UNBOUNDED
  support; 250.C forces the critical schedule 2n(k)+1 < k+1 for 219.C
  families; 250.D shows the supply is then LINEAR <= window.

  dr267 (15208 items / 0 intended refutations / 6 families) computed
  first: 0 bound violations on n=2..8, 0 schedule violations, cross-class
  union U_8 gives 247 hits but dies by 250.A. One verifier expectation
  defect recorded and corrected; prediction P2 survived, P3 killed by
  theorem.

  NO new axiom, NO analytic input, NO Mathlib, NO equivalence, NO
  conditional chain to Result2, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.FiniteSupportNecessity250
import Rounds.Round249

namespace GoldbachATG.Rounds.Round250

open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.IndependentScale182
open GoldbachATG.UniformSizeBarrier197

def chain250 : List String :=
  ["ask the structural question: what shape must an eventual-carrier predicate have",
   "dr267 compute first: 15208 items, 6 families, 0 intended refutations",
   "prove atom_zero_or_one250 and atom_one_spec250",
   "prove row_zero_of_no_atom250 and row_pos_exists_atom250 by real induction",
   "prove finite_support_atom_zero250 (omega on Nat subtraction)",
   "prove finite_support_carrier_zero250 (250.A) and finite_support_cannot_witness250 (250.G)",
   "prove unbounded_support_necessary250 (250.B)",
   "prove injected_schedule_necessary250 (250.C) and injected_supply_le_window250 (250.D)",
   "native-decide Certificate250 pinning dr267 values",
   "record prediction P2 survived, P3 killed by theorem, one verifier defect corrected",
   "Result2 / Result1 remain OPEN"]

theorem chain250_length : chain250.length = 11 := by native_decide

def Z250_FiniteSupportNecessity : Prop :=
  (∀ (P : Nat → Bool) (B k : Nat),
     (∀ q, 1 ≤ q → P q = true → q ≤ B) → B ≤ k →
       row197 P k (k + 1) = 0) ∧
  (∀ (P : Nat → Bool) (B : Nat),
     (∀ q, 1 ≤ q → P q = true → q ≤ B) →
       ¬ ∃ K, ∀ k, K ≤ k → 0 < row197 P k (k + 1)) ∧
  (∀ (P : Nat → Nat → Bool) (K : Nat),
     (∀ k, K ≤ k → varCarrier249 P k) →
       ∀ B, ∃ k q, K ≤ k ∧ P k q = true ∧ B < q) ∧
  (∀ n k, 2 * n + 1 < k + 1 → 2 * n + 2 ≤ k + 1) ∧
  Certificate250 ∧ verdict250.length = 14 ∧ chain250.length = 11

theorem Z250_holds : Z250_FiniteSupportNecessity := by
  exact ⟨(fun P B k hB hk => finite_support_carrier_zero250 P B k hB hk),
    finite_support_cannot_witness250, unbounded_support_necessary250,
    injected_supply_le_window250, certificate250,
    verdict250_length, chain250_length⟩

end GoldbachATG.Rounds.Round250
