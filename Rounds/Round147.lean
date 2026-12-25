/-
  Round147.lean — Deep Study 147 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records the exact chain-length bit splits (run decomposition), the
  chain-length telescope / renewal identity, the exact closed form
  for the accumulated leave hierarchy, the dual renewal identity and
  the NEW window d=3 kernel certificate. chi FLAT at 72
  (100*134/185 = 72 Nat division); reported FLAT, NOT copied from
  the RISE template of Study 145.
-/
import GoldbachATG.TelescopeExchange146
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.FlatEdgeSplit145
import GoldbachATG.KAxisStructure140
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round146

namespace GoldbachATG.Rounds.Round147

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round146

set_option maxRecDepth 100000

def chain147_real : List Nat := List.range 147
theorem chain147_real_length : chain147_real.length = 147 := by decide
def forward147 : List Nat := List.range 19
theorem forward147_length : forward147.length = 19 := by decide

/- ---------- Z566-Z569 ---------- -/

def Z566_ChainLengthBitSplit : Prop :=
  (∀ z K t, chainCorr137 z K 0 t = legCount144 t) ∧
  (∀ z K n t,
      chainCorr137 z K n t =
        chainCorr137 z K (n + 1) t + leaveCorr137 z K n t) ∧
  (∀ z K n t,
      chainCorr137 z (K + 1) n t =
        enterCorr137 z K n t + chainCorr137 z K (n + 1) t) ∧
  (∀ z k n t d,
      chainMassN147 z k (n + 1) t d = chainMass145 z k n t d) ∧
  (∀ z k n t d,
      chainMassN147 z k n t d =
        chainMassN147 z k (n + 1) t d + leaveSum140 z k n t d) ∧
  (∀ z k n t d,
      chainMassN147 z (k + 1) n t d =
        enterSum140 z k n t d + chainMassN147 z k (n + 1) t d) ∧
  (∀ z k t d, chainMassN147 z k 0 t d = d * legCount144 t)

theorem Z566_holds : Z566_ChainLengthBitSplit := by
  exact ⟨chainCorr_zero147, chainCorr_len_split147,
         enterCorr_len_split147, chainMassN_eq_chainMass145_147,
         chainMassN_len_split147, chainMassN_enter_split147,
         chainMassN_zero147⟩

def Z567_RenewalLadder : Prop :=
  (∀ z k t d m,
      d * legCount144 t =
        chainMassN147 z k m t d + leaveLenSum147 z k t d m) ∧
  (∀ z k t d m,
      enterLenSum147 z k t d m + chainMassNSum147 z k t d m =
        chainMassNSum147 z (k + 1) t d m + leaveLenSum147 z k t d m) ∧
  (∀ z k n t d, 1 ≤ n →
      leaveLenSum147 z k t d (n + 1) =
        2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
          dEndMass145 z k n d t + bothZeroMass145 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      2 * roundTrip141 z k n t d ≤ leaveLenSum147 z k t d (n + 1)) ∧
  (∀ z k n t d, 1 ≤ n →
      ((roundTrip141 z k n t d = 0) ↔
        (leaveLenSum147 z k t d (n + 1) =
          bilinEnter140 z k n d t + dEndMass145 z k n d t +
            bothZeroMass145 z k n d t))) ∧
  (∀ z k n t d, 1 ≤ n →
      d * legCount144 t =
        chainMassN147 z k (n + 1) t d +
          2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
            dEndMass145 z k n d t + bothZeroMass145 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      2 * roundTrip141 z k n t d ≤ d * legCount144 t)

theorem Z567_holds : Z567_RenewalLadder := by
  exact ⟨chain_len_telescope147, enter_len_renewal147,
         leaveLen_equals_observables147, R_le_leaveLen147,
         R_zero_iff_leaveLen147, renewal_slack147, R_bracket144⟩

def Z568_ChainLengthCertificates : Prop :=
  (chainCorr137 3 4 0 105 = 26) ∧
  (chainCorr137 3 4 1 105 = 15) ∧
  (chainCorr137 3 4 2 105 = 9) ∧
  (chainCorr137 3 4 3 105 = 4) ∧
  (chainCorr137 3 4 4 105 = 2) ∧
  (leaveCorr137 3 4 0 105 = 11) ∧
  (leaveCorr137 3 4 1 105 = 6) ∧
  (leaveCorr137 3 4 2 105 = 5) ∧
  (leaveCorr137 3 4 3 105 = 2) ∧
  (chainMassN147 3 4 0 105 3 = 78) ∧
  (chainMassN147 3 4 4 105 3 = 7) ∧
  (chainMass145 3 4 3 105 3 = 7) ∧
  (leaveLenSum147 3 4 105 3 4 = 71) ∧
  (enterLenSum147 3 4 105 3 4 = 71) ∧
  (3 * legCount144 105 = 78) ∧
  (probe147 = [26, 15, 9, 4, 2, 7, 71, 71, 2])

theorem Z568_holds : Z568_ChainLengthCertificates := by
  unfold Z568_ChainLengthCertificates
  native_decide

def Z569_NewWindow : Prop :=
  (roundTrip141 3 4 3 105 3 = 2) ∧
  (bilinEnter140 3 4 3 3 105 = 3) ∧
  (dEndMass145 3 4 3 3 105 = 3) ∧
  (bothZeroMass145 3 4 3 3 105 = 61) ∧
  (leaveLenSum147 3 4 105 3 4 = 71) ∧
  (chainMassN147 3 4 4 105 3 = 7) ∧
  (2 * roundTrip141 3 4 3 105 3 + bilinEnter140 3 4 3 3 105 +
     dEndMass145 3 4 3 3 105 + bothZeroMass145 3 4 3 3 105 = 71) ∧
  (3 * legCount144 105 =
    chainMassN147 3 4 4 105 3 + leaveLenSum147 3 4 105 3 4)

theorem Z569_holds : Z569_NewWindow := by
  unfold Z569_NewWindow
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round147_thm1 : Frontier147 := frontier147_compiles

theorem round147_thm2 : Z566_ChainLengthBitSplit := Z566_holds

theorem round147_thm3 : Z567_RenewalLadder := Z567_holds

theorem round147_thm4 : Z568_ChainLengthCertificates := Z568_holds

theorem round147_thm5 : Z569_NewWindow := Z569_holds

theorem round147_thm6 :
    chain146_real.length = 146 /\ forward146.length = 19 /\
    chain147_real.length = 147 /\ forward147.length = 19 /\
    claims147.length = 185 /\ provedCount147 status147 = 134 /\
    frontierSize147 status147 = 51 /\ closureNum147 status147 = 72 /\
    history147.length = 142 /\
    provedCount147 status147 + frontierSize147 status147 = claims147.length := by
  exact ⟨chain146_real_length, forward146_length,
         chain147_real_length, forward147_length, by decide,
         progress147_proved, progress147_frontier, progress147_closure,
         progress147_history, progress147_partition⟩

theorem round147_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round147_thm8 :
    closureNum146 status146 = closureNum147 status147 ∧
    frontierSize146 status146 = frontierSize147 status147 := by
  exact ⟨progress147_chi_flat, progress147_flat_frontier⟩

theorem round147_bit_split : Z566_ChainLengthBitSplit := Z566_holds
theorem round147_renewal : Z567_RenewalLadder := Z567_holds
theorem round147_certificates : Z568_ChainLengthCertificates := Z568_holds
theorem round147_new_window : Z569_NewWindow := Z569_holds

end GoldbachATG.Rounds.Round147
