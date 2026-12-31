/-
  Study 245 — FOUR DIRECTIONS, READ FORWARD AND BACKWARD:
  THE WHOLE-MATRIX BARRIER AND THE PREDICATE-LAYER ENTRY (self-initiated).

  PURPOSE (restated, not drifted): find an INDEPENDENT mathematical
  inequality that yields Goldbach pointwise positivity; not more
  equivalences, identities, finite certificates, or conditional chains.
  "Effective operation" of this round = four self-initiated
  constructions tested BOTH forward (can they produce new arithmetic
  information?) and backward (what refutes them?), then closing the
  outcome at kernel level.

  DIRECTION 1 (forward). Move 242's gradient-interference mechanism to
  the ROW exact tap that 244 localised: row-sum spectrum, sign
  reversals, surplus.
  DIRECTION 2 (forward). Joint/conjunctive reading: Fubini identity
  sum(rows)=sum(cols), Gale-Ryser feasibility of the (row, col) degree
  pair, and the 244.C/244.D incomparability counterexamples.
  DIRECTION 3 (forward). Cross-N transfer: 229-style signed increments
  of row sums along the tower, hoping for an "extensive value" that does
  NOT telescope back to the target (the 232 failure mode).
  DIRECTION 4 (backward). Ask what the 243/244 barrier REALLY covers:
  is it only column-sum functions, or the whole witness matrix?

  dr262 (`check.py`, 194 items / 15 intended refutations / 12
  families) settles all four:
    A1 Fubini holds at all 11 points and 3 predicates (FREE shape law).
    B1/B2/B3/B4: on a FIXED row index set, the row sums, column sums,
    the ENTIRE matrix, and the row-gradient interference of the real
    predicate are IDENTICAL to those of the counterfactual
    no-representation predicate at ALL 11 points.
    C1 row spectrum is predicate-sensitive only at larger scales
    (4 empty small-N cases are scale artefacts, as in dr228/dr230).
    D1 the PREDICATE LAYER (outside W) does separate:
    count243 at k=200: real 45, cf 33, mod-4 model 49, all-odd 99.
    E1 cross-N increments telescope exactly (7 pairs) -- DIRECTION 3
    dies exactly like 232.
    F1/F2 Gale-Ryser feasibility is identical and TRUE for real and cf
    -- the joint reading carries no extra information.
  Two verifier-design defects are recorded, not hidden: B5_cf_noRep
  fails on the truncated fixed row set (the noRep theorem holds on the
  FULL candidate set, dr260b), and C1 is empty at small N.

  CONSEQUENCE (the backward answer, and an honest correction of 244):
  244's "surviving entry = p-axis ROW exact tap" is ALSO blind to the
  counterfactual deletion, when that tap is computed from W. The real
  boundary is larger: ANY function of the witness matrix -- row, column,
  joint, determinant, 2-adic divisibility, rank, gradient, interference,
  Fubini, Gale-Ryser, cross-N increments -- is invariant. The ONLY
  remaining entry is OUTSIDE W: the predicate layer P itself (235's
  exclusion law, 219's minDiv117 extremal question). "Read P, not W"
  is now a kernel-localised statement, not a slogan.

  KERNEL THEOREMS (pure Nat / List / Int core, no Mathlib, 0 sorry):
    245.A anyUpTo234_false_spec245  (the spec missing from 243)
    245.B no_witness_of_no_hasWit245
    245.C entry_invariance245       (one matrix entry)
    245.D row_invariance245        (whole row, List induction)
    245.E matrix_invariance245     (whole matrix, List induction)
    245.F matrix_function_invariant245  (ANY f : List(List Nat) -> α)
    245.G telescope245            (cross-N increments telescope, Int core)
  Certificate245 pins the explicit values by native_decide.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new
  axiom, no analytic input, no Mathlib, 0 sorry. Result2/Result1 OPEN.
-/
import GoldbachATG.ConjunctiveReading244
import GoldbachATG.InformationBarrier243
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.CompositeWitness234
import GoldbachATG.SecondCoordinate235

namespace GoldbachATG.MatrixBarrier245

open GoldbachATG.InformationBarrier243
open GoldbachATG.ConjunctiveReading244
open GoldbachATG.ExclusionCapacity236
open GoldbachATG.CompositeWitness234

/- ========= 245.1 the witness matrix as a decidable object ========= -/

/-- One row of W: the witness relation on a list of prime positions. -/
def row245 (P : Nat → Bool) (N p : Nat) : List Nat → List Nat
  | [] => []
  | q :: t =>
      (if P p && GoldbachATG.CompositeWitness234.witness234 N p q
       then 1 else 0) :: row245 P N p t

/-- The whole witness matrix on a FIXED row index set and column set. -/
def W245 (P : Nat → Bool) (N : Nat) : List Nat → List Nat → List (List Nat)
  | [], _ => []
  | p :: ps, Qs => row245 P N p Qs :: W245 P N ps Qs

/- ========= 245.2 the barrier, proved generally ========= -/

/-- **245.A (spec missing from 243).** `anyUpTo234 f b = false` means
    f is false on every q <= b. Pure Bool/Nat induction. -/
theorem anyUpTo234_false_spec245 : ∀ (f : Nat → Bool) (b : Nat),
    GoldbachATG.CompositeWitness234.anyUpTo234 f b = false →
    ∀ q, q ≤ b → f q = false := by
  intro f b
  induction b with
  | zero =>
      intro h q hq
      have hq0 : q = 0 := by omega
      subst q
      simpa [GoldbachATG.CompositeWitness234.anyUpTo234] using h
  | succ b ih =>
      intro h q hq
      simp only [GoldbachATG.CompositeWitness234.anyUpTo234] at h
      have h1 : GoldbachATG.CompositeWitness234.anyUpTo234 f b = false := by
        cases hA : GoldbachATG.CompositeWitness234.anyUpTo234 f b <;>
          cases hB : f (b + 1) <;> simp_all
      have h2 : f (b + 1) = false := by
        cases hA : GoldbachATG.CompositeWitness234.anyUpTo234 f b <;>
          cases hB : f (b + 1) <;> simp_all
      by_cases hlast : q = b + 1
      · subst q
        exact h2
      · exact ih h1 q (by omega)

/-- **245.B.** If `hasWit243` is false then EVERY q <= b is a
    non-witness. This is the exact reason a witness-free row is a ZERO
    row. -/
theorem no_witness_of_no_hasWit245 (N p q b : Nat) (hqb : q ≤ b)
    (h : hasWit243 N p b = false) :
    GoldbachATG.CompositeWitness234.witness234 N p q = false := by
  unfold hasWit243 at h
  exact anyUpTo234_false_spec245
    (fun r => GoldbachATG.CompositeWitness234.witness234 N p r)
    b h q hqb

/-- **245.C (ENTRY INVARIANCE).** Deleting all witness-free candidates
    does not change a SINGLE entry of W (for q <= b). Bool case split;
    no classical logic. -/
theorem entry_invariance245 (P : Nat → Bool) (N b p q : Nat)
    (hqb : q ≤ b) :
    (if restrict243 P N b p &&
        GoldbachATG.CompositeWitness234.witness234 N p q
     then 1 else 0) =
    (if P p && GoldbachATG.CompositeWitness234.witness234 N p q
     then 1 else 0) := by
  by_cases hq : GoldbachATG.CompositeWitness234.witness234 N p q = true
  · have hw : hasWit243 N p b = true :=
      GoldbachATG.InformationBarrier243.anyUpTo234_of_true243
        (fun r => GoldbachATG.CompositeWitness234.witness234 N p r)
        b q hqb hq
    simp [restrict243, hw, hq]
  · have hf : GoldbachATG.CompositeWitness234.witness234 N p q = false := by
      cases h : GoldbachATG.CompositeWitness234.witness234 N p q <;> simp_all
    simp [hf]

/-- **245.D (ROW INVARIANCE).** Whole row, List induction on Qs. -/
theorem row_invariance245 (P : Nat → Bool) (N b p : Nat) (Qs : List Nat)
    (hQ : ∀ q, q ∈ Qs → q ≤ b) :
    row245 (restrict243 P N b) N p Qs = row245 P N p Qs := by
  induction Qs with
  | nil => simp [row245]
  | cons q t ih =>
      simp only [row245, List.cons.injEq]
      constructor
      · exact entry_invariance245 P N b p q (hQ q (by simp))
      · apply ih
        intro x hx
        exact hQ x (by simp [hx])

/-- **245.E (WHOLE-MATRIX INVARIANCE).** List induction on Ps. -/
theorem matrix_invariance245 (P : Nat → Bool) (N b : Nat)
    (Ps Qs : List Nat) (hQ : ∀ q, q ∈ Qs → q ≤ b) :
    W245 (restrict243 P N b) N Ps Qs = W245 P N Ps Qs := by
  induction Ps with
  | nil => simp [W245]
  | cons p t ih =>
      simp only [W245, List.cons.injEq]
      exact ⟨row_invariance245 P N b p Qs hQ, ih⟩

/-- **★★ 245.F (THE WHOLE-MATRIX BARRIER).** For ANY function f of the
    witness matrix -- row exact taps, column capacities, joint readings,
    determinant, 2-adic divisibility, rank mod 2, gradient interference,
    Fubini, Gale-Ryser feasibility, cross-N increments -- the value on
    the real predicate equals the value on the counterfactual
    no-representation predicate. This SUBSUMES 243.E (column functions)
    and 244.E (column/row coordinates) and corrects 244's localisation.
    Kernel-certified, no primality or analytic input needed. -/
theorem matrix_function_invariant245 {α : Type} (f : List (List Nat) → α)
    (P : Nat → Bool) (N b : Nat) (Ps Qs : List Nat)
    (hQ : ∀ q, q ∈ Qs → q ≤ b) :
    f (W245 (restrict243 P N b) N Ps Qs) = f (W245 P N Ps Qs) := by
  rw [matrix_invariance245 P N b Ps Qs hQ]

/- ========= 245.3 direction 3 dies exactly like 232 ========= -/

def signedDeltas245 : List Nat → List Nat → List Int
  | [], _ => []
  | _, [] => []
  | a :: t, b :: u => (Int.ofNat b - Int.ofNat a) :: signedDeltas245 t u

def sumInt245 : List Int → Int
  | [] => 0
  | x :: t => x + sumInt245 t

def natSum245 : List Nat → Nat
  | [] => 0
  | x :: t => x + natSum245 t

/-- **245.G (CROSS-N TELESCOPE).** Signed row-sum increments along any
    two spectra of equal length telescope back to the endpoint
    difference -- so they are a SHAPE LAW, not "extensive value". This
    closes DIRECTION 3 at theorem level (dr262 E1, 7 pairs). Int core
    only; no Mathlib. -/
theorem telescope245 : ∀ (xs ys : List Nat), xs.length = ys.length →
    sumInt245 (signedDeltas245 xs ys) =
      Int.ofNat (natSum245 ys) - Int.ofNat (natSum245 xs) := by
  intro xs
  induction xs with
  | nil =>
      intro ys h
      cases ys <;> simp [signedDeltas245, sumInt245, natSum245] at *
  | cons a t ih =>
      intro ys h
      cases ys with
      | nil => simp at h
      | cons b u =>
          simp only [signedDeltas245, sumInt245]
          have hl : t.length = u.length := by
            simp at h
            omega
          rw [ih u hl]
          simp only [natSum245]
          have hb : Int.ofNat (b + natSum245 u) =
              Int.ofNat b + Int.ofNat (natSum245 u) := by omega
          have ha : Int.ofNat (a + natSum245 t) =
              Int.ofNat a + Int.ofNat (natSum245 t) := by omega
          rw [hb, ha]
          omega

/- ========= 245.4 certificate ========= -/

def Certificate245 : Prop :=
  -- the predicate layer OUTSIDE W DOES separate (dr262 D1 / dr260c)
     count243 predReal236 200 = 45
  ∧  count243 predModel236 200 = 49
  ∧  count243 predAllOdd236 200 = 99
  ∧  count243 (restrict243 predReal236 18900 137) 200 = 33
  -- the ENTIRE matrix does NOT separate (kernel-evaluated instance)
  ∧  W245 (restrict243 predReal236 18900 137) 18900
       [3, 5, 7, 11, 13] [11, 13, 17, 19, 23] =
     W245 predReal236 18900 [3, 5, 7, 11, 13] [11, 13, 17, 19, 23]
  -- direction 3: an explicit telescope instance
  ∧  sumInt245 (signedDeltas245 [1, 4, 2, 7] [3, 2, 5, 9]) = 5
  -- the 244/243 chain stays intact
  ∧  GoldbachATG.ConjunctiveReading244.Certificate244

instance : Decidable Certificate245 := by
  unfold Certificate245
  infer_instance

theorem certificate245 : Certificate245 := by
  native_decide

def verdict245 : List String :=
  ["PURPOSE: an INDEPENDENT inequality yielding pointwise Goldbach positivity, not more equivalences",
   "DIRECTION 1 forward: 242 gradient interference moved to the ROW spectrum -- predicate-sensitive but blind to cf",
   "DIRECTION 2 forward: Fubini / Gale-Ryser / joint reading -- free shape laws, no extra information",
   "DIRECTION 3 forward: cross-N signed increments telescope (245.G), the 232 failure mode again",
   "DIRECTION 4 backward: the 243/244 barrier actually covers the WHOLE witness matrix (245.F)",
   "HONEST CORRECTION: 244's surviving entry (p-axis ROW exact tap computed from W) is ALSO blind",
   "245.F subsumes 243.E and 244.E for ANY matrix function of any codomain",
   "the ONLY remaining entry is OUTSIDE W: the predicate layer P (235 exclusion law, 219 minDiv117)",
   "'Read P, not W' is now kernel-localised, not a slogan",
   "dr262: 194 items, 15 intended refutations, 12 families; two verifier-design defects recorded",
   "effective operation: four constructions killed forward AND backward, outcome closed at kernel level",
   "NOT a proof of Result2; no equivalence to Result2; Result2 / Result1 remain OPEN"]

theorem verdict245_length : verdict245.length = 12 := by native_decide

end GoldbachATG.MatrixBarrier245
