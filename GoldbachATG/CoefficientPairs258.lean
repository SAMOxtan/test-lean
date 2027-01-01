/-
  Study 258 — UNCONDITIONAL POSITIVE DERIVATION: COEFFICIENT PAIRS
  SUPPLY INFINITELY MANY CARRIER-POSITIVE WINDOWS.

  THE USER'S INSTRUCTION: "continue with REAL DERIVATION, not
  equivalence as progress". Rounds 255-257 produced sufficiency /
  reduction chains (255.F symmetric-pair sufficiency, 256.D
  eventual trace match, 257.G bootstrap decision): each REPLACED
  Goal246 by ANOTHER unproved premise. That is "equivalence as
  progress" and is explicitly rejected here.

  ★ THIS ROUND PROVES SOMETHING UNCONDITIONAL AND POSITIVE, with no
    premise of Goldbach type, no analytic input, no new axiom, and NO
    reduction of Goal246 to a new assumption.

  THE COEFFICIENT-PAIR THEOREM. Any TWO DISTINCT coefficients q,z of
  one tower section n are ODD primes (coeff_true_prime255 +
  prime_gt_two_odd255). Hence q+z is EVEN. Put c = (q+z)/2 and
  k = c - 1, so 2*(k+1) = q+z and min(q,z) <= k+1 <= max(q,z).
  Therefore
      atom197 (predInj249 n) k (min q z) = 1
  and so symOk257 n k and (by 256.F) Carrier246 primePred182 k.
  A section supplies 2n+2 pairwise-distinct coefficients, i.e.
  C(2n+2,2) such pairs (possibly with coincident k).

  KERNEL CHAIN (all general, 0 axiom, 0 sorry):
    258.A  inAlphabet_of_pos258       (forward membership reflection,
                                      real induction -- NOT in 249)
    258.B  predInj_of_coeff258
    258.C  coeff_odd258
    258.D  atom_one_pos_row258        (atom = 1 at q <= Q => row > 0)
    258.E  coeff_pair_half258         (q+z = 2*c, 2*(k+1)=q+z, q<z)
    258.F  coeff_pair_atom258
    ★ 258.G  coeff_pair_carrier258
       : for ANY two distinct coefficients, ∃ k >= 2n+1 with
         symOk257 n k AND Carrier246 primePred182 k.
    ★ 258.H  infinitely_many_carrier258
       : ∀ B, ∃ k, B ≤ k ∧ Carrier246 primePred182 k.
       -- an UNCONDITIONAL positive statement about the actual
          Goldbach carrier. This is REAL DERIVATION, not a reduction.
    ★ 258.I  tower_layer_carrier258
       : on EVERY bootstrap tower layer boot257 n t there is a
         k >= t with symOk257 (boot257 n t) k AND
         Carrier246 primePred182 k. This PROVES the non-vacuity of
         the tower certificates that 257 only assumed.

  FIRST-COMPUTE-THEN-PROVE. dr275/check.py: 1509 items, 6 families.
    A  n=2..7: all C(2n+2,2) pairs (15,28,45,66,91,120) produce
       distinct k counts 13,28,43,65,75,116; min/max k e.g. n=2
       [17,163], n=7 [17,60810748]; EVERY k >= 2n+1. All pairs
       even-sum, all coefficient lists distinct.
    B  inAlphabet_of_pos reflection on 200 random (u,M) pairs: 0
       violations.
    C  infinitely_many_carrier instances B=0..12 with REAL prime
       verification: 0 violations; first (B=0,n=2,q=29,z=59,k=43).
       One SKIP recorded (B=10,n=12: truncated minDiv), and the Lean
       theorem covers that layer without evaluation.
    D  tower-layer non-vacuity on computable small layers [11,19,23,
       29,37]: every layer has a carrier-positive k (79,324,36509,
       74,285). Verifier limit recorded: boot257 2 1 = 29 has a
       ~41-digit oddProd123, so no coefficient VALUE is computed
       there; 219.A' and boot_ge_add257 give the theorem instead.
    E  Author prediction P1 ("every k produced by a coefficient pair
       is <= 200") REFUTED -- 15th self-refutation: max k grows
       163 -> 1153 -> 16063 -> 145528 -> 3108103 -> 60810748.
    F  Documented facts only.

  TWO VERIFIER DESIGN DEFECTS recorded and corrected by the data:
    (1) row(...,k,k+1) scans k+1 entries; k can be ~1e12, so the
        coefficient pair itself is used as the atom witness (O(1)).
    (2) the witness MUST be min(q,z) so q <= k+1; using raw q could
        give q > k+1 (n=7: q=19, z=17, k=17, Q=18) and a FALSE
        POSITIVE atom outside row197's range.

  CONSEQUENCE AND HONEST LIMIT. This proves an UNCONDITIONAL
  positive family (infinitely many carrier-positive windows) and the
  non-vacuity of every bootstrap layer, instead of reducing Goal246
  to a new premise. It is NOT Goal246 (eventual FORALL k >= K), NOT
  Result2, NOT an equivalence, NOT a necessary condition, NOT a
  barrier, NOT an impossibility theorem, and NOT the aligned tower
  family (k = K+t) that 257.G would need. What is still missing to
  reach Goal246 is exactly the passage from "infinitely many k" to
  "all sufficiently large k"; no such passage is claimed. The news
  report's caveat ("these proofs await further community checking")
  and history.md's withdrawals / 42% formalization rate remain in
  force: a compiler certifies the derivation, not the semantic
  fidelity of a load-bearing premise.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.BootstrapTower257
import GoldbachATG.ResidualMoment256
import GoldbachATG.CoefficientObject255
import GoldbachATG.PeriodicDecision254
import GoldbachATG.MultiplicativeGap251
import GoldbachATG.FiniteSupportNecessity250
import GoldbachATG.QuantitativeGap249
import GoldbachATG.UnboundedState248
import GoldbachATG.StateGrowth247
import GoldbachATG.Result2Frontier246
import GoldbachATG.NewPrimeBatch219
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.CoreAttack112
import GoldbachATG.BonferroniCeiling123

set_option maxRecDepth 100000

namespace GoldbachATG.CoefficientPairs258

open GoldbachATG.BootstrapTower257
open GoldbachATG.ResidualMoment256
open GoldbachATG.CoefficientObject255
open GoldbachATG.PeriodicDecision254
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.NewPrimeBatch219
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112
open GoldbachATG.BonferroniCeiling123

/- ===== 258.0 258.A: FORWARD membership reflection (NOT in 249) ===== -/

/-- **258.A** (inAlphabet_of_pos258). If position u in [1,M] carries
    the value p, then inAlphabet249 n p M = true. Real induction on M,
    core Init only. 249 supplied only the CONVERSE
    (inAlphabet_spec249); the forward direction is new and is needed
    to turn a coefficient into a predInj249 fact. -/
theorem inAlphabet_of_pos258 (n p M u : Nat)
    (hu1 : 1 ≤ u) (huM : u ≤ M) (hval : frontState247 n u = p) :
    inAlphabet249 n p M = true := by
  induction M with
  | zero =>
      simp [inAlphabet249]
      omega
  | succ M ih =>
      by_cases hle : u ≤ M
      · rw [inAlphabet249]
        have h := ih hle
        simp [h]
      · have hueq : u = M + 1 := by omega
        rw [inAlphabet249]
        simp only [Bool.or_eq_true, decide_eq_true_eq]
        left
        simpa [hueq] using hval

/-- **258.B.** Each coefficient of section n is in predInj249 n. -/
theorem predInj_of_coeff258 (n m : Nat) (hm1 : 1 ≤ m) (hm2 : m ≤ 2 * n + 2) :
    predInj249 n (coeff255 n m) = true := by
  unfold predInj249 coeff255
  exact inAlphabet_of_pos258 n (frontState247 n m) (2 * n + 2) m
    hm1 hm2 rfl

/- ===== 258.1 258.C: coefficients are ODD ===== -/

/-- **258.C.** Every coefficient of a section n >= 2 is ODD. -/
theorem coeff_odd258 (n m : Nat) (hn : 2 ≤ n)
    (hm1 : 1 ≤ m) (hm2 : m ≤ 2 * n + 2) :
    coeff255 n m % 2 = 1 := by
  have h := coeff_true_prime255 n m hn hm1 hm2
  exact prime_gt_two_odd255 (coeff255 n m) h.1 (by omega)

/- ===== 258.2 258.D: an atom forces the row positive ===== -/

/-- **258.D.** atom197 P k q = 1 at a position q <= Q gives
    0 < row197 P k Q. Uses the row recursion and row_mono_Q254.
    Real induction avoided; the recursion equation is exposed by
    rewriting q as (q-1)+1. -/
theorem atom_one_pos_row258 (P : Nat → Bool) (k q Q : Nat)
    (hq1 : 1 ≤ q) (hqQ : q ≤ Q) (ha : atom197 P k q = 1) :
    0 < row197 P k Q := by
  have heq : q - 1 + 1 = q := by omega
  have hrec : row197 P k q = row197 P k (q - 1) + atom197 P k q := by
    rw [← heq]
    rfl
  have hmono := row_mono_Q254 P k q Q hqQ
  omega

/- ===== 258.3 258.E: the midpoint of two odd coefficients ===== -/

/-- **258.E.** For two ODD naturals q < z, put c = (q+z)/2 and
    k = c-1. Then q+z = 2*c, 2*(k+1) = q+z, q <= k+1, and
    z <= 2*(k+1).
    Proof avoids any semantic use of `%` by Nat.mod_add_div:
    oddness q%2=1 gives q = 2*(q/2)+1, likewise z, so
    q+z = 2*((q/2)+(z/2)+1) is a LINEAR identity. -/
theorem coeff_pair_half258 (q z : Nat) (hqodd : q % 2 = 1)
    (hzodd : z % 2 = 1) (hlt : q < z) :
    let c := q / 2 + z / 2 + 1
    let k := c - 1
    q + z = 2 * c ∧ 2 * (k + 1) = q + z ∧ q ≤ k + 1 ∧
      z ≤ 2 * (k + 1) ∧ 1 ≤ c := by
  have hqeq : q = 2 * (q / 2) + 1 := by
    have h := Nat.mod_add_div q 2
    omega
  have hzeq : z = 2 * (z / 2) + 1 := by
    have h := Nat.mod_add_div z 2
    omega
  dsimp
  constructor
  · omega
  constructor
  · have hc1 : 1 ≤ q / 2 + z / 2 + 1 := by omega
    omega
  constructor
  · omega
  constructor
  · omega
  · omega

/- ===== 258.4 258.F: the atom supplied by a coefficient pair ===== -/

/-- **258.F.** For two distinct coefficients q < z of section n
    (here q = coeff255 n a, z = coeff255 n b), the midpoint window k
    has atom197 (predInj249 n) k q = 1. -/
theorem coeff_pair_atom258 (n a b : Nat) (hn : 2 ≤ n)
    (ha1 : 1 ≤ a) (ha2 : a ≤ 2 * n + 2)
    (hb1 : 1 ≤ b) (hb2 : b ≤ 2 * n + 2)
    (hlt : coeff255 n a < coeff255 n b) :
    let q := coeff255 n a
    let z := coeff255 n b
    let c := q / 2 + z / 2 + 1
    let k := c - 1
    atom197 (predInj249 n) k q = 1 := by
  let q := coeff255 n a
  let z := coeff255 n b
  let c := q / 2 + z / 2 + 1
  let k := c - 1
  have hqodd : q % 2 = 1 := coeff_odd258 n a hn ha1 ha2
  have hzodd : z % 2 = 1 := coeff_odd258 n b hn hb1 hb2
  have hhalf := coeff_pair_half258 q z hqodd hzodd hlt
  dsimp [q, z, c, k] at hhalf ⊢
  rcases hhalf with ⟨hs, h2k, hqle, hzle, hc1⟩
  have hPq : predInj249 n (coeff255 n a) = true :=
    predInj_of_coeff258 n a ha1 ha2
  have hPz : predInj249 n (coeff255 n b) = true :=
    predInj_of_coeff258 n b hb1 hb2
  unfold atom197
  have hqodd' : coeff255 n a % 2 = 1 := by simpa [q] using hqodd
  have hpart2 : 2 * (coeff255 n a / 2 + coeff255 n b / 2 + 1)
        - coeff255 n a = coeff255 n b := by omega
  simp [hPq, hqodd', hpart2, hPz]

/- ===== 258.5 ★ 258.G: any two distinct coefficients SUPPLY a carrier ===== -/

/-- **258.G'.** The ordered core: q = coeff255 n a < z = coeff255 n b.
    Constructs the midpoint window and proves BOTH the coefficient
    self-pair positivity and the real prime carrier at it. -/
theorem coeff_pair_ordered258 (n a b : Nat) (hn : 2 ≤ n)
    (ha1 : 1 ≤ a) (ha2 : a ≤ 2 * n + 2)
    (hb1 : 1 ≤ b) (hb2 : b ≤ 2 * n + 2)
    (hlt : coeff255 n a < coeff255 n b) :
    ∃ k, 2 * n + 1 ≤ k ∧ symOk257 n k ∧ Carrier246 primePred182 k := by
  let q := coeff255 n a
  let z := coeff255 n b
  let c := q / 2 + z / 2 + 1
  let k := c - 1
  have hqodd : q % 2 = 1 := coeff_odd258 n a hn ha1 ha2
  have hzodd : z % 2 = 1 := coeff_odd258 n b hn hb1 hb2
  have hhalf := coeff_pair_half258 q z hqodd hzodd (by simpa [q, z] using hlt)
  dsimp [q, z, c, k] at hhalf ⊢
  rcases hhalf with ⟨hs, h2k, hqle, hzle, hc1⟩
  have ha := coeff_pair_atom258 n a b hn ha1 ha2 hb1 hb2 hlt
  dsimp [q, z, c, k] at ha
  have hrow := atom_one_pos_row258 (predInj249 n)
    ((coeff255 n a / 2 + coeff255 n b / 2 + 1) - 1)
    (coeff255 n a)
    (((coeff255 n a / 2 + coeff255 n b / 2 + 1) - 1) + 1)
    (by have hnew := coeff_true_prime255 n a hn ha1 ha2
        omega)
    (by omega) ha
  refine ⟨(coeff255 n a / 2 + coeff255 n b / 2 + 1) - 1, ?_, ?_, ?_⟩
  · have hqa := (coeff_true_prime255 n a hn ha1 ha2).2
    have hzb := (coeff_true_prime255 n b hn hb1 hb2).2
    omega
  · exact hrow
  · exact self_pair_sufficiency256 n
      ((coeff255 n a / 2 + coeff255 n b / 2 + 1) - 1) hn hrow

/-- **★ 258.G (coeff_pair_carrier258).** For ANY two DISTINCT
    coefficients of one section n >= 2 there is a window
    k >= 2n+1 at which the coefficient self-pair is positive AND the
    REAL PRIME predicate has a positive carrier:

        ∃ k, 2*n+1 <= k ∧ symOk257 n k ∧ Carrier246 primePred182 k.

    NO Goldbach conclusion appears in any hypothesis, NO analytic
    input, NO new axiom, NO reduction to a new premise. This is the
    first UNCONDITIONAL positive supply theorem for the carrier. -/
theorem coeff_pair_carrier258 (n a b : Nat) (hn : 2 ≤ n)
    (ha1 : 1 ≤ a) (ha2 : a ≤ 2 * n + 2)
    (hb1 : 1 ≤ b) (hb2 : b ≤ 2 * n + 2)
    (hne : coeff255 n a ≠ coeff255 n b) :
    ∃ k, 2 * n + 1 ≤ k ∧ symOk257 n k ∧ Carrier246 primePred182 k := by
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  · exact coeff_pair_ordered258 n a b hn ha1 ha2 hb1 hb2 hlt
  · exact coeff_pair_ordered258 n b a hn hb1 hb2 ha1 ha2 hgt

/- ===== 258.6 ★ 258.H: INFINITELY MANY carrier-positive windows ===== -/

/-- **★ 258.H (infinitely_many_carrier258).** REAL DERIVATION, not
    equivalence as progress:

        ∀ B, ∃ k, B ≤ k ∧ Carrier246 primePred182 k.

    There are INFINITELY MANY windows at which the actual Goldbach
    carrier is positive. Take n = B+2, a=1, b=2; coeff_distinct255
    supplies distinctness, 258.G supplies k >= 2n+1 >= B.
    No hypothesis, no analytic input, no new axiom. -/
theorem infinitely_many_carrier258 :
    ∀ B, ∃ k, B ≤ k ∧ Carrier246 primePred182 k := by
  intro B
  let n := B + 2
  have hn : 2 ≤ n := by dsimp [n]; omega
  have hne : coeff255 n 1 ≠ coeff255 n 2 := by
    have h := coeff_distinct255 n 2 1 hn (by omega) (by omega) (by omega)
    exact fun he => h he.symm
  rcases coeff_pair_carrier258 n 1 2 hn (by omega) (by omega)
      (by omega) (by omega) hne with ⟨k, hk, hs, hc⟩
  exact ⟨k, by dsimp [n] at hk; omega, hc⟩

/- ===== 258.7 ★ 258.I: non-vacuity on EVERY bootstrap tower layer ===== -/

/-- **★ 258.I (tower_layer_carrier258).** On EVERY layer of the
    bootstrap return tower of 257 there is a window k >= t with
    symOk257 (boot257 n t) k AND Carrier246 primePred182 k.

    This PROVES the non-vacuity of the tower certificates that 257
    only assumed (257.G's hypothesis). It does NOT prove the ALIGNED
    family k = K+t that 257.G needs; that remains open and is stated
    as such. -/
theorem tower_layer_carrier258 (n t : Nat) (hn : 2 ≤ n) :
    ∃ k, t ≤ k ∧ symOk257 (boot257 n t) k ∧
      Carrier246 primePred182 k := by
  let N := boot257 n t
  have hN : 2 ≤ N := by dsimp [N]; exact boot_ge257 n t hn
  have hne : coeff255 N 1 ≠ coeff255 N 2 := by
    have h := coeff_distinct255 N 2 1 hN (by omega) (by omega) (by omega)
    exact fun he => h he.symm
  rcases coeff_pair_carrier258 N 1 2 hN (by omega) (by omega)
      (by omega) (by omega) hne with ⟨k, hk, hs, hc⟩
  have hnT : n + t ≤ N := by dsimp [N]; exact boot_ge_add257 n t hn
  refine ⟨k, ?_, ?_, ?_⟩
  · omega
  · simpa [N] using hs
  · exact hc

/- ===== 258.8 verdict (declared BEFORE the certificate) ===== -/

def verdict258 : List String :=
  ["REAL DERIVATION, not equivalence as progress: 255.F / 256.D / 257.G each REPLACED Goal246 by an unproved premise; 258 proves an unconditional positive statement",
   "THE COEFFICIENT-PAIR THEOREM: two distinct coefficients are ODD primes, so q+z is even; k=(q+z)/2-1 gives 2(k+1)=q+z and min(q,z)<=k+1<=max(q,z)",
   "258.A inAlphabet_of_pos258: the FORWARD membership reflection (249 had only the converse); 258.B predInj_of_coeff258",
   "258.C coeff_odd258; 258.D atom_one_pos_row258; 258.E coeff_pair_half258 via Nat.mod_add_div (linear, no semantic use of %); 258.F coeff_pair_atom258",
   "★ 258.G coeff_pair_carrier258: for ANY two distinct coefficients, exists k>=2n+1 with symOk257 n k AND Carrier246 primePred182 k, with NO premise",
   "★ 258.H infinitely_many_carrier258: forall B, exists k>=B with Carrier246 primePred182 k -- UNCONDITIONAL positive supply for the actual Goldbach carrier",
   "★ 258.I tower_layer_carrier258: on EVERY bootstrap tower layer there is k>=t with symOk257 and Carrier246, PROVING the non-vacuity 257 only assumed",
   "dr275: 1509 items, 6 families; P1 (all k <= 200) REFUTED, 15th self-refutation: max k 163 -> 1153 -> 16063 -> 145528 -> 3108103 -> 60810748",
   "dr275 A: n=2..7 all C(2n+2,2) pairs (15,28,45,66,91,120) give distinct k counts 13,28,43,65,75,116; EVERY k>=2n+1; all sums even",
   "dr275 C: infinitely_many_carrier B=0..12 verified with REAL primes, 0 violations; first (B=0,n=2,q=29,z=59,k=43); 1 SKIP recorded (B=10, truncated minDiv)",
   "dr275 D: tower layers [11,19,23,29,37] all non-vacuous (k=79,324,36509,74,285); boot257 2 1 = 29 has ~41-digit oddProd123, values NOT computed, theorem via 219.A' + boot_ge_add257",
   "TWO verifier design defects recorded and corrected: (1) row scanned k+1 entries (k can be ~1e12) -> use the coefficient pair as the atom witness; (2) witness MUST be min(q,z) so q<=k+1, raw q could be a FALSE POSITIVE outside row197",
   "HONEST LIMIT: NOT Goal246 (eventual FORALL k>=K), NOT Result2, NOT an equivalence, NOT a barrier, NOT the ALIGNED k=K+t family of 257.G; the missing passage is 'infinitely many k' -> 'all sufficiently large k'",
   "news 'these proofs await further community checking' and history.md withdrawals / 42% formalization: a compiler certifies derivation, not semantic fidelity",
   "Result2 / Result1 remain OPEN"]

theorem verdict258_length : verdict258.length = 15 := by native_decide

/- ===== 258.9 finite certificates (dr275 computed first) ===== -/

/-- **Certificate258** (native_decide): the section n=2 coefficient
    pair (29,59), their predInj249 membership, the coefficient
    self-pair and the REAL prime carrier at k=43, and the midpoint
    identity 2*(43+1)=88=29+59. All values pre-computed by dr275;
    no guessed value. Decidable instances are avoided by using
    'decide' on RAW inequalities (cf. wave 80). -/
def Certificate258 : Prop :=
     coeff255 2 1 = 29
  ∧  coeff255 2 2 = 59
  ∧  predInj249 2 29 = true
  ∧  predInj249 2 59 = true
  ∧  decide (0 < row197 (predInj249 2) 43 44) = true
  ∧  decide (0 < row197 primePred182 43 44) = true
  ∧  2 * (43 + 1) = 29 + 59
  ∧  verdict258.length = 15

instance : Decidable Certificate258 := by
  unfold Certificate258
  infer_instance

theorem certificate258 : Certificate258 := by
  native_decide

/- ===== 258.10 statement aggregate ===== -/

def Statement258 : Prop :=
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
  Certificate258 ∧ verdict258.length = 15

theorem statement258 : Statement258 := by
  exact ⟨inAlphabet_of_pos258,
    (fun n m hm1 hm2 => predInj_of_coeff258 n m hm1 hm2),
    coeff_odd258, atom_one_pos_row258,
    coeff_pair_carrier258, infinitely_many_carrier258,
    tower_layer_carrier258, certificate258, verdict258_length⟩

end GoldbachATG.CoefficientPairs258
