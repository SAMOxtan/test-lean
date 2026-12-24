/-
  Round128.lean — Deep Study 128 (Study #128, round file #116).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round CHARACTERIZES the local least witness ARITHMETICALLY and
  covers the CRT ARC; see GoldbachATG.ArcCharacterization128. It retains 127's generic structural bounded-search kernel
  `leastBy127` (proved to BE 126's `cutoffScan126`), the per-instance
  least witness `localCut127 N`, the finite max envelope `maxOf127`,
  and the UNCONDITIONAL EXACT IDENTITY
  `cutoff126 N0 X = maxDemand127 N0 X`.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr127/fine_reading.md (6 web_search
  calls / 18 targeted methodology-only queries; 10 full-text fetches,
  ALL 10 BODY-level successes). All-English dr127/result.md; Chinese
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
import GoldbachATG.LocalCutoff127
import GoldbachATG.ArcCharacterization128
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round128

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain128_real : List Nat := List.range 128
theorem chain128_real_length : chain128_real.length = 128 := by decide
def forward128 : List Nat := List.range 19
theorem forward128_length : forward128.length = 19 := by decide

/- ---------- Z486-Z489 ---------- -/

def Z486_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z486_holds : Z486_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z487_FiniteMaxEnvelope : Prop :=
  (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
  (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
  (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
  (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) ∧
  (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
      (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
      (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
  (∀ N0 X Z N, Z ≤ X → N ≤ X →
      (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
  (∀ N0 X Z, Z ≤ X →
      (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) ∧
  (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X)

theorem Z487_holds : Z487_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z488_Localization : Prop :=
  (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) ∧
  (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
  (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
  (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) ∧
  (∀ N0 (B : Nat -> Nat) X, (∀ X, cutoff126 N0 X ≤ B X) →
      maxDemand127 N0 X ≤ B X) ∧
  (∀ N0 (B : Nat -> Nat) z, (∀ X, cutoff126 N0 X ≤ B X) → 2 ≤ z →
      N0 ≤ crtPoint123 z 0 →
      ∃ N, N ≤ crtPoint123 z 0 ∧ eligible127 N0 N = true ∧
        2 * z + 2 ≤ demand127 N0 (crtPoint123 z 0) N ∧
        demand127 N0 (crtPoint123 z 0) N ≤ B (crtPoint123 z 0))

theorem Z488_holds : Z488_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z489_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims128.length = 166 /\ provedCount128 status128 = 115 /\
  frontierSize128 status128 = 51 /\ closureNum128 status128 = 69 /\
  history128.length = 123

theorem Z489_holds : Z489_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress128_proved, progress128_frontier,
         progress128_closure, progress128_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round128_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round128_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round128_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round128_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round128_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round128_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round128_thm7 : Frontier128 ∧ Z486_GenericKernel ∧
    Z487_FiniteMaxEnvelope ∧ Z488_Localization ∧
    Z489_PriceOfEffectivization := by
  exact ⟨frontier128_compiles, Z486_holds, Z487_holds, Z488_holds, Z489_holds⟩

theorem round128_thm8 :
    chain128_real.length = 128 /\ forward128.length = 19 /\
    claims128.length = 166 /\ provedCount128 status128 = 115 /\
    frontierSize128 status128 = 51 /\ closureNum128 status128 = 69 /\
    history128.length = 123 /\
    provedCount128 status128 + frontierSize128 status128 = claims128.length := by
  exact ⟨chain128_real_length, forward128_length, by decide,
         progress128_proved, progress128_frontier, progress128_closure,
         progress128_history, progress128_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round128_thm9 :
    (∀ Z N, m123 Z N ≤ Z) ∧
    (∀ Z N, Z ≤ N → (0 < m123 Z N ↔ localCut127 N ≤ Z)) ∧
    (∀ N, localCut127 N ≤ N ↔
      ∃ p, CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (N - p) = true) ∧
    (∀ N Z, N ≤ Z →
      leastBy127 (fun W => localOK127 W N) Z =
        (if localCut127 N ≤ N then localCut127 N else Z + 1)) ∧
    (∀ z k, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z k)) ∧
    (∀ z X, 2 ≤ z → crtPoint123 z 0 ≤ X →
      ∃ k, crtPoint123 z k ≤ X ∧
        X < crtPoint123 z k + 2 * oddProd123 z) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) ∧
    (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∃ p, 2 * z + 2 ≤ p ∧ p ≤ crtPoint123 z k ∧
        CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (crtPoint123 z k - p) = true) := by
  exact ⟨m123_le_cutoff128, m123_pos_iff_localCut128,
         localCut_exists_prime128, localCut_scan_char128,
         localCut_crt_family128, crt_arc_gap128,
         crt_arc_demand128, crt_plateau_witness128⟩

/- ---------- Explicit mirrors ---------- -/
theorem round128_kernel : Z486_GenericKernel := Z486_holds
theorem round128_envelope : Z487_FiniteMaxEnvelope := Z487_holds
theorem round128_localization : Z488_Localization := Z488_holds
theorem round128_price : Z489_PriceOfEffectivization := Z489_holds
theorem round128_frontier_compiles : Frontier127 := frontier127_compiles
theorem round128_Z486 : Z486_GenericKernel := Z486_holds
theorem round128_Z487 : Z487_FiniteMaxEnvelope := Z487_holds
theorem round128_Z488 : Z488_Localization := Z488_holds
theorem round128_Z489 : Z489_PriceOfEffectivization := Z489_holds

end GoldbachATG.Rounds.Round128
