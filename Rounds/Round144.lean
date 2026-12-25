/-
  Round144.lean — Deep Study 144 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records the edge-injection / double-counting proof that upgrades
  142's Python-only observation `2*R_d <= d*P(t)` into a Lean theorem,
  the exact formula R_d = excMass144 (n>=1), the sharpness of the
  abstract bracket, the slackness of the corpus bracket, the n=0
  counterexample, and the surviving discriminating witness.
  chi FLAT at 71 (100*131/182 = 71 Nat division); reported FLAT.
-/
import GoldbachATG.UpMassExchange143
import GoldbachATG.PathInjection142
import GoldbachATG.ExchangeLaw141
import GoldbachATG.ExcursionInjection144
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round143

namespace GoldbachATG.Rounds.Round144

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round143

set_option maxRecDepth 100000

def chain144_real : List Nat := List.range 144
theorem chain144_real_length : chain144_real.length = 144 := by decide
def forward144 : List Nat := List.range 19
theorem forward144_length : forward144.length = 19 := by decide

/- ---------- Z554-Z557 ---------- -/

def Z554_EdgeInjection : Prop :=
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      upCount142 f d + downCount142 f d ≤ d) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      upCount142 f d + downCount142 f d =
        2 * excWord144 f d + upEnd144 f d + downEnd144 f d) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      excWord144 f d = downCount142 f d - downEnd144 f d) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      2 * excWord144 f d ≤ d)

theorem Z554_holds : Z554_EdgeInjection := by
  exact ⟨edge_injection144, double_count_identity144,
         exc_equal144, two_exc_le_d144⟩

def Z555_DistributivityBridge : Prop :=
  (∀ z k n d t, 2 * excMass144 z k n d t ≤ d * legCount144 t) ∧
  (∀ z k n d t, hendSum144 z k n d t = bilinEnter140 z k n d t) ∧
  (∀ z k n d t, upMass143 z k n d t =
      hendSum144 z k n d t + excMass144 z k n d t) ∧
  (∀ z k n d t, 2 * upMass143 z k n d t ≤
      2 * bilinEnter140 z k n d t + d * legCount144 t)

theorem Z555_holds : Z555_DistributivityBridge := by
  exact ⟨excMass_bracket144, hendSum_eq_bilinEnter144,
         upMass_eq_hendSum_plus_excMass144, upMass_bracket144⟩

def Z556_RoundTripBracket : Prop :=
  (∀ z k n t d, 1 ≤ n →
      roundTrip141 z k n t d = excMass144 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      2 * roundTrip141 z k n t d ≤ d * legCount144 t) ∧
  (∀ t, legCount144 t ≤ t)

theorem Z556_holds : Z556_RoundTripBracket := by
  exact ⟨R_eq_excMass144, R_bracket144, legCount_le_t144⟩

def Z557_SharpnessAndBoundary : Prop :=
  (2 * excWord144 (fun j => if j % 2 = 0 then 0 else 1) 4 = 4) ∧
  (2 * roundTrip141 3 7 3 105 2 = 2 ∧ 2 * legCount144 105 = 52) ∧
  (2 * roundTrip141 2 0 0 15 3 > 3 * legCount144 15) ∧
  (legCount144 0 = 0 ∧ legCount144 15 = 5 ∧ legCount144 30 = 9 ∧
   legCount144 60 = 16 ∧ legCount144 105 = 26) ∧
  (upMass143 3 4 3 2 105 = 3 ∧ upMass143 3 7 3 2 105 = 4 ∧
   roundTrip141 3 4 3 105 2 = 0 ∧ roundTrip141 3 7 3 105 2 = 1)

theorem Z557_holds : Z557_SharpnessAndBoundary := by
  unfold Z557_SharpnessAndBoundary
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round144_thm1 : Frontier144 := frontier144_compiles

theorem round144_thm2 : Z554_EdgeInjection := Z554_holds

theorem round144_thm3 : Z555_DistributivityBridge := Z555_holds

theorem round144_thm4 : Z556_RoundTripBracket := Z556_holds

theorem round144_thm5 : Z557_SharpnessAndBoundary := Z557_holds

theorem round144_thm6 :
    chain143_real.length = 143 /\ forward143.length = 19 /\
    chain144_real.length = 144 /\ forward144.length = 19 /\
    claims144.length = 182 /\ provedCount144 status144 = 131 /\
    frontierSize144 status144 = 51 /\ closureNum144 status144 = 71 /\
    history144.length = 139 /\
    provedCount144 status144 + frontierSize144 status144 = claims144.length := by
  exact ⟨chain143_real_length, forward143_length,
         chain144_real_length, forward144_length, by decide,
         progress144_proved, progress144_frontier, progress144_closure,
         progress144_history, progress144_partition⟩

theorem round144_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119, result2_iff_gap_plateau119⟩

theorem round144_thm8 :
    closureNum143 status143 = closureNum144 status144 ∧
    frontierSize143 status143 = frontierSize144 status144 := by
  exact ⟨progress144_flat_closure, progress144_flat_frontier⟩

theorem round144_injection : Z554_EdgeInjection := Z554_holds
theorem round144_bridge : Z555_DistributivityBridge := Z555_holds
theorem round144_bracket : Z556_RoundTripBracket := Z556_holds
theorem round144_boundary : Z557_SharpnessAndBoundary := Z557_holds

end GoldbachATG.Rounds.Round144
