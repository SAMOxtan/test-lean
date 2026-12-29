/-
  Round 211 (English). The kernel-grade relative model and the honest
  correction of Study 210's over-reach.

  211.B: an EXPLICIT Bool predicate P211 (primeB restricted to 1 mod 4)
  fails BaseHitFor196, by 196's unconditional single-class rigidity.
  211.C: every certified shape law holds on that same predicate.
  211.D: hence the shape laws + borrowed (1.1) density side do NOT decide
  Result2. 211.E/F: 210.E/F's global coupling is a fixed-Q artefact.

  README hard rules: no `theorem Result2`; this round is registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.RelativeModel211
import GoldbachATG.ATG11Bridge209
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.RouteADissection196
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.SACPlatformCertificate179
import Rounds.Round210

namespace GoldbachATG.Rounds.Round211

open GoldbachATG.RelativeModel211
open GoldbachATG.ATG11Bridge209
open GoldbachATG.InterfaceEquivalence210
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.IndependentScale182
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.RouteADissection196
open GoldbachATG.ColumnCertificate198

def chain211 : List String :=
  ["P211", "singleClass191", "single_class_no_baseHit196",
   "ShapeLawsOn211", "BaseHitFor196", "UniformColumns198",
   "Result2Interface209", "Result2"]

theorem chain211_length : chain211.length = 8 := by native_decide

/-- One kernel check for the round: the aggregate statement, the concrete
    relative model, and the two exact frontier equivalences. -/
def Z211_RelativeModel : Prop :=
  Statement211 ∧
  singleClass191 P211 1 ∧
  (¬ BaseHitFor196 P211) ∧
  ShapeLawsOn211 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) ∧
  chain211.length = 8

theorem Z211_holds : Z211_RelativeModel := by
  exact ⟨statement211, P211_singleClass211, P211_no_baseHit211,
    shape_laws_on_211, uniformColumns_iff_result2_199,
    interface_iff_result2_210, chain211_length⟩

theorem round211_thm1 : Statement211 := statement211

/-- The honest scope restriction on 210.E/F, as a kernel theorem. -/
theorem round211_thm2 : ∀ k q, q ≤ k + 1 → k + 1 ≤ 2 * (k + 1) - q :=
  partner_outside_qdomain211

end GoldbachATG.Rounds.Round211
