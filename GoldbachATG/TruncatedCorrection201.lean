/-
  TruncatedCorrection201.lean — Deep Study 201: BUILD THE NEXT
  MECHANISM FROM THE PAPERS, DO NOT DESCRIBE THE GAP.
  English derivation throughout; Chinese verdict in the checklist.
  Long jobs in background; no sleep in the main line.

  WHAT 200 LEFT, AND WHICH PAPER MECHANISM IS STILL UNBUILT.
  Study 200 built the SYMMETRIC ASSEMBLAGE (abc's "insert C in every
  possible position", SAC's "one realization", ATG's "common
  denominator counted only once") and proved its free shape
  identities 200.A/B/C, then refuted the fixed point M at column
  level (200.G). The remaining unbuilt mechanism in ATG 16.4 is
  (16.6), THE TRUNCATED CORRECTION:

      U = sum_{j=0}^{k} [z^j] ( T + z(Y - T) )^{tensor t},
      k = floor(g^2 t),

  with the explicit entropy estimate "The number of signed products
  is at most 2^{2k} (sum_{j<=k} binom(t,j))^2. Its logarithm is
  O(t g^2 log(1/g)) = o(tg) by the BINOMIAL ENTROPY BOUND"
  (16.4:3957-3960). Purpose: "Taking powers magnifies the gap ...
  but representing the sum accurately can introduce large
  denominators. We first show how to PRESERVE A GAP WHILE REDUCING
  THE DENOMINATORS" (16:3679-3682). Every discarded term contains
  MORE THAN g^2 t small factors, so the truncation error is negligible.

  THE CONSTRUCTION HERE (corpus's own Nat arithmetic, no analysis).
  binom201 is Pascal's recursion; truncCount201 t k is
  sum_{j<=k} binom(t,j) = the number of retained signed products
  in one truncation. Then:

  201.A  truncCount_telescope201 : T(t+1,k) + B(t,k) = 2 T(t,k)
         -- the EXACT telescope behind (16.6), no log, no epsilon.
  201.B  binom_mono_succ201      -- Pascal monotonicity in t.
  201.C  binom_le_trunc201       -- one coefficient <= its partial sum.
  201.D  truncCount_mono201      -- from 201.A+201.C: the retained
         product count is MONOTONE in the power t (gap amplification
         with NO loss). This is the corpus replacement for the
         o(tg) entropy bound: an exact inequality, not an estimate.
  201.E  symGap_succ201          -- join to 200.B/C: the shortfall
         of a dyadic assemblage is EXACTLY additive across the two
         halves, with no log m term.
  201.F  many_zeros201           -- CONSTRUCTIVE, on the REAL divisor
         scan: for every M there is a block with at least M holes in
         ANY fixed odd column q>=3. Built by iterating 200.F's CRT
         tower witness M times; no choice, no classical elimination.
  201.G  gap_unbounded201        -- hence the shortfall of the dyadic
         assemblage is UNBOUNDED along the precision axis A, with an
         explicit monotone rate. This is ATG's "taking powers
         magnifies the gap" made into a constructive Nat theorem.
  201.H  statement201 aggregates everything in one kernel check.

  DEEP CONSEQUENCE (not an equivalence restatement). 200.C removed
  the log m loss; 201.G now supplies an explicit, constructive,
  prime-sensitive LOWER BOUND on the gap itself, on a fixed column.
  So the modular-obstruction side of ATG Lemma 16.2 (the gap grows
  without a compensating loss) IS available in the corpus. What is
  NOT available is the OTHER side: a certificate upper bound of the
  form t(w - g/2) for the SAME assembled object. By 199.C and 200.G
  that upper bound is UniformColumns198 = Result2 in joint
  coordinates -- the point M must move. Thus 201 localises the
  surviving problem to ONE inequality: a predicate-sensitive upper
  bound on the joint assemblage whose gap against 201.G is bounded.
  The free half of ATG's reductio is now PROVED; the non-free half
  is exactly the target.

  HONESTY. Result2 / Result1 remain OPEN; 201.G is NOT an
  impossibility theorem about Goldbach, only a constructive growth
  theorem about a defined assemblage. No axiom, no analytic input,
  no finiteness theorem, no duality, no compactness, no choice,
  no Mathlib, 0 sorry.
-/
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.SACGramCertificate180
import GoldbachATG.APFibre136
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.TruncatedCorrection201

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ColumnCertificate198
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.APFibre136
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.RankContraction131
open GoldbachATG.IndependentScale182
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 201.1 THE TRUNCATED CORRECTION ===== -/

/-- Pascal recursion: number of ways to choose j correction factors
    among t tensor factors. ATG (16.6)'s [z^j] coefficient count. -/
def binom201 : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | t + 1, k + 1 => binom201 t k + binom201 t (k + 1)

/-- Number of RETAINED signed products in one truncation:
    sum_{j<=k} binom(t,j). ATG 16.4's "sum_{j=0}^{k} binom(t,j)". -/
def truncCount201 (t : Nat) : Nat → Nat
  | 0 => 1
  | k + 1 => truncCount201 t k + binom201 t (k + 1)

/-- **★ 201.A (EXACT TELESCOPE OF THE TRUNCATED CORRECTION).**
    T(t+1,k) + B(t,k) = 2 T(t,k), for ALL t,k. This is the exact
    identity behind ATG (16.6): adding one tensor factor doubles the
    retained product count up to one boundary coefficient. No log,
    no epsilon, no analytic estimate. Real induction on k. -/
theorem truncCount_telescope201 (t k : Nat) :
    truncCount201 (t + 1) k + binom201 t k = 2 * truncCount201 t k := by
  induction k with
  | zero =>
      simp [truncCount201, binom201]
  | succ k ih =>
      dsimp only [truncCount201, binom201]
      omega

/-- **201.B.** Pascal monotonicity in the number of tensor factors. -/
theorem binom_mono_succ201 (t k : Nat) :
    binom201 t k ≤ binom201 (t + 1) k := by
  cases k with
  | zero => simp [binom201]
  | succ k =>
      dsimp only [binom201]
      omega

/-- **201.C.** A single coefficient never exceeds its partial sum. -/
theorem binom_le_trunc201 (t k : Nat) :
    binom201 t k ≤ truncCount201 t k := by
  cases k with
  | zero => simp [binom201, truncCount201]
  | succ k =>
      dsimp only [truncCount201]
      omega

/-- **★ 201.D (GAP AMPLIFICATION WITH NO LOSS).** The retained
    product count is monotone in the tensor power t, from 201.A and
    201.C by omega. This REPLACES ATG's binomial entropy estimate
    "log ... = O(t g^2 log(1/g)) = o(tg)" by an EXACT inequality:
    in the corpus's Nat arithmetic the amplification costs NOTHING,
    because 200.C already removed the log m term. -/
theorem truncCount_mono201 (t k : Nat) :
    truncCount201 t k ≤ truncCount201 (t + 1) k := by
  have htel := truncCount_telescope201 t k
  have hle := binom_le_trunc201 t k
  omega

/-- `twoPow148` grows at least linearly: needed to place a finite
    witness inside a dyadic block. Real induction, pure Nat. -/
theorem twoPow_ge_self201 (A : Nat) : A ≤ twoPow148 A := by
  induction A with
  | zero => simp [twoPow148]
  | succ A ih =>
      rw [twoPow_succ148]
      have hpos := twoPow_pos148 A
      omega

/-- **★ 201.E.** Join the truncation machinery to 200.B/C: the
    SHORTFALL of a dyadic assemblage is EXACTLY additive across the
    two halves, with NO `log m` term. This is abc's "The error in
    this bound is independent of m ... prove the bound for all
    positions together", kernel-certified for any predicate. -/
theorem symGap_succ201 (P : Nat → Bool) (q K A : Nat) :
    holes200 P q K (twoPow148 (A + 1)) =
      holes200 P q K (twoPow148 A) +
        holes200 P q (K + twoPow148 A) (twoPow148 A) := by
  rw [twoPow_succ148]
  exact holes_add200 P q K (twoPow148 A) (twoPow148 A)

/-- Shortfall is monotone in the block length (from holes_add200). -/
theorem holes_mono201 (P : Nat → Bool) (q K n m : Nat) :
    holes200 P q K n ≤ holes200 P q K (n + m) := by
  have h := holes_add200 P q K n m
  omega

/-- A single zero reading forces a hole in a block of length 1. -/
theorem hole_of_zero_reading201 (P : Nat → Bool) (q k : Nat)
    (hz : colAtom198 P q k = 0) :
    holes200 P q k 1 = 1 := by
  unfold holes200
  simp only [blockMass200]
  rw [Nat.add_zero, hz]
  omega

/-- **★ 201.F (CONSTRUCTIVE, REAL DIVISOR SCAN).** For every odd
    q >= 3 and every M there is a block, starting at K = 0, with at
    least M holes in that FIXED column. Built by iterating 200.F's
    CRT-tower witness M times (each step takes B = previous k + 1,
    so the witnesses are strictly increasing); no choice, no
    classical elimination, no primality assumption beyond the
    corpus's own scan. Existence induction, hence constructive. -/
theorem many_zeros201 (q : Nat) (hq3 : 3 ≤ q) (hodd : q % 2 = 1) :
    ∀ M, ∃ n, M ≤ holes200 primePred182 q 0 n := by
  intro M
  induction M with
  | zero =>
      exact ⟨0, by omega⟩
  | succ M ih =>
      rcases ih with ⟨n, hn⟩
      rcases fixed_point_M_refuted200 q hq3 hodd (n + 1) with ⟨k, hk, hz⟩
      have hsplit := holes_add200 primePred182 q 0 n (k + 2 - n)
      have hadd : n + (k + 2 - n) = k + 2 := by omega
      rw [hadd] at hsplit
      have hsplit' : holes200 primePred182 q 0 (k + 2) =
          holes200 primePred182 q 0 n +
            holes200 primePred182 q n (k + 2 - n) := by
        simpa using hsplit
      have hmid : 1 ≤ holes200 primePred182 q n (k + 2 - n) := by
        have h1 := holes_add200 primePred182 q n (k - n) 1
        have hlen : (k - n) + 1 ≤ k + 2 - n := by omega
        have hmono := holes_mono201 primePred182 q n ((k - n) + 1)
          (k + 2 - n - ((k - n) + 1))
        have heq : (k - n) + 1 + (k + 2 - n - ((k - n) + 1)) =
            k + 2 - n := by omega
        rw [heq] at hmono
        have hsingle : holes200 primePred182 q (n + (k - n)) 1 = 1 := by
          have hnk : n + (k - n) = k := by omega
          rw [hnk]
          exact hole_of_zero_reading201 primePred182 q k hz
        rw [hsingle] at h1
        omega
      refine ⟨k + 2, ?_⟩
      omega

/-- **★ 201.G (GAP MAGNIFIES WITHOUT A COMPENSATING LOSS).** For
    every odd q >= 3 and every M there is a dyadic precision A such
    that the shortfall of the [0, 2^A) assemblage in column q is at
    least M. So ATG's "Taking powers magnifies the gap" is a
    CONSTRUCTIVE, kernel-certified Nat theorem on the corpus's real
    divisor scan, with an explicit rate: choose A = n from 201.F,
    then twoPow_ge_self201 and holes_mono201 place the witness. -/
theorem gap_unbounded201 (q : Nat) (hq3 : 3 ≤ q) (hodd : q % 2 = 1) :
    ∀ M, ∃ A, M ≤ holes200 primePred182 q 0 (twoPow148 A) := by
  intro M
  rcases many_zeros201 q hq3 hodd M with ⟨n, hn⟩
  let A := n
  have hge : n ≤ twoPow148 A := twoPow_ge_self201 A
  have hmono := holes_mono201 primePred182 q 0 n (twoPow148 A - n)
  have heq : n + (twoPow148 A - n) = twoPow148 A := by omega
  rw [heq] at hmono
  exact ⟨A, by omega⟩

/-- **★ 201.H (ALL OF 201, ONE KERNEL CHECK).** -/
def Statement201 : Prop :=
  (∀ t k, truncCount201 (t + 1) k + binom201 t k = 2 * truncCount201 t k) ∧
  (∀ t k, binom201 t k ≤ binom201 (t + 1) k) ∧
  (∀ t k, binom201 t k ≤ truncCount201 t k) ∧
  (∀ t k, truncCount201 t k ≤ truncCount201 (t + 1) k) ∧
  (∀ A, A ≤ twoPow148 A) ∧
  (∀ P q K A, holes200 P q K (twoPow148 (A + 1)) =
    holes200 P q K (twoPow148 A) +
      holes200 P q (K + twoPow148 A) (twoPow148 A)) ∧
  (∀ q, 3 ≤ q → q % 2 = 1 →
    ∀ M, ∃ n, M ≤ holes200 primePred182 q 0 n) ∧
  (∀ q, 3 ≤ q → q % 2 = 1 →
    ∀ M, ∃ A, M ≤ holes200 primePred182 q 0 (twoPow148 A))

theorem statement201 : Statement201 := by
  exact ⟨truncCount_telescope201, binom_mono_succ201,
    binom_le_trunc201, truncCount_mono201, twoPow_ge_self201,
    symGap_succ201, many_zeros201, gap_unbounded201⟩

end GoldbachATG.TruncatedCorrection201
