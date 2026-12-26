/-
  Round159.lean — Deep Study 159 ledger and kernel certificates.

  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family on the target,
  NO new bound ON THE TARGET. Records the ALIGNED BLOCK-JUMP algebra,
  the SUM-OF-JUMPS theorem, the EXACT LOCALISATION IFF of a global
  congruence, the BLOCK DICHOTOMY, the placement of the invariant
  on the MISS gauge, the budget-closes-frontier theorem, the EXACT
  REDUCTION of the frontier to a p-block congruence at some
  alignment, and the EXPLICIT alignment-dependence witness.
  chi FLAT at 73 (100*146/197 = 73 Nat division); reported FLAT.
-/
import GoldbachATG.InvariantLocalization159
import GoldbachATG.ExistenceInvariant158
import GoldbachATG.UniversalGauge157
import GoldbachATG.GaugeConservation156
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round158

namespace GoldbachATG.Rounds.Round159

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round158

set_option maxRecDepth 100000

def chain159_real : List Nat := List.range 159
theorem chain159_real_length : chain159_real.length = 159 := by decide
def forward159 : List Nat := List.range 19
theorem forward159_length : forward159.length = 19 := by decide

/- ---------- Z614-Z617 ---------- -/

def Z614_AlignedJumpAlgebra : Prop :=
  (∀ P k p m, blockSum159 P k p m = jumpSum159 P k p m) ∧
  (∀ P k p i, alignedJump159 P k p i ≤ p) ∧
  (∀ P k p m, blockSum159 P k p (m + 1) =
    blockSum159 P k p m + alignedJump159 P k p m) ∧
  (∀ P k p, jumpSum159 P k p 0 = 0) ∧
  (∀ P k p m, jumpSum159 P k p (m + 1) =
    jumpSum159 P k p m + alignedJump159 P k p m) ∧
  (∀ P k p, 2 ≤ p →
    ((∀ m, p ∣ blockSum159 P k p m) ↔
      (∀ i, p ∣ alignedJump159 P k p i))) ∧
  (∀ P k p i, 1 ≤ p → p ∣ alignedJump159 P k p i →
    alignedJump159 P k p i = 0 ∨ alignedJump159 P k p i = p)

theorem Z614_holds : Z614_AlignedJumpAlgebra := by
  exact ⟨blockSum_eq_jumpSum159, alignedJump_le_p159,
         blockSum_succ159, jumpSum_zero159, jumpSum_succ159,
         congruence_localisation159, jump_dichotomy159⟩

def Z615_InvariantPlacementAndFrontier : Prop :=
  (∀ P k p S, 2 ≤ p →
    ((p ∣ S ∧ p ∣ genHit157 P k S) ↔
      (p ∣ S ∧ p ∣ genMiss157 P k S))) ∧
  (∀ P k p, 1 ≤ p →
    (∀ m, p ∣ blockSum159 P k p m) →
    (∀ m, blockSum159 P k p m < p) → genFrontier157 P) ∧
  (∀ P, genFrontier157 P ↔
    ∃ p, 2 ≤ p ∧ ∃ K,
      (∀ m, p ∣ blockSum159 P K p m) ∧
      (∀ m, blockSum159 P K p m < p)) ∧
  Derivation159 ∧
  Frontier159 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z615_holds : Z615_InvariantPlacementAndFrontier := by
  exact ⟨invariant_sits_on_miss159, congruence_budget_frontier159,
         frontier_iff_congruence_budget159, derivation159_compiles,
         frontier159_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

def Z616_AlignmentWitness : Prop :=
  allDivUpTo159 period4_159 0 2 8 = true ∧
  allDivUpTo159 period4_159 1 2 8 = false ∧
  allJumpsDivUpTo159 period4_159 0 2 8 = true ∧
  allJumpsDivUpTo159 period4_159 1 2 8 = false ∧
  (allDivUpTo159 period4_159 0 2 8 =
    allJumpsDivUpTo159 period4_159 0 2 8) ∧
  (allDivUpTo159 period4_159 1 2 8 =
    allJumpsDivUpTo159 period4_159 1 2 8) ∧
  alignedJump159 period4_159 0 2 1 = 2 ∧
  alignedJump159 period4_159 1 2 0 = 1 ∧
  blockSum159 period4_159 0 2 4 = 4 ∧
  blockSum159 period4_159 1 2 1 = 1

theorem Z616_holds : Z616_AlignmentWitness := by
  unfold Z616_AlignmentWitness
  native_decide

def Z617_NewWitnessCertificates : Prop :=
  (alignedJump159 period4_159 0 2 0 = 0) ∧
  (alignedJump159 period4_159 0 2 1 = 2) ∧
  (alignedJump159 period4_159 0 2 2 = 0) ∧
  (alignedJump159 period4_159 0 2 3 = 2) ∧
  (alignedJump159 period4_159 1 2 0 = 1) ∧
  (alignedJump159 period4_159 1 2 1 = 1) ∧
  (blockSum159 period4_159 0 2 4 = 4) ∧
  (blockSum159 period4_159 1 2 1 = 1) ∧
  (blockSum159 period4_159 1 2 4 = 4) ∧
  (jumpSum159 period4_159 0 2 4 = 4) ∧
  (jumpSum159 period4_159 1 2 4 = 4) ∧
  (allDivUpTo159 period4_159 0 2 8 = true) ∧
  (allDivUpTo159 period4_159 1 2 8 = false) ∧
  (allJumpsDivUpTo159 period4_159 0 2 8 = true) ∧
  (allJumpsDivUpTo159 period4_159 1 2 8 = false) ∧
  (alignedJump159 period4_159 0 2 1 ≤ 2) ∧
  (cubeLower158 4 1 = 8) ∧ (afBound2_158 7 3 8 = 7) ∧
  (twoPow148 3 = 8) ∧ (halfCount131 2 6 = 19) ∧
  (probe159 = [0, 2, 1, 1, 4, 1, 4, 8])

theorem Z617_holds : Z617_NewWitnessCertificates := by
  unfold Z617_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round159_thm1 : Frontier159 := frontier159_compiles
theorem round159_thm2 : Z614_AlignedJumpAlgebra := Z614_holds
theorem round159_thm3 : Z615_InvariantPlacementAndFrontier := Z615_holds
theorem round159_thm4 : Z616_AlignmentWitness := Z616_holds
theorem round159_thm5 : Z617_NewWitnessCertificates := Z617_holds

theorem round159_thm6 :
    chain158_real.length = 158 /\ forward158.length = 19 /\
    chain159_real.length = 159 /\ forward159.length = 19 /\
    claims159.length = 197 /\ provedCount159 status159 = 146 /\
    frontierSize159 status159 = 51 /\ closureNum159 status159 = 74 /\
    history159.length = 154 /\
    provedCount159 status159 + frontierSize159 status159 = claims159.length := by
  exact ⟨chain158_real_length, forward158_length,
         chain159_real_length, forward159_length, by decide,
         progress159_proved, progress159_frontier, progress159_closure,
         progress159_history, progress159_partition⟩

theorem round159_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round159_thm8 :
    closureNum158 status158 < closureNum159 status159 ∧
    closureNum159 status159 = 74 ∧
    frontierSize158 status158 = frontierSize159 status159 := by
  exact ⟨progress159_chi_rise, progress159_closure, progress159_flat_frontier⟩

theorem round159_localisation : Z614_AlignedJumpAlgebra := Z614_holds
theorem round159_reduction : Z615_InvariantPlacementAndFrontier := Z615_holds
theorem round159_alignment : Z616_AlignmentWitness := Z616_holds
theorem round159_certificates : Z617_NewWitnessCertificates := Z617_holds

end GoldbachATG.Rounds.Round159
