/-
  Round 225 (English). THE PARTNER-DEFICIT DECOMPOSITION: AN EXACT
  SEPARATION OF SHAPE FROM GOLDBACH INFORMATION, AND THE TARGET AS
  AN EVENTUAL FAILURE OF A DIAGONAL MAXIMUM.

  Continuous body reading (local corpus):
  SparseColumnCertificate224.lean (oddPrimeCount224, count_split224,
  row_le_oddPrimeCount224, certificate_side_sparsity224),
  DeficitProfile223.lean (oddGap_succ223, DeficitUpTo223,
  stability_iff_bounded_deficit223), WBenchmarkDichotomy204.lean
  116-140/169-243, UniformSizeBarrier197.lean 497-523,
  ATG11Bridge209.lean 74-260, CrossFibreCoupling183.lean 122-151,
  SACPlatformCertificate179.lean 296-318,
  PrerequisiteClosure199.lean 134-147, ColumnCertificate198.lean
  224-275, InterfaceEquivalence210.lean 63-93,
  RankContraction131.lean 263, BonferroniCeiling123.lean 402-468,
  IndependentScale182.lean 144. Methodology calibration from the
  papers read in 220-224 (Feng arXiv:2612.21913, ATG Thm 8.1/6.1,
  Zenodo 25135691, Eto arXiv:2612.39031), no import.

  Fresh diagnosis (NOT a restatement of 223/224): both earlier rounds
  treated oddGap204 as ONE opaque walk. Because
  oddCount204 Q = oddPrimeCount224 Q + compositeColCount224 Q and
  row197 primePred182 k Q <= oddPrimeCount224 Q (224.C), each
  increment splits EXACTLY as W - row = c(Q) + (s(Q) - row). The
  first term is shape-free (already decided by 224); the second is
  the PARTNER DEFICIT, the number of prime columns whose partner
  2*(k+1)-q failed to be prime, isolated as ONE monotone Nat walk.
  Both sides of 209's race become bounds on that SAME walk (225.C/D),
  so the shape term cancels. A new shape-free identity
  residual183 P k = row197 P k (k+1) (225.F) then converts
  Result2 (via 199.C and 183.A) into the exact statement that the
  diagonal partner deficit eventually FAILS to attain its shape
  maximum s(k+1). Equivalence, NOT a proof of Result2.

  dr240: 4489 items / 0 failures / 4489 families of independent
  Python measurement (decomposition, PD cocycle, both dualities,
  one-walk race, residual identity, diagonal equivalence, exact
  D-table dual, kernel certificates, plus the honest k=0,1 corner).

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.PartnerDeficit225
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.DeficitProfile223
import GoldbachATG.ATG11Bridge209
import GoldbachATG.ColumnCertificate198
import Rounds.Round224

namespace GoldbachATG.Rounds.Round225

open GoldbachATG.PartnerDeficit225
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.DeficitProfile223
open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ColumnCertificate198
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183

def chain225 : List String :=
  ["224.A count split", "225.A gap = c*n + PD(n)",
   "225.C/D both race sides on PD", "225.E one-walk race",
   "225.F residual183 = row197 diagonal", "199.C Result2 equiv",
   "225.H target = eventual diagonal failure", "Result2"]

theorem chain225_length : chain225.length = 8 := by native_decide

def Z225_PartnerDeficit : Prop :=
  Statement225 ∧
  (∀ Q K n, oddGap204 primePred182 Q K n =
    SparseRate224 Q * n + PartnerDeficit225 primePred182 Q K n) ∧
  (∀ Q K d, CertificateSide209 primePred182 Q K (SparseRate224 Q + d) ↔
    ∀ n, d * n ≤ PartnerDeficit225 primePred182 Q K n) ∧
  (∀ Q K d cap,
    DensityStability209 primePred182 Q K (SparseRate224 Q + d) cap ↔
      ∀ n, PartnerDeficit225 primePred182 Q K n ≤ d * n + cap) ∧
  (GoldbachATG.Result2 ↔ ∃ K, ∀ k, K ≤ k →
    DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1)) ∧
  chain225.length = 8

theorem Z225_holds : Z225_PartnerDeficit := by
  exact ⟨statement225, gap_decomposition225,
    certificate_rate_partner_duality225, stability_rate_partner_duality225,
    result2_iff_diag_partner_deficit225, chain225_length⟩

theorem round225_thm1 : Statement225 := statement225

/-- The decomposition/duality pair with the assumption list in the
    type (README hard rule). -/
theorem round225_thm2 (Q K d cap : Nat) :
    (oddGap204 primePred182 Q K (cap + 1) =
      SparseRate224 Q * (cap + 1) +
        PartnerDeficit225 primePred182 Q K (cap + 1)) ∧
    (CertificateSide209 primePred182 Q K (SparseRate224 Q + d) ↔
      ∀ n, d * n ≤ PartnerDeficit225 primePred182 Q K n) ∧
    (DensityStability209 primePred182 Q K (SparseRate224 Q + d) cap ↔
      ∀ n, PartnerDeficit225 primePred182 Q K n ≤ d * n + cap) := by
  exact ⟨gap_decomposition225 Q K (cap + 1),
    certificate_rate_partner_duality225 Q K d,
    stability_rate_partner_duality225 Q K d cap⟩

end GoldbachATG.Rounds.Round225
