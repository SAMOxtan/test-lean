/-
  Round 209 (English). The borrowed ATG (1.1) conditional chain.

  CorpusAxioms → [ATG Thm 1.1 (1.1)] → Bridge209 → Result2Interface209
    → DensityStability209 → ¬ CertificateSide209 → UniformColumns198
    → Result2  (199.C).

  README hard rules: the Result2 conclusion of
  `result2_of_corpus_atg11_209` carries its FULL assumption list in its type;
  no `theorem Result2`; this round is registered in lakefile.toml roots.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.ATG11Bridge209
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ColumnCertificate198
import Rounds.Round208

namespace GoldbachATG.Rounds.Round209

open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.IndependentScale182

/-- The chain, as a list of the exact objects used (no English restatement
    is load-bearing; the kernel checks the Lean declarations). -/
def chain209 : List String :=
  ["CorpusAxioms", "atg_1_1_stability209", "Bridge209",
   "Result2Interface209", "DensityStability209", "CertificateSide209",
   "UniformColumns198", "Result2"]

theorem chain209_length : chain209.length = 8 := by native_decide

/-- One kernel check for the round: the aggregate statement, the frontier
    equivalence, and the constructive bridge on the real scan. -/
def Z209_ATG11Bridge : Prop :=
  Statement209 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  Bridge209 (jointMass203 primePred182 31 0) primePred182 31 0 (oddCount204 31) ∧
  oddCount204 31 = 16 ∧
  chain209.length = 8

theorem Z209_holds : Z209_ATG11Bridge := by
  exact ⟨statement209, uniformColumns_iff_result2_199,
    bridge_constructive209 primePred182 31 0,
    wbench_certificates204.1, chain209_length⟩

theorem round209_thm1 : Statement209 := statement209

/-- The non-vacuity window on the real scan: λ = 0 is excluded (209.C'),
    while 1 ≤ oddCount204 31 (λ ≥ 1 available). -/
theorem round209_thm2 :
    1 ≤ oddCount204 31 ∧
    (∀ cap, ¬ (ATG11_209
        (jointMass203 primePred182 31 0) (oddCount204 31) 0 cap ∧
       Bridge209 (jointMass203 primePred182 31 0)
         primePred182 31 0 (oddCount204 31))) := by
  exact nonvacuity_window209 31 (by omega)

end GoldbachATG.Rounds.Round209
