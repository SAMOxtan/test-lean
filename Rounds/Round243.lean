/-
  Round 243 (English). THE INFORMATION-ORTHOGONALITY BARRIER AND THE
  COUNTERFACTUAL MONOTONICITY TEST. Self-initiated continuation of 242:
  instead of another lemma, test the FALSIFIABLE ignition condition
  "Goldbach failure => monotone capacity spectrum" by constructing the
  counterfactual predicate restrict243 (witness-bearing candidates
  only), on which noRep243 is TRUE by a general theorem.

  dr260 (177 items / 0 failures) + dr260b (33 items, 6 intended
  counterexamples): the counterfactual spectrum equals the real one on
  all 11 points; 6 points have noRep TRUE AND non-monotone spectrum.

  Kernel theorems: anyUpTo234_of_true243, sumUpTo235_zero243,
  capacity_invariance243 (243.A), absent_zero243 (243.B),
  count_split243 (243.C), noRep_of_restrict243 (243.C'),
  caps_invariance243 (243.D), barrier243 (243.E, ANY capacity-spectrum
  function is blind to Goldbach positivity). Certificate243 pins the
  kernel counterexample by native_decide.

  No theorem whose conclusion is Result2, no equivalence to Result2,
  no conditional typed-hypothesis chain to Result2, no new axiom, no
  analytic input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.InformationBarrier243
import Rounds.Round242

namespace GoldbachATG.Rounds.Round243

open GoldbachATG.InformationBarrier243

def chain243 : List String :=
  ["refuse another capacity-side lemma: test the IGNITION condition instead",
   "construct restrict243 / absent243 / hasWit243 / noRep243 as decidable Bool objects",
   "dr260 + dr260b: counterfactual spectrum identical to real on 11 points",
   "6 points have noRep TRUE AND non-monotone spectrum -- ignition condition refuted",
   "prove anyUpTo234_of_true243 and sumUpTo235_zero243",
   "prove capacity_invariance243 and absent_zero243 (243.A/243.B)",
   "prove count_split243 and noRep_of_restrict243 (243.C/243.C')",
   "prove caps_invariance243 and barrier243 (243.D/243.E)",
   "pin the kernel counterexample by native_decide",
   "localise the surviving entry: absence-sensitive exact tap on the p-axis",
   "Result2 / Result1 remain OPEN"]

theorem chain243_length : chain243.length = 11 := by native_decide

def Z243_InformationBarrier : Prop :=
  (∀ (P : Nat → Bool) (N b q k : Nat), q ≤ b →
     GoldbachATG.ExclusionCapacity236.deg236 (restrict243 P N b) N q k =
       GoldbachATG.ExclusionCapacity236.deg236 P N q k) ∧
  (∀ (P : Nat → Bool) (N b q k : Nat), q ≤ b →
     GoldbachATG.ExclusionCapacity236.deg236 (absent243 P N b) N q k = 0) ∧
  (∀ (P : Nat → Bool) (N b k : Nat),
     count243 P k =
       count243 (restrict243 P N b) k + count243 (absent243 P N b) k) ∧
  (∀ (P : Nat → Bool) (N b k : Nat),
     noRep243 (restrict243 P N b) N k b = true) ∧
  (∀ (P : Nat → Bool) (N b k : Nat) (Q : List Nat),
     (∀ q, q ∈ Q → q ≤ b) →
     caps243 (restrict243 P N b) N k Q = caps243 P N k Q) ∧
  Certificate243 ∧ verdict243.length = 14 ∧ chain243.length = 11

theorem Z243_holds : Z243_InformationBarrier := by
  exact ⟨capacity_invariance243, absent_zero243, count_split243,
    noRep_of_restrict243, caps_invariance243, certificate243,
    verdict243_length, chain243_length⟩

end GoldbachATG.Rounds.Round243
