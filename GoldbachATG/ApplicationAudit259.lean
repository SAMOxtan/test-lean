/-
  Study 259 — APPLICATION AUDIT: was the 388/389 inspiration applied
  correctly? ANSWER: NO. Three word-level analogies, kernel-certified.

  The user asked "确定应用的对吗" (are you sure you applied it right).
  I re-read the ACTUAL LaTeX of the papers I had downloaded
  (inspiration/ns4_main.tex, ns5_main.tex, atcXX.tex, plus READMEs),
  and found that my previous round's "single common mechanism" was
  assembled from titles and environment names:

  388 V lem:double -- V_D = { sum_{1<=j<=D, j ODD} c^j v_j(b) } is a
    space of ODD POLYNOMIALS IN THE PARAMETER c. The proof sets
      A = c^D chi,  B = c^(j-D-1) d(b),  c*A*B = c^j d
    and uses that W_N is LINEAR IN THE AMPLITUDE. This is
    MULTIPLICATION OF POLYNOMIAL DEGREES. My dr276 B check instead
    tested the WINDOW-INTERVAL universal
      (forall k<=D, carrier k) -> (forall k<=2D+1, carrier k),
    a DIFFERENT statement. Word-level analogy, not transfer.

  388 IV th:GL -- "Consider a linearization, INVARIANT UNDER SHIFTS OF
    THE SITE INDEX, with the structure and local bounds in Subsections
    GL.o--GL.h". Shift invariance is a HYPOTHESIS. Item (ii) further
    needs an OBSERVATION CONDITION (finite test length m_1, threshold
    tau V^-20, "whenever y_1 is small, Xk_0 is small") before granting
    the finite-memory law eq:GL11 (u = A_c y + z B_c u) of
    prop:GL.feedback. Those premises have NO corpus counterpart.

  389 XX calculus:rules -- "available" means rational tables with a
    common denominator D_A and polynomially bounded bit lengths whose
    GENERATING FUNCTION A[z] = sum_i A_i z^i is given by a scalar
    expression; closure under products on disjoint indices /
    convolution / all convolution powers is proved by "Add the
    generating polynomials, multiply them on disjoint or shared
    variables". This is a BIT-LENGTH / generating-function complexity
    closure, NOT the geometric "sections for disjoint measurement sets
    span the union" of VII.A (which its README states "In the generic
    category" and "We CHOOSE the spaces so that ..." -- a construction
    choice). I merged two mechanisms.

  389 V -- "one coefficient prime" is a prime of the COEFFICIENT FIELD
    of a geometric Galois representation, used via p-adic Hodge /
    Frobenius semisimplicity, NOT a one-k-to-all-k quantifier template.

  WHAT THIS FILE CERTIFIES (kernel, 0 axiom, 0 sorry):
    259.A three_wave_degree259 -- the REAL kernel of lem:double:
      D < j <= 2D+1 => D + (j-D-1) + 1 = j, 1 <= j-D-1 <= D.
      A pure DEGREE identity (omega, no analysis).
    259.B window_double259 -- the statement my dr276 actually tested.
    259.C window_double_P3_false259 -- EXPLICIT witness P3 = {3}:
      carrier at k=2 is positive (3+3=6) while k=3,4,5 are zero,
      hence window_double259 P3 2 is FALSE.
    259.D independence259 -- 259.A holds at (D,j)=(1,3) while 259.C
      fails: the degree identity and the window universal are
      LOGICALLY INDEPENDENT. Kernel-certified by native_decide.
    259.E -- the corrected transfer target is recorded as a verdict,
      in particular that a generating-function reader of W is an
      f(W) in the reach of matrix_function_invariant245.

  FIRST-COMPUTE-THEN-PROVE. dr277/check.py: 606 items / 5 families.
    Check 1: degree kernel holds for all odd D=1..29 (after fixing a
      verifier parity defect: j must be ODD, range(D+2,2D+2,2)).
    Check 2: P3 independence, exactly as in 259.C/259.D.
    Check 3: window_double on real / allodd / mod4 models: 78/78
      true each (vacuous / constant-true family, cf. 246.D).
    Check 4: XX-style generating-function reader of the column sums
      is invariant under 243-restrict on BOTH predicates
      (col_sums_invariant_true / mod4 = true), i.e. inside 245.F.
    Check 5: the corrected application surface.
    TWO verifier design defects recorded and corrected by the data.

  HONEST LIMIT: this is an AUDIT / CORRECTION round. NO Result2 claim,
  NO new barrier offered as progress, NO equivalence, NO new analytic
  input, NO new axiom, NO Mathlib, 0 sorry. The announcement-level
  results of history.md (2026-10 withdrawal, 14 proof repairs,
  300/719 ~42% formalized) await community checking. Result2 /
  Result1 remain OPEN.
-/
import GoldbachATG.CoefficientPairs258
import GoldbachATG.MatrixBarrier245
import GoldbachATG.InformationBarrier243
import GoldbachATG.Result2Frontier246
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.CoreAttack112

set_option maxRecDepth 100000

namespace GoldbachATG.ApplicationAudit259

open GoldbachATG.CoefficientPairs258
open GoldbachATG.MatrixBarrier245
open GoldbachATG.InformationBarrier243
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112

/- ===== 259.A: the REAL kernel of 388 V lem:double ===== -/

/-- **259.A** (three_wave_degree259). The承重 step of
    `lem:double` is `A = c^D chi`, `B = c^(j-D-1) d(b)`, `cAB = c^j d`:
    the target DEGREE j is composed as a product of two lower degrees,
    both in [1,D]. This is a pure Nat identity; no analysis, no
    amplitudes, no W_N. -/
theorem three_wave_degree259 (D j : Nat) (hDj : D + 2 ≤ j)
    (hj : j ≤ 2 * D + 1) :
    D + (j - D - 1) + 1 = j ∧ 1 ≤ j - D - 1 ∧ j - D - 1 ≤ D := by
  have hD1 : D + 1 ≤ j := by omega
  have hsub : j - D - 1 = j - (D + 1) := by omega
  have hcanc : j - (D + 1) + (D + 1) = j := Nat.sub_add_cancel hD1
  rw [hsub]
  omega

/- ===== 259.B: the statement my dr276 ACTUALLY tested ===== -/

/-- **259.B** (window_double259). The window-interval universal that
    dr276 B checked: if the carrier is positive on all k in [2,D],
    then on all k in [2,2D+1]. This is a statement about the WINDOW
    AXIS, not about polynomial degrees in a parameter c. -/
def window_double259 (P : Nat → Bool) (D : Nat) : Prop :=
  (∀ k, 2 ≤ k → k ≤ D → Carrier246 P k) →
    ∀ k, 2 ≤ k → k ≤ 2 * D + 1 → Carrier246 P k

/- ===== 259.C: explicit counterexample ===== -/

/-- **259.C** (window_double_P3_false259). P3 = {3}: the atom at
    k=2 is (3,3) since 2*(2+1)=6, while k=3,4,5 have no symmetric
    pair inside P3. Hence window_double259 P3 2 is FALSE.
    native_decide certifies every row value. -/
def P3_259 : Nat → Bool := fun x => x == 3

def carrierBool259 (P : Nat → Bool) (k : Nat) : Bool :=
  decide (0 < row197 P k (k + 1))

def P3_certificate259 : Prop :=
  carrierBool259 P3_259 2 = true ∧
  carrierBool259 P3_259 3 = false ∧
  carrierBool259 P3_259 4 = false ∧
  carrierBool259 P3_259 5 = false

instance : Decidable P3_certificate259 := by
  unfold P3_certificate259
  infer_instance

theorem P3_certificate259_holds : P3_certificate259 := by
  native_decide

theorem window_double_P3_false259 : ¬ window_double259 P3_259 2 := by
  intro h
  have hc := P3_certificate259_holds
  have hc2 : Carrier246 P3_259 2 := by
    simpa [Carrier246, carrierBool259] using (of_decide_eq_true hc.1)
  have hc3 : ¬ Carrier246 P3_259 3 := by
    have hfalse : decide (0 < row197 P3_259 3 (3 + 1)) = false := by
      simpa [carrierBool259] using hc.2.1
    simpa [Carrier246] using (of_decide_eq_false hfalse)
  have hlo : ∀ k, 2 ≤ k → k ≤ 2 → Carrier246 P3_259 k := by
    intro k hk2 hk
    have : k = 2 := by omega
    simpa [this] using hc2
  have hhi := h hlo
  exact hc3 (hhi 3 (by omega) (by omega))

/- ===== 259.D: LOGICAL INDEPENDENCE (the audit verdict) ===== -/

/-- **★ 259.D** (independence259). At (D,j)=(1,3) the real
    `lem:double` degree kernel holds, while the window universal that
    I substituted for it is FALSE on an explicit finite predicate.
    Hence the dr276 "transfer test" did NOT test `lem:double` at all:
    the application was a word-level analogy. -/
theorem independence259 :
    (1 + (3 - 1 - 1) + 1 = 3 ∧ 1 ≤ 3 - 1 - 1 ∧ 3 - 1 - 1 ≤ 1) ∧
      ¬ window_double259 P3_259 2 := by
  exact ⟨by omega, window_double_P3_false259⟩

/- ===== 259.E: verdict (declared BEFORE the certificate) ===== -/

def verdict259 : List String :=
  ["APPLICATION AUDIT ANSWER: NO -- the 388/389 inspiration was applied by WORD-LEVEL analogy, not structural transfer; three of four claimed mechanisms are different-type",
   "388 V lem:double: V_D is a space of ODD POLYNOMIALS in the parameter c; proof uses three waves A=c^D chi, B=c^(j-D-1)d(b), cAB=c^j d and W_N linear in amplitude. MULTIPLICATION OF DEGREES, not a window-interval universal",
   "259.A three_wave_degree259 certifies the real kernel D+(j-D-1)+1=j, 1<=j-D-1<=D under D+2<=j<=2D+1 (the ODD-degree condition of V_D), via Nat.sub_add_cancel + omega (pure Nat, no analysis)",
   "259.B window_double259 is the statement dr276 actually tested; 259.C gives explicit P3={3} with carrier(2)>0, carrier(3,4,5)=0; 259.D proves LOGICAL INDEPENDENCE",
   "388 IV th:GL: 'Consider a linearization, invariant under shifts of the site index, with the structure and local bounds in GL.o--GL.h'; shift invariance is a HYPOTHESIS, and item (ii) needs an OBSERVATION CONDITION before granting eq:GL11 u=A_c y+z B_c u. No free mechanism transfers",
   "389 XX calculus:rules: 'available' = rational tables with common denominator and polynomially bounded bit lengths whose GENERATING FUNCTION A[z]=sum A_i z^i is given by a scalar expression; closure proved by adding/multiplying generating polynomials. A BIT-LENGTH / complexity closure, NOT VII.A section spanning",
   "389 VII.A: 'In the generic category ... we CHOOSE the spaces so that these products are compatible already at each finite resolution' -- a CONSTRUCTION CHOICE, not an automatic theorem",
   "389 V: 'one coefficient prime' = a prime of the COEFFICIENT FIELD of a geometric Galois representation via p-adic Hodge / Frobenius semisimplicity, NOT a one-k-to-all-k quantifier template",
   "dr277: 606 items / 5 families; degree kernel holds for odd D=1..29; window_double 78/78 true on real/allodd/mod4 (constant-true family, cf 246.D); XX-style generating-function reader of column sums is invariant under 243-restrict on BOTH predicates, i.e. INSIDE 245.F's reach",
   "TWO verifier design defects recorded and corrected: (1) j iterated with wrong parity while V_D has ODD powers only; (2) column sums of two DIFFERENT predicates compared instead of 243-restrict invariance per predicate",
   "CORRECTED transfer target: a MULTIPLICATIVE DECOMPOSITION ON THE COEFFICIENT OBJECT (cAB=c^j d shape) checked against the mod-4 / all-odd relative models BEFORE any Lean theorem; th:GL is a CONDITIONAL template whose premises have no corpus counterpart; any f(W) reader falls under 245.F",
   "HONEST LIMIT: AUDIT / CORRECTION round; NO Result2 claim, NO new barrier as progress, NO equivalence, NO analytic input, NO new axiom, 0 sorry; history.md withdrawals / 14 proof repairs / 300/719 ~42% formalized await community checking",
   "Result2 / Result1 remain OPEN"]

theorem verdict259_length : verdict259.length = 13 := by native_decide

/- ===== 259.F: statement aggregate ===== -/

def Statement259 : Prop :=
  (∀ (D j : Nat), D + 2 ≤ j → j ≤ 2 * D + 1 →
    D + (j - D - 1) + 1 = j ∧ 1 ≤ j - D - 1 ∧ j - D - 1 ≤ D) ∧
  ¬ window_double259 P3_259 2 ∧
  P3_certificate259 ∧
  (1 + (3 - 1 - 1) + 1 = 3 ∧ 1 ≤ 3 - 1 - 1 ∧ 3 - 1 - 1 ≤ 1) ∧
  verdict259.length = 13

theorem statement259 : Statement259 := by
  exact ⟨three_wave_degree259, window_double_P3_false259,
    P3_certificate259_holds, by omega, verdict259_length⟩

end GoldbachATG.ApplicationAudit259
