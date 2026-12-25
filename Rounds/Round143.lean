/-
  Round143.lean — Deep Study 143 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  The round records the UP half of the exchange square: upMass143,
  its equality with enterSum140 (n>=1), the combinatorial identity
  of roundTrip141, the summed exchange on the real word, the exact
  d-step recurrences, the n=0 decoupling boundary, and the surviving
  discriminating witness. chi FLAT at 71 (100*130/181 = 71 Nat
  division); reported FLAT, NOT copied from a RISE template.
-/
import GoldbachATG.PathInjection142
import GoldbachATG.ExchangeLaw141
import GoldbachATG.UpMassExchange143
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round142

namespace GoldbachATG.Rounds.Round143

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round142

set_option maxRecDepth 100000

def chain143_real : List Nat := List.range 143
theorem chain143_real_length : chain143_real.length = 143 := by decide
def forward143 : List Nat := List.range 19
theorem forward143_length : forward143.length = 19 := by decide

/- ---------- Z550-Z553 ---------- -/

def Z550_UpMassExchange : Prop :=
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      downCount142 f d + (if f 0 = 0 ∧ f d = 1 then 1 else 0) =
        upCount142 f d + (if f 0 = 1 ∧ f d = 0 then 1 else 0)) ∧
  (∀ z k n t d, downMass142 z k n d t + bilinEnter140 z k n d t =
      upMass143 z k n d t + bilinLoss140 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      upMass143 z k n d t = enterSum140 z k n t d)

theorem Z550_holds : Z550_UpMassExchange := by
  exact ⟨word_exchange143, summed_exchange143, upMass_eq_enterSum143⟩

def Z551_RoundTripCombinatorial : Prop :=
  (∀ z k n t d, 1 ≤ n →
      upMass143 z k n d t =
        bilinEnter140 z k n d t + roundTrip141 z k n t d) ∧
  (∀ z k n t d, 1 ≤ n →
      downMass142 z k n d t =
        bilinLoss140 z k n d t + roundTrip141 z k n t d) ∧
  (∀ z k n t d, bilinEnter140 z k n d t + roundTrip141 z k n t d +
      enterCorr137 z (k + d) n t =
        bilinEnter140 z k n (d + 1) t + roundTrip141 z k n t (d + 1)) ∧
  (∀ z k n t d, bilinLoss140 z k n d t + roundTrip141 z k n t d +
      leaveCorr137 z (k + d) n t =
        bilinLoss140 z k n (d + 1) t + roundTrip141 z k n t (d + 1))

theorem Z551_holds : Z551_RoundTripCombinatorial := by
  exact ⟨R_eq_upMass_additive143, R_eq_downMass_additive143,
         enter_step_law143, loss_step_law143⟩

def Z552_DecouplingBoundary : Prop :=
  (∀ z k d t, upMass143 z k 0 d t = 0) ∧
  (∀ z k d t, downMass142 z k 0 d t = 0) ∧
  (∀ z k t, upMass143 z k 0 1 t = 0 ∧
      enterSum140 z k 0 t 1 = enterCorr137 z k 0 t)

theorem Z552_holds : Z552_DecouplingBoundary := by
  exact ⟨upMass_zero_n143, downMass_zero_n143, n0_decoupling143⟩

def Z553_SurvivingWitness : Prop :=
  (upMass143 3 4 3 2 105 = 3) ∧
  (upMass143 3 7 3 2 105 = 4) ∧
  (upMass143 3 4 3 2 105 ≠ upMass143 3 7 3 2 105) ∧
  (roundTrip141 3 4 3 105 2 = 0) ∧
  (roundTrip141 3 7 3 105 2 = 1) ∧
  (bilin140 3 4 3 2 105 = bilin140 3 7 3 2 105 ∧
   bilinEnter140 3 4 3 2 105 = bilinEnter140 3 7 3 2 105 ∧
   bilinLoss140 3 4 3 2 105 = bilinLoss140 3 7 3 2 105) ∧
  (upMass143 2 2 3 2 60 = 3 ∧ bilinEnter140 2 2 3 2 60 = 2 ∧
   roundTrip141 2 2 3 60 2 = 1)

theorem Z553_holds : Z553_SurvivingWitness := by
  unfold Z553_SurvivingWitness
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round143_thm1 : Frontier143 := frontier143_compiles

theorem round143_thm2 : Z550_UpMassExchange := Z550_holds

theorem round143_thm3 : Z551_RoundTripCombinatorial := Z551_holds

theorem round143_thm4 : Z552_DecouplingBoundary := Z552_holds

theorem round143_thm5 : Z553_SurvivingWitness := Z553_holds

theorem round143_thm6 :
    chain142_real.length = 142 /\ forward142.length = 19 /\
    chain143_real.length = 143 /\ forward143.length = 19 /\
    claims143.length = 181 /\ provedCount143 status143 = 130 /\
    frontierSize143 status143 = 51 /\ closureNum143 status143 = 71 /\
    history143.length = 138 /\
    provedCount143 status143 + frontierSize143 status143 = claims143.length := by
  exact ⟨chain142_real_length, forward142_length,
         chain143_real_length, forward143_length, by decide,
         progress143_proved, progress143_frontier, progress143_closure,
         progress143_history, progress143_partition⟩

theorem round143_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119, result2_iff_gap_plateau119⟩

theorem round143_thm8 :
    closureNum142 status142 = closureNum143 status143 ∧
    frontierSize142 status142 = frontierSize143 status143 := by
  exact ⟨progress143_flat_closure, progress143_flat_frontier⟩

theorem round143_injection : Z550_UpMassExchange := Z550_holds
theorem round143_remainder : Z551_RoundTripCombinatorial := Z551_holds
theorem round143_boundary : Z552_DecouplingBoundary := Z552_holds
theorem round143_witness : Z553_SurvivingWitness := Z553_holds

end GoldbachATG.Rounds.Round143
