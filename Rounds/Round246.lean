/-
  Round 246 (English). RESULT2-ONLY: SHRINK THE TARGET TO A SINGLE OPEN
  LEMMA, THEN PROVE IT CANNOT BE SUPPLIED BY PREFIXES OR BY THE W SIDE.

  Scope change (user directive): Result1, U1/U2, effective N0 and finite
  verification are removed from this round's dependency graph. 246.A
  names the entire remaining goal by citing 226.E. Forward: atom/row/
  carrier monotonicity (246.B) and real_implies_allodd246 (246.C) show
  the Result2-only 0/1 carrier is TOO WEAK to carry primality
  information. Backward: prefix_blind246 and
  prefix_cannot_decide_eventual246 prove that no finite-prefix reader can
  certify the unbounded universal (227.F, 232(P1)). W side: 246.F cites
  245.F. dr263 (454 items, 1 intended refutation, 5 families) computed
  first; one verifier defect (divScan range) recorded and fixed.

  No new axiom, no analytic input, no Mathlib, no new conditional chain
  to Result2, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.Result2Frontier246
import Rounds.Round245

namespace GoldbachATG.Rounds.Round246

open GoldbachATG.Result2Frontier246

def chain246 : List String :=
  ["apply the scope change: Result2 only",
   "name the whole remaining goal by citing 226.E (246.A)",
   "dr263 compute first: 454 items, 1 intended refutation",
   "prove atom_mono246 and row_mono246 by real induction",
   "prove carrier_mono246: the 0/1 carrier is monotone hence weak",
   "prove real_implies_allodd246 from primeB_spec and parity",
   "prove prefix_blind246 and prefix_cannot_decide_eventual246",
   "cite 245.F as the W-side scope theorem (246.F)",
   "pin Certificate246 by native_decide",
   "collapse five historical faces onto ONE P-layer carrier",
   "Result2 / Result1 remain OPEN"]

theorem chain246_length : chain246.length = 11 := by native_decide

def Z246_Result2Frontier : Prop :=
  (Goal246 ↔ GoldbachATG.Result2) ∧
  (∀ (P P' : Nat → Bool), (∀ p, P p = true → P' p = true) →
     ∀ k, Carrier246 P k → Carrier246 P' k) ∧
  (∀ (f : List Bool → Bool) (B : Nat),
     (∀ s, f s = f (take246 B s)) →
     ¬ (∀ s, f s = true ↔ allOnes246 s = true)) ∧
  Certificate246 ∧ verdict246.length = 12 ∧ chain246.length = 11

theorem Z246_holds : Z246_Result2Frontier := by
  exact ⟨goal246_iff_result2, carrier_mono246,
    prefix_cannot_decide_eventual246, certificate246,
    verdict246_length, chain246_length⟩

end GoldbachATG.Rounds.Round246
