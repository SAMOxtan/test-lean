/-
  Round 226 (English). A DIRECT CONSTRUCTIVE BRIDGE FROM THE DIAGONAL
  ATOM ROW TO THE CORPUS COUNT `r N`, WITH THE EVEN-PRIME CORNER
  EXACTLY ISOLATED.

  Continuous body reading (local corpus):
  Basic.lean 20-45 (primeB, divScan, countPairs, r, IsEven, Result1,
  Result2), CoreAttack112.lean 46-91/96-180 (primeB_spec,
  countPairs112_pos_gives_pair, rC_ge_one_of_pair, concrete_iff_tail),
  Ledge113.lean 115-135 (r_pointwise113,
  definitional_bridge_is_theorem113), UniformSizeBarrier197.lean
  497-523, IndependentScale182.lean 144, AdditiveBasis174.lean
  275-300 (primeB_even_composite174), SparseColumnCertificate224.lean,
  PartnerDeficit225.lean, SACPlatformCertificate179.lean 296-318,
  PrerequisiteClosure199.lean 134-147, WBenchmarkDichotomy204.lean
  116-243, ATG11Bridge209.lean 74-260, DeficitProfile223.lean,
  InterfaceEquivalence210.lean 63-93. Methodology calibration from
  the papers read in 220-225 (Feng arXiv:2612.21913, ATG Thm 8.1/6.1,
  Zenodo 25135691, Eto arXiv:2612.39031), no import.

  Fresh diagnosis (NOT a restatement of 225): 225.H's proof of
  Result2 <-> eventual diagonal failure went through the LONG SAC
  chain Result2 <-> BaseHit179 (179), 183.A and 225.F. This round
  asks for a DIRECT POINTWISE bridge to Basic.lean's own count `r N`,
  with no SAC chain: for k >= 2,
    0 < row197 primePred182 k (k+1) <-> 1 <= r (2*(k+1)).
  Both directions are constructions (row -> r via a real row
  induction and rC_ge_one_of_pair/r_pointwise113; r -> row via
  countPairs112_pos_gives_pair, a new oddness lemma excluding the
  even prime 2, and an explicit min-half injection). Result2 <->
  eventual diagonal row positivity then follows DIRECTLY from the
  definition of Result2 with explicit witnesses K = N0+2 and
  N0 = 2*(K+1). The k=0,1 corner is certified, not hidden: at N=4
  the even prime 2 gives r 4 = 1 while the diagonal row is 0, so
  the reverse direction needs k >= 2 and BaseHit179 needs K >= 2.

  dr241: 2327 items / 0 failures / 2327 families of independent
  Python measurement (scanner agreement, pointwise bridge, corners,
  both witness extractions, even-composite exclusion, oddness,
  eventual positivity, exact tables and kernel certificates).

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.DiagonalBridge226
import GoldbachATG.PartnerDeficit225
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import Rounds.Round225

namespace GoldbachATG.Rounds.Round226

open GoldbachATG.DiagonalBridge226
open GoldbachATG.PartnerDeficit225
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112
open GoldbachATG.SACPlatformCertificate179

def chain226 : List String :=
  ["Basic.lean count r N", "countPairs112_pos_gives_pair",
   "226.B oddness excludes p=2", "226.C row -> r", "226.D r -> row",
   "226.E direct Result2 equivalence", "226.G even-prime corner",
   "Result2"]

theorem chain226_length : chain226.length = 8 := by native_decide

def Z226_DiagonalBridge : Prop :=
  Statement226 ∧
  (∀ k, 0 < row197 primePred182 k (k + 1) →
    1 ≤ GoldbachATG.r (2 * (k + 1))) ∧
  (∀ k, 2 ≤ k → 1 ≤ GoldbachATG.r (2 * (k + 1)) →
    0 < row197 primePred182 k (k + 1)) ∧
  (GoldbachATG.Result2 ↔
    ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
  (BaseHit179 ↔
    ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
  (GoldbachATG.r 4 = 1 ∧ row197 primePred182 1 2 = 0) ∧
  chain226.length = 8

theorem Z226_holds : Z226_DiagonalBridge := by
  exact ⟨statement226, diag_row_pos_gives_r226,
    r_gives_diag_row_pos226, result2_iff_diag_row_pos_direct226,
    baseHit_iff_diag_row_pos226,
    ⟨(corner_four226).1, (corner_four226).2.2.1⟩,
    chain226_length⟩

theorem round226_thm1 : Statement226 := statement226

/-- The pointwise bridge with the assumption list in the type
    (README hard rule). -/
theorem round226_thm2 (k : Nat) (hk : 2 ≤ k) :
    0 < row197 primePred182 k (k + 1) ↔
      1 ≤ GoldbachATG.r (2 * (k + 1)) :=
  diag_row_pos_iff_r226 k hk

end GoldbachATG.Rounds.Round226
