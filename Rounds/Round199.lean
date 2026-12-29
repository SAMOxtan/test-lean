/-
  Round199.lean — Deep Study 199 ledger. PROVE EVERY PROVABLE
  PREREQUISITE IN ONE SHOT, THEN SAY WHAT REMAINS.
  statement199 aggregates EVERY unconditional prerequisite that
  148..198 ever consumed, certified by the kernel in one compile.
  199.A baseHit_gives_uniformColumns199 proves the BACKWARD direction
  (195.C + gramAtom180 unfolding + apTail136_crt_bridge148 rfl +
  crt0_exact177), so 199.B uniformColumns_iff_baseHit199 is an exact
  equivalence and 199.C uniformColumns_iff_result2_199 shows the
  sole remaining statement IS the target: no intermediate provable
  prerequisite exists. 199.D discharges the free layer certificates.
  Result2 / Result1 remain OPEN; NOT an impossibility theorem.
  P RISES to 186; chi FLAT at 78 (100*186/237 = 78), by decide.
-/
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.Progress
import Rounds.Round198

namespace GoldbachATG.Rounds.Round199

open GoldbachATG.Progress
open GoldbachATG.ColumnCertificate198
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.Rounds.Round198
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain199_real : List Nat := chain198_real ++ [198]
def forward199 : List Nat := forward198

theorem chain199_real_length : chain199_real.length = 199 := by native_decide
theorem forward199_length : forward199.length = 19 := by native_decide

def Z199_PrerequisiteClosure : Prop :=
  AllPrerequisites199 ∧
  (UniformColumns198 ↔ GoldbachATG.SACPlatformCertificate179.BaseHit179) ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  (∀ q, BHit197 (colDepth198 q)) ∧
  Statement198

theorem Z199_holds : Z199_PrerequisiteClosure := by
  exact ⟨statement199, uniformColumns_iff_baseHit199,
    uniformColumns_iff_result2_199, layer_certificate_fires198,
    statement198⟩

theorem round199_thm1 : AllPrerequisites199 := statement199

theorem round199_thm2 :
    chain199_real.length = 199 /\
    forward199.length = 19 /\
    claims199.length = 237 /\ provedCount199 status199 = 186 /\
    frontierSize199 status199 = 51 /\ closureNum199 status199 = 78 /\
    history199.length = 194 /\
    provedCount199 status199 + frontierSize199 status199 = claims199.length := by
  exact ⟨chain199_real_length, forward199_length, by decide,
    progress199_proved, progress199_frontier, progress199_closure,
    progress199_history, progress199_partition⟩

end GoldbachATG.Rounds.Round199
