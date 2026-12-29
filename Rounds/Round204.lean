/-
  Round204.lean — Deep Study 204 ledger. English derivation in the
  main document (section 204), Chinese verdict in the checklist.
  CORRECTS 203's benchmark: ATG's w is the achievable hit maximum W
  (odd columns), not Q; even columns are structural holes for ANY
  predicate, so 203's "stability false" was trivial. Rebuilds BOTH
  ATG sides on W, constructs oddGap204 and the bridge to 200/201's
  certified column holes, proves constructive unboundedness,
  KERNEL-GRADE impossibility of the (1.1) stability side, and the
  Result2 sandwich c*n <= oddGap <= (W-1)*n. Result2/Result1 remain
  OPEN; NOT about Goldbach's impossibility. P RISES to 191; chi FLAT
  at 78 (100*191/242 = 78), by decide.
-/
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.TowerWindowCoordinates202
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.Progress
import Rounds.Round203

namespace GoldbachATG.Rounds.Round204

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.TowerWindowCoordinates202
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.CoreAttack112
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.IndependentScale182
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.Rounds.Round203
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

def chain204_real : List Nat := chain203_real ++ [203]
def forward204 : List Nat := forward203

theorem chain204_real_length : chain204_real.length = 204 := by native_decide
theorem forward204_length : forward204.length = 19 := by native_decide

def Z204_WBenchmark : Prop :=
  Statement204 ∧
  Statement203 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199 ∧
  WBenchCertificates204

theorem Z204_holds : Z204_WBenchmark := by
  exact ⟨statement204, statement203,
    uniformColumns_iff_result2_199, statement199,
    wbench_certificates204⟩

theorem round204_thm1 : Statement204 := statement204

theorem round204_thm2 :
    chain204_real.length = 204 /\
    forward204.length = 19 /\
    claims204.length = 242 /\ provedCount204 status204 = 191 /\
    frontierSize204 status204 = 51 /\ closureNum204 status204 = 78 /\
    history204.length = 199 /\
    provedCount204 status204 + frontierSize204 status204 = claims204.length := by
  exact ⟨chain204_real_length, forward204_length, by decide,
    progress204_proved, progress204_frontier, progress204_closure,
    progress204_history, progress204_partition⟩

end GoldbachATG.Rounds.Round204
