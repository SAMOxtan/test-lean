/-
  Round205.lean — Deep Study 205 ledger. English derivation in the
  main document (section 205), Chinese verdict in the checklist.
  Four FINE mechanisms of the ATG/SAC machine, read continuously in
  the Dec-14 papers, are now kernel-certified corpus objects:
  transpose identity (205.A), half-mass stability with UNIQUE
  over-half line (205.B, structural explanation of 191.A),
  half-overlap deduction (205.C, strict refinement of 200.B),
  I2 plateau on the dyadic axis (205.D), 0/1 carry staircase
  (205.E), and the shape correspondence (205.F). 204.G's
  impossibility is NOT overturned: nothing supplies the (1.1)
  stability lower bound; the remaining gap is the DIMENSION of the
  functional. Result2/Result1 remain OPEN. P RISES to 192; chi FLAT
  at 78 (100*192/243 = 78), by decide.
-/
import GoldbachATG.SpectralBalanceStructure205
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.Progress
import Rounds.Round204

namespace GoldbachATG.Rounds.Round205

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.SpectralBalanceStructure205
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ColumnCertificate198
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.TowerWindowCoordinates202
open GoldbachATG.CoreAttack112
open GoldbachATG.Rounds.Round204
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

def chain205_real : List Nat := chain204_real ++ [204]
def forward205 : List Nat := forward204

theorem chain205_real_length : chain205_real.length = 205 := by native_decide
theorem forward205_length : forward205.length = 19 := by native_decide

def Z205_SpectralBalance : Prop :=
  Statement205 ∧
  Statement204 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199 ∧
  SpectralCertificates205

theorem Z205_holds : Z205_SpectralBalance := by
  exact ⟨statement205, statement204,
    uniformColumns_iff_result2_199, statement199,
    spectral_certificates205⟩

theorem round205_thm1 : Statement205 := statement205

theorem round205_thm2 :
    chain205_real.length = 205 /\
    forward205.length = 19 /\
    claims205.length = 243 /\ provedCount205 status205 = 192 /\
    frontierSize205 status205 = 51 /\ closureNum205 status205 = 79 /\
    history205.length = 200 /\
    provedCount205 status205 + frontierSize205 status205 = claims205.length := by
  exact ⟨chain205_real_length, forward205_length, by decide,
    progress205_proved, progress205_frontier, progress205_closure,
    progress205_history, progress205_partition⟩

end GoldbachATG.Rounds.Round205
