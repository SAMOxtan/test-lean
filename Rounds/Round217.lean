/-
  Round 217 (English). THE q=1 ESCAPE HATCH AND THE CRT-GAP THRESHOLD
  AS A CONSTRUCTIVE NECESSARY CONDITION.

  Continuous body reading this round: ConstructiveGap216.lean
  (216.E window_necessary_condition216, 216.B tower_gap216,
  oddProd123_ge_pow3_216), PrimeDensity117.lean 199-222
  (primeB_even_false117) and 435-469 (minDiv117_props117,
  newPrime117), CoreAttack112.lean 77-85 (primeB_spec / IsPrime112),
  DistinguishedPositionStructure207.lean 1-105 (abc's point M where
  the CHOICE is recorded, EMW's first-order lift, Beal's shared-input
  kernel restriction, Leopoldt's structural rank = actual rank, the
  STRICT POSITIVE MARGIN A0 > 0), and GrowthLawPhase215.lean.

  The first-principles observation 214/215/216 missed: 123.E's gap
  starts at q=2, so the tower window [N-(2n+1), N] has exactly one
  untested point, N-1 (the FRONT PREDECESSOR). 217.A proves every
  prime in that window EQUALS N-1; 217.B turns this into the kernel
  theorem "successful supply + composite front => Bf > 2n+1", which
  upgrades dr230 F4 / dr231 F5 from measurement to theorem. 217.G
  constructs infinitely many composite-front tower points on every
  class, so 217.B is never vacuous.

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.FrontEscape217
import GoldbachATG.ConstructiveGap216
import GoldbachATG.GrowthLawPhase215
import GoldbachATG.PrimeDensity117
import Rounds.Round216

namespace GoldbachATG.Rounds.Round217

open GoldbachATG.FrontEscape217
open GoldbachATG.ConstructiveGap216
open GoldbachATG.GrowthLawPhase215
open GoldbachATG.PrimeDensity117
open GoldbachATG.BonferroniCeiling123

def chain217 : List String :=
  ["crt_composite123", "window_necessary_condition216",
   "unique_escape_front217", "FrontPrime217", "tower_boost217",
   "TowerEscape217", "GrowingSupply215", "Result2"]

theorem chain217_length : chain217.length = 8 := by native_decide

def Z217_FrontEscape : Prop :=
  Statement217 ∧
  (∀ n m p, 2 ≤ n → 2 ≤ m →
     2 * oddProd123 n * m - (2 * n + 1) ≤ p →
     p ≤ 2 * oddProd123 n * m →
     CoreAttack112.primeB p = true →
     p = 2 * oddProd123 n * m - 1) ∧
  (∀ Bf K n m, GrowingSupply215 Bf K → 2 ≤ n → 2 ≤ m →
     K ≤ oddProd123 n * m - 1 →
     CoreAttack112.primeB (2 * oddProd123 n * m - 1) = false →
     2 * n + 1 < Bf (oddProd123 n * m - 1)) ∧
  FrontEscapeCertificates217 ∧
  FrontChainCertificates217 ∧
  chain217.length = 8

theorem Z217_holds : Z217_FrontEscape := by
  exact ⟨statement217, unique_escape_front217, tower_boost217,
    front_escape_certificates217, front_chain_certificates217,
    chain217_length⟩

theorem round217_thm1 : Statement217 := statement217

/-- The three faces of one engine, with the assumption list in the
    type (README hard rule). -/
theorem round217_thm2 (Bf : Nat → Nat) (K : Nat) :
    (CRTObstruction215 Bf → ¬ GrowingSupply215 Bf K) ∧
    (SlowGrowth216 Bf → ¬ GrowingSupply215 Bf K) ∧
    (GrowingSupply215 Bf K →
      ∀ n m, 2 ≤ n → 2 ≤ m → K ≤ oddProd123 n * m - 1 →
        2 * n + 1 < Bf (oddProd123 n * m - 1) ∨ FrontPrime217 n m) :=
  three_killers_one_engine217 Bf K

end GoldbachATG.Rounds.Round217
