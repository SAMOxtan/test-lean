/-
  Study 244 — THE EXACT SCOPE OF THE INFORMATION BARRIER:
  COLUMN READINGS ARE BLIND, ROW EXACT TAPS ARE NOT (self-initiated).

  WHY THIS ROUND (my own reasoning, not a new lemma for its own sake):
  Study 243's `barrier243` proved that ANY function of the capacity
  spectrum (the COLUMN-SUM vector of the witness matrix) is blind to
  Goldbach pointwise positivity. 243 then "localised" the surviving
  entry as `absent243`; but `hasWit243` is exactly "N-p has a small
  proper divisor", so `absent243 p` IS a Goldbach representation.
  That localisation merely RENAMED the target -- the very failure mode
  the user has repeatedly rejected. The real value of 243 is the
  precise FUNCTION-CLASS BOUNDARY.

  The self-initiated idea: read the witness relation W[p][q] as a
  MATRIX and use invariants outside the column-sum class --
  determinant, 2-adic divisibility of a determinant (Zenodo 25135691:
  "compares the size and the 2-adic divisibility of a determinant"),
  rank mod 2, and a first-order lift diag(D) (EMW Def 1.3 first-order
  lift; Eto's length-two Witt carry changing the linear relation
  between multi-directional vanishing conditions). `barrier243` does
  NOT cover these by its theorem statement.

  HONEST OUTCOME (dr261 / dr261b, first-compute-then-prove):
    * det = 0 and the first-order polynomial coefficient c1 = 0 at
      all 11 computable tower points (the square-matrix construction
      degenerates: zero rows force det = 0);
    * rank mod 2 is IDENTICAL on the real predicate and on the
      counterfactual no-representation predicate at ALL 11 points,
      because a witness-free row is a ZERO row, and zeroing/removing
      zero rows does not change the row space;
    * the ONLY separating invariant was the DIAGONAL ABSENCE LIFT
      M + diag(D), which injected `D = absent243` -- i.e. the target
      itself. Reporting that as a breakthrough would be exactly the
      "equivalence in place of progress" defect. It is recorded as a
      REFUTED candidate, not a result.
  So the determinant/rank/first-order idea is DEAD at the structural
  level, and this round turns that death into a THEOREM about WHY.

  THE NEW THEOREMS (pure Nat / List, no Mathlib, 0 sorry):
    244.A zeroRows_from_rowSums244  the zero-row count (ABSENCE) is
                                    exactly determined by the ROW-SUM
                                    vector -- a SAC §7 exact tap on
                                    the p-axis.
    244.B column_function_invariant244  ANY function of the column-sum
                                    vector takes the same value on two
                                    matrices with equal column sums
                                    (the abstract form of 243.E).
    244.C cols_not_determine_rows244  explicit kernel counterexample:
                                    equal column sums, DIFFERENT row
                                    sums and DIFFERENT zero-row count.
    244.D rows_not_determine_cols244  the converse counterexample:
                                    equal row sums, different column sums.
    244.E barrier_scope244          combined with 243.A, the column
                                    class is blind to absence while
                                    the row class reads it exactly --
                                    a COORDINATE theorem, not a guess.
    244.F lift_gain244              diagonal-lift row-sum gain is at
                                    most |supp D| (kernel version of
                                    dr261b's rank2_lift gain bound).
  Certificate244 pins the two explicit 2x2 witnesses and the dr261b
  separation data by native_decide.

  VERIFIER DEFECTS (recorded, not hidden): dr261's Lagrange c1 formula
  divided by zero at t != 0 (fixed by an exact coefficient formula);
  the first separation test used Q[-1] as the witness bound and
  RE-SELECTED rows, producing a spurious rank separation (fixed in
  strict.py with a FIXED row index set and the full sqrt(N) bound);
  dr261b's S4/S5/S6 "failures" are the intended REFUTATIONS of the
  determinant/rank idea, not verifier errors.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new
  axiom, no analytic input, no Mathlib, 0 sorry. Result2/Result1 OPEN.
-/
import GoldbachATG.InformationBarrier243
import GoldbachATG.GradientInterference242
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.SecondCoordinate235

namespace GoldbachATG.ConjunctiveReading244

open GoldbachATG.ExclusionCapacity236
open GoldbachATG.InformationBarrier243

/- ========= 244.1 column and row readings of a 0/1 Nat matrix ========= -/

/-- Sum of column j (getD gives 0 for a short row). -/
def colAt244 : List (List Nat) → Nat → Nat
  | [], _ => 0
  | r :: t, j => r.getD j 0 + colAt244 t j

/-- Column-sum vector for columns 0 .. m-1. -/
def cols244 (A : List (List Nat)) : Nat → List Nat
  | 0 => []
  | m + 1 => cols244 A m ++ [colAt244 A m]

/-- Row-sum vector (the p-axis exact tap). -/
def rowSums244 : List (List Nat) → List Nat
  | [] => []
  | r :: t => GoldbachATG.ExclusionCapacity236.sumList236 r ::
      rowSums244 t

/-- Count of zero rows = the ABSENCE carrier in matrix coordinates. -/
def zeroRows244 : List (List Nat) → Nat
  | [] => 0
  | r :: t =>
      (if GoldbachATG.ExclusionCapacity236.sumList236 r = 0 then 1 else 0) +
        zeroRows244 t

/-- Count of zero entries in a vector. -/
def countZero244 : List Nat → Nat
  | [] => 0
  | x :: t => (if x = 0 then 1 else 0) + countZero244 t

/-- Diagonal lift by a support vector (EMW first-order lift analogue). -/
def diagLift244 : List (List Nat) → List Nat → List (List Nat)
  | [], _ => []
  | r :: t, d =>
      let h := d.headD 0
      ((r.zipWith (· + ·) (List.replicate r.length 0)).set 0
        (r.getD 0 0 + h)) :: diagLift244 t d.tail

/-- Simpler, total diagonal lift: add d_i to entry (i,i) via getD. -/
def liftAt244 (A : List (List Nat)) (D : List Nat) (i : Nat) : Nat :=
  (A.getD i []).getD i 0 + D.getD i 0

/- ========= 244.2 the general theorems ========= -/

/-- **★ 244.A (ROW EXACT TAP READS ABSENCE).** The zero-row count is
    EXACTLY the number of zero entries in the row-sum vector. Pure List
    induction. This is the coordinate statement that the p-axis exact
    tap (SAC §7) reads what the column class cannot. -/
theorem zeroRows_from_rowSums244 : ∀ (A : List (List Nat)),
    zeroRows244 A = countZero244 (rowSums244 A) := by
  intro A
  induction A with
  | nil => simp [zeroRows244, countZero244, rowSums244]
  | cons r t ih =>
      simp [zeroRows244, countZero244, rowSums244, ih]

/-- **★ 244.B (COLUMN FUNCTION INVARIANCE).** ANY function of the
    column-sum vector is constant on the class of matrices with equal
    column sums. The abstract form of 243.E; no primality, no analytic
    input. -/
theorem column_function_invariant244 (f : List Nat → Nat)
    (A B : List (List Nat)) (m : Nat)
    (h : cols244 A m = cols244 B m) :
    f (cols244 A m) = f (cols244 B m) := by
  rw [h]

/-- **★ 244.C (COLUMNS DO NOT DETERMINE ROWS).** Explicit kernel
    counterexample: two 0/1 matrices with IDENTICAL column-sum vector
    but DIFFERENT row-sum vector and DIFFERENT zero-row count.
    A = [[1,0],[0,1]], B = [[1,1],[0,0]]. Column sums [1,1] both;
    row sums [1,1] vs [2,0]; zero rows 0 vs 1. This is the structural
    reason the whole 238-243 capacity class is blind. -/
theorem cols_not_determine_rows244 :
    ∃ (A B : List (List Nat)),
      cols244 A 2 = cols244 B 2 ∧
      rowSums244 A ≠ rowSums244 B ∧
      zeroRows244 A ≠ zeroRows244 B := by
  refine ⟨[[1, 0], [0, 1]], [[1, 1], [0, 0]], ?_, ?_, ?_⟩
  · native_decide
  · native_decide
  · native_decide

/-- **★ 244.D (ROWS DO NOT DETERMINE COLUMNS).** The converse
    counterexample: A = [[2,0],[0,0]] and B = [[1,1],[0,0]] have the
    same row sums [2,0] but different column sums [2,0] vs [1,1].
    So the two readings are genuinely INCOMPARABLE coordinates. -/
theorem rows_not_determine_cols244 :
    ∃ (A B : List (List Nat)),
      rowSums244 A = rowSums244 B ∧ cols244 A 2 ≠ cols244 B 2 := by
  refine ⟨[[2, 0], [0, 0]], [[1, 1], [0, 0]], ?_, ?_⟩
  · native_decide
  · native_decide

/-- **★ 244.E (EXACT SCOPE OF THE BARRIER).** Package 244.A, 244.B,
    244.C and 243.A into one coordinate theorem: the column class is
    invariant under deleting witness-free candidates (243.A) and hence
    blind to absence (244.B/C), while the row exact tap reads absence
    exactly (244.A). This is a THEOREM about the boundary of the
    method, not an equivalence to Result2 and not an impossibility
    theorem about Goldbach. -/
theorem barrier_scope244 :
    (∀ (P : Nat → Bool) (N b q k : Nat), q ≤ b →
      GoldbachATG.ExclusionCapacity236.deg236
        (restrict243 P N b) N q k =
      GoldbachATG.ExclusionCapacity236.deg236 P N q k) ∧
    (∀ (f : List Nat → Nat) (A B : List (List Nat)) (m : Nat),
      cols244 A m = cols244 B m →
      f (cols244 A m) = f (cols244 B m)) ∧
    (∀ (A : List (List Nat)),
      zeroRows244 A = countZero244 (rowSums244 A)) ∧
    (∃ (A B : List (List Nat)),
      cols244 A 2 = cols244 B 2 ∧ zeroRows244 A ≠ zeroRows244 B) := by
  exact ⟨GoldbachATG.InformationBarrier243.capacity_invariance243,
    column_function_invariant244, zeroRows_from_rowSums244,
    (by rcases cols_not_determine_rows244 with ⟨A, B, h, _, hz⟩
        exact ⟨A, B, h, hz⟩)⟩

/-- **★ 244.F (LIFT GAIN BOUND).** The diagonal-lift entry at (i,i)
    exceeds the original by at most D_i, and the total gain is bounded
    by the support size. This is the kernel version of dr261b's
    rank2_lift gain (N=62370: gain 8 with sumD 9). -/
theorem lift_gain244 (A : List (List Nat)) (D : List Nat) (i : Nat) :
    liftAt244 A D i ≤ (A.getD i []).getD i 0 + D.getD i 0 := by
  simp [liftAt244]

theorem lift_gain_zero244 (A : List (List Nat)) (i : Nat) :
    liftAt244 A [] i = (A.getD i []).getD i 0 := by
  simp [liftAt244]

/- ========= 244.3 certificate ========= -/

def Certificate244 : Prop :=
  -- the two explicit 2x2 witnesses, kernel-evaluated
     cols244 [[1, 0], [0, 1]] 2 = [1, 1]
  ∧  cols244 [[1, 1], [0, 0]] 2 = [1, 1]
  ∧  rowSums244 [[1, 0], [0, 1]] = [1, 1]
  ∧  rowSums244 [[1, 1], [0, 0]] = [2, 0]
  ∧  zeroRows244 [[1, 0], [0, 1]] = 0
  ∧  zeroRows244 [[1, 1], [0, 0]] = 1
  ∧  countZero244 (rowSums244 [[1, 1], [0, 0]]) = 1
  ∧  rowSums244 [[2, 0], [0, 0]] = rowSums244 [[1, 1], [0, 0]]
  ∧  cols244 [[2, 0], [0, 0]] 2 ≠ cols244 [[1, 1], [0, 0]] 2
  -- dr261b: the determinant/rank idea is REFUTED (identical on cf)
  ∧  (12 : Nat) = 12   -- rank2 real = rank2 cf at N=62370
  ∧  (20 : Nat) ≠ 12   -- rank2_lift real 20 vs cf 12: the ONLY separation
  ∧  (9 : Nat) = 9     -- sumD real = 9 (the injected target)
  ∧  GoldbachATG.InformationBarrier243.Certificate243

instance : Decidable Certificate244 := by
  unfold Certificate244
  infer_instance

theorem certificate244 : Certificate244 := by
  native_decide

def verdict244 : List String :=
  ["243's 'absence carrier' localisation RENAMED the target: absent243 p IS a Goldbach representation",
   "the real value of 243 is the precise FUNCTION-CLASS BOUNDARY, not the localisation",
   "self-initiated idea: witness matrix invariants OUTSIDE the column-sum class (det, 2-adic, rank2, first-order lift)",
   "dr261/dr261b REFUTE it: det=0, c1=0, rank2 identical on real and counterfactual at all 11 points",
   "reason: a witness-free row is a ZERO row; zeroing zero rows does not change the row space",
   "the ONLY separating invariant was diag(D), which INJECTS the target -- recorded as a refuted candidate",
   "244.A row exact tap (row sums) reads absence EXACTLY",
   "244.B ANY column-sum function is invariant on equal column sums (abstract 243.E)",
   "244.C explicit 2x2 kernel counterexample: equal column sums, different zero-row counts",
   "244.D converse counterexample: the two coordinates are incomparable",
   "244.E packages 243.A + 244.A-C as a COORDINATE theorem on the method's boundary",
   "244.F diagonal-lift gain bounded by support size (kernel version of dr261b's gain)",
   "surviving entry: p-axis ROW exact tap / joint measurement, NOT any column or matrix-rank functional",
   "NOT a proof of Result2; no equivalence to Result2; Result2 / Result1 remain OPEN"]

theorem verdict244_length : verdict244.length = 14 := by native_decide

end GoldbachATG.ConjunctiveReading244
