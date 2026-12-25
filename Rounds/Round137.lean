/-
  Round137.lean — Deep Study 137 (Study #137, round file #125).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET, NO new certificate family, NO new
  bound ON THE TARGET. The round changes the LAYER again, to the
  MINIMAL-COUNTEREXAMPLE / BISECTION-DESCENT / STRUCTURAL-INVERSE
  LAYER: exact merge of 135's recurrence with 136's correlation
  partition, a second-order conservation law, exact monotonicity
  defect Iff, a structural inverse theorem (no flips => plateau
  transfers), the first-zero decidable triple, n-fold dyadic
  bisection with proved shadow stability, a k-FREE finite
  admissible support for the new window, and an exact reduction of
  the unbounded plateau to a per-k decidable finite triple.
  See GoldbachATG.DescentBisection137.

  Sources: the user's local ATG papers (read line-by-line), the
  green corpus, and the methodology-only full texts of dr137/
  fine_reading.md A1-A12, B1-B8 (5 web_search calls / 24
  methodology-only queries, NO direct-conjecture keyword, NO news;
  5 successful full-text BODY reads, NO abstract as evidence).
  All-English dr137/result.md; Chinese (1)-(7) summary; TWO output
  products. No new axioms, no Classical.choice, no sorry, no
  Mathlib, no by_contra.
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
import GoldbachATG.AdmissibilityCover134
import GoldbachATG.IncrementTransfer135
import GoldbachATG.APFibre136
import GoldbachATG.DescentBisection137
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round137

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
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain137_real : List Nat := List.range 137
theorem chain137_real_length : chain137_real.length = 137 := by decide
def forward137 : List Nat := List.range 19
theorem forward137_length : forward137.length = 19 := by decide

/- ---------- Z522-Z525 ---------- -/

def Z522_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z522_holds : Z522_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z523_FiniteMaxEnvelope : Prop :=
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

theorem Z523_holds : Z523_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z524_Localization : Prop :=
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

theorem Z524_holds : Z524_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z525_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims137.length = 175 /\ provedCount137 status137 = 124 /\
  frontierSize137 status137 = 51 /\ closureNum137 status137 = 70 /\
  history137.length = 132

theorem Z525_holds : Z525_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress137_proved, progress137_frontier,
         progress137_closure, progress137_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round137_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round137_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round137_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round137_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round137_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round137_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round137_thm7 : Frontier137 ∧ Z522_GenericKernel ∧
    Z523_FiniteMaxEnvelope ∧ Z524_Localization ∧
    Z525_PriceOfEffectivization := by
  exact ⟨frontier137_compiles, Z522_holds, Z523_holds, Z524_holds, Z525_holds⟩

theorem round137_thm8 :
    chain137_real.length = 137 /\ forward137.length = 19 /\
    claims137.length = 175 /\ provedCount137 status137 = 124 /\
    frontierSize137 status137 = 51 /\ closureNum137 status137 = 70 /\
    history137.length = 132 /\
    provedCount137 status137 + frontierSize137 status137 = claims137.length := by
  exact ⟨chain137_real_length, forward137_length, by decide,
         progress137_proved, progress137_frontier, progress137_closure,
         progress137_history, progress137_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round137_thm9 :
    (∀ z k, transfer135 z k = fibreHit136 z (k+1) (H135 z k)) ∧
    (∀ z k, halfCount131 z k =
        corr136 z k (H135 z k) + fibreLoss136 z k (H135 z k)) ∧
    (∀ z k, halfCount131 z (k+1) =
        corr136 z k (H135 z k) + fibreGain136 z k (H135 z k) +
          newHit135 z k) ∧
    (∀ z k t, corr136 z k t + fibreGain136 z k t =
        corr136 z (k+1) t + fibreLoss136 z (k+1) t) ∧
    (∀ z k, (halfCount131 z (k+1) < halfCount131 z k) ↔
        (loss135 z k > gain135 z k + newHit135 z k)) ∧
    (∀ z k, fibreFlip136 z k (H135 z k) = 0 →
        halfCount131 z k ≤ halfCount131 z (k+1)) ∧
    (∀ z k, halfCount131 z (k+1) = 0 ↔
        (corr136 z k (H135 z k) = 0 ∧ gain135 z k = 0 ∧
          newHit135 z k = 0)) ∧
    (∀ z, Plateau137 z ↔ 0 < halfCount131 z 0 ∧
        (∀ k, 0 < corr136 z k (H135 z k) + gain135 z k +
          newHit135 z k)) ∧
    (∀ z n k, crtPoint123 z (bisectIdx137 n k) =
        bisectMod137 z n * (k+1)) ∧
    (∀ z n k q, apTail136 z q (bisectIdx137 n k) =
        (if CoreAttack112.primeB (bisectMod137 z n * (k+1) - q) =
            true then 1 else 0)) ∧
    (∀ z n k q, 2 ≤ z → q ≤ crtPoint123 z (bisectIdx137 n k) →
        adm134 z (crtPoint123 z (bisectIdx137 n k) - q) =
          adm134 z q) ∧
    (∀ z k u, 2 ≤ z → H135 z k + u ≤ crtPoint123 z (k+1) →
        adm134 z (crtPoint123 z (k+1) - (H135 z k + u)) =
          adm134 z u) ∧
    (∀ z k u, 2 ≤ z → H135 z k + u ≤ crtPoint123 z (k+1) →
        adm134 z u = 0 →
          step129 (H135 z k + u) (crtPoint123 z (k+1)) = 0) := by
  exact ⟨transfer_fibre137, K_curr_fibre137, K_next_fibre137,
         corr_conservation137, monotone_defect_iff137,
         no_flip_transfer137, first_zero_iff_triple137,
         plateau_reduce137, bisect_crt137, bisect_apTail137,
         bisect_shadow_stable137, newWin_shadow_k_free137,
         newWin_forced_zero137⟩

/- ---------- Explicit mirrors ---------- -/
theorem round137_kernel : Z522_GenericKernel := Z522_holds
theorem round137_envelope : Z523_FiniteMaxEnvelope := Z523_holds
theorem round137_localization : Z524_Localization := Z524_holds
theorem round137_price : Z525_PriceOfEffectivization := Z525_holds
theorem round137_frontier_compiles : Frontier127 := frontier127_compiles
theorem round137_Z522 : Z522_GenericKernel := Z522_holds
theorem round137_Z523 : Z523_FiniteMaxEnvelope := Z523_holds
theorem round137_Z524 : Z524_Localization := Z524_holds
theorem round137_Z525 : Z525_PriceOfEffectivization := Z525_holds

end GoldbachATG.Rounds.Round137
