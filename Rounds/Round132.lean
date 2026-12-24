/-
  Round132.lean — Deep Study 132 (Study #132, round file #120).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round changes the OBJECT from
  the rank-resolved hit sequence to the STEP WORD and its ZERO-BLOCKS:
  `step_zero_between_hits132` (exact completeness),
  `crt_word_rank_duality132` (exact conjugation of the step word with
  the rank sequence), `gap_telescoping132` /
  `zeroRun_telescoping132` (real induction / discrete antiderivative),
  `crt_zero_partition132` (exact zero-block partition), and the BRIDGE
  `crt_window_width_is_zero_count132` (131's fixed-width window width
  IS the exact zero count of the first-half CRT window). See
  GoldbachATG.WordRankDuality132.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr132/fine_reading.md (3 web_search
  calls / 18 targeted methodology-only queries; 12 full-text fetches,
  12 BODY-level successes). All-English dr132/result.md; Chinese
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
import GoldbachATG.ReflectionDuality130
import GoldbachATG.RankContraction131
import GoldbachATG.WordRankDuality132
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round132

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain132_real : List Nat := List.range 132
theorem chain132_real_length : chain132_real.length = 132 := by decide
def forward132 : List Nat := List.range 19
theorem forward132_length : forward132.length = 19 := by decide

/- ---------- Z502-Z505 ---------- -/

def Z502_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z502_holds : Z502_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z503_FiniteMaxEnvelope : Prop :=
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

theorem Z503_holds : Z503_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z504_Localization : Prop :=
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

theorem Z504_holds : Z504_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z505_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims132.length = 170 /\ provedCount132 status132 = 119 /\
  frontierSize132 status132 = 51 /\ closureNum132 status132 = 69 /\
  history132.length = 127

theorem Z505_holds : Z505_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress132_proved, progress132_frontier,
         progress132_closure, progress132_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round132_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round132_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round132_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round132_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round132_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round132_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round132_thm7 : Frontier132 ∧ Z502_GenericKernel ∧
    Z503_FiniteMaxEnvelope ∧ Z504_Localization ∧
    Z505_PriceOfEffectivization := by
  exact ⟨frontier132_compiles, Z502_holds, Z503_holds, Z504_holds, Z505_holds⟩

theorem round132_thm8 :
    chain132_real.length = 132 /\ forward132.length = 19 /\
    claims132.length = 170 /\ provedCount132 status132 = 119 /\
    frontierSize132 status132 = 51 /\ closureNum132 status132 = 69 /\
    history132.length = 127 /\
    provedCount132 status132 + frontierSize132 status132 = claims132.length := by
  exact ⟨chain132_real_length, forward132_length, by decide,
         progress132_proved, progress132_frontier, progress132_closure,
         progress132_history, progress132_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round132_thm9 :
    (∀ z k, 2 ≤ z → 2 * z + 1 ≤ oddProd123 z * (k + 1)) ∧
    (∀ a t N, m123 (a + t) N - m123 a N ≤ t) ∧
    (∀ N j q, 1 ≤ j → j < m123 N N → nthHit129 N j < q →
      q < nthHit129 N (j + 1) → q ≤ N → step129 q N = 0) ∧
    (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q →
      q ≤ oddProd123 z * (k + 1) →
      (step129 q (crtPoint123 z k) = 1 ↔
        ∃ j : Nat, 1 ≤ j ∧ j ≤ halfCount131 z k ∧
          nthHit129 (crtPoint123 z k) j = q)) ∧
    (∀ z k q, 2 ≤ z → oddProd123 z * (k + 1) < q →
      q ≤ crtPoint123 z k - (2 * z + 2) →
      (step129 q (crtPoint123 z k) = 1 ↔
        ∃ j : Nat, 1 ≤ j ∧ j ≤ halfCount131 z k ∧
          nthHit129 (crtPoint123 z k) j = crtPoint123 z k - q)) ∧
    (∀ N j t, 1 ≤ j → j + t ≤ m123 N N →
      nthHit129 N (j + t) = nthHit129 N j + gapSum132 N j t) ∧
    (∀ N j t, 1 ≤ j → j + t ≤ m123 N N →
      nthHit129 N (j + t) =
        nthHit129 N j + t + zeroRunSum132 N j t) ∧
    (∀ z k, 2 ≤ z →
      zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
          (crtPoint123 z k) =
        oddProd123 z * (k + 1) - halfCount131 z k - 2 * z - 1) ∧
    (∀ z k, 2 ≤ z →
      crtPoint123 z k - m123 (crtPoint123 z k) (crtPoint123 z k) =
        2 * zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
            (crtPoint123 z k) + 2 * (2 * z + 1)) ∧
    (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      (oddProd123 z * (k + 1) - (halfCount131 z k - j)) -
          (2 * z + 2 + (j - 1)) =
        zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
          (crtPoint123 z k)) ∧
    (∀ z k, 2 ≤ z → 1 ≤ halfCount131 z k →
      ∃ q : Nat, 2 * z + 2 ≤ q ∧ q ≤ oddProd123 z * (k + 1) ∧
        step129 q (crtPoint123 z k) = 1) ∧
    (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q →
      q ≤ oddProd123 z * (k + 1) →
      step129 q (crtPoint123 z k) = 1 → 1 ≤ halfCount131 z k) := by
  exact ⟨crt_half_ge_block132, m123_diff_le132, step_zero_between_hits132,
         crt_word_rank_duality132, crt_reflected_word_duality132,
         gap_telescoping132, zeroRun_telescoping132,
         crt_zero_window132, crt_zero_partition132,
         crt_window_width_is_zero_count132,
         halfCount_pos_step132, step_pos_halfCount132⟩

/- ---------- Explicit mirrors ---------- -/
theorem round132_kernel : Z502_GenericKernel := Z502_holds
theorem round132_envelope : Z503_FiniteMaxEnvelope := Z503_holds
theorem round132_localization : Z504_Localization := Z504_holds
theorem round132_price : Z505_PriceOfEffectivization := Z505_holds
theorem round132_frontier_compiles : Frontier127 := frontier127_compiles
theorem round132_Z502 : Z502_GenericKernel := Z502_holds
theorem round132_Z503 : Z503_FiniteMaxEnvelope := Z503_holds
theorem round132_Z504 : Z504_Localization := Z504_holds
theorem round132_Z505 : Z505_PriceOfEffectivization := Z505_holds

end GoldbachATG.Rounds.Round132
