/-
  Round207.lean — Deep Study 207 ledger. English derivation in the
  main document (section 207), Chinese verdict in the checklist.
  Continuous close reading of EMW (1-340), Beal (1-260), abc (1-60,
  280-399), Leopoldt (1-60, 490-550) reads out ONE cross-domain
  machine: abc's DISTINGUISHED POSITION M (record the choice only at
  M), bounded-increase pigeonhole step, all-positions-together
  estimate avoiding the log m term, EMW's first-order coefficient
  / multiplicity two, Leopoldt's structural rank = actual rank,
  and the strict positive gain-cost margin. Five Nat-level pieces
  are now kernel-certified corpus theorems. 204.G/200.G NOT
  overturned: the missing piece is still axiom (iii) soft_W / the
  spectral point plus the L-function zero spectrum. Result2/Result1
  remain OPEN. P RISES to 194; chi FLAT at 79 (100*194/245 = 79),
  by decide.
-/
import GoldbachATG.DistinguishedPositionStructure207
import GoldbachATG.SpectralPointAxioms206
import GoldbachATG.SpectralBalanceStructure205
import GoldbachATG.Progress
import Rounds.Round206

namespace GoldbachATG.Rounds.Round207

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.DistinguishedPositionStructure207
open GoldbachATG.SpectralPointAxioms206
open GoldbachATG.SpectralBalanceStructure205
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.Rounds.Round206
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

def chain207_real : List Nat := chain206_real ++ [206]
def forward207 : List Nat := forward206

theorem chain207_real_length : chain207_real.length = 207 := by native_decide
theorem forward207_length : forward207.length = 19 := by native_decide

def Z207_DistinguishedPosition : Prop :=
  Statement207 ∧
  Statement206 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199 ∧
  DPCertificates207

theorem Z207_holds : Z207_DistinguishedPosition := by
  exact ⟨statement207, statement206,
    uniformColumns_iff_result2_199, statement199,
    dp_certificates207⟩

theorem round207_thm1 : Statement207 := statement207

theorem round207_thm2 :
    chain207_real.length = 207 /\
    forward207.length = 19 /\
    claims207.length = 245 /\ provedCount207 status207 = 194 /\
    frontierSize207 status207 = 51 /\ closureNum207 status207 = 79 /\
    history207.length = 202 /\
    provedCount207 status207 + frontierSize207 status207 = claims207.length := by
  exact ⟨chain207_real_length, forward207_length, by decide,
    progress207_proved, progress207_frontier, progress207_closure,
    progress207_history, progress207_partition⟩

end GoldbachATG.Rounds.Round207
