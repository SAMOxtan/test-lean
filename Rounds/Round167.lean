/-
  Round167.lean — Deep Study 167 ledger and kernel certificates.

  THE EXACT PRIME-PAIR REGION IDENTITY: `evenRCSum166 M =
  pairRect167 M`, a genuine THREE-fold finite Fubini / region-change
  identity proved by REAL induction. The cumulative mass is monotone
  while its layers are NOT; the diagonal layer of the pair region is
  EXACTLY `piCount117 (M+1)`, giving an INDEPENDENT SECOND proof path
  for 166's `orbitSum_ge_pi166`. `layerSum167 (2m) = 0` is EXACTLY a
  bounded UNIVERSAL on the same finite kernel-decidable domain on
  which 166 proved no-gap is a bounded EXISTENTIAL; at m >= 1 it is
  EXACTLY `excStep115 (2m) = 1`. NO new interface theorem about the
  conjecture, NO new shadow model, NO new target Iff, NO new
  certificate family, NO new bound ON THE TARGET.
  chi FLAT at 75 (100*154/205 = 75 Nat division); measured by decide,
  NOT copied from any template; P RISES to 154.
-/
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.ReflectionOdd164
import Rounds.Round166

namespace GoldbachATG.Rounds.Round167

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ExceptionBridge115
open GoldbachATG.PrimeDensity117
open GoldbachATG.ExactAccounting119
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.PairRegion167
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round166

set_option maxRecDepth 100000

def chain167_real : List Nat := chain166_real ++ [166]
def forward167 : List Nat := forward166

theorem chain167_real_length : chain167_real.length = 167 := by native_decide
theorem forward167_length : forward167.length = 19 := by native_decide

def Z636_PairRegion : Prop :=
  (∀ S, CoreAttack112.rC S = layerSum167 S) ∧
  (∀ M, evenRCSum166 M = pairByM167 M) ∧
  (∀ M, pairByM167 M = pairByPQ167 M) ∧
  (∀ M, pairByPQ167 M = pairRect167 M) ∧
  (∀ M, evenRCSum166 M = pairRect167 M) ∧
  (∀ M k, evenRCSum166 M ≤ evenRCSum166 (M + k)) ∧
  (∀ M, evenRCSum166 M = 2 * orbitSum166 M - evenDiagSum166 M) ∧
  FrontierCertificates167

theorem Z636_holds : Z636_PairRegion := by
  exact ⟨rC_eq_layerSum167, evenRCSum_eq_pairByM167,
    pairByM_eq_pairByPQ167, pairByPQ_eq_pairRect167,
    pair_region_identity167, evenRCSum166_mono167,
    evenRCSum_exact_form167, certificates167⟩

def Z637_QuantifierDuality : Prop :=
  (∀ m, layerSum167 (2 * m) = 0 ↔ ∀ p, p ≤ 2 * m →
      ¬ (CoreAttack112.primeB p = true ∧
          CoreAttack112.primeB (2 * m - p) = true)) ∧
  (∀ m, 0 < layerSum167 (2 * m) ↔ ∃ p, p ≤ 2 * m ∧
      CoreAttack112.primeB p = true ∧
      CoreAttack112.primeB (2 * m - p) = true) ∧
  (∀ m, 1 ≤ m → excStep115 (2 * m) =
      (if layerSum167 (2 * m) = 0 then 1 else 0)) ∧
  (∀ M, certEvenCount119 (2 * M) + excCount115 (2 * M) + 1 =
      evenCount119 (2 * M))

theorem Z637_holds : Z637_QuantifierDuality := by
  exact ⟨layer_zero_iff_bounded_forall167, layer_pos_iff_bounded_exists167,
    excStep_eq_zero_layer167, gap_support_partition167⟩

theorem round167_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round167_thm2 : Frontier167 := frontier167_compiles

theorem round167_thm3 :
    chain166_real.length = 166 /\
    forward167.length = 19 /\
    claims167.length = 205 /\ provedCount167 status167 = 154 /\
    frontierSize167 status167 = 51 /\ closureNum167 status167 = 75 /\
    history167.length = 162 /\
    provedCount167 status167 + frontierSize167 status167 = claims167.length := by
  exact ⟨chain166_real_length, forward167_length, by decide,
    progress167_proved, progress167_frontier, progress167_closure,
    progress167_history, progress167_partition⟩

def probe167 : List Nat :=
  [pairRect167 10, pairRect167 20, pairRect167 30,
   evenRCSum166 30, layerSum167 20, layerSum167 60]

theorem probe167_value : probe167 = [24, 78, 158, 158, 6, 12] := by native_decide

end GoldbachATG.Rounds.Round167
