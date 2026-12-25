/-
  Round142.lean — Deep Study 142 (Study #142, round file #132).

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET, and NO new LAYER. Study 141 left ONE
  exact finite input open: the endpoint-domination / pointwise
  path-injection lemma. Study 142 supplies the proof on the SAME
  layer and makes 141's paired decomposition UNCONDITIONAL. See
  GoldbachATG.PathInjection142.

  Sources: the user's local ATG papers (read line-by-line), the
  green corpus, and the methodology-only full texts of dr142/
  fine_reading.md A1-A12, B1-B12, sections C-E (5 web_search
  calls / 12 methodology-only queries, NO direct-conjecture
  keyword, NO news; 12 successful full-text BODY reads, NO
  abstract as evidence). All-English dr142/result.md; Chinese
  (1)-(7) summary; TWO output products. No new axioms, no
  Classical.choice, no sorry, no Mathlib, no by_contra.

  HONESTY: the GitHub Actions CI channel is UNAVAILABLE in this
  round's environment; NO green run id exists for this file. See
  mainline chapter 142.6 for the exact measured diagnosis, which
  corrects three claims of Study 141.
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
import GoldbachATG.PathInjection142
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round141

namespace GoldbachATG.Rounds.Round142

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round141

set_option maxRecDepth 100000

def chain142_real : List Nat := List.range 142
theorem chain142_real_length : chain142_real.length = 142 := by decide
def forward142 : List Nat := List.range 19
theorem forward142_length : forward142.length = 19 := by decide

/- ---------- Z546-Z549 ---------- -/

def Z546_PointwiseInjection : Prop :=
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      upCount142 f d + (if f 0 = 1 then 1 else 0) =
        downCount142 f d + (if f d = 1 then 1 else 0)) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      (if f 0 = 1 ∧ f d = 0 then 1 else 0) ≤ downCount142 f d) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      (if f 0 = 0 ∧ f d = 1 then 1 else 0) ≤ upCount142 f d) ∧
  Frontier141 ∧ Frontier142

theorem Z546_holds : Z546_PointwiseInjection := by
  exact ⟨scan_balance142, down_endpoint142, up_endpoint142,
         frontier141_compiles, frontier142_compiles⟩

def Z547_UnconditionalDecomposition : Prop :=
  (∀ z k n t d, bilinEnter140 z k n d t ≤ enterSum140 z k n t d ∧
      bilinLoss140 z k n d t ≤ leaveSum140 z k n t d) ∧
  (∀ z k n t d, enterSum140 z k n t d =
      bilinEnter140 z k n d t + roundTrip141 z k n t d ∧
      leaveSum140 z k n t d =
        bilinLoss140 z k n d t + roundTrip141 z k n t d) ∧
  (∀ z k n t d, roundTrip141 z k n t d =
      leaveSum140 z k n t d - bilinLoss140 z k n d t) ∧
  (∀ z k n t d, enterSum140 z k n t d + bilinLoss140 z k n d t =
      leaveSum140 z k n t d + bilinEnter140 z k n d t)

theorem Z547_holds : Z547_UnconditionalDecomposition := by
  exact ⟨endpoint_domination142, paired_decomposition_unconditional142,
         round_trip_well_defined_unconditional142, exchange_law141⟩

def Z548_SurvivingWitness : Prop :=
  (roundTrip141 3 4 3 105 2 = 0) ∧
  (roundTrip141 3 7 3 105 2 = 1) ∧
  (roundTrip141 3 4 3 105 2 ≠ roundTrip141 3 7 3 105 2) ∧
  (bilin140 3 4 3 2 105 = bilin140 3 7 3 2 105 ∧
   bilinEnter140 3 4 3 2 105 = bilinEnter140 3 7 3 2 105 ∧
   bilinLoss140 3 4 3 2 105 = bilinLoss140 3 7 3 2 105) ∧
  (bilinEnter140 2 0 0 1 60 = 0) ∧
  (bilinLoss140 2 0 0 1 60 = 0)

theorem Z548_holds : Z548_SurvivingWitness := by
  unfold Z548_SurvivingWitness
  native_decide

def Z549_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier140 ∧ Frontier141 ∧ Frontier142 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims142.length = 180 /\ provedCount142 status142 = 129 /\
  frontierSize142 status142 = 51 /\ closureNum142 status142 = 71 /\
  history142.length = 137

theorem Z549_holds : Z549_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier140_compiles,
         frontier141_compiles, frontier142_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress142_proved, progress142_frontier,
         progress142_closure, progress142_history⟩

/- ---------- Nine headline theorems ---------- -/

theorem round142_thm1 :
    (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
        upCount142 f d + (if f 0 = 1 then 1 else 0) =
          downCount142 f d + (if f d = 1 then 1 else 0)) ∧
    (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
        (if f 0 = 1 ∧ f d = 0 then 1 else 0) ≤ downCount142 f d) := by
  exact ⟨scan_balance142, down_endpoint142⟩

theorem round142_thm2 :
    (∀ z k n t d, bilinEnter140 z k n d t ≤ enterSum140 z k n t d ∧
        bilinLoss140 z k n d t ≤ leaveSum140 z k n t d) ∧
    (∀ z k n t d, enterSum140 z k n t d =
        bilinEnter140 z k n d t + roundTrip141 z k n t d ∧
        leaveSum140 z k n t d =
          bilinLoss140 z k n d t + roundTrip141 z k n t d) := by
  exact ⟨endpoint_domination142, paired_decomposition_unconditional142⟩

theorem round142_thm3 : Frontier142 ∧ Frontier141 ∧
    Z546_PointwiseInjection ∧ Z547_UnconditionalDecomposition ∧
    Z548_SurvivingWitness ∧ Z549_PriceOfEffectivization := by
  exact ⟨frontier142_compiles, frontier141_compiles, Z546_holds,
         Z547_holds, Z548_holds, Z549_holds⟩

theorem round142_thm4 :
    chainCorr137 3 4 3 105 = 4 ∧ chainCorr137 3 7 3 105 = 4 ∧
    bilin140 3 4 3 2 105 = 1 ∧ bilin140 3 7 3 2 105 = 1 ∧
    bilinEnter140 3 4 3 2 105 = 3 ∧ bilinEnter140 3 7 3 2 105 = 3 ∧
    bilinLoss140 3 4 3 2 105 = 3 ∧ bilinLoss140 3 7 3 2 105 = 3 ∧
    enterSum140 3 4 3 105 2 = 3 ∧ enterSum140 3 7 3 105 2 = 4 ∧
    leaveSum140 3 4 3 105 2 = 3 ∧ leaveSum140 3 7 3 105 2 = 4 ∧
    roundTrip141 3 4 3 105 2 = 0 ∧ roundTrip141 3 7 3 105 2 = 1 ∧
    stabRank138 3 4 105 = 5 ∧ stabRank138 3 7 105 = 5 := by
  native_decide

theorem round142_thm5 :
    (∀ z k n d t, bilinLoss140 z k n d t ≤ downMass142 z k n d t) ∧
    (∀ z k n t d, 1 ≤ n →
        downMass142 z k n d t = leaveSum140 z k n t d) ∧
    (∀ z q k d m,
        (if apTailProd137 z q (k + d) (m + 1) = 1 ∧
            apTailProd137 z q (k + d + 1) (m + 1) = 0 then 1 else 0) =
        (if apTailProd137 z q (k + d) (m + 1) = 1 ∧
            apTail136 z q ((k + d) + (m + 1)) = 0 then 1 else 0)) := by
  exact ⟨bilinLoss_le_downMass142, downMass_eq_leaveSum142,
         point_leave_bit142⟩

theorem round142_thm6 :
    (∀ z k n t d, roundTrip141 z k n t d =
        leaveSum140 z k n t d - bilinLoss140 z k n d t) ∧
    (∀ z k n t d, enterSum140 z k n t d + bilinLoss140 z k n d t =
        leaveSum140 z k n t d + bilinEnter140 z k n d t) ∧
    (∀ z k n t d, chainCorr137 z k n t + enterSum140 z k n t d =
        (bilin140 z k n d t + bilinEnter140 z k n d t) +
          leaveSum140 z k n t d) ∧
    (∀ z k n t d, chainCorr137 z k n t + enterSum140 z k n t d =
        chainCorr137 z (k + d) n t + leaveSum140 z k n t d) := by
  exact ⟨round_trip_well_defined_unconditional142, exchange_law141,
         conserved_quantity_split141, k_axis_balance140⟩

theorem round142_thm7 :
    chain141_real.length = 141 /\ forward141.length = 19 /\
    chain142_real.length = 142 /\ forward142.length = 19 /\
    claims142.length = 180 /\ provedCount142 status142 = 129 /\
    frontierSize142 status142 = 51 /\ closureNum142 status142 = 71 /\
    history142.length = 137 /\
    provedCount142 status142 + frontierSize142 status142 = claims142.length := by
  exact ⟨chain141_real_length, forward141_length,
         chain142_real_length, forward142_length, by decide,
         progress142_proved, progress142_frontier,
         progress142_closure, progress142_history, progress142_partition⟩

theorem round142_thm8 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
    (∀ z k n t d, bilinEnter140 z k n d t ≤ enterSum140 z k n t d ∧
        bilinLoss140 z k n d t ≤ leaveSum140 z k n t d) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119, endpoint_domination142⟩

/- ---------- Study 142 HEADLINES ---------- -/

theorem round142_thm9 :
    (∀ z k n t d, bilinEnter140 z k n d t ≤ enterSum140 z k n t d ∧
        bilinLoss140 z k n d t ≤ leaveSum140 z k n t d) ∧
    (∀ z k n t d, enterSum140 z k n t d =
        bilinEnter140 z k n d t + roundTrip141 z k n t d ∧
        leaveSum140 z k n t d =
          bilinLoss140 z k n d t + roundTrip141 z k n t d) ∧
    (roundTrip141 3 4 3 105 2 ≠ roundTrip141 3 7 3 105 2) ∧
    Frontier142 := by
  exact ⟨endpoint_domination142, paired_decomposition_unconditional142,
         round_trip_ne141, frontier142_compiles⟩

/- ---------- Explicit mirrors ---------- -/
theorem round142_injection : Z546_PointwiseInjection := Z546_holds
theorem round142_decomposition : Z547_UnconditionalDecomposition := Z547_holds
theorem round142_witness : Z548_SurvivingWitness := Z548_holds
theorem round142_price : Z549_PriceOfEffectivization := Z549_holds
theorem round142_frontier_compiles : Frontier141 := frontier141_compiles
theorem round142_Z546 : Z546_PointwiseInjection := Z546_holds
theorem round142_Z547 : Z547_UnconditionalDecomposition := Z547_holds
theorem round142_Z548 : Z548_SurvivingWitness := Z548_holds
theorem round142_Z549 : Z549_PriceOfEffectivization := Z549_holds

end GoldbachATG.Rounds.Round142
