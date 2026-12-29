/-
  Round 210 (English). The borrowed ATG (1.1) chain is localised exactly.

  210.C: Result2Interface209 primePred182 31 0 12 <-> Result2.
  210.E/F: the loose sparse-zero 0/1 matrix model cannot be promoted to
  a corpus predicate, because a zero row at k=16 forces constraints on
  the small odd columns shared by EVERY row.

  README hard rules: no `theorem Result2`; this round is registered in
  lakefile.toml roots; the only Result2 conclusions are conditional or
  equivalences. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.ATG11Bridge209
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ColumnCertificate198
import Rounds.Round209

namespace GoldbachATG.Rounds.Round210

open GoldbachATG.InterfaceEquivalence210
open GoldbachATG.ATG11Bridge209
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ColumnCertificate198
open GoldbachATG.IndependentScale182

def chain210 : List String :=
  ["CorpusAxioms", "atg_1_1_stability209", "Bridge209",
   "DensityStability209", "CertificateSide209", "Result2Interface209",
   "Result2"]

theorem chain210_length : chain210.length = 7 := by native_decide

def Z210_InterfaceEquivalence : Prop :=
  Statement210 ∧
  NoCertWitness210 ∧
  (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) ∧
  (GoldbachATG.Result2 → Result2Interface209 primePred182 31 0 12) ∧
  chain210.length = 7

theorem Z210_holds : Z210_InterfaceEquivalence := by
  exact ⟨statement210, no_cert_witness210, interface_iff_result2_210,
    interface_of_result2_210, chain210_length⟩

theorem round210_thm1 : Statement210 := statement210

/-- The closed witness value, independently calibrated by dr220:
    oddGap204 primePred182 31 0 24 = 285 < 288 = 12*24. -/
theorem round210_thm2 : NoCertWitness210 := no_cert_witness210

end GoldbachATG.Rounds.Round210
