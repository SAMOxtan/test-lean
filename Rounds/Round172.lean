/-
  Round172.lean — Deep Study 172 ledger and kernel certificates.

  THE FINITE-OBSERVATION DEPTH BARRIER: every FIXED depth of cut
  observation is BLIND to the unbounded-depth cover decision;
  the prime-complement structural input is MEASURED, not assumed.
  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new bound ON THE TARGET. chi FLAT
  at 75 (100*159/210 = 75 Nat division); measured by decide, NOT
  copied from any template; P RISES to 159.
-/
import GoldbachATG.FiniteObservationDepth172
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import Rounds.Round171

namespace GoldbachATG.Rounds.Round172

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round171

set_option maxRecDepth 100000

def chain172_real : List Nat := chain171_real ++ [171]
def forward172 : List Nat := forward171

theorem chain172_real_length : chain172_real.length = 172 := by native_decide
theorem forward172_length : forward172.length = 19 := by native_decide

def Z646_FiniteObservation : Prop :=
  (∀ (A B c : Nat → Bool) (N : Nat),
      obsAt172 A c N = obsAt172 B c N -> neither170 A N = neither170 B N) ∧
  (∀ (A B c : Nat → Bool) (N : Nat), prefixAgree172 A B N ->
      obsAt172 A c N = obsAt172 B c N) ∧
  (∀ (A B : Nat → Bool) (K : Nat), prefixAgree172 A B K ->
      DepthBoundedObs172 A B K) ∧
  (∀ K, 0 < neither170 (half172 K) (2 * K + 2)) ∧
  (∀ K, neither170 (halfPlus172 K) (2 * K + 2) = 0) ∧
  DepthBlindnessStatement172 ∧
  FrontierCertificates172

theorem Z646_holds : Z646_FiniteObservation := by
  exact ⟨obsAt_determines_local_slack172,
    prefix_agree_gives_obs_agree172,
    prefixAgree_implies_depthBounded172,
    half_not_covered172, halfPlus_covers172,
    fixed_depth_blind172, certificates172⟩

theorem round172_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round172_thm2 : Frontier172 := frontier172_compiles

theorem round172_thm3 :
    chain172_real.length = 172 /\
    forward172.length = 19 /\
    claims172.length = 210 /\ provedCount172 status172 = 159 /\
    frontierSize172 status172 = 51 /\ closureNum172 status172 = 75 /\
    history172.length = 167 /\
    provedCount172 status172 + frontierSize172 status172 = claims172.length := by
  exact ⟨chain172_real_length, forward172_length, by decide,
    progress172_proved, progress172_frontier, progress172_closure,
    progress172_history, progress172_partition⟩

def probe172 : List Nat :=
  [neither170 (half172 2) 6, neither170 (halfPlus172 2) 6,
   prefix170 (half172 2) 6, prefix170 (halfPlus172 2) 6,
   neither170 primeCompl172 3, neither170 primeCompl172 10,
   prefix170 primeCompl172 10, conv170 primeCompl172 10,
   cutInner171 primeCompl172 primeCut172 8,
   neither170 primeSet169 10]

theorem probe172_value :
    probe172 = [1, 0, 3, 4, 0, 3, 7, 6, 1, 6] := by native_decide

end GoldbachATG.Rounds.Round172
