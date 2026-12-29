/-
  Round 223 (English). THE DEFICIT PROFILE: AN EXACT FINITE REDUCTION
  OF THE MISSING INEQUALITY, AND A KERNEL BARRIER FOR FINITE PREFIXES.

  Continuous body reading (local corpus): WBenchmarkDichotomy204.lean
  116-140/169-243 (oddCount204, oddGap204, atom_le_one204,
  row_le_odd204, oddGap_partition204, colGapAt_eq204),
  ATG11Bridge209.lean 74-260 (ATG11_209, Bridge209,
  DensityStability209, CertificateSide209, atg_contradiction209,
  Result2Interface209), InterfaceEquivalence210.lean 63-93
  (not_certificate12_210, interface_iff_result2_210),
  TowerWindow222.lean 155-305, ModularFlatRepair221.lean,
  UniformSizeBarrier197.lean 497-523, ColumnCertificate198.lean 224-275.
  Methodology calibration from the papers read in 221/222 (no import):
  Feng arXiv:2612.21913 (tangent gap = excess expected log loss,
  adelic bounds, "expected loss of at least a at places of total
  weight rho forces rho a <= lambda h_F(T)"), ATG Theorem 8.1/6.1,
  Zenodo 25135691, Eto arXiv:2612.39031.

  Fresh diagnosis (NOT a continuation of 220/221/222's framing):
  instead of asking WHICH inequality supplies stability, ask what the
  inequality is ABOUT. Since oddGap204 is a cumulative sum of
  one-row shortfalls in [0,W], the (1.1)-type stability hypothesis is
  EQUIVALENT to boundedness of the max-plus transform
  DeficitUpTo223 (223.C), and the certificate side is EQUIVALENT to
  vanishing of the dual SlackUpTo223 (223.D). The offset K is only a
  bounded-cap gauge (223.G), the profile is W-Lipschitz (223.H), the
  profile at N depends only on the predicate bits at arguments
  <= Q+2*(K+N) (223.I), and two explicit spliced predicates agreeing
  on every readable bit of the first 12 blocks differ by block 21
  (223.J). Hence the missing input is a TAIL property of one monotone
  Nat sequence, not decidable by amplification coordinate, beta ratio,
  plateau density, offset, cap, or any finite prefix.

  dr238: 2686 items / 0 failures / 2666 families of independent Python
  measurement of cocycle, recursion, stability/certificate equivalences,
  race, linear growth, offset transport, Lipschitz bound,
  predicate specificity and tower rows.

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.DeficitProfile223
import GoldbachATG.ATG11Bridge209
import GoldbachATG.TowerWindow222
import GoldbachATG.ModularFlatRepair221
import Rounds.Round222

namespace GoldbachATG.Rounds.Round223

open GoldbachATG.DeficitProfile223
open GoldbachATG.ATG11Bridge209
open GoldbachATG.TowerWindow222
open GoldbachATG.ModularFlatRepair221
open GoldbachATG.WBenchmarkDichotomy204

def chain223 : List String :=
  ["204.B oddGap partition", "223.A offset cocycle",
   "223.C stability iff bounded deficit", "223.D certificate iff zero slack",
   "223.F linear growth from certificate", "223.G offset gauge invariance",
   "223.I prefix locality", "223.J finite-prefix barrier",
   "Result2"]

theorem chain223_length : chain223.length = 9 := by native_decide

def Z223_DeficitProfile : Prop :=
  Statement223 ∧
  (∀ P Q K lam cap, DensityStability209 P Q K lam cap ↔
     ∀ N, DeficitUpTo223 P Q K lam N ≤ cap) ∧
  (∀ P Q K lam, BoundedDeficit223 P Q K lam ↔
     BoundedDeficit223 P Q 0 lam) ∧
  (∀ P Q K lam c N, lam < c → CertificateSide209 P Q K c →
     (c - lam) * N ≤ DeficitUpTo223 P Q K lam N) ∧
  (∀ P Q K lam cap c, lam < c →
     DensityStability209 P Q K lam cap →
     CertificateSide209 P Q K c → False) ∧
  chain223.length = 9

theorem Z223_holds : Z223_DeficitProfile := by
  exact ⟨statement223, stability_iff_bounded_deficit223,
    bounded_deficit_offset_invariant223,
    certificate_forces_linear_deficit223,
    fun P Q K lam cap c hlc hstab hcert => by
      have hs := race_profile223 P Q K lam cap c hlc hstab
      have hz := (certificate_iff_zero_slack223 P Q K c).1 hcert (cap + 1)
      omega,
    chain223_length⟩

theorem round223_thm1 : Statement223 := statement223

/-- The profile-form reductio, with the assumption list in the type
    (README hard rule). -/
theorem round223_thm2 (P : Nat → Bool) (Q K lam cap c : Nat)
    (hlc : lam < c)
    (hstab : DensityStability209 P Q K lam cap)
    (hcert : CertificateSide209 P Q K c) : False := by
  have hs := race_profile223 P Q K lam cap c hlc hstab
  have hz := (certificate_iff_zero_slack223 P Q K c).1 hcert (cap + 1)
  omega

end GoldbachATG.Rounds.Round223
