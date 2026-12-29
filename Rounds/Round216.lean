/-
  Round 216 (English). THE FULL STRENGTH OF 123.E: constructive prime
  gaps, and a complementary killer with a different quantifier shape.

  Continuous reading: BonferroniCeiling123.lean 432-465 (THEOREM 123.E,
  oddProd_factor123, crtPoint123), PrimeDensity117.lean 199-222
  (primeB_even_false117) and 571-632 (Euclid exponential growth vs
  the linear density ceiling), GrowthLawPhase215.lean, and the local
  papers' CRT assembly passages recorded in Studies 214/215.
  External calibration (local corpus cannot supply the
  hitting-expectation threshold): the classical n!+2..n!+n gap
  G(x) >> log x / log log x, the primorial improvement to >> log x,
  Erdos-Rankin / FGKMT Jacobsthal-function bounds, Brun-Titchmarsh
  short-interval upper bounds, and the Goldbach exceptional-set
  density-one results. dr230/dr231 are the measurements.

  216.A: ONE slow point per tower class kills the supply (quantifier
  shape ∀n∃m, complementary to 215.A's ∃B∀m -- NEITHER implies the
  other, explicitly witnessed in dr231 F7; an early draft's claim of a
  strict generalisation was removed before compilation).
  216.B: the constructive prime gap of length 2n at
  N = 2*oddProd123 n*m, using 123.E on COMPOSITE odd legs too.

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.ConstructiveGap216
import GoldbachATG.GrowthLawPhase215
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.BonferroniCeiling123
import Rounds.Round215

namespace GoldbachATG.Rounds.Round216

open GoldbachATG.ConstructiveGap216
open GoldbachATG.GrowthLawPhase215
open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.BonferroniCeiling123

def chain216 : List String :=
  ["oddProd_factor123", "crt_composite123", "primeB_even_false117",
   "GapAt216", "SlowGrowth216", "GrowingSupply215",
   "CRTObstruction215", "Result2"]

theorem chain216_length : chain216.length = 8 := by native_decide

def Z216_ConstructiveGap : Prop :=
  Statement216 ∧
  (∀ Bf K, SlowGrowth216 Bf → ¬ GrowingSupply215 Bf K) ∧
  (∀ n m, 2 ≤ n → 2 ≤ m →
     GapAt216 (2 * oddProd123 n * m) (2 * n + 1)) ∧
  GapCertificates216 ∧
  chain216.length = 8

theorem Z216_holds : Z216_ConstructiveGap := by
  exact ⟨statement216, slow_growth_blocks_supply216,
    tower_gap_at216, gap_certificates216, chain216_length⟩

theorem round216_thm1 : Statement216 := statement216

/-- The two complementary killers, with the assumption list in the
    type (README hard rule). -/
theorem round216_thm2 (Bf : Nat → Nat) (K : Nat)
    (h215 : CRTObstruction215 Bf)
    (h216 : SlowGrowth216 Bf) :
    ¬ GrowingSupply215 Bf K ∧ ¬ GrowingSupply215 Bf K :=
  gap_engine_common_to_215_216 Bf K h215 h216

end GoldbachATG.Rounds.Round216
