/-
  Round 227 (English). THE BORROWED SPECTRAL HYPOTHESIS HAS EXACTLY
  THE (1.1) STABILITY TYPE: A SCOPE CORRECTION, THE RACE SHAPE, AND A
  KERNEL-GRADE FIDELITY THEOREM FOR CONDITIONAL CHAINS.

  Continuous body reading (local corpus):
  ATG11Bridge209.lean 70-135/167-260 (ATG11_209,
  atg_1_1_stability209, Bridge209, bridge_constructive209,
  DensityStability209, atg_contradiction209, Result2Interface209,
  result2_of_corpus_atg11_209), InterfaceEquivalence210.lean 63-93,
  WBenchmarkDichotomy204.lean 116-243/369-410 (ATGStabW204,
  BlockResult2Shape204, stability_false_real204,
  result2Shape_gives_mass204), SparseColumnCertificate224.lean
  (no_stability_below_sparse_rate224), PartnerDeficit225.lean,
  DiagonalBridge226.lean, RelativeModel211.lean (P211,
  ShapeLawsOn211, P211_no_baseHit211), Basic.lean 20-45,
  PrerequisiteClosure199.lean 134-147, BearingGap220.lean 128-145,
  UniformSizeBarrier197.lean 497-523. Methodology calibration from the
  papers read in 220-226 (Feng arXiv:2612.21913, ATG Thm 8.1/6.1
  and Lemma 16.2, Zenodo 25135691, Eto arXiv:2612.39031), no import;
  no claim from any news announcement is used as a theorem.

  Fresh diagnosis (NOT a restatement of 223-226): the previous round
  said the useful external family (GRH / Ramanujan / Selberg spectral
  bounds) "is exactly the (1.1) stability side, which 204.G refutes".
  Re-deriving shows that was TOO COARSE: 204.G refutes ATGStabW204 on
  the W = oddCount204 Q benchmark; 224.E refutes DensityStability209
  only for lam < c(Q); the transported spectral rate is c(Q)+d >=
  c(Q), OUTSIDE both scopes. So the borrowed hypothesis is a genuinely
  new load-bearing assumption, not a theorem-level dead object.

  Kernel results: 227.A spectral_error_is_stability227 (exact type
  identification via 225.D); 227.B exact scope correction; 227.C
  spectral_race_fires227 / spectral_supply_is_certificate227 /
  spectral_race_is_atg209_227 (the race that ACTUALLY fires, against
  a higher-rate supply on the SAME partner-deficit walk, identical to
  atg_contradiction209 after 225.C/225.D); 227.D
  interface_is_target227 / conditional_chain_carries_target227
  (209.I's interface premise IS Result2 by 210.C, so borrowing a
  proved spectral theorem does not shorten the chain); 227.E
  green_chain_no_fidelity227 / fidelity_gap227 (on P211 ALL premises
  of a green conditional chain hold - unconditional borrowed axiom
  instance, constructive bridge, all seven shape laws - while
  BaseHitFor196 P211 is FALSE: a kernel-grade instance of the
  external 37,779-line definition-file worry); 227.F
  spectral_is_cumulative227 / pointwise_is_target227 /
  spectral_does_not_force_pointwise227 (188.F quantifier direction,
  216 hit-expectation threshold, parity principle, in kernel form);
  227.G SpectralCertificates227, Statement227, both roots registered.

  dr242: independent measurement of the exact type identification,
  scope correction, race, fidelity instance and certificate values.

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.RouteADissection196
import GoldbachATG.SpectralFidelity227
import GoldbachATG.DiagonalBridge226
import GoldbachATG.PartnerDeficit225
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.ATG11Bridge209
import GoldbachATG.RelativeModel211
import Rounds.Round226

namespace GoldbachATG.Rounds.Round227

open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.RouteADissection196
open GoldbachATG.SpectralFidelity227
open GoldbachATG.DiagonalBridge226
open GoldbachATG.PartnerDeficit225
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.ATG11Bridge209
open GoldbachATG.InterfaceEquivalence210
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.RelativeModel211
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182

def chain227 : List String :=
  ["external spectral bound (GRH/Ramanujan/Selberg)",
   "227.A exact = DensityStability209 at c(Q)+d",
   "227.B outside 204.G / 224.E refutation scopes",
   "227.C race vs higher-rate PD supply = atg_contradiction209",
   "227.D interface premise IS Result2 (210.C)",
   "227.E green chain on P211 carries a false frontier",
   "227.F cumulative vs pointwise gap remains",
   "Result2"]

theorem chain227_length : chain227.length = 8 := by native_decide

def Z227_SpectralFidelity : Prop :=
  Statement227 ∧
  (∀ Q K d cap, SpectralError227 primePred182 Q K d cap ↔
    DensityStability209 primePred182 Q K (SparseRate224 Q + d) cap) ∧
  (∀ Q d, ¬ (SparseRate224 Q + d < SparseRate224 Q)) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) ∧
  (GoldbachATG.Result2 ↔
    ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
  (ATG11_209 (jointMass203 P211 31 0) (oddCount204 31) 0 0 ∧
    ShapeLawsOn211 ∧ ¬ BaseHitFor196 P211) ∧
  chain227.length = 8

theorem Z227_holds : Z227_SpectralFidelity := by
  exact ⟨statement227, spectral_error_is_stability227,
    spectral_outside_224E_scope227, canonical_interface_is_target227,
    result2_iff_diag_row_pos_direct226,
    ⟨(green_chain_no_fidelity227).1,
      (green_chain_no_fidelity227).2.2.1,
      (green_chain_no_fidelity227).2.2.2⟩,
    chain227_length⟩

theorem round227_thm1 : Statement227 := statement227

/-- The exact type identification with the assumption list in the type
    (README hard rule). -/
theorem round227_thm2 (Q K d cap : Nat) :
    SpectralError227 primePred182 Q K d cap ↔
      DensityStability209 primePred182 Q K
        (SparseRate224 Q + d) cap :=
  spectral_error_is_stability227 Q K d cap

end GoldbachATG.Rounds.Round227
