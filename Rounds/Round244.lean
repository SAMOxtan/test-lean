/-
  Round 244 (English). THE EXACT SCOPE OF THE INFORMATION BARRIER:
  COLUMN READINGS ARE BLIND, ROW EXACT TAPS ARE NOT. Self-initiated
  continuation: read the witness relation as a MATRIX and test
  invariants outside 243's column-sum class (determinant, 2-adic
  divisibility, rank mod 2, first-order diagonal lift). dr261/dr261b
  REFUTE the idea (det=0, c1=0, rank2 identical on the counterfactual
  predicate at all 11 points; the only separation came from injecting
  the target as diag(D)). The death is turned into kernel theorems:
  zeroRows_from_rowSums244, column_function_invariant244,
  cols_not_determine_rows244, rows_not_determine_cols244,
  barrier_scope244, lift_gain244. Certificate244 pins explicit 2x2
  witnesses by native_decide.

  No theorem whose conclusion is Result2, no equivalence to Result2,
  no conditional typed-hypothesis chain to Result2, no new axiom, no
  analytic input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.ConjunctiveReading244
import Rounds.Round243

namespace GoldbachATG.Rounds.Round244

open GoldbachATG.ConjunctiveReading244

def chain244 : List String :=
  ["question 243's own localisation: absent243 IS the target, merely renamed",
   "identify the surviving asset: the precise function-class boundary",
   "propose matrix invariants outside the column-sum class (det, 2-adic, rank2, lift)",
   "dr261: fix the Lagrange c1 division-by-zero verifier defect",
   "dr261b: fix row re-selection and witness-bound defects; test with FIXED row indices",
   "REFUTE the idea: det=0, c1=0, rank2 identical at all 11 points",
   "reject the diag(D) separation as target injection, not progress",
   "prove zeroRows_from_rowSums244 and column_function_invariant244",
   "prove cols_not_determine_rows244 and rows_not_determine_cols244 by explicit 2x2 witnesses",
   "package barrier_scope244 and lift_gain244",
   "localise the surviving entry: p-axis ROW exact tap / joint measurement",
   "Result2 / Result1 remain OPEN"]

theorem chain244_length : chain244.length = 12 := by native_decide

def Z244_ConjunctiveReading : Prop :=
  (∀ (A : List (List Nat)), zeroRows244 A = countZero244 (rowSums244 A)) ∧
  (∀ (f : List Nat → Nat) (A B : List (List Nat)) (m : Nat),
     cols244 A m = cols244 B m → f (cols244 A m) = f (cols244 B m)) ∧
  (∃ (A B : List (List Nat)),
     cols244 A 2 = cols244 B 2 ∧ zeroRows244 A ≠ zeroRows244 B) ∧
  (∃ (A B : List (List Nat)),
     rowSums244 A = rowSums244 B ∧ cols244 A 2 ≠ cols244 B 2) ∧
  Certificate244 ∧ verdict244.length = 14 ∧ chain244.length = 12

theorem Z244_holds : Z244_ConjunctiveReading := by
  exact ⟨zeroRows_from_rowSums244, column_function_invariant244,
    (by rcases cols_not_determine_rows244 with ⟨A, B, h, _, hz⟩
        exact ⟨A, B, h, hz⟩),
    rows_not_determine_cols244, certificate244,
    verdict244_length, chain244_length⟩

end GoldbachATG.Rounds.Round244
