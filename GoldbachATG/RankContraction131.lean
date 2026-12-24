/-
  RankContraction131.lean — Deep Study 131.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. Study 130 LIFTED the reflection
  symmetry from the STEP predicate to the COUNTING FUNCTION
  (`m123_reflect_complement130`), proved the exact `|S| = |Fix| + 2k`
  doubling identity and the reflection commutation of `nthHit129`,
  and showed unconditional exact halving at CRT points. Study 131
  changes the OBJECT again: from the counting function's reflection
  duality to the RANK-RESOLVED GEOMETRY OF THE HIT SEQUENCE. It proves
  the exact CONJUGATION IDENTITY of the counting function, exact
  PALINDROMY of the gap sequence, and (the headline) an UNCONDITIONAL
  FIXED-WIDTH SLIDING WINDOW for EVERY rank j: the j-th witness at a
  CRT point lies in `[2z+2+(j-1), H-(K-j)]`, a window whose exact
  width `H-K-2z-1` is INDEPENDENT of j, and whose j=1 case STRICTLY
  TIGHTENS 130's upper endpoint H by `K-1`. No plateau hypothesis is
  needed anywhere in this round.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY, no news, no direct-conjecture
  keyword in any query):
    * arXiv 2608.03243 "On Partitions with Palindromic Gap Sequences":
      "**We say the partition λ has a palindromic gap sequence if the
      sequence of consecutive differences g(λ) = (λ2-λ1, ...,
      λm-λm-1) is a palindrome, that is λ_{i+1}-λ_i =
      λ_{m-i+1}-λ_{m-i}**"; "**λ_i + λ_{ℓ+1-i} = λ_1 + λ_ℓ**";
      "**the Ferrers diagram ... is self-complementary under a 180°
      rotation inside the rectangle**".
    * Zenodo 22861859 "The Gapping Mechanism of the Prime Field
      Architecture": "**the Gap Signal Self-Duality Theorem proves
      that Δ_P1 is palindromic if and only if the P1 fiber is closed
      under the Mod30 reflection law R_30(r) = 30 - r**".
    * OEIS A400282: "**Self-conjugacy means the diagram is invariant
      under reflection in the main diagonal (transposition), and
      palindromicity means it is invariant under the half-turn**";
      "**symmetric with respect to both diagonals of this square and
      under the half-turn about its center**".
    * Watkins "Order Statistics" (Arizona PDF): "**The order
      statistics X_(1),...,X_(n) is the increasing ordered
      arrangement of the sample**"; "**S_n ≥ j if and only if at
      least j of the X_i ≤ x ... if and only if the j-th order
      statistic X_(j) ≤ x**"; "**The sample range R = X_(n) -
      X_(1)**".
    * KnowLPedia "Index bound for subsequences": "**If n_1 < n_2 <
      ... are positive integers, then n_k ≥ k**"; "**Proof. By
      induction**".
    * Math SE 4943782: "**For any k ≥ j ... we have that a_k > a_j +
      k - j - 1. We can prove it by induction**"; "**a_n ≥ n +
      (a_1 - 1)**".
    * Stanley "Combinatorial Reciprocity Theorems" and Hopkins
      "Combinatorial reciprocity for non-intersecting paths": "**A
      combinatorial reciprocity theorem is a result which
      establishes a kind of duality between two related enumeration
      problems**"; "**It's a 'hidden duality.'**".
    * A GENERALIZATION OF CONJUGATION OF INTEGER PARTITIONS (Vienna):
      "**The conjugate of a remainder diagram is obtained ... by
      reflecting about the main diagonal**"; "**Construction 2 ... is
      an involution on partitions ... that interchanges r_s and
      c_s**".
    * rainwangphy "op869_orient_pairs_half": "**For every pair c in C,
      exactly half of all subsets in F cross c**"; "**Because this
      flip is an involution on F, it provides a bijection**".
    * Zenodo 22388981 "Unimodality of products of binary cyclotomic
      factors": "**We prove that if d is gapless then P_d is
      palindromic, unimodal, and strictly positive on a contiguous
      range of degrees**"; "**The proof is elementary**".
    * Lean 4 Reference Manual "Natural Numbers": "**自然数是一个归纳类型,
      所以 induction 策略可用于证明全称量化的陈述**".
    * Retained 118-130 licences (finite expansion with guard retained,
      least upper envelope attained by an operand, bounded-quantifier
      duality, `leastBy127` four generic laws, local certification,
      CRT arc, discrete IVT, generalized inverse / unranking,
      reflection pairing, halving bound, two-sided brackets, sign
      reversing involutions, Waldo's involution, involution
      principle, exact doubling, reflection complement, exact
      halving), NOT repeated.

  ===== HEADLINE RESULTS =====
  131.A `m123_reflect_conjugate131`: for EVEN N and q <= N,
       `m123 (N-q) N + m123 q N = m123 N N + step129 q N`. Exact
       self-duality of the counting function as an involution on the
       (position, rank) pair; generalises 130's complement identity
       (which used the index N-q-1) by including the reflected step.
  131.B `hitGap131`, HEADLINE `hitGap_palindrome131`: the gap sequence
       of the hit positions is PALINDROMIC,
       `hitGap N j = hitGap N (T-j)` for 1<=j<T; proved from the two
       reflection-commutation identities by strict monotonicity.
  131.C `nthHit_gap_le131` (real induction on rank), `halfCount131`,
       HEADLINE `crt_rank_lower131` / `crt_rank_upper131` /
       `crt_rank_reflect131` / `crt_rank_window_width131` /
       `crt_rank_contraction131`: UNCONDITIONAL exact fixed-width
       sliding window for every rank, and the reflected partner
       bracket. `crt_first_hit_window131` STRICTLY tightens 130's
       upper endpoint by `K-1`.
  131.D `Frontier131`, `local_certificate131`, `probe131`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `rC`, `m123`, `gapCount119`, `localCut127`, `nthHit129`,
  `step129`, `crtPoint123`, `oddProd123`. No analytic theorem is
  imported or assumed; (T8), ATG Theorem 16.7, holomorphic rigidity,
  Selberg's sieve, Chebyshev's pi bound, zero-density estimates and
  Matomaki local sparsity remain UNFORMALISED. Nothing here proves
  Result2, produces N0, proves `0 < halfCount131 z k` (that IS the
  quantitative conjecture), or constructs an effective uniform bound
  on `localCut127`. Result2 and Result1 remain OPEN; the conjecture is
  NOT refuted -- the aim is its proof. No new axioms, no sorry, no
  Classical.choice, no Mathlib, no `by_contra`, no `fin_cases`, no
  `use`.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.PrimeDensity117
import GoldbachATG.SievePlateau118
import GoldbachATG.ExactAccounting119
import GoldbachATG.ShiftCertificate120
import GoldbachATG.UnionCertificates121
import GoldbachATG.PrimeFamily122
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.LeastCutoff126
import GoldbachATG.Progress
import GoldbachATG.LocalCutoff127
import GoldbachATG.ArcCharacterization128
import GoldbachATG.DiscreteInversion129
import GoldbachATG.ReflectionDuality130

namespace GoldbachATG.RankContraction131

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

/- ===== 131.1 THEOREM 131.A: exact conjugation identity ===== -/

/-- **HEADLINE 131.A (EXACT CONJUGATION IDENTITY OF THE COUNTING
    FUNCTION).** For EVEN N and every q <= N,
        `m123 (N-q) N + m123 q N = m123 N N + step129 q N`.
    This is the self-duality of the cumulative count as an involution
    on the (position, rank) pair (the Vienna conjugation licence and
    Hopkins' "**hidden duality**"), strictly stronger than 130's
    complement identity which used the index `N-q-1`. Proof: for
    q = N use `step129_endpoint_zero130`; for q < N use
    `m123_reflect_complement130` at W = q, the corpus recursion
    `m123_succ_step129` at `N-q-1`, and `step_reflect129 q N` to
    identify the two increments. -/
theorem m123_reflect_conjugate131 (N q : Nat) (hN2 : N % 2 = 0)
    (hq : q ≤ N) :
    m123 (N - q) N + m123 q N = m123 N N + step129 q N := by
  by_cases hqN : q = N
  · subst q
    rw [step129_endpoint_zero130 N hN2]
    simp [m123]
  · have hqNlt : q < N := by omega
    have hcomp := m123_reflect_complement130 N q hN2 hqNlt
    have heq := m123_succ_step129 (N - q - 1) N
    have hidx : N - q - 1 + 1 = N - q := by omega
    rw [hidx] at heq
    have href := step_reflect129 q N hq hN2
    omega

/- ===== 131.2 THEOREM 131.B: palindromy of the gap sequence ===== -/

/-- The gap between consecutive hit positions. This is an auxiliary
    recursive-free definition on the corpus's own generalized inverse;
    NOT a new method, interface or model. -/
def hitGap131 (N j : Nat) : Nat := nthHit129 N (j + 1) - nthHit129 N j

/-- **HEADLINE 131.B (EXACT PALINDROMY OF THE GAP SEQUENCE).** For
    even N with T = m123 N N >= 1 and 1 <= j < T,
        `hitGap131 N j = hitGap131 N (T - j)`.
    This is the arXiv 2608.03243 palindromic-gap condition
    `λ_{i+1}-λ_i = λ_{m-i+1}-λ_{m-i}` and the Zenodo "**Gap Signal
    Self-Duality Theorem**" realised on the corpus's own hit
    sequence. Proof: reflection commutation at ranks j and j+1 gives
    `nthHit j + nthHit (T-j+1) = N` and
    `nthHit (j+1) + nthHit (T-j) = N`; strict monotonicity of
    `nthHit129` at the two ends makes the Nat subtractions exact,
    and omega finishes. -/
theorem hitGap_palindrome131 (N j : Nat) (hN2 : N % 2 = 0)
    (hT : 1 ≤ m123 N N) (hj : 1 ≤ j) (hjT : j < m123 N N) :
    hitGap131 N j = hitGap131 N (m123 N N - j) := by
  let T : Nat := m123 N N
  have hc1 := nthHit_reflect_commute130 N j hN2 hT hj (by omega)
  have hc2 := nthHit_reflect_commute130 N (j + 1) hN2 hT (by omega) (by omega)
  have hidxA : T - (j + 1) + 1 = T - j := by
    dsimp [T]
    omega
  rw [hidxA] at hc2
  have hmono1 := nthHit_strict_mono129 N j hj
    (nthHit_found129 N (j + 1) (by omega))
  have hmono2 := nthHit_strict_mono129 N (T - j) (by dsimp [T]; omega)
    (nthHit_found129 N (T - j + 1) (by dsimp [T]; omega))
  unfold hitGap131
  dsimp [T] at hc1 hc2 hmono1 hmono2 ⊢
  omega

/-- Gaps are strictly positive: the hit positions strictly increase.
    This is the "**increasing ordered arrangement of the sample**"
    licence made exact on the corpus's unranking. -/
theorem hitGap_pos131 (N j : Nat) (hT : 1 ≤ m123 N N)
    (hj : 1 ≤ j) (hjT : j < m123 N N) :
    1 ≤ hitGap131 N j := by
  unfold hitGap131
  have hs := nthHit_strict_mono129 N j hj (nthHit_found129 N (j + 1) (by omega))
  omega

/- ===== 131.3 THEOREM 131.C: rank-resolved contraction ===== -/

/-- **REAL INDUCTION ON RANK.** For a strictly increasing integer
    sequence, the j-th and (j+t)-th terms differ by at least t;
    KnowLPedia "**n_k ≥ k**" and Math SE 4943782 "**a_k > a_j + k -
    j - 1. We can prove it by induction**" realised on `nthHit129`
    via `nthHit_strict_mono129`. No Mathlib monotonicity library. -/
theorem nthHit_gap_le131 (N j t : Nat) (hj : 1 ≤ j)
    (hjt : j + t ≤ m123 N N) :
    nthHit129 N j + t ≤ nthHit129 N (j + t) := by
  revert hjt
  induction t with
  | zero =>
      intro hjt
      simp
  | succ t ih =>
      intro hjt
      have ih' := ih (by omega)
      have hf := nthHit_found129 N (j + t + 1) (by omega)
      have hs := nthHit_strict_mono129 N (j + t) (by omega) (by simpa using hf)
      omega

/-- The exact half count at a CRT point, `K = m123 H P` with
    H = oddProd123 z*(k+1), is a DECIDABLE corpus quantity, not an
    unknown constant. -/
def halfCount131 (z k : Nat) : Nat :=
  m123 (oddProd123 z * (k + 1)) (crtPoint123 z k)

/-- **THE LOWER ENDPOINT.** Every hit at a CRT point is >= 2z+2.
    Real proof from `crt_zero_all124`, `nthHit_step_one129` and
    `m123_mono124`: a hit at or below 2z+1 would force its prefix
    count to be 0 although it equals j >= 1. -/
theorem crt_hit_lower131 (z k j : Nat) (hz : 2 ≤ z)
    (hj : 1 ≤ j) (hjT : j ≤ m123 (crtPoint123 z k) (crtPoint123 z k)) :
    2 * z + 2 ≤ nthHit129 (crtPoint123 z k) j := by
  let P : Nat := crtPoint123 z k
  have hz0 := crt_zero_all124 z k hz
  have hf := nthHit_found129 P j hjT
  have hs := nthHit_step_one129 P j hj hf
  by_cases hle : nthHit129 P j ≤ 2 * z + 1
  · have hm := m123_mono124 (nthHit129 P j) (2 * z + 1) P hle
    dsimp [P] at hm hs hz0
    omega
  · omega

/-- **HEADLINE 131.C (EXACT LOWER BRACKET FOR EVERY RANK).** For
    1 <= j <= K = halfCount131 z k,
        `2*z+2+(j-1) <= nthHit129 P j`.
    The first j hits are distinct and all >= 2*z+2, so the j-th hit
    is at least the lower endpoint plus (j-1). This is the exact
    "**a_k > a_j + k - j - 1**" index bound applied to the true
    counter; UNCONDITIONAL (no plateau). -/
theorem crt_rank_lower131 (z k j : Nat) (hz : 2 ≤ z)
    (hj : 1 ≤ j) (hjK : j ≤ halfCount131 z k) :
    2 * z + 2 + (j - 1) ≤ nthHit129 (crtPoint123 z k) j := by
  let P : Nat := crtPoint123 z k
  let K : Nat := halfCount131 z k
  let T : Nat := m123 P P
  have hhalve := crt_exact_halving130 z k hz
  have hT : 1 ≤ T := by
    dsimp [T, P, K] at hhalve ⊢
    omega
  have hfirst := crt_hit_lower131 z k 1 hz (by omega) (by dsimp [T, P] at hT; omega)
  have hgap := nthHit_gap_le131 P 1 (j - 1) (by omega)
    (by dsimp [T, P, K] at hhalve ⊢; omega)
  have hidx : 1 + (j - 1) = j := by omega
  rw [hidx] at hgap
  dsimp [P] at hfirst hgap ⊢
  omega

/-- **HEADLINE 131.C' (EXACT UPPER BRACKET FOR EVERY RANK).** For
    1 <= j <= K,
        `nthHit129 P j <= H - (K - j)`,
    with H = oddProd123 z*(k+1). The K hits in the first half are
    distinct and all <= H, so there are at least K-j further hits
    after the j-th. UNCONDITIONAL. -/
theorem crt_rank_upper131 (z k j : Nat) (hz : 2 ≤ z)
    (hj : 1 ≤ j) (hjK : j ≤ halfCount131 z k) :
    nthHit129 (crtPoint123 z k) j ≤
      oddProd123 z * (k + 1) - (halfCount131 z k - j) := by
  let P : Nat := crtPoint123 z k
  let H : Nat := oddProd123 z * (k + 1)
  let K : Nat := halfCount131 z k
  let T : Nat := m123 P P
  have hhalve := crt_exact_halving130 z k hz
  have hHle := crt_half_le_point130 z k
  have hKle : nthHit129 P K ≤ H := by
    apply (nthHit_le_iff129 P K H (by dsimp [K]; omega)
      (by dsimp [P, H]; exact hHle)).2
    dsimp [K, H, P]
    rfl
  have hgap := nthHit_gap_le131 P j (K - j) hj
    (by dsimp [T, K, P, H] at hhalve ⊢; omega)
  have hidx : j + (K - j) = K := by
    dsimp [K] at hjK
    omega
  rw [hidx] at hgap
  dsimp [P, H, K] at hKle hgap ⊢
  omega

/-- **HEADLINE 131.C'' (THE REFLECTED PARTNER BRACKET).** For
    1 <= j <= K, the (T-j+1)-th hit is exactly `P - nthHit129 P j`,
    lies in `[H, P-(2*z+2+(j-1))]`, and is the reflection of the
    j-th hit. This is the "**half-turn about its center**" symmetry
    on the rank-resolved hit sequence. UNCONDITIONAL. -/
theorem crt_rank_reflect131 (z k j : Nat) (hz : 2 ≤ z)
    (hj : 1 ≤ j) (hjK : j ≤ halfCount131 z k) :
    nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) =
      crtPoint123 z k - nthHit129 (crtPoint123 z k) j ∧
    oddProd123 z * (k + 1) ≤
      nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) ∧
    nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) ≤
      crtPoint123 z k - (2 * z + 2 + (j - 1)) := by
  let P : Nat := crtPoint123 z k
  let H : Nat := oddProd123 z * (k + 1)
  let K : Nat := halfCount131 z k
  let T : Nat := m123 P P
  let r : Nat := nthHit129 P (T - j + 1)
  have hhalve := crt_exact_halving130 z k hz
  have hP2 := crtPoint_halve129 z k
  have hPeven := crtPoint_even_mod128 z k
  have hT : 1 ≤ T := by dsimp [T, K, P, H] at hhalve ⊢; omega
  have hc := nthHit_reflect_commute130 P j hPeven hT hj
    (by dsimp [T, K, P, H] at hhalve ⊢; omega)
  have hpfound := nthHit_found129 P j (by dsimp [T, K, P, H] at hhalve ⊢; omega)
  have hlow := crt_rank_lower131 z k j hz hj hjK
  have hupp := crt_rank_upper131 z k j hz hj hjK
  constructor
  · dsimp [r, T, P, H, K] at hc ⊢
    omega
  constructor
  · dsimp [r, T, P, H, K] at hc hP2 hupp ⊢
    omega
  · dsimp [r, T, P, H, K] at hc hlow ⊢
    omega

/-- **HEADLINE 131.C''' (EXACT FIXED-WIDTH SLIDING WINDOW).** The
    width of the rank-j window is `H - K - 2*z - 1`, INDEPENDENT of j.
    Hence the search region for every rank is a translate of the
    SAME exact interval, of length determined only by the decidable
    corpus quantity K. UNCONDITIONAL. -/
theorem crt_rank_window_width131 (z k j : Nat) (hz : 2 ≤ z)
    (hj : 1 ≤ j) (hjK : j ≤ halfCount131 z k) :
    (oddProd123 z * (k + 1) - (halfCount131 z k - j)) -
        (2 * z + 2 + (j - 1)) =
      oddProd123 z * (k + 1) - halfCount131 z k - 2 * z - 1 := by
  have hlow := crt_rank_lower131 z k j hz hj hjK
  have hupp := crt_rank_upper131 z k j hz hj hjK
  omega

/-- **HEADLINE 131.C'''' (STRICT TIGHTENING OF 130'S UPPER
    ENDPOINT).** If K >= 1 then the FIRST witness lies in
    `[2z+2, H-K+1]`, which is strictly narrower than 130's
    `[2z+2, H]` by exactly K-1. UNCONDITIONAL. -/
theorem crt_first_hit_window131 (z k : Nat) (hz : 2 ≤ z)
    (hK : 1 ≤ halfCount131 z k) :
    2 * z + 2 ≤ nthHit129 (crtPoint123 z k) 1 ∧
      nthHit129 (crtPoint123 z k) 1 ≤
        oddProd123 z * (k + 1) - halfCount131 z k + 1 := by
  have hlow := crt_rank_lower131 z k 1 hz (by omega) (by omega)
  have hupp := crt_rank_upper131 z k 1 hz (by omega) (by omega)
  constructor
  · simpa using hlow
  · omega

/-- **PACKAGED HEADLINE (UNCONDITIONAL EXACT RANK CONTRACTION).**
    For every rank j <= K at every CRT point, the j-th witness and
    its reflected partner are localized by exact two-sided brackets,
    the partner equals `P - p`, and the window has fixed width.
    NO plateau hypothesis, NO existence conclusion about K > 0. -/
theorem crt_rank_contraction131 (z k j : Nat) (hz : 2 ≤ z)
    (hj : 1 ≤ j) (hjK : j ≤ halfCount131 z k) :
    2 * z + 2 + (j - 1) ≤ nthHit129 (crtPoint123 z k) j ∧
    nthHit129 (crtPoint123 z k) j ≤
      oddProd123 z * (k + 1) - (halfCount131 z k - j) ∧
    nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) =
      crtPoint123 z k - nthHit129 (crtPoint123 z k) j ∧
    oddProd123 z * (k + 1) ≤
      nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) ∧
    (oddProd123 z * (k + 1) - (halfCount131 z k - j)) -
        (2 * z + 2 + (j - 1)) =
      oddProd123 z * (k + 1) - halfCount131 z k - 2 * z - 1 := by
  exact ⟨crt_rank_lower131 z k j hz hj hjK,
         crt_rank_upper131 z k j hz hj hjK,
         (crt_rank_reflect131 z k j hz hj hjK).1,
         (crt_rank_reflect131 z k j hz hj hjK).2.1,
         crt_rank_window_width131 z k j hz hj hjK⟩

/- ===== 131.4 Frontier and kernel-certified instances ===== -/

def Frontier131 : Prop :=
  (∀ N q, N % 2 = 0 → q ≤ N →
      m123 (N - q) N + m123 q N = m123 N N + step129 q N) ∧
  (∀ N j, N % 2 = 0 → 1 ≤ m123 N N → 1 ≤ j → j < m123 N N →
      hitGap131 N j = hitGap131 N (m123 N N - j)) ∧
  (∀ N j, 1 ≤ m123 N N → 1 ≤ j → j < m123 N N → 1 ≤ hitGap131 N j) ∧
  (∀ N j t, 1 ≤ j → j + t ≤ m123 N N →
      nthHit129 N j + t ≤ nthHit129 N (j + t)) ∧
  (∀ z k j, 2 ≤ z → 1 ≤ j →
      j ≤ m123 (crtPoint123 z k) (crtPoint123 z k) →
      2 * z + 2 ≤ nthHit129 (crtPoint123 z k) j) ∧
  (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      2 * z + 2 + (j - 1) ≤ nthHit129 (crtPoint123 z k) j) ∧
  (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      nthHit129 (crtPoint123 z k) j ≤
        oddProd123 z * (k + 1) - (halfCount131 z k - j)) ∧
  (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) =
        crtPoint123 z k - nthHit129 (crtPoint123 z k) j ∧
      oddProd123 z * (k + 1) ≤
        nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) ∧
      nthHit129 (crtPoint123 z k) (m123 (crtPoint123 z k) (crtPoint123 z k) - j + 1) ≤
        crtPoint123 z k - (2 * z + 2 + (j - 1))) ∧
  (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      (oddProd123 z * (k + 1) - (halfCount131 z k - j)) -
          (2 * z + 2 + (j - 1)) =
        oddProd123 z * (k + 1) - halfCount131 z k - 2 * z - 1) ∧
  (∀ z k, 2 ≤ z → 1 ≤ halfCount131 z k →
      2 * z + 2 ≤ nthHit129 (crtPoint123 z k) 1 ∧
        nthHit129 (crtPoint123 z k) 1 ≤
          oddProd123 z * (k + 1) - halfCount131 z k + 1) ∧
  Frontier130 ∧ Frontier129 ∧ Frontier128 ∧ Frontier127 ∧ Frontier126 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier131_compiles : Frontier131 := by
  exact ⟨m123_reflect_conjugate131, hitGap_palindrome131, hitGap_pos131,
         nthHit_gap_le131, crt_hit_lower131, crt_rank_lower131,
         crt_rank_upper131, crt_rank_reflect131, crt_rank_window_width131,
         crt_first_hit_window131,
         frontier130_compiles, frontier129_compiles, frontier128_compiles,
         frontier127_compiles, frontier126_compiles, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified instances. EVERY value was computed independently
    in Python BEFORE being stated (dr131/fine_reading.md section D):
    half counts, hit positions, palindromic gap words, window widths. -/
theorem local_certificate131 :
    halfCount131 2 0 = 3 ∧ halfCount131 2 1 = 6 ∧
    halfCount131 2 2 = 9 ∧ halfCount131 3 0 = 19 ∧
    halfCount131 3 1 = 30 ∧
    nthHit129 30 1 = 7 ∧ nthHit129 30 6 = 23 ∧
    nthHit129 60 12 = 53 ∧ nthHit129 210 38 = 199 ∧
    nthHit129 90 18 = 83 ∧ nthHit129 420 60 = 409 ∧
    hitGap131 30 1 = 4 ∧ hitGap131 30 2 = 2 ∧
    hitGap131 30 4 = 2 ∧ hitGap131 30 5 = 4 ∧
    hitGap131 60 1 = 6 ∧ hitGap131 60 11 = 6 ∧
    crtPoint123 2 0 = 30 ∧ crtPoint123 3 0 = 210 ∧
    oddProd123 2 = 15 ∧ oddProd123 3 = 105 := by
  native_decide

def probe131 : List Nat :=
  [ halfCount131 2 0, halfCount131 2 1, halfCount131 3 0,
    nthHit129 30 1, nthHit129 30 6, nthHit129 60 12,
    nthHit129 210 38, hitGap131 30 1, hitGap131 30 5,
    crtPoint123 2 0, crtPoint123 3 0, oddProd123 2, oddProd123 3,
    maxDemand127 6 30 ]

theorem probe131_value :
    probe131 = [3, 6, 19, 7, 23, 53, 199, 4, 4, 30, 210, 15, 105, 7] := by
  native_decide

end GoldbachATG.RankContraction131
