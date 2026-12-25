/-
  Round145.lean — Deep Study 145 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records the exact flat-edge word ledger, the identification of a
  flat (1,1) edge with an (n+1)-point chain hit, the discrete-Fubini
  exchange of the two finite sums, the EXACT SLACK IDENTITY for the
  round-trip bracket, its equality condition, the vacuity of the
  full-chain criterion, and the surviving discriminating witness.
  chi RISES 71 -> 72 (100*132/183 = 72 Nat division); reported RISE.
-/
import GoldbachATG.ExcursionInjection144
import GoldbachATG.FlatEdgeSplit145
import GoldbachATG.UpMassExchange143
import GoldbachATG.PathInjection142
import GoldbachATG.ExchangeLaw141
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round144

namespace GoldbachATG.Rounds.Round145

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round144

set_option maxRecDepth 100000

def chain145_real : List Nat := List.range 145
theorem chain145_real_length : chain145_real.length = 145 := by decide
def forward145 : List Nat := List.range 19
theorem forward145_length : forward145.length = 19 := by decide

/- ---------- Z558-Z561 ---------- -/

def Z558_FlatEdgeSplit : Prop :=
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      d = upCount142 f d + downCount142 f d +
        bothOneWord145 f d + bothZeroWord145 f d) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      d = 2 * excWord144 f d + upEnd144 f d + downEnd144 f d +
        bothOneWord145 f d + bothZeroWord145 f d) ∧
  (∀ z q K n, 1 ≤ n →
      ((apTailProd137 z q K n = 1 ∧ apTailProd137 z q (K + 1) n = 1) ↔
        apTailProd137 z q K (n + 1) = 1))

theorem Z558_holds : Z558_FlatEdgeSplit := by
  exact ⟨flat_word_split145, word_ledger145, bothOne_iff_chain145⟩

def Z559_ChainExchange : Prop :=
  (∀ z K n t, chainCorr137 z K (n + 1) t = legChainSum145 z K n t) ∧
  (∀ z q k n d, 1 ≤ n →
      chainWord145 z q k n d = bothOneWord145 (trajBit142 z q k n) d) ∧
  (∀ z k n d t, 1 ≤ n →
      bothOneMass145 z k n (d + 1) t =
        bothOneMass145 z k n d t + legChainSum145 z (k + d) n t) ∧
  (∀ z k n d t, 1 ≤ n →
      bothOneMass145 z k n d t = chainMass145 z k n t d)

theorem Z559_holds : Z559_ChainExchange := by
  exact ⟨chainCorr_eq_legSum145, chainWord_eq_bothOne145,
         bothOneMass_succ145, bothOne_eq_chainMass145⟩

def Z560_ExactSlack : Prop :=
  (∀ d t, dLegMass145 d t = d * legCount144 t) ∧
  (∀ z k n d t, twoExcMass145 z k n d t = 2 * excMass144 z k n d t) ∧
  (∀ z k n d t,
      dLegMass145 d t = twoExcMass145 z k n d t + hendSum144 z k n d t +
        dEndMass145 z k n d t + bothOneMass145 z k n d t +
          bothZeroMass145 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      d * legCount144 t =
        2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
          dEndMass145 z k n d t + chainMass145 z k n t d +
            bothZeroMass145 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      ((2 * roundTrip141 z k n t d = d * legCount144 t) ↔
        (bilinEnter140 z k n d t + dEndMass145 z k n d t +
          chainMass145 z k n t d + bothZeroMass145 z k n d t = 0))) ∧
  (∀ z k n t d, 1 ≤ n →
      ((roundTrip141 z k n t d = 0) ↔
        (bilinEnter140 z k n d t + dEndMass145 z k n d t +
          chainMass145 z k n t d + bothZeroMass145 z k n d t =
            d * legCount144 t)))

theorem Z560_holds : Z560_ExactSlack := by
  exact ⟨dLegMass_eq_mul_legCount145, twoExcMass_eq_two_excMass145,
         fibre_ledger_sum145, R_slack_identity145,
         bracket_equality_condition145, R_zero_iff_full_slack145⟩

def Z561_SlackCertificates : Prop :=
  (2 * excWord144 (fun j => if j % 2 = 0 then 0 else 1) 4 = 4) ∧
  (bothOneWord145 (fun j => if j % 2 = 0 then 0 else 1) 4 = 0) ∧
  (bothZeroWord145 (fun j => if j % 2 = 0 then 0 else 1) 4 = 0) ∧
  (chainMass145 3 7 3 105 2 = 4) ∧
  (bothOneMass145 3 7 3 2 105 = 4) ∧
  (bothZeroMass145 3 7 3 2 105 = 40) ∧
  (dEndMass145 3 7 3 2 105 = 3) ∧
  (excMass144 3 7 3 2 105 = 1) ∧
  (roundTrip141 3 7 3 105 2 = 1) ∧
  (legCount144 105 = 26) ∧
  (2 * roundTrip141 3 7 3 105 2 + bilinEnter140 3 7 3 2 105 +
     dEndMass145 3 7 3 2 105 + chainMass145 3 7 3 105 2 +
       bothZeroMass145 3 7 3 2 105 = 2 * legCount144 105) ∧
  (chainCorr137 3 7 4 105 = 2) ∧
  (chainCorr137 3 9 4 105 = 3) ∧
  (chainMass145 3 4 3 105 2 = 5) ∧
  (bothZeroMass145 3 4 3 2 105 = 41)

theorem Z561_holds : Z561_SlackCertificates := by
  unfold Z561_SlackCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round145_thm1 : Frontier145 := frontier145_compiles

theorem round145_thm2 : Z558_FlatEdgeSplit := Z558_holds

theorem round145_thm3 : Z559_ChainExchange := Z559_holds

theorem round145_thm4 : Z560_ExactSlack := Z560_holds

theorem round145_thm5 : Z561_SlackCertificates := Z561_holds

theorem round145_thm6 :
    chain144_real.length = 144 /\ forward144.length = 19 /\
    chain145_real.length = 145 /\ forward145.length = 19 /\
    claims145.length = 183 /\ provedCount145 status145 = 132 /\
    frontierSize145 status145 = 51 /\ closureNum145 status145 = 72 /\
    history145.length = 140 /\
    provedCount145 status145 + frontierSize145 status145 = claims145.length := by
  exact ⟨chain144_real_length, forward144_length,
         chain145_real_length, forward145_length, by decide,
         progress145_proved, progress145_frontier, progress145_closure,
         progress145_history, progress145_partition⟩

theorem round145_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round145_thm8 :
    closureNum145 status145 > closureNum144 status144 ∧
    frontierSize144 status144 = frontierSize145 status145 := by
  exact ⟨progress145_chi_rise, progress145_flat_frontier⟩

theorem round145_ledger : Z558_FlatEdgeSplit := Z558_holds
theorem round145_exchange : Z559_ChainExchange := Z559_holds
theorem round145_slack : Z560_ExactSlack := Z560_holds
theorem round145_certificates : Z561_SlackCertificates := Z561_holds

end GoldbachATG.Rounds.Round145
