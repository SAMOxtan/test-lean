/-
  Round206.lean — Deep Study 206 ledger. English derivation in the
  main document (section 206), Chinese verdict in the checklist.
  ANSWERS which papers were NOT READ but WANTED; reads the Nov-24
  Euclidean geometry paper, simultaneous adelic comparison and abs
  Lemma 9.6's proof continuously; judges the BOTTOM AXIOMS in the
  corpus one by one. spectralWidth206 (width of the projection) and
  carry206 give the DISCRETE HOMOGENEITY / SCALE LAW
  width(A+1)=2*width(A)+carry with an explicit 0/1 carry; the
  missing axiom is (iii) soft_W (log-sum-exp) direct-sum values,
  i.e. a genuine spectral point, plus the L-function zero spectrum
  behind Weil's explicit formula. Result2/Result1 remain OPEN.
  P RISES to 193; chi FLAT at 78 (100*193/244 = 78), by decide.
-/
import GoldbachATG.SpectralPointAxioms206
import GoldbachATG.SpectralBalanceStructure205
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.Progress
import Rounds.Round205

namespace GoldbachATG.Rounds.Round206

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.SpectralPointAxioms206
open GoldbachATG.SpectralBalanceStructure205
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ColumnCertificate198
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.Rounds.Round205
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

def chain206_real : List Nat := chain205_real ++ [205]
def forward206 : List Nat := forward205

theorem chain206_real_length : chain206_real.length = 206 := by native_decide
theorem forward206_length : forward206.length = 19 := by native_decide

def Z206_SpectralAxioms : Prop :=
  Statement206 ∧
  Statement205 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199 ∧
  SpectralCertificates206

theorem Z206_holds : Z206_SpectralAxioms := by
  exact ⟨statement206, statement205,
    uniformColumns_iff_result2_199, statement199,
    spectral_certificates206⟩

theorem round206_thm1 : Statement206 := statement206

theorem round206_thm2 :
    chain206_real.length = 206 /\
    forward206.length = 19 /\
    claims206.length = 244 /\ provedCount206 status206 = 193 /\
    frontierSize206 status206 = 51 /\ closureNum206 status206 = 78 /\
    history206.length = 201 /\
    provedCount206 status206 + frontierSize206 status206 = claims206.length := by
  exact ⟨chain206_real_length, forward206_length, by decide,
    progress206_proved, progress206_frontier, progress206_closure,
    progress206_history, progress206_partition⟩

end GoldbachATG.Rounds.Round206
