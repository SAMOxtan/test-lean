/-
  Round173.lean — Deep Study 173 ledger and kernel certificates.

  THE REFLECTION INVOLUTION, THE DIAGONAL PARITY LAW, AND THE
  INSUFFICIENCY OF THE ONE PRIME-SENSITIVE BIT. NO new interface
  theorem about the conjecture, NO new shadow model, NO new target
  Iff, NO new bound ON THE TARGET. chi FLAT at 75
  (100*160/211 = 75 Nat division); measured by decide, NOT copied
  from any template; P RISES to 160.
-/
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.FiniteObservationDepth172
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import Rounds.Round172

namespace GoldbachATG.Rounds.Round173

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
open GoldbachATG.CutSeparability171
open GoldbachATG.FiniteObservationDepth172
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round172

set_option maxRecDepth 100000

def chain173_real : List Nat := chain172_real ++ [172]
def forward173 : List Nat := forward172

theorem chain173_real_length : chain173_real.length = 173 := by native_decide
theorem forward173_length : forward173.length = 19 := by native_decide

def Z647_DiagonalOrbit : Prop :=
  (∀ (g : Nat → Nat) (m : Nat),
      sumRange166 (fun j => g (m - 1 - j)) m = sumRange166 g m) ∧
  (∀ (f : Nat → Nat) (m : Nat), (∀ i, f i ≤ 1) →
      cauchy170 f f (2 * m) =
        2 * sumRange166 (fun a => f a * f (2 * m - a)) m + f m) ∧
  (∀ (A : Nat → Bool) (m : Nat), conv170 A (2 * m) % 2 = P170 A m) ∧
  (∀ (A : Nat → Bool) (m : Nat),
      neither170 A (2 * m) % 2 = 1 - P170 A m) ∧
  (∀ (A : Nat → Bool) (m : Nat),
      neither170 A (2 * m) = 0 → P170 A m = 1) ∧
  (∀ m, 1 ≤ m → neither170 (diagOnly173 m) (2 * m) = 2 * m) ∧
  DiagonalInsufficiencyStatement173 ∧
  PrimeDiagonalStatement173 ∧
  DiagonalOrbitStatement173 ∧
  FrontierCertificates173

theorem Z647_holds : Z647_DiagonalOrbit := by
  exact ⟨sumRange166_reverse173,
    cauchy_orbit_even173, conv_parity_even173, neither_parity_even173,
    diagonal_necessity173, diagOnly_neither_exact173,
    diagonal_bit_insufficient173, prime_diagonal_invariant173,
    ⟨cauchy_orbit_even173, cauchy_orbit_odd173,
      conv_parity_even173, conv_parity_odd173,
      neither_parity_even173, neither_parity_odd173,
      diagonal_necessity173, diagonal_bit_insufficient173,
      prime_diagonal_invariant173, certificates173⟩,
    certificates173⟩

theorem round173_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round173_thm2 : Frontier173 := frontier173_compiles

theorem round173_thm3 :
    chain173_real.length = 173 /\
    forward173.length = 19 /\
    claims173.length = 211 /\ provedCount173 status173 = 160 /\
    frontierSize173 status173 = 51 /\ closureNum173 status173 = 75 /\
    history173.length = 168 /\
    provedCount173 status173 + frontierSize173 status173 = claims173.length := by
  exact ⟨chain173_real_length, forward173_length, by decide,
    progress173_proved, progress173_frontier, progress173_closure,
    progress173_history, progress173_partition⟩

def probe173 : List Nat :=
  [conv170 primeSet169 4, neither170 primeSet169 4,
   conv170 primeSet169 8, neither170 primeSet169 8,
   conv170 primeSet169 10, neither170 primeSet169 10,
   neither170 (diagOnly173 2) 4, neither170 (half172 2) 4,
   conv170 (diagOnly173 1) 2, neither170 (diagOnly173 1) 2,
   P170 primeSet169 2, P170 primeSet169 11]

theorem probe173_value :
    probe173 = [1, 2, 2, 3, 3, 6, 4, 0, 1, 2, 1, 1] := by native_decide

end GoldbachATG.Rounds.Round173
