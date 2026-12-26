/-
  Round152.lean — Deep Study 152 ledger and kernel certificates.

  NO new method name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET. Records the exact cross-layer index
  bridge (z-axis = k-axis sampling), strictly downward inheritance,
  the finite-period covering gap, the fixed-length Herbrand window,
  and the three-axis direction diagram with explicit rates.
  chi FLAT at 73 (100*139/190 = 73 Nat division); reported FLAT.
-/
import GoldbachATG.ModulusAxis152
import GoldbachATG.NoCounterexample151
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round151

namespace GoldbachATG.Rounds.Round152

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.ExcursionInjection144
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.NoCounterexample151
open GoldbachATG.ModulusAxis152
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round151

set_option maxRecDepth 100000

def chain152_real : List Nat := List.range 152
theorem chain152_real_length : chain152_real.length = 152 := by decide
def forward152 : List Nat := List.range 19
theorem forward152_length : forward152.length = 19 := by decide

/- ---------- Z586-Z589 ---------- -/

def Z586_CrossLayerBridge : Prop :=
  (∀ z k, crtPoint123 (z + 1) k = crtPoint123 z (sampledIndex152 z k)) ∧
  (∀ z k, halfCount131 (z + 1) k = halfCount131 z (sampledIndex152 z k)) ∧
  (∀ z k, oddProd123 (z + 1) * (k + 1) =
    oddProd123 z * (sampledIndex152 z k + 1)) ∧
  (∀ z, oddProd123 (z + 1) = oddProd123 z * modulusStep152 z) ∧
  (∀ z, oddProd123 z ∣ oddProd123 (z + 1)) ∧
  (∀ z m, oddProd123 z ∣ oddProd123 (z + m)) ∧
  (∀ z k, oddProd123 z ∣ crtPoint123 z k) ∧
  (∀ z k, sampledIndex152 z (k + 1) =
    sampledIndex152 z k + modulusStep152 z) ∧
  (∀ z k, sampledIndex152 z k + 1 = modulusStep152 z * (k + 1))

theorem Z586_holds : Z586_CrossLayerBridge := by
  exact ⟨crtPoint_cross_layer152, halfCount_cross_layer152,
         H_cross_layer152, oddProd_succ_factor152,
         oddProd_dvd_succ152, oddProd_dvd_ladder152,
         crtPoint_dvd_oddProd152, sampledIndex_step152,
         sampledIndex_succ152⟩

def Z587_DownwardInheritanceAndCoveringGap : Prop :=
  (∀ z k, 0 < halfCount131 (z + 1) k →
    0 < halfCount131 z (sampledIndex152 z k)) ∧
  (∀ z k, (0 < halfCount131 (z + 1) k ↔
    0 < halfCount131 z (sampledIndex152 z k))) ∧
  (∀ z k j, sampledIndex152 z j = k →
    k + 1 = modulusStep152 z * (j + 1)) ∧
  (∀ z, 1 ≤ z → ∀ k, crtPoint123 z k % oddProd123 (z + 1) ≠ 1) ∧
  (∀ z, 1 ≤ z → ∃ r, r < oddProd123 (z + 1) ∧
    (∀ k, crtPoint123 z k % oddProd123 (z + 1) ≠ r)) ∧
  (∀ z, 1 ≤ z → 3 ≤ oddProd123 z) ∧
  (∀ z, 3 ≤ modulusStep152 z)

theorem Z587_holds : Z587_DownwardInheritanceAndCoveringGap := by
  exact ⟨downward_inheritance152, downward_inheritance_iff152,
         sampledIndex_multiples152, covering_gap152,
         covering_gap_witness152, oddProd_ge_three152,
         modulusStep_ge_three152⟩

def Z588_HerbrandWindowAndThreeAxes : Prop :=
  (∀ z K, 2 ≤ z → certWinD149 z K (modulusStep152 z) +
    excWinD149 z K (modulusStep152 z) = modulusStep152 z) ∧
  (∀ z K, 2 ≤ z →
    ((0 < certWinD149 z K (modulusStep152 z)) ↔
      ∃ j, j < modulusStep152 z ∧ 0 < halfCount131 z (K + j))) ∧
  (∀ z k, 2 ≤ z → 0 < halfCount131 (z + 1) k →
    0 < certWinD149 z (sampledIndex152 z k) (modulusStep152 z)) ∧
  (∀ z k A, 2 ≤ z → 0 < halfCount131 (z + 1) k →
    (0 < halfCount131 z (sampledIndex152 z k) ∧
     0 < certWin149 z (sampledIndex152 z k) A ∧
     0 < e148 z (sampledIndex152 z k) A ∧
     loss148 z (sampledIndex152 z k) A <
       twoPow148 A * legCount144
         (oddProd123 z * (sampledIndex152 z k + 1)) ∧
     0 < certWinD149 z (sampledIndex152 z k) (modulusStep152 z))) ∧
  (∀ z k, 2 ≤ z → 0 < halfCount131 z k →
    ∀ A, 0 < e148 z k A ∧ 0 < certWin149 z k A ∧
      loss148 z k A <
        twoPow148 A * legCount144 (oddProd123 z * (k + 1))) ∧
  Frontier152 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z588_holds : Z588_HerbrandWindowAndThreeAxes := by
  exact ⟨finite_herbrand152, herbrand_bounded_exist152,
         sampled_layer_certWin152, three_axis_direction152,
         low_layer_all_precisions152, frontier152_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

def Z589_NewWitnessCertificates : Prop :=
  (oddProd123 2 = 15) ∧ (oddProd123 3 = 105) ∧
  (modulusStep152 2 = 7) ∧ (sampledIndex152 2 0 = 6) ∧
  (crtPoint123 3 0 = 210) ∧ (crtPoint123 2 6 = 210) ∧
  (halfCount131 3 0 = 19) ∧ (halfCount131 2 6 = 19) ∧
  (oddProd123 3 * (0 + 1) = 105) ∧
  (oddProd123 2 * (6 + 1) = 105) ∧
  (certEvenStep119 210 = 1) ∧ (excStep115 210 = 0) ∧
  (CoreAttack112.rC 210 = 38) ∧ (m123 210 210 = 38) ∧
  (certWinD149 2 0 7 = 7) ∧ (excWinD149 2 0 7 = 0) ∧
  (certWinD149 2 0 7 + excWinD149 2 0 7 = 7) ∧
  (legCount144 105 = 26) ∧
  (crtPoint123 3 1 = 420) ∧ (crtPoint123 2 13 = 420) ∧
  (halfCount131 3 1 = 30) ∧ (halfCount131 2 13 = 30) ∧
  (probe152 = [15, 105, 7, 6, 210, 210, 19, 19, 1, 0, 7, 0, 26]) ∧
  (crtPoint123 3 0 % oddProd123 3 ≠ 1)

theorem Z589_holds : Z589_NewWitnessCertificates := by
  unfold Z589_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round152_thm1 : Frontier152 := frontier152_compiles

theorem round152_thm2 : Z586_CrossLayerBridge := Z586_holds

theorem round152_thm3 : Z587_DownwardInheritanceAndCoveringGap := Z587_holds

theorem round152_thm4 : Z588_HerbrandWindowAndThreeAxes := Z588_holds

theorem round152_thm5 : Z589_NewWitnessCertificates := Z589_holds

theorem round152_thm6 :
    chain151_real.length = 151 /\ forward151.length = 19 /\
    chain152_real.length = 152 /\ forward152.length = 19 /\
    claims152.length = 190 /\ provedCount152 status152 = 139 /\
    frontierSize152 status152 = 51 /\ closureNum152 status152 = 73 /\
    history152.length = 147 /\
    provedCount152 status152 + frontierSize152 status152 = claims152.length := by
  exact ⟨chain151_real_length, forward151_length,
         chain152_real_length, forward152_length, by decide,
         progress152_proved, progress152_frontier, progress152_closure,
         progress152_history, progress152_partition⟩

theorem round152_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round152_thm8 :
    closureNum151 status151 = closureNum152 status152 ∧
    frontierSize151 status151 = frontierSize152 status152 := by
  exact ⟨progress152_chi_flat, progress152_flat_frontier⟩

theorem round152_bridge : Z586_CrossLayerBridge := Z586_holds
theorem round152_inheritance : Z587_DownwardInheritanceAndCoveringGap := Z587_holds
theorem round152_herbrand : Z588_HerbrandWindowAndThreeAxes := Z588_holds
theorem round152_certificates : Z589_NewWitnessCertificates := Z589_holds

end GoldbachATG.Rounds.Round152
