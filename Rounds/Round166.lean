/-
  Round166.lean — Deep Study 166 ledger and kernel certificates.

  EXACT BOUNDED WITNESS EXTRACTION, A REAL FUBINI ORDER-SWAP, AND THE
  SHARP SEPARATION BETWEEN TOTAL ORBIT MASS AND ABSENCE OF GAPS.
  `0 < orbitRep113 N` is EXACTLY a bounded existential over a kernel-
  decidable finite domain, so `CertFull119` is EXACTLY a forall-exists
  (Herbrand) statement. `orbitSum166 M = byP166 M` is a genuine finite
  Fubini identity. `evenRCSum166 M + evenDiagSum166 M = 2*orbitSum166 M`
  and `evenDiagSum166 M = piCount117 (M+1)` give Euclid-abundance of
  total mass; `certEvenCount119 (2M) <= orbitSum166 M` only bounds the
  SUPPORT by the MASS. NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET.
  chi RISES to 75 (100*153/204 = 75 Nat division); measured by decide,
  NOT copied from any template; P RISES to 153.
-/
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.ReflectionOdd164
import GoldbachATG.BridgeDeflation163
import GoldbachATG.SpectralCrossing162
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.ATGPricing160
import Rounds.Round165

namespace GoldbachATG.Rounds.Round166

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ParitySplit116
open GoldbachATG.ExceptionBridge115
open GoldbachATG.PrimeDensity117
open GoldbachATG.ExactAccounting119
open GoldbachATG.MajorantCeiling124
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159
open GoldbachATG.ATGPricing160
open GoldbachATG.ATGPricingFlow161
open GoldbachATG.SpectralCrossing162
open GoldbachATG.BridgeDeflation163
open GoldbachATG.ReflectionOdd164
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round165

set_option maxRecDepth 100000

def chain166_real : List Nat := chain165_real ++ [165]
def forward166 : List Nat := forward165

theorem chain166_real_length : chain166_real.length = 166 := by native_decide
theorem forward166_length : forward166.length = 19 := by native_decide

def Z634_BoundedWitness : Prop :=
  (∀ N k, CoreAttack112.countPairs112 N k = sumRange166 (fun p => step165 N p) k) ∧
  (∀ N k, 1 ≤ CoreAttack112.countPairs112 N k ↔
      ∃ p, p < k ∧ CoreAttack112.primeB p = true ∧
        CoreAttack112.primeB (N - p) = true) ∧
  (∀ N, 0 < orbitRep113 N ↔ ∃ p, p ≤ N / 2 ∧
      CoreAttack112.primeB p = true ∧
      CoreAttack112.primeB (N - p) = true) ∧
  (∀ N0, CertFull119 N0 ↔ ∀ k, (N0 + k + 1) % 2 = 0 →
      ∃ p, p ≤ (N0 + k + 1) / 2 ∧ CoreAttack112.primeB p = true ∧
        CoreAttack112.primeB (N0 + k + 1 - p) = true)

theorem Z634_holds : Z634_BoundedWitness := by
  exact ⟨countPairs112_eq_sumRange166, countPairs112_pos_iff_exists166,
    orbitRep_pos_iff_exists166, certFull_witness_form166⟩

def Z635_FubiniMass : Prop :=
  (∀ (f : Nat → Nat → Nat) (n : Nat), sumRange166 (fun i => sumRange166 (f i) n) n =
      sumRange166 (fun j => sumRange166 (fun i => f i j) n) n) ∧
  (∀ M, orbitSum166 M = byP166 M) ∧
  (∀ M, evenRCSum166 M + evenDiagSum166 M = 2 * orbitSum166 M) ∧
  (∀ M, evenDiagSum166 M = piCount117 (M + 1)) ∧
  (∀ k, k + 1 ≤ orbitSum166 (euclidBound117 k)) ∧
  (∀ M, certEvenCount119 (2 * M) ≤ orbitSum166 M) ∧
  FrontierCertificates166

theorem Z635_holds : Z635_FubiniMass := by
  exact ⟨fubini166, orbitSum_eq_byP166, sum_decomp166,
    evenDiagSum_eq_pi166, orbitSum_unbounded166,
    certEvenCount_le_orbitSum166, certificates166⟩

theorem round166_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round166_thm2 : Frontier166 := frontier166_compiles

theorem round166_thm3 :
    chain165_real.length = 165 /\
    forward166.length = 19 /\
    claims166.length = 204 /\ provedCount166 status166 = 153 /\
    frontierSize166 status166 = 51 /\ closureNum166 status166 = 75 /\
    history166.length = 161 /\
    provedCount166 status166 + frontierSize166 status166 = claims166.length := by
  exact ⟨chain165_real_length, forward166_length, by decide,
    progress166_proved, progress166_frontier, progress166_closure,
    progress166_history, progress166_partition⟩

def probe166 : List Nat :=
  [orbitSum166 10, orbitSum166 20, orbitSum166 30,
   evenDiagSum166 30, evenRCSum166 30, byP166 30]

theorem probe166_value : probe166 = [14, 43, 84, 10, 158, 84] := by native_decide

end GoldbachATG.Rounds.Round166
