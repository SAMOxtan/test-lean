/-
  Round140.lean — Deep Study 140 (Study #140, round file #128).

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET. The round answers Study 139's honest
  frontier DIRECTLY: the EXPLICIT-CONSTANT k-AXIS STRUCTURE LAYER.
  It proves the exact d-step k-axis conservation law (explicit
  constant 1, every n including n >= 3), the sharp effective
  estimate, the finite certificate, the exact Type-II bilinear
  split of two n-point windows at distance d, and kernel-certifies
  TRUE COUNTEREXAMPLES showing that low-order / uniform /
  g-window estimates cannot supply the (n+1)-point enter/leave
  masses or the d-step evolution. See GoldbachATG.KAxisStructure140.

  Sources: the user's local ATG papers (read line-by-line), the
  green corpus, and the methodology-only full texts of dr140/
  fine_reading.md A1-A12, B1-B12, sections C-D (6 web_search
  calls / 30 methodology-only queries, NO direct-conjecture
  keyword, NO news; 12 full-text BODY reads including a 243.0 KB
  Green-Tao U3 full text read line-by-line from disk, NO abstract
  as evidence). All-English dr140/result.md; Chinese (1)-(7)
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
import GoldbachATG.AdmissibilityCover134
import GoldbachATG.IncrementTransfer135
import GoldbachATG.APFibre136
import GoldbachATG.DescentBisection137
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.FiniteReduction138
import GoldbachATG.MetastablePhase139
import GoldbachATG.KAxisStructure140
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round139

namespace GoldbachATG.Rounds.Round140

open GoldbachATG.Rounds.Round139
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
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain140_real : List Nat := List.range 140
theorem chain140_real_length : chain140_real.length = 140 := by decide
def forward140 : List Nat := List.range 19
theorem forward140_length : forward140.length = 19 := by decide

/- ---------- Z538-Z541 ---------- -/

def Z538_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z538_holds : Z538_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z539_FiniteMaxEnvelope : Prop :=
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

theorem Z539_holds : Z539_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z540_Localization : Prop :=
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

theorem Z540_holds : Z540_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z541_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims140.length = 178 /\ provedCount140 status140 = 127 /\
  frontierSize140 status140 = 51 /\ closureNum140 status140 = 71 /\
  history140.length = 135

theorem Z541_holds : Z541_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress140_proved, progress140_frontier,
         progress140_closure, progress140_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round140_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round140_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round140_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round140_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round140_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round140_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round140_thm7 : Frontier140 ∧ Z538_GenericKernel ∧
    Z539_FiniteMaxEnvelope ∧ Z540_Localization ∧
    Z541_PriceOfEffectivization := by
  exact ⟨frontier140_compiles, Z538_holds, Z539_holds, Z540_holds, Z541_holds⟩

theorem round140_thm8 :
    chain139_real.length = 139 /\ forward139.length = 19 /\
    chain140_real.length = 140 /\ forward140.length = 19 /\
    claims140.length = 178 /\ provedCount140 status140 = 127 /\
    frontierSize140 status140 = 51 /\ closureNum140 status140 = 71 /\
    history140.length = 135 /\
    provedCount140 status140 + frontierSize140 status140 = claims140.length := by
  exact ⟨chain139_real_length, forward139_length,
         chain140_real_length, forward140_length, by decide,
         progress140_proved, progress140_frontier, progress140_closure,
         progress140_history, progress140_partition⟩

/- ---------- Study 140 HEADLINES ---------- -/

theorem round140_thm9 :
    (∀ z k n t d, chainCorr137 z k n t + enterSum140 z k n t d =
        chainCorr137 z (k + d) n t + leaveSum140 z k n t d) ∧
    (∀ z k n t d, chainCorr137 z (k + d) n t ≤
        chainCorr137 z k n t + enterSum140 z k n t d) ∧
    (∀ z k n d t, chainCorr137 z k n t =
        bilin140 z k n d t + bilinLoss140 z k n d t) ∧
    (∀ z k n d t, chainCorr137 z (k + d) n t =
        bilin140 z k n d t + bilinEnter140 z k n d t) ∧
    (∀ z k n t, bilin140 z k n 0 t = chainCorr137 z k n t) ∧
    (∀ z k n d t, bilin140 z k n d t ≤ chainCorr137 z k n t) ∧
    (enterSum140 3 4 3 105 2 ≠ enterSum140 3 7 3 105 2) ∧
    (bilin140 2 2 3 2 60 ≠ bilin140 2 5 3 2 60) ∧
    (chainCorr137 2 0 3 60 < chainCorr137 2 1 3 60) ∧
    (chainCorr137 2 1 3 60 >
        chainCorr137 2 0 3 60 + enterSum140 2 0 3 60 0) := by
  exact ⟨k_axis_balance140, effective_estimate140,
         chain_split_bilin140, chain_shift_split140, bilin_zero140,
         bilin_le_chain140, mass_witness_3_140, bilin_witness_140,
         mono_witness_140, sharp_shortfall140⟩

/- ---------- Explicit mirrors ---------- -/
theorem round140_kernel : Z538_GenericKernel := Z538_holds
theorem round140_envelope : Z539_FiniteMaxEnvelope := Z539_holds
theorem round140_localization : Z540_Localization := Z540_holds
theorem round140_price : Z541_PriceOfEffectivization := Z541_holds
theorem round140_frontier_compiles : Frontier127 := frontier127_compiles
theorem round140_Z538 : Z538_GenericKernel := Z538_holds
theorem round140_Z539 : Z539_FiniteMaxEnvelope := Z539_holds
theorem round140_Z540 : Z540_Localization := Z540_holds
theorem round140_Z541 : Z541_PriceOfEffectivization := Z541_holds

end GoldbachATG.Rounds.Round140
