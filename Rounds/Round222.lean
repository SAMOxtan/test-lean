/-
  Round 222 (English). THE TOWER WINDOW IS THE COEFFICIENT CARRIER:
  CORRECTED BETA PAIRING, WORST-CASE ROWS, AND THE KERNEL REFUTATION
  OF 221'S OPEN PREMISE.

  Continuous body reading (local corpus, papers' methodology only):
  ConstructiveGap216.lean 150-230 (tower_gap216 / tower_gap_at216),
  WBenchmarkDichotomy204.lean 112-155, 220-285 (oddGap204,
  colGapAt_eq204, oddGap_eq_colGapSum204),
  ColumnCertificate198.lean 113-121, 196-207 (colValue198,
  colAtom198, column_superposition198, colAtom_eq_atom198),
  UniformSizeBarrier197.lean 497-512 (atom197, row197, cum197),
  ATG11Bridge209.lean 107-141 (DensityStability209,
  corpus_free_density_stability209), ModularFlatRepair221.lean
  (BetaBits221, CongruenceBits221, LambdaBound221,
  ModularFlatBound221), plus the previous rounds' paper reading
  (Feng arXiv:2612.21913 "loss visible only when several coefficients
  are considered together"; Zenodo 25135691 "carry process on
  consecutive coordinates"; ATG Theorem 8.1 / 6.1).

  Diagnosis (fresh, NOT continuing 221's framing): 221 assumed the
  beta pairing lives on `BetaBits221 N = 2N+1` with modulus
  `oddProd123 (2N)`, and called `ModularFlatBound221` its sole open
  premise. Two corrections, both kernel-certified here:
    * SCALE: `oddProd123 (2N)` is the depth-2N modulus; 216.B says its
      zero window has width 2*(2N)+1 = 4N+1, not 2N+1. The corrected
      pairing `(M+1)*(4N+1) <= oddProd123 (2N)` is constructive
      (222.E), with the new kernel lemma `fourN_le_pow3_222`.
    * REFUTATION: the same modulus is 216.B's prime-gap engine. At
      K = oddProd123 n*m - 1 the entire row of `atom197` vanishes on
      q <= 2n+1 (222.A), so the one-row shortfall equals W exactly
      (222.B); any stability there forces lam + cap >= W (222.C),
      hence lam >= W with cap = 0 (222.D). Therefore
      `ModularFlatBound221` (lam = W/(M+1) <= W/2, cap = 1) is FALSE
      at the tower offset for every M >= 1 (222.F), and 221.E has NO
      instance on the real predicate at the paired coordinate.

  dr237: independent Python measurement of the corrected witnesses,
  plateau rows, sharpness and the scale mismatch.

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.TowerWindow222
import GoldbachATG.ModularFlatRepair221
import GoldbachATG.ATG11Bridge209
import Rounds.Round221

namespace GoldbachATG.Rounds.Round222

open GoldbachATG.TowerWindow222
open GoldbachATG.ModularFlatRepair221
open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.IndependentScale182

def chain222 : List String :=
  ["216.B tower_gap216", "222.A window atom zeros",
   "222.B worst-case row oddGap = W", "222.C lam+cap >= W",
   "222.D lam_free = W sharp", "222.E corrected beta pairing",
   "222.F modular flat refuted", "199.C upgrade equiv Result2",
   "Result2"]

theorem chain222_length : chain222.length = 9 := by native_decide

def Z222_TowerWindow : Prop :=
  Statement222 ∧
  (∀ M, ∃ N, 3 ≤ N ∧ CorrectedBeta222 M N) ∧
  (∀ n m lam cap, 2 ≤ n → 2 ≤ m →
     DensityStability209 primePred182 (2 * n + 1)
       (oddProd123 n * m - 1) lam cap →
     oddCount204 (2 * n + 1) ≤ lam + cap) ∧
  (∀ n M m, 2 ≤ n → 1 ≤ M → 2 ≤ m →
     ¬ ModularFlatBound221 primePred182 (2 * n + 1)
       (oddProd123 n * m - 1) M) ∧
  chain222.length = 9

theorem Z222_holds : Z222_TowerWindow := by
  exact ⟨statement222, corrected_beta_amplification222,
    tower_lambda_lower_bound222, modular_flat_refuted_at_tower222,
    chain222_length⟩

theorem round222_thm1 : Statement222 := statement222

/-- The corrected pairing and the refutation, with the assumption list
    in the type (README hard rule). -/
theorem round222_thm2 (n M m : Nat) (hn : 2 ≤ n) (hM : 1 ≤ M) (hm : 2 ≤ m) :
    (¬ ModularFlatBound221 primePred182 (2 * n + 1)
       (oddProd123 n * m - 1) M) ∧
    (∃ N, 3 ≤ N ∧ CorrectedBeta222 M N) ∧
    (oddGap204 primePred182 (2 * n + 1) (oddProd123 n * m - 1) 1 =
       oddCount204 (2 * n + 1)) := by
  exact ⟨modular_flat_refuted_at_tower222 n M m hn hM hm,
    corrected_beta_amplification222 M,
    tower_worst_row222 n m (2 * n + 1) hn hm (by omega)⟩

end GoldbachATG.Rounds.Round222
