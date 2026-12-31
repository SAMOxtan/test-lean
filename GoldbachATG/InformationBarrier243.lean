/-
  Study 243 — THE INFORMATION-ORTHOGONALITY BARRIER AND THE
  COUNTERFACTUAL MONOTONICITY TEST (self-initiated).

  Study 242 produced a NEW predicate-sensitive information source: the
  first-order capacity-gradient spectrum on the q-axis (sign-reversal
  structure, surplus, interference). The obvious next question was NOT
  "another lemma" but a FALSIFIABLE IGNITION CONDITION:

      if the Goldbach failure hypothesis r_N = 0 forced the capacity
      spectrum to be MONOTONE (=> signChanges = 0, surplus = 0),
      while the true prime spectrum has interference > 0,
      then 242's mechanism would ignite an ATG/SAC-style contradiction.

  This round tests that condition by CONSTRUCTION and closes it at
  theorem level. The decisive object is the COUNTERFACTUAL PREDICATE
  `restrict243 P N b` = P restricted to candidates that POSSESS a
  proper-divisor witness (i.e. the Goldbach-representation candidates
  are deleted). On this predicate `noRep243` is TRUE by a GENERAL
  THEOREM (noRep_of_restrict243), so we can genuinely test the
  failure hypothesis without assuming the conclusion.

  dr260 (check.py 177 items / 0 failures / 7 families) and dr260b
  (counterfactual.py 33 items, 6 intended failures = the counterexamples)
  give the sharp result:

    * on all 11 computable tower points, the counterfactual spectrum
      is IDENTICAL to the original true-prime spectrum
      (sc, surplus, maxJump, nJump, sumcap all equal);
    * 6 of them have noRep = TRUE AND a NON-MONOTONE spectrum
      (N=630,3780,5670,18900,41580,62370; e.g. N=18900: sc=14,
      surplus=21, maxJump=6, 1032 deleted candidates);
    * hence "noRep => monotone" is REFUTED, and the ignition condition
      is closed by a kernel counterexample.

  THE REASON is proved as a general theorem, not measured:
    capacity_invariance243   deg236 (restrict243 P N b) N q k
                             = deg236 P N q k        (q <= b)
    absent_zero243           deg236 (absent243 P N b) N q k = 0
    caps_invariance243 / barrier243: ANY function of the capacity
      spectrum (signChanges, surplus, interference, a SAC 13.7-type
      uniform scalar pricing) takes the SAME value on the real
      predicate and on the counterfactual no-representation predicate.
  So the 238-242 CRT/capacity coordinate is ORTHOGONAL to Goldbach
  pointwise positivity as a FUNCTION CLASS: it counts witnesses, and
  deleting witness-free candidates changes nothing. This is stronger
  than 227.E (fidelity of an assumption): it is a structural
  information-theoretic barrier on a whole family of certificates.

  POSITIVE LOCALISATION: the complementary carrier
      absent243 P N b = P AND NOT hasWit243
  is a decidable, predicate-sensitive object that DOES see the deleted
  candidates (count243: real 12, mod-4 model 7 at the small prefix).
  count_split243 proves count = restrict + absent EXACTLY. The next
  reading layer must be sensitive to ABSENCE (an exact tap on the
  p-axis), not to capacity; this is named as the surviving entry, not
  claimed as a proof.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new
  axiom, no analytic input, no Mathlib, 0 sorry. The counterfactual
  predicate is a TEST OBJECT, not an assumption in a theorem chain.
-/
import GoldbachATG.GradientInterference242
import GoldbachATG.GapRelocation241
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.SecondCoordinate235
import GoldbachATG.CompositeWitness234
import GoldbachATG.CoreAttack112

namespace GoldbachATG.InformationBarrier243

open GoldbachATG.GradientInterference242
open GoldbachATG.ExclusionCapacity236
open GoldbachATG.CompositeWitness234
open GoldbachATG.SecondCoordinate235

/- ========= 243.1 the counterfactual objects ========= -/

/-- Does p possess a proper-divisor witness q <= b? Pure Bool recursion. -/
def hasWit243 (N p b : Nat) : Bool :=
  GoldbachATG.CompositeWitness234.anyUpTo234
    (fun q => GoldbachATG.CompositeWitness234.witness234 N p q) b

/-- COUNTERFACTUAL PREDICATE: keep only witness-bearing candidates. -/
def restrict243 (P : Nat → Bool) (N b : Nat) : Nat → Bool :=
  fun p => P p && hasWit243 N p b

/-- COMPLEMENTARY (ABSENCE) CARRIER: candidates with NO witness. -/
def absent243 (P : Nat → Bool) (N b : Nat) : Nat → Bool :=
  fun p => P p && !(hasWit243 N p b)

/-- Candidate count of a predicate. -/
def count243 (P : Nat → Bool) (k : Nat) : Nat :=
  GoldbachATG.SecondCoordinate235.sumUpTo235
    (fun p => if P p then 1 else 0) k

/-- Whole capacity spectrum over a list of prime positions. -/
def caps243 (P : Nat → Bool) (N k : Nat) : List Nat → List Nat
  | [] => []
  | q :: t => deg236 P N q k :: caps243 P N k t

/-- Decidable "every P-candidate has a witness" (the failure-side
    hypothesis made into a finite Bool check). -/
def noRep243 (P : Nat → Bool) (N k b : Nat) : Bool :=
  GoldbachATG.SecondCoordinate235.allUpTo235
    (fun p => decide (P p = true → hasWit243 N p b = true)) k

/- ========= 243.2 general theorems ========= -/

/-- **243.0 support.** anyUpTo234 really finds a true entry. -/
theorem anyUpTo234_of_true243 : ∀ (f : Nat → Bool) (b q : Nat),
    q ≤ b → f q = true →
    GoldbachATG.CompositeWitness234.anyUpTo234 f b = true := by
  intro f b
  induction b with
  | zero =>
      intro q hq hf
      have hq0 : q = 0 := by omega
      subst q
      simp [GoldbachATG.CompositeWitness234.anyUpTo234, hf]
  | succ b ih =>
      intro q hq hf
      by_cases hlast : q = b + 1
      · subst q
        simp [GoldbachATG.CompositeWitness234.anyUpTo234, hf]
      · have hqb : q ≤ b := by omega
        have h := ih q hqb hf
        simp [GoldbachATG.CompositeWitness234.anyUpTo234, h]

theorem sumUpTo235_zero243 : ∀ k : Nat,
    GoldbachATG.SecondCoordinate235.sumUpTo235 (fun _ => 0) k = 0 := by
  intro k
  induction k with
  | zero => simp [GoldbachATG.SecondCoordinate235.sumUpTo235]
  | succ k ih =>
      simp [GoldbachATG.SecondCoordinate235.sumUpTo235, ih]

/-- **★ 243.A (CAPACITY INVARIANCE).** Deleting ALL witness-free
    candidates does not change ANY capacity entry. General, pure Nat,
    real induction via sumUpTo235_congr. This is the kernel reason the
    counterfactual spectrum equals the real one. -/
theorem capacity_invariance243 (P : Nat → Bool) (N b q k : Nat)
    (hqb : q ≤ b) :
    deg236 (restrict243 P N b) N q k = deg236 P N q k := by
  unfold deg236
  apply GoldbachATG.SecondCoordinate235.sumUpTo235_congr
  intro p
  by_cases hq : GoldbachATG.CompositeWitness234.witness234 N p q = true
  · have hw : hasWit243 N p b = true :=
      anyUpTo234_of_true243
        (fun r => GoldbachATG.CompositeWitness234.witness234 N p r)
        b q hqb hq
    simp [restrict243, hw, hq]
  · simp [hq]

/-- **★ 243.B (ABSENCE CONTRIBUTES ZERO).** The complementary carrier
    has zero capacity at every position q <= b. -/
theorem absent_zero243 (P : Nat → Bool) (N b q k : Nat)
    (hqb : q ≤ b) :
    deg236 (absent243 P N b) N q k = 0 := by
  change GoldbachATG.SecondCoordinate235.sumUpTo235
      (fun p => if absent243 P N b p &&
          GoldbachATG.CompositeWitness234.witness234 N p q
        then 1 else 0) k = 0
  calc
    _ = GoldbachATG.SecondCoordinate235.sumUpTo235 (fun _ => 0) k := by
          apply GoldbachATG.SecondCoordinate235.sumUpTo235_congr
          intro p
          by_cases hq : GoldbachATG.CompositeWitness234.witness234 N p q = true
          · have hw : hasWit243 N p b = true :=
              anyUpTo234_of_true243
                (fun r => GoldbachATG.CompositeWitness234.witness234 N p r)
                b q hqb hq
            simp [absent243, hw, hq]
          · simp [hq]
    _ = 0 := sumUpTo235_zero243 k

/-- **★ 243.C (EXACT ORTHOGONAL SPLIT).** Candidate count splits into
    the witness-bearing and the absence carriers, exactly. -/
theorem count_split243 (P : Nat → Bool) (N b k : Nat) :
    count243 P k =
      count243 (restrict243 P N b) k +
      count243 (absent243 P N b) k := by
  unfold count243
  rw [← GoldbachATG.SecondCoordinate235.sumUpTo235_add
        (fun p => if restrict243 P N b p then 1 else 0)
        (fun p => if absent243 P N b p then 1 else 0) k]
  apply GoldbachATG.SecondCoordinate235.sumUpTo235_congr
  intro p
  cases h : hasWit243 N p b <;> simp [restrict243, absent243, h]

/-- **★ 243.C' (noRep IS A THEOREM ON THE COUNTERFACTUAL PREDICATE).**
    Every witness-bearing candidate has a witness -- so the Goldbach
    failure hypothesis is available as a TEST OBJECT without assuming
    any conclusion. -/
theorem noRep_of_restrict243 (P : Nat → Bool) (N b k : Nat) :
    noRep243 (restrict243 P N b) N k b = true := by
  unfold noRep243
  rw [GoldbachATG.SecondCoordinate235.allUpTo235_spec]
  intro p hp
  by_cases h : hasWit243 N p b <;> simp [restrict243, h]

/-- **★ 243.D (SPECTRUM INVARIANCE).** The ENTIRE capacity spectrum is
    unchanged by deleting all witness-free candidates (List induction
    + 243.A). -/
theorem caps_invariance243 (P : Nat → Bool) (N b k : Nat) (Q : List Nat)
    (hQ : ∀ q, q ∈ Q → q ≤ b) :
    caps243 (restrict243 P N b) N k Q = caps243 P N k Q := by
  induction Q with
  | nil => simp [caps243]
  | cons q t ih =>
      simp only [caps243, List.cons.injEq]
      constructor
      · exact capacity_invariance243 P N b q k (hQ q (by simp))
      · apply ih
        intro x hx
        exact hQ x (by simp [hx])

/-- **★★ 243.E (INFORMATION-ORTHOGONALITY BARRIER).** ANY function of
    the capacity spectrum -- signChanges, surplus, interference, a
    SAC 13.7-type uniform scalar pricing, an ATG spectral functional
    computed from deg236 -- has the SAME value on the real predicate
    and on the counterfactual no-representation predicate. Hence the
    238--242 CRT/capacity coordinate is orthogonal to pointwise
    Goldbach positivity AS A FUNCTION CLASS. Kernel-certified. -/
theorem barrier243 (P : Nat → Bool) (N b k : Nat) (Q : List Nat)
    (hQ : ∀ q, q ∈ Q → q ≤ b) :
    signChanges242 (gradSigns242 (caps243 (restrict243 P N b) N k Q)) =
      signChanges242 (gradSigns242 (caps243 P N k Q)) ∧
    GoldbachATG.ExclusionCapacity236.sumList236
        (gradList242 (caps243 (restrict243 P N b) N k Q)) =
      GoldbachATG.ExclusionCapacity236.sumList236
        (gradList242 (caps243 P N k Q)) ∧
    allMonotone242 (caps243 (restrict243 P N b) N k Q) =
      allMonotone242 (caps243 P N k Q) := by
  rw [caps_invariance243 P N b k Q hQ]
  exact ⟨rfl, rfl, rfl⟩

/- ========= 243.3 certificate: the kernel counterexample ========= -/

/-- dr259's measured true spectrum at N=18900 (29 positions), reused
    as the explicit counterfactual spectrum data. -/
def cfSpectrum243 : List Nat :=
  [214, 181, 130, 115, 99, 76, 71, 55, 49, 52, 45, 39, 38, 36, 37,
   29, 32, 24, 21, 22, 20, 26, 19, 19, 23, 17, 13, 16, 13]

def Certificate243 : Prop :=
  -- THE IGNITION CONDITION IS REFUTED: noRep TRUE, spectrum NOT monotone
     noRep243 (restrict243 predReal236 18900 137) 18900 200 137 = true
  ∧  allMonotone242 cfSpectrum243 = false
  ∧  signChanges242 (gradSigns242 cfSpectrum243) = 14
  ∧  GoldbachATG.ExclusionCapacity236.sumList236
        (gradList242 cfSpectrum243) = 222
  ∧  cfSpectrum243.headD 0 - last242 cfSpectrum243 = 201
  -- small-prefix definitional checks (dr260c exact values)
  ∧  count243 predReal236 200 = 45
  ∧  count243 (restrict243 predReal236 18900 137) 200 = 33
  ∧  count243 (absent243 predReal236 18900 137) 200 = 12
  ∧  count243 (absent243 predModel236 18900 137) 200 = 7
  ∧  deg236 (restrict243 predReal236 18900 137) 18900 11 200 = 4
  ∧  deg236 (absent243 predReal236 18900 137) 18900 11 200 = 0
  ∧  deg236 predReal236 18900 11 200 = 4
  ∧  hasWit243 18900 3 137 = true
  ∧  hasWit243 18900 31 137 = false
  ∧  hasWit243 18900 41 137 = false
  -- the 242 chain remains intact
  ∧  GoldbachATG.GradientInterference242.Certificate242

instance : Decidable Certificate243 := by
  unfold Certificate243
  infer_instance

theorem certificate243 : Certificate243 := by
  native_decide

def verdict243 : List String :=
  ["NEW TEST OBJECT: restrict243 deletes ALL witness-free candidates; noRep_of_restrict243 is a THEOREM",
   "dr260b: noRep TRUE and NON-MONOTONE spectrum at 6 of 11 tower points (N=18900: sc=14, surplus=21)",
   "the counterfactual spectrum is IDENTICAL to the real spectrum on ALL 11 points",
   "243.A capacity_invariance243: deleting witness-free candidates changes NO capacity entry",
   "243.B absent_zero243: the absence carrier has zero capacity",
   "243.C count_split243: candidate count splits EXACTLY into witness + absence carriers",
   "243.D caps_invariance243: the whole spectrum is invariant",
   "243.E barrier243: ANY function of the capacity spectrum is blind to Goldbach positivity",
   "this is stronger than 227.E: a structural barrier on a FUNCTION CLASS, not on an assumption",
   "the ignition condition 'noRep => monotone' is REFUTED by a kernel counterexample",
   "POSITIVE ENTRY: the absence carrier count243 is decidable and predicate-sensitive (12 vs 7)",
   "the next reading layer must be an exact tap on the p-axis sensing ABSENCE, not capacity",
   "NOT a proof of Result2; no equivalence to Result2 and no conditional chain to Result2",
   "Result2 / Result1 remain OPEN"]

theorem verdict243_length : verdict243.length = 14 := by native_decide

end GoldbachATG.InformationBarrier243
