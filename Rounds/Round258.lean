/-
  Round 258 (English). UNCONDITIONAL POSITIVE DERIVATION: COEFFICIENT
  PAIRS SUPPLY INFINITELY MANY CARRIER-POSITIVE WINDOWS.

  Response to "continue with REAL DERIVATION, not equivalence as
  progress". Rounds 255-257 produced sufficiency / reduction chains
  (255.F, 256.D, 257.G), each REPLACING Goal246 by an unproved
  premise. This round proves an UNCONDITIONAL positive statement with
  no premise of Goldbach type and no reduction to a new assumption.

  THE COEFFICIENT-PAIR THEOREM: two distinct coefficients of one
  section are ODD primes (219.A' + prime_gt_two_odd255), so their
  midpoint k = (q+z)/2 - 1 satisfies 2(k+1) = q+z and
  min(q,z) <= k+1 <= max(q,z); hence atom197 (predInj249 n) k q = 1,
  symOk257 n k, and (by 256.F) Carrier246 primePred182 k.
  A section supplies 2n+2 distinct coefficients, i.e. C(2n+2,2)
  pairs.

  ★ 258.H infinitely_many_carrier258: ∀ B, ∃ k >= B with
    Carrier246 primePred182 k. ★ 258.I tower_layer_carrier258: on
    EVERY bootstrap tower layer there is k >= t with symOk257 and
    Carrier246, PROVING the non-vacuity 257 only assumed.

  dr275 (1509 items / 6 families) computed first: P1 (all k <= 200)
  REFUTED (15th self-refutation); C(2n+2,2) pairs verified for n=2..7;
  infinitely-many-carrier B=0..12 verified with REAL primes, 0
  violations; two verifier design defects recorded and corrected
  (scanning k+1 entries; witness must be min(q,z) so q <= k+1).

  HONEST LIMIT: NOT Goal246 (eventual FORALL k>=K), NOT Result2, NOT
  an equivalence, NOT a barrier, NOT the aligned k=K+t family of
  257.G. The missing passage is "infinitely many k" -> "all
  sufficiently large k". NO new axiom, NO analytic input, NO Mathlib,
  NO by_contra/push_neg, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.CoefficientPairs258
import Rounds.Round257

namespace GoldbachATG.Rounds.Round258

open GoldbachATG.CoefficientPairs258
open GoldbachATG.BootstrapTower257
open GoldbachATG.ResidualMoment256
open GoldbachATG.CoefficientObject255
open GoldbachATG.PeriodicDecision254
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112
open GoldbachATG.BonferroniCeiling123

def chain258 : List String :=
  ["REJECT equivalence-as-progress: prove an unconditional positive theorem, not another premise -> Goal246 reduction",
   "dr275 compute first: 1509 items, 6 families, P1 refuted (15th)",
   "prove inAlphabet_of_pos258 (forward reflection, 249 had only the converse) and predInj_of_coeff258",
   "prove coeff_odd258 and atom_one_pos_row258 (atom=1 at q<=Q => row>0)",
   "prove coeff_pair_half258 via Nat.mod_add_div (linear, no semantic use of %)",
   "prove coeff_pair_atom258 and the ordered core coeff_pair_ordered258",
   "★ prove coeff_pair_carrier258 (258.G): ANY two distinct coefficients SUPPLY a carrier-positive k >= 2n+1",
   "★ prove infinitely_many_carrier258 (258.H): forall B exists k>=B with Carrier246 primePred182 k",
   "★ prove tower_layer_carrier258 (258.I): EVERY tower layer is non-vacuous; native-decide Certificate258",
   "state the honest limit: infinitely many k, NOT all sufficiently large k; Result2/Result1 remain OPEN"]

theorem chain258_length : chain258.length = 10 := by native_decide

def Z258_CoefficientPairs : Prop :=
  (∀ (n p M u : Nat), 1 ≤ u → u ≤ M → frontState247 n u = p →
     inAlphabet249 n p M = true) ∧
  (∀ (n m : Nat), 1 ≤ m → m ≤ 2 * n + 2 →
     predInj249 n (coeff255 n m) = true) ∧
  (∀ (n m : Nat), 2 ≤ n → 1 ≤ m → m ≤ 2 * n + 2 →
     coeff255 n m % 2 = 1) ∧
  (∀ (P : Nat → Bool) (k q Q : Nat), 1 ≤ q → q ≤ Q →
     atom197 P k q = 1 → 0 < row197 P k Q) ∧
  (∀ (n a b : Nat), 2 ≤ n → 1 ≤ a → a ≤ 2 * n + 2 →
     1 ≤ b → b ≤ 2 * n + 2 → coeff255 n a ≠ coeff255 n b →
       ∃ k, 2 * n + 1 ≤ k ∧ symOk257 n k ∧
         Carrier246 primePred182 k) ∧
  (∀ B, ∃ k, B ≤ k ∧ Carrier246 primePred182 k) ∧
  (∀ (n t : Nat), 2 ≤ n →
     ∃ k, t ≤ k ∧ symOk257 (boot257 n t) k ∧
       Carrier246 primePred182 k) ∧
  Certificate258 ∧ verdict258.length = 15 ∧ chain258.length = 10

theorem Z258_holds : Z258_CoefficientPairs := by
  exact ⟨inAlphabet_of_pos258,
    (fun n m hm1 hm2 => predInj_of_coeff258 n m hm1 hm2),
    coeff_odd258, atom_one_pos_row258,
    coeff_pair_carrier258, infinitely_many_carrier258,
    tower_layer_carrier258, certificate258, verdict258_length,
    chain258_length⟩

end GoldbachATG.Rounds.Round258
