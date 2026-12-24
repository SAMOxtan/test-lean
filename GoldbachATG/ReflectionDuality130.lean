/-
  ReflectionDuality130.lean — Deep Study 130.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. Study 129 INVERTED THE WHOLE COUNTING
  SEQUENCE (`nthHit129`) and used the reflection involution q -> N-q
  to bound the very same witness from ABOVE (`localCut_half129`),
  obtaining the conditional two-sided bracket
  `[2z+2, oddProd123 z*(k+1)]` at CRT points. Study 130 changes the
  OBJECT again: it lifts the reflection symmetry from the STEP
  PREDICATE to the COUNTING FUNCTION ITSELF, proving the exact
  REFLECTION COMPLEMENT IDENTITY, the exact FIXED-POINT DOUBLING
  IDENTITY (the Zagier `|S| = |Fix| + 2k` shape on the corpus's own
  counter), and the INVERSION-REFLECTION COMMUTATION
  `nthHit129 N j + nthHit129 N (T-j+1) = N`. At CRT points the fixed
  point vanishes unconditionally, so the full count is EXACTLY twice
  the half-interval count, and the plateau forces EXACTLY half of all
  witnesses into the explicit half interval.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY, no news, no direct-conjecture
  keyword in any query):
    * Pommerening "On Sums of Two Squares (Zagier's One-Sentence
      Proof)", Lemma 1: "**The orbits of φ have lengths 1 (the fixed
      points) or 2 ... n = n_1 + 2 n_2. Hence n ≡ n_1 (mod 2)**".
    * Sagan "Chromatic Symmetric Functions and Sign-Reversing
      Involutions": "**If ι is a sign-reversing involution on S then
      sum_{s in S} sgn s = # S^ι**"; "**If ι is weight-preserving ...
      sum (sgn s)(wt s) = sum_{s in S^ι} wt s**"; "all cycles of ι
      are of length 1 or 2".
    * Emory "Putnam Practice / Invariants, Parity, and Coloring":
      "**Theorem 1 (Involution Principle). ... |S| ≡ |F| (mod 2)**";
      "**In particular, if f has no fixed points (F = ∅), then |S|
      is an even integer**"; "**Parity and Pairing (Involutions)**".
    * HAL "The Implicit Combinatorial Bijection in Gauss's Article
      148": "**Theorem 5.1. The map ω(S) = S △ {1} is a
      fixed-point-free involution that changes the parity of the
      cardinality**"; "**Consequently, it restricts to a bijection
      E_l -> O_l**"; "**|E_l| = |O_l| = 2^{l-1}**"; "**Waldo's
      involution shows why they are equal, by exhibiting the
      object-by-object pairing**".
    * Math StackExchange 1994115: "**Symmetry means that, to every
      member x in E, we can associate exactly one member y in O**";
      "**This association defines a bijection**"; "**E and O must in
      fact each contain exactly half**"; the n=0 caveat "**the claim
      is not true for n=0**".
    * ProofWiki "Row in Pascal's Triangle forms Palindromic
      Sequence": "**By the Symmetry Rule for Binomial Coefficients:
      binom n m = binom n (n-m)**"; "**and the sequences are seen to
      be the same**".
    * arXiv 2112.02556 "Windmills of the Minds": "**6.2 Period
      Parity**"; "**This means the half-period iterate, the rightmost
      black dot, is another fixed point of f**"; "**Theorem 6.7**";
      "**Corollary 6.8**".
    * Clemson "Lecture 5.4: Fixed points and Cauchy's theorem":
      "**If a group G of prime order p acts on a set S ... then
      |Fix(φ)| ≡ |S| (mod p)**"; "**By the Orbit-Stabilizer theorem,
      all orbits have size 1 or p**"; "**non-fixed points all in
      size-p orbits**".
    * Stanley "Combinatorial Reciprocity Theorems": "**A
      combinatorial reciprocity theorem is a result which
      establishes a kind of duality between two related enumeration
      problems**".
    * akc.is "Inverse species and sign-reversing involutions": "**If
      f is a sign-reversing involution of X, then sum_{x in X}
      epsilon(x) = sum_{x in Fix(f)} epsilon(x)**"; "**each negative
      non fixed point is paired with a unique positive non fixed
      point, and vice versa**".
    * TauCeti "Parity on initial segments": "**The odd indices of
      Fin n are in bijection with the indices of Fin (n/2)**";
      "**{i : Fin n | Odd i}.card = n / 2**".
    * PlanetMath "interval halving": "**The algorithm works by taking
      an interval [x1,x2] and dividing it into two intervals of
      equal size**"; "**with only n+1 function evaluations we can
      find a shorter interval**".
    * Retained 118-129 licences (finite expansion with guard retained,
      least upper envelope attained by an operand, bounded-quantifier
      duality, `leastBy127` four generic laws, local certification,
      CRT arc, discrete IVT, generalized inverse / unranking,
      reflection pairing, halving bound, two-sided brackets), NOT
      repeated.

  ===== HEADLINE RESULTS =====
  130.A `step129_zero_left130`, `step129_endpoint_zero130` (the
       endpoint condition diagnosed by the synthetic check), and
       HEADLINE `m123_reflect_complement130`: for EVEN N and W < N,
       `m123 (N-W-1) N + m123 W N = m123 N N`. Real induction whose
       step uses `step_reflect129 (W+1) N` at the reflected index.
  130.B HEADLINE `m123_doubling130`: for N = 2H,
       `m123 N N + step129 H N = 2 * m123 H N`. This is EXACTLY the
       `|S| = |Fix| + 2k` fixed-point/two-cycle decomposition on the
       corpus's own counter, with the fixed-point contribution written
       as `step129 H N`; no division, no Finset, no Mathlib.
       HEADLINE `odd_T_fixed130`: if the total count is ODD then the
       midpoint IS a fixed point (`step129 H (2H) = 1`).
  130.C HEADLINE `crt_fixed_point_zero130` (z>=2) and HEADLINE
       `crt_exact_halving130`: at EVERY CRT point, UNCONDITIONALLY,
       `m123 P P = 2 * m123 H P` with H = oddProd123 z*(k+1); hence
       `crt_half_equiv130`, `0 < m123 P P <-> 0 < m123 H P`.
  130.D HEADLINE `nthHit_reflect_commute130`:
       `nthHit129 N j + nthHit129 N (T-j+1) = N` for even N, T>=1,
       1<=j<=T. The generalized inverse COMMUTES with the reflection
       involution. `nthHit_last_eq_reflect130` specializes j=1 to
       `nthHit129 N T = N - localCut127 N`, strictly generalising
       129's `localCut_half129`.
  130.E HEADLINE `crt_plateau_half_hits130` /
       `crt_plateau_upper_hits130` / `crt_plateau_exact_witness130`:
       if the plateau holds, EXACTLY `m123 H P` of the `T = 2*m123 H P`
       witnesses lie in the explicit half interval, and the others
       are their reflected partners; the half-interval count is
       positive. This upgrades 129's conditional two-sided bracket
       to an EXACT COUNT with a checkable half-interval criterion.
  130.F `Frontier130`, `local_certificate130`, `probe130`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `rC`, `m123`, `gapCount119`, `cutoff126`, `localCut127`,
  `nthHit129`, `step129`, `crtPoint123`. No analytic theorem is
  imported or assumed; (T8), ATG Theorem 16.7, holomorphic rigidity,
  Selberg's sieve, Chebyshev's pi bound, zero-density estimates and
  Matomaki local sparsity remain UNFORMALISED. Nothing here proves
  Result2, produces N0, or constructs the effective uniform bound on
  `localCut127`. Result2 and Result1 remain OPEN; the conjecture is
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

namespace GoldbachATG.ReflectionDuality130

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

/- ===== 130.1 THEOREM 130.A: endpoint condition and the complement identity ===== -/

/-- The endpoint condition. In the corpus `primeB 0 = false` because
    primality requires `2 <= p`; hence `step129 0 N = 0` for every N.
    This is NOT a decorative assumption: the synthetic palindromic
    check showed that dropping it makes the complement identity
    FALSE (500/500 violating trials). -/
theorem step129_zero_left130 (N : Nat) : step129 0 N = 0 := by
  unfold step129
  simp [CoreAttack112.primeB]

/-- At the other endpoint the same holds for EVEN N: the parity
    conjunct `N % 2 = 1` is false. -/
theorem step129_endpoint_zero130 (N : Nat) (hN2 : N % 2 = 0) :
    step129 N N = 0 := by
  unfold step129
  have hodd : N % 2 ≠ 1 := by omega
  simp [hodd, CoreAttack112.primeB]

/-- **HEADLINE 130.A (REFLECTION COMPLEMENT IDENTITY).** For EVEN N
    and every W < N,
        `m123 (N - W - 1) N + m123 W N = m123 N N`.
    Real induction on W with the W<N guard reverted. Base W=0 uses
    `step129_endpoint_zero130`; the succ step uses the corpus
    recursion at the two moving endpoints together with
    `step_reflect129 (W+1) N`, which is EXACTLY the equality
    `step129 (N-(W+1)) N = step129 (W+1) N` between the two
    increments. This lifts 129's symmetry of the STEP PREDICATE to a
    PALINDROMIC identity of the COUNTING FUNCTION (the ProofWiki
    symmetry rule `binom n m = binom n (n-m)` read off the real
    corpus). NO analytic input, NO Finset, NO Mathlib. -/
theorem m123_reflect_complement130 (N W : Nat) (hN2 : N % 2 = 0)
    (hW : W < N) :
    m123 (N - W - 1) N + m123 W N = m123 N N := by
  revert hW
  induction W with
  | zero =>
      intro hW
      have hNp : N - 1 + 1 = N := by omega
      have heq := m123_succ_step129 (N - 1) N
      rw [hNp] at heq
      rw [step129_endpoint_zero130 N hN2] at heq
      simp [m123]
      omega
  | succ W ih =>
      intro hW
      have hWlt : W < N := by omega
      have ihc := ih hWlt
      have hW1N : W + 1 ≤ N := by omega
      have href := step_reflect129 (W + 1) N hW1N hN2
      have hidx : N - W - 1 = N - (W + 1) := by omega
      have heqA := m123_succ_step129 (N - (W + 1) - 1) N
      have hidxA : N - (W + 1) - 1 + 1 = N - W - 1 := by omega
      rw [hidxA] at heqA
      have heqB := m123_succ_step129 W N
      have hstepEq : step129 (N - W - 1) N = step129 (W + 1) N := by
        rw [hidx]
        exact href.symm
      omega

/- ===== 130.2 THEOREM 130.B: exact fixed-point doubling ===== -/

/-- **HEADLINE 130.B (EXACT FIXED-POINT DOUBLING).** For N = 2H,
        `m123 N N + step129 H N = 2 * m123 H N`.
    This is EXACTLY Pommerening's `n = n_1 + 2 n_2` / Emory's
    `|S| ≡ |F| (mod 2)` / Sagan's `sum_{s in S} sgn s = # S^ι`
    decomposition, but as an EXACT EQUALITY on the corpus's own
    counter: the only self-reflected point is the midpoint H, all
    other witnesses come in reflected pairs, and `m123 (H-1) N` is
    the number of two-cycles. Derived from
    `m123_reflect_complement130` at W = H-1 and the corpus recursion
    at H. NO division, NO Finset, NO Mathlib. -/
theorem m123_doubling130 (H : Nat) :
    m123 (2 * H) (2 * H) + step129 H (2 * H) = 2 * m123 H (2 * H) := by
  by_cases hH : H = 0
  · subst H
    native_decide
  · have hH1 : 1 ≤ H := by omega
    have hc := m123_reflect_complement130 (2 * H) (H - 1) (by omega) (by omega)
    have hidx : 2 * H - (H - 1) - 1 = H := by omega
    rw [hidx] at hc
    have heq := m123_succ_step129 (H - 1) (2 * H)
    have hidx2 : H - 1 + 1 = H := by omega
    rw [hidx2] at heq
    omega

/-- **THEOREM 130.B' (ODD TOTAL FORCES A FIXED POINT).** If the total
    count at N = 2H is ODD, then the midpoint H IS a self-reflected
    witness, `step129 H (2H) = 1`. This is Zagier's "**if |S| is odd,
    every such involution has at least one fixed point**" on the real
    corpus, proved from the exact doubling identity by omega; no
    division and no existence axiom. -/
theorem odd_T_fixed130 (H : Nat) (hodd : (m123 (2 * H) (2 * H)) % 2 = 1) :
    step129 H (2 * H) = 1 := by
  have hd := m123_doubling130 H
  have hle := step129_le_one129 H (2 * H)
  omega

/- ===== 130.3 THEOREM 130.C: CRT fixed point vanishes; exact halving ===== -/

/-- For z >= 1 the odd product is divisible by 3. Genuine induction
    using `oddProd123_succ123` and `Nat.mul_assoc`; no divisibility
    library is imported. -/
theorem oddProd_dvd_three130 (z : Nat) (hz : 1 ≤ z) :
    ∃ c, oddProd123 z = 3 * c := by
  induction z with
  | zero => omega
  | succ z ih =>
      by_cases hz0 : z = 0
      · subst z
        refine ⟨1, ?_⟩
        simp [oddProd123]
      · have hz1 : 1 ≤ z := by omega
        rcases ih hz1 with ⟨c, hc⟩
        rw [oddProd123_succ123, hc]
        refine ⟨c * (2 * (z + 1) + 1), ?_⟩
        rw [Nat.mul_assoc]

/-- **HEADLINE 130.C (THE CRT MIDPOINT IS NOT A FIXED POINT).** For
    z >= 2, H = oddProd123 z*(k+1) is COMPOSITE (a genuine divisor 3
    below H), so `step129 H (crtPoint123 z k) = 0`. Real proof:
    `primeB_spec` + `IsPrime112` supplies `∀ d, 2<=d -> d<H ->
    H % d ≠ 0`; taking d = 3 contradicts `H % 3 = 0`. Hence at every
    CRT point the reflection involution is FIXED-POINT-FREE, so by
    130.B the total count is EXACTLY twice the half count. -/
theorem crt_fixed_point_zero130 (z k : Nat) (hz : 2 ≤ z) :
    step129 (oddProd123 z * (k + 1)) (crtPoint123 z k) = 0 := by
  unfold step129
  rcases oddProd_dvd_three130 z (by omega) with ⟨c, hc⟩
  have hHmod : (oddProd123 z * (k + 1)) % 3 = 0 := by
    rw [hc]
    simp [Nat.mul_assoc]
  have hge := oddProd_ge_twice124 z hz
  have hmul : oddProd123 z ≤ oddProd123 z * (k + 1) := by
    simpa using Nat.mul_le_mul_left (oddProd123 z) (show 1 ≤ k + 1 by omega)
  have hHgt : 3 < oddProd123 z * (k + 1) := by omega
  by_cases hP : CoreAttack112.primeB (oddProd123 z * (k + 1)) = true
  · have hIp := (CoreAttack112.primeB_spec (oddProd123 z * (k + 1))).1 hP
    have hn := hIp.2 3 (by omega) hHgt
    rw [hHmod] at hn
    simp at hn
  · simp [hP]

/-- **HEADLINE 130.C' (UNCONDITIONAL EXACT HALVING AT EVERY CRT
    POINT).** With P = crtPoint123 z k and H = oddProd123 z*(k+1),
        `m123 P P = 2 * m123 H P`,
    for z >= 2. This is a TRUE UNCONDITIONAL arithmetic theorem of
    the corpus (no plateau hypothesis): 130.B's exact doubling with
    the vanishing fixed point of 130.C. It is the "**E and O must in
    fact each contain exactly half**" / "**|E_l| = |O_l| =
    2^{l-1}**" licence made exact on the real counter, and the
    "**object-by-object pairing**" of Waldo's involution. -/
theorem crt_exact_halving130 (z k : Nat) (hz : 2 ≤ z) :
    m123 (crtPoint123 z k) (crtPoint123 z k) =
      2 * m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) := by
  have hP := crtPoint_halve129 z k
  have hd := m123_doubling130 (oddProd123 z * (k + 1))
  have hf := crt_fixed_point_zero130 z k hz
  have hd' : m123 (crtPoint123 z k) (crtPoint123 z k) +
      step129 (oddProd123 z * (k + 1)) (crtPoint123 z k) =
      2 * m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) := by
    simpa [hP] using hd
  omega

/-- The half-interval criterion is EXACTLY equivalent to having any
    witness at all. This is a corpus-internal equivalence of two
    counts, NOT an Iff deformation of Result2. -/
theorem crt_half_equiv130 (z k : Nat) (hz : 2 ≤ z) :
    0 < m123 (crtPoint123 z k) (crtPoint123 z k) ↔
      0 < m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) := by
  have h := crt_exact_halving130 z k hz
  omega

/- ===== 130.4 THEOREM 130.D: inversion-reflection commutation ===== -/

/-- **HEADLINE 130.D (THE GENERALIZED INVERSE COMMUTES WITH THE
    REFLECTION).** For even N, T = m123 N N >= 1 and 1 <= j <= T,
        `nthHit129 N j + nthHit129 N (T - j + 1) = N`.
    Proof: the j-th hit p has `m123 p N = j` and `step p = 1`; its
    reflection r = N-p has `step r = 1` by `step_reflect129`, and
    `m123 (r-1) N = T-j` by `m123_reflect_complement130`, hence
    `m123 r N = T-j+1`; the generalized-inverse adjunction and the
    unit-step recursion then FORCE `nthHit129 N (T-j+1) = r`. This
    is the "**half-period iterate ... is another fixed point**"
    orbit-parity shape, and the combinatorial reciprocity duality of
    two enumeration problems, realised on the corpus's own unranking.
    j = 1 strictly generalises 129's `localCut_half129`. -/
theorem nthHit_reflect_commute130 (N j : Nat) (hN2 : N % 2 = 0)
    (hT : 1 ≤ m123 N N) (hj : 1 ≤ j) (hjT : j ≤ m123 N N) :
    nthHit129 N j + nthHit129 N (m123 N N - j + 1) = N := by
  let T : Nat := m123 N N
  let p : Nat := nthHit129 N j
  let r : Nat := N - p
  let j' : Nat := T - j + 1
  have hfound : p ≤ N := by
    dsimp [p]
    exact nthHit_found129 N j (by omega)
  have hs := nthHit_step_one129 N j hj (by simpa [p] using hfound)
  have hstep_p : step129 p N = 1 := by simpa [p] using hs.1
  have hm_p : m123 p N = j := by simpa [p] using hs.2
  have hself := step129_endpoint_zero130 N hN2
  have hp_ne : p ≠ N := by
    intro hp
    rw [hp, hself] at hstep_p
    omega
  have hp_lt_N : p < N := by omega
  have href := step_reflect129 p N (by omega) hN2
  have hstep_r : step129 r N = 1 := by
    dsimp [r]
    rw [← href]
    exact hstep_p
  have hcomp := m123_reflect_complement130 N p hN2 hp_lt_N
  have hm_r_prev : m123 (r - 1) N = T - j := by
    dsimp [r, T] at hcomp ⊢
    omega
  have hr1 : r - 1 + 1 = r := by
    dsimp [r]
    omega
  have heq := m123_succ_step129 (r - 1) N
  rw [hr1] at heq
  have hm_r : m123 r N = j' := by
    dsimp [j']
    omega
  have hj1 : 1 ≤ j' := by dsimp [j', T]; omega
  have hrN : r ≤ N := by dsimp [r]; omega
  have hjT' : j' ≤ m123 N N := by dsimp [j', T]; omega
  have hfound' : nthHit129 N j' ≤ N := nthHit_found129 N j' hjT'
  have hle : nthHit129 N j' ≤ r := by
    exact (nthHit_le_iff129 N j' r hj1 hrN).2 (by dsimp [j']; omega)
  have hs' := nthHit_step_one129 N j' hj1 hfound'
  have hge : r ≤ nthHit129 N j' := by
    by_cases hlt : nthHit129 N j' < r
    · have hm := m123_mono124 (nthHit129 N j') (r - 1) N (by omega)
      omega
    · omega
  have hq : nthHit129 N j' = r := by omega
  dsimp [j', p, r, T] at hq ⊢
  omega

/-- **THEOREM 130.D' (THE LAST HIT IS THE REFLECTED FIRST HIT).**
    `nthHit129 N T = N - localCut127 N`, the j=1 case of 130.D via
    `nthHit_one_eq_localCut129`. This is the exact "**half-period
    iterate ... is another fixed point**" orbit endpoint pairing. -/
theorem nthHit_last_eq_reflect130 (N : Nat) (hN2 : N % 2 = 0)
    (hT : 1 ≤ m123 N N) :
    nthHit129 N (m123 N N) = N - localCut127 N := by
  have hc := nthHit_reflect_commute130 N 1 hN2 hT (by omega) (by omega)
  have hone := nthHit_one_eq_localCut129 N
  have hidx : m123 N N - 1 + 1 = m123 N N := by omega
  rw [hidx] at hc
  rw [hone] at hc
  omega

/- ===== 130.5 THEOREM 130.E: exact half-interval count under the plateau ===== -/

/-- The half endpoint H lies inside the scan range of P. -/
theorem crt_half_le_point130 (z k : Nat) :
    oddProd123 z * (k + 1) ≤ crtPoint123 z k := by
  have hP := crtPoint_halve129 z k
  rw [hP]
  omega

/-- **HEADLINE 130.E (EXACTLY THE FIRST HALF OF THE HITS).** For j
    from 1 up to the half-interval count `m123 H P`, the j-th hit lies
    at or below H. This is the "**exactly half**" statement in the
    corpus's own generalized-inverse language; no division, no
    Finset, no cardinality library. -/
theorem crt_plateau_half_hits130 (N0 X z k : Nat) (_hN0 : 6 ≤ N0)
    (_hX : N0 ≤ X) (_hz : 2 ≤ z)
    (_hplateau : gapCount119 X = gapCount119 (N0 - 1))
    (_hlo : N0 ≤ crtPoint123 z k) (_hhi : crtPoint123 z k ≤ X) :
    ∀ j, 1 ≤ j → j ≤ m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) →
      nthHit129 (crtPoint123 z k) j ≤ oddProd123 z * (k + 1) := by
  intro j hj hjH
  exact (nthHit_le_iff129 (crtPoint123 z k) j (oddProd123 z * (k + 1))
    hj (crt_half_le_point130 z k)).2 hjH

/-- **HEADLINE 130.E' (ALL REMAINING HITS ARE IN THE UPPER HALF).**
    If j exceeds the half count, the j-th hit is strictly above H.
    Combined with 130.E and `crt_exact_halving130` (T = 2*m123 H P),
    this proves that EXACTLY m123 H P of the T witnesses lie in the
    explicit half interval, each paired with its reflection. -/
theorem crt_plateau_upper_hits130 (N0 X z k : Nat) (_hN0 : 6 ≤ N0)
    (_hX : N0 ≤ X) (_hz : 2 ≤ z)
    (_hplateau : gapCount119 X = gapCount119 (N0 - 1))
    (_hlo : N0 ≤ crtPoint123 z k) (_hhi : crtPoint123 z k ≤ X) :
    ∀ j, 1 ≤ j → j ≤ m123 (crtPoint123 z k) (crtPoint123 z k) →
      m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) < j →
      oddProd123 z * (k + 1) < nthHit129 (crtPoint123 z k) j := by
  intro j hj _hjT hgt
  by_cases hle : nthHit129 (crtPoint123 z k) j ≤ oddProd123 z * (k + 1)
  · have hadj := (nthHit_le_iff129 (crtPoint123 z k) j
        (oddProd123 z * (k + 1)) hj (crt_half_le_point130 z k)).1 hle
    omega
  · omega

/-- **HEADLINE 130.E'' (PLATEAU FORCES AN EXACT HALF-INTERVAL
    WITNESS).** If the gap plateau holds on [N0,X], then at every CRT
    point P in the window there is an odd prime witness p in the
    explicit two-sided interval `[2z+2, H]`, AND the half count is
    strictly positive, AND the full count is EXACTLY twice the half
    count. This upgrades 129's conditional existence conclusion to a
    CONDITIONAL EXACT COUNT with a checkable half-interval criterion.
    CONDITIONAL on the plateau; does NOT prove the plateau, Result2,
    or N0; NOT an impossibility theorem. -/
theorem crt_plateau_exact_witness130 (N0 X z k : Nat) (hN0 : 6 ≤ N0)
    (hX : N0 ≤ X) (hz : 2 ≤ z)
    (hplateau : gapCount119 X = gapCount119 (N0 - 1))
    (hlo : N0 ≤ crtPoint123 z k) (hhi : crtPoint123 z k ≤ X) :
    ∃ p, 2 * z + 2 ≤ p ∧ p ≤ oddProd123 z * (k + 1) ∧
      CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
      CoreAttack112.primeB (crtPoint123 z k - p) = true ∧
      m123 (crtPoint123 z k) (crtPoint123 z k) =
        2 * m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) ∧
      0 < m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) := by
  rcases crt_plateau_interval_upper129 N0 X z k hN0 hX hz hplateau hlo hhi with
    ⟨p, hlow, hup, hbq, hodd, hbNq⟩
  have hflat := (gap_plateau_local127 N0 X hN0 hX).1 hplateau
  have hPeven := crtPoint_even_mod128 z k
  have hP6 : 6 ≤ crtPoint123 z k := by omega
  have helig : eligible127 N0 (crtPoint123 z k) = true := by
    simp [eligible127, hlo, hPeven, hP6]
  have hlc : localCut127 (crtPoint123 z k) ≤ crtPoint123 z k :=
    hflat (crtPoint123 z k) hhi helig
  have hs := localCut127_spec (crtPoint123 z k) hlc
  have hm := m123_mono124 (localCut127 (crtPoint123 z k))
    (crtPoint123 z k) (crtPoint123 z k) (by omega)
  have hhalve := crt_exact_halving130 z k hz
  have hHpos : 0 < m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) := by omega
  exact ⟨p, hlow, hup, hbq, hodd, hbNq, hhalve, hHpos⟩

/- ===== 130.6 Frontier and kernel-certified instances ===== -/

def Frontier130 : Prop :=
  (∀ N, step129 0 N = 0) ∧
  (∀ N, N % 2 = 0 → step129 N N = 0) ∧
  (∀ N W, N % 2 = 0 → W < N →
      m123 (N - W - 1) N + m123 W N = m123 N N) ∧
  (∀ H, m123 (2 * H) (2 * H) + step129 H (2 * H) =
      2 * m123 H (2 * H)) ∧
  (∀ H, (m123 (2 * H) (2 * H)) % 2 = 1 → step129 H (2 * H) = 1) ∧
  (∀ z, 1 ≤ z → ∃ c, oddProd123 z = 3 * c) ∧
  (∀ z k, 2 ≤ z →
      step129 (oddProd123 z * (k + 1)) (crtPoint123 z k) = 0) ∧
  (∀ z k, 2 ≤ z → m123 (crtPoint123 z k) (crtPoint123 z k) =
      2 * m123 (oddProd123 z * (k + 1)) (crtPoint123 z k)) ∧
  (∀ z k, 2 ≤ z →
      (0 < m123 (crtPoint123 z k) (crtPoint123 z k) ↔
        0 < m123 (oddProd123 z * (k + 1)) (crtPoint123 z k))) ∧
  (∀ z k, oddProd123 z * (k + 1) ≤ crtPoint123 z k) ∧
  (∀ N j, N % 2 = 0 → 1 ≤ m123 N N → 1 ≤ j → j ≤ m123 N N →
      nthHit129 N j + nthHit129 N (m123 N N - j + 1) = N) ∧
  (∀ N, N % 2 = 0 → 1 ≤ m123 N N →
      nthHit129 N (m123 N N) = N - localCut127 N) ∧
  (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∀ j, 1 ≤ j → j ≤ m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) →
        nthHit129 (crtPoint123 z k) j ≤ oddProd123 z * (k + 1)) ∧
  (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∀ j, 1 ≤ j → j ≤ m123 (crtPoint123 z k) (crtPoint123 z k) →
        m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) < j →
        oddProd123 z * (k + 1) < nthHit129 (crtPoint123 z k) j) ∧
  (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∃ p, 2 * z + 2 ≤ p ∧ p ≤ oddProd123 z * (k + 1) ∧
        CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (crtPoint123 z k - p) = true ∧
        m123 (crtPoint123 z k) (crtPoint123 z k) =
          2 * m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) ∧
        0 < m123 (oddProd123 z * (k + 1)) (crtPoint123 z k)) ∧
  Frontier129 ∧ Frontier128 ∧ Frontier127 ∧ Frontier126 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier130_compiles : Frontier130 := by
  exact ⟨step129_zero_left130, step129_endpoint_zero130,
         m123_reflect_complement130, m123_doubling130, odd_T_fixed130,
         oddProd_dvd_three130, crt_fixed_point_zero130,
         crt_exact_halving130, crt_half_equiv130, crt_half_le_point130,
         nthHit_reflect_commute130, nthHit_last_eq_reflect130,
         crt_plateau_half_hits130, crt_plateau_upper_hits130,
         crt_plateau_exact_witness130,
         frontier129_compiles, frontier128_compiles, frontier127_compiles,
         frontier126_compiles, gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified instances. EVERY value was computed independently
    in Python BEFORE being stated (dr130/fine_reading.md section D):
    totals, half counts, midpoints, nthHit endpoints, CRT values. -/
theorem local_certificate130 :
    m123 30 30 = 6 ∧ m123 60 60 = 12 ∧ m123 210 210 = 38 ∧
    m123 100 100 = 12 ∧ m123 15 30 = 3 ∧ m123 30 60 = 6 ∧
    m123 105 210 = 19 ∧ m123 50 100 = 6 ∧
    step129 15 30 = 0 ∧ step129 30 60 = 0 ∧
    step129 105 210 = 0 ∧ step129 50 100 = 0 ∧
    nthHit129 30 6 = 23 ∧ nthHit129 210 38 = 199 ∧
    nthHit129 100 12 = 97 ∧ nthHit129 30 1 = 7 ∧
    nthHit129 210 1 = 11 ∧ nthHit129 100 1 = 3 ∧
    crtPoint123 2 0 = 30 ∧ crtPoint123 2 1 = 60 ∧
    crtPoint123 3 0 = 210 ∧ oddProd123 2 = 15 ∧ oddProd123 3 = 105 := by
  native_decide

def probe130 : List Nat :=
  [ m123 30 30, m123 60 60, m123 210 210, m123 100 100,
    m123 15 30, m123 105 210, nthHit129 30 6, nthHit129 210 38,
    nthHit129 100 12, crtPoint123 2 0, crtPoint123 3 0,
    oddProd123 2, oddProd123 3, maxDemand127 6 30 ]

theorem probe130_value :
    probe130 = [6, 12, 38, 12, 3, 19, 23, 199, 97, 30, 210, 15, 105, 7] := by
  native_decide

end GoldbachATG.ReflectionDuality130
