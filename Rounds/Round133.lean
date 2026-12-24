/-
  Round133.lean — Deep Study 133 (Study #133, round file #121).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round changes the LAYER from
  the step word to the DOUBLE-PROJECTOR / COVER LAYER and contracts
  the witness problem to a short interval at the reflection end:
  `step_eq_double_projector133` (corpus shadow of e=e^(1)e^(2)),
  `crt_two_bounds_recoding133` (exact ERH/BSD-style two-bounds
  recoding), `crt_cover_transfer133` (CRT coprimality transfer),
  `crt_forced_primality133` / `crt_forced_witness133` /
  `crt_short_window_contract133` (forced primality near a
  primorial). See GoldbachATG.DoubleProjectorCover133.

  Sources: user's local ATG papers (read line-by-line), the green
  corpus, and the methodology-only full texts of dr133/
  fine_reading.md (6 web_search calls / 30 methodology-only queries,
  NO direct-conjecture keyword, NO news; 15 full-text fetches, 13
  BODY successes). All-English dr133/result.md; Chinese (1)-(7)
  summary; TWO output products. No new axioms, no Classical.choice,
  no sorry, no Mathlib, no by_contra.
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
import GoldbachATG.RankContraction131
import GoldbachATG.WordRankDuality132
import GoldbachATG.DoubleProjectorCover133
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round133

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
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain133_real : List Nat := List.range 133
theorem chain133_real_length : chain133_real.length = 133 := by decide
def forward133 : List Nat := List.range 19
theorem forward133_length : forward133.length = 19 := by decide

/- ---------- Z506-Z509 ---------- -/

def Z506_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z506_holds : Z506_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z507_FiniteMaxEnvelope : Prop :=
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

theorem Z507_holds : Z507_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z508_Localization : Prop :=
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

theorem Z508_holds : Z508_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z509_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims133.length = 171 /\ provedCount133 status133 = 120 /\
  frontierSize133 status133 = 51 /\ closureNum133 status133 = 70 /\
  history133.length = 128

theorem Z509_holds : Z509_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress133_proved, progress133_frontier,
         progress133_closure, progress133_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round133_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round133_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round133_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round133_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round133_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round133_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round133_thm7 : Frontier133 ∧ Z506_GenericKernel ∧
    Z507_FiniteMaxEnvelope ∧ Z508_Localization ∧
    Z509_PriceOfEffectivization := by
  exact ⟨frontier133_compiles, Z506_holds, Z507_holds, Z508_holds, Z509_holds⟩

theorem round133_thm8 :
    chain133_real.length = 133 /\ forward133.length = 19 /\
    claims133.length = 171 /\ provedCount133 status133 = 120 /\
    frontierSize133 status133 = 51 /\ closureNum133 status133 = 70 /\
    history133.length = 128 /\
    provedCount133 status133 + frontierSize133 status133 = claims133.length := by
  exact ⟨chain133_real_length, forward133_length, by decide,
         progress133_proved, progress133_frontier, progress133_closure,
         progress133_history, progress133_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round133_thm9 :
    (∀ q N, step129 q N = leg133 q * leg133 (N - q) * oddInd133 q) ∧
    (∀ q P, e133 q P * e133 q P = e133 q P) ∧
    (∀ t P, projMass133 0 t P = m123 t P) ∧
    (∀ a t P, projMass133 a t P + coverMass133 a t P = t) ∧
    (∀ z k, 2 ≤ z →
        ((projMass133 (2 * z + 1)
            (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k) ≤ 0 ∧
          oddProd123 z * (k + 1) - (2 * z + 1) ≤
            coverMass133 (2 * z + 1)
              (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k)) ↔
          halfCount131 z k = 0)) ∧
    (∀ z k q r, 2 ≤ z → r ≤ 2 * z + 1 → r % 2 = 1 →
        q ≤ crtPoint123 z k →
        ((crtPoint123 z k - q) % r = 0 ↔ q % r = 0)) ∧
    (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q → q ≤ crtPoint123 z k →
        CoreAttack112.primeB q = true → q % 2 = 1 →
        2 ≤ crtPoint123 z k - q →
        crtPoint123 z k - q < thr133 z →
        CoreAttack112.primeB (crtPoint123 z k - q) = true) ∧
    (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q → q ≤ crtPoint123 z k →
        CoreAttack112.primeB q = true → q % 2 = 1 →
        2 ≤ crtPoint123 z k - q →
        crtPoint123 z k - q < thr133 z →
        step129 q (crtPoint123 z k) = 1) ∧
    (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q →
        crtPoint123 z k - thr133 z < q →
        q ≤ oddProd123 z * (k + 1) →
        CoreAttack112.primeB q = true → q % 2 = 1 →
        step129 q (crtPoint123 z k) = 1 ∧ 1 ≤ halfCount131 z k) := by
  exact ⟨step_eq_double_projector133, e_idempotent133,
         projMass_eq_m123_133, mass_partition133,
         crt_two_bounds_recoding133, crt_cover_transfer133,
         crt_forced_primality133, crt_forced_witness133,
         crt_short_window_contract133⟩

/- ---------- Explicit mirrors ---------- -/
theorem round133_kernel : Z506_GenericKernel := Z506_holds
theorem round133_envelope : Z507_FiniteMaxEnvelope := Z507_holds
theorem round133_localization : Z508_Localization := Z508_holds
theorem round133_price : Z509_PriceOfEffectivization := Z509_holds
theorem round133_frontier_compiles : Frontier127 := frontier127_compiles
theorem round133_Z506 : Z506_GenericKernel := Z506_holds
theorem round133_Z507 : Z507_FiniteMaxEnvelope := Z507_holds
theorem round133_Z508 : Z508_Localization := Z508_holds
theorem round133_Z509 : Z509_PriceOfEffectivization := Z509_holds

end GoldbachATG.Rounds.Round133
