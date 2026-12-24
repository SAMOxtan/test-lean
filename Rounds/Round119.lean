/-
  Round119.lean — Deep Study 119 (Study #119, round file #107).

  NO new method name, NO new interface. The round moves onto the TRUE
  object `rC`: an exact conservation law, an effective infinite
  certificate family, and three exact Iff deformations of the target
  in certificate / gap / growth form.

  Sources: user's local ATG papers and the green corpus
  (dr119/fine_reading.md); 118's close-reading licences retained.
  All-English dr119/result.md; Chinese (1)-(7) summary; TWO output
  products. No new axioms, no Classical.choice, no sorry, no Mathlib.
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
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round119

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain119_real : List Nat := List.range 119
theorem chain119_real_length : chain119_real.length = 119 := by decide
def forward119 : List Nat := List.range 19
theorem forward119_length : forward119.length = 19 := by decide

/- ---------- Z450-Z453 ---------- -/

def Z450_ConservationLaw : Prop :=
  (∀ N, certEvenStep119 N + excStep115 N = evenStep119 N ∨ N < 2) ∧
  (∀ N, certEvenCount119 N + excCount115 N + 1 = evenCount119 N) ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (∀ N k, gapCount119 N ≤ gapCount119 (N + k)) ∧
  (∀ N, diagSum116 N ≤ certEvenCount119 N)

theorem Z450_holds : Z450_ConservationLaw := by
  refine ⟨?_, certEvenCount_excCount_eq119, gap_eq_exc119,
          gapCount119_mono119, diagSum_le_certEvenCount119⟩
  intro N
  by_cases hN : 2 ≤ N
  · left
    exact certEvenStep_excStep119 N hN
  · right
    omega

def Z451_EffectiveFamily : Prop :=
  (∀ k, k + 1 ≤ certEvenCount119 (2 * euclidBound117 k)) ∧
  (∀ k, 6 * diagSum116 (2 * euclidBound117 k) ≤ 2 * euclidBound117 k + 34) ∧
  (certEvenCount119 64 = 31 ∧ excCount115 64 = 1 ∧
   evenCount119 64 = 33 ∧ gapCount119 64 = 2 ∧
   diagSum116 64 = 11 ∧ certEvenCount119 14 = 6)

theorem Z451_holds : Z451_EffectiveFamily := by
  exact ⟨euclid_certificate_family119, certificate_density_ceiling119,
         head_certificate119.1, head_certificate119.2.1,
         head_certificate119.2.2.1, head_certificate119.2.2.2.1,
         head_certificate119.2.2.2.2.1,
         head_certificate119.2.2.2.2.2.1⟩

def Z452_CertificateDeformation : Prop :=
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertGrowth119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  (∀ N0, 2 ≤ N0 → (CertFull119 N0 ↔ CertGrowth119 N0)) ∧
  (∀ N0, 2 ≤ N0 → CertFull119 N0 → StableExc115) ∧
  (StableExc115 → ∃ N0, 2 ≤ N0 ∧ CertFull119 N0)

theorem Z452_holds : Z452_CertificateDeformation := by
  exact ⟨result2_iff_certFull119, result2_iff_certified_growth119,
         result2_iff_gap_plateau119, certFull_iff_growth119,
         certFull_stable119, stable_certFull119⟩

def Z453_Frontier : Prop :=
  Frontier119 ∧
  (Result2 ↔ StableExc115) ∧
  ((∃ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g ∧ Plateau118 g N0) ↔ Result2) ∧
  probe119 = [0, 0, 3, 31, 1, 33, 2, 11, 6, 7] ∧
  closureNum119 status119 = 67

theorem Z453_holds : Z453_Frontier := by
  exact ⟨frontier119_compiles, result2_iff_stable_exc115,
         plateau_iff_result2_118, probe119_value, progress119_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round119_thm1 :
    (∀ N, certEvenCount119 N + excCount115 N + 1 = evenCount119 N) ∧
    (∀ N, gapCount119 N = excCount115 N + 1) := by
  exact ⟨certEvenCount_excCount_eq119, gap_eq_exc119⟩

theorem round119_thm2 :
    (∀ N, certEvenStep119 N ≤ certStep119 N) ∧
    (∀ N, diag113 N ≤ certEvenStep119 N) ∧
    (∀ N, diagSum116 N ≤ certEvenCount119 N) := by
  exact ⟨certEven_le_cert119, diag_le_cert119, diagSum_le_certEvenCount119⟩

theorem round119_thm3 :
    (∀ k, k + 1 ≤ certEvenCount119 (2 * euclidBound117 k)) ∧
    (∀ k, 6 * diagSum116 (2 * euclidBound117 k) ≤ 2 * euclidBound117 k + 34) := by
  exact ⟨euclid_certificate_family119, certificate_density_ceiling119⟩

theorem round119_thm4 :
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertGrowth119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨result2_iff_certFull119, result2_iff_certified_growth119,
         result2_iff_gap_plateau119⟩

theorem round119_thm5 : Frontier119 := frontier119_compiles

theorem round119_thm6 : Z450_ConservationLaw ∧ Z451_EffectiveFamily ∧
    Z452_CertificateDeformation ∧ Z453_Frontier := by
  exact ⟨Z450_holds, Z451_holds, Z452_holds, Z453_holds⟩

theorem round119_thm7 :
    chain119_real.length = 119 /\ forward119.length = 19 /\
    claims119.length = 157 /\ provedCount119 status119 = 106 /\
    frontierSize119 status119 = 51 /\ closureNum119 status119 = 67 /\
    history119.length = 114 /\
    provedCount119 status119 + frontierSize119 status119 = claims119.length := by
  exact ⟨chain119_real_length, forward119_length, by decide,
         progress119_proved, progress119_frontier, progress119_closure,
         progress119_history, progress119_partition⟩

theorem round119_thm8 :
    (Result2 ↔ StableExc115) ∧
    (∀ N, certEvenCount119 N + excCount115 N + 1 = evenCount119 N) ∧
    (∀ a, ¬ DensityReq117 euclidBound117 a) ∧
    probe119 = [0, 0, 3, 31, 1, 33, 2, 11, 6, 7] := by
  exact ⟨result2_iff_stable_exc115, certEvenCount_excCount_eq119,
         euclid_rate_cannot_certify117, probe119_value⟩

/- ---------- Explicit mirrors ---------- -/
theorem round119_conservation : Z450_ConservationLaw := Z450_holds
theorem round119_family : Z451_EffectiveFamily := Z451_holds
theorem round119_deformation : Z452_CertificateDeformation := Z452_holds
theorem round119_frontier_compiles : Frontier119 := frontier119_compiles
theorem round119_Z450 : Z450_ConservationLaw := Z450_holds
theorem round119_Z451 : Z451_EffectiveFamily := Z451_holds
theorem round119_Z452 : Z452_CertificateDeformation := Z452_holds
theorem round119_Z453 : Z453_Frontier := Z453_holds

end GoldbachATG.Rounds.Round119
