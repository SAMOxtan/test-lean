/-
  FlatEdgeSplit145.lean — Deep Study 145.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET, and NO new LAYER. Study 144 proved the
  finite bracket `2 * R_d <= d * legCount144 t` (n >= 1) and reported
  that the bracket is SHARP abstractly but SLACK on the corpus
  (0 equality instances in 22,680 kernels checks). It did NOT
  say what the SLACK is.

  THIS ROUND derives exactly what the slack is, on the SAME objects,
  with a DIFFERENT derivation (not another proof of the bracket):

    (i)   every edge of a 0/1 word is exactly one of four kinds:
          up transition, down transition, flat (1,1), flat (0,0);
          with 144's double-count identity this gives the WORD LEDGER
              d = 2*exc + upEnd + downEnd + bothOne + bothZero;
    (ii)  a flat (1,1) edge of the n-window word along the k-axis is
          EXACTLY an (n+1)-point chain hit, by prod_split137 and
          prod_succ137 (1 <= n is ESSENTIAL, kernel-certified);
    (iii) exchanging the order of the finite fibre sum and the finite
          edge sum (discrete Fubini / double counting) identifies the
          flat (1,1) mass with the (n+1)-point chain mass;
    (iv)  summing the word ledger over prime-leg fibres by the core
          Nat.left_distrib law gives the EXACT SLACK IDENTITY
              d*legCount t = 2*R_d + bilinEnter + dEndMass
                             + chainMass + bothZeroMass  (n >= 1).

  Consequently the frontier's analytic control of R_d is EXACTLY
  EQUIVALENT to an effective LOWER bound on the positive observable
  mass chainMass + bilinEnter + dEndMass + bothZeroMass. No such
  bound is supplied here. result2 remains OPEN.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 6 successful
  full-text BODY reads / 8 attempts): dr145/fine_reading.md.
  Key ones, verbatim:
    * USTC Combinatorics week5 (BODY): "Suppose that we are given
      two finite sets A and B, and a subset S <= A x B. If (a,b) in S,
      then we say that a and b are incident." / "Then we have
      sum_{a in A} N_a = |S| = sum_{b in B} N_b."
    * UCSB Fubini principle (BODY): "Theorem (Fubini's Principle).
      Given a finite sum indexed by i and j we have sum_{i,j} a_ij
      = sum_i (sum_j a_ij) = sum_j (sum_i a_ij)." / "This simple
      observation for finite sums comes from the commutativity and
      associativity of addition".
    * UCLA Network Flows (BODY): "sum_{e in E} alpha(x,e) f(e) = 0"
      for internal vertices, and the exchange of the order of
      summation over vertices and edges in the cut-flux identity.
    * MathWorld DEC (BODY): "The identity d_(k+1) d_k = 0 follows
      from the fact that the boundary of a boundary is zero" /
      "the matrix of d_k is the signed incidence matrix".
    * Columbia scribe11 (BODY, flow decomposition): "Each time we
      extract f_{P_i} or f_{C_j}, there must be some edge e with
      f_e > 0 becoming f_e = 0 ... Hence, k+l <= m".
    * Finite verification (BODY): "a finite verification does not
      entail the unbounded claim" / "This is the whole reason a
      `by decide` proof over a finite list is not a proof of a
      conjecture over an infinite domain."
    * Lean reference (BODY via search): "left_distrib : a*(b+c)
      = a*b + a*c" and "right_distrib : (a+b)*c = a*c + b*c".

  HONESTY: no analytic control of R_d is supplied; R_zero_of_full_chain145
  is VACUOUS on the corpus grid (0 instances with d>0 and legCount>0),
  and this is reported rather than hidden. All Lean in this file is
  pushed to GitHub and compiled by the lean-ci Actions workflow.
-/
import GoldbachATG.ExcursionInjection144
import GoldbachATG.UpMassExchange143
import GoldbachATG.PathInjection142
import GoldbachATG.ExchangeLaw141
import GoldbachATG.KAxisStructure140
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.APFibre136
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.FlatEdgeSplit145

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.Progress
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141
open GoldbachATG.PathInjection142
open GoldbachATG.UpMassExchange143
open GoldbachATG.ExcursionInjection144

/- ===== 145.A BOOKKEEPING NAMES FOR ALREADY-EXISTING ATOMS ===== -/

/-- Number of flat (1,1) edges in the first d edges of a word.
    Structurally recursive on d ONLY. NOT a new layer: it is one of
    the four atomic edge types of the 142/143 transition counts. -/
def bothOneWord145 (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => bothOneWord145 f d +
      (if f d = 1 ∧ f (d + 1) = 1 then 1 else 0)

/-- Number of flat (0,0) edges in the first d edges of a word. -/
def bothZeroWord145 (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => bothZeroWord145 f d +
      (if f d = 0 ∧ f (d + 1) = 0 then 1 else 0)

/-- Count of (n+1)-point chain hits on the first d k-steps of the
    real 137 product word at fibre q. Structurally recursive on d
    ONLY; the index shift is purely additive. -/
def chainWord145 (z q k n : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => chainWord145 z q k n d +
      (if apTailProd137 z q (k + d) (n + 1) = 1 then 1 else 0)

/-- Fibre sums over legal prime legs q <= t. Structurally recursive
    on t ONLY. The leg weight is 144's `leg144`, not a new object. -/
def bothOneMass145 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => bothOneMass145 z k n d t +
      leg144 (t + 1) * bothOneWord145 (trajBit142 z (t + 1) k n) d

def bothZeroMass145 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => bothZeroMass145 z k n d t +
      leg144 (t + 1) * bothZeroWord145 (trajBit142 z (t + 1) k n) d

def dEndMass145 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => dEndMass145 z k n d t +
      leg144 (t + 1) * downEnd144 (trajBit142 z (t + 1) k n) d

def twoExcMass145 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => twoExcMass145 z k n d t +
      leg144 (t + 1) * (2 * excWord144 (trajBit142 z (t + 1) k n) d)

/-- Sum of `d` over the legal legs, as a genuine fibre sum. -/
def dLegMass145 (d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => dLegMass145 d t + d * leg144 (t + 1)

/-- The (n+1)-point chain correlation written as a leg-weighted
    fibre sum. Used only to exchange the order of the two finite
    sums; NOT a new certificate family. -/
def legChainSum145 (z K n : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => legChainSum145 z K n t +
      leg144 (t + 1) *
        (if apTailProd137 z (t + 1) K (n + 1) = 1 then 1 else 0)

/-- The j-axis sum of (n+1)-point chain correlations. Structurally
    recursive on d ONLY. -/
def chainMass145 (z k n t : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => chainMass145 z k n t d + chainCorr137 z (k + d) (n + 1) t

/- ===== 145.B THE WORD LEDGER ===== -/

/-- **145.A (FLAT-EDGE FOUR-WAY SPLIT).** For EVERY 0/1 word f and
    EVERY d, the d edges split into four disjoint atomic types.
    Real induction on d with an atomic four-way split of the last
    edge; all coefficients are the explicit constant 1. -/
theorem flat_word_split145 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    d = upCount142 f d + downCount142 f d +
      bothOneWord145 f d + bothZeroWord145 f d := by
  induction d with
  | zero => simp [upCount142, downCount142, bothOneWord145, bothZeroWord145]
  | succ d ih =>
      simp only [upCount142, downCount142, bothOneWord145, bothZeroWord145]
      have hd := hf d
      have hd1 := hf (d + 1)
      by_cases h0 : f d = 0
      · by_cases h1 : f (d + 1) = 0
        · simp [h0, h1] at ih ⊢ <;> omega
        · have h1' : f (d + 1) = 1 := by omega
          simp [h0, h1, h1'] at ih ⊢ <;> omega
      · have h0' : f d = 1 := by omega
        by_cases h1 : f (d + 1) = 0
        · simp [h0, h0', h1] at ih ⊢ <;> omega
        · have h1' : f (d + 1) = 1 := by omega
          simp [h0, h0', h1, h1'] at ih ⊢ <;> omega

/-- **HEADLINE 145.A' (THE EXACT WORD LEDGER).** For EVERY 0/1 word:
      `d = 2*exc + upEnd + downEnd + bothOne + bothZero`.
    Consequence of 144's `double_count_identity144` and the four-way
    split. Subtraction-free, explicit constant 1, NO analytic input.
    Every edge is accounted for exactly once: two per completed
    excursion, one per unpaired endpoint, one per flat edge. -/
theorem word_ledger145 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    d = 2 * excWord144 f d + upEnd144 f d + downEnd144 f d +
      bothOneWord145 f d + bothZeroWord145 f d := by
  have h1 := double_count_identity144 f hf d
  have h2 := flat_word_split145 f hf d
  omega

/- ===== 145.C FLAT (1,1) EDGES ARE EXACTLY (n+1)-POINT CHAIN HITS ===== -/

/-- A product of two 0/1 values equals 1 iff both equal 1, by an
    atomic four-way split (NO Mathlib `Nat.mul_eq_one`). -/
theorem prod_mul_eq_one145 (a b : Nat) (ha : a ≤ 1) (hb : b ≤ 1) :
    a * b = 1 ↔ a = 1 ∧ b = 1 := by
  constructor
  · intro h
    by_cases ha0 : a = 0
    · have hz : a * b = 0 := by simp [ha0]
      omega
    · have ha1 : a = 1 := by omega
      by_cases hb0 : b = 0
      · have hz : a * b = 0 := by simp [hb0]
        omega
      · have hb1 : b = 1 := by omega
        exact ⟨ha1, hb1⟩
  · intro h
    rcases h with ⟨rfl, rfl⟩
    simp

/-- `prod_succ137` at the level of "equals 1". -/
theorem prod_succ_eq_one145 (z q K n : Nat) :
    apTailProd137 z q K (n + 1) = 1 ↔
      apTailProd137 z q K n = 1 ∧ apTail136 z q (K + n) = 1 := by
  have hs := prod_succ137 z q K n
  have h1 := apTailProd_le_one137 z q K n
  have h2 := apTail_le_one136 z q (K + n)
  rw [hs]
  exact prod_mul_eq_one145
    (apTailProd137 z q K n) (apTail136 z q (K + n)) h1 h2

/-- `prod_split137` at the level of "equals 1". -/
theorem prod_split_eq_one145 (z q K n : Nat) :
    apTailProd137 z q K (n + 1) = 1 ↔
      apTail136 z q K = 1 ∧ apTailProd137 z q (K + 1) n = 1 := by
  have hs := prod_split137 z q K n
  have h1 := apTail_le_one136 z q K
  have h2 := apTailProd_le_one137 z q (K + 1) n
  rw [hs]
  exact prod_mul_eq_one145
    (apTail136 z q K) (apTailProd137 z q (K + 1) n) h1 h2

/-- **HEADLINE 145.B (FLAT (1,1) <=> (n+1)-POINT CHAIN HIT).** For
    `1 <= n`, two consecutive fully-prime n-windows are exactly ONE
    fully-prime (n+1)-window. Proved from the two 137 product
    identities `prod_succ137`/`prod_split137` plus an explicit
    additive index bridge. `1 <= n` is ESSENTIAL: at n=0 the
    equivalence fails (kernel-certified in dr145/check.py, 72
    failures), so it is NOT assumed away. -/
theorem bothOne_iff_chain145 (z q K n : Nat) (hn : 1 ≤ n) :
    (apTailProd137 z q K n = 1 ∧ apTailProd137 z q (K + 1) n = 1) ↔
      apTailProd137 z q K (n + 1) = 1 := by
  cases n with
  | zero => omega
  | succ m =>
      have hA := prod_succ_eq_one145 z q K (m + 1)
      have hB := prod_split_eq_one145 z q K (m + 1)
      have hC := prod_succ_eq_one145 z q (K + 1) m
      have hidx : (K + 1) + m = K + (m + 1) := by omega
      constructor
      · intro h
        have hC' := hC.mp h.2
        have hb : apTail136 z q (K + (m + 1)) = 1 := by
          simpa [hidx] using hC'.2
        exact hA.mpr ⟨h.1, hb⟩
      · intro h
        exact ⟨(hA.mp h).1, (hB.mp h).2⟩

/-- The two successor increments agree as `if`-expressions; the
    additive index bridge is applied by `simp`, NOT `rw`, because
    the term sits inside a dependent `Decidable` instance. -/
theorem bothOne_word_step145 (z q k n d : Nat) (hn : 1 ≤ n) :
    (if trajBit142 z q k n d = 1 ∧ trajBit142 z q k n (d + 1) = 1
      then 1 else 0) =
      (if apTailProd137 z q (k + d) (n + 1) = 1 then 1 else 0) := by
  have hidx : k + (d + 1) = (k + d) + 1 := by omega
  have hiff := bothOne_iff_chain145 z q (k + d) n hn
  by_cases h : apTailProd137 z q (k + d) (n + 1) = 1
  · have hc : trajBit142 z q k n d = 1 ∧
        trajBit142 z q k n (d + 1) = 1 := by
      have hc' := hiff.mpr h
      constructor
      · simpa [trajBit142] using hc'.1
      · simpa [trajBit142, hidx] using hc'.2
    simp [h, hc]
  · have hc : ¬ (trajBit142 z q k n d = 1 ∧
        trajBit142 z q k n (d + 1) = 1) := by
      intro hc
      have hc1 : apTailProd137 z q (k + d) n = 1 := by
        simpa [trajBit142] using hc.1
      have hc2 : apTailProd137 z q ((k + d) + 1) n = 1 := by
        simpa [trajBit142, hidx] using hc.2
      exact h (hiff.mp ⟨hc1, hc2⟩)
    simp [h, hc]

/-- Auxiliary: the abstract chain word equals the flat (1,1) word on
    the real trajectory word. Real induction on d. -/
theorem chainWord_eq_bothOne145 (z q k n d : Nat) (hn : 1 ≤ n) :
    chainWord145 z q k n d = bothOneWord145 (trajBit142 z q k n) d := by
  induction d with
  | zero => simp [chainWord145, bothOneWord145]
  | succ d ih =>
      simp only [chainWord145, bothOneWord145]
      have hs := bothOne_word_step145 z q k n d hn
      omega

/-- The successor increment of `bothOneWord145` on the REAL word is
    the (n+1)-point chain bit at the new edge. -/
theorem bothOneWord_succ145 (z q k n d : Nat) (hn : 1 ≤ n) :
    bothOneWord145 (trajBit142 z q k n) (d + 1) =
      bothOneWord145 (trajBit142 z q k n) d +
        (if apTailProd137 z q (k + d) (n + 1) = 1 then 1 else 0) := by
  have h1 := chainWord_eq_bothOne145 z q k n (d + 1) hn
  have h2 := chainWord_eq_bothOne145 z q k n d hn
  simp only [chainWord145] at h1
  omega

/-- **145.D (CHAIN CORRELATION AS A LEG-WEIGHTED FIBRE SUM).**
    `chainCorr137 z K (n+1) t = sum_{q<=t} leg144 q * [P(q,K,n+1)=1]`.
    Real induction on t; the succ step expands `leg144` ONCE with
    `simp only` and reduces all ifs to numerals by atomic splits,
    with the explicit long-form negation bridge `hQ` in the
    `hP`-false branch (the compiler lesson of Study 144). -/
theorem chainCorr_eq_legSum145 (z K n t : Nat) :
    chainCorr137 z K (n + 1) t = legChainSum145 z K n t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [chainCorr137, legChainSum145, leg144]
      by_cases hP : CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1
      · by_cases hB : apTailProd137 z (t + 1) K (n + 1) = 1
        · simp [hP, hB] at ih ⊢ <;> omega
        · simp [hP, hB] at ih ⊢ <;> omega
      · have hQ : ¬ (CoreAttack112.primeB (t + 1) = true ∧
            (t + 1) % 2 = 1 ∧
            apTailProd137 z (t + 1) K (n + 1) = 1) := by
          intro h
          exact hP ⟨h.1, h.2.1⟩
        simp [hP, hQ] at ih ⊢ <;> omega

/-- **145.D' (THE d-SUCC EQUATION OF THE FIBRE MASS).** The new
    fibre's contribution is exactly the (n+1)-point chain bit sum.
    Real induction on t with an explicit `Nat.left_distrib` bridge. -/
theorem bothOneMass_succ145 (z k n d t : Nat) (hn : 1 ≤ n) :
    bothOneMass145 z k n (d + 1) t =
      bothOneMass145 z k n d t + legChainSum145 z (k + d) n t := by
  induction t with
  | zero => simp [bothOneMass145, legChainSum145]
  | succ t ih =>
      simp only [bothOneMass145, legChainSum145]
      have hw := bothOneWord_succ145 z (t + 1) k n d hn
      have hdist : leg144 (t + 1) *
          (bothOneWord145 (trajBit142 z (t + 1) k n) d +
            (if apTailProd137 z (t + 1) (k + d) (n + 1) = 1 then 1 else 0)) =
          leg144 (t + 1) * bothOneWord145 (trajBit142 z (t + 1) k n) d +
            leg144 (t + 1) *
              (if apTailProd137 z (t + 1) (k + d) (n + 1) = 1 then 1 else 0) := by
        simpa using Nat.left_distrib (leg144 (t + 1))
          (bothOneWord145 (trajBit142 z (t + 1) k n) d)
          (if apTailProd137 z (t + 1) (k + d) (n + 1) = 1 then 1 else 0)
      rw [hw, hdist]
      omega

/-- The d=0 mass is zero for EVERY fibre cutoff t: `bothOneMass145`
    recurses on t, so the zero-d base needs its OWN induction on t
    (compiler-diagnosed, run 51843683907). NOT an assumption. -/
theorem bothOneMass_zero_d145 (z k n t : Nat) :
    bothOneMass145 z k n 0 t = 0 := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [bothOneMass145, bothOneWord145]
      simp at ih ⊢ <;> omega

/-- **HEADLINE 145.D'' (DISCRETE FUBINI / DOUBLE COUNTING).** For
    `1 <= n`, exchanging the order of the two finite sums gives
    `bothOneMass145 = chainMass145`. Corpus shadow of
    "sum_{a in A} N_a = |S| = sum_{b in B} N_b" (BODY) and of the
    UCLA incidence-matrix exchange of the order of summation.
    NOT a new layer, NOT a bound on the target. -/
theorem bothOne_eq_chainMass145 (z k n d t : Nat) (hn : 1 ≤ n) :
    bothOneMass145 z k n d t = chainMass145 z k n t d := by
  induction d with
  | zero =>
      simp [chainMass145]
      exact bothOneMass_zero_d145 z k n t
  | succ d ih =>
      simp only [chainMass145]
      have h1 := bothOneMass_succ145 z k n d t hn
      have h2 := chainCorr_eq_legSum145 z (k + d) n t
      omega

/- ===== 145.E THE EXACT SLACK IDENTITY ===== -/

theorem two_mul_leg145 (L E : Nat) : L * (2 * E) = 2 * (L * E) := by
  calc
    L * (2 * E) = (L * 2) * E := by
      simpa using (Nat.mul_assoc L 2 E).symm
    _ = (2 * L) * E := by
      have hc : L * 2 = 2 * L := by simpa using Nat.mul_comm L 2
      rw [hc]
    _ = 2 * (L * E) := by
      simpa using (Nat.mul_assoc 2 L E)

theorem dLegMass_eq_mul_legCount145 (d t : Nat) :
    dLegMass145 d t = d * legCount144 t := by
  induction t with
  | zero => simp [dLegMass145, legCount144]
  | succ t ih =>
      simp only [dLegMass145, legCount144]
      have hdist : d * (legCount144 t + leg144 (t + 1)) =
          d * legCount144 t + d * leg144 (t + 1) := by
        simpa using Nat.left_distrib d (legCount144 t) (leg144 (t + 1))
      rw [hdist]
      omega

theorem twoExcMass_eq_two_excMass145 (z k n d t : Nat) :
    twoExcMass145 z k n d t = 2 * excMass144 z k n d t := by
  induction t with
  | zero => simp [twoExcMass145, excMass144]
  | succ t ih =>
      simp only [twoExcMass145, excMass144]
      have hdist : 2 * (excMass144 z k n d t +
          leg144 (t + 1) * excWord144 (trajBit142 z (t + 1) k n) d) =
        2 * excMass144 z k n d t +
          2 * (leg144 (t + 1) * excWord144 (trajBit142 z (t + 1) k n) d) := by
        simpa using Nat.left_distrib 2 (excMass144 z k n d t)
          (leg144 (t + 1) * excWord144 (trajBit142 z (t + 1) k n) d)
      have hm := two_mul_leg145 (leg144 (t + 1))
        (excWord144 (trajBit142 z (t + 1) k n) d)
      rw [hdist, hm]
      omega

/-- **HEADLINE 145.E (FIBRE-SUM WORD LEDGER).** For EVERY z,k,n,d,t:
    `dLegMass = twoExcMass + hendSum + dEndMass + bothOneMass +
    bothZeroMass`. Real induction on t; the succ step uses the exact
    word ledger on the new fibre, `Nat.mul_comm` once, and the CORE
    `Nat.left_distrib` law to distribute a leg weight over the
    five-term ledger. Explicit constant 1 throughout, subtraction-
    free, NO analytic input, NO new layer. -/
theorem fibre_ledger_sum145 (z k n d t : Nat) :
    dLegMass145 d t =
      twoExcMass145 z k n d t + hendSum144 z k n d t +
        dEndMass145 z k n d t + bothOneMass145 z k n d t +
          bothZeroMass145 z k n d t := by
  induction t with
  | zero => simp [dLegMass145, twoExcMass145, hendSum144, dEndMass145,
                  bothOneMass145, bothZeroMass145]
  | succ t ih =>
      simp only [dLegMass145, twoExcMass145, hendSum144, dEndMass145,
                 bothOneMass145, bothZeroMass145]
      have hf : ∀ j, trajBit142 z (t + 1) k n j ≤ 1 := by
        intro j
        exact apTailProd_le_one137 z (t + 1) (k + j) n
      have hw := word_ledger145 (trajBit142 z (t + 1) k n) hf d
      have hstep : d * leg144 (t + 1) =
          leg144 (t + 1) *
            (2 * excWord144 (trajBit142 z (t + 1) k n) d +
              upEnd144 (trajBit142 z (t + 1) k n) d +
              downEnd144 (trajBit142 z (t + 1) k n) d +
              bothOneWord145 (trajBit142 z (t + 1) k n) d +
              bothZeroWord145 (trajBit142 z (t + 1) k n) d) := by
        rw [Nat.mul_comm d (leg144 (t + 1))]
        exact congrArg (fun x => leg144 (t + 1) * x) hw
      rw [hstep]
      simp only [Nat.left_distrib]
      omega

/-- **HEADLINE 145.E' (EXACT SLACK IDENTITY, `1 <= n`).** Replacing
    the two excursion masses by `2*excMass` and the flat (1,1) mass
    by the (n+1)-point chain mass gives
      `d*legCount t = 2*excMass + hendSum + dEndMass + chainMass +
       bothZeroMass`. This is the EXACT additive decomposition of
    the slack of 144's bracket, NOT another proof of the bracket. -/
theorem exact_slack_identity145 (z k n d t : Nat) (hn : 1 ≤ n) :
    d * legCount144 t =
      2 * excMass144 z k n d t + hendSum144 z k n d t +
        dEndMass145 z k n d t + chainMass145 z k n t d +
          bothZeroMass145 z k n d t := by
  have h1 := fibre_ledger_sum145 z k n d t
  have h2 := dLegMass_eq_mul_legCount145 d t
  have h3 := twoExcMass_eq_two_excMass145 z k n d t
  have h4 := bothOne_eq_chainMass145 z k n d t hn
  omega

/-- **HEADLINE 145.E'' (THE SLACK OF THE ROUND-TRIP BRACKET).** For
    `1 <= n` and EVERY z,k,t,d:
      `d*legCount t = 2*R_d + bilinEnter + dEndMass + chainMass +
       bothZeroMass`.
    From 144's `R_eq_excMass144` and `hendSum_eq_bilinEnter144`.
    All five terms on the right are POSITIVE OBSERVABLE MASSES.
    Therefore an effective analytic control of R_d (the frontier)
    is EXACTLY EQUIVALENT to an effective LOWER bound on
    `chainMass + bilinEnter + dEndMass + bothZeroMass`.
    NOT an analytic control, NOT a bound ON THE TARGET. -/
theorem R_slack_identity145 (z k n t d : Nat) (hn : 1 ≤ n) :
    d * legCount144 t =
      2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
        dEndMass145 z k n d t + chainMass145 z k n t d +
          bothZeroMass145 z k n d t := by
  have h1 := exact_slack_identity145 z k n d t hn
  have h2 := R_eq_excMass144 z k n t d hn
  have h3 := hendSum_eq_bilinEnter144 z k n d t
  omega

/-- **HEADLINE 145.F (EXACT EQUALITY CONDITION OF THE BRACKET).**
    For `1 <= n`, `2*R_d = d*legCount t` iff ALL FOUR observable
    slack masses vanish. Study 144 only kernel-certified that there
    are 0 such sharp instances on its grid; here the equality
    condition is a PROVED general theorem. -/
theorem bracket_equality_condition145 (z k n t d : Nat) (hn : 1 ≤ n) :
    (2 * roundTrip141 z k n t d = d * legCount144 t) ↔
      (bilinEnter140 z k n d t + dEndMass145 z k n d t +
        chainMass145 z k n t d + bothZeroMass145 z k n d t = 0) := by
  have h := R_slack_identity145 z k n t d hn
  omega

/-- **145.F' (EXACT R=0 CRITERION).** The round-trip remainder
    vanishes iff the four observable masses are MAXIMAL. This is the
    precise reduction of the frontier to a LOWER bound on the
    (n+1)-point chain mass. -/
theorem R_zero_iff_full_slack145 (z k n t d : Nat) (hn : 1 ≤ n) :
    (roundTrip141 z k n t d = 0) ↔
      (bilinEnter140 z k n d t + dEndMass145 z k n d t +
        chainMass145 z k n t d + bothZeroMass145 z k n d t =
          d * legCount144 t) := by
  have h := R_slack_identity145 z k n t d hn
  omega

/-- **145.F'' (NO-EXCURSION CRITERION, HONESTLY VACUOUS).** If the
    (n+1)-point chain mass alone is maximal, then R_d = 0. Proved,
    but reported VACUOUS on the corpus grid: 0 instances with d>0
    and legCount>0 satisfy the hypothesis (dr145/check.py). It is
    NOT presented as a decision tool for the conjecture. -/
theorem R_zero_of_full_chain145 (z k n t d : Nat) (hn : 1 ≤ n)
    (h : chainMass145 z k n t d = d * legCount144 t) :
    roundTrip141 z k n t d = 0 := by
  have h1 := R_slack_identity145 z k n t d hn
  omega

/- ===== 145.G KERNEL CERTIFICATES AND FRONTIER ===== -/

/-- The abstract word ledger is SHARP: the alternating word of four
    edges has `2*exc = d` and both flat masses zero. Values computed
    independently in Python BEFORE being stated (dr145/check.py). -/
theorem word_ledger_sharp145 :
    2 * excWord144 (fun j => if j % 2 = 0 then 0 else 1) 4 = 4 ∧
      bothOneWord145 (fun j => if j % 2 = 0 then 0 else 1) 4 = 0 ∧
        bothZeroWord145 (fun j => if j % 2 = 0 then 0 else 1) 4 = 0 := by
  native_decide

/-- The exact five-term slack at the surviving 141.E discriminating
    witness: `2*R + bilinEnter + dEnd + chainMass + bothZero = 52`.
    Values computed independently in Python BEFORE being stated. -/
theorem slack_witness145 :
    chainMass145 3 7 3 105 2 = 4 ∧
      bothOneMass145 3 7 3 2 105 = 4 ∧
        bothZeroMass145 3 7 3 2 105 = 40 ∧
          dEndMass145 3 7 3 2 105 = 3 ∧
            excMass144 3 7 3 2 105 = 1 ∧
              roundTrip141 3 7 3 105 2 = 1 ∧
                legCount144 105 = 26 ∧
                  2 * roundTrip141 3 7 3 105 2 +
                    bilinEnter140 3 7 3 2 105 + dEndMass145 3 7 3 2 105 +
                    chainMass145 3 7 3 105 2 +
                    bothZeroMass145 3 7 3 2 105 = 2 * legCount144 105 ∧
                  chainCorr137 3 7 4 105 = 2 ∧
                    chainCorr137 3 9 4 105 = 3 := by
  native_decide

/-- The discriminating witness survives: the endpoint split and two
    of the four slack masses are IDENTICAL at k=4 and k=7, while
    R_d = 0 vs 1 and chainMass = 5 vs 4, bothZero = 41 vs 40.
    So the exact slack identity does NOT make the endpoint split
    determine R_d. -/
theorem witness_survives145 :
    roundTrip141 3 4 3 105 2 = 0 ∧
      roundTrip141 3 7 3 105 2 = 1 ∧
        bilinEnter140 3 4 3 2 105 = 3 ∧
          bilinEnter140 3 7 3 2 105 = 3 ∧
            dEndMass145 3 4 3 2 105 = 3 ∧
              dEndMass145 3 7 3 2 105 = 3 ∧
                chainMass145 3 4 3 105 2 = 5 ∧
                  chainMass145 3 7 3 105 2 = 4 ∧
                    bothZeroMass145 3 4 3 2 105 = 41 ∧
                      bothZeroMass145 3 7 3 2 105 = 40 := by
  native_decide

def Frontier145 : Prop :=
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      d = upCount142 f d + downCount142 f d +
        bothOneWord145 f d + bothZeroWord145 f d) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      d = 2 * excWord144 f d + upEnd144 f d + downEnd144 f d +
        bothOneWord145 f d + bothZeroWord145 f d) ∧
  (∀ z q K n, 1 ≤ n →
      ((apTailProd137 z q K n = 1 ∧ apTailProd137 z q (K + 1) n = 1) ↔
        apTailProd137 z q K (n + 1) = 1)) ∧
  (∀ z k n d t, 1 ≤ n →
      bothOneMass145 z k n d t = chainMass145 z k n t d) ∧
  (∀ z k n d t,
      dLegMass145 d t = twoExcMass145 z k n d t + hendSum144 z k n d t +
        dEndMass145 z k n d t + bothOneMass145 z k n d t +
          bothZeroMass145 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      d * legCount144 t =
        2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
          dEndMass145 z k n d t + chainMass145 z k n t d +
            bothZeroMass145 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      ((2 * roundTrip141 z k n t d = d * legCount144 t) ↔
        (bilinEnter140 z k n d t + dEndMass145 z k n d t +
          chainMass145 z k n t d + bothZeroMass145 z k n d t = 0))) ∧
  Frontier144 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier145_compiles : Frontier145 := by
  exact ⟨flat_word_split145, word_ledger145, bothOne_iff_chain145,
         bothOne_eq_chainMass145, fibre_ledger_sum145, R_slack_identity145,
         bracket_equality_condition145, frontier144_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem local_certificate145 :
    chainMass145 3 7 3 105 2 = 4 ∧ bothZeroMass145 3 7 3 2 105 = 40 := by
  native_decide

def probe145 : List Nat :=
  [chainMass145 3 7 3 105 2, bothOneMass145 3 7 3 2 105,
   bothZeroMass145 3 7 3 2 105, dEndMass145 3 7 3 2 105,
   legCount144 105, excMass144 3 7 3 2 105,
   roundTrip141 3 7 3 105 2]

theorem probe145_value :
    probe145 = [4, 4, 40, 3, 26, 1, 1] := by
  native_decide

end GoldbachATG.FlatEdgeSplit145
