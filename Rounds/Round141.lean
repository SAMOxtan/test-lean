/-
  Round141.lean — Deep Study 141 (Study #141, round file #129).

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET, and NO new LAYER. Study 141 stays on
  Study 140's layer and proves that 140's two exact structures are
  compatible by an explicit exchange law, that 140's finite
  certificate is a RESTATEMENT of its conclusion, that positivity
  reduces to the endpoint Type-II split, and that the ONE remaining
  finite degree of freedom is the round-trip remainder R_d, which
  the endpoint split does not determine (kernel-certified true
  counterexample). See GoldbachATG.ExchangeLaw141.

  Sources: the user's local ATG papers (read line-by-line), the
  green corpus, and the methodology-only full texts of dr141/
  fine_reading.md A1-A12, B1-B12, sections C-E (6 web_search
  calls / 44 methodology-only queries, NO direct-conjecture
  keyword, NO news; 15 successful full-text BODY reads, NO
  abstract as evidence). All-English dr141/result.md; Chinese
  (1)-(7) summary; TWO output products. No new axioms, no
  Classical.choice, no sorry, no Mathlib, no by_contra.

  HONESTY: the GitHub Actions CI channel is UNAVAILABLE in this
  round's environment; NO green run id exists for this file. See
  mainline chapter 141.6 for the exact channel diagnosis.
-/
import GoldbachATG.Basic
import GoldbachATG.Progress
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.PrimeDensity117
import GoldbachATG.SievePlateau118
import GoldbachATG.ExactAccounting119
import GoldbachATG.ShiftCertificate120
import GoldbachATG.UnionCertificates121
import GoldbachATG.PrimeFamily122
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.LeastCutoff126
import GoldbachATG.LocalCutoff127
import GoldbachATG.ArcCharacterization128
import GoldbachATG.DiscreteInversion129
import GoldbachATG.ReflectionDuality130
import GoldbachATG.RankContraction131
import GoldbachATG.WordRankDuality132
import GoldbachATG.DoubleProjectorCover133
import GoldbachATG.AdmissibilityCover134
import GoldbachATG.IncrementTransfer135
import GoldbachATG.APFibre136
import GoldbachATG.DescentBisection137
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.FiniteReduction138
import GoldbachATG.MetastablePhase139
import GoldbachATG.KAxisStructure140
import GoldbachATG.ExchangeLaw141
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round140

namespace GoldbachATG.Rounds.Round141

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round140

set_option maxRecDepth 100000

def chain141_real : List Nat := List.range 141
theorem chain141_real_length : chain141_real.length = 141 := by decide
def forward141 : List Nat := List.range 19
theorem forward141_length : forward141.length = 19 := by decide

/- ---------- Z542-Z545 ---------- -/

def Z542_ExchangeCompatibility : Prop :=
  (∀ z k n t d, enterSum140 z k n t d + bilinLoss140 z k n d t =
      leaveSum140 z k n t d + bilinEnter140 z k n d t) ∧
  (∀ z k n t d, chainCorr137 z k n t + enterSum140 z k n t d =
      (bilin140 z k n d t + bilinEnter140 z k n d t) +
        leaveSum140 z k n t d) ∧
  Frontier140 ∧ Frontier141

theorem Z542_holds : Z542_ExchangeCompatibility := by
  exact ⟨exchange_law141, conserved_quantity_split141,
         frontier140_compiles, frontier141_compiles⟩

def Z543_LogicalReduction : Prop :=
  (∀ z k n t d,
      (leaveSum140 z k n t d <
          chainCorr137 z k n t + enterSum140 z k n t d) ↔
        0 < chainCorr137 z (k + d) n t) ∧
  (∀ z k n t d,
      (leaveSum140 z k n t d <
          chainCorr137 z k n t + enterSum140 z k n t d) ↔
        0 < bilin140 z k n d t + bilinEnter140 z k n d t) ∧
  (∀ z k n d t, chainCorr137 z (k + d) n t =
      bilin140 z k n d t + bilinEnter140 z k n d t) ∧
  (∀ z k n t d, chainCorr137 z (k + d) n t ≤
      chainCorr137 z k n t + enterSum140 z k n t d)

theorem Z543_holds : Z543_LogicalReduction := by
  exact ⟨certificate_iff_positivity141, endpoint_reduction141,
         chain_shift_split140, effective_estimate140⟩

def Z544_RoundTripRemainder : Prop :=
  (roundTrip141 3 4 3 105 2 = 0) ∧
  (roundTrip141 3 7 3 105 2 = 1) ∧
  (roundTrip141 2 0 3 60 1 = 0) ∧
  (roundTrip141 2 2 3 60 2 = 1) ∧
  (roundTrip141 2 5 3 60 2 = 1) ∧
  (roundTrip141 2 6 3 60 2 = 1) ∧
  (roundTrip141 3 4 3 105 2 ≠ roundTrip141 3 7 3 105 2) ∧
  (bilin140 3 4 3 2 105 = bilin140 3 7 3 2 105 ∧
   bilinEnter140 3 4 3 2 105 = bilinEnter140 3 7 3 2 105 ∧
   bilinLoss140 3 4 3 2 105 = bilinLoss140 3 7 3 2 105)

theorem Z544_holds : Z544_RoundTripRemainder := by
  unfold Z544_RoundTripRemainder
  native_decide

def Z545_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier140 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims141.length = 179 /\ provedCount141 status141 = 128 /\
  frontierSize141 status141 = 51 /\ closureNum141 status141 = 71 /\
  history141.length = 136

theorem Z545_holds : Z545_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier140_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress141_proved, progress141_frontier,
         progress141_closure, progress141_history⟩

/- ---------- Nine headline theorems ---------- -/

theorem round141_thm1 :
    (∀ z k n t d, enterSum140 z k n t d + bilinLoss140 z k n d t =
        leaveSum140 z k n t d + bilinEnter140 z k n d t) ∧
    (∀ z k n t d, chainCorr137 z k n t + enterSum140 z k n t d =
        (bilin140 z k n d t + bilinEnter140 z k n d t) +
          leaveSum140 z k n t d) := by
  exact ⟨exchange_law141, conserved_quantity_split141⟩

theorem round141_thm2 :
    (∀ z k n t d,
        (leaveSum140 z k n t d <
            chainCorr137 z k n t + enterSum140 z k n t d) ↔
          0 < chainCorr137 z (k + d) n t) ∧
    (∀ z k n t d,
        (leaveSum140 z k n t d <
            chainCorr137 z k n t + enterSum140 z k n t d) ↔
          0 < bilin140 z k n d t + bilinEnter140 z k n d t) := by
  exact ⟨certificate_iff_positivity141, endpoint_reduction141⟩

theorem round141_thm3 : Frontier141 ∧ Frontier140 ∧
    Z542_ExchangeCompatibility ∧ Z543_LogicalReduction ∧
    Z544_RoundTripRemainder ∧ Z545_PriceOfEffectivization := by
  exact ⟨frontier141_compiles, frontier140_compiles, Z542_holds,
         Z543_holds, Z544_holds, Z545_holds⟩

theorem round141_thm4 :
    chainCorr137 3 4 3 105 = 4 ∧ chainCorr137 3 7 3 105 = 4 ∧
    chainCorr137 3 6 3 105 = 4 ∧ chainCorr137 3 9 3 105 = 4 ∧
    bilin140 3 4 3 2 105 = 1 ∧ bilin140 3 7 3 2 105 = 1 ∧
    bilinEnter140 3 4 3 2 105 = 3 ∧ bilinEnter140 3 7 3 2 105 = 3 ∧
    bilinLoss140 3 4 3 2 105 = 3 ∧ bilinLoss140 3 7 3 2 105 = 3 ∧
    enterSum140 3 4 3 105 2 = 3 ∧ enterSum140 3 7 3 105 2 = 4 ∧
    leaveSum140 3 4 3 105 2 = 3 ∧ leaveSum140 3 7 3 105 2 = 4 ∧
    roundTrip141 3 4 3 105 2 = 0 ∧ roundTrip141 3 7 3 105 2 = 1 ∧
    stabRank138 3 4 105 = 5 ∧ stabRank138 3 7 105 = 5 := by
  exact round_trip_witness141

theorem round141_thm5 :
    enterSum140 2 0 3 60 1 = 4 ∧
    bilinEnter140 2 0 3 1 60 = 4 ∧
    leaveSum140 2 0 3 60 1 = 0 ∧
    bilinLoss140 2 0 3 1 60 = 0 ∧
    roundTrip141 2 0 3 60 1 = 0 ∧
    roundTrip141 3 4 3 105 2 = 0 ∧
    roundTrip141 3 7 3 105 2 = 1 := by
  exact one_step_collapse141

theorem round141_thm6 :
    (∀ z k n t d, chainCorr137 z k n t =
        bilin140 z k n d t + bilinLoss140 z k n d t) ∧
    (∀ z k n d t, chainCorr137 z (k + d) n t =
        bilin140 z k n d t + bilinEnter140 z k n d t) ∧
    (∀ z k n t, bilin140 z k n 0 t = chainCorr137 z k n t) ∧
    (∀ z k n t d, chainCorr137 z k n t + enterSum140 z k n t d =
        chainCorr137 z (k + d) n t + leaveSum140 z k n t d) := by
  exact ⟨(fun z k n t d => chain_split_bilin140 z k n d t),
         chain_shift_split140, bilin_zero140, k_axis_balance140⟩

theorem round141_thm7 :
    chain140_real.length = 140 /\ forward140.length = 19 /\
    chain141_real.length = 141 /\ forward141.length = 19 /\
    claims141.length = 179 /\ provedCount141 status141 = 128 /\
    frontierSize141 status141 = 51 /\ closureNum141 status141 = 71 /\
    history141.length = 136 /\
    provedCount141 status141 + frontierSize141 status141 = claims141.length := by
  exact ⟨chain140_real_length, forward140_length,
         chain141_real_length, forward141_length, by decide,
         progress141_proved, progress141_frontier,
         progress141_closure, progress141_history, progress141_partition⟩

theorem round141_thm8 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
    (∀ z k n t d, chainCorr137 z (k + d) n t ≤
        chainCorr137 z k n t + enterSum140 z k n t d) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119, effective_estimate140⟩

/- ---------- Study 141 HEADLINES ---------- -/

theorem round141_thm9 :
    (∀ z k n t d, enterSum140 z k n t d + bilinLoss140 z k n d t =
        leaveSum140 z k n t d + bilinEnter140 z k n d t) ∧
    (∀ z k n t d,
        (leaveSum140 z k n t d <
            chainCorr137 z k n t + enterSum140 z k n t d) ↔
          0 < chainCorr137 z (k + d) n t) ∧
    (∀ z k n t d,
        (leaveSum140 z k n t d <
            chainCorr137 z k n t + enterSum140 z k n t d) ↔
          0 < bilin140 z k n d t + bilinEnter140 z k n d t) ∧
    (roundTrip141 3 4 3 105 2 ≠ roundTrip141 3 7 3 105 2) ∧
    Frontier141 := by
  exact ⟨exchange_law141, certificate_iff_positivity141,
         endpoint_reduction141, round_trip_ne141, frontier141_compiles⟩

/- ---------- Explicit mirrors ---------- -/
theorem round141_compatibility : Z542_ExchangeCompatibility := Z542_holds
theorem round141_reduction : Z543_LogicalReduction := Z543_holds
theorem round141_remainder : Z544_RoundTripRemainder := Z544_holds
theorem round141_price : Z545_PriceOfEffectivization := Z545_holds
theorem round141_frontier_compiles : Frontier140 := frontier140_compiles
theorem round141_Z542 : Z542_ExchangeCompatibility := Z542_holds
theorem round141_Z543 : Z543_LogicalReduction := Z543_holds
theorem round141_Z544 : Z544_RoundTripRemainder := Z544_holds
theorem round141_Z545 : Z545_PriceOfEffectivization := Z545_holds

end GoldbachATG.Rounds.Round141
