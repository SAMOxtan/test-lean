/-
  Round171.lean — Deep Study 171 ledger and kernel certificates.

  THE CUT SEPARABILITY THEOREM: one-letter cut observations are
  BLIND to the exact obstruction coefficient (minimal certificate
  at N=2); the two-letter cross/internal decomposition DETERMINES
  it; a NON-VACUOUS faithfulness condition gives a pure cut-level
  cover criterion. NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new bound ON THE
  TARGET. chi FLAT at 75 (100*158/209 = 75 Nat division); measured
  by decide, NOT copied from any template; P RISES to 158.
-/
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import Rounds.Round170

namespace GoldbachATG.Rounds.Round171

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round170

set_option maxRecDepth 100000

def chain171_real : List Nat := chain170_real ++ [170]
def forward171 : List Nat := forward170

theorem chain171_real_length : chain171_real.length = 171 := by native_decide
theorem forward171_length : forward171.length = 19 := by native_decide

def Z644_CutVocabulary : Prop :=
  (∀ (A c : Nat → Bool) (N : Nat),
      cutObsL171 A c N + cutObsR171 A c N = prefix170 A N) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      cutCross171 A c N + cutInner171 A c N = conv170 A N) ∧
  (∀ (c : Nat → Bool) (N a : Nat),
      crossInd171 (cutCompl171 c) N a = crossInd171 c N a) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      cutCross171 A (cutCompl171 c) N = cutCross171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      cutInner171 A (cutCompl171 c) N = cutInner171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      neither170 A N = (N + 1) + cutCross171 A c N + cutInner171 A c N -
        2 * (cutObsL171 A c N + cutObsR171 A c N)) ∧
  (∀ (A c : Nat → Bool) (N : Nat),
      2 * prefix170 A N ≤ (N + 1) + cutCross171 A c N + cutInner171 A c N) ∧
  FrontierCertificates171

theorem Z644_holds : Z644_CutVocabulary := by
  exact ⟨cut_obs_split171, cut_conv_split171, crossInd_compl171,
    cut_cross_complement_invariant171, cut_inner_complement_invariant171,
    two_letter_determines_slack171, cut_level_barrier171, certificates171⟩

def Z645_Separability : Prop :=
  BlindnessStatement171 ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutFaithful171 A c N →
      conv170 A N = cutCross171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutFaithful171 A c N →
      neither170 A N = (N + 1) + cutCross171 A c N - 2 * prefix170 A N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutFaithful171 A c N →
      2 * prefix170 A N ≤ (N + 1) + cutCross171 A c N) ∧
  (∀ (A c : Nat → Bool) (N : Nat), cutFaithful171 A c N →
      (neither170 A N = 0 ↔ cutCross171 A c N + (N + 1) = 2 * prefix170 A N))

theorem Z645_holds : Z645_Separability := by
  exact ⟨one_letter_blind171, faithful_conv_eq_cross171,
    faithful_slack_formula171, faithful_barrier171,
    faithful_cover_criterion171⟩

theorem round171_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round171_thm2 : Frontier171 := frontier171_compiles

theorem round171_thm3 :
    chain171_real.length = 171 /\
    forward171.length = 19 /\
    claims171.length = 209 /\ provedCount171 status171 = 158 /\
    frontierSize171 status171 = 51 /\ closureNum171 status171 = 75 /\
    history171.length = 166 /\
    provedCount171 status171 + frontierSize171 status171 = claims171.length := by
  exact ⟨chain171_real_length, forward171_length, by decide,
    progress171_proved, progress171_frontier, progress171_closure,
    progress171_history, progress171_partition⟩

def probe171 : List Nat :=
  [cutObsL171 blindA171 blindCut171 2, cutObsR171 blindA171 blindCut171 2,
   prefix170 blindA171 2, conv170 blindA171 2, neither170 blindA171 2,
   cutInner171 blindA171 blindCut171 2,
   conv170 blindB171 2, neither170 blindB171 2,
   cutCross171 faithfulA171 faithfulCut171 2,
   neither170 faithfulA171 2, neither170 primeSet169 10]

theorem probe171_value :
    probe171 = [1, 0, 1, 1, 2, 1, 0, 1, 2, 1, 6] := by native_decide

end GoldbachATG.Rounds.Round171
