/-
  DiscreteInversion129.lean — Deep Study 129.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. Study 128 went back from the abstract
  kernel to the corpus's own recurrence `m123_succ123` and proved that
  the FIRST nonzero increment is an odd prime with a prime complement,
  plus a two-branch scan characterization and a CRT arc. Study 129
  changes the OBJECT again: it INVERTS THE WHOLE COUNTING SEQUENCE,
  passing from "the first hit" to "the j-th hit", and uses the
  REFLECTION INVOLUTION q -> N-q to obtain an explicit UPPER bound on
  the very same witness. The result is a TWO-SIDED interval in which a
  witness must lie, with endpoints that are explicit arithmetic
  quantities of the corpus.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY, no news, no direct-conjecture
  keyword in any query):
    * "An Optimal Algorithm for Finding All the Jumps of a Monotone
      Step-Function" (Hassin-Megiddo): "Given f : {0,...,N} ->
      {0,...,K} such that f(0)=0, f(N)=K ... all the 'jumps' of f,
      i.e. all i such that f(i) > f(i-1) together with the difference
      f(i)-f(i-1) are recognized"; "The idea of binary search is
      generalized as follows"; "The exact upper bound on the number of
      f-evaluations required for the recognition of all the jumps".
    * "Inverse transform sampling" (Algorithm): "F^{-1}(u) =
      inf{x : F(x) >= u} is the generalized inverse"; "**The key fact
      is F^{-1}(u) <= x <=> u <= F(x)**"; "For a discrete law it
      becomes a search: find the first index whose prefix sum passes
      U"; "return the least i with P[i] > t".
    * OEIS "Ranking and unranking functions": "**A ranking algorithm
      determines the position (or rank) of a combinatorial object ...
      an unranking algorithm finds the object having a specified rank.
      Thus, ranking and unranking can be considered as inverse
      operations**"; "**the smallest integer k for which
      sum_{n=0}^k count(n) >= i+1**"; "a monotone (i.e.
      non-decreasing) integer sequence where each non-negative integer
      i occurs count(i) times in succession".
    * "Ranking and unranking" (Algorithm): "**Rank and unrank give
      direct access to the k-th object**"; "**UNRANK keeps the
      invariant 'the wanted object is at position k among the objects
      with the current prefix'**".
    * "Finding a specific value in a sequence of integers that changes
      by at most 1" (Old New Thing): "**Since the object can move only
      in steps, you know that it must eventually reach every integral
      point between its starting and ending point**"; "**the discrete
      version of the intermediate value theorem**"; "**probe the
      midpoint x_m of the range**".
    * "Formal verification of Zagier's one-sentence proof"
      (arXiv 2103.11389): "**Lemma 3. If S is a finite set, an
      involution f:S->S is such that |{s in S : f(s)=s}| = |S| mod
      2**"; "**In particular, if |S| is odd, every such involution
      has at least one fixed point**"; "**Formalizing it, however,
      still demands careful consideration**"; "a non-fixed point
      x != f(x) can always be removed from the set E together with
      its image f(x) ... reduces the number of non-fixed points from
      n+2 to n".
    * Mathpedia "involution": "**|X| = |Fix(f)| + 2k**"; "**X \
      Fix(f) is a disjoint union of 2-element sets {x, f(x)}**";
      "|X| is odd => every involution has a fixed point".
    * Lax Lean Archive "A finite set with a fixed-point-free
      involution has even cardinality": "**The elements of S come in
      pairs {x, f x}, so S has an even number of elements**"; "the
      elementary counting principle behind parity arguments of the
      kind 'the number of representations is even because negating
      one coordinate is a fixed-point-free involution'".
    * Mathlib Archive "Zagier's one-sentence proof": "**has exactly
      one fixed point, so |S| is odd and the involution defined by
      (x,y,z) -> (x,z,y) also has a fixed point**";
      "Zagier.Triple.involutive_swap"; "Fixed points of swap yield
      decompositions of 4*k+1 into two squares".
    * TauCeti "The decreasing rearrangement of a function":
      "**For the counting measure on a finite type, f* s is the entry
      of index floor(s) in the list of values of f sorted in
      decreasing order**"; "**The defining property is the
      generalized-inverse relation c < f* s <-> s < mu {f > c}**".
    * Fenwick tree "least index with prefix sum >= k" (Chinese notes):
      "**find the least index with prefix sum >= k**"; "**idx+1 is
      the answer**".
    * "Exact finite-instance bounds for Chowla's cosine problem"
      (rStation): "**Theorem-grade two-sided brackets**";
      "**All earlier rejected claims are itemized with their
      counterexamples. No asymptotic claim is made**"; exact
      "lambda_32 in [3.4159322844, 3.4159322850]".
    * Retained 118-128 licences (finite expansion with guard retained,
      least upper envelope attained by an operand, bounded-quantifier
      duality, `leastBy127` four generic laws, `m123_saturate127`,
      `cutoff_eq_maxDemand127`, discrete intermediate value, bounded
      minimization, local certification, CRT arc), NOT repeated.

  ===== HEADLINE RESULTS =====
  129.A `step129` (the corpus's own 0/1 increment), its three laws, and
       `m123_attains_all129`: the unit-step counting sequence ATTAINS
       EVERY value between 0 and `m123 Z N` (discrete IVT, real
       induction on the cutoff).
  129.B `nthHit129` (ONE MORE INSTANCE of 127's GENERIC `leastBy127`
       kernel = the generalized inverse / unranking of `m123`), its
       four laws, the HEADLINE Galois adjunction
       `nthHit_le_iff129`, and `nthHit_one_eq_localCut129` proving that
       127/128's `localCut127` is EXACTLY the j=1 case.
  129.C HEADLINE `nthHit_step_one129` and `nthHit_prime_witness129`:
       the j-th increment is EXACTLY ONE and hence the j-th hit IS an
       odd prime with a prime complement. This INVERTS THE WHOLE
       COUNTING SEQUENCE, not just its first jump.
  129.D HEADLINE `step_reflect129` (the reflection involution
       q -> N-q preserves the step predicate for EVEN N) and
       HEADLINE `localCut_half129`: `2 * localCut127 N <= N` whenever
       a witness exists. This is an explicit UPPER (halving) bound on
       the very witness that 128 bounded from BELOW, obtained by
       pairing the non-fixed points of the involution.
  129.E HEADLINE `crt_plateau_interval129` and
       `crt_plateau_interval_upper129`: IF the gap plateau holds THEN
       EVERY CRT point in the window carries an odd prime witness p
       trapped in the EXPLICIT TWO-SIDED INTERVAL
       `2z+2 <= p <= oddProd123 z*(k+1)`; equivalently
       `2*p <= crtPoint123 z k`. Endpoints are corpus quantities,
       no analytic input.
  129.F `Frontier129`, `local_certificate129`, `probe129`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `rC`, `m123`, `gapCount119`, `cutoff126`, `localCut127`.
  No analytic theorem is imported or assumed; (T8), ATG Theorem
  16.7, holomorphic rigidity, Selberg's sieve, Chebyshev's pi bound,
  zero-density estimates and Matomaki local sparsity remain
  UNFORMALISED. Nothing here proves Result2, produces N0, or
  constructs the effective uniform bound on `localCut127`. Result2
  and Result1 remain OPEN; the conjecture is NOT refuted -- the aim
  is its proof. No new axioms, no sorry, no Classical.choice, no
  Mathlib, no `by_contra`, no `fin_cases`, no `use`.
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

namespace GoldbachATG.DiscreteInversion129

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

/- ===== 129.1 THEOREM 129.A: the increment and the discrete IVT ===== -/

/-- The corpus's OWN 0/1 increment, read off `m123_succ123`. This is
    NOT a new model: it is a name for the if-expression already inside
    the defining equation of `m123`. -/
def step129 (q N : Nat) : Nat :=
  if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      CoreAttack112.primeB (N - q) = true then 1 else 0

theorem m123_succ_step129 (z N : Nat) :
    m123 (z + 1) N = m123 z N + step129 (z + 1) N := by
  rw [m123_succ123]
  rfl

theorem step129_le_one129 (q N : Nat) : step129 q N ≤ 1 := by
  unfold step129
  by_cases h : (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      CoreAttack112.primeB (N - q) = true)
  · simp [h]
  · simp [h]

theorem step129_eq_one_iff129 (q N : Nat) :
    step129 q N = 1 ↔
      (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        CoreAttack112.primeB (N - q) = true) := by
  unfold step129
  by_cases h : (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      CoreAttack112.primeB (N - q) = true)
  · simp [h]
  · simp [h]

/-- **THEOREM 129.A (DISCRETE INTERMEDIATE VALUE).** The unit-step
    counting sequence `m123 . N` ATTAINS EVERY value between 0 and
    `m123 Z N`. Genuine induction on the cutoff with `j` generalized;
    at the successor step the increment is 0 (use the induction
    hypothesis at the same j) or 1 (use it at j, else the new cutoff
    itself is the witness). This is the "attains every value" licence
    of the discrete IVT applied to the corpus's OWN sequence, and the
    "all jumps of a monotone step-function" shape of
    Hassin-Megiddo. NO analytic input. -/
theorem m123_attains_all129 (Z N j : Nat) (hj : j ≤ m123 Z N) :
    ∃ W, W ≤ Z ∧ m123 W N = j := by
  induction Z generalizing j with
  | zero =>
      refine ⟨0, by omega, ?_⟩
      simp [m123] at hj ⊢
      omega
  | succ Z ih =>
      have heq := m123_succ_step129 Z N
      by_cases hstep : step129 (Z + 1) N = 1
      · rw [hstep] at heq
        by_cases hjZ : j ≤ m123 Z N
        · rcases ih j hjZ with ⟨W, hWZ, hW⟩
          exact ⟨W, by omega, hW⟩
        · refine ⟨Z + 1, by omega, ?_⟩
          omega
      · have hstep0 : step129 (Z + 1) N = 0 := by
          have hle := step129_le_one129 (Z + 1) N
          omega
        rw [hstep0] at heq
        rcases ih j (by omega) with ⟨W, hWZ, hW⟩
        exact ⟨W, by omega, hW⟩

/- ===== 129.2 THEOREM 129.B: the generalized inverse `nthHit129` ===== -/

/-- The j-th hit: the LEAST cutoff W <= N with `j <= m123 W N`, with
    the honest sentinel N+1. This is ONE MORE INSTANCE of 127's
    GENERIC `leastBy127` kernel (exactly as `crtIndex128` was), i.e.
    the unranking / generalized inverse of the prefix count. NOT a
    second kernel, NOT an interface, NOT a shadow model: no copy of
    the corpus is created. -/
def nthHit129 (N j : Nat) : Nat :=
  leastBy127 (fun W => decide (j ≤ m123 W N)) N

theorem nthHit_le129 (N j : Nat) : nthHit129 N j ≤ N + 1 := by
  unfold nthHit129
  exact leastBy127_le _ N

theorem nthHit_spec129 (N j : Nat) (hc : nthHit129 N j ≤ N) :
    j ≤ m123 (nthHit129 N j) N := by
  unfold nthHit129 at hc ⊢
  have hs := leastBy127_spec (fun W => decide (j ≤ m123 W N)) N hc
  exact of_decide_eq_true hs

theorem nthHit_minimal129 (N j W : Nat) (hWN : W ≤ N)
    (hW : W < nthHit129 N j) : m123 W N < j := by
  unfold nthHit129 at hW
  have hf := leastBy127_minimal (fun W => decide (j ≤ m123 W N)) N W hWN hW
  by_cases h : j ≤ m123 W N
  · simp [h] at hf
  · omega

theorem nthHit_found129 (N j : Nat) (hj : j ≤ m123 N N) :
    nthHit129 N j ≤ N := by
  unfold nthHit129
  exact leastBy127_found (fun W => decide (j ≤ m123 W N)) N
    ⟨N, by omega, by simp [hj]⟩

/-- **HEADLINE 129.B (GALOIS ADJUNCTION / GENERALIZED INVERSE).**
    `nthHit129 N j <= Z <-> j <= m123 Z N` for `1 <= j` and `Z <= N`.
    This is the exact "key fact `F^{-1}(u) <= x <=> u <= F(x)`" of
    inverse transform sampling, and the "smallest integer k for which
    the prefix count reaches j" of ranking/unranking. Both directions
    use ONLY the four generic 127 laws plus `m123_mono124`. -/
theorem nthHit_le_iff129 (N j Z : Nat) (_hj : 1 ≤ j) (hZ : Z ≤ N) :
    nthHit129 N j ≤ Z ↔ j ≤ m123 Z N := by
  constructor
  · intro hle
    have hs := nthHit_spec129 N j (by omega)
    have hm := m123_mono124 (nthHit129 N j) Z N hle
    omega
  · intro hjZ
    by_cases hlt : Z < nthHit129 N j
    · have hm := nthHit_minimal129 N j Z hZ hlt
      omega
    · omega

/-- **THEOREM 129.B (STRICT GENERALISATION CHECK).** The j=1 case of
    the generalized inverse IS EXACTLY 127's `localCut127`. So 129 is
    an EXTENSION of 127/128's object, not a second copy of it, and no
    new Iff deformation of the target is introduced. -/
theorem nthHit_one_eq_localCut129 (N : Nat) :
    nthHit129 N 1 = localCut127 N := by
  unfold nthHit129 localCut127
  apply congrArg (fun P : Nat -> Bool => leastBy127 P N)
  funext W
  unfold localOK127
  by_cases h1 : 1 ≤ m123 W N
  · have h0 : 0 < m123 W N := by omega
    simp [h1, h0]
  · have h0 : ¬ 0 < m123 W N := by omega
    simp [h1, h0]

/- ===== 129.3 THEOREM 129.C: inversion of the WHOLE counting sequence ===== -/

/-- **HEADLINE 129.C (THE j-th INCREMENT IS EXACTLY ONE).** If the j-th
    hit is found, then the count there is EXACTLY j and the increment
    `step129` there is EXACTLY 1. Proof: minimality gives
    `m123 (p-1) N < j`, the specification gives `j <= m123 p N`, and
    `m123_succ_step129 (p-1)` together with `step129_le_one129` force
    `m123 (p-1) N = j-1`, `step129 p N = 1`, `m123 p N = j`. This is
    the "all jumps of a monotone step-function" theorem with jump
    size exactly one, proved on the corpus's OWN recursion. -/
theorem nthHit_step_one129 (N j : Nat) (hj : 1 ≤ j)
    (hc : nthHit129 N j ≤ N) :
    step129 (nthHit129 N j) N = 1 ∧
      m123 (nthHit129 N j) N = j := by
  let p : Nat := nthHit129 N j
  have hs : j ≤ m123 p N := by simpa [p] using nthHit_spec129 N j hc
  have hp1 : 1 ≤ p := by
    by_cases h0 : p = 0
    · rw [h0] at hs
      simp [m123] at hs
      omega
    · omega
  have hpN : p ≤ N := by simpa [p] using hc
  have hmin : m123 (p - 1) N < j := by
    simpa [p] using nthHit_minimal129 N j (p - 1) (by omega) (by omega)
  have heq := m123_succ_step129 (p - 1) N
  have hpe : p - 1 + 1 = p := by omega
  rw [hpe] at heq
  have hle := step129_le_one129 p N
  have hinc : step129 p N = 1 := by omega
  have hm : m123 p N = j := by omega
  exact ⟨by simpa [p] using hinc, by simpa [p] using hm⟩

/-- **HEADLINE 129.C' (ARITHMETIC INVERSION).** The j-th hit IS an odd
    prime p whose complement `N-p` is prime. For j=1 this specializes
    to 128's `localCut_prime_witness128`; here it holds for EVERY j
    with a found hit, i.e. the whole counting sequence is inverted
    into its list of prime witnesses. -/
theorem nthHit_prime_witness129 (N j : Nat) (hj : 1 ≤ j)
    (hc : nthHit129 N j ≤ N) :
    CoreAttack112.primeB (nthHit129 N j) = true ∧
      (nthHit129 N j) % 2 = 1 ∧
      CoreAttack112.primeB (N - nthHit129 N j) = true := by
  have h1 := (nthHit_step_one129 N j hj hc).1
  exact (step129_eq_one_iff129 (nthHit129 N j) N).1 h1

/-- The j-th hit is strictly increasing in j: a REAL consequence of
    the adjunction and the unit-step recursion, not an assumption.
    Proof: at p = the (j+1)-st hit the count is exactly j+1, hence
    the count just before p is exactly j (unit step), so the adjunction
    puts the j-th hit at most at p-1. -/
theorem nthHit_strict_mono129 (N j : Nat) (hj : 1 ≤ j)
    (hc : nthHit129 N (j + 1) ≤ N) :
    nthHit129 N j < nthHit129 N (j + 1) := by
  let p : Nat := nthHit129 N (j + 1)
  have hs := nthHit_step_one129 N (j + 1) (by omega) (by simpa [p] using hc)
  have hm : m123 p N = j + 1 := by simpa [p] using hs.2
  have hp1 : 1 ≤ p := by
    by_cases h0 : p = 0
    · rw [h0] at hm
      simp [m123] at hm
    · omega
  have hpN : p ≤ N := by simpa [p] using hc
  have heq := m123_succ_step129 (p - 1) N
  rw [show p - 1 + 1 = p by omega] at heq
  have hinc : step129 p N = 1 := by simpa [p] using hs.1
  have hmprev : m123 (p - 1) N = j := by omega
  have hadj := (nthHit_le_iff129 N j (p - 1) hj (by omega)).2 (by omega)
  dsimp [p] at hadj ⊢
  omega

/- ===== 129.4 THEOREM 129.D: reflection involution and the HALVING bound ===== -/

/-- **HEADLINE 129.D (REFLECTION INVOLUTION).** For EVEN N the map
    q -> N-q is an involution of the step predicate: `step129 q N =
    step129 (N-q) N` whenever `q <= N`. Real proof: `N-(N-q)=q` by
    truncated subtraction, `(N-q)%2 = q%2` from parity, and the three
    conjuncts merely exchange places. This is the "X \ Fix(f) splits
    into 2-element sets {x, f(x)}" pairing licence of Zagier's
    one-sentence proof, read off the corpus's OWN indicator.

    HONEST: the parity hypothesis is NOT vacuous -- on ODD N the
    reflection law is FALSE (independent Python check: 77
    counterexamples), so it is stated explicitly. -/
theorem step_reflect129 (q N : Nat) (hq : q ≤ N) (hN2 : N % 2 = 0) :
    step129 q N = step129 (N - q) N := by
  unfold step129
  have hsub : N - (N - q) = q := by omega
  by_cases h : (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      CoreAttack112.primeB (N - q) = true)
  · have h' : (CoreAttack112.primeB (N - q) = true ∧
        (N - q) % 2 = 1 ∧
        CoreAttack112.primeB (N - (N - q)) = true) := by
      refine ⟨h.2.2, ?_, ?_⟩
      · omega
      · simpa [hsub] using h.1
    simp [h, h']
  · have h' : ¬ (CoreAttack112.primeB (N - q) = true ∧
        (N - q) % 2 = 1 ∧
        CoreAttack112.primeB (N - (N - q)) = true) := by
      intro hc
      apply h
      refine ⟨?_, ?_, hc.1⟩
      · simpa [hsub] using hc.2.2
      · omega
    simp [h, h']

/-- The local witness has a reflected partner. -/
theorem localCut_reflect_partner129 (N : Nat) (hN2 : N % 2 = 0)
    (hc : localCut127 N ≤ N) :
    step129 (N - localCut127 N) N = 1 := by
  have hw := localCut_prime_witness128 N hc
  have hI := (CoreAttack112.primeB_spec (N - localCut127 N)).1 hw.2.2
  have h2 : 2 ≤ N - localCut127 N := hI.1
  have hpN : localCut127 N ≤ N := by omega
  have hstep : step129 (localCut127 N) N = 1 :=
    (step129_eq_one_iff129 (localCut127 N) N).2 ⟨hw.1, hw.2.1, hw.2.2⟩
  have href := step_reflect129 (localCut127 N) N hpN hN2
  rw [← href]
  exact hstep

/-- **HEADLINE 129.D (HALVING / EXPLICIT UPPER BOUND).** For even N,
    whenever a local witness exists, `2 * localCut127 N <= N`, i.e.
    the least witness lies in the FIRST HALF of the scan. Proof: the
    reflected partner `N - localCut127 N` is again a genuine witness
    (reflection involution + `m123_pos_of_witness124`); if it were
    below `localCut127 N` it would contradict `localCut127_minimal`.
    Hence `localCut127 N <= N - localCut127 N`.

    This is an UPPER bound on the SAME witness that 128 bounded from
    BELOW by `2z+2`, and it is unconditional in the arithmetic (it
    assumes only that a witness exists, not the plateau). It is the
    "probe the midpoint" / binary-search reduction made explicit, and
    the "non-fixed points pair off" argument of the involution lemma. -/
theorem localCut_half129 (N : Nat) (hN2 : N % 2 = 0)
    (hc : localCut127 N ≤ N) :
    2 * localCut127 N ≤ N := by
  have hw := localCut_prime_witness128 N hc
  have hI := (CoreAttack112.primeB_spec (N - localCut127 N)).1 hw.2.2
  have h2 : 2 ≤ N - localCut127 N := hI.1
  have hpN : localCut127 N ≤ N := by omega
  have hstep' := localCut_reflect_partner129 N hN2 hc
  have hw' := (step129_eq_one_iff129 (N - localCut127 N) N).1 hstep'
  have hpos : 0 < m123 (N - localCut127 N) N :=
    m123_pos_of_witness124 (N - localCut127 N) N (N - localCut127 N)
      (by omega) hw'.2.1 hw'.1 hw'.2.2
  by_cases hlt : N - localCut127 N < localCut127 N
  · have hz := localCut127_minimal N (N - localCut127 N) (by omega) hlt
    omega
  · omega

/- ===== 129.5 THEOREM 129.E: the EXPLICIT TWO-SIDED INTERVAL ===== -/

/-- **HEADLINE 129.E (TWO-SIDED INTERVAL AT EVERY CRT POINT).**
    If the gap plateau holds on [N0,X], then for EVERY CRT point in
    that window there EXISTS an odd prime p with a prime complement,
    trapped by the TWO explicit corpus quantities
        2*z+2 <= p   AND   2*p <= crtPoint123 z k.
    Lower bound: 128's `localCut_crt_family128`. Upper bound: 129.D's
    halving theorem. The witness IS `localCut127 (crtPoint123 z k)`.

    This upgrades 128.F's one-sided positive-existence conclusion to
    a TWO-SIDED BRACKET with explicit endpoints (the rStation
    "Theorem-grade two-sided brackets" discipline, with the finite
    window and guard retained). CONDITIONAL on the plateau: it does
    NOT prove the plateau, Result2, or N0; NOT an impossibility
    theorem. -/
theorem crt_plateau_interval129 (N0 X z k : Nat) (hN0 : 6 ≤ N0)
    (hX : N0 ≤ X) (hz : 2 ≤ z)
    (hplateau : gapCount119 X = gapCount119 (N0 - 1))
    (hlo : N0 ≤ crtPoint123 z k) (hhi : crtPoint123 z k ≤ X) :
    ∃ p, 2 * z + 2 ≤ p ∧ 2 * p ≤ crtPoint123 z k ∧
      CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
      CoreAttack112.primeB (crtPoint123 z k - p) = true := by
  have hflat := (gap_plateau_local127 N0 X hN0 hX).1 hplateau
  have hPeven := crtPoint_even_mod128 z k
  have hP6 : 6 ≤ crtPoint123 z k := by omega
  have helig : eligible127 N0 (crtPoint123 z k) = true := by
    simp [eligible127, hlo, hPeven, hP6]
  have hlc : localCut127 (crtPoint123 z k) ≤ crtPoint123 z k :=
    hflat (crtPoint123 z k) hhi helig
  have hw := localCut_prime_witness128 (crtPoint123 z k) hlc
  have hI := (CoreAttack112.primeB_spec
    (crtPoint123 z k - localCut127 (crtPoint123 z k))).1 hw.2.2
  have h2 : 2 ≤ crtPoint123 z k - localCut127 (crtPoint123 z k) := hI.1
  have hlow := localCut_crt_family128 z k hz
  have hhalf := localCut_half129 (crtPoint123 z k) hPeven hlc
  exact ⟨localCut127 (crtPoint123 z k), hlow, hhalf, hw.1, hw.2.1, hw.2.2⟩

/-- The exact halving identity for CRT points: `crtPoint123 z k =
    2 * (oddProd123 z * (k+1))`. Pure reassociation, NO analytic input
    and NO nonlinear arithmetic. -/
theorem crtPoint_halve129 (z k : Nat) :
    crtPoint123 z k = 2 * (oddProd123 z * (k + 1)) := by
  unfold crtPoint123
  rw [Nat.mul_assoc]

/-- **HEADLINE 129.E' (EXPLICIT UPPER ENDPOINT).** The same positive
    existence conclusion with the upper endpoint written as the
    corpus's explicit quantity `oddProd123 z * (k+1)`, i.e. the
    witness lies in the TWO-SIDED interval
    `[2z+2, oddProd123 z*(k+1)]`. The upper bound follows from
    `2*p <= crtPoint123 z k` and `crtPoint_halve129` by linear
    arithmetic; NO division is needed (the halving is expressed as a
    factor 2, which avoids any `Nat.div` definitional guess). -/
theorem crt_plateau_interval_upper129 (N0 X z k : Nat) (hN0 : 6 ≤ N0)
    (hX : N0 ≤ X) (hz : 2 ≤ z)
    (hplateau : gapCount119 X = gapCount119 (N0 - 1))
    (hlo : N0 ≤ crtPoint123 z k) (hhi : crtPoint123 z k ≤ X) :
    ∃ p, 2 * z + 2 ≤ p ∧ p ≤ oddProd123 z * (k + 1) ∧
      CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
      CoreAttack112.primeB (crtPoint123 z k - p) = true := by
  rcases crt_plateau_interval129 N0 X z k hN0 hX hz hplateau hlo hhi with
    ⟨p, hlow, hhalf, hbq, hodd, hbNq⟩
  have heq := crtPoint_halve129 z k
  refine ⟨p, hlow, ?_, hbq, hodd, hbNq⟩
  omega

/- ===== 129.6 Frontier and kernel-certified instances ===== -/

def Frontier129 : Prop :=
  (∀ q N, step129 q N ≤ 1) ∧
  (∀ q N, step129 q N = 1 ↔
      (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        CoreAttack112.primeB (N - q) = true)) ∧
  (∀ Z N j, j ≤ m123 Z N → ∃ W, W ≤ Z ∧ m123 W N = j) ∧
  (∀ N j, nthHit129 N j ≤ N + 1) ∧
  (∀ N j, nthHit129 N j ≤ N → j ≤ m123 (nthHit129 N j) N) ∧
  (∀ N j W, W ≤ N → W < nthHit129 N j → m123 W N < j) ∧
  (∀ N j, j ≤ m123 N N → nthHit129 N j ≤ N) ∧
  (∀ N j Z, 1 ≤ j → Z ≤ N →
      (nthHit129 N j ≤ Z ↔ j ≤ m123 Z N)) ∧
  (∀ N, nthHit129 N 1 = localCut127 N) ∧
  (∀ N j, 1 ≤ j → nthHit129 N j ≤ N →
      step129 (nthHit129 N j) N = 1 ∧ m123 (nthHit129 N j) N = j) ∧
  (∀ N j, 1 ≤ j → nthHit129 N j ≤ N →
      CoreAttack112.primeB (nthHit129 N j) = true ∧
      (nthHit129 N j) % 2 = 1 ∧
      CoreAttack112.primeB (N - nthHit129 N j) = true) ∧
  (∀ q N, q ≤ N → N % 2 = 0 → step129 q N = step129 (N - q) N) ∧
  (∀ N, N % 2 = 0 → localCut127 N ≤ N →
      step129 (N - localCut127 N) N = 1) ∧
  (∀ N, N % 2 = 0 → localCut127 N ≤ N → 2 * localCut127 N ≤ N) ∧
  (∀ z k, crtPoint123 z k = 2 * (oddProd123 z * (k + 1))) ∧
  (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∃ p, 2 * z + 2 ≤ p ∧ 2 * p ≤ crtPoint123 z k ∧
        CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (crtPoint123 z k - p) = true) ∧
  (∀ N0 X z k, 6 ≤ N0 → N0 ≤ X → 2 ≤ z →
      gapCount119 X = gapCount119 (N0 - 1) →
      N0 ≤ crtPoint123 z k → crtPoint123 z k ≤ X →
      ∃ p, 2 * z + 2 ≤ p ∧ p ≤ oddProd123 z * (k + 1) ∧
        CoreAttack112.primeB p = true ∧ p % 2 = 1 ∧
        CoreAttack112.primeB (crtPoint123 z k - p) = true) ∧
  Frontier128 ∧ Frontier127 ∧ Frontier126 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier129_compiles : Frontier129 := by
  exact ⟨step129_le_one129, step129_eq_one_iff129,
         m123_attains_all129, nthHit_le129, nthHit_spec129,
         nthHit_minimal129, nthHit_found129, nthHit_le_iff129,
         nthHit_one_eq_localCut129, nthHit_step_one129,
         nthHit_prime_witness129, step_reflect129,
         localCut_reflect_partner129, localCut_half129,
         crtPoint_halve129, crt_plateau_interval129,
         crt_plateau_interval_upper129,
         frontier128_compiles, frontier127_compiles, frontier126_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified instances. EVERY value was computed independently
    in Python BEFORE being stated (dr129/fine_reading.md section D):
    nthHit values, step values, CRT half identity, and the j=1
    strict-generalisation check. -/
theorem local_certificate129 :
    nthHit129 6 1 = 3 ∧ nthHit129 30 1 = 7 ∧ nthHit129 30 2 = 11 ∧
    nthHit129 30 3 = 13 ∧ nthHit129 210 1 = 11 ∧ nthHit129 210 5 = 29 ∧
    nthHit129 100 1 = 3 ∧ nthHit129 100 2 = 11 ∧ nthHit129 100 3 = 17 ∧
    m123 100 100 = 12 ∧ step129 7 30 = 1 ∧ step129 23 30 = 1 ∧
    step129 11 30 = 1 ∧ step129 19 30 = 1 ∧
    crtPoint123 2 0 = 30 ∧ crtPoint123 2 1 = 60 ∧
    crtPoint123 3 0 = 210 ∧ oddProd123 2 = 15 ∧ oddProd123 3 = 105 ∧
    localCut127 30 = 7 ∧ localCut127 210 = 11 := by
  native_decide

def probe129 : List Nat :=
  [ nthHit129 6 1, nthHit129 30 1, nthHit129 30 2, nthHit129 30 3,
    nthHit129 210 1, nthHit129 210 5, nthHit129 100 1, nthHit129 100 3,
    m123 100 100, crtPoint123 2 0, crtPoint123 2 1, crtPoint123 3 0,
    oddProd123 2, oddProd123 3, maxDemand127 6 30 ]

theorem probe129_value :
    probe129 = [3, 7, 11, 13, 11, 29, 3, 17, 12, 30, 60, 210, 15, 105, 7] := by
  native_decide

end GoldbachATG.DiscreteInversion129
