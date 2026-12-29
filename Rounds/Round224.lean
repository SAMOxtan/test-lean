/-
  Round 224 (English). THE SPARSE PRIME COLUMNS SUPPLY AN
  UNCONDITIONAL POSITIVE-DENSITY CERTIFICATE, SO THE (1.1) LOSS
  DENSITY MUST GROW WITH THE WINDOW.

  Continuous body reading (local corpus):
  UniformSizeBarrier197.lean 497-523 (atom197, row197, cum197),
  WBenchmarkDichotomy204.lean 116-140/169-243 (oddCount204,
  oddGap204, atom_le_one204, row_le_odd204, oddGap_partition204),
  IndependentScale182.lean 144 (primePred182 = primeB),
  BonferroniCeiling123.lean 435-455 (crt_composite123),
  CoreAttack112.lean 46-91 (primeB, primeB_spec),
  ATG11Bridge209.lean 74-260, DeficitProfile223.lean,
  InterfaceEquivalence210.lean 63-93, TowerWindow222.lean 155-305,
  ColumnCertificate198.lean 224-275. Methodology calibration from the
  papers read in 220-223 (Feng arXiv:2612.21913, ATG Thm 8.1/6.1,
  Zenodo 25135691, Eto arXiv:2612.39031), no import.

  Fresh diagnosis (NOT a restatement of 223): 223 reduced the missing
  (1.1) input to boundedness of one monotone Nat sequence and showed
  no finite prefix decides it. This round asks whether the corpus
  already contains an UNCONDITIONAL COLUMN fact deciding a whole
  region of that tail property. atom197 requires primePred182 q = true
  for the LEFT coefficient q <= Q, and most odd q <= Q are NOT prime,
  so EVERY row <= s(Q) := #odd prime columns. Hence the shortfall
  walk has an unconditional rate c(Q) = oddCount204 Q - s(Q) of dead
  odd columns: a CertificateSide209 at rate c(Q), true for EVERY
  offset and EVERY n. c(Q) is unbounded (explicit Q = 6T+3 via
  crt_composite123's composite witnesses). Consequences: lam < c(Q)
  refutes stability at every cap and offset; 223's deficit profile is
  DECIDED unbounded in that range; the borrowed (1.1) chain is
  inconsistent below the sparsity rate; and the loss density cannot
  be a universal constant.

  dr239: 2708 items / 0 failures / 2708 families of independent
  Python measurement (count identity, stepping lemmas, unboundedness,
  row bound, certificate, stability refutation, linear deficit,
  explicit counterexample, no-uniform-density, chain inconsistency,
  column-vs-row specificity, kernel certificates).

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.DeficitProfile223
import GoldbachATG.ATG11Bridge209
import GoldbachATG.InterfaceEquivalence210
import Rounds.Round223

namespace GoldbachATG.Rounds.Round224

open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.DeficitProfile223
open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.IndependentScale182

def chain224 : List String :=
  ["224.C row <= prime columns", "224.D unconditional certificate at c(Q)",
   "224.B c(6T+3) >= T unbounded", "224.E lam < c(Q) refutes stability",
   "224.F deficit decided unbounded", "224.G (1.1) chain inconsistent below c(Q)",
   "224.H loss density must grow", "210.C interface equiv Result2",
   "Result2"]

theorem chain224_length : chain224.length = 9 := by native_decide

def Z224_SparseColumns : Prop :=
  Statement224 ∧
  (∀ Q K, CertificateSide209 primePred182 Q K (SparseRate224 Q)) ∧
  (∀ Q K lam cap, lam < SparseRate224 Q →
     ¬ DensityStability209 primePred182 Q K lam cap) ∧
  (∀ lam cap, ∃ Q, ∀ K,
     ¬ DensityStability209 primePred182 Q K lam cap) ∧
  (∀ T, T ≤ SparseRate224 (6 * T + 3)) ∧
  chain224.length = 9

theorem Z224_holds : Z224_SparseColumns := by
  exact ⟨statement224, certificate_side_sparsity224,
    no_stability_below_sparse_rate224, no_uniform_loss_density224,
    sparse_rate_unbounded224, chain224_length⟩

theorem round224_thm1 : Statement224 := statement224

/-- The certificate/refutation pair, with the assumption list in the
    type (README hard rule). -/
theorem round224_thm2 (Q K lam cap N : Nat)
    (hlc : lam < SparseRate224 Q) :
    (CertificateSide209 primePred182 Q K (SparseRate224 Q)) ∧
    (¬ DensityStability209 primePred182 Q K lam cap) ∧
    ((SparseRate224 Q - lam) * N ≤
       DeficitUpTo223 primePred182 Q K lam N) := by
  exact ⟨certificate_side_sparsity224 Q K,
    no_stability_below_sparse_rate224 Q K lam cap hlc,
    deficit_unbounded_below_sparse_rate224 Q K lam N hlc⟩

end GoldbachATG.Rounds.Round224
