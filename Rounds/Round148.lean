/-
  Round148.lean — Deep Study 148 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records the interface unification of the 123-131 and 136-147
  branches, the window-amplification identity, the ERH (2.7) excess
  machine `e148`/`loss148`, the no-uniform-vanishing theorem that
  turns one finite fact into every precision layer, and the new
  witness (z=3,k=4,H=525,P=1050). chi FLAT at 72
  (100*135/186 = 72 Nat division); reported FLAT.
-/
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.ReflectionDuality130
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.KAxisStructure140
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round147

namespace GoldbachATG.Rounds.Round148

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round147

set_option maxRecDepth 100000

def chain148_real : List Nat := List.range 148
theorem chain148_real_length : chain148_real.length = 148 := by decide
def forward148 : List Nat := List.range 19
theorem forward148_length : forward148.length = 19 := by decide

/- ---------- Z570-Z573 ---------- -/

def Z570_InterfaceUnification : Prop :=
  (∀ z q k,
      apTail136 z q k =
        (if CoreAttack112.primeB (crtPoint123 z k - q) = true then 1 else 0)) ∧
  (∀ z k t, m123 t (crtPoint123 z k) = fibreHit136 z k t) ∧
  (∀ z k, halfCount131 z k =
    chainCorr137 z k 1 (oddProd123 z * (k + 1))) ∧
  (∀ z k t, m123 t (crtPoint123 z k) = chainCorr137 z k 1 t) ∧
  (∀ A, twoPow148 (A + 1) = twoPow148 A + twoPow148 A) ∧
  (∀ A, 0 < twoPow148 A)

theorem Z570_holds : Z570_InterfaceUnification := by
  exact ⟨apTail136_crt_bridge148, m123_eq_fibreHit148,
         halfCount_eq_chainCorr148, halfCountPrefix_eq_fibreHit148,
         twoPow_succ148, twoPow_pos148⟩

def Z571_AmplificationMachine : Prop :=
  (∀ z k t d e,
    chainMassN147 z k 1 t (d + e) =
      chainMassN147 z k 1 t d + chainMassN147 z (k + d) 1 t e) ∧
  (∀ z k t d, 1 ≤ d →
    chainCorr137 z k 1 t ≤ chainMassN147 z k 1 t d) ∧
  (∀ z k t d,
    (chainMassN147 z k 1 t d = 0) ↔
      (∀ j, j < d → chainCorr137 z (k + j) 1 t = 0)) ∧
  (∀ z k A,
    twoPow148 A * legCount144 (oddProd123 z * (k + 1)) =
      e148 z k A + loss148 z k A) ∧
  (∀ z k A, halfCount131 z k ≤ e148 z k A) ∧
  (∀ z k A,
    e148 z k (A + 1) =
      e148 z k A +
        chainMassN147 z (k + twoPow148 A) 1
          (oddProd123 z * (k + 1)) (twoPow148 A)) ∧
  (∀ z k A, e148 z k A ≤ e148 z k (A + 1)) ∧
  (∀ z k A,
    (e148 z k A = 0) ↔
      (∀ j, j < twoPow148 A →
        chainCorr137 z (k + j) 1 (oddProd123 z * (k + 1)) = 0)) ∧
  (∀ z k, 0 < halfCount131 z k → ∀ A, 0 < e148 z k A)

theorem Z571_holds : Z571_AmplificationMachine := by
  exact ⟨chainMassN_add148, chainCorr_le_chainMassN148,
         chainMassN_eq_zero_iff148, e148_structure148,
         e148_ge_halfCount148, e148_amplification148,
         e148_monotone148, e148_zero_iff_window148,
         no_uniform_vanishing148⟩

def Z572_InterfaceCertificates : Prop :=
  (halfCount131 2 0 = 3) ∧ (halfCount131 2 1 = 6) ∧
  (halfCount131 2 2 = 9) ∧ (halfCount131 2 3 = 12) ∧
  (halfCount131 3 0 = 19) ∧ (halfCount131 3 1 = 30) ∧
  (halfCount131 3 2 = 41) ∧ (halfCount131 3 3 = 51) ∧
  (chainCorr137 3 4 1 525 = 57) ∧ (fibreHit136 3 4 525 = 57) ∧
  (m123 525 1050 = 57) ∧ (halfCount131 3 4 = 57) ∧
  (legCount144 525 = 98) ∧ (e148 3 4 0 = 57) ∧
  (e148 3 4 1 = 115) ∧ (e148 3 4 2 = 225) ∧
  (loss148 3 4 2 = 167) ∧ (twoPow148 2 = 4) ∧
  (probe148 = [57, 57, 57, 57, 98, 57, 115, 225, 167, 4])

theorem Z572_holds : Z572_InterfaceCertificates := by
  unfold Z572_InterfaceCertificates
  native_decide

def Z573_NewWitness : Prop :=
  (halfCount131 3 4 = chainCorr137 3 4 1 525) ∧
  (chainCorr137 3 4 1 525 = fibreHit136 3 4 525) ∧
  (fibreHit136 3 4 525 = m123 525 1050) ∧
  (halfCount131 3 4 = 57) ∧
  (e148 3 4 2 = 225) ∧
  (loss148 3 4 2 = 167) ∧
  (4 * legCount144 525 = e148 3 4 2 + loss148 3 4 2) ∧
  (e148 3 4 1 = e148 3 4 0 +
    chainMassN147 3 (4 + twoPow148 0) 1 525 (twoPow148 0))

theorem Z573_holds : Z573_NewWitness := by
  unfold Z573_NewWitness
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round148_thm1 : Frontier148 := frontier148_compiles

theorem round148_thm2 : Z570_InterfaceUnification := Z570_holds

theorem round148_thm3 : Z571_AmplificationMachine := Z571_holds

theorem round148_thm4 : Z572_InterfaceCertificates := Z572_holds

theorem round148_thm5 : Z573_NewWitness := Z573_holds

theorem round148_thm6 :
    chain147_real.length = 147 /\ forward147.length = 19 /\
    chain148_real.length = 148 /\ forward148.length = 19 /\
    claims148.length = 186 /\ provedCount148 status148 = 135 /\
    frontierSize148 status148 = 51 /\ closureNum148 status148 = 72 /\
    history148.length = 143 /\
    provedCount148 status148 + frontierSize148 status148 = claims148.length := by
  exact ⟨chain147_real_length, forward147_length,
         chain148_real_length, forward148_length, by decide,
         progress148_proved, progress148_frontier, progress148_closure,
         progress148_history, progress148_partition⟩

theorem round148_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round148_thm8 :
    closureNum147 status147 = closureNum148 status148 ∧
    frontierSize147 status147 = frontierSize148 status148 := by
  exact ⟨progress148_chi_flat, progress148_flat_frontier⟩

theorem round148_interface : Z570_InterfaceUnification := Z570_holds
theorem round148_amplification : Z571_AmplificationMachine := Z571_holds
theorem round148_certificates : Z572_InterfaceCertificates := Z572_holds
theorem round148_new_witness : Z573_NewWitness := Z573_holds

end GoldbachATG.Rounds.Round148
