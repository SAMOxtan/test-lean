/-
  Round 248 (English). THE JOIN: 219.C'S UNBOUNDED STATE INJECTION
  STRICTLY BEYOND THE FINITE-STATE READER CLASS.

  247 localised the open lemma three ways but did not join them. This
  round joins (ii) finite-state readers and (iii) 219.C unbounded state
  into a POSITIVE theorem (248.D state_injection_beyond248), generalises
  247.E's pigeonhole from <= 2 to <= 3 states (248.B), and certifies
  backward that a constant relative-model alphabet separates nothing
  (248.E). 247.B's criticality is explicitly NOT discharged (dr265 F).

  dr265 (18172808 items / 0 intended refutations / 6 families) computed
  first: general pigeonhole checked on 1054472 DFAs (S=2,3,4) with ZERO
  violations; the injected alphabet separates 9/9 collapsed pairs at
  S=2 and 2/2 at S=3.

  NO new axiom, NO analytic input, NO Mathlib, NO equivalence, NO
  conditional chain to Result2, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.UnboundedState248
import Rounds.Round247

namespace GoldbachATG.Rounds.Round248

open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246

def chain248 : List String :=
  ["refuse a fourth localisation; JOIN (ii) and (iii) of 247",
   "dr265 compute first: 18172808 items, 1054472 DFAs, zero pigeonhole violations",
   "248.A prove stateAt_lt248 by real induction on the DFA invariant",
   "248.B generalise the pigeonhole from <= 2 to <= 3 states",
   "248.C package 219.C as an injective external state alphabet",
   "248.D prove state_injection_beyond248 (THE POSITIVE JOIN)",
   "248.E backward: constant model alphabet separates nothing",
   "248.F native-decide dr265's explicit values; criticality NOT discharged",
   "Result2 / Result1 remain OPEN"]

theorem chain248_length : chain248.length = 9 := by native_decide

def Z248_UnboundedState : Prop :=
  (∀ d : DFA247, ∀ L, stateAt248 d L < d.states) ∧
  (∀ d : DFA247, d.states ≤ 3 →
     ∃ a b, a < b ∧ b ≤ 3 ∧
       stateAt248 d a = stateAt248 d b ∧
       frontState247 3 (a + 1) ≠ frontState247 3 (b + 1)) ∧
  (∀ a b, fakeSeparates248 a b = false) ∧
  Certificate248 ∧ verdict248.length = 12 ∧ chain248.length = 9

theorem Z248_holds : Z248_UnboundedState := by
  exact ⟨stateAt_lt248, state_injection_beyond248,
    fake_alphabet_collapses248, certificate248,
    verdict248_length, chain248_length⟩

end GoldbachATG.Rounds.Round248
