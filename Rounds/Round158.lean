/-
  Round158.lean — Deep Study 158 ledger and kernel certificates.

  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family, NO new bound
  ON THE TARGET. Records the FINITE COMBINATORIAL LOWER-BOUND
  FUNCTION (Alon-Furedi / Ball-Serra / Bishnoi et al.'s m(a;N)),
  the exact Cor-1 value 2^(n-m), the Chevalley-Warning / Sperner
  DIVISIBILITY DICHOTOMY (a global counting invariant plus a small
  budget forces existence), the explicit finite COUNTERMODEL showing
  conservation + CRT tiling + additivity are insufficient, and the
  exact bridge theorem. chi FLAT at 73 (100*145/196 = 73 Nat
  division); reported FLAT.
-/
import GoldbachATG.ExistenceInvariant158
import GoldbachATG.UniversalGauge157
import GoldbachATG.GaugeConservation156
import GoldbachATG.ResidueDecomposition155
import GoldbachATG.TwoAxisExchange154
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.NoCounterexample151
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round157

namespace GoldbachATG.Rounds.Round158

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
open GoldbachATG.Renormalization153
open GoldbachATG.TwoAxisExchange154
open GoldbachATG.ResidueDecomposition155
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round157

set_option maxRecDepth 100000

def chain158_real : List Nat := List.range 158
theorem chain158_real_length : chain158_real.length = 158 := by decide
def forward158 : List Nat := List.range 19
theorem forward158_length : forward158.length = 19 := by decide

/- ---------- Z610-Z613 ---------- -/

def Z610_FiniteLowerBoundFunction : Prop :=
  (∀ a2 N b, afFold2_158 a2 N b ≤ b * a2) ∧
  (∀ a2 N b, 2 ≤ N → 1 ≤ a2 → 1 ≤ b → N ≤ b + a2 →
    0 < afFold2_158 a2 N b) ∧
  (∀ a1 a2 N, afBound2_158 a1 a2 N ≤ a1 * a2) ∧
  (∀ n m, 0 < cubeLower158 n m) ∧
  (∀ n, cubeLower158 n 0 = twoPow148 n) ∧
  (∀ n m, cubeLower158 (n + 1) (m + 1) = cubeLower158 n m) ∧
  (∀ n m, m ≤ n → cubeLower158 (n + 1) m = 2 * cubeLower158 n m) ∧
  (∀ n m, 1 ≤ cubeLower158 n m)

theorem Z610_holds : Z610_FiniteLowerBoundFunction := by
  exact ⟨afFold2_le_prod158, afFold2_pos158, afBound2_le_prod158,
         cubeLower_pos158, cubeLower_zero158, cubeLower_succ_succ158,
         cubeLower_two_mul158, cubeLower_ge_one158⟩

def Z611_DivisibilityExistenceMachine : Prop :=
  (∀ p S H, 2 ≤ p → p ∣ S → p ∣ H → H ≤ S →
    (S - H = 0) ∨ (p ≤ S - H)) ∧
  (∀ p S H, 2 ≤ p → p ∣ S → p ∣ H → H ≤ S → S - H < p →
    S - H = 0) ∧
  (∀ p S H, 2 ≤ p → p ∣ S → p ∣ H → H ≤ S → p ∣ (S - H)) ∧
  (∀ z k p S, 2 ≤ p → p ∣ S → p ∣ hitWindow150 z k S →
    hitWindow150 z k S ≤ S → missWindow156 z k S < p →
    missWindow156 z k S = 0 ∧ (0 < halfCount131 z k ∨ S = 0)) ∧
  (∀ z, (eventualHalfCount150 z ↔
      ∃ K, ∀ k, K ≤ k → missWindow156 z k 1 = 0) ∧
    (∀ p S H, 2 ≤ p → p ∣ S → p ∣ H → H ≤ S →
      (S - H = 0) ∨ (p ≤ S - H)) ∧
    (∀ R d j, 1 ≤ R → j < R * d →
      ∃ i, i < R ∧ ∃ t, t < d ∧ j = i + R * t)) ∧
  Frontier158 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z611_holds : Z611_DivisibilityExistenceMachine := by
  exact ⟨divisibility_dichotomy158, budget_force_existence158,
         dvd_complement158, invariant_closes_gauge158,
         frontier_and_invariant158, frontier158_compiles, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

def Z612_CountermodelAndConservation : Prop :=
  (∀ a k d, synthHit158 a k d + synthMiss158 a k d = d) ∧
  (∀ a k d e, synthMiss158 a k (d + e) =
    synthMiss158 a k d + synthMiss158 a (k + d) e) ∧
  (∀ k d, synthHit158 (fun _ => false) k d +
    synthMiss158 (fun _ => false) k d = d) ∧
  (0 < afBound2_158 7 3 8) ∧
  (synthHit158 (fun _ => false) 0 (7 * 3) = 0) ∧
  (afBound2_158 7 3 8 = 7) ∧
  (∀ z k d, hitWindow150 z k d + missWindow156 z k d = d ∧
    missWindow156 z k d ≤ d) ∧
  (∀ R d j, 1 ≤ R → j < R * d →
    ∃ i, i < R ∧ ∃ t, t < d ∧ j = i + R * t)

theorem Z612_holds : Z612_CountermodelAndConservation := by
  exact ⟨synth_conservation158, synth_additivity158,
         synth_conservation158 (fun _ => false),
         (by native_decide), (by native_decide), (by native_decide),
         corpus_conservation_no_bound158, tiling156⟩

def Z613_NewWitnessCertificates : Prop :=
  (afBound2_158 2 4 4 = 3) ∧ (afBound2_158 2 2 6 = 0) ∧
  (afBound2_158 3 3 4 = 3) ∧ (afBound2_158 7 1 7 = 6) ∧
  (afBound2_158 7 3 8 = 7) ∧ (afBound2_158 7 3 4 = 3) ∧
  (cubeLower158 4 1 = 8) ∧ (cubeLower158 4 0 = 16) ∧
  (cubeLower158 7 3 = 16) ∧ (twoPow148 3 = 8) ∧
  (scaleProd153 2 1 = 7) ∧ (scaleProd153 2 2 = 63) ∧
  (scaleIndex153 2 1 1 = 6) ∧
  (hitWindow150 2 6 7 = 7) ∧ (sparseHitWindow154 2 6 7 1 = 1) ∧
  (fibreSum155 2 6 7 1 7 = 7) ∧
  (certWin149 2 0 1 = 2) ∧ (certWinD149 2 0 9 = 9) ∧
  (halfCount131 2 6 = 19) ∧ (halfCount131 3 0 = 19) ∧
  (afBound2_158 7 3 8 > 0) ∧ (afBound2_158 7 3 8 ≤ 7 * 3) ∧
  (cubeLower158 4 1 = twoPow148 (4 - 1)) ∧
  (probe158 = [3, 3, 6, 7, 8, 16, 8, 63, 7, 2])

theorem Z613_holds : Z613_NewWitnessCertificates := by
  unfold Z613_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round158_thm1 : Frontier158 := frontier158_compiles
theorem round158_thm2 : Z610_FiniteLowerBoundFunction := Z610_holds
theorem round158_thm3 : Z611_DivisibilityExistenceMachine := Z611_holds
theorem round158_thm4 : Z612_CountermodelAndConservation := Z612_holds
theorem round158_thm5 : Z613_NewWitnessCertificates := Z613_holds

theorem round158_thm6 :
    chain157_real.length = 157 /\ forward157.length = 19 /\
    chain158_real.length = 158 /\ forward158.length = 19 /\
    claims158.length = 196 /\ provedCount158 status158 = 145 /\
    frontierSize158 status158 = 51 /\ closureNum158 status158 = 73 /\
    history158.length = 153 /\
    provedCount158 status158 + frontierSize158 status158 = claims158.length := by
  exact ⟨chain157_real_length, forward157_length,
         chain158_real_length, forward158_length, by decide,
         progress158_proved, progress158_frontier, progress158_closure,
         progress158_history, progress158_partition⟩

theorem round158_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round158_thm8 :
    closureNum157 status157 = closureNum158 status158 ∧
    frontierSize157 status157 = frontierSize158 status158 := by
  exact ⟨progress158_chi_flat, progress158_flat_frontier⟩

theorem round158_lower_bound : Z610_FiniteLowerBoundFunction := Z610_holds
theorem round158_invariant : Z611_DivisibilityExistenceMachine := Z611_holds
theorem round158_countermodel : Z612_CountermodelAndConservation := Z612_holds
theorem round158_certificates : Z613_NewWitnessCertificates := Z613_holds

end GoldbachATG.Rounds.Round158
