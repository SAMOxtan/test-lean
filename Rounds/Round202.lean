/-
  Round202.lean — Deep Study 202 ledger. English derivation in the
  main document (section 202), Chinese verdict in the checklist.
  CONTINUES the concurrent Study 201 (TruncatedCorrection201) and
  Study 200 (SymmetricAssemblage200): after 200.G forces the point M
  to MOVE and 201.G proves constructive unbounded gap growth, this
  round asks IN WHICH COORDINATE the CRT obstruction acts.
  tower_mod_twelve202 gives the exact 0/6 dichotomy;
  TowerClassAvailability202 REFUTES the class-mismatch guess
  (shape-free, eight closed certificates);
  tower_partner_beyond_small202 locates the obstruction at the LOWER
  BOUND ON q (a WINDOW fact, not a residue fact);
  towerWindow202 / towerWindow_step202 give a CONSTANT POSITIVE
  increment on the surviving coordinate. Result2 / Result1 remain
  OPEN; NOT an impossibility theorem. P RISES to 189; chi FLAT at 78
  (100*189/240 = 78), by decide.
-/
import GoldbachATG.TowerWindowCoordinates202
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.Progress
import Rounds.Round201

namespace GoldbachATG.Rounds.Round202

set_option maxRecDepth 100000

open GoldbachATG.Progress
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
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.Rounds.Round201
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

def chain202_real : List Nat := chain201_real ++ [201]
def forward202 : List Nat := forward201

theorem chain202_real_length : chain202_real.length = 202 := by native_decide
theorem forward202_length : forward202.length = 19 := by native_decide

abbrev TowerCertificates202 : Prop :=
  crtPoint123 1 1 = 12 ∧
  crtPoint123 2 2 = 90 ∧
  crtPoint123 3 3 = 840 ∧
  crtPoint123 4 4 = 9450 ∧
  crtPoint123 5 5 = 124740 ∧
  towerWindow202 3 2 = 308 ∧
  towerWindow202 3 3 = 413

theorem tower_certificates202 : TowerCertificates202 := by
  native_decide

def Z202_TowerWindowCoordinates : Prop :=
  Statement202 ∧
  Statement200 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199 ∧
  TowerCertificates202

theorem Z202_holds : Z202_TowerWindowCoordinates := by
  exact ⟨statement202, statement200,
    uniformColumns_iff_result2_199, statement199,
    tower_certificates202⟩

theorem round202_thm1 : Statement202 := statement202

theorem round202_thm2 :
    chain202_real.length = 202 /\
    forward202.length = 19 /\
    claims202.length = 240 /\ provedCount202 status202 = 189 /\
    frontierSize202 status202 = 51 /\ closureNum202 status202 = 78 /\
    history202.length = 197 /\
    provedCount202 status202 + frontierSize202 status202 = claims202.length := by
  exact ⟨chain202_real_length, forward202_length, by decide,
    progress202_proved, progress202_frontier, progress202_closure,
    progress202_history, progress202_partition⟩

/- Closed finite certificates; computed by independent replication
   BEFORE statement (concrete Nat only, decidable). -/
end GoldbachATG.Rounds.Round202
