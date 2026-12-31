/-
  Round 245 (English). FOUR DIRECTIONS, FORWARD AND BACKWARD: THE
  WHOLE-MATRIX BARRIER AND THE PREDICATE-LAYER ENTRY. Self-initiated
  multi-direction round: (1) 242 gradient interference on the ROW
  spectrum; (2) Fubini / Gale-Ryser / joint reading; (3) 229-style
  cross-N row increments; (4) backward: what does 243/244's barrier
  really cover. dr262 (194 items / 15 intended refutations / 12
  families) settles all four. Kernel theorems: anyUpTo234_false_spec245,
  no_witness_of_no_hasWit245, entry_invariance245, row_invariance245,
  matrix_invariance245, matrix_function_invariant245 (ANY f of W),
  telescope245 (Int core). Certificate245 pins explicit values by
  native_decide. Honest correction: 244's row exact tap, computed from
  W, is ALSO blind; the only remaining entry is the predicate layer P.

  No theorem whose conclusion is Result2, no equivalence to Result2,
  no conditional typed-hypothesis chain to Result2, no new axiom, no
  analytic input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.MatrixBarrier245
import Rounds.Round244

namespace GoldbachATG.Rounds.Round245

open GoldbachATG.MatrixBarrier245

def chain245 : List String :=
  ["restate the purpose: an independent inequality, not more identities",
   "direction 1: move 242 interference to the row exact tap",
   "direction 2: conjunctive Fubini / Gale-Ryser / joint reading",
   "direction 3: cross-N signed increments, tested against the 232 telescope failure",
   "direction 4 backward: what does the barrier really cover",
   "dr262 compute first: 194 items, 15 intended refutations",
   "prove anyUpTo234_false_spec245 and no_witness_of_no_hasWit245",
   "prove entry/row/matrix invariance by real List induction",
   "prove matrix_function_invariant245 for ANY codomain (subsumes 243.E, 244.E)",
   "prove telescope245 in Int core (direction 3 closed)",
   "pin Certificate245 by native_decide",
   "correct 244's localisation: read P, not W",
   "Result2 / Result1 remain OPEN"]

theorem chain245_length : chain245.length = 13 := by native_decide

def Z245_MatrixBarrier : Prop :=
  (∀ (P : Nat → Bool) (N b : Nat) (Ps Qs : List Nat),
     (∀ q, q ∈ Qs → q ≤ b) →
     W245 (GoldbachATG.InformationBarrier243.restrict243 P N b) N Ps Qs =
       W245 P N Ps Qs) ∧
  (∀ (xs ys : List Nat), xs.length = ys.length →
     sumInt245 (signedDeltas245 xs ys) =
       Int.ofNat (natSum245 ys) - Int.ofNat (natSum245 xs)) ∧
  Certificate245 ∧ verdict245.length = 12 ∧ chain245.length = 13

theorem Z245_holds : Z245_MatrixBarrier := by
  exact ⟨matrix_invariance245, telescope245, certificate245,
    verdict245_length, chain245_length⟩

end GoldbachATG.Rounds.Round245
