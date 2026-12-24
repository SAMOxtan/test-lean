/-
  Round120.lean — Deep Study 120 (Study #120, round file #108).

  NO new method name, NO new interface, NO new Iff deformation. The
  round proves sharper UNCONDITIONAL inequalities on the TRUE counter
  `rC` and a quantitative theorem on WHY the elementary/CRT direction
  cannot deliver the plateau (the analytic input is necessary).

  Sources: user's local ATG papers and the green corpus
  (dr120/fine_reading.md); 118/119 licences retained. All-English
  dr120/result.md; Chinese (1)-(7) summary; TWO output products.
  No new axioms, no Classical.choice, no sorry, no Mathlib.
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
import GoldbachATG.ShiftCertificate120
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round120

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain120_real : List Nat := List.range 120
theorem chain120_real_length : chain120_real.length = 120 := by decide
def forward120 : List Nat := List.range 19
theorem forward120_length : forward120.length = 19 := by decide

/- ---------- Z454-Z457 ---------- -/

def Z454_ShiftedPrime : Prop :=
  (CoreAttack112.primeB 3 = true) ∧
  (∀ N, shiftAt120 N ≤ certEvenStep119 N) ∧
  (∀ N, shiftCount120 N ≤ certEvenCount119 N) ∧
  (∀ q, q ≠ 2 → step117 q ≤ shiftAt120 (q + 3)) ∧
  (∀ K, piCount117 (K + 1) ≤ shiftCount120 (K + 3) + 1) ∧
  (∀ K, piCount117 (K + 1) ≤ certEvenCount119 (K + 3) + 1)

theorem Z454_holds : Z454_ShiftedPrime := by
  exact ⟨primeB_three120, shiftAt_le_certEven120,
         shiftCount_le_certEvenCount120, shiftAt_of_step120,
         pi_le_shiftCount120, pi_le_certEvenCount120⟩

def Z455_RateAtEveryScale : Prop :=
  (∀ k, k + 1 ≤ certEvenCount119 (euclidBound117 k + 3) + 1) ∧
  (∀ X, evenCount119 X = X / 2 + 1) ∧
  (shiftCount120 64 = 17 ∧ shiftAt120 6 = 1 ∧ shiftAt120 8 = 1 ∧
   shiftAt120 10 = 1 ∧ piCount117 62 = 18 ∧
   certEvenCount119 64 = 31 ∧ evenCount119 64 = 33 ∧
   excCount115 64 = 1 ∧ gapCount119 64 = 2) ∧
  probe120 = [1, 1, 1, 17, 18, 31, 33, 1, 2, 7, 4]

theorem Z455_holds : Z455_RateAtEveryScale := by
  refine ⟨certificate_rate_half_scale120, evenCount_eq_div120, ?_, probe120_value⟩
  exact ⟨head_certificate120.1, head_certificate120.2.1,
         head_certificate120.2.2.1, head_certificate120.2.2.2.1,
         head_certificate120.2.2.2.2.1, head_certificate120.2.2.2.2.2.1,
         head_certificate120.2.2.2.2.2.2.1,
         head_certificate120.2.2.2.2.2.2.2.1,
         head_certificate120.2.2.2.2.2.2.2.2⟩

def Z456_ExceptionBound : Prop :=
  (∀ X, 3 ≤ X → excCount115 X ≤ evenCount119 X - piCount117 (X - 2)) ∧
  (evenCount119 64 - piCount117 62 + 1 < 64 + 1 - diagSum116 64) ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (∀ N, certEvenCount119 N + excCount115 N + 1 = evenCount119 N)

theorem Z456_holds : Z456_ExceptionBound := by
  exact ⟨excCount_pi_bound120, strictly_stronger_than_116_120.1,
         gap_eq_exc119, certEvenCount_excCount_eq119⟩

def Z457_AnalyticNecessity : Prop :=
  (∀ X, 20 ≤ X → X ≤ 6 * (evenCount119 X - piCount117 (X - 2)) + 20) ∧
  (∀ C, ¬ (∀ X, 20 ≤ X → evenCount119 X - piCount117 (X - 2) ≤ C)) ∧
  (∀ C, (∀ X, 20 ≤ X → evenCount119 X - piCount117 (X - 2) ≤ C) →
        6 * C + 20 ≥ 6 * C + 21) ∧
  Frontier120 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  closureNum120 status120 = 67

theorem Z457_holds : Z457_AnalyticNecessity := by
  exact ⟨sieve_ceiling120, no_constant_gap_from_sieve_false120,
         no_constant_gap_from_sieve120, frontier120_compiles,
         result2_iff_certFull119, progress120_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round120_thm1 :
    (CoreAttack112.primeB 3 = true) ∧
    (∀ N, shiftAt120 N ≤ certEvenStep119 N) ∧
    (∀ q, q ≠ 2 → step117 q ≤ shiftAt120 (q + 3)) := by
  exact ⟨primeB_three120, shiftAt_le_certEven120, shiftAt_of_step120⟩

theorem round120_thm2 :
    (∀ N, shiftCount120 N ≤ certEvenCount119 N) ∧
    (∀ K, piCount117 (K + 1) ≤ shiftCount120 (K + 3) + 1) ∧
    (∀ K, piCount117 (K + 1) ≤ certEvenCount119 (K + 3) + 1) ∧
    (∀ k, k + 1 ≤ certEvenCount119 (euclidBound117 k + 3) + 1) := by
  exact ⟨shiftCount_le_certEvenCount120, pi_le_shiftCount120,
         pi_le_certEvenCount120, certificate_rate_half_scale120⟩

theorem round120_thm3 :
    (∀ X, evenCount119 X = X / 2 + 1) ∧
    (∀ X, 3 ≤ X → excCount115 X ≤ evenCount119 X - piCount117 (X - 2)) ∧
    (evenCount119 64 - piCount117 62 + 1 < 64 + 1 - diagSum116 64) := by
  exact ⟨evenCount_eq_div120, excCount_pi_bound120,
         strictly_stronger_than_116_120.1⟩

theorem round120_thm4 :
    (∀ X, 20 ≤ X → X ≤ 6 * (evenCount119 X - piCount117 (X - 2)) + 20) ∧
    (∀ C, ¬ (∀ X, 20 ≤ X → evenCount119 X - piCount117 (X - 2) ≤ C)) := by
  exact ⟨sieve_ceiling120, no_constant_gap_from_sieve_false120⟩

theorem round120_thm5 : Frontier120 := frontier120_compiles

theorem round120_thm6 : Z454_ShiftedPrime ∧ Z455_RateAtEveryScale ∧
    Z456_ExceptionBound ∧ Z457_AnalyticNecessity := by
  exact ⟨Z454_holds, Z455_holds, Z456_holds, Z457_holds⟩

theorem round120_thm7 :
    chain120_real.length = 120 /\ forward120.length = 19 /\
    claims120.length = 158 /\ provedCount120 status120 = 107 /\
    frontierSize120 status120 = 51 /\ closureNum120 status120 = 67 /\
    history120.length = 115 /\
    provedCount120 status120 + frontierSize120 status120 = claims120.length := by
  exact ⟨chain120_real_length, forward120_length, by decide,
         progress120_proved, progress120_frontier, progress120_closure,
         progress120_history, progress120_partition⟩

theorem round120_thm8 :
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (∀ a, ¬ DensityReq117 euclidBound117 a) ∧
    probe120 = [1, 1, 1, 17, 18, 31, 33, 1, 2, 7, 4] := by
  exact ⟨result2_iff_certFull119, gap_eq_exc119,
         euclid_rate_cannot_certify117, probe120_value⟩

/- ---------- Explicit mirrors ---------- -/
theorem round120_shifted : Z454_ShiftedPrime := Z454_holds
theorem round120_rate : Z455_RateAtEveryScale := Z455_holds
theorem round120_bound : Z456_ExceptionBound := Z456_holds
theorem round120_necessity : Z457_AnalyticNecessity := Z457_holds
theorem round120_frontier_compiles : Frontier120 := frontier120_compiles
theorem round120_Z454 : Z454_ShiftedPrime := Z454_holds
theorem round120_Z455 : Z455_RateAtEveryScale := Z455_holds
theorem round120_Z456 : Z456_ExceptionBound := Z456_holds
theorem round120_Z457 : Z457_AnalyticNecessity := Z457_holds

end GoldbachATG.Rounds.Round120
