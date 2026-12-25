/-
  Round149.lean — Deep Study 149 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records the THIRD-branch unification (115-127 Result2 exception/
  certificate ledger with the 148 frontier variable), the exact
  certificate-window conservation law, no-uniform-exception, the
  Kreisel unwinding of Result2 with an explicit rate, and the new
  witness (z=2,k=5,H=90,P=180). chi FLAT at 72
  (100*136/187 = 72 Nat division); reported FLAT.
-/
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.Result2Unwinding149
import GoldbachATG.RankContraction131
import GoldbachATG.ReflectionDuality130
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.KAxisStructure140
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round148

namespace GoldbachATG.Rounds.Round149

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round148

set_option maxRecDepth 100000

def chain149_real : List Nat := List.range 149
theorem chain149_real_length : chain149_real.length = 149 := by decide
def forward149 : List Nat := List.range 19
theorem forward149_length : forward149.length = 19 := by decide

/- ---------- Z574-Z577 ---------- -/

def Z574_ThirdBranchUnification : Prop :=
  (∀ z, 1 ≤ oddProd123 z) ∧
  (∀ z, 1 ≤ z → 3 ≤ oddProd123 z) ∧
  (∀ z k, (crtPoint123 z k) % 2 = 0) ∧
  (∀ z k, 2 ≤ z → 6 ≤ crtPoint123 z k) ∧
  (∀ z k, k + 1 ≤ crtPoint123 z k) ∧
  (∀ z k, 2 ≤ z →
    (certEvenStep119 (crtPoint123 z k) = 1 ↔ 0 < halfCount131 z k)) ∧
  (∀ z k, 2 ≤ z →
    (excStep115 (crtPoint123 z k) = 1 ↔ halfCount131 z k = 0))

theorem Z574_holds : Z574_ThirdBranchUnification := by
  exact ⟨oddProd_ge_one149, oddProd_ge_three149, crtPoint_mod_two149,
         crtPoint_ge_six149, crtPoint_ge_succ149,
         crtPoint_certEvenStep_iff_halfCount149,
         crtPoint_excStep_iff_halfCount_zero149⟩

def Z575_WindowConservationAndNoUniformException : Prop :=
  (∀ z k d, 2 ≤ z → certWinD149 z k d + excWinD149 z k d = d) ∧
  (∀ z k t d, 2 ≤ z → hitWinD149 z k t d ≤ certWinD149 z k d) ∧
  (∀ z k t d,
    0 < chainMassN147 z k 1 t d ↔ 0 < hitWinD149 z k t d) ∧
  (∀ z k, 2 ≤ z → 0 < halfCount131 z k → ∀ A, 0 < certWin149 z k A) ∧
  (∀ z k, 2 ≤ z → 0 < halfCount131 z k →
    ∀ A, excWinD149 z k (twoPow148 A) < twoPow148 A)

theorem Z575_holds : Z575_WindowConservationAndNoUniformException := by
  refine ⟨certWinD_add_excWinD149, hitWinD_le_certWinD149,
          chainMassN_pos_iff_hitWinD149, ?_, ?_⟩
  · intro z k hz h A
    exact no_uniform_exception149 z k hz h A
  · intro z k hz h A
    exact exception_deficit149 z k hz h A

def Z576_Result2Unwinding : Prop :=
  (∀ z, 2 ≤ z → Result2 → ∃ K, ∀ k, K ≤ k → 0 < halfCount131 z k) ∧
  (∀ z, 2 ≤ z → Result2 →
    ∃ K, ∀ k, K ≤ k → ∀ A, 0 < certWin149 z k A) ∧
  Frontier149 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z576_holds : Z576_Result2Unwinding := by
  exact ⟨result2_eventual_halfCount149, result2_certified_precision149,
         frontier149_compiles, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

def Z577_NewWitnessCertificates : Prop :=
  (crtPoint123 2 5 = 180) ∧ (oddProd123 2 * (5 + 1) = 90) ∧
  (halfCount131 2 5 = 14) ∧ (m123 180 180 = 28) ∧
  (CoreAttack112.rC 180 = 28) ∧ (certEvenStep119 180 = 1) ∧
  (excStep115 180 = 0) ∧ (certWin149 2 5 0 = 1) ∧
  (certWin149 2 5 1 = 2) ∧ (certWin149 2 5 2 = 4) ∧
  (excWinD149 2 5 4 = 0) ∧ (hitWinD149 2 5 90 4 = 4) ∧
  (e148 2 5 2 = 58) ∧ (loss148 2 5 2 = 34) ∧
  (legCount144 90 = 23) ∧ (twoPow148 2 = 4) ∧
  (probe149 = [14, 1, 0, 1, 2, 4, 0, 4, 58, 34, 4]) ∧
  (4 * legCount144 90 = e148 2 5 2 + loss148 2 5 2)

theorem Z577_holds : Z577_NewWitnessCertificates := by
  unfold Z577_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round149_thm1 : Frontier149 := frontier149_compiles

theorem round149_thm2 : Z574_ThirdBranchUnification := Z574_holds

theorem round149_thm3 : Z575_WindowConservationAndNoUniformException := Z575_holds

theorem round149_thm4 : Z576_Result2Unwinding := Z576_holds

theorem round149_thm5 : Z577_NewWitnessCertificates := Z577_holds

theorem round149_thm6 :
    chain148_real.length = 148 /\ forward148.length = 19 /\
    chain149_real.length = 149 /\ forward149.length = 19 /\
    claims149.length = 187 /\ provedCount149 status149 = 136 /\
    frontierSize149 status149 = 51 /\ closureNum149 status149 = 72 /\
    history149.length = 144 /\
    provedCount149 status149 + frontierSize149 status149 = claims149.length := by
  exact ⟨chain148_real_length, forward148_length,
         chain149_real_length, forward149_length, by decide,
         progress149_proved, progress149_frontier, progress149_closure,
         progress149_history, progress149_partition⟩

theorem round149_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round149_thm8 :
    closureNum148 status148 = closureNum149 status149 ∧
    frontierSize148 status148 = frontierSize149 status149 := by
  exact ⟨progress149_chi_flat, progress149_flat_frontier⟩

theorem round149_unification : Z574_ThirdBranchUnification := Z574_holds
theorem round149_conservation : Z575_WindowConservationAndNoUniformException := Z575_holds
theorem round149_unwinding : Z576_Result2Unwinding := Z576_holds
theorem round149_certificates : Z577_NewWitnessCertificates := Z577_holds

end GoldbachATG.Rounds.Round149
