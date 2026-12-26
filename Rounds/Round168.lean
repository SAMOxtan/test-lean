/-
  Round168.lean — Deep Study 168 ledger and kernel certificates.

  THE ATG–MANN–LORENTZ UNIFORM BOX MACHINE: a constructive
  amplification functional, a finite pigeonhole solution creator,
  the FIRST unconditional structural constraint on excCount115, and
  the REDUCTION of the residual obstruction to a finite decidable
  uniformity condition (which feeds the existing 166 bridge to
  Result2). NO new interface theorem about the conjecture, NO new
  shadow model, NO new target Iff, NO new certificate family, NO new
  bound ON THE TARGET.
  chi FLAT at 75 (100*155/206 = 75 Nat division); measured by decide,
  NOT copied from any template; P RISES to 155.
-/
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.ReflectionOdd164
import Rounds.Round167

namespace GoldbachATG.Rounds.Round168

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round167

set_option maxRecDepth 100000

def chain168_real : List Nat := chain167_real ++ [167]
def forward168 : List Nat := forward167

theorem chain168_real_length : chain168_real.length = 168 := by native_decide
theorem forward168_length : forward168.length = 19 := by native_decide

def Z638_UniformBox : Prop :=
  (∀ N, boxX168 N = boxEnergy168 N) ∧
  (∀ N, CoreAttack112.rC N = 0 → boxEnergy168 N ≤ N + 1) ∧
  (∀ N, N + 2 ≤ boxEnergy168 N → 0 < CoreAttack112.rC N) ∧
  (∀ N, excCount115 N ≤ boxFlat168 N) ∧
  (∀ g, BoxCover168 g → gapCount119 g = 1) ∧
  (∀ N, boxSurplus168 (N + 1) ≤ boxSurplus168 N + 1) ∧
  FrontierCertificates168

theorem Z638_holds : Z638_UniformBox := by
  exact ⟨boxX_eq_boxEnergy168, box_defect168, box_cover168,
    excCount_le_boxFlat168, boxCover_gapCount_one168,
    boxSurplus_succ_le168, certificates168⟩

def Z639_Amplification : Prop :=
  (∀ (b N : Nat), N + 2 ≤ windowX168 b N →
      0 < CoreAttack112.rC (2 * b + N)) ∧
  (∀ (B N : Nat), sumRange166 (fun _ => N + 2) (B + 1) ≤ boxSup168 B N →
      ∃ b, b ≤ B ∧ 0 < CoreAttack112.rC (2 * b + N)) ∧
  (∀ (B N : Nat), boxSup168 B N ≤ boxSup168 (B + 1) N) ∧
  (∀ N, boxEnergy168 (N + 1) ≤ boxEnergy168 N + 2)

theorem Z639_holds : Z639_Amplification := by
  exact ⟨windowX_cover168, boxSup_amplification168,
    boxSup_mono168, boxEnergy_step_le_two168⟩

theorem round168_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round168_thm2 : Frontier168 := frontier168_compiles

theorem round168_thm3 :
    chain168_real.length = 168 /\
    forward168.length = 19 /\
    claims168.length = 206 /\ provedCount168 status168 = 155 /\
    frontierSize168 status168 = 51 /\ closureNum168 status168 = 75 /\
    history168.length = 163 /\
    provedCount168 status168 + frontierSize168 status168 = claims168.length := by
  exact ⟨chain168_real_length, forward168_length, by decide,
    progress168_proved, progress168_frontier, progress168_closure,
    progress168_history, progress168_partition⟩

def probe168 : List Nat :=
  [boxEnergy168 10, boxEnergy168 30, boxFlat168 30,
   windowX168 2 4, boxSup168 3 6, excCount115 60]

theorem probe168_value : probe168 = [8, 20, 31, 6, 28, 1] := by native_decide

end GoldbachATG.Rounds.Round168
