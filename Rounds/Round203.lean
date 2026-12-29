/-
  Round203.lean — Deep Study 203 ledger. English derivation in the
  main document (section 203), Chinese verdict in the checklist.
  DIRECTION CHECK on the 201/202 conclusion: ATG Lemma 16.2's
  certificate side is an UPPER bound on hits (positive hole density),
  NOT Result2 (a weak LOWER bound); the stability side is a STRONG
  lower bound from (1.1) that fails on the real scan. jointMass203 /
  jointGap203 are constructed, their exact partition and gap-window
  step proved, and atg_sides_complement203 shows ATG's contradiction
  needs one gap to be both linearly large and bounded. Result2 /
  Result1 remain OPEN; NOT an impossibility theorem. P RISES to 190;
  chi FLAT at 78 (100*190/241 = 78), by decide.
-/
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.TowerWindowCoordinates202
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.Progress
import Rounds.Round202

namespace GoldbachATG.Rounds.Round203

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.TowerWindowCoordinates202
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.CoreAttack112
open GoldbachATG.RankContraction131
open GoldbachATG.SACGramCertificate180
open GoldbachATG.IndependentScale182
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.Rounds.Round202
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

def chain203_real : List Nat := chain202_real ++ [202]
def forward203 : List Nat := forward202

theorem chain203_real_length : chain203_real.length = 203 := by native_decide
theorem forward203_length : forward203.length = 19 := by native_decide

def Z203_AssemblageDichotomy : Prop :=
  Statement203 ∧
  Statement202 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199 ∧
  DirectionCertificates203

theorem Z203_holds : Z203_AssemblageDichotomy := by
  exact ⟨statement203, statement202,
    uniformColumns_iff_result2_199, statement199,
    direction_certificates203⟩

theorem round203_thm1 : Statement203 := statement203

theorem round203_thm2 :
    chain203_real.length = 203 /\
    forward203.length = 19 /\
    claims203.length = 241 /\ provedCount203 status203 = 190 /\
    frontierSize203 status203 = 51 /\ closureNum203 status203 = 78 /\
    history203.length = 198 /\
    provedCount203 status203 + frontierSize203 status203 = claims203.length := by
  exact ⟨chain203_real_length, forward203_length, by decide,
    progress203_proved, progress203_frontier, progress203_closure,
    progress203_history, progress203_partition⟩

end GoldbachATG.Rounds.Round203
