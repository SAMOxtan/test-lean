/-
  Study 211 — THE RELATIVE MODEL, kernel-grade, and an honest correction
  of Study 210's over-reach.

  Continuous reading carried over: atg_fulltext.txt:82-133 (Thm 1.1,
  (1.1), Cor 1.2, cut-rank obstruction), WBenchmarkDichotomy204.lean
  (204.B/204.F/204.G/204.H), RouteADissection196.lean
  (BaseHitFor196, single_class_no_baseHit196, baseHitFor_real_is_frontier196),
  ResidueClassRigidity191.lean (singleClass191, rigidGo_single_class191),
  PrerequisiteClosure199.lean (199.C), and the dr218..dr222 measurements.

  FIRST-PRINCIPLES CORRECTION OF STUDY 210
  ---------------------------------------
  210.E/F proved that at FIXED Q=31, k=16, a zero row forces constraints
  on small odd columns shared by every row, so dr219's engineered
  sparse-zero 0/1 MATRIX model cannot be promoted to a predicate. dr222
  shows this coupling is a FIXED-Q / SMALL-k ARTEFACT:

  * In the TRUE corpus coordinate Q = k+1 (the q-range GROWS with k), the
    partner set is B_k = {2(k+1)-q : q odd, q <= k+1}, i.e. the odd
    integers in [k+1, 2k+1]. Its intersection with the q-domain [1,k+1]
    is EXACTLY {k+1} (one point) for every k = 4..512 measured.
  * The kill-sets S_k for target zero rows k in {4,8,...,512} are PAIRWISE
    DISJOINT (28/28 intersections = 0), so zeroing one row has NO global
    cost on the others at the true coordinate.
  * A concrete predicate P_sparse (primeB minus the 91 integers in the
    union of S_k) has exactly 91 zero rows and ALL target rows are zero.

  BUT: those 91 zero rows are BOUNDED (max = 655 at LIM=16384), so
  BaseHitFor196 P_sparse STILL HOLDS (take K=656). P_sparse is therefore
  NOT a counterexample — an honest downgrade of dr219's reach, and a
  SECOND downgrade of 210's "structural closure" claim.

  WHAT SURVIVES AS A REAL RELATIVE MODEL
  -------------------------------------
  The single-class predicate P211 (primeB restricted to 1 mod 4) has
  UNBOUNDED zeros (density 1/2, dr222 at LIM=16384), and 191.A /
  196.B' already certify kernel-grade that it fails BaseHitFor196. This
  file makes that model CONCRETE (an explicit Bool predicate, no axiom),
  instantiates EVERY certified shape law on it, and states the resulting
  verdict as a theorem: the shape laws plus the borrowed (1.1) density
  side do NOT decide Result2.

  RESULT2 remains OPEN. This is a relative-model theorem, NOT an
  impossibility theorem about Goldbach, and NOT a proof of Result2.
-/
import GoldbachATG.ATG11Bridge209
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.RouteADissection196
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.SpectralPointConstruction208
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.IndependentScale182
import GoldbachATG.CoreAttack112

namespace GoldbachATG.RelativeModel211

open GoldbachATG.ATG11Bridge209
open GoldbachATG.InterfaceEquivalence210
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.RouteADissection196
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.SpectralPointConstruction208
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112

/- ===== 211.1 THE CONCRETE RELATIVE-MODEL PREDICATE ===== -/

/-- primeB restricted to the 1 mod 4 class. A DEFINED Bool predicate:
    no axiom, no analytic input, fully decidable. -/
def P211 (q : Nat) : Bool := decide (primeB q = true ∧ q % 4 = 1)

/-- ★ 211.A. P211 is supported on a SINGLE residue class r = 1 mod 4.
    Unfold `decide`; simp reflects the conjunction; take .2. -/
theorem P211_singleClass211 : singleClass191 P211 1 := by
  intro q h
  simp [P211] at h
  exact h.2

/-- ★ 211.B (KERNEL-GRADE RELATIVE MODEL). P211 FAILS BaseHitFor196,
    by 196's unconditional single-class rigidity theorem instantiated at
    the explicit predicate. No axiom, no sorry. -/
theorem P211_no_baseHit211 : ¬ BaseHitFor196 P211 :=
  single_class_no_baseHit196 P211 1 P211_singleClass211 (by omega)

/- ===== 211.2 EVERY SHAPE LAW HOLDS ON THE RELATIVE MODEL ===== -/

/-- The certified shape laws are UNIVERSAL in P, so their instantiation
    on P211 is a kernel check, not an assumption. Aggregated explicitly
    so the relative-model claim is auditable in one statement. -/
def ShapeLawsOn211 : Prop :=
  (∀ Q K n, oddGap204 P211 Q K n + jointMass203 P211 Q K n =
      oddCount204 Q * n) ∧
  (∀ Q K n, oddGap204 P211 Q K n = colGapSum204 P211 Q K n) ∧
  (∀ Q K n, jointMass203 P211 Q K n ≤ oddCount204 Q * n) ∧
  (∀ Q K n m, jointMass203 P211 Q K (n + m) =
      jointMass203 P211 Q K n + jointMass203 P211 Q (K + n) m) ∧
  (∀ Q K, Bridge209 (jointMass203 P211 Q K) P211 Q K (oddCount204 Q)) ∧
  (∀ Q K, DensityStability209 P211 Q K (oddCount204 Q) 0) ∧
  (∀ Q K n m, F208 P211 Q K (n + m) =
      F208 P211 Q K n + F208 P211 Q (K + n) m)

/-- 211.C. All seven certified shape laws hold on P211. -/
theorem shape_laws_on_211 : ShapeLawsOn211 := by
  exact ⟨fun Q K n => oddGap_partition204 P211 Q K n,
    fun Q K n => oddGap_eq_colGapSum204 P211 Q K n,
    fun Q K n => mass_le_odd204 P211 Q K n,
    fun Q K n m => jointMass_add203 P211 Q K n m,
    fun Q K => bridge_constructive209 P211 Q K,
    fun Q K => corpus_free_density_stability209 P211 Q K,
    fun Q K n m => F_direct_sum208 P211 Q K n m⟩

/- ===== 211.3 THE VERDICT ===== -/

/-- ★ 211.D (HEADLINE, THEOREM-GRADE VERDICT). On the SAME predicate:
    (i) every certified shape law holds; (ii) the frontier's BaseHit
    fails. Meanwhile on the real predicate BaseHitFor196 is EQUIVALENT
    to Result2 (196 + 199.C), and the borrowed (1.1) interface premise
    is EQUIVALENT to Result2 (210.C). Hence the corpus shape laws and
    the borrowed ATG (1.1) density side DO NOT DECIDE Result2.

    This is a relative-model theorem: it does NOT prove Result2, does
    NOT refute it, and is NOT an impossibility theorem about Goldbach. -/
theorem corpus_axioms_do_not_decide_result2_211 :
    ShapeLawsOn211 ∧ ¬ BaseHitFor196 P211 ∧
    (BaseHitFor196 primePred182 ↔ BaseHit179) ∧
    (UniformColumns198 ↔ Result2) ∧
    (Result2Interface209 primePred182 31 0 12 ↔ Result2) := by
  exact ⟨shape_laws_on_211, P211_no_baseHit211,
    baseHitFor_real_is_frontier196, uniformColumns_iff_result2_199,
    interface_iff_result2_210⟩

/- ===== 211.4 THE COORDINATE CORRECTION, AS A LEAN THEOREM ===== -/

/-- ★ 211.E (WHY 210.E/F DOES NOT GENERALISE). At the TRUE coordinate
    Q = k+1, the partner 2(k+1)-q of an odd q <= k+1 is ALWAYS >= k+1:
    the partner set lands OUTSIDE the q-domain except at the single
    endpoint q = k+1. So zeroing a row does NOT constrain the small
    columns shared by every row. This is a kernel-grade statement of
    dr222's measurement (overlap exactly 1 for k=4..512), and the exact
    scope restriction on 210.E/F's global-coupling argument. -/
theorem partner_outside_qdomain211 (k q : Nat) (hq : q ≤ k + 1) :
    k + 1 ≤ 2 * (k + 1) - q := by
  omega

/-- ★ 211.F. The ONLY partner that can fall back inside the q-domain is
    q = k+1 (there 2(k+1)-q = k+1). Kernel version of "overlap = 1". -/
theorem partner_inside_iff_endpoint211 (k q : Nat) (hq : q ≤ k + 1) :
    2 * (k + 1) - q ≤ k + 1 → q = k + 1 := by
  omega

/- ===== 211.5 STATEMENT AGGREGATE ===== -/

def Statement211 : Prop :=
  singleClass191 P211 1 ∧
  (¬ BaseHitFor196 P211) ∧
  ShapeLawsOn211 ∧
  (BaseHitFor196 primePred182 ↔ BaseHit179) ∧
  (UniformColumns198 ↔ Result2) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ Result2) ∧
  (∀ k q, q ≤ k + 1 → k + 1 ≤ 2 * (k + 1) - q) ∧
  (∀ k q, q ≤ k + 1 → 2 * (k + 1) - q ≤ k + 1 → q = k + 1)

theorem statement211 : Statement211 := by
  exact ⟨P211_singleClass211, P211_no_baseHit211, shape_laws_on_211,
    baseHitFor_real_is_frontier196, uniformColumns_iff_result2_199,
    interface_iff_result2_210, partner_outside_qdomain211,
    partner_inside_iff_endpoint211⟩

end GoldbachATG.RelativeModel211
