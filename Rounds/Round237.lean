/-
  Round 237 (English). ATTACK THE UNFINISHED ITEMS, DELIVER A VERDICT.

  The falsifiable target written at the end of Study 236 is refuted
  kernel-grade: 236.D bounds the CAPACITY of a prime position, not
  whether q is a factor of N-q. At the tower point oddProd123 n = q*c
  so N-q = q*(2cm-1) and q itself is the unique witness p=q. In
  particular q=3 is a self-witness at every tower point with capacity
  exactly 1, so the "all witness primes exceed 2n+1" premise and the
  proposed 2n+1-vs-sqrt(N) contradiction cannot fire.

  Positive conclusions: 237.A (3 divides every tower scalar), 237.B
  (self-witness), 237.C (capacity exactly 1), 237.D (verdict),
  237.E (exact losslessness of the joint certificate), 237.F (capacity>1
  requires an odd prime beyond the tower range). dr254: 298 items /
  0 failures / 16 families, one verifier expectation corrected by the
  N=60 scale artefact.

  No theorem whose conclusion is Result2, no equivalence to Result2,
  no conditional typed-hypothesis chain to Result2, no new axiom, no
  analytic input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.TowerVerdict237
import Rounds.Round236

namespace GoldbachATG.Rounds.Round237

open GoldbachATG.TowerVerdict237

def chain237 : List String :=
  ["read 236.5 target: witness primes must exceed 2n+1, compare with sqrt N",
   "dr254 first: compute exact factorisation N-q = q(2cm-1) at tower points",
   "discover q=3 is a self-witness, so the escape premise is FALSE",
   "prove 237.A by induction on oddProd123_succ123",
   "prove 237.B by mod-only arithmetic and the linear size bound",
   "prove 237.C exact capacity 1 via divisor_capacity236 and sumUpTo235_ge_at237",
   "prove 237.D the verdict against EscapeClaim237",
   "prove 237.E exact losslessness by List induction",
   "prove 237.F outer odd capacity, constructively (no by_contra)",
   "certify dr254 values and relative-model violations by native_decide",
   "Result2 / Result1 remain OPEN"]

theorem chain237_length : chain237.length = 11 := by native_decide

def Z237_TowerVerdict : Prop :=
  (∀ n, 1 ≤ n → GoldbachATG.BonferroniCeiling123.oddProd123 n % 3 = 0) ∧
  (∀ n m, 2 ≤ n → 2 ≤ m →
     GoldbachATG.CompositeWitness234.witness234
       (2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m) 3 3 = true) ∧
  (∀ n m k, 2 ≤ n → 2 ≤ m → 3 ≤ k →
     GoldbachATG.ExclusionCapacity236.deg236
       GoldbachATG.ExclusionCapacity236.predReal236
       (2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m) 3 k = 1) ∧
  (∀ n m, 2 ≤ n → 2 ≤ m → ¬ EscapeClaim237 n m) ∧
  (∀ qs N k,
     (∀ q, q ∈ qs → GoldbachATG.ExclusionCapacity236.deg236
       GoldbachATG.ExclusionCapacity236.predReal236 N q k = 1) →
     GoldbachATG.ExclusionCapacity236.sumList236
       (GoldbachATG.ExclusionCapacity236.capList236 N k qs) = qs.length) ∧
  Certificate237 ∧
  verdict237.length = 10 ∧
  chain237.length = 11

theorem Z237_holds : Z237_TowerVerdict := by
  exact ⟨three_dvd_oddProd237, tower_three_witness237, tower_three_capacity237,
    tower_escape_refuted237, joint_lossless237, certificate237,
    verdict237_length, chain237_length⟩

end GoldbachATG.Rounds.Round237
