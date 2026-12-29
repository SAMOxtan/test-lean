/-
  Study 210 — after borrowing ATG (1.1): localise exactly what is left,
  and kill the loose matrix-model inference at the PREDICATE level.

  Continuous reading (carried over from 209): atg_fulltext.txt:82-133
  (Thm 1.1, (1.1), Cor 1.2, cut-rank obstruction), :154-170 (§1.3),
  WBenchmarkDichotomy204.lean (204.B/204.F/204.G/204.H),
  PrerequisiteClosure199.lean (199.C), UniformSizeBarrier197.lean
  (197.D atom197), SymmetricAssemblage200.lean (200.A/B), and the
  dr218/dr219/dr220 measurements.

  FIRST-PRINCIPLES QUESTION
  -------------------------
  209.I's chain ends at `Result2Interface209 P Q K c`, an EXPLICIT
  premise `¬ CertificateSide209 P Q K c → UniformColumns198`. Is that
  premise a genuine new input, or just Result2 under another name?
  And is dr219's "sparse zero rows" relative model realisable by an
  actual corpus predicate (a single `P : Nat → Bool`), or only by a
  free 0/1 atom matrix? Both questions are answered by theorems here.

  RESULT2 remains OPEN. 210.C is an EQUIVALENCE (not a proof), and
  210.E/F explain why the loose matrix model cannot be promoted to a
  predicate counterexample: the corpus's shared divisor scan couples
  all rows (184.A's shared cache, 198.A's column structure).
-/
import GoldbachATG.ATG11Bridge209
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.CoreAttack112

namespace GoldbachATG.InterfaceEquivalence210

open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.InterfaceAmplification148

/- ===== 210.1 THE c=12 NO-CERTIFICATE WITNESS ON THE REAL SCAN ===== -/

/-- dr220 calibrated closed certificate: `oddGap204 primePred182 31 0 24
    = 285 < 12*24 = 288` (jointMass203 = 99, W*24 = 384). NO search in
    Lean; the value is fixed and kernel-checked by native_decide. -/
abbrev NoCertWitness210 : Prop :=
  oddGap204 primePred182 31 0 24 < 12 * 24

theorem no_cert_witness210 : NoCertWitness210 := by
  native_decide

/-- ★ 210.B. The single-block premise of 209.I is TRUE on the real scan
    for c = 12 (209.E's reductio output). -/
theorem not_certificate12_210 :
    ¬ CertificateSide209 primePred182 31 0 12 := by
  intro h
  have h24 := h 24
  have hw := no_cert_witness210
  omega

/- ===== 210.2 THE LOCALISATION THEOREM ===== -/

/-- ★ 210.C (HEADLINE, KERNEL-GRADE LOCALISATION). On the real divisor
    scan, the interface premise of the borrowed (1.1) chain is EQUIVALENT
    to Result2. Forward: 209.B/209.E produce `¬ CertificateSide209`, so
    the interface fires and 199.C converts UniformColumns198. Backward:
    Result2 itself gives UniformColumns198 by 199.C, hence the interface
    holds trivially. This is an EQUIVALENCE, not a proof of Result2. -/
theorem interface_iff_result2_210 :
    Result2Interface209 primePred182 31 0 12 ↔ Result2 := by
  constructor
  · intro hi
    exact (uniformColumns_iff_result2_199).1 (hi not_certificate12_210)
  · intro hr2
    intro _hno
    exact (uniformColumns_iff_result2_199).2 hr2

/-- ★ 210.D. Conversely, Result2 CONSTRUCTS the interface premise, so
    210.C's equivalence is a genuine round trip: with the (1.1)
    hypothesis, bridge and λ < c supplied, `result2_of_corpus_atg11_209`
    closes exactly when Result2 is available. No `theorem Result2`. -/
theorem interface_of_result2_210 (hr2 : Result2) :
    Result2Interface209 primePred182 31 0 12 := by
  intro _hno
  exact (uniformColumns_iff_result2_199).2 hr2

/- ===== 210.3 PREDICATE-LEVEL COUPLING KILLS THE LOOSE MATRIX MODEL ===== -/

/-- A zero row means EVERY atom in it is zero. Q-induction on `row197`;
    `atom_le_one204` supplies the 0/1 bound so omega stays linear. -/
theorem row_zero_iff_atoms210 (P : Nat → Bool) (k Q : Nat) :
    row197 P k Q = 0 ↔ ∀ q, q ≤ Q → atom197 P k q = 0 := by
  induction Q with
  | zero =>
      simp [row197, atom197]
  | succ Q ih =>
      constructor
      · intro h q hq
        have ha := atom_le_one204 P k (Q + 1)
        by_cases hqQ : q ≤ Q
        · have hsum : row197 P k Q = 0 := by
            dsimp only [row197] at h
            omega
          exact (ih.1 hsum) q hqQ
        · have hqe : q = Q + 1 := by omega
          subst q
          dsimp only [row197] at h
          omega
      · intro h
        dsimp only [row197]
        have h1 := ih.2 (fun q hq => h q (by omega))
        have h2 := h (Q + 1) (by omega)
        omega

/-- ★ 210.E (THE COUPLING). At k = 16 and Q = 31, forcing the row to
    zero forces, for EVERY odd q ≤ 31, `P q = false ∨ P (34−q) = false`.
    Note 2*(16+1)−q = 34−q. -/
theorem zero_row_kills_columns210 (P : Nat → Bool)
    (hz : row197 P 16 31 = 0) :
    ∀ q, q ≤ 31 → q % 2 = 1 →
      P q = false ∨ P (34 - q) = false := by
  intro q hq31 hodd
  have ha := (row_zero_iff_atoms210 P 16 31).1 hz q hq31
  unfold atom197 at ha
  by_cases hp : P q = true
  · right
    by_cases hp2 : P (34 - q) = true
    · have hc : P q = true ∧ q % 2 = 1 ∧
          P (2 * (16 + 1) - q) = true := by
        constructor
        · exact hp
        constructor
        · exact hodd
        · change P (34 - q) = true
          exact hp2
      simp [hc] at ha
    · cases hpx : P (34 - q) <;> simp_all
  · left
    cases hpq : P q <;> simp_all

/-- ★ 210.F. The partner `34−q` is ITSELF an odd small column in [3,31]
    for every odd q in [3,31]. So 210.E closes small-column values that
    are SHARED BY EVERY ROW (184.A's single shared divisor scan):
    zeroing one row has a GLOBAL cost. This is the structural reason
    dr219's engineered sparse-zero 0/1 MATRIX model cannot be promoted
    to a counterexample predicate for the corpus. -/
theorem partner_is_small_column210 (q : Nat)
    (hq3 : 3 ≤ q) (hq31 : q ≤ 31) (hodd : q % 2 = 1) :
    3 ≤ 34 - q ∧ 34 - q ≤ 31 ∧ (34 - q) % 2 = 1 := by
  omega

/- ===== 210.4 STATEMENT AGGREGATE ===== -/

def Statement210 : Prop :=
  NoCertWitness210 ∧
  (¬ CertificateSide209 primePred182 31 0 12) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ Result2) ∧
  (∀ P k Q, row197 P k Q = 0 ↔ ∀ q, q ≤ Q → atom197 P k q = 0) ∧
  (∀ P, row197 P 16 31 = 0 → ∀ q, q ≤ 31 → q % 2 = 1 →
     P q = false ∨ P (34 - q) = false) ∧
  (∀ q, 3 ≤ q → q ≤ 31 → q % 2 = 1 →
     3 ≤ 34 - q ∧ 34 - q ≤ 31 ∧ (34 - q) % 2 = 1)

theorem statement210 : Statement210 := by
  exact ⟨no_cert_witness210, not_certificate12_210,
    interface_iff_result2_210, row_zero_iff_atoms210,
    zero_row_kills_columns210, partner_is_small_column210⟩

end GoldbachATG.InterfaceEquivalence210
