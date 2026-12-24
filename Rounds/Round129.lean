/-
  Round129.lean — Deep Study 129 (Study #129, round file #117).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round INVERTS THE WHOLE COUNTING
  SEQUENCE: `step129` is the corpus's own 0/1 increment, `nthHit129`
  is ONE MORE INSTANCE of 127's GENERIC `leastBy127` kernel (the
  generalized inverse / unranking of the prefix count, whose j=1 case
  IS EXACTLY `localCut127`), and the reflection involution q -> N-q
  yields an explicit UPPER bound on the same witness 128 bounded from
  below. See GoldbachATG.DiscreteInversion129.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr129/fine_reading.md (3 web_search
  calls / 18 targeted methodology-only queries; 11 full-text fetches,
  ALL 11 BODY-level successes). All-English dr129/result.md; Chinese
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
import GoldbachATG.DiscreteInversion129
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round129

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain129_real : List Nat := List.range 129
theorem chain129_real_length : chain129_real.length = 129 := by decide
def forward129 : List Nat := List.range 19
theorem forward129_length : forward129.length = 19 := by decide

/- ---------- Z490-Z493 ---------- -/

def Z490_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z490_holds : Z490_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z491_FiniteMaxEnvelope : Prop :=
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

theorem Z491_holds : Z491_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z492_Localization : Prop :=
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

theorem Z492_holds : Z492_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z493_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims129.length = 167 /\ provedCount129 status129 = 116 /\
  frontierSize129 status129 = 51 /\ closureNum129 status129 = 69 /\
  history129.length = 124

theorem Z493_holds : Z493_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress129_proved, progress129_frontier,
         progress129_closure, progress129_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round129_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round129_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round129_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round129_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round129_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round129_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round129_thm7 : Frontier129 ∧ Z490_GenericKernel ∧
    Z491_FiniteMaxEnvelope ∧ Z492_Localization ∧
    Z493_PriceOfEffectivization := by
  exact ⟨frontier129_compiles, Z490_holds, Z491_holds, Z492_holds, Z493_holds⟩

theorem round129_thm8 :
    chain129_real.length = 129 /\ forward129.length = 19 /\
    claims129.length = 167 /\ provedCount129 status129 = 116 /\
    frontierSize129 status129 = 51 /\ closureNum129 status129 = 69 /\
    history129.length = 124 /\
    provedCount129 status129 + frontierSize129 status129 = claims129.length := by
  exact ⟨chain129_real_length, forward129_length, by decide,
         progress129_proved, progress129_frontier, progress129_closure,
         progress129_history, progress129_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round129_thm9 :
    (∀ Z N j, j ≤ m123 Z N → ∃ W, W ≤ Z ∧ m123 W N = j) ∧
    (∀ N j Z, 1 ≤ j → Z ≤ N →
      (nthHit129 N j ≤ Z ↔ j ≤ m123 Z N)) ∧
    (∀ N, nthHit129 N 1 = localCut127 N) ∧
    (∀ N j, 1 ≤ j → nthHit129 N j ≤ N →
      step129 (nthHit129 N j) N = 1 ∧ m123 (nthHit129 N j) N = j) ∧
    (∀ N j, 1 ≤ j → nthHit129 N j ≤ N →
      CoreAttack112.primeB (nthHit129 N j) = true ∧
      (nthHit129 N j) % 2 = 1 ∧
      CoreAttack112.primeB (N - nthHit129 N j) = true) ∧
    (∀ q N, q ≤ N → N % 2 = 0 → step129 q N = step129 (N - q) N) ∧
    (∀ N, N % 2 = 0 → localCut127 N ≤ N → 2 * localCut127 N ≤ N) ∧
    (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∃ p, 2 * z + 2 ≤ p ∧ p ≤ oddProd123 z * (k + 1) ∧
        CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (crtPoint123 z k - p) = true) := by
  exact ⟨m123_attains_all129, nthHit_le_iff129,
         nthHit_one_eq_localCut129, nthHit_step_one129,
         nthHit_prime_witness129, step_reflect129,
         localCut_half129, crt_plateau_interval_upper129⟩

/- ---------- Explicit mirrors ---------- -/
theorem round129_kernel : Z490_GenericKernel := Z490_holds
theorem round129_envelope : Z491_FiniteMaxEnvelope := Z491_holds
theorem round129_localization : Z492_Localization := Z492_holds
theorem round129_price : Z493_PriceOfEffectivization := Z493_holds
theorem round129_frontier_compiles : Frontier127 := frontier127_compiles
theorem round129_Z490 : Z490_GenericKernel := Z490_holds
theorem round129_Z491 : Z491_FiniteMaxEnvelope := Z491_holds
theorem round129_Z492 : Z492_Localization := Z492_holds
theorem round129_Z493 : Z493_PriceOfEffectivization := Z493_holds

end GoldbachATG.Rounds.Round129
