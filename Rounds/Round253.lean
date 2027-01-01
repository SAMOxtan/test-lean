/-
  Round 253 (English). MARGIN EVOLUTION: FORWARD SQUEEZE AND BACKWARD
  INSUFFICIENCY.

  Studies the object 252 left unexamined: margin253(P,K,j) =
  suppCount P (doubleChain K j) - j. 253.A gives an EXACT interval
  decomposition; 253.B proves the margin recursion driven by excess
  gain; 253.G gives a constructive >= 1 gain per doubling. FORWARD:
  253.C refutes author prediction P1 (geometric margin does NOT force
  the x2 gap). BACKWARD: dense_carrier_mod4_253 and dense_not_eventual253
  are GENERAL kernel theorems showing that the dense q=1 mod 4 model
  has NO eventual carrier, so even the CONJUNCTION of 251.B and a
  geometric margin is insufficient -- a theorem-level closing of the
  margin engine, not an explanation article.

  dr270 (1344 items / 0 intended refutations / 6 families) computed
  first; one verifier DESIGN defect corrected by the data (GEOBLOCK's
  margin oscillates, replaced by GEOLAC). Axiom-budget audit records
  documented facts from history.md and the test-lean README only, with
  no new mathematical claim.

  NO equivalence, NO conditional chain to Result2, NO new axiom, NO
  analytic input, NO Mathlib, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.MarginEvolution253
import Rounds.Round252

namespace GoldbachATG.Rounds.Round253

open GoldbachATG.MarginEvolution253
open GoldbachATG.IteratedGapGain252
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.IndependentScale182
open GoldbachATG.UniformSizeBarrier197

def chain253 : List String :=
  ["study the MARGIN above 252.B's floor, not an eighth necessary condition",
   "dr270 compute first: 1344 items, 6 families, 0 intended refutations",
   "define intervalCount253 and prove suppCount_add_interval253 (253.A)",
   "define margin253 and prove interval_gain_ge_one253 (253.G)",
   "prove margin_step253 (253.B) using 252.B and 253.A",
   "prove dense_carrier_mod4_253 and dense_not_eventual253 (253.D, GENERAL)",
   "certify forward_refutation253 (253.C, P1 refuted) by native_decide",
   "certify backward_insufficiency253 (253.D.2, P2 survives) by native_decide",
   "record the verifier design defect and the axiom-budget audit",
   "Result2 / Result1 remain OPEN"]

theorem chain253_length : chain253.length = 10 := by native_decide

def Z253_MarginEvolution : Prop :=
  (∀ (P : Nat → Bool) (lo c : Nat),
     suppCount251 P (lo + c) =
       suppCount251 P lo + intervalCount253 P lo c) ∧
  (∀ (P : Nat → Bool) (K j : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       margin253 P K (j + 1) = margin253 P K j +
         (intervalCount253 P (doubleChain252 K j)
           (doubleChain252 K j + 2) - 1)) ∧
  (∀ K : Nat, ¬ (∀ k, K ≤ k → 0 < row197 predDense253 k (k + 1))) ∧
  forward_refutation253 ∧ backward_insufficiency253 ∧
  Certificate253 ∧ verdict253.length = 15 ∧ chain253.length = 10

theorem Z253_holds : Z253_MarginEvolution := by
  exact ⟨suppCount_add_interval253, margin_step253,
    dense_not_eventual253, forward_refutation253_holds,
    backward_insufficiency253_holds, certificate253,
    verdict253_length, chain253_length⟩

end GoldbachATG.Rounds.Round253
