/-
  Round126.lean — Deep Study 126 (Study #126, round file #114).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round internalises Study 125's
  unbounded existential cutoff into the corpus's OWN least-cutoff
  function `cutoff126`, proves the exact gap-plateau / bounded-cutoff
  duality, and derives the unconditional growth law for any upper
  bound B.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr126/fine_reading.md (6 web_search
  calls / 18 targeted methodology-only queries; 10 full-text fetches,
  ALL 10 BODY-level successes). All-English dr126/result.md; Chinese
  (1)-(7) summary; TWO output products. No new axioms, no
  Classical.choice, no sorry, no Mathlib, no by_contra.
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
import GoldbachATG.LeastCutoff126
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round126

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain126_real : List Nat := List.range 126
theorem chain126_real_length : chain126_real.length = 126 := by decide
def forward126 : List Nat := List.range 19
theorem forward126_length : forward126.length = 19 := by decide

/- ---------- Z478-Z481 ---------- -/

def Z478_BoundedScan : Prop :=
  (∀ N0 X Z k, coverScan126 N0 X Z k = true ↔
      ∀ N, N ≤ k → ¬ (N0 ≤ N ∧ N ≤ X ∧ N % 2 = 0 ∧ 6 ≤ N ∧ m123 Z N = 0)) ∧
  (∀ N0 X Z, coveredWindowBool126 N0 X Z = true ↔ coveredWindow125 N0 X Z) ∧
  (∀ N0 X Z, cutoffScan126 N0 X Z ≤ Z + 1) ∧
  (∀ N0 X Z, cutoffScan126 N0 X Z ≤ Z →
      coveredWindowBool126 N0 X (cutoffScan126 N0 X Z) = true) ∧
  (∀ N0 X Z W, W ≤ Z → W < cutoffScan126 N0 X Z →
      coveredWindowBool126 N0 X W = false) ∧
  (∀ N0 X Z, (∃ W, W ≤ Z ∧ coveredWindowBool126 N0 X W = true) →
      cutoffScan126 N0 X Z ≤ Z)

theorem Z478_holds : Z478_BoundedScan := by
  exact ⟨coverScan126_true_iff126, coveredWindowBool_iff126,
         cutoffScan126_le, cutoffScan126_spec, cutoffScan126_minimal,
         cutoffScan126_found⟩

def Z479_LeastCutoffDuality : Prop :=
  (∀ N0 X, cutoff126 N0 X ≤ X + 1) ∧
  (∀ N0 X, cutoff126 N0 X ≤ X →
      coveredWindowBool126 N0 X (cutoff126 N0 X) = true) ∧
  (∀ N0 X W, W < cutoff126 N0 X → coveredWindowBool126 N0 X W = false) ∧
  (∀ N0 X, cutoff126 N0 X = X + 1 ↔
      ∀ Z, Z ≤ X → coveredWindowBool126 N0 X Z = false) ∧
  (∀ N0 X, 6 ≤ N0 → (cutoff126 N0 X ≤ X ↔ ∃ Z, coveredWindow125 N0 X Z)) ∧
  (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔ cutoff126 N0 X ≤ X))

theorem Z479_holds : Z479_LeastCutoffDuality := by
  exact ⟨cutoff126_le, cutoff126_spec, cutoff126_minimal,
         cutoff126_sentinel_iff126, cutoff_bounded_iff_duality126,
         gap_plateau_cutoff126⟩

def Z480_UnconditionalGrowth : Prop :=
  (∀ z, 2 ≤ z → 2 * z + 2 ≤ crtPoint123 z 0) ∧
  (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ cutoff126 N0 X) ∧
  (∀ N0 (B : Nat -> Nat) z, (∀ X, cutoff126 N0 X ≤ B X) → 2 ≤ z →
      N0 ≤ crtPoint123 z 0 → 2 * z + 2 ≤ B (crtPoint123 z 0)) ∧
  (∀ N0 C, ∃ X, C < cutoff126 N0 X) ∧
  (∀ N0 (B : Nat -> Nat) z, (∀ X, cutoff126 N0 X ≤ B X) → 2 ≤ z →
      N0 ≤ crtPoint123 z 0 → 2 * z + 2 ≤ B (crtPoint123 z 0) ∧
        2 * z + 4 ≤ B (crtPoint123 (z + 1) 0) ∧
        crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  (∀ z, crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1))

theorem Z480_holds : Z480_UnconditionalGrowth := by
  exact ⟨crtPoint_ge_two_z126, cutoff_crt_lower126,
         (by intro N0 B z hB hz hN0c
             exact (cutoff_upper_bound_duality126 N0 B hB z hz hN0c).1),
         cutoff_no_constant_bound126, cutoff_bound_growth126,
         crtPoint_ratio124⟩

def Z481_PriceOfEffectivization : Prop :=
  (∀ N0 X z, 6 ≤ N0 → N0 ≤ X → 2 ≤ z → N0 ≤ crtPoint123 z 0 →
      crtPoint123 z 0 ≤ X → gapCount119 X = gapCount119 (N0 - 1) →
      2 * z + 2 ≤ cutoff126 N0 X ∧ cutoff126 N0 X ≤ X ∧
        crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims126.length = 164 /\ provedCount126 status126 = 113 /\
  frontierSize126 status126 = 51 /\ closureNum126 status126 = 68 /\
  history126.length = 121

theorem Z481_holds : Z481_PriceOfEffectivization := by
  exact ⟨cutoff_price126, frontier126_compiles, result2_iff_certFull119,
         result2_iff_gap_plateau119, by decide, progress126_proved,
         progress126_frontier, progress126_closure, progress126_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round126_thm1 :
    (∀ N0 X Z k, coverScan126 N0 X Z k = true ↔
        ∀ N, N ≤ k → ¬ (N0 ≤ N ∧ N ≤ X ∧ N % 2 = 0 ∧ 6 ≤ N ∧ m123 Z N = 0)) ∧
    (∀ N0 X Z, coveredWindowBool126 N0 X Z = true ↔ coveredWindow125 N0 X Z) := by
  exact ⟨coverScan126_true_iff126, coveredWindowBool_iff126⟩

theorem round126_thm2 :
    (∀ N0 X Z, cutoffScan126 N0 X Z ≤ Z + 1) ∧
    (∀ N0 X Z, cutoffScan126 N0 X Z ≤ Z →
        coveredWindowBool126 N0 X (cutoffScan126 N0 X Z) = true) ∧
    (∀ N0 X Z W, W ≤ Z → W < cutoffScan126 N0 X Z →
        coveredWindowBool126 N0 X W = false) ∧
    (∀ N0 X Z, (∃ W, W ≤ Z ∧ coveredWindowBool126 N0 X W = true) →
        cutoffScan126 N0 X Z ≤ Z) := by
  exact ⟨cutoffScan126_le, cutoffScan126_spec, cutoffScan126_minimal,
         cutoffScan126_found⟩

theorem round126_thm3 :
    (∀ N0 X, cutoff126 N0 X ≤ X + 1) ∧
    (∀ N0 X, cutoff126 N0 X ≤ X →
        coveredWindowBool126 N0 X (cutoff126 N0 X) = true) ∧
    (∀ N0 X W, W < cutoff126 N0 X → coveredWindowBool126 N0 X W = false) ∧
    (∀ N0 X, cutoff126 N0 X = X + 1 ↔
        ∀ Z, Z ≤ X → coveredWindowBool126 N0 X Z = false) := by
  exact ⟨cutoff126_le, cutoff126_spec, cutoff126_minimal,
         cutoff126_sentinel_iff126⟩

theorem round126_thm4 :
    (∀ N0 X, 6 ≤ N0 → (cutoff126 N0 X ≤ X ↔ ∃ Z, coveredWindow125 N0 X Z)) ∧
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
        (gapCount119 X = gapCount119 (N0 - 1) ↔ cutoff126 N0 X ≤ X)) := by
  exact ⟨cutoff_bounded_iff_duality126, gap_plateau_cutoff126⟩

theorem round126_thm5 :
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ crtPoint123 z 0) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
        2 * z + 2 ≤ cutoff126 N0 X) ∧
    (∀ N0 C, ∃ X, C < cutoff126 N0 X) := by
  exact ⟨crtPoint_ge_two_z126, cutoff_crt_lower126,
         cutoff_no_constant_bound126⟩

theorem round126_thm6 :
    (∀ N0 (B : Nat -> Nat) z, (∀ X, cutoff126 N0 X ≤ B X) → 2 ≤ z →
        N0 ≤ crtPoint123 z 0 →
        2 * z + 2 ≤ B (crtPoint123 z 0) ∧
          crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
    (∀ N0 (B : Nat -> Nat) z, (∀ X, cutoff126 N0 X ≤ B X) → 2 ≤ z →
        N0 ≤ crtPoint123 z 0 → 2 * z + 2 ≤ B (crtPoint123 z 0) ∧
          2 * z + 4 ≤ B (crtPoint123 (z + 1) 0) ∧
          crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) := by
  exact ⟨(by intro N0 B z hB hz hN0c
             exact cutoff_upper_bound_duality126 N0 B hB z hz hN0c),
         cutoff_bound_growth126⟩

theorem round126_thm7 : Frontier126 ∧ Z478_BoundedScan ∧
    Z479_LeastCutoffDuality ∧ Z480_UnconditionalGrowth ∧
    Z481_PriceOfEffectivization := by
  exact ⟨frontier126_compiles, Z478_holds, Z479_holds, Z480_holds, Z481_holds⟩

theorem round126_thm8 :
    chain126_real.length = 126 /\ forward126.length = 19 /\
    claims126.length = 164 /\ provedCount126 status126 = 113 /\
    frontierSize126 status126 = 51 /\ closureNum126 status126 = 68 /\
    history126.length = 121 /\
    provedCount126 status126 + frontierSize126 status126 = claims126.length := by
  exact ⟨chain126_real_length, forward126_length, by decide,
         progress126_proved, progress126_frontier, progress126_closure,
         progress126_history, progress126_partition⟩

/- ---------- Explicit mirrors ---------- -/
theorem round126_scan : Z478_BoundedScan := Z478_holds
theorem round126_duality : Z479_LeastCutoffDuality := Z479_holds
theorem round126_growth : Z480_UnconditionalGrowth := Z480_holds
theorem round126_price : Z481_PriceOfEffectivization := Z481_holds
theorem round126_frontier_compiles : Frontier126 := frontier126_compiles
theorem round126_Z478 : Z478_BoundedScan := Z478_holds
theorem round126_Z479 : Z479_LeastCutoffDuality := Z479_holds
theorem round126_Z480 : Z480_UnconditionalGrowth := Z480_holds
theorem round126_Z481 : Z481_PriceOfEffectivization := Z481_holds

end GoldbachATG.Rounds.Round126
