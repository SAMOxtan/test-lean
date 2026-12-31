/-
  Round 247 (English). REVERSING 246: A SUFFICIENCY ROUTE, CRITICALITY
  OF THE CARRIER, FINITE-STATE READERS STRICTLY BEYOND THE PREFIX
  BARRIER, AND EUCLID-SUPPLIED UNBOUNDED STATE.

  Does NOT extend 246's barrier verdict. 247.A uses carrier_mono246 in
  the FORWARD direction as a sufficient condition for Goal246. 247.B
  certifies criticality (a genuine subpredicate with zero carrier).
  247.C/D: prefix readers embed into finite-state readers, and an
  explicit 2-state DFA separates streams that every 2-prefix reader sees
  identically -- POSITIVE information gain, strictly beyond 246.D.
  247.E: pigeonhole periodicity on the 1-loop (backward scope).
  247.F: front_batch_injective219 (219.C) plus omega give an UNBOUNDED
  CONSTRUCTIVE state supply already inside the corpus.

  dr264 (753917 items / 6 intended refutations / 8 families) computed
  first and REFUTED two predictions of the author: P1 (a strict
  subpredicate supplies the carrier) and P2 (pumping collapses all DFAs).
  One verifier defect (function used before definition) recorded and
  fixed.

  NO new axiom, NO analytic input, NO Mathlib, NO new equivalence
  claimed as breakthrough, NO conditional chain to Result2, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.StateGrowth247
import Rounds.Round246

namespace GoldbachATG.Rounds.Round247

open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.IndependentScale182

def chain247 : List String :=
  ["reverse 246: read 246.B monotonicity FORWARD",
   "dr264 compute first, 753917 items, refute author predictions P1 and P2",
   "prove subpredicate_sufficiency247 (sufficient condition, not equivalence)",
   "certify criticality247 by native_decide",
   "define DFA247 / run247 / dfaValue247 / prefixReader247",
   "prove prefix_reader_is_dfa247 and beyond_prefix247",
   "prove dfa_periodic_on_ones247 by pigeonhole",
   "cite 219.C as frontStates_distinct247 and prove euclid_state_growth247",
   "localise the 246 open lemma as an unbounded supply for a critical predicate",
   "Result2 / Result1 remain OPEN"]

theorem chain247_length : chain247.length = 10 := by native_decide

def Z247_StateGrowth : Prop :=
  (∀ (Pm : Nat → Bool),
     (∀ p, Pm p = true → primePred182 p = true) →
     (∃ K, ∀ k, K ≤ k →
       GoldbachATG.Result2Frontier246.Carrier246 Pm k) →
     GoldbachATG.Result2Frontier246.Goal246) ∧
  CriticalCertificate247 ∧
  (take246 2 streamA247 = take246 2 streamB247 ∧
   dfaValue247 witnessDFA247 streamA247 ≠ dfaValue247 witnessDFA247 streamB247) ∧
  (∀ B, ∃ n, 2 ≤ n ∧ B ≤ stateCount247 n) ∧
  verdict247.length = 13 ∧ chain247.length = 10

theorem Z247_holds : Z247_StateGrowth := by
  exact ⟨subpredicate_sufficiency247, criticality247,
    ⟨beyond_prefix247.1, beyond_prefix247.2.2⟩,
    euclid_state_growth247, verdict247_length, chain247_length⟩

end GoldbachATG.Rounds.Round247
