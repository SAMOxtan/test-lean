/-
  Round165.lean — Deep Study 165 ledger and kernel certificates.

  THE EXACT REFLECTION DECOMPOSITION ON BOTH HALVES:
  `rC N + diag113 N = 2 * orbitRep113 N` for EVERY N, proved by REAL
  induction from a down-from-the-right reflection accumulator. The
  diagonal is the ONLY odd part of the ordered count; the residual is
  located in `orbitRep113` / `CertFull119` and is NOT removed.
  NO new interface theorem about the conjecture, NO new shadow model
  of the target, NO new target Iff, NO new certificate family, NO new
  bound ON THE TARGET.
  chi FLAT at 74 (100*152/203 = 74 Nat division); measured by decide,
  NOT copied from any template; P RISES to 152.
-/
import GoldbachATG.DiagonalEven165
import GoldbachATG.ReflectionOdd164
import GoldbachATG.BridgeDeflation163
import GoldbachATG.SpectralCrossing162
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.ATGPricing160
import Rounds.Round164

namespace GoldbachATG.Rounds.Round165

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ParitySplit116
open GoldbachATG.ExceptionBridge115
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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round164

set_option maxRecDepth 100000

def chain165_real : List Nat := chain164_real ++ [164]
def forward165 : List Nat := forward164

theorem chain165_real_length : chain165_real.length = 165 := by native_decide
theorem forward165_length : forward165.length = 19 := by native_decide

def Z632_DiagonalDecomposition : Prop :=
  (∀ N k, k ≤ N → step165 N k = step165 N (N - k)) ∧
  (∀ N a b, a + b ≤ N + 1 →
      CoreAttack112.countPairs112 N (a + b) =
        CoreAttack112.countPairs112 N a + downFrom165 N (N - a) b) ∧
  (∀ N, CoreAttack112.rC N + diag113 N = 2 * orbitRep113 N) ∧
  (∀ N, CoreAttack112.rC N % 2 = diag113 N)

theorem Z632_holds : Z632_DiagonalDecomposition := by
  exact ⟨(by intro N k hk; exact step_reflect165 N k hk),
    (by intro N a b h; exact count_split_reflect165 N a b h),
    rC_orbit_decomp165, rC_odd_iff_diag165⟩

def Z633_Residual : Prop :=
  (∀ N, CoreAttack112.countPairs112 N (N - N / 2) + diag113 N =
      CoreAttack112.countPairs112 N (N / 2 + 1)) ∧
  (∀ N, diag113 N ≤ CoreAttack112.rC N) ∧
  (∀ N, 0 < CoreAttack112.rC N ↔ 0 < orbitRep113 N) ∧
  (∀ N, N % 2 = 1 → 3 ≤ N →
      orbitRep113 N = oddPrimeStep164 N) ∧
  (∀ N0, CertFull119 N0 ↔
      ∀ k, (N0 + k + 1) % 2 = 0 → 0 < orbitRep113 (N0 + k + 1)) ∧
  FrontierCertificates165

theorem Z633_holds : Z633_Residual := by
  exact ⟨orbitRep_gap165, diag_le_rC165, rC_pos_iff_orbitRep165,
    (by intro N hodd hN; exact odd_orbitRep_is_step164 N hodd hN),
    certFull_orbitRep165,
    (by simpa [FrontierCertificates165] using certificates165)⟩

theorem round165_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round165_thm2 : Frontier165 := frontier165_compiles

theorem round165_thm3 :
    chain164_real.length = 164 /\
    forward165.length = 19 /\
    claims165.length = 203 /\ provedCount165 status165 = 152 /\
    frontierSize165 status165 = 51 /\ closureNum165 status165 = 74 /\
    history165.length = 160 /\
    provedCount165 status165 + frontierSize165 status165 = claims165.length := by
  exact ⟨chain164_real_length, forward165_length, by decide,
    progress165_proved, progress165_frontier, progress165_closure,
    progress165_history, progress165_partition⟩

def probe165 : List Nat :=
  [CoreAttack112.rC 4, CoreAttack112.rC 8, CoreAttack112.rC 10,
   CoreAttack112.rC 12, CoreAttack112.rC 20, CoreAttack112.rC 100]

theorem probe165_value : probe165 = [1, 2, 3, 2, 4, 12] := by native_decide

end GoldbachATG.Rounds.Round165
