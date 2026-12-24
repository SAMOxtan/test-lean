/-
  Round130.lean — Deep Study 130 (Study #130, round file #118).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round LIFTS the reflection
  symmetry from the STEP PREDICATE to the COUNTING FUNCTION:
  `m123_reflect_complement130`, `m123_doubling130` (the exact
  `|S| = |Fix| + 2k` decomposition), `crt_exact_halving130`
  (UNCONDITIONAL exact half count at every CRT point), and
  `nthHit_reflect_commute130` (the generalized inverse commutes with
  the reflection). See GoldbachATG.ReflectionDuality130.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr130/fine_reading.md (3 web_search
  calls / 18 targeted methodology-only queries; 12 full-text fetches,
  11 BODY-level successes, 1 robots refusal replaced). All-English
  dr130/result.md; Chinese (1)-(7) summary; TWO output products. No
  new axioms, no Classical.choice, no sorry, no Mathlib, no by_contra.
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
import GoldbachATG.DiscreteInversion129
import GoldbachATG.ReflectionDuality130
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round130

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain130_real : List Nat := List.range 130
theorem chain130_real_length : chain130_real.length = 130 := by decide
def forward130 : List Nat := List.range 19
theorem forward130_length : forward130.length = 19 := by decide

/- ---------- Z494-Z497 ---------- -/

def Z494_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z494_holds : Z494_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z495_FiniteMaxEnvelope : Prop :=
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

theorem Z495_holds : Z495_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z496_Localization : Prop :=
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

theorem Z496_holds : Z496_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z497_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims130.length = 168 /\ provedCount130 status130 = 117 /\
  frontierSize130 status130 = 51 /\ closureNum130 status130 = 69 /\
  history130.length = 125

theorem Z497_holds : Z497_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress130_proved, progress130_frontier,
         progress130_closure, progress130_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round130_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round130_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round130_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round130_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round130_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round130_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round130_thm7 : Frontier130 ∧ Z494_GenericKernel ∧
    Z495_FiniteMaxEnvelope ∧ Z496_Localization ∧
    Z497_PriceOfEffectivization := by
  exact ⟨frontier130_compiles, Z494_holds, Z495_holds, Z496_holds, Z497_holds⟩

theorem round130_thm8 :
    chain130_real.length = 130 /\ forward130.length = 19 /\
    claims130.length = 168 /\ provedCount130 status130 = 117 /\
    frontierSize130 status130 = 51 /\ closureNum130 status130 = 69 /\
    history130.length = 125 /\
    provedCount130 status130 + frontierSize130 status130 = claims130.length := by
  exact ⟨chain130_real_length, forward130_length, by decide,
         progress130_proved, progress130_frontier, progress130_closure,
         progress130_history, progress130_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round130_thm9 :
    (∀ N W, N % 2 = 0 → W < N →
      m123 (N - W - 1) N + m123 W N = m123 N N) ∧
    (∀ H, m123 (2 * H) (2 * H) + step129 H (2 * H) =
      2 * m123 H (2 * H)) ∧
    (∀ H, (m123 (2 * H) (2 * H)) % 2 = 1 → step129 H (2 * H) = 1) ∧
    (∀ z k, 2 ≤ z →
      step129 (oddProd123 z * (k + 1)) (crtPoint123 z k) = 0) ∧
    (∀ z k, 2 ≤ z → m123 (crtPoint123 z k) (crtPoint123 z k) =
      2 * m123 (oddProd123 z * (k + 1)) (crtPoint123 z k)) ∧
    (∀ N j, N % 2 = 0 → 1 ≤ m123 N N → 1 ≤ j → j ≤ m123 N N →
      nthHit129 N j + nthHit129 N (m123 N N - j + 1) = N) ∧
    (∀ N, N % 2 = 0 → 1 ≤ m123 N N →
      nthHit129 N (m123 N N) = N - localCut127 N) ∧
    (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∃ p, 2 * z + 2 ≤ p ∧ p ≤ oddProd123 z * (k + 1) ∧
        CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (crtPoint123 z k - p) = true ∧
        m123 (crtPoint123 z k) (crtPoint123 z k) =
          2 * m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) ∧
        0 < m123 (oddProd123 z * (k + 1)) (crtPoint123 z k)) := by
  exact ⟨m123_reflect_complement130, m123_doubling130, odd_T_fixed130,
         crt_fixed_point_zero130, crt_exact_halving130,
         nthHit_reflect_commute130, nthHit_last_eq_reflect130,
         crt_plateau_exact_witness130⟩

/- ---------- Explicit mirrors ---------- -/
theorem round130_kernel : Z494_GenericKernel := Z494_holds
theorem round130_envelope : Z495_FiniteMaxEnvelope := Z495_holds
theorem round130_localization : Z496_Localization := Z496_holds
theorem round130_price : Z497_PriceOfEffectivization := Z497_holds
theorem round130_frontier_compiles : Frontier127 := frontier127_compiles
theorem round130_Z494 : Z494_GenericKernel := Z494_holds
theorem round130_Z495 : Z495_FiniteMaxEnvelope := Z495_holds
theorem round130_Z496 : Z496_Localization := Z496_holds
theorem round130_Z497 : Z497_PriceOfEffectivization := Z497_holds

end GoldbachATG.Rounds.Round130
