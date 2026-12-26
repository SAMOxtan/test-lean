/-
  Round151.lean — Deep Study 151 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records the no-counterexample / metastability interpretation of
  the 149-150 frontier (challenge FUNCTION as input), the F-INDEPENDENT
  explicit rate from Result2, the EXACT metastable transfer into the
  loss148 upper-bound language, and the CONSTRUCTIVE extraction of
  arbitrarily long contiguous runs with an explicit rate. The
  converse is honestly delimited, NOT claimed. chi RISES
  72 -> 73 (100*138/189 = 73 Nat division); reported
  RISE, NOT copied from the recent FLAT template.
-/
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.NoCounterexample151
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.ReflectionDuality130
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.KAxisStructure140
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round150

namespace GoldbachATG.Rounds.Round151

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141
open GoldbachATG.PathInjection142
open GoldbachATG.UpMassExchange143
open GoldbachATG.ExcursionInjection144
open GoldbachATG.FlatEdgeSplit145
open GoldbachATG.TelescopeExchange146
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.NoCounterexample151
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round150

set_option maxRecDepth 100000

def chain151_real : List Nat := List.range 151
theorem chain151_real_length : chain151_real.length = 151 := by decide
def forward151 : List Nat := List.range 19
theorem forward151_length : forward151.length = 19 := by decide

/- ---------- Z582-Z585 ---------- -/

def Z582_MetastabilityAndRateIndependence : Prop :=
  (∀ z, eventualHalfCount150 z → metastableHalfCountStatement151 z) ∧
  (∀ z, eventualHalfCount150 z →
    (∃ K, ∀ F : Nat → Nat, metastableHalfCount151 z F K)) ∧
  (∀ z, 2 ≤ z → Result2 →
    (∃ K, ∀ F : Nat → Nat, metastableHalfCount151 z F K)) ∧
  (∀ z, 2 ≤ z →
    (∀ N0, (∀ k, excCount115 (N0 + k) = excCount115 N0) →
      ∀ F : Nat → Nat, metastableHalfCount151 z F (N0 + 1))) ∧
  (∀ z, 2 ≤ z → Result2 → metastableHalfCountStatement151 z)

theorem Z582_holds : Z582_MetastabilityAndRateIndependence := by
  exact ⟨eventual_gives_metastable151, eventual_rate_independent_of_F151,
         result2_rate_independent_of_F151,
         (fun z hz N0 hstab => result2_explicit_rate151 z hz N0 hstab),
         result2_metastable_halfCount151⟩

def Z583_ExactMetastableTransfer : Prop :=
  (∀ z, metastableHalfCountStatement151 z ↔
    metastableLossStatement151 z) ∧
  (∀ z, uniformLossDeficit150 z → metastableLossStatement151 z) ∧
  (∀ z, 2 ≤ z → Result2 →
    (∃ K, ∀ F : Nat → Nat, metastableLossDeficit151 z F K)) ∧
  (∀ z, 2 ≤ z → Result2 → metastableLossStatement151 z)

theorem Z583_holds : Z583_ExactMetastableTransfer := by
  exact ⟨metastable_halfCount_iff_loss_deficit151,
         uniform_loss_deficit_gives_metastable_loss151,
         result2_rate_independent_of_F_loss151,
         result2_metastable_loss151⟩

def Z584_ExtractionOfLongRuns : Prop :=
  (∀ z, metastableHalfCountStatement151 z → longRuns151 z) ∧
  (∀ z, metastableHalfCountStatement151 z → ∃ K, 0 < halfCount131 z K) ∧
  (∀ z, eventualHalfCount150 z → longRuns151 z) ∧
  (∀ z, 2 ≤ z → Result2 → longRuns151 z) ∧
  (∀ z, eventualHalfCount150 z →
    (metastableHalfCountStatement151 z ∧ metastableLossStatement151 z ∧
      longRuns151 z)) ∧
  Frontier151 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z584_holds : Z584_ExtractionOfLongRuns := by
  exact ⟨long_runs_of_metastable151, single_witness_of_metastable151,
         eventual_gives_long_runs151, result2_long_runs151,
         necessary_chain151, frontier151_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

def Z585_NewWitnessCertificates : Prop :=
  (crtPoint123 2 7 = 240) ∧ (oddProd123 2 = 15) ∧
  (oddProd123 2 * (7 + 1) = 120) ∧
  (halfCount131 2 7 = 18) ∧ (legCount144 120 = 29) ∧
  (twoPow148 2 = 4) ∧ (e148 2 7 2 = 71) ∧
  (loss148 2 7 2 = 45) ∧
  (twoPow148 2 * legCount144 120 = 116) ∧
  (e148 2 7 2 + loss148 2 7 2 = 116) ∧
  (certWin149 2 7 2 = 4) ∧ (hitWindow150 2 7 4 = 4) ∧
  (excWinD149 2 7 4 = 0) ∧ (hitWinD149 2 7 120 4 = 4) ∧
  (chainCorr137 2 7 1 120 = 18) ∧
  (certEvenStep119 240 = 1) ∧ (excStep115 240 = 0) ∧
  (CoreAttack112.rC 240 = 36) ∧ (m123 240 240 = 36) ∧
  (probe151 = [18, 1, 0, 29, 71, 45, 4, 4, 0, 4, 18, 4]) ∧
  (loss148 2 7 2 < twoPow148 2 * legCount144 120) ∧
  ((0 < halfCount131 2 0) ∧ (0 < halfCount131 2 1) ∧
   (0 < halfCount131 2 2) ∧ (0 < halfCount131 2 3) ∧
   (0 < halfCount131 2 4) ∧ (0 < halfCount131 2 5) ∧
   (0 < halfCount131 2 6) ∧ (0 < halfCount131 2 7) ∧
   (0 < halfCount131 2 8) ∧ (0 < halfCount131 2 9))

theorem Z585_holds : Z585_NewWitnessCertificates := by
  unfold Z585_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round151_thm1 : Frontier151 := frontier151_compiles

theorem round151_thm2 : Z582_MetastabilityAndRateIndependence := Z582_holds

theorem round151_thm3 : Z583_ExactMetastableTransfer := Z583_holds

theorem round151_thm4 : Z584_ExtractionOfLongRuns := Z584_holds

theorem round151_thm5 : Z585_NewWitnessCertificates := Z585_holds

theorem round151_thm6 :
    chain150_real.length = 150 /\ forward150.length = 19 /\
    chain151_real.length = 151 /\ forward151.length = 19 /\
    claims151.length = 189 /\ provedCount151 status151 = 138 /\
    frontierSize151 status151 = 51 /\ closureNum151 status151 = 73 /\
    history151.length = 146 /\
    provedCount151 status151 + frontierSize151 status151 = claims151.length := by
  exact ⟨chain150_real_length, forward150_length,
         chain151_real_length, forward151_length, by decide,
         progress151_proved, progress151_frontier, progress151_closure,
         progress151_history, progress151_partition⟩

theorem round151_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round151_thm8 :
    closureNum150 status150 < closureNum151 status151 ∧
    frontierSize150 status150 = frontierSize151 status151 := by
  exact ⟨progress151_chi_rise, progress151_flat_frontier⟩

theorem round151_metastability : Z582_MetastabilityAndRateIndependence := Z582_holds
theorem round151_transfer : Z583_ExactMetastableTransfer := Z583_holds
theorem round151_extraction : Z584_ExtractionOfLongRuns := Z584_holds
theorem round151_certificates : Z585_NewWitnessCertificates := Z585_holds

end GoldbachATG.Rounds.Round151
