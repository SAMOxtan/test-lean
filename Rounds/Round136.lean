/-
  Round136.lean — Deep Study 136 (Study #136, round file #124).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET, NO new certificate family, NO new
  bound ON THE TARGET. The round changes the LAYER again, to the
  REDUCED-RESIDUE AP-FIBRE / SHADOW-BLINDNESS LAYER: exact AP-fibre
  formula for the corpus's real step word, exact AP-fibre
  decomposition of K, exact lag-O136 two-point correlation
  partition, exact localisation of 135's transfer wall to reduced-
  residue AP flips, and a kernel-certified SHADOW BLINDNESS /
  SEPARATION theorem proving that the finite admissibility shadow is
  exactly k-invariant at fixed cutoff while the true hit mass is
  not. See GoldbachATG.APFibre136.

  Sources: the user's local ATG papers (read line-by-line), the
  green corpus, and the methodology-only full texts of dr136/
  fine_reading.md A1-A11, B1-B10 (5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword, NO news;
  11 successful full-text BODY reads, NO abstract as evidence).
  All-English dr136/result.md; Chinese (1)-(7) summary; TWO output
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
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round136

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain136_real : List Nat := List.range 136
theorem chain136_real_length : chain136_real.length = 136 := by decide
def forward136 : List Nat := List.range 19
theorem forward136_length : forward136.length = 19 := by decide

/- ---------- Z518-Z521 ---------- -/

def Z518_GenericKernel : Prop :=
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
  (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
  (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
  (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
  (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) ∧
  (∀ N, localCut127 N ≤ N + 1) ∧
  (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
  (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
  (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N))

theorem Z518_holds : Z518_GenericKernel := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126,
         localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

def Z519_FiniteMaxEnvelope : Prop :=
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

theorem Z519_holds : Z519_FiniteMaxEnvelope := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127,
         maxOf_witness127, leastBy_eq_maxOf127,
         demand_le_iff_ok127, demand_cover_iff127,
         cutoff_eq_maxDemand127⟩

def Z520_Localization : Prop :=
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

theorem Z520_holds : Z520_Localization := by
  exact ⟨maxDemand_le_iff_local127, gap_plateau_local127,
         localCut_crt_lower127, maxDemand_crt_lower127,
         cutoff_upper_bound_local127, cutoff_crt_local_witness127⟩

def Z521_PriceOfEffectivization : Prop :=
  Frontier127 ∧ Frontier126 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims136.length = 174 /\ provedCount136 status136 = 123 /\
  frontierSize136 status136 = 51 /\ closureNum136 status136 = 70 /\
  history136.length = 131

theorem Z521_holds : Z521_PriceOfEffectivization := by
  exact ⟨frontier127_compiles, frontier126_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress136_proved, progress136_frontier,
         progress136_closure, progress136_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round136_thm1 :
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z + 1) ∧
    (∀ (P : Nat -> Bool) Z, leastBy127 P Z ≤ Z → P (leastBy127 P Z) = true) ∧
    (∀ (P : Nat -> Bool) Z W, W ≤ Z → W < leastBy127 P Z → P W = false) ∧
    (∀ (P : Nat -> Bool) Z, (∃ W, W ≤ Z ∧ P W = true) → leastBy127 P Z ≤ Z) ∧
    (∀ N0 X Z, leastBy127 (coveredWindowBool126 N0 X) Z = cutoffScan126 N0 X Z) := by
  exact ⟨leastBy127_le, leastBy127_spec, leastBy127_minimal,
         leastBy127_found, leastBy127_eq_cutoffScan126⟩

theorem round136_thm2 :
    (∀ N, localCut127 N ≤ N + 1) ∧
    (∀ N, localCut127 N ≤ N → 0 < m123 (localCut127 N) N) ∧
    (∀ N W, W ≤ N → W < localCut127 N → m123 W N = 0) ∧
    (∀ N, 6 ≤ N → N % 2 = 0 → (localCut127 N ≤ N ↔ 0 < CoreAttack112.rC N)) := by
  exact ⟨localCut127_le, localCut127_spec, localCut127_minimal,
         localCut127_le_iff_rC127⟩

theorem round136_thm3 :
    (∀ Z N, N ≤ Z → m123 Z N = m123 N N) ∧
    (∀ (f : Nat -> Nat) X Z, (∀ N, N ≤ X → f N ≤ Z) → maxOf127 f X ≤ Z) ∧
    (∀ (f : Nat -> Nat) X N, N ≤ X → f N ≤ maxOf127 f X) ∧
    (∀ (f : Nat -> Nat) X W, W < maxOf127 f X → ∃ N, N ≤ X ∧ W < f N) := by
  exact ⟨m123_saturate127, maxOf_le127, maxOf_ge127, maxOf_witness127⟩

theorem round136_thm4 :
    (∀ (P : Nat -> Bool) (f : Nat -> Nat) X,
        (∀ Z, Z ≤ X → (P Z = true ↔ ∀ N, N ≤ X → f N ≤ Z)) →
        (∀ N, N ≤ X → f N ≤ X + 1) → leastBy127 P X = maxOf127 f X) ∧
    (∀ N0 X Z N, Z ≤ X → N ≤ X →
        (demand127 N0 X N ≤ Z ↔ (eligible127 N0 N = true → 0 < m123 Z N))) ∧
    (∀ N0 X Z, Z ≤ X →
        (coveredWindowBool126 N0 X Z = true ↔ ∀ N, N ≤ X → demand127 N0 X N ≤ Z)) := by
  exact ⟨leastBy_eq_maxOf127, demand_le_iff_ok127, demand_cover_iff127⟩

theorem round136_thm5 : (∀ N0 X, cutoff126 N0 X = maxDemand127 N0 X) ∧
    (∀ N0 X, maxDemand127 N0 X ≤ X ↔
      ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N) := by
  exact ⟨cutoff_eq_maxDemand127, maxDemand_le_iff_local127⟩

theorem round136_thm6 :
    (∀ N0 X, 6 ≤ N0 → N0 ≤ X →
      (gapCount119 X = gapCount119 (N0 - 1) ↔
        ∀ N, N ≤ X → eligible127 N0 N = true → localCut127 N ≤ N)) ∧
    (∀ z, 2 ≤ z → 2 * z + 2 ≤ localCut127 (crtPoint123 z 0)) ∧
    (∀ N0 X z, 2 ≤ z → N0 ≤ crtPoint123 z 0 → crtPoint123 z 0 ≤ X →
      2 * z + 2 ≤ maxDemand127 N0 X) := by
  exact ⟨gap_plateau_local127, localCut_crt_lower127, maxDemand_crt_lower127⟩

theorem round136_thm7 : Frontier136 ∧ Z518_GenericKernel ∧
    Z519_FiniteMaxEnvelope ∧ Z520_Localization ∧
    Z521_PriceOfEffectivization := by
  exact ⟨frontier136_compiles, Z518_holds, Z519_holds, Z520_holds, Z521_holds⟩

theorem round136_thm8 :
    chain136_real.length = 136 /\ forward136.length = 19 /\
    claims136.length = 174 /\ provedCount136 status136 = 123 /\
    frontierSize136 status136 = 51 /\ closureNum136 status136 = 70 /\
    history136.length = 131 /\
    provedCount136 status136 + frontierSize136 status136 = claims136.length := by
  exact ⟨chain136_real_length, forward136_length, by decide,
         progress136_proved, progress136_frontier, progress136_closure,
         progress136_history, progress136_partition⟩

/- ---------- Study 128 HEADLINES ---------- -/

theorem round136_thm9 :
    (∀ z k, crtPoint123 z k = O136 z * (k+1)) ∧
    (∀ z k q, step129 q (crtPoint123 z k) =
        (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
            apTail136 z q k = 1 then 1 else 0)) ∧
    (∀ z k t, projMass133 0 t (crtPoint123 z k) = fibreHit136 z k t) ∧
    (∀ z k, halfCount131 z k = fibreHit136 z k (H135 z k)) ∧
    (∀ z k t, fibreHit136 z k t = corr136 z k t + fibreLoss136 z k t) ∧
    (∀ z k t, fibreHit136 z (k+1) t =
        corr136 z k t + fibreGain136 z k t) ∧
    (∀ z k t, transLoss135 (crtPoint123 z k) (crtPoint123 z (k+1)) t +
        transGain135 (crtPoint123 z k) (crtPoint123 z (k+1)) t =
          fibreFlip136 z k t) ∧
    (∀ z k q, q ≤ crtPoint123 z k →
        adm134 z (crtPoint123 z (k+1) - q) =
          adm134 z (crtPoint123 z k - q)) ∧
    (∀ z k t, t ≤ crtPoint123 z k →
        admFib136 z (k+1) t = admFib136 z k t) ∧
    (∀ z k t, 2 ≤ z → t ≤ crtPoint123 z k →
        fibreHit136 z k t ≤ admFib136 z k t) ∧
    (admFib136 2 6 105 = admFib136 2 7 105 ∧
        fibreHit136 2 6 105 = 19 ∧ fibreHit136 2 7 105 = 16) := by
  exact ⟨crtPoint_eq_O136_136, apTail_fibre136, fibre_hit_decomp136,
         K_fibre136, fibre_partition136, fibre_partition_next136,
         flip_decomp136, adm_fibre_invariant136, shadow_blind136,
         fibre_hit_le_adm136,
         ⟨(shadow_blind_witness136).1,
          (shadow_blind_witness136).2.1,
          (shadow_blind_witness136).2.2.1⟩⟩

/- ---------- Explicit mirrors ---------- -/
theorem round136_kernel : Z518_GenericKernel := Z518_holds
theorem round136_envelope : Z519_FiniteMaxEnvelope := Z519_holds
theorem round136_localization : Z520_Localization := Z520_holds
theorem round136_price : Z521_PriceOfEffectivization := Z521_holds
theorem round136_frontier_compiles : Frontier127 := frontier127_compiles
theorem round136_Z518 : Z518_GenericKernel := Z518_holds
theorem round136_Z519 : Z519_FiniteMaxEnvelope := Z519_holds
theorem round136_Z520 : Z520_Localization := Z520_holds
theorem round136_Z521 : Z521_PriceOfEffectivization := Z521_holds

end GoldbachATG.Rounds.Round136
