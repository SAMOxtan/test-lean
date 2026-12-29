/-
  Round 212 (English). Dissolution of 196.A's two-class split.

  212.A: classWitness191 N 1 \/ classWitness191 N 3 <->
         PlainWitness212 N, for EVERY N (a shape law).
  212.B: Result2 <-> eventual plain-prime-pair supply.
  212.C: all five certified frontier equivalences in one kernel check.

  README hard rules: no `theorem Result2`; this round is registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.ClassSplitDissolution212
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.RouteADissection196
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.ColumnCertificate198
import GoldbachATG.PrerequisiteClosure199
import Rounds.Round211

namespace GoldbachATG.Rounds.Round212

open GoldbachATG.ClassSplitDissolution212
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.RouteADissection196
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.ColumnCertificate198
open GoldbachATG.PrerequisiteClosure199

def chain212 : List String :=
  ["classWitness191", "primeB_mod4_191", "PlainWitness212",
   "result2_iff_two_class_witness196", "SingleLayerHit195",
   "UniformColumns198", "Result2"]

theorem chain212_length : chain212.length = 7 := by native_decide

def Z212_ClassSplitDissolution : Prop :=
  Statement212 ∧
  (∀ N, (classWitness191 N 1 ∨ classWitness191 N 3) ↔
     PlainWitness212 N) ∧
  (GoldbachATG.Result2 ↔ ∃ K, ∀ k, K ≤ k →
     PlainWitness212 (2 * (k + 1))) ∧
  (GoldbachATG.Result2 ↔ SingleLayerHit195) ∧
  chain212.length = 7

theorem Z212_holds : Z212_ClassSplitDissolution := by
  exact ⟨statement212, class_split_is_free212,
    result2_iff_plain_witness212, result2_iff_single_layer195,
    chain212_length⟩

theorem round212_thm1 : Statement212 := statement212

/-- The shape law isolated: odd primes are 1 or 3 mod 4. -/
theorem round212_thm2 : ∀ q, CoreAttack112.primeB q = true → q % 2 = 1 →
    q % 4 = 1 ∨ q % 4 = 3 := odd_prime_class212

end GoldbachATG.Rounds.Round212
