/-
  Round121.lean — Deep Study 121 (Study #121, round file #109).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation. The round proves the exact union-of-certificates
  structure on the TRUE counter `rC`, the sharpest exception bound in
  the corpus, and a PROVED self-correction of Study 120's linear
  obstruction (CRT saturation).

  Sources: user's local ATG papers and the green corpus
  (dr121/fine_reading.md); 118/119/120 licences retained. All-English
  dr121/result.md; Chinese (1)-(7) summary; TWO output products.
  No new axioms, no Classical.choice, no sorry, no Mathlib.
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
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round121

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain121_real : List Nat := List.range 121
theorem chain121_real_length : chain121_real.length = 121 := by decide
def forward121 : List Nat := List.range 19
theorem forward121_length : forward121.length = 19 := by decide

/- ---------- Z458-Z461 ---------- -/

def Z458_UnionStructure : Prop :=
  (∀ N, overlapAt121 N = shiftAt120 N * diag113 N) ∧
  (∀ N, overlapAt121 N ≤ shiftAt120 N) ∧
  (∀ N, overlapAt121 N ≤ diag113 N) ∧
  (∀ X, overlapCount121 X ≤ diagSum116 X) ∧
  (∀ N, shiftAt120 N + diag113 N ≤ certEvenStep119 N + overlapAt121 N) ∧
  (∀ X, shiftCount120 X + diagSum116 X ≤
        certEvenCount119 X + overlapCount121 X) ∧
  (∀ X, certLower121 X ≤ certEvenCount119 X)

theorem Z458_holds : Z458_UnionStructure := by
  exact ⟨overlapAt_eq_mul121, overlapAt_le_shift121, overlapAt_le_diag121,
         overlapCount_le_diagSum121, union_bound_point121,
         union_bound_prefix121, certLower_le_cert121⟩

def Z459_SharperBound : Prop :=
  (∀ X, excCount115 X ≤ unionBound121 X) ∧
  (unionBound121 64 < evenCount119 64 - piCount117 62) ∧
  (unionBound121 64 = 14 ∧ certLower121 64 = 20 ∧
   overlapCount121 64 = 8 ∧ diagSum116 64 = 11) ∧
  (∀ X, 5 ≤ X → shiftCount120 X + 1 = piCount117 (X - 2)) ∧
  (∀ X, 5 ≤ X →
      (evenCount119 X - piCount117 (X - 2)) - unionBound121 X =
        diagSum116 X - overlapCount121 X - 2) ∧
  probe121 = [1, 1, 8, 17, 11, 20, 14, 15, 31, 1, 18, 11]

theorem Z459_holds : Z459_SharperBound := by
  refine ⟨excCount_union_bound121, union_improves120_121.1, ?_,
          shiftCount_eq_pi121, improvement_exact121, probe121_value⟩
  native_decide

def Z460_OverlapArithmetic : Prop :=
  (∀ N, overlapAt121 N = 1 →
      CoreAttack112.primeB (N / 2) = true ∧
      CoreAttack112.primeB (2 * (N / 2) - 3) = true) ∧
  (∀ p, 7 ≤ p → CoreAttack112.primeB p = true → p % 5 = 4 →
      CoreAttack112.primeB (2 * p - 3) = false) ∧
  (∀ X, 5 ≤ X → shiftAt120 (X + 1) = step117 (X - 2)) ∧
  (overlapAt121 6 = 1 ∧ overlapAt121 14 = 1 ∧
   overlapCount121 64 = 8 ∧ unionBound121 64 = 14)

theorem Z460_holds : Z460_OverlapArithmetic := by
  refine ⟨overlap_prime_pair121, overlap_mod5_excluded121,
         shiftAt_eq_step121, ?_⟩
  native_decide

theorem round121_head_certificate : head_certificate121 := head_certificate121

def Z461_CrtSaturation : Prop :=
  (∀ X, 3 * (piCount117 (X - 2) + piCount117 (X / 2 + 1)) ≤ 2 * X + 42) ∧
  (¬ (∀ X, 20 ≤ X →
        X ≤ 6 * (evenCount119 X - piCount117 (X - 2) -
                 piCount117 (X / 2 + 1) + 2) + 23)) ∧
  Frontier121 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  closureNum121 status121 = 67

theorem Z461_holds : Z461_CrtSaturation := by
  exact ⟨crt_saturation121, no_linear_obstruction_after_union121,
         frontier121_compiles, result2_iff_certFull119,
         result2_iff_gap_plateau119, progress121_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round121_thm1 :
    (∀ N, overlapAt121 N = shiftAt120 N * diag113 N) ∧
    (∀ N, shiftAt120 N + diag113 N ≤ certEvenStep119 N + overlapAt121 N) ∧
    (∀ X, shiftCount120 X + diagSum116 X ≤
          certEvenCount119 X + overlapCount121 X) := by
  exact ⟨overlapAt_eq_mul121, union_bound_point121, union_bound_prefix121⟩

theorem round121_thm2 :
    (∀ X, certLower121 X ≤ certEvenCount119 X) ∧
    (∀ X, excCount115 X ≤ unionBound121 X) ∧
    (unionBound121 64 < evenCount119 64 - piCount117 62) := by
  exact ⟨certLower_le_cert121, excCount_union_bound121,
         union_improves120_121.1⟩

theorem round121_thm3 :
    (∀ N, overlapAt121 N = 1 →
        CoreAttack112.primeB (N / 2) = true ∧
        CoreAttack112.primeB (2 * (N / 2) - 3) = true) ∧
    (∀ p, 7 ≤ p → CoreAttack112.primeB p = true → p % 5 = 4 →
        CoreAttack112.primeB (2 * p - 3) = false) ∧
    (∀ X, 5 ≤ X → shiftAt120 (X + 1) = step117 (X - 2)) := by
  exact ⟨overlap_prime_pair121, overlap_mod5_excluded121,
         shiftAt_eq_step121⟩

theorem round121_thm4 :
    (∀ X, 5 ≤ X → shiftCount120 X + 1 = piCount117 (X - 2)) ∧
    (∀ X, 5 ≤ X →
        (evenCount119 X - piCount117 (X - 2)) - unionBound121 X =
          diagSum116 X - overlapCount121 X - 2) := by
  exact ⟨shiftCount_eq_pi121, improvement_exact121⟩

theorem round121_thm5 :
    (∀ X, 3 * (piCount117 (X - 2) + piCount117 (X / 2 + 1)) ≤ 2 * X + 42) ∧
    (¬ (∀ X, 20 ≤ X →
          X ≤ 6 * (evenCount119 X - piCount117 (X - 2) -
                   piCount117 (X / 2 + 1) + 2) + 23)) := by
  exact ⟨crt_saturation121, no_linear_obstruction_after_union121⟩

theorem round121_thm6 : Frontier121 := frontier121_compiles

theorem round121_thm7 : Z458_UnionStructure ∧ Z459_SharperBound ∧
    Z460_OverlapArithmetic ∧ Z461_CrtSaturation := by
  exact ⟨Z458_holds, Z459_holds, Z460_holds, Z461_holds⟩

theorem round121_thm8 :
    chain121_real.length = 121 /\ forward121.length = 19 /\
    claims121.length = 159 /\ provedCount121 status121 = 108 /\
    frontierSize121 status121 = 51 /\ closureNum121 status121 = 67 /\
    history121.length = 116 /\
    provedCount121 status121 + frontierSize121 status121 = claims121.length := by
  exact ⟨chain121_real_length, forward121_length, by decide,
         progress121_proved, progress121_frontier, progress121_closure,
         progress121_history, progress121_partition⟩

/- ---------- Explicit mirrors ---------- -/
theorem round121_union : Z458_UnionStructure := Z458_holds
theorem round121_bound : Z459_SharperBound := Z459_holds
theorem round121_overlap : Z460_OverlapArithmetic := Z460_holds
theorem round121_saturation : Z461_CrtSaturation := Z461_holds
theorem round121_frontier_compiles : Frontier121 := frontier121_compiles
theorem round121_Z458 : Z458_UnionStructure := Z458_holds
theorem round121_Z459 : Z459_SharperBound := Z459_holds
theorem round121_Z460 : Z460_OverlapArithmetic := Z460_holds
theorem round121_Z461 : Z461_CrtSaturation := Z461_holds

end GoldbachATG.Rounds.Round121
