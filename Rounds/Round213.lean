/-
  Round 213 (English). Reflection synchronisation: exact diagonal /
  off-diagonal dichotomy and a POSITIVE finite-supply reduction.

  213.A: diagonal sync is a 2 mod 4 object -> impossible on N%4=0.
  213.B: on N%4=0 every plain witness is strictly off-diagonal.
  213.D: three explicit finite small-prime sets with eventual window
         supply => Result2, assumptions IN THE TYPE.

  dr225: R = 80 primes 1mod4 below 1000 (cross half), 80+87 primes
  1/3 mod 4 below 1000 (same half); only failures for k<6000 are
  k = 2,3,9,33 => K = 34.

  README hard rules: no `theorem Result2`; this round is registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.ReflectionSync213
import GoldbachATG.ClassSplitDissolution212
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.CoreAttack112
import Rounds.Round212

namespace GoldbachATG.Rounds.Round213

open GoldbachATG.ReflectionSync213
open GoldbachATG.ClassSplitDissolution212
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.CoreAttack112

def chain213 : List String :=
  ["DiagSync213", "euclid_points_mod4_191", "OffDiagSync213",
   "PlainWitness212", "FiniteCrossSupply213", "SameHalfSupply213",
   "result2_iff_plain_witness212", "Result2"]

theorem chain213_length : chain213.length = 8 := by native_decide

def Z213_ReflectionSync : Prop :=
  Statement213 ∧
  (∀ N, DiagSync213 N → N % 4 = 2) ∧
  (∀ N, N % 4 = 0 → (PlainWitness212 N ↔ OffDiagSync213 N)) ∧
  (∀ R0 R1 R3 K, FiniteCrossSupply213 R0 K →
     SameHalfSupply213 R1 R3 K → GoldbachATG.Result2) ∧
  chain213.length = 8

theorem Z213_holds : Z213_ReflectionSync := by
  exact ⟨statement213, fun N h => diag_sync_is_2mod4_213 N h,
    plain_iff_offdiag_on_0mod4_213, finite_supply_gives_result2_213,
    chain213_length⟩

theorem round213_thm1 : Statement213 := statement213

/-- The dichotomy, as a standalone kernel check. -/
theorem round213_thm2 : ∀ N, N % 4 = 0 → ¬ DiagSync213 N :=
  no_diag_on_0mod4_213

end GoldbachATG.Rounds.Round213
