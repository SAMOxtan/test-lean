/-
  Round146.lean — Deep Study 146 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records the WEIGHTED TELESCOPING / SUMMATION-BY-PARTS identity that
  relates 145's j-axis chain mass to the 137/140 enter/leave hierarchy,
  the exact conservation law for the round-trip remainder, the
  transported equality condition, and the surviving discriminating
  witness with the weighted hierarchy. chi FLAT at 72 (100*133/184
  = 72 Nat division); reported FLAT, NOT copied from the RISE template.
-/
import GoldbachATG.ExcursionInjection144
import GoldbachATG.FlatEdgeSplit145
import GoldbachATG.TelescopeExchange146
import GoldbachATG.KAxisStructure140
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round145

namespace GoldbachATG.Rounds.Round146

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round145

set_option maxRecDepth 100000

def chain146_real : List Nat := List.range 146
theorem chain146_real_length : chain146_real.length = 146 := by decide
def forward146 : List Nat := List.range 19
theorem forward146_length : forward146.length = 19 := by decide

/- ---------- Z562-Z565 ---------- -/

def Z562_WeightedTelescope : Prop :=
  (∀ d C, (d + 1) * C = d * C + C) ∧
  (∀ z k n t d,
      d * chainCorr137 z k (n + 1) t + enterWeighted146 z k n t d =
        chainMass145 z k n t d + leaveWeighted146 z k n t d) ∧
  (∀ z k n t d,
      enterWeighted146 z k n t (d + 1) =
        enterWeighted146 z k n t d + enterSum140 z k (n + 1) t d) ∧
  (∀ z k n t d,
      leaveWeighted146 z k n t (d + 1) =
        leaveWeighted146 z k n t d + leaveSum140 z k (n + 1) t d)

theorem Z562_holds : Z562_WeightedTelescope := by
  exact ⟨succ_mul_bridge146, weighted_telescope146,
         enterWeighted_direct146, leaveWeighted_direct146⟩

def Z563_RoundTripConservation : Prop :=
  (∀ z k n t d, 1 ≤ n →
      d * legCount144 t + leaveWeighted146 z k n t d =
        2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
          dEndMass145 z k n d t + bothZeroMass145 z k n d t +
            d * chainCorr137 z k (n + 1) t +
              enterWeighted146 z k n t d) ∧
  (∀ z k n t d, 1 ≤ n →
      ((roundTrip141 z k n t d = 0) ↔
        (d * legCount144 t + leaveWeighted146 z k n t d =
          bilinEnter140 z k n d t + dEndMass145 z k n d t +
            bothZeroMass145 z k n d t +
              d * chainCorr137 z k (n + 1) t +
                enterWeighted146 z k n t d))) ∧
  (∀ z k n t d, 1 ≤ n →
      ((2 * roundTrip141 z k n t d = d * legCount144 t) ↔
        (bilinEnter140 z k n d t + dEndMass145 z k n d t +
          chainMass145 z k n t d + bothZeroMass145 z k n d t = 0 ∧
            leaveWeighted146 z k n t d =
              d * chainCorr137 z k (n + 1) t +
                enterWeighted146 z k n t d))) ∧
  (∀ z k n t d, 1 ≤ n →
      (2 * roundTrip141 z k n t d ≤ d * legCount144 t))

theorem Z563_holds : Z563_RoundTripConservation := by
  exact ⟨R_telescope146, R_zero_iff_balance146,
         bracket_equality_weighted146, R_bracket144⟩

def Z564_HierarchyCertificates : Prop :=
  (chainCorr137 3 7 4 105 = 2) ∧
  (chainCorr137 3 4 4 105 = 2) ∧
  (chainMass145 3 7 3 105 2 = 4) ∧
  (chainMass145 3 4 3 105 2 = 5) ∧
  (enterWeighted146 3 7 3 105 2 = 1) ∧
  (leaveWeighted146 3 7 3 105 2 = 1) ∧
  (enterWeighted146 3 4 3 105 2 = 2) ∧
  (leaveWeighted146 3 4 3 105 2 = 1) ∧
  (enterSum140 3 7 4 105 1 = 1) ∧
  (leaveSum140 3 7 4 105 1 = 1) ∧
  (enterSum140 3 7 4 105 2 = 3) ∧
  (leaveSum140 3 7 4 105 2 = 2) ∧
  (2 * chainCorr137 3 7 4 105 + enterWeighted146 3 7 3 105 2 =
    chainMass145 3 7 3 105 2 + leaveWeighted146 3 7 3 105 2) ∧
  (probe146 = [2, 4, 1, 1, 3, 2, 1])

theorem Z564_holds : Z564_HierarchyCertificates := by
  unfold Z564_HierarchyCertificates
  native_decide

def Z565_WitnessSurvives : Prop :=
  (roundTrip141 3 4 3 105 2 = 0) ∧
  (roundTrip141 3 7 3 105 2 = 1) ∧
  (bilinEnter140 3 4 3 2 105 = bilinEnter140 3 7 3 2 105) ∧
  (dEndMass145 3 4 3 2 105 = dEndMass145 3 7 3 2 105) ∧
  (chainCorr137 3 4 4 105 = chainCorr137 3 7 4 105) ∧
  (leaveWeighted146 3 4 3 105 2 = leaveWeighted146 3 7 3 105 2) ∧
  (enterWeighted146 3 4 3 105 2 = 2) ∧
  (enterWeighted146 3 7 3 105 2 = 1) ∧
  (bothZeroMass145 3 4 3 2 105 = 41) ∧
  (bothZeroMass145 3 7 3 2 105 = 40) ∧
  (2 * roundTrip141 3 4 3 105 2 + bothZeroMass145 3 4 3 2 105 +
     enterWeighted146 3 4 3 105 2 =
   2 * roundTrip141 3 7 3 105 2 + bothZeroMass145 3 7 3 2 105 +
     enterWeighted146 3 7 3 105 2)

theorem Z565_holds : Z565_WitnessSurvives := by
  unfold Z565_WitnessSurvives
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round146_thm1 : Frontier146 := frontier146_compiles

theorem round146_thm2 : Z562_WeightedTelescope := Z562_holds

theorem round146_thm3 : Z563_RoundTripConservation := Z563_holds

theorem round146_thm4 : Z564_HierarchyCertificates := Z564_holds

theorem round146_thm5 : Z565_WitnessSurvives := Z565_holds

theorem round146_thm6 :
    chain145_real.length = 145 /\ forward145.length = 19 /\
    chain146_real.length = 146 /\ forward146.length = 19 /\
    claims146.length = 184 /\ provedCount146 status146 = 133 /\
    frontierSize146 status146 = 51 /\ closureNum146 status146 = 72 /\
    history146.length = 141 /\
    provedCount146 status146 + frontierSize146 status146 = claims146.length := by
  exact ⟨chain145_real_length, forward145_length,
         chain146_real_length, forward146_length, by decide,
         progress146_proved, progress146_frontier, progress146_closure,
         progress146_history, progress146_partition⟩

theorem round146_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round146_thm8 :
    closureNum145 status145 = closureNum146 status146 ∧
    frontierSize145 status145 = frontierSize146 status146 := by
  exact ⟨progress146_chi_flat, progress146_flat_frontier⟩

theorem round146_telescope : Z562_WeightedTelescope := Z562_holds
theorem round146_conservation : Z563_RoundTripConservation := Z563_holds
theorem round146_certificates : Z564_HierarchyCertificates := Z564_holds
theorem round146_witness : Z565_WitnessSurvives := Z565_holds

end GoldbachATG.Rounds.Round146
