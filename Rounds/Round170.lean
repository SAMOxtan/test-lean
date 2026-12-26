/-
  Round170.lean — Deep Study 170 ledger and kernel certificates.

  THE ALGEBRAIC TAUTOLOGY THEOREM: bilinearity of the finite
  truncated Cauchy product, the generic conservation law for
  ARBITRARY 0/1 indicator sets, and the exact finite-type
  characterisation of the structural input. 169's barrier is
  re-proved by an INDEPENDENT FOURTH PATH from the algebraic layer,
  which proves it carries NO prime information. NO new interface
  theorem about the conjecture, NO new shadow model, NO new target
  Iff, NO new bound ON THE TARGET.
  chi FLAT at 75 (100*157/208 = 75 Nat division); measured by decide,
  NOT copied from any template; P RISES to 157.
-/
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.ReflectionOdd164
import Rounds.Round169

namespace GoldbachATG.Rounds.Round170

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
open GoldbachATG.CauchyTautology170
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round169

set_option maxRecDepth 100000

def chain170_real : List Nat := chain169_real ++ [169]
def forward170 : List Nat := forward169

theorem chain170_real_length : chain170_real.length = 170 := by native_decide
theorem forward170_length : forward170.length = 19 := by native_decide

def Z642_CauchyAlgebra : Prop :=
  (∀ (f1 f2 g : Nat → Nat) (N : Nat),
      cauchy170 (fun a => f1 a + f2 a) g N =
        cauchy170 f1 g N + cauchy170 f2 g N) ∧
  (∀ (f g1 g2 : Nat → Nat) (N : Nat),
      cauchy170 f (fun a => g1 a + g2 a) N =
        cauchy170 f g1 N + cauchy170 f g2 N) ∧
  (∀ (f g : Nat → Nat) (N : Nat), cauchy170 f g N = cauchy170 g f N) ∧
  (∀ (f : Nat → Nat) (N : Nat),
      cauchy170 f (fun _ => 1) N = sumRange166 f (N + 1)) ∧
  (∀ N, cauchy170 (fun _ => 1) (fun _ => 1) N = N + 1) ∧
  (∀ x y : Nat, x ≤ 1 → y ≤ 1 →
      (1 - x) * (1 - y) + x + y = 1 + x * y) ∧
  FrontierCertificates170

theorem Z642_holds : Z642_CauchyAlgebra := by
  exact ⟨cauchy_add_left170, cauchy_add_right170, cauchy_comm170,
    cauchy_one_right170, cauchy_one_one170,
    bool_complement_product170, certificates170⟩

def Z643_Tautology : Prop :=
  (∀ (A : Nat → Bool) (N : Nat),
      neither170 A N + 2 * prefix170 A N = (N + 1) + conv170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neitherMass170 A N + 2 * prefixMass170 A N =
        containerMass170 N + convMass170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      2 * prefixMass170 A N ≤ containerMass170 N + convMass170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neither170 A (N + 1) = 0 ↔
        neitherMass170 A (N + 1) = neitherMass170 A N) ∧
  (∀ (A : Nat → Bool) (N : Nat),
      neither170 A N = 0 ↔
        ∀ a, a ≤ N → P170 A a = 1 ∨ P170 A (N - a) = 1) ∧
  (∀ N, 2 * piMass169 N ≤ containerMass169 N + rcMass169 N)

theorem Z643_holds : Z643_Tautology := by
  exact ⟨algebraic_tautology170, generic_conservation170,
    generic_barrier170, slack_step_zero_iff_no_change170,
    neither_zero_iff_cover170, tautology_recovers_169barrier⟩

theorem round170_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round170_thm2 : Frontier170 := frontier170_compiles

theorem round170_thm3 :
    chain170_real.length = 170 /\
    forward170.length = 19 /\
    claims170.length = 208 /\ provedCount170 status170 = 157 /\
    frontierSize170 status170 = 51 /\ closureNum170 status170 = 75 /\
    history170.length = 165 /\
    provedCount170 status170 + frontierSize170 status170 = claims170.length := by
  exact ⟨chain170_real_length, forward170_length, by decide,
    progress170_proved, progress170_frontier, progress170_closure,
    progress170_history, progress170_partition⟩

def probe170 : List Nat :=
  [prefix170 primeSet169 10, conv170 primeSet169 10,
   neither170 primeSet169 10, neither170 primeSet169 3,
   prefixMass170 primeSet169 20, neitherMass170 primeSet169 20,
   convMass170 primeSet169 20, containerMass170 20,
   conv170 allTrue170 10, neither170 allFalse170 10]

theorem probe170_value :
    probe170 = [4, 3, 6, 0, 91, 85, 36, 231, 11, 11] := by native_decide

end GoldbachATG.Rounds.Round170
