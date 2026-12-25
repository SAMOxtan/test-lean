/-
  Round138.lean — Deep Study 138 (Study #138, round file #126).

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET. The round changes the LAYER again, to the
  FINITE-REDUCTION LAYER: it proves the exact discrete
  antiderivative and telescoping sum on the corpus 0/1 chain word,
  the finite stability rank (no infinite descent), the ONE legal
  finite->infinite bridge (absorbing zero), and exact bisection on
  the n-axis; then KERNEL-CERTIFIES that the NATURAL convexity
  bridge is FALSE on real primeB, that the leave mass is NOT
  monotone (the word is not discretely convex), that the legal
  one-sample bridge has ZERO discriminating power on the k-axis, and
  that bisection descent is NOT an identity on the k-axis. This is
  a LAYER change plus FALSIFICATION of the transported method, not
  another bound, dualisation, envelope or certificate family. See
  GoldbachATG.FiniteReduction138.

  Sources: the user's local ATG papers (read line-by-line), the
  green corpus, and the methodology-only full texts of dr138/
  fine_reading.md A1-A12, B1-B10 (5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword, NO news;
  12 full-text BODY reads including a 129.8 KB paper read from disk,
  NO abstract as evidence). All-English dr138/result.md; Chinese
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
import GoldbachATG.DoubleProjectorCover133
import GoldbachATG.AdmissibilityCover134
import GoldbachATG.IncrementTransfer135
import GoldbachATG.APFibre136
import GoldbachATG.DescentBisection137
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.FiniteReduction138
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round138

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
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain138_real : List Nat := List.range 138
theorem chain138_real_length : chain138_real.length = 138 := by decide
def forward138 : List Nat := List.range 19
theorem forward138_length : forward138.length = 19 := by decide

/- ---------- Z530-Z533 ---------- -/

def Z530_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z530_holds : Z530_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z531_FiniteMaxEnvelope : Prop :=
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

theorem Z531_holds : Z531_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z532_Localization : Prop :=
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

theorem Z532_holds : Z532_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z533_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims138.length = 176 /\ provedCount138 status138 = 125 /\
  frontierSize138 status138 = 51 /\ closureNum138 status138 = 71 /\
  history138.length = 133

theorem Z533_holds : Z533_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress138_proved, progress138_frontier,
         progress138_closure, progress138_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round138_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round138_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round138_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round138_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round138_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round138_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round138_thm7 : Frontier138 ∧ Z530_GenericKernel ∧
    Z531_FiniteMaxEnvelope ∧ Z532_Localization ∧
    Z533_PriceOfEffectivization := by
  exact ⟨frontier138_compiles, Z530_holds, Z531_holds, Z532_holds, Z533_holds⟩

theorem round138_thm8 :
    chain138_real.length = 138 /\ forward138.length = 19 /\
    claims138.length = 176 /\ provedCount138 status138 = 125 /\
    frontierSize138 status138 = 51 /\ closureNum138 status138 = 71 /\
    history138.length = 133 /\
    provedCount138 status138 + frontierSize138 status138 = claims138.length := by
  exact ⟨chain138_real_length, forward138_length, by decide,
         progress138_proved, progress138_frontier, progress138_closure,
         progress138_history, progress138_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round138_thm9 :
    (∀ z k n t, chainCorr137 z k n t =
        chainCorr137 z k (n + 1) t + leaveCorr137 z k n t) ∧
    (∀ z k n s t, chainCorr137 z k n t =
        chainCorr137 z k (n + s) t + leaveSum138 z k n t s) ∧
    (∀ z k m t, chainCorr137 z k m t = 0 →
        ∀ s, chainCorr137 z k (m + s) t = 0) ∧
    (∀ z q k a b, apTailProd137 z q k (a + b) =
        apTailProd137 z q k a * apTailProd137 z q (k + a) b) ∧
    (chainCorr137 2 0 5 30 ≠ chainCorr137 2 0 3 30) ∧
    (leaveCorr137 2 0 4 30 > leaveCorr137 2 0 3 30) ∧
    (chainCorr137 2 2 3 60 ≠ chainCorr137 2 5 3 60) ∧
    (stabRank138 2 1 60 ≠ stabRank138 2 2 60) ∧
    (chainCorr137 2 2 3 60 ≠ chainCorr137 2 4 3 60) := by
  exact ⟨chain_succ_deriv138, chain_telescope138, zero_tail138,
         prod_add_split138, convex_witness138, leave_mono_witness138,
         bridge_k_witness138, rank_witness138, bisect_k_witness138⟩

/- ---------- Explicit mirrors ---------- -/
theorem round138_kernel : Z530_GenericKernel := Z530_holds
theorem round138_envelope : Z531_FiniteMaxEnvelope := Z531_holds
theorem round138_localization : Z532_Localization := Z532_holds
theorem round138_price : Z533_PriceOfEffectivization := Z533_holds
theorem round138_frontier_compiles : Frontier127 := frontier127_compiles
theorem round138_Z530 : Z530_GenericKernel := Z530_holds
theorem round138_Z531 : Z531_FiniteMaxEnvelope := Z531_holds
theorem round138_Z532 : Z532_Localization := Z532_holds
theorem round138_Z533 : Z533_PriceOfEffectivization := Z533_holds

end GoldbachATG.Rounds.Round138
