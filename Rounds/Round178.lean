/-
  Round178.lean — Deep Study 178 ledger: FORWARD AND BACKWARD
  ANALYSIS CLOSED AT THE TOWER BASE. NOT another barrier, NOT a
  shadow / target Iff / bound on the target / analytic input;
  it is a genuine four-way constructive equivalence with explicit
  rates plus the exact dyadic split of the 148/176 amplifier.
  P RISES to 165; chi FLAT at 76 (100*165/216 = 76 by Nat
  division), measured by decide, NOT copied from any template.
-/
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Ledge113
import Rounds.Round177

namespace GoldbachATG.Rounds.Round178

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.CoverageRadius125
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExcursionInjection144
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.FiniteObservationDepth172
open GoldbachATG.CutSeparability171
open GoldbachATG.CauchyTautology170
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round177

set_option maxRecDepth 100000

def chain178_real : List Nat := chain177_real ++ [177]
def forward178 : List Nat := forward177

theorem chain178_real_length : chain178_real.length = 178 := by native_decide
theorem forward178_length : forward178.length = 19 := by native_decide

def Z650_BaseClosure : Prop :=
  (∀ K, halfCount131 0 K = m123 (K + 1) (crtPoint123 0 K)) ∧
  (∀ k A, e148 0 k (A + 1) =
    e148 0 k A + twoErrorGain176 0 k A) ∧
  (∀ k A, 0 < twoErrorGain176 0 k A → 0 < e148 0 k (A + 1)) ∧
  (∀ k, 0 < e148 0 k 0 →
    (∀ A, 0 < twoErrorGain176 0 k A) → ∀ A, 0 < e148 0 k A) ∧
  (eventualHalfCount150 0 → Result2) ∧
  (Result2 → eventualHalfCount150 0) ∧
  (Result2 ↔ uniformLossDeficit150 0) ∧
  (Result2 ↔ E148Matrix178) ∧
  (uniformLossDeficit150 0 ↔ E148Matrix178) ∧
  (∀ K, crtPoint123 1 K = 6 * (K + 1)) ∧
  (∃ N, IsEven N ∧ 6 ≤ N ∧ ∀ K, N ≠ crtPoint123 1 K) ∧
  BaseStatement178 ∧ BaseCertificates178 ∧ Frontier178

theorem Z650_holds : Z650_BaseClosure := by
  exact ⟨halfCount_zero_spec178, e148_split178,
    squeeze_gives_e148_next178, squeeze_allA_gives_e178,
    eventual_halfCount_zero_gives_result2_178,
    result2_gives_eventual_halfCount_zero_178,
    result2_iff_uniform_loss_deficit_zero178,
    result2_iff_e148_matrix178,
    uniform_loss_deficit_zero_iff_matrix178,
    crt1_exact178, upper_layer_misses_evens178,
    ⟨halfCount_zero_spec178, e148_split178,
      squeeze_allA_gives_e178,
      eventual_halfCount_zero_gives_result2_178,
      result2_gives_eventual_halfCount_zero_178,
      result2_iff_uniform_loss_deficit_zero178,
      result2_iff_e148_matrix178,
      upper_layer_misses_evens178, certificates178⟩,
    certificates178, frontier178_compiles⟩

theorem round178_thm1 : Frontier178 := frontier178_compiles

theorem round178_thm2 :
    chain178_real.length = 178 /\
    forward178.length = 19 /\
    claims178.length = 216 /\ provedCount178 status178 = 165 /\
    frontierSize178 status178 = 51 /\ closureNum178 status178 = 76 /\
    history178.length = 173 /\
    provedCount178 status178 + frontierSize178 status178 = claims178.length := by
  exact ⟨chain178_real_length, forward178_length, by decide,
    progress178_proved, progress178_frontier, progress178_closure,
    progress178_history, progress178_partition⟩

/-- All values measured in `dr178/check.py` BEFORE being stated. -/
def probe178 : List Nat :=
  [halfCount131 0 2, e148 0 2 0, e148 0 2 1, e148 0 2 2,
   e148 0 2 3, twoErrorGain176 0 2 2, loss148 0 2 2,
   twoPow148 2, legCount144 3, CoreAttack112.rC 8,
   CoreAttack112.rC 12, orbitRep113 12, crtPoint123 0 3]

theorem probe178_value :
    probe178 = [1, 1, 2, 3, 6, 3, 1, 4, 1, 2, 2, 1, 8] := by native_decide

end GoldbachATG.Rounds.Round178
