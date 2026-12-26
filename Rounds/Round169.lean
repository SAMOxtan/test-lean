/-
  Round169.lean — Deep Study 169 ledger and kernel certificates.

  THE EXACT COST-CONSERVATION IDENTITY, THE GENERIC MANN
  INCLUSION-EXCLUSION MACHINE, AND THE EXACT AMPLIFICATION BARRIER.
  168.B and 168.C are now COROLLARIES of one exact equality; the
  generic Mann machine has a NON-VACUOUS premise; `excCount115` gets
  a NEW unconditional bound by the exact obstruction mass; and the
  amplification barrier is QUANTIFIED EXACTLY. NO new interface
  theorem about the conjecture, NO new shadow model, NO new target
  Iff, NO new bound ON THE TARGET.
  chi FLAT at 75 (100*156/207 = 75 Nat division); measured by decide,
  NOT copied from any template; P RISES to 156.
-/
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.ReflectionOdd164
import Rounds.Round168

namespace GoldbachATG.Rounds.Round169

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ExceptionBridge115
open GoldbachATG.PrimeDensity117
open GoldbachATG.ExactAccounting119
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.PairRegion167
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round168

set_option maxRecDepth 100000

def chain169_real : List Nat := chain168_real ++ [168]
def forward169 : List Nat := forward168

theorem chain169_real_length : chain169_real.length = 169 := by native_decide
theorem forward169_length : forward169.length = 19 := by native_decide

def Z640_CostConservation : Prop :=
  (∀ (A B : Nat → Bool) (m : Nat),
      prefix169 A m + prefix169 (fun i => B (m - i)) m +
        neitherSum169 A B m = (m + 1) + convSum169 A B m) ∧
  (∀ (A B : Nat → Bool) (m : Nat),
      prefix169 A m + prefix169 (fun i => B (m - i)) m ≤
        (m + 1) + convSum169 A B m) ∧
  (∀ N, (N + 1) + CoreAttack112.rC N = boxEnergy168 N + neither169 N) ∧
  (∀ N, N + 2 ≤ boxEnergy168 N → 0 < CoreAttack112.rC N) ∧
  (∀ N, CoreAttack112.rC N = 0 → boxEnergy168 N ≤ N + 1) ∧
  FrontierCertificates169

theorem Z640_holds : Z640_CostConservation := by
  exact ⟨cost_identity_generic169, mann_inclusion_exclusion169,
    exact_cost_identity169, box_cover_from_cost169,
    box_defect_from_cost169, certificates169⟩

def Z641_Barrier : Prop :=
  (∀ N, excCount115 N ≤ neitherMass169 N) ∧
  (∀ N, neitherMass169 N + 2 * piMass169 N =
      containerMass169 N + rcMass169 N) ∧
  (∀ N, 2 * piMass169 N ≤ containerMass169 N + rcMass169 N) ∧
  (∀ N, boxEnergy168 N ≤ N + 1 → CoreAttack112.rC N ≤ neither169 N) ∧
  (∀ N, 0 < neither169 N →
      ∃ a, a ≤ N ∧ CoreAttack112.primeB a = false ∧
        CoreAttack112.primeB (N - a) = false)

theorem Z641_holds : Z641_Barrier := by
  exact ⟨excCount_le_neitherMass169, cost_conservation_mass169,
    amplification_barrier169, rC_le_neither_in_flat169,
    neither_witness169⟩

theorem round169_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round169_thm2 : Frontier169 := frontier169_compiles

theorem round169_thm3 :
    chain169_real.length = 169 /\
    forward169.length = 19 /\
    claims169.length = 207 /\ provedCount169 status169 = 156 /\
    frontierSize169 status169 = 51 /\ closureNum169 status169 = 75 /\
    history169.length = 164 /\
    provedCount169 status169 + frontierSize169 status169 = claims169.length := by
  exact ⟨chain169_real_length, forward169_length, by decide,
    progress169_proved, progress169_frontier, progress169_closure,
    progress169_history, progress169_partition⟩

def probe169 : List Nat :=
  [neither169 10, neither169 20, neitherMass169 20,
   piMass169 20, rcMass169 20, containerMass169 20,
   excCount115 30, convSum169 primeSet169 primeSet169 10]

theorem probe169_value : probe169 = [6, 9, 85, 91, 36, 231, 1, 3] := by native_decide

end GoldbachATG.Rounds.Round169
