/-
  Round131.lean — Deep Study 131 (Study #131, round file #119).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round changes the OBJECT from
  the counting function's reflection duality to the RANK-RESOLVED
  GEOMETRY OF THE HIT SEQUENCE: `m123_reflect_conjugate131`
  (exact conjugation identity), `hitGap_palindrome131` (exact
  palindromy of the gap sequence), and `crt_rank_contraction131`
  (UNCONDITIONAL fixed-width sliding window for every rank, whose
  j=1 case strictly tightens 130's upper endpoint by K-1). See
  GoldbachATG.RankContraction131.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr131/fine_reading.md (3 web_search
  calls / 18 targeted methodology-only queries; 12 full-text fetches,
  11 BODY-level successes, 1 link failure replaced). All-English
  dr131/result.md; Chinese (1)-(7) summary; TWO output products. No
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
import GoldbachATG.RankContraction131
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round131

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain131_real : List Nat := List.range 131
theorem chain131_real_length : chain131_real.length = 131 := by decide
def forward131 : List Nat := List.range 19
theorem forward131_length : forward131.length = 19 := by decide

/- ---------- Z498-Z501 ---------- -/

def Z498_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z498_holds : Z498_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z499_FiniteMaxEnvelope : Prop :=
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

theorem Z499_holds : Z499_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z500_Localization : Prop :=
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

theorem Z500_holds : Z500_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z501_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims131.length = 169 /\ provedCount131 status131 = 118 /\
  frontierSize131 status131 = 51 /\ closureNum131 status131 = 69 /\
  history131.length = 126

theorem Z501_holds : Z501_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress131_proved, progress131_frontier,
         progress131_closure, progress131_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round131_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round131_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round131_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round131_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round131_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round131_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round131_thm7 : Frontier131 ∧ Z498_GenericKernel ∧
    Z499_FiniteMaxEnvelope ∧ Z500_Localization ∧
    Z501_PriceOfEffectivization := by
  exact ⟨frontier131_compiles, Z498_holds, Z499_holds, Z500_holds, Z501_holds⟩

theorem round131_thm8 :
    chain131_real.length = 131 /\ forward131.length = 19 /\
    claims131.length = 169 /\ provedCount131 status131 = 118 /\
    frontierSize131 status131 = 51 /\ closureNum131 status131 = 69 /\
    history131.length = 126 /\
    provedCount131 status131 + frontierSize131 status131 = claims131.length := by
  exact ⟨chain131_real_length, forward131_length, by decide,
         progress131_proved, progress131_frontier, progress131_closure,
         progress131_history, progress131_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round131_thm9 :
    (∀ N q, N % 2 = 0 → q ≤ N →
      m123 (N - q) N + m123 q N = m123 N N + step129 q N) ∧
    (∀ N j, N % 2 = 0 → 1 ≤ m123 N N → 1 ≤ j → j < m123 N N →
      hitGap131 N j = hitGap131 N (m123 N N - j)) ∧
    (∀ N j t, 1 ≤ j → j + t ≤ m123 N N →
      nthHit129 N j + t ≤ nthHit129 N (j + t)) ∧
    (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      2 * z + 2 + (j - 1) ≤ nthHit129 (crtPoint123 z k) j) ∧
    (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      nthHit129 (crtPoint123 z k) j ≤
        oddProd123 z * (k + 1) - (halfCount131 z k - j)) ∧
    (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      (oddProd123 z * (k + 1) - (halfCount131 z k - j)) -
          (2 * z + 2 + (j - 1)) =
        oddProd123 z * (k + 1) - halfCount131 z k - 2 * z - 1) ∧
    (∀ z k, 2 ≤ z → 1 ≤ halfCount131 z k →
      2 * z + 2 ≤ nthHit129 (crtPoint123 z k) 1 ∧
        nthHit129 (crtPoint123 z k) 1 ≤
          oddProd123 z * (k + 1) - halfCount131 z k + 1) ∧
    (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      2 * z + 2 + (j - 1) ≤ nthHit129 (crtPoint123 z k) j ∧
      nthHit129 (crtPoint123 z k) j ≤
        oddProd123 z * (k + 1) - (halfCount131 z k - j) ∧
      nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) =
        crtPoint123 z k - nthHit129 (crtPoint123 z k) j ∧
      oddProd123 z * (k + 1) ≤
        nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) ∧
      (oddProd123 z * (k + 1) - (halfCount131 z k - j)) -
          (2 * z + 2 + (j - 1)) =
        oddProd123 z * (k + 1) - halfCount131 z k - 2 * z - 1) := by
  exact ⟨m123_reflect_conjugate131, hitGap_palindrome131,
         nthHit_gap_le131, crt_rank_lower131, crt_rank_upper131,
         crt_rank_window_width131, crt_first_hit_window131,
         crt_rank_contraction131⟩

/- ---------- Explicit mirrors ---------- -/
theorem round131_kernel : Z498_GenericKernel := Z498_holds
theorem round131_envelope : Z499_FiniteMaxEnvelope := Z499_holds
theorem round131_localization : Z500_Localization := Z500_holds
theorem round131_price : Z501_PriceOfEffectivization := Z501_holds
theorem round131_frontier_compiles : Frontier127 := frontier127_compiles
theorem round131_Z498 : Z498_GenericKernel := Z498_holds
theorem round131_Z499 : Z499_FiniteMaxEnvelope := Z499_holds
theorem round131_Z500 : Z500_Localization := Z500_holds
theorem round131_Z501 : Z501_PriceOfEffectivization := Z501_holds

end GoldbachATG.Rounds.Round131
