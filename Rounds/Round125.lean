/-
  Round125.lean — Deep Study 125 (Study #125, round file #113).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round internalises Study 124's
  majorant lower bound onto the corpus's OWN counting functions:
  the gap-plateau of 118/119 is proved EQUIVALENT to the existence of
  a finite cutoff covering a finite window, and the CRT class gives
  an UNCONDITIONAL lower bound on that cutoff.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr125/fine_reading.md (6 web_search
  calls / 18 targeted queries; 10 full-text fetches, 9 BODY-level
  successes and 1 failure). All-English dr125/result.md; Chinese
  (1)-(7) summary; TWO output products. No new axioms, no
  Classical.choice, no sorry, no Mathlib.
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
import GoldbachATG.UnionCertificates121
import GoldbachATG.PrimeFamily122
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round125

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain125_real : List Nat := List.range 125
theorem chain125_real_length : chain125_real.length = 125 := by decide
def forward125 : List Nat := List.range 19
theorem forward125_length : forward125.length = 19 := by decide

/- ---------- Z474-Z477 ---------- -/

def Z474_MinimalWitness : Prop :=
  (∀ Z N, minWit125 Z N = 0 ↔ m123 Z N = 0) ∧
  (∀ Z N, minWit125 Z N ≤ Z) ∧
  (∀ Z N, minWit125 Z N ≠ 0 → minWit125 Z N ≤ Z ∧
      (minWit125 Z N) % 2 = 1 ∧ CoreAttack112.primeB (minWit125 Z N) = true ∧
      CoreAttack112.primeB (N - minWit125 Z N) = true) ∧
  (∀ Z N, minWit125 Z N ≠ 0 → ∀ q, q < minWit125 Z N →
      ¬ (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          CoreAttack112.primeB (N - q) = true)) ∧
  (∀ z k, 2 ≤ z → minWit125 (2 * z + 1) (crtPoint123 z k) = 0)

theorem Z474_holds : Z474_MinimalWitness := by
  exact ⟨minWit_eq_zero_iff_m125, minWit_le125, minWit_spec125,
         minWit_minimal125, minWit_crt_zero125⟩

def Z475_WindowDuality : Prop :=
  (∀ Z N, 0 < m123 Z N → 0 < CoreAttack112.rC N) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → 0 < CoreAttack112.rC N → 0 < m123 N N) ∧
  (∀ N0 X, 6 ≤ N0 → (plateauOn125 N0 X ↔ ∃ Z, coveredWindow125 N0 X Z)) ∧
  (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (plateauOn125 N0 X ↔ gapCount119 X = gapCount119 (N0 - 1))) ∧
  (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔ ∃ Z, coveredWindow125 N0 X Z))

theorem Z475_holds : Z475_WindowDuality := by
  exact ⟨m123_pos_gives_rC125, rC_pos_gives_m123125, window_duality125,
         plateau_iff_gap125, gap_plateau_duality125⟩

def Z476_RadiusGrowth : Prop :=
  (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      ¬ coveredWindow125 N0 X (2 * z + 1)) ∧
  (∀ N0 X Z z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      coveredWindow125 N0 X Z → 2 * z + 2 ≤ Z) ∧
  (∀ N0 Z, 6 ≤ N0 → ∃ X, ¬ coveredWindow125 N0 X Z) ∧
  (∀ N0 X z, 6 ≤ N0 → N0 ≤ X → 2 ≤ z → N0 ≤ crtPoint123 z 0 →
      crtPoint123 z 0 ≤ X → gapCount119 X = gapCount119 (N0 - 1) →
      ∃ Z, 2 * z + 2 ≤ Z ∧ coveredWindow125 N0 X Z ∧
        crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  (∀ z, crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1))

theorem Z476_holds : Z476_RadiusGrowth := by
  exact ⟨crt_obstacle125, radius_lower_bound125, no_fixed_radius125,
         gap_plateau_price125, crtPoint_ratio124⟩

def Z477_PriceOfEffectivization : Prop :=
  (∀ N0 k, 1 ≤ N0 →
      (∀ j, j ≤ k → excStep115 (N0 + j) = 0) →
      excCount115 (N0 + k) = excCount115 (N0 - 1)) ∧
  (∀ N0 X N, 6 ≤ N0 → N0 ≤ N → N ≤ X → N % 2 = 0 →
      CoreAttack112.rC N = 0 → excCount115 (N0 - 1) + 1 ≤ excCount115 X) ∧
  Frontier125 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims125.length = 163 /\ provedCount125 status125 = 112 /\
  frontierSize125 status125 = 51 /\ closureNum125 status125 = 68 /\
  history125.length = 120

theorem Z477_holds : Z477_PriceOfEffectivization := by
  exact ⟨excCount_flat125, excCount_strict125, frontier125_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress125_proved, progress125_frontier,
         progress125_closure, progress125_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round125_thm1 :
    (∀ Z N, minWit125 Z N = 0 ↔ m123 Z N = 0) ∧
    (∀ Z N, minWit125 Z N ≤ Z) ∧
    (∀ z k, 2 ≤ z → minWit125 (2 * z + 1) (crtPoint123 z k) = 0) := by
  exact ⟨minWit_eq_zero_iff_m125, minWit_le125, minWit_crt_zero125⟩

theorem round125_thm2 :
    (∀ Z N, minWit125 Z N ≠ 0 → minWit125 Z N ≤ Z ∧
        (minWit125 Z N) % 2 = 1 ∧ CoreAttack112.primeB (minWit125 Z N) = true ∧
        CoreAttack112.primeB (N - minWit125 Z N) = true) ∧
    (∀ Z N, minWit125 Z N ≠ 0 → ∀ q, q < minWit125 Z N →
        ¬ (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
            CoreAttack112.primeB (N - q) = true)) := by
  exact ⟨minWit_spec125, minWit_minimal125⟩

theorem round125_thm3 :
    (∀ Z N, 0 < m123 Z N → 0 < CoreAttack112.rC N) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → 0 < CoreAttack112.rC N → 0 < m123 N N) ∧
    (∀ N0 X, 6 ≤ N0 → (plateauOn125 N0 X ↔ ∃ Z, coveredWindow125 N0 X Z)) := by
  exact ⟨m123_pos_gives_rC125, rC_pos_gives_m123125, window_duality125⟩

theorem round125_thm4 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
        (plateauOn125 N0 X ↔ gapCount119 X = gapCount119 (N0 - 1))) ∧
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
        (gapCount119 X = gapCount119 (N0 - 1) ↔ ∃ Z, coveredWindow125 N0 X Z)) := by
  exact ⟨plateau_iff_gap125, gap_plateau_duality125⟩

theorem round125_thm5 :
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
        ¬ coveredWindow125 N0 X (2 * z + 1)) ∧
    (∀ N0 X Z z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
        coveredWindow125 N0 X Z → 2 * z + 2 ≤ Z) ∧
    (∀ N0 Z, 6 ≤ N0 → ∃ X, ¬ coveredWindow125 N0 X Z) := by
  exact ⟨crt_obstacle125, radius_lower_bound125, no_fixed_radius125⟩

theorem round125_thm6 : Frontier125 := frontier125_compiles

theorem round125_thm7 : Z474_MinimalWitness ∧ Z475_WindowDuality ∧
    Z476_RadiusGrowth ∧ Z477_PriceOfEffectivization := by
  exact ⟨Z474_holds, Z475_holds, Z476_holds, Z477_holds⟩

theorem round125_thm8 :
    chain125_real.length = 125 /\ forward125.length = 19 /\
    claims125.length = 163 /\ provedCount125 status125 = 112 /\
    frontierSize125 status125 = 51 /\ closureNum125 status125 = 68 /\
    history125.length = 120 /\
    provedCount125 status125 + frontierSize125 status125 = claims125.length := by
  exact ⟨chain125_real_length, forward125_length, by decide,
         progress125_proved, progress125_frontier, progress125_closure,
         progress125_history, progress125_partition⟩

/- ---------- Explicit mirrors ---------- -/
theorem round125_witness : Z474_MinimalWitness := Z474_holds
theorem round125_duality : Z475_WindowDuality := Z475_holds
theorem round125_radius : Z476_RadiusGrowth := Z476_holds
theorem round125_price : Z477_PriceOfEffectivization := Z477_holds
theorem round125_frontier_compiles : Frontier125 := frontier125_compiles
theorem round125_Z474 : Z474_MinimalWitness := Z474_holds
theorem round125_Z475 : Z475_WindowDuality := Z475_holds
theorem round125_Z476 : Z476_RadiusGrowth := Z476_holds
theorem round125_Z477 : Z477_PriceOfEffectivization := Z477_holds

end GoldbachATG.Rounds.Round125
