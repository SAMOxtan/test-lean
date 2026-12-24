/-
  Round118.lean — Deep Study 118 (Study #118, round file #106).

  NOT a new method name. The round changes the KIND of EVIDENCE: the
  quantitative shapes of theorems ALREADY PROVED in the literature are
  imported as explicit interfaces (CRT residue-class sieve, power-saving
  exceptional-set majorant, plateau scale), and their incompatibility
  with the corpus's engine is PROVED, together with an exact deformation
  of the target into existence of an unbounded plateau scale.

  Sources: >=5 web_search calls (18 targeted queries) plus full-text
  close reading (dr118/fine_reading.md), and the user's local papers.
  All-English dr118/result.md; Chinese (1)-(7) summary; TWO output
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
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round118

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain118_real : List Nat := List.range 118
theorem chain118_real_length : chain118_real.length = 118 := by decide
def forward118 : List Nat := List.range 19
theorem forward118_length : forward118.length = 19 := by decide

/- ---------- Z446-Z449 ---------- -/

def Z446_CRTSieve : Prop :=
  (∀ t, 2 ≤ t → CoreAttack112.primeB (3 * t) = false) ∧
  (∀ m, piCount117 (6 * m) ≤ 2 * m + 1) ∧
  (∀ k, 3 * piCount117 k ≤ k + 15) ∧
  (∀ N, 6 * diagSum116 N ≤ N + 34) ∧
  (∀ N, 5 * N ≤ 6 * (N + 1 - diagSum116 N) + 40)

theorem Z446_holds : Z446_CRTSieve := by
  exact ⟨primeB_mul3_false118, piCount117_six_le118, piCount117_third118,
         diagSum_sixth118, sharpening_ceiling118⟩

def Z447_ThreeWayIncompatibility : Prop :=
  (∀ (f err : Nat -> Nat) (a : Nat), ExcRate115 f → ExcUpper118 err →
     Mono118 err → EventuallySublinear118 err → DensityReq117 f a → False) ∧
  (∀ k, 3 * piCount117 k ≤ k + 15)

theorem Z447_holds : Z447_ThreeWayIncompatibility := by
  exact ⟨by
    intro f err a hr hu hm hsl hs
    exact three_way_incompatibility118 f err a hr hu hm hsl hs,
    piCount117_third118⟩

def Z448_PlateauDeformation : Prop :=
  ((∃ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g ∧ Plateau118 g N0) ↔ Result2) ∧
  (∀ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g → Plateau118 g N0 → StableExc115) ∧
  (Result2 → ∃ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g ∧ Plateau118 g N0) ∧
  (excCount115 32 = excCount115 4 ∧ excCount115 4 = 1 ∧
   piCount117 12 = 5 ∧ diagSum116 32 = 6)

theorem Z448_holds : Z448_PlateauDeformation := by
  exact ⟨plateau_iff_result2_118, plateau_stable118, result2_plateau118,
         plateau_head_certificate118⟩

def Z449_Frontier : Prop :=
  Frontier118 ∧
  (Result2 ↔ StableExc115) ∧
  probe118 = [3, 5, 10, 6, 1, 7, 6, 7] ∧
  closureNum118 status118 = 67

theorem Z449_holds : Z449_Frontier := by
  exact ⟨frontier118_compiles, result2_iff_stable_exc115,
         probe118_value, progress118_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round118_thm1 :
    (∀ t, 2 ≤ t → CoreAttack112.primeB (3 * t) = false) ∧
    (∀ m, piCount117 (6 * m) ≤ 2 * m + 1) := by
  exact ⟨primeB_mul3_false118, piCount117_six_le118⟩

theorem round118_thm2 :
    (∀ k, 3 * piCount117 k ≤ k + 15) ∧
    (∀ N, 6 * diagSum116 N ≤ N + 34) ∧
    (∀ N, 5 * N ≤ 6 * (N + 1 - diagSum116 N) + 40) := by
  exact ⟨piCount117_third118, diagSum_sixth118, sharpening_ceiling118⟩

theorem round118_thm3 :
    (∀ (f err : Nat -> Nat) (a : Nat), ExcRate115 f → ExcUpper118 err →
       Mono118 err → EventuallySublinear118 err → DensityReq117 f a → False) := by
  intro f err a hr hu hm hsl hs
  exact three_way_incompatibility118 f err a hr hu hm hsl hs

theorem round118_thm4 :
    ((∃ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g ∧ Plateau118 g N0) ↔ Result2) ∧
    (∀ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g → Plateau118 g N0 → StableExc115) := by
  exact ⟨plateau_iff_result2_118, plateau_stable118⟩

theorem round118_thm5 : Frontier118 := frontier118_compiles

theorem round118_thm6 : Z446_CRTSieve ∧ Z447_ThreeWayIncompatibility ∧
    Z448_PlateauDeformation ∧ Z449_Frontier := by
  exact ⟨Z446_holds, Z447_holds, Z448_holds, Z449_holds⟩

theorem round118_thm7 :
    chain118_real.length = 118 /\ forward118.length = 19 /\
    claims118.length = 156 /\ provedCount118 status118 = 105 /\
    frontierSize118 status118 = 51 /\ closureNum118 status118 = 67 /\
    history118.length = 113 /\
    provedCount118 status118 + frontierSize118 status118 = claims118.length := by
  exact ⟨chain118_real_length, forward118_length, by decide,
         progress118_proved, progress118_frontier, progress118_closure,
         progress118_history, progress118_partition⟩

theorem round118_thm8 :
    (Result2 ↔ StableExc115) ∧
    (∀ N, diagSum116 N = piCount117 (N / 2 + 1)) ∧
    (∀ a, ¬ DensityReq117 euclidBound117 a) ∧
    probe118 = [3, 5, 10, 6, 1, 7, 6, 7] := by
  exact ⟨result2_iff_stable_exc115, diagSum_eq_pi117,
         euclid_rate_cannot_certify117, probe118_value⟩

/- ---------- Explicit mirrors ---------- -/
theorem round118_crt_sieve : Z446_CRTSieve := Z446_holds
theorem round118_incompatibility : Z447_ThreeWayIncompatibility := Z447_holds
theorem round118_plateau : Z448_PlateauDeformation := Z448_holds
theorem round118_frontier_compiles : Frontier118 := frontier118_compiles
theorem round118_Z446 : Z446_CRTSieve := Z446_holds
theorem round118_Z447 : Z447_ThreeWayIncompatibility := Z447_holds
theorem round118_Z448 : Z448_PlateauDeformation := Z448_holds
theorem round118_Z449 : Z449_Frontier := Z449_holds

end GoldbachATG.Rounds.Round118
