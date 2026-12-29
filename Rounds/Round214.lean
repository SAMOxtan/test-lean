/-
  Round 214 (English). FINITE COVER OBSTRUCTION.

  Continuous reading: atg_fulltext.txt 3872 (CRT assembly of local
  conditions), abc_full.txt 1779, emw_fulltext.txt 6151/6413/8460/8990
  (CRT reindexing into independent tiles, joint surjectivity),
  abs_fulltext.txt 6418 (CRT progression then take the first t >= 4G),
  simultaneous_full.txt 930, AR 858, and the corpus's own 123.E /
  134.B / 180.C / 189.B / 177.
  External calibration: Erdos 1950 covering system answering Romanoff,
  Sierpinski's CRT construction, Hough's minimum modulus theorem,
  Erdos-Selfridge odd moduli, Dickson/Maynard-Tao admissibility,
  Goldbach exceptional-set density-one results.

  214.A/B: NO bounded-support R has eventual finite supply, on either
  half-axis. 214.C: 213.D's hypothesis conjunction is unsatisfiable.
  dr227: explicit 45-modulus CRT counter-witness for dr226's saturated
  44-prime candidate (407-bit k).

  README hard rules: no `theorem Result2`; this round is registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.ReflectionSync213
import GoldbachATG.BonferroniCeiling123
import Rounds.Round213

namespace GoldbachATG.Rounds.Round214

open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.ReflectionSync213
open GoldbachATG.BonferroniCeiling123

def chain214 : List String :=
  ["BoundedSupport214", "oddProd_factor123", "crt_composite123",
   "primeB_even_false117", "tower_kills_all_small214",
   "FiniteCrossSupply213", "SameHalfSupply213", "Result2"]

theorem chain214_length : chain214.length = 8 := by native_decide

def Z214_FiniteCover : Prop :=
  Statement214 ∧
  (∀ R B K, BoundedSupport214 R B → ¬ FiniteCrossSupply213 R K) ∧
  (∀ R1 R3 B K, BoundedSupport214 R1 B → BoundedSupport214 R3 B →
     ¬ SameHalfSupply213 R1 R3 K) ∧
  (∀ K, ¬ FiniteCrossSupply213 R500214 K) ∧
  chain214.length = 8

theorem Z214_holds : Z214_FiniteCover := by
  exact ⟨statement214, finite_cross_supply_false214,
    same_half_supply_false214, R500_no_supply214, chain214_length⟩

theorem round214_thm1 : Statement214 := statement214

/-- Explicit kernel check on the saturated dr226 candidate. -/
theorem round214_thm2 : ∀ K, ¬ FiniteCrossSupply213 R500214 K :=
  R500_no_supply214

end GoldbachATG.Rounds.Round214
