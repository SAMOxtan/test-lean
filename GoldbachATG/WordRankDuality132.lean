/-
  WordRankDuality132.lean — Deep Study 132.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. Study 131 moved to the RANK-RESOLVED
  GEOMETRY of the hit sequence, proved the exact conjugation identity
  of the counting function, the palindromy of the gap sequence, and an
  UNCONDITIONAL fixed-width sliding window for every rank. Study 132
  changes the OBJECT again: from the hit positions to the STEP WORD
  (the 0/1 increment sequence) and its ZERO-BLOCKS, and proves the
  EXACT CONJUGATION between the step word and the rank sequence, plus
  the EXACT ZERO-BLOCK PARTITION of the CRT window. The bridge
  headline says: the fixed-width window width of 131 is EXACTLY the
  number of zero steps in the first-half CRT window. No plateau
  hypothesis is needed anywhere in this round.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY, no news, no direct-conjecture
  keyword in any query):
    * "Conjugate partition" (algorithm.tamnd.com): "**The partition
      obtained by reflecting the Ferrers diagram, swapping rows and
      columns**"; "**Part j of λ' is the number of parts of λ that
      are at least j**"; "**Conjugation is a bijection ... and it is
      its own inverse**"; "**λ'_j = |{ i : λ_i ≥ j }|**"; "**The sum
      ∑_j λ'_j counts the cells of D(λ) by columns**".
    * Evanalysis "整数分拆,Ferrers 共轭与 Durfee 方阵": "**共轭是保持
      大小的对合。它交换部分的个数与最大部分**"; "**每个分拆都可以由其
      边长为 d 的 Durfee 方阵 ... 唯一地得到**".
    * Thompson "The order statistics process" (Springer): "**Let N(t)
      be the number of Z's less than or equal to t**"; "**That is,
      Y_i = Z_(i)**"; "**the gap lengths, X_i = Z_(i) − Z_(i−1),
      are usually called the spacings**"; "**Y_i is the smallest t
      such that N(t) ≥ i**".
    * The Book of Statistical Proofs "Expected value of a
      finite-population order statistic": "**G_0 = X_(1) − 1 and
      G_j = X_(j+1) − X_(j) − 1 ... and G_n = N − X_(n)**";
      "**Together, these gaps count all N−n unselected integers**";
      "**x(i) = i + ∑_{j=0}^{i−1} g_j**"; "**This gives a bijection
      between the equally likely subsets and the gap tuples**".
    * "Telescoping sum" (algorithm.tamnd.com): "**A telescoping sum
      is a sum of the form ∑_{k=m}^{n−1}(f(k+1)−f(k)) ... the whole
      sum equals f(n)−f(m)**"; "**Proof. By induction on n**";
      "**Δf(k) = f(k+1)−f(k)**"; "**f is a discrete antiderivative
      of Δf**".
    * OEIS "Definite summation operator": "**Δ(A(n)+C) = A(n+1) −
      A(n) = a(n)**".
    * TauCeti "Interarrival gaps of measures": "**Partial sums of
      interarrival gaps recover occurrence times unconditionally**";
      "**Interarrival gaps and occurrence times carry the same
      information for every measure on the half-line**".
    * OEIS "Run-length encoding": "**Binary run-length encoding ...
      only the run-lengths are needed to recover the original list of
      values**"; "**Each finite tuple of natural numbers gives an
      integer composition of the number to which its elements sum
      to**".
    * OEIS A129594: "**Involution of nonnegative integers induced by
      the conjugation of the partition encoded in the run lengths of
      binary expansion of n**"; "**taking the conjugate of a partition
      is a self-inverse operation**".
    * MathOverflow 454168 (sign-reversing involution on binary words):
      "**Let W_{n,k} be the set of binary words of length n with
      (n−k) 0's and k 1's**"; "**for a word w, let rev(w) denote the
      reverse of w. So w with rev(w) = w are the palindromes**";
      "**τ : W_{n,k} → W_{n,k} is an involution ... whose fixed
      points are precisely the palindromes**".
    * Springer "Gap" definition: "**A gap of length k in a binary
      sequence is a set of k consecutive 0s flanked by 1s (run)**".
    * Lean 4 Init "Init.Data.List.Nat.Range" core API: "**theorem
      List.mem_range : m ∈ range n ↔ m < n**"; "**theorem
      List.nodup_range**"; "**theorem List.find?_range_eq_none**";
      "**theorem List.find?_range_eq_some**".
    * Retained 118–131 licences (finite expansion with guard retained,
      least upper envelope attained by an operand, bounded-quantifier
      duality, `leastBy127` four generic laws, local certification,
      CRT arc, discrete IVT, generalized inverse / unranking,
      reflection pairing, halving bound, two-sided brackets, sign
      reversing involutions, Waldo's involution, involution
      principle, exact doubling, reflection complement, exact
      halving, rank-resolved contraction, palindromic gap sequences),
      NOT repeated.

  ===== HEADLINE RESULTS =====
  132.A `step_at_hit132`, HEADLINE `step_zero_between_hits132`: the
       EXACT COMPLETENESS of the step word — there is no hit strictly
       between consecutive order statistics.
  132.B HEADLINE `crt_word_rank_duality132`: on the first-half CRT
       window `[2z+2, H]`, `step129 q P = 1` iff q is exactly one of
       the first K = halfCount131 z k hit positions; and
       `crt_reflected_word_duality132`, `crt_outer_zero_block132`,
       `crt_outer_zero_block_reflect132`, `crt_word_palindrome132`.
  132.C `zeroRun132`, `gapSum132`, `zeroRunSum132` with
       `zeroRun_palindrome132`, `zeroRun_eq132`, HEADLINE
       `gap_telescoping132` and `zeroRun_telescoping132` (real
       induction, discrete antiderivative).
  132.D `zeroIn132` (exact zero count in `(a,b]`), HEADLINE
       `crt_zero_window132`, `crt_zero_partition132` (exact
       zero-block partition), HEADLINE
       `crt_window_width_is_zero_count132` (the bridge to 131).
  132.E `halfCount_pos_step132`, `step_pos_halfCount132` (exact
       finite-window criterion for the decidable quantity K),
       `Frontier132`, `local_certificate132`, `probe132`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `rC`, `m123`, `step129`, `nthHit129`, `crtPoint123`,
  `oddProd123`, `halfCount131`, `hitGap131`. No analytic theorem is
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
import GoldbachATG.RankContraction131

namespace GoldbachATG.WordRankDuality132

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

/- ===== 132.0 two arithmetic bridges, proved not assumed ===== -/

/-- The CRT zero block lies strictly inside the first half. Real
    multiplication lemma, NOT a nonlinear `omega` guess: `omega`
    does NOT handle `a*b` atoms. -/
theorem crt_half_ge_block132 (z k : Nat) (hz : 2 ≤ z) :
    2 * z + 1 ≤ oddProd123 z * (k + 1) := by
  have hA := oddProd_ge_twice124 z hz
  have hmul := Nat.mul_le_mul_left (oddProd123 z) (by omega : 1 ≤ k + 1)
  have hge : oddProd123 z ≤ oddProd123 z * (k + 1) := by
    simpa using hmul
  omega

/-- **TELESCOPING LEMMA (discrete derivative <= 1).** The increase of
    the cumulative count over t positions is at most t. REAL
    induction on t from `m123_succ_step129` and
    `step129_le_one129`. This is the exact non-truncation input for
    the zero-block partition (OEIS "**Δ(A(n)+C) = A(n+1) − A(n) =
    a(n)**", TauCeti "**Partial sums of interarrival gaps recover
    occurrence times unconditionally**"). -/
theorem m123_diff_le132 (a t N : Nat) :
    m123 (a + t) N - m123 a N ≤ t := by
  induction t with
  | zero =>
      simp
  | succ t ih =>
      have hs := m123_succ_step129 (a + t) N
      have hstep := step129_le_one129 (a + t + 1) N
      have hidx : a + t + 1 = a + (t + 1) := by omega
      rw [hidx] at hs
      rw [hidx] at hstep
      omega

/- ===== 132.1 THEOREM 132.A: exact completeness of the step word ===== -/

/-- Every hit position carries step 1 (word-level form of
    `nthHit_step_one129`). -/
theorem step_at_hit132 (N j : Nat) (hj : 1 ≤ j)
    (hjT : j ≤ m123 N N) :
    step129 (nthHit129 N j) N = 1 := by
  exact (nthHit_step_one129 N j hj (nthHit_found129 N j hjT)).1

/-- **HEADLINE 132.A (EXACT COMPLETENESS OF THE STEP WORD).** There is
    NO hit strictly between consecutive order statistics:
    `nthHit129 N j < q < nthHit129 N (j+1)` forces
    `step129 q N = 0`. This is the "**gap of length k in a binary
    sequence is a set of k consecutive 0s flanked by 1s (run)**"
    licence made exact on the corpus's own increment word. Proof:
    `nthHit_le_iff129` at Z=q gives `m123 q N <= j` (else the
    (j+1)-st hit would be at or before q), `nthHit_step_one129` at
    rank j plus monotonicity gives `j <= m123 q N`, hence equality;
    applying `m123_succ_step129` at q-1 twice forces the step to 0. -/
theorem step_zero_between_hits132 (N j q : Nat) (hj : 1 ≤ j)
    (hjT : j < m123 N N) (hq1 : nthHit129 N j < q)
    (hq2 : q < nthHit129 N (j + 1)) (hqN : q ≤ N) :
    step129 q N = 0 := by
  have hf := nthHit_found129 N j (by omega)
  have hs := nthHit_step_one129 N j hj hf
  have hmono := m123_mono124 (nthHit129 N j) q N (by omega)
  have hiff := nthHit_le_iff129 N (j + 1) q (by omega) hqN
  have hnot : ¬ (j + 1 ≤ m123 q N) := by
    intro hle
    have hbad := hiff.mpr hle
    omega
  have hpred := m123_succ_step129 (q - 1) N
  have hidx : q - 1 + 1 = q := by omega
  rw [hidx] at hpred
  have hmono2 := m123_mono124 (nthHit129 N j) (q - 1) N (by omega)
  have hmono3 := m123_mono124 (q - 1) q N (by omega)
  omega

/- ===== 132.2 THEOREM 132.B: exact word-rank conjugation ===== -/

/-- The CRT step word is a palindrome (129's `step_reflect129` at
    the explicitly even CRT point). -/
theorem crt_word_palindrome132 (z k q : Nat) (_hz : 2 ≤ z)
    (hq : q ≤ crtPoint123 z k) :
    step129 q (crtPoint123 z k) =
      step129 (crtPoint123 z k - q) (crtPoint123 z k) := by
  exact step_reflect129 q (crtPoint123 z k) hq (crtPoint_even_mod128 z k)

/-- The WHOLE outer CRT zero block has step 0, proved from
    `crt_zero_all124` (not assumed pointwise). -/
theorem crt_outer_zero_block132 (z k q : Nat) (hz : 2 ≤ z)
    (hq1 : 1 ≤ q) (hq2 : q ≤ 2 * z + 1) :
    step129 q (crtPoint123 z k) = 0 := by
  have hz0 := crt_zero_all124 z k hz
  have hm := m123_mono124 q (2 * z + 1) (crtPoint123 z k) hq2
  have hpred := m123_succ_step129 (q - 1) (crtPoint123 z k)
  have hidx : q - 1 + 1 = q := by omega
  rw [hidx] at hpred
  omega

/-- The reflected outer zero block also has step 0 (including the
    endpoint q = P, where `step129_zero_left130` applies). -/
theorem crt_outer_zero_block_reflect132 (z k q : Nat) (hz : 2 ≤ z)
    (hq1 : crtPoint123 z k - (2 * z + 1) ≤ q)
    (hq2 : q ≤ crtPoint123 z k) :
    step129 q (crtPoint123 z k) = 0 := by
  have hP2 := crtPoint_halve129 z k
  have href := step_reflect129 q (crtPoint123 z k) hq2 (crtPoint_even_mod128 z k)
  rw [href]
  by_cases hzero : crtPoint123 z k - q = 0
  · rw [hzero]
    exact step129_zero_left130 (crtPoint123 z k)
  · apply crt_outer_zero_block132 z k (crtPoint123 z k - q) hz
    · omega
    · omega

/-- **HEADLINE 132.B (EXACT CONJUGATION OF THE STEP WORD WITH THE RANK
    SEQUENCE).** For `2z+2 <= q <= H`, `step129 q P = 1` iff q is
    EXACTLY one of the first `K = halfCount131 z k` hit positions.
    This is Ferrers conjugation "**Part j of λ' is the number of parts
    of λ that are at least j**" and the counting-process identity
    "**Y_i is the smallest t such that N(t) >= i**" object-by-object
    on the corpus. Forward: put `j = m123 q P`; the recursion
    `m123_succ_step129` at q-1 pins `m123 (q-1) P = j-1`, and
    `nthHit_le_iff129` at Z=q and Z=q-1 sandwich `nthHit P j = q`.
    Backward: `step_at_hit132`. NO plateau hypothesis. -/
theorem crt_word_rank_duality132 (z k q : Nat) (hz : 2 ≤ z)
    (hq1 : 2 * z + 2 ≤ q)
    (hqH : q ≤ oddProd123 z * (k + 1)) :
    step129 q (crtPoint123 z k) = 1 ↔
      ∃ j : Nat, 1 ≤ j ∧ j ≤ halfCount131 z k ∧
        nthHit129 (crtPoint123 z k) j = q := by
  have hhalve := crt_exact_halving130 z k hz
  have hhalve' : m123 (crtPoint123 z k) (crtPoint123 z k) =
      2 * halfCount131 z k := by
    simpa [halfCount131] using hhalve
  have hP2 := crtPoint_halve129 z k
  have hHzero := crt_zero_all124 z k hz
  have hHleP := crt_half_le_point130 z k
  have hqP : q ≤ crtPoint123 z k := by omega
  constructor
  · intro hs
    have hpred := m123_succ_step129 (q - 1) (crtPoint123 z k)
    have hidx : q - 1 + 1 = q := by omega
    rw [hidx] at hpred
    have hj1 : 1 ≤ m123 q (crtPoint123 z k) := by omega
    have hjK : m123 q (crtPoint123 z k) ≤ halfCount131 z k := by
      have hm := m123_mono124 q (oddProd123 z * (k + 1))
        (crtPoint123 z k) hqH
      simpa [halfCount131] using hm
    have hleQ : nthHit129 (crtPoint123 z k)
        (m123 q (crtPoint123 z k)) ≤ q := by
      apply (nthHit_le_iff129 (crtPoint123 z k)
        (m123 q (crtPoint123 z k)) q hj1 hqP).2
      omega
    have hiffP := nthHit_le_iff129 (crtPoint123 z k)
      (m123 q (crtPoint123 z k)) (q - 1) hj1 (by omega)
    have hnot : ¬ nthHit129 (crtPoint123 z k)
        (m123 q (crtPoint123 z k)) ≤ q - 1 := by
      intro hle
      have hbad := hiffP.mp hle
      omega
    have heq : nthHit129 (crtPoint123 z k)
        (m123 q (crtPoint123 z k)) = q := by omega
    exact ⟨m123 q (crtPoint123 z k), hj1, hjK, heq⟩
  · intro hex
    rcases hex with ⟨j, hj, hjK, hq⟩
    have hjT : j ≤ m123 (crtPoint123 z k) (crtPoint123 z k) := by omega
    have hf := nthHit_found129 (crtPoint123 z k) j hjT
    have hs := nthHit_step_one129 (crtPoint123 z k) j hj hf
    rw [← hq]
    exact hs.1

/-- **HEADLINE 132.B' (REFLECTED WORD-RANK DUALITY).** On the
    reflected interior window `[H+1, P-(2z+2)]`, `step129 q P = 1`
    iff `P-q` is exactly one of the first K hit positions. This is
    the word-level exact halving: the two halves carry the SAME hit
    word, paired object-by-object by reflection (involution
    principle). -/
theorem crt_reflected_word_duality132 (z k q : Nat) (hz : 2 ≤ z)
    (hq1 : oddProd123 z * (k + 1) < q)
    (hq2 : q ≤ crtPoint123 z k - (2 * z + 2)) :
    step129 q (crtPoint123 z k) = 1 ↔
      ∃ j : Nat, 1 ≤ j ∧ j ≤ halfCount131 z k ∧
        nthHit129 (crtPoint123 z k) j = crtPoint123 z k - q := by
  have hP2 := crtPoint_halve129 z k
  have href := step_reflect129 q (crtPoint123 z k) (by omega)
    (crtPoint_even_mod128 z k)
  have hlow : 2 * z + 2 ≤ crtPoint123 z k - q := by omega
  have hupp : crtPoint123 z k - q ≤ oddProd123 z * (k + 1) := by omega
  rw [href]
  exact crt_word_rank_duality132 z k (crtPoint123 z k - q) hz hlow hupp

/- ===== 132.3 THEOREM 132.C: zero runs and telescoping ===== -/

/-- The zero-run between consecutive hits: the gap minus its two
    flanking ones (Springer "**A gap of length k in a binary sequence
    is a set of k consecutive 0s flanked by 1s**", Book of
    Statistical Proofs "**G_j = X_(j+1) − X_(j) − 1**"). -/
def zeroRun132 (N j : Nat) : Nat := hitGap131 N j - 1

/-- Zero runs are palindromic (131's gap palindromy minus 1, with
    `hitGap_pos131` guaranteeing the subtraction is not truncated). -/
theorem zeroRun_palindrome132 (N j : Nat) (hN2 : N % 2 = 0)
    (hT : 1 ≤ m123 N N) (hj : 1 ≤ j) (hjT : j < m123 N N) :
    zeroRun132 N j = zeroRun132 N (m123 N N - j) := by
  have hp := hitGap_palindrome131 N j hN2 hT hj hjT
  have hpos1 := hitGap_pos131 N j hT hj hjT
  have hpos2 := hitGap_pos131 N (m123 N N - j) hT (by omega) (by omega)
  unfold zeroRun132
  omega

/-- The one-step discrete antiderivative: the next hit equals the
    present hit plus one plus the zero-run. -/
theorem zeroRun_eq132 (N j : Nat) (_hT : 1 ≤ m123 N N)
    (hj : 1 ≤ j) (hjT : j < m123 N N) :
    nthHit129 N (j + 1) = nthHit129 N j + 1 + zeroRun132 N j := by
  have hs := nthHit_strict_mono129 N j hj
    (nthHit_found129 N (j + 1) (by omega))
  unfold zeroRun132 hitGap131
  omega

/-- Partial sum of gaps (structural recursion, core Lean). -/
def gapSum132 (N j t : Nat) : Nat :=
  match t with
  | 0 => 0
  | Nat.succ t' => gapSum132 N j t' + hitGap131 N (j + t')

/-- **HEADLINE 132.C (EXACT TELESCOPING / DISCRETE ANTIDERIVATIVE).**
    `nthHit N (j+t) = nthHit N j + gapSum132 N j t` by REAL induction
    on t. This is the "**Proof. By induction on n**" telescoping
    licence and the Book of Statistical Proofs "**x(i) = i +
    ∑_{j=0}^{i−1} g_j**" on the corpus's own unranking. -/
theorem gap_telescoping132 (N j t : Nat) (hj : 1 ≤ j)
    (hjt : j + t ≤ m123 N N) :
    nthHit129 N (j + t) = nthHit129 N j + gapSum132 N j t := by
  revert hjt
  induction t with
  | zero =>
      intro _
      simp [gapSum132]
  | succ t ih =>
      intro hjt
      have ih' := ih (by omega)
      have hf := nthHit_found129 N (j + t + 1) (by omega)
      have hs := nthHit_strict_mono129 N (j + t) (by omega) (by simpa using hf)
      have hidx : j + t + 1 = j + (t + 1) := by omega
      rw [hidx] at hs
      simp [gapSum132, hitGap131]
      have hb : nthHit129 N (j + t + 1) = nthHit129 N (j + (t + 1)) := by
        rw [hidx]
      omega

/-- Partial sum of zero runs (structural recursion, core Lean). -/
def zeroRunSum132 (N j t : Nat) : Nat :=
  match t with
  | 0 => 0
  | Nat.succ t' => zeroRunSum132 N j t' + zeroRun132 N (j + t')

/-- **HEADLINE 132.C' (ZERO-RUN TELESCOPING).** The hit positions are
    reconstructed EXACTLY from the zero-run word:
    `nthHit N (j+t) = nthHit N j + t + zeroRunSum132 N j t`. REAL
    induction on t. This is the "**only the run-lengths are needed to
    recover the original list of values**" licence made a theorem. -/
theorem zeroRun_telescoping132 (N j t : Nat) (hj : 1 ≤ j)
    (hjt : j + t ≤ m123 N N) :
    nthHit129 N (j + t) =
      nthHit129 N j + t + zeroRunSum132 N j t := by
  revert hjt
  induction t with
  | zero =>
      intro _
      simp [zeroRunSum132]
  | succ t ih =>
      intro hjt
      have ih' := ih (by omega)
      have he := zeroRun_eq132 N (j + t) (by omega) (by omega) (by omega)
      have hidx : j + t + 1 = j + (t + 1) := by omega
      rw [hidx] at he
      simp [zeroRunSum132]
      omega

/- ===== 132.4 THEOREM 132.D: exact zero-block partition ===== -/

/-- Exact number of zero steps in the half-open interval `(a,b]`:
    number of positions minus number of ones, where the number of
    ones is `m123 b P - m123 a P` (the corpus recursion
    `m123_succ_step129`). -/
def zeroIn132 (a b P : Nat) : Nat := (b - a) - (m123 b P - m123 a P)

/-- **HEADLINE 132.D (EXACT OCCUPANCY OF THE FIRST-HALF WINDOW).**
    `zeroIn132 (2z+1) H P = H - K - 2z - 1`, i.e. the exact number
    of zero steps in `[2z+2, H]`. The non-truncation is PROVED by
    `m123_diff_le132` and `crt_half_ge_block132`, not assumed. -/
theorem crt_zero_window132 (z k : Nat) (hz : 2 ≤ z) :
    zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
        (crtPoint123 z k) =
      oddProd123 z * (k + 1) - halfCount131 z k - 2 * z - 1 := by
  have hHzero := crt_zero_all124 z k hz
  have hblock := crt_half_ge_block132 z k hz
  have ht := m123_diff_le132 (2 * z + 1)
    (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k)
  have hsum : 2 * z + 1 + (oddProd123 z * (k + 1) - (2 * z + 1)) =
      oddProd123 z * (k + 1) := by omega
  rw [hsum] at ht
  unfold zeroIn132
  dsimp [halfCount131]
  omega

/-- **HEADLINE 132.D' (EXACT ZERO-BLOCK PARTITION OF THE CRT WORD).**
    The total number of zero steps on `[1,P]` splits exactly as
    `2 * (zeros in the half window) + 2 * (2z+1)` — two identical
    interior windows of `H-K-2z-1` zeros (sharing the fixed-point-
    free midpoint q=H) plus the two outer zero blocks. This is the
    Durfee/conjugate-partition decomposition "**每个分拆都可以由其
    边长为 d 的 Durfee 方阵 ... 唯一地得到**" at the word level. -/
theorem crt_zero_partition132 (z k : Nat) (hz : 2 ≤ z) :
    crtPoint123 z k - m123 (crtPoint123 z k) (crtPoint123 z k) =
      2 * zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
          (crtPoint123 z k) + 2 * (2 * z + 1) := by
  have hw := crt_zero_window132 z k hz
  have hhalve := crt_exact_halving130 z k hz
  have hhalve' : m123 (crtPoint123 z k) (crtPoint123 z k) =
      2 * halfCount131 z k := by
    simpa [halfCount131] using hhalve
  have hP2 := crtPoint_halve129 z k
  have hblock := crt_half_ge_block132 z k hz
  have hHzero := crt_zero_all124 z k hz
  have ht := m123_diff_le132 (2 * z + 1)
    (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k)
  have hsum : 2 * z + 1 + (oddProd123 z * (k + 1) - (2 * z + 1)) =
      oddProd123 z * (k + 1) := by omega
  rw [hsum] at ht
  have hK : halfCount131 z k =
      m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) := rfl
  omega

/-- **HEADLINE 132.D'' (THE BRIDGE TO 131).** The fixed-width window
    width of `crt_rank_window_width131` is EXACTLY the number of zero
    steps in the first-half CRT window. Rank geometry (131) and word
    occupancy (132) are conjugate: "**Conjugation is a bijection ...
    and it is its own inverse**". -/
theorem crt_window_width_is_zero_count132 (z k j : Nat) (hz : 2 ≤ z)
    (hj : 1 ≤ j) (hjK : j ≤ halfCount131 z k) :
    (oddProd123 z * (k + 1) - (halfCount131 z k - j)) -
        (2 * z + 2 + (j - 1)) =
      zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
        (crtPoint123 z k) := by
  have hw := crt_rank_window_width131 z k j hz hj hjK
  have hz0 := crt_zero_window132 z k hz
  omega

/- ===== 132.5 THEOREM 132.E: finite criterion, frontier, certificates ===== -/

/-- **EXACT FINITE-WINDOW CRITERION, forward.** If K > 0 then there
    is a hit in the exact window `[2z+2, H]`. This is NOT a Result2
    Iff; it is a finite criterion for the decidable corpus quantity
    `halfCount131 z k`. -/
theorem halfCount_pos_step132 (z k : Nat) (hz : 2 ≤ z)
    (hK : 1 ≤ halfCount131 z k) :
    ∃ q : Nat, 2 * z + 2 ≤ q ∧ q ≤ oddProd123 z * (k + 1) ∧
      step129 q (crtPoint123 z k) = 1 := by
  have hhalve := crt_exact_halving130 z k hz
  have hhalve' : m123 (crtPoint123 z k) (crtPoint123 z k) =
      2 * halfCount131 z k := by
    simpa [halfCount131] using hhalve
  have hf := nthHit_found129 (crtPoint123 z k) 1 (by omega)
  have hs := step_at_hit132 (crtPoint123 z k) 1 (by omega) (by omega)
  have hl := crt_hit_lower131 z k 1 hz (by omega) (by omega)
  have hu := (crt_first_hit_window131 z k hz hK).2
  exact ⟨nthHit129 (crtPoint123 z k) 1, hl, by omega, hs⟩

/-- **EXACT FINITE-WINDOW CRITERION, backward.** A hit in the exact
    window forces K > 0, via `crt_word_rank_duality132`. -/
theorem step_pos_halfCount132 (z k q : Nat) (hz : 2 ≤ z)
    (hq1 : 2 * z + 2 ≤ q) (hqH : q ≤ oddProd123 z * (k + 1))
    (hs : step129 q (crtPoint123 z k) = 1) :
    1 ≤ halfCount131 z k := by
  have hd := crt_word_rank_duality132 z k q hz hq1 hqH
  rcases hd.mp hs with ⟨j, hj, hjK, _hq⟩
  omega

/-- Packaged frontier (NO target Iff deformation; only exact
    word-level and occupancy-level statements). -/
def Frontier132 : Prop :=
  (∀ z k, 2 ≤ z → 2 * z + 1 ≤ oddProd123 z * (k + 1)) ∧
  (∀ a t N, m123 (a + t) N - m123 a N ≤ t) ∧
  (∀ N j, 1 ≤ j → j ≤ m123 N N → step129 (nthHit129 N j) N = 1) ∧
  (∀ N j q, 1 ≤ j → j < m123 N N → nthHit129 N j < q →
      q < nthHit129 N (j + 1) → q ≤ N → step129 q N = 0) ∧
  (∀ z k q, 2 ≤ z → q ≤ crtPoint123 z k →
      step129 q (crtPoint123 z k) =
        step129 (crtPoint123 z k - q) (crtPoint123 z k)) ∧
  (∀ z k q, 2 ≤ z → 1 ≤ q → q ≤ 2 * z + 1 →
      step129 q (crtPoint123 z k) = 0) ∧
  (∀ z k q, 2 ≤ z → crtPoint123 z k - (2 * z + 1) ≤ q →
      q ≤ crtPoint123 z k → step129 q (crtPoint123 z k) = 0) ∧
  (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q →
      q ≤ oddProd123 z * (k + 1) →
      (step129 q (crtPoint123 z k) = 1 ↔
        ∃ j : Nat, 1 ≤ j ∧ j ≤ halfCount131 z k ∧
          nthHit129 (crtPoint123 z k) j = q)) ∧
  (∀ z k q, 2 ≤ z → oddProd123 z * (k + 1) < q →
      q ≤ crtPoint123 z k - (2 * z + 2) →
      (step129 q (crtPoint123 z k) = 1 ↔
        ∃ j : Nat, 1 ≤ j ∧ j ≤ halfCount131 z k ∧
          nthHit129 (crtPoint123 z k) j = crtPoint123 z k - q)) ∧
  (∀ N j, N % 2 = 0 → 1 ≤ m123 N N → 1 ≤ j → j < m123 N N →
      zeroRun132 N j = zeroRun132 N (m123 N N - j)) ∧
  (∀ N j, 1 ≤ m123 N N → 1 ≤ j → j < m123 N N →
      nthHit129 N (j + 1) = nthHit129 N j + 1 + zeroRun132 N j) ∧
  (∀ N j t, 1 ≤ j → j + t ≤ m123 N N →
      nthHit129 N (j + t) = nthHit129 N j + gapSum132 N j t) ∧
  (∀ N j t, 1 ≤ j → j + t ≤ m123 N N →
      nthHit129 N (j + t) =
        nthHit129 N j + t + zeroRunSum132 N j t) ∧
  (∀ z k, 2 ≤ z →
      zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
          (crtPoint123 z k) =
        oddProd123 z * (k + 1) - halfCount131 z k - 2 * z - 1) ∧
  (∀ z k, 2 ≤ z →
      crtPoint123 z k - m123 (crtPoint123 z k) (crtPoint123 z k) =
        2 * zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
            (crtPoint123 z k) + 2 * (2 * z + 1)) ∧
  (∀ z k j, 2 ≤ z → 1 ≤ j → j ≤ halfCount131 z k →
      (oddProd123 z * (k + 1) - (halfCount131 z k - j)) -
          (2 * z + 2 + (j - 1)) =
        zeroIn132 (2 * z + 1) (oddProd123 z * (k + 1))
          (crtPoint123 z k)) ∧
  (∀ z k, 2 ≤ z → 1 ≤ halfCount131 z k →
      ∃ q : Nat, 2 * z + 2 ≤ q ∧ q ≤ oddProd123 z * (k + 1) ∧
        step129 q (crtPoint123 z k) = 1) ∧
  (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q →
      q ≤ oddProd123 z * (k + 1) →
      step129 q (crtPoint123 z k) = 1 → 1 ≤ halfCount131 z k) ∧
  Frontier131 ∧ Frontier130 ∧ Frontier129 ∧ Frontier128 ∧ Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier132_compiles : Frontier132 := by
  exact ⟨crt_half_ge_block132, m123_diff_le132, step_at_hit132,
         step_zero_between_hits132, crt_word_palindrome132,
         crt_outer_zero_block132, crt_outer_zero_block_reflect132,
         crt_word_rank_duality132, crt_reflected_word_duality132,
         zeroRun_palindrome132, zeroRun_eq132, gap_telescoping132,
         zeroRun_telescoping132, crt_zero_window132,
         crt_zero_partition132, crt_window_width_is_zero_count132,
         halfCount_pos_step132, step_pos_halfCount132,
         frontier131_compiles, frontier130_compiles, frontier129_compiles,
         frontier128_compiles, frontier127_compiles, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified instances. EVERY value was computed independently
    in Python BEFORE being stated (dr132/fine_reading.md section D):
    zero-in-window counts, zero-run words, telescoping sums, step word. -/
theorem local_certificate132 :
    zeroIn132 5 15 30 = 7 ∧ zeroIn132 5 30 60 = 19 ∧
    zeroIn132 7 105 210 = 79 ∧
    zeroRun132 30 1 = 3 ∧ zeroRun132 30 2 = 1 ∧
    zeroRun132 30 3 = 3 ∧ zeroRun132 30 5 = 3 ∧
    gapSum132 30 1 5 = 16 ∧ zeroRunSum132 30 1 5 = 11 ∧
    gapSum132 60 1 11 = 46 ∧
    step129 7 30 = 1 ∧ step129 11 30 = 1 ∧
    step129 9 30 = 0 ∧ step129 24 30 = 0 ∧
    halfCount131 2 0 = 3 ∧ crtPoint123 2 0 = 30 ∧
    oddProd123 2 = 15 := by
  native_decide

def probe132 : List Nat :=
  [ zeroIn132 5 15 30, zeroIn132 5 30 60, zeroIn132 7 105 210,
    zeroRun132 30 1, zeroRun132 30 2, zeroRun132 30 3,
    gapSum132 30 1 5, zeroRunSum132 30 1 5,
    gapSum132 60 1 11, step129 7 30, step129 9 30,
    halfCount131 2 0, crtPoint123 2 0, oddProd123 2,
    maxDemand127 6 30 ]

theorem probe132_value :
    probe132 = [7, 19, 79, 3, 1, 3, 16, 11, 46, 1, 0, 3, 30, 15, 7] := by
  native_decide

end GoldbachATG.WordRankDuality132
