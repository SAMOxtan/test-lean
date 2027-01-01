/-
  Round 252 (English). ITERATED GAP GAIN: THE LOGARITHMIC
  SUPPORT-COUNT FLOOR.

  Discharges the target 251 explicitly named as its next falsifiable
  step: iterate gap_two_single_gain251 (251.C) into a full theorem.
  252.B proves for all j, j <= suppCount P (doubleChain K j) under the
  eventual-carrier hypothesis; 252.C transfers the floor to larger
  windows. BACKWARD: 252.E gives a kernel-checked BLOCK predicate that
  satisfies the floor but violates the x2 gap at B=25, so the iteration
  is WEAKER than 251.B and author prediction P1 (gap constant < 2) is
  refuted (9th self-refutation). dr269's density ladder quantifies the
  distance from the necessary floor log2 X to the real prime density
  X/log X (216 / 241).

  dr269 (561 items / 0 intended refutations / 6 families) computed first;
  one verifier expectation defect corrected by the data. NO equivalence,
  NO conditional chain to Result2, NO new axiom, NO analytic input,
  NO Mathlib, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.IteratedGapGain252
import Rounds.Round251

namespace GoldbachATG.Rounds.Round252

open GoldbachATG.IteratedGapGain252
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.IndependentScale182
open GoldbachATG.UniformSizeBarrier197

def chain252 : List String :=
  ["attack 251's named next target: ITERATE the one-step doubling gain",
   "dr269 compute first: 561 items, 6 families, 0 intended refutations",
   "define doubleChain252 and prove step, >=K, >=linear by omega",
   "prove iterated_gap_gain252 (252.B): one call of 251.C per induction step",
   "prove iterated_gap_gain_monotone252 (252.C) via suppCount_mono251",
   "BACKWARD: build predBlock252 and certify 252.E (floor holds, x2 gap fails)",
   "record 9th author-prediction refutation (P1 gap constant < 2)",
   "native-decide densityLadder252 and Certificate252",
   "record the verifier expectation defect corrected by data in dr269 D",
   "Result2 / Result1 remain OPEN"]

theorem chain252_length : chain252.length = 10 := by native_decide

def Z252_IteratedGapGain : Prop :=
  (∀ (P : Nat → Bool) (K : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       ∀ j, j ≤ suppCount251 P (doubleChain252 K j)) ∧
  (∀ (P : Nat → Bool) (K j X : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       doubleChain252 K j ≤ X → j ≤ suppCount251 P X) ∧
  iterated_weaker_than_gap252 ∧ densityLadder252 ∧
  Certificate252 ∧ verdict252.length = 15 ∧ chain252.length = 10

theorem Z252_holds : Z252_IteratedGapGain := by
  exact ⟨iterated_gap_gain252, iterated_gap_gain_monotone252,
    iterated_weaker_than_gap252_holds, densityLadder252_holds,
    certificate252, verdict252_length, chain252_length⟩

end GoldbachATG.Rounds.Round252
