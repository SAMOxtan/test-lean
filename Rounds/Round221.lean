/-
  Round 221 (English). THE THIRD LOAD-BEARING STATEMENT: BETA-STRUCTURE
  REPAIRS AMPLIFICATION, AND 209'S LAMBDA IS CONSTRUCTED.

  Continuous body reading / external calibration this round (papers
  only, >= 6 targeted queries, full text not abstracts):
  atg_fulltext.txt 830-909 (Theorem 6.1, cm + Delta(S)log_2(2+h_m) >=
  w_m - o(m), "no magnitude bound on the entries of Pm"), 1282-1367
  (Theorem 8.1 modular approximation, theta(w-Pk(Z)) <= alpha KL +
  beta KG + Delta(S)h with beta = B/(B+Q), "Pk(Z) >= w for every integer
  tensor Z congruent to Y modulo two"), 4190;
  Feng arXiv:2612.21913 (tangent-gap = excess expected log loss,
  Theorem (Correlation), adelic bounds, coefficient-loss example);
  Eto arXiv:2612.39031 (preflat/flat/modular flat axiom ladder,
  Theorem 4.3, Theorem 7.11, amplification and division by copies);
  Zenodo 25135691 (R = ceil(nq/(b+q)), limiting law R/n ->
  (1-eps^2)/(1+lambda), carry process, determinant size vs 2-adic
  divisibility); Vrana-Zuiddam arXiv:2611.34664 (spectral point
  interpolation); ai-research-unit.github.io two-error bound
  ("The modular flat theorem is proved, not assumed").

  Diagnosis: 220 identified the missing load-bearing statement as the
  analytic (1.1) stability side and proved amplification destroys the
  lower bound (220.B). The reading shows ATG has a SECOND, discrete
  load-bearing theorem (8.1 / 6.1) whose loss is beta = B/(B+Q) and
  whose amplification DIVIDES BY THE NUMBER OF COPIES. This corpus only
  amplified along twoPow148 A (pure 2-adic precision, odd-blind by
  180.8), so B grew with no paired Q. 221.A constructs the pairing
  (M+1)*(2N+1) <= oddProd123 (2N) from pow3_ge_succ216,
  pow3_gt_linear216, oddProd123_ge_pow3_216; 221.B proves the two
  amplification coordinates are disjoint; 221.C constructs lambda =
  W/(M+1) < W, exactly 209's hlc; 221.E fires 209's reductio
  conditionally, with ModularFlatBound221 as the sole open premise.

  dr236: 290 items / 0 failures / 290 families. The new load-bearing
  statement is genuinely predicate-sensitive (alltrue predicate satisfies
  13 of 32 blocks at M=1, real scan 0). HONEST: ModularFlatBound221
  FAILS on the real scan in the measured window (flat_n = 0 for M =
  1,3,7,15), so 221.E has NO instance yet; the advance is the exact
  naming, constructive lambda, repaired amplification coordinate, and
  a decidable object with an explicit paper prototype.

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.ModularFlatRepair221
import GoldbachATG.BearingGap220
import GoldbachATG.ATG11Bridge209
import Rounds.Round220

namespace GoldbachATG.Rounds.Round221

open GoldbachATG.ModularFlatRepair221
open GoldbachATG.BearingGap220
open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.InterfaceAmplification148

def chain221 : List String :=
  ["ATG Theorem 8.1 beta=B/(B+Q)", "Zenodo R=ceil(nq/(b+q))",
   "oddProd123 (2N) as Q", "BetaBits221 as B",
   "paired_amplification221", "LambdaBound221", "lambda_lt_W221",
   "paired_race_fires221", "Result2"]

theorem chain221_length : chain221.length = 9 := by native_decide

def Z221_ModularFlatRepair : Prop :=
  Statement221 ∧
  (∀ M, ∃ N, 2 ≤ N ∧ BetaRatioBound221 M N) ∧
  (∀ n A, 1 ≤ A → oddProd123 n ≠ twoPow148 A) ∧
  (∀ W M, 1 ≤ W → 1 ≤ M → LambdaBound221 W M < W) ∧
  (∀ P Q K M, 1 ≤ oddCount204 Q → 1 ≤ M →
     ModularFlatBound221 P Q K M →
     CertificateSide209 P Q K (oddCount204 Q) → False) ∧
  chain221.length = 9

theorem Z221_holds : Z221_ModularFlatRepair := by
  exact ⟨statement221, paired_amplification221,
    tower_odd_not_dyadic221, lambda_lt_W221,
    paired_race_fires221, chain221_length⟩

theorem round221_thm1 : Statement221 := statement221

/-- The constructed-lambda conditional chain, assumption list in the
    type (README hard rule). -/
theorem round221_thm2 (P : Nat → Bool) (Q K M : Nat)
    (hW : 1 ≤ oddCount204 Q) (hM : 1 ≤ M) :
    (LambdaBound221 (oddCount204 Q) M < oddCount204 Q) ∧
    (ModularFlatBound221 P Q K M →
      CertificateSide209 P Q K (oddCount204 Q) → False) := by
  exact ⟨lambda_lt_W221 (oddCount204 Q) M hW hM,
    fun hflat hcert => paired_race_fires221 P Q K M hW hM hflat hcert⟩

end GoldbachATG.Rounds.Round221
