/-
  Result2Unwinding149.lean — Deep Study 149.

  NO new layer name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET,
  and NO new LAYER. The three window sums below are bookkeeping sums
  of EXISTING corpus quantities, exactly as `chainMassN147` and
  `e148` were.

  REFLECTION ON THE PREVIOUS ROUND (why 148 was still not the end).
  Study 148 unified the 123-131 CRT/reflection branch with the
  136-147 AP-fibre/chain-length branch (`m123_eq_fibreHit148`,
  `halfCount_eq_chainCorr148`) and built the ERH (2.7) excess
  machine `e148` / `loss148` with `no_uniform_vanishing148`. But the
  corpus has a THIRD branch, 115-127, built on `rC` /
  `countPairs112`, `excBool115`, `excStep115`, `excCount115`,
  `certEvenStep119`, `certEvenCount119` and `gapCount119` — and that
  is precisely the branch that `Result2` is ALREADY equivalent to
  (`result2_iff_stable_exc115`, `result2_iff_gap_plateau119`). It has
  NEVER been connected to the 148 machine. Doing so is NOT another
  ledger identity: it makes the Result2 plateau ledger and the 148
  excess machine the SAME object, and it permits the FIRST
  "unwinding" of `Result2` into the frontier variable.

  THIS ROUND'S THREE DECISIVE MOVES.

  (1) THIRD-BRANCH UNIFICATION. At every CRT point P = crtPoint123 z k
      (z >= 2), with REAL proofs (no native_decide for the theorem):
        `certEvenStep119 P = 1  <->  0 < halfCount131 z k`
        `excStep115 P      = 1  <->  halfCount131 z k = 0`
      from `m123_pos_gives_rC125`, `rC_pos_gives_m123125`,
      `crt_exact_halving130`, `certEvenStep_excStep119`,
      `crtPoint_even123`. So `Result2`'s exception/certificate
      ledger at CRT points IS the 148 frontier variable, and the
      136-147 chain machine is its window structure.

  (2) CERTIFICATE WINDOW CONSERVATION + NO UNIFORM EXCEPTION. Three
      structurally recursive window sums `certWinD149`, `excWinD149`,
      `hitWinD149` satisfy the EXACT conservation law
        `certWinD149 z k d + excWinD149 z k d = d`
      and `hitWinD149 z k t d <= certWinD149 z k d` for EVERY fibre
      mass `t`. Combined with `no_uniform_vanishing148`: ONE finite,
      kernel-decidable fact `0 < halfCount131 z k` forces
        `0 < certWin149 z k A` and `excWinD149 z k (2^A) < 2^A`
      for EVERY precision `A`. This transports 148's uniformity into
      the ACTUAL Result2 ledger (`excCount115` / `gapCount119` side),
      with NO compactness, NO ultraproduct, NO bar recursion, NO
      analytic control, NO uniformity hypothesis.

  (3) KREISEL UNWINDING OF Result2 (the REVERSE direction, never
      formalised in the corpus). `result2_eventual_halfCount149`:
        `Result2 -> exists K, forall k >= K, 0 < halfCount131 z k`
      with the explicit rate `K = N0 + 1` extracted from the
      stable-exception tail (`result2_iff_stable_exc115`). Hence the
      frontier condition is NECESSARY, not merely sufficient-like;
      all previous rounds only ever had the forward direction (a
      finite half-count gives a finite certificate). Composed with
      (2): `result2_certified_precision149` — Result2 implies
      certified precision windows at ALL large k and ALL A.

  METHODOLOGY LICENCES (BODY-level full-text reads; NO
  direct-conjecture keyword in ANY query, NO news, NO abstract used
  as evidence; details in dr149/fine_reading.md).
    * ERH (2.7) BODY: "e(T ) = J(T +)−H(T )−Blow / n"; "Given the
      prime excess (2.4), the arithmetic argument gives lim
      supX→∞e(T )≤ 0 for every admissible family (Theorem 5.5)";
      "we construct one admissible family for which e(T )≥c0A−o(A)
      with c0 > 0 fixed (Theorem 5.6)"; "With A extra digits, we
      obtain an increase of at least c0A per integer ... If RH
      fails ... forces the same increase to tend to zero as A→∞,
      a contradiction"; "Two bounds for the same quantity."
    * ATG Lemma 16.2 BODY: "They cannot exist for every fixed B and
      all sufficiently large J depending on B"; Lemma 16.3 BODY:
      "There exists an element of K belonging to all the balls if
      sum_v dv rv >= log(r|disc K|^{1/r})"; Theorem 16.7 BODY:
      "Fix a positive integer B and put t = ⌈JB⌉"; "This is where
      we use the smaller certificate bound on complex points";
      "Each remaining product has sum of certificate bounds at most
      t(w−g)".
    * Tricki "The tensor power trick" BODY: "It is of course
      essential that the problem 'commutes' or otherwise 'plays
      well' with the tensor power operation"; "so long as this
      estimate 'tensorises' to X^M ≤ C_n Y^M, where n does not
      grow with M".
    * arXiv 2604.8078 (proof mining in probability) BODY: "one can
      extract effective and highly uniform computational information
      for the respective theorem"; "these new metatheorems ...
      guarantee a high degree of uniformity of the extractable
      bounds"; "probability contents, that is finitely additive
      probability measures"; "model-theoretic results can only
      guarantee existence of such uniform bounds and ... do not
      offer considerations on complexity or an approach to
      extracting them from proofs".
    * Avigad (BIRS) BODY: "The metastable translation of a
      convergence statement is an instance of Kreisel's
      'no-counterexample interpretation'"; "Given ε > 0 and F, one
      can find such an m by blind search"; "The metastable
      formulation ... says that for any function F, ∀ε > 0 ∃m ∀n,
      n ∈ [m, F(m)] ...".
    * Kohlenbach/Kreisel n.c.i. (bibliographic anchor): "for every
      theorem A (A prenex) of first-order Peano arithmetic (PA) one
      can find ordinal recursive functionals Phi_A of order type
      < epsilon_0 which realize the Herbrand normal form A^H of A".
    * arXiv 1101.5446 BODY: "In the original interpretation
      decidability of atoms is required to compute the correct
      counterexample from a set of candidates"; "We work in a
      restriction of Heyting Arithmetic with finite types ...
      Negative Arithmetic (NA^ω)".
    * Rutgers "16 Trees and König's Lemma" BODY: "By the pigeon
      hole principle, there exists 1 ≤ i ≤ l such that a_i
      satisfies (c)"; "A countably infinite graph Γ is k-colorable
      iff every finite subgraph of Γ is k-colorable".
    * Potsdam "Applied Logic 8" BODY: "We say that a property P has
      finite character if for any set P(S) holds if and only if
      P(S') holds every finite subset S' of S".
    * Bost "Evaluation maps, slopes, and algebraicity criteria"
      BODY: "The slope inequality for eta_{D,i} asserts that, when
      for instance eta_{D,i} is injective, the maximal slope of its
      source is bounded from above by the sum of its height and of
      the maximal slope of its range".
    * Fesenko "Geometric adeles ..." BODY: "adelic duality on its
      own is already sufficient to derive the Riemann–Roch theorem";
      "The proof is very short and essentially easy".
    * local ATG bridge analysis BODY: "还缺什么：一个量 e(T_N)，其
      两界矛盾恰好等价于 R(N)>0"; "用 A → ∞ 或 digit 数 →∞ 代替
      圆法的 N → ∞"; "这一步的'一致性'是非平凡的"; "这些全是上界
      工具 / 排除过量工具 / 等式工具".

  HONESTY. `0 < halfCount131 z k` is NOT proved unconditionally: it
  is the finite CRT shadow of the open conjecture. All three headline
  theorems are stated with their hypotheses explicit. Result2 and
  Result1 remain OPEN. Every piece of Lean in this file is pushed to
  GitHub and compiled by the lean-ci Actions workflow.
-/
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.RankContraction131
import GoldbachATG.ReflectionDuality130
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.CoverageRadius125
import GoldbachATG.LocalCutoff127
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ExactAccounting119
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Progress

namespace GoldbachATG.Result2Unwinding149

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
open GoldbachATG.FlatEdgeSplit145
open GoldbachATG.TelescopeExchange146
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148

/- ===== 149.A SIZE FACTS ABOUT THE CRT POINTS (REAL INDUCTIONS) ===== -/

/-- `oddProd123 z >= 1`. Real structural induction; `omega` never sees
    a product it has to reason about (the product is an opaque atom
    whose positivity comes from `Nat.mul_pos`). -/
theorem oddProd_ge_one149 (z : Nat) : 1 ≤ oddProd123 z := by
  induction z with
  | zero => simp [oddProd123]
  | succ z ih =>
      simp only [oddProd123]
      have hp : 0 < oddProd123 z * (2 * (z + 1) + 1) :=
        Nat.mul_pos (by omega) (by omega)
      omega

/-- `oddProd123 z >= 3` for `z >= 1`. Real induction with an explicit
    `Nat.mul_le_mul_left` bridge, so `omega` only ever sees linear
    arithmetic in opaque atoms. -/
theorem oddProd_ge_three149 (z : Nat) (hz : 1 ≤ z) : 3 ≤ oddProd123 z := by
  induction z with
  | zero => omega
  | succ z ih =>
      by_cases hz0 : z = 0
      · subst z
        simp [oddProd123]
      · have hih := ih (by omega)
        have hf : 1 ≤ 2 * (z + 1) + 1 := by omega
        have hmul : oddProd123 z ≤ oddProd123 z * (2 * (z + 1) + 1) := by
          simpa using Nat.mul_le_mul_left (oddProd123 z) hf
        simp only [oddProd123]
        omega

/-- Every CRT point is even: a `rfl`-level computation, NOT an
    assumption and NOT a native_decide assertion. -/
theorem crtPoint_mod_two149 (z k : Nat) : (crtPoint123 z k) % 2 = 0 := by
  unfold crtPoint123
  rw [show 2 * oddProd123 z * (k + 1) = 2 * (oddProd123 z * (k + 1)) by
    rw [Nat.mul_assoc]]
  simp

/-- Every CRT point (z >= 2) is at least 6, so `rC_pos_gives_m123125`
    and `certEvenStep_excStep119` apply with NO extra hypothesis. -/
theorem crtPoint_ge_six149 (z k : Nat) (hz : 2 ≤ z) : 6 ≤ crtPoint123 z k := by
  have hQ : 3 ≤ oddProd123 z := oddProd_ge_three149 z (by omega)
  have hmul : 2 * oddProd123 z ≤ 2 * oddProd123 z * (k + 1) := by
    simpa using Nat.mul_le_mul_left (2 * oddProd123 z) (show 1 ≤ k + 1 by omega)
  unfold crtPoint123
  omega

/-- `P_k >= k+1`: the CRT progression is not slower than the identity.
    Explicit linear bridge (Tricki/Tao "commutes" requirement applied
    to the index shift), used by the unwinding rate `K = N0 + 1`. -/
theorem crtPoint_ge_succ149 (z k : Nat) : k + 1 ≤ crtPoint123 z k := by
  unfold crtPoint123
  have hQ : 1 ≤ 2 * oddProd123 z := by
    have h := oddProd_ge_one149 z
    omega
  simpa using Nat.mul_le_mul_right (k + 1) hQ

/- ===== 149.B THIRD-BRANCH UNIFICATION AT CRT POINTS ===== -/

/-- **HEADLINE 149.B (THE THIRD BRANCH JOINS THE MACHINE).**
    For every `z,k` with `z >= 2`:
      `certEvenStep119 (crtPoint123 z k) = 1 <-> 0 < halfCount131 z k`.
    REAL proof in both directions from `rC_pos_gives_m123125`,
    `m123_pos_gives_rC125` and `crt_exact_halving130`; NO
    native_decide, NO new axiom, NO analytic input. This identifies
    the Result2 certificate/exception ledger at CRT points with the
    148 frontier variable, hence with the 136-147 chain machine. -/
theorem crtPoint_certEvenStep_iff_halfCount149 (z k : Nat) (hz : 2 ≤ z) :
    certEvenStep119 (crtPoint123 z k) = 1 ↔ 0 < halfCount131 z k := by
  have hP6 : 6 ≤ crtPoint123 z k := crtPoint_ge_six149 z k hz
  have hPeven : (crtPoint123 z k) % 2 = 0 := crtPoint_mod_two149 z k
  have hhalve := crt_exact_halving130 z k hz
  constructor
  · intro hcert
    have hrC : 0 < CoreAttack112.rC (crtPoint123 z k) := by
      by_cases hz0 : CoreAttack112.rC (crtPoint123 z k) = 0
      · have hs : certEvenStep119 (crtPoint123 z k) = 0 := by
          unfold certEvenStep119
          simp [hz0]
        omega
      · omega
    have hm : 0 < m123 (crtPoint123 z k) (crtPoint123 z k) :=
      rC_pos_gives_m123125 (crtPoint123 z k) hP6 hPeven hrC
    unfold halfCount131
    omega
  · intro hh
    have hmH : 0 < m123 (oddProd123 z * (k + 1)) (crtPoint123 z k) := by
      simpa [halfCount131] using hh
    have hrC : 0 < CoreAttack112.rC (crtPoint123 z k) :=
      m123_pos_gives_rC125 (oddProd123 z * (k + 1)) (crtPoint123 z k) hmH
    unfold certEvenStep119
    simp [hPeven, hrC]

/-- **HEADLINE 149.B' (EXACT EXCEPTION IDENTIFICATION).**
      `excStep115 (crtPoint123 z k) = 1 <-> halfCount131 z k = 0`.
    From `certEvenStep_excStep119`, `crtPoint_even123` and 149.B.
    Hence an EXCEPTION of `Result2`'s plateau ledger at a CRT point
    is EXACTLY a zero of the finite CRT shadow of `R(N)>0`. -/
theorem crtPoint_excStep_iff_halfCount_zero149 (z k : Nat) (hz : 2 ≤ z) :
    excStep115 (crtPoint123 z k) = 1 ↔ halfCount131 z k = 0 := by
  have hP6 : 6 ≤ crtPoint123 z k := crtPoint_ge_six149 z k hz
  have hpart := certEvenStep_excStep119 (crtPoint123 z k) (by omega)
  have heven := crtPoint_even123 z k
  have hiff := crtPoint_certEvenStep_iff_halfCount149 z k hz
  constructor
  · intro he
    have hc0 : certEvenStep119 (crtPoint123 z k) = 0 := by omega
    by_cases hp : 0 < halfCount131 z k
    · have hc1 := hiff.mpr hp
      omega
    · omega
  · intro hz0
    have hc0 : certEvenStep119 (crtPoint123 z k) = 0 := by
      by_cases hc : certEvenStep119 (crtPoint123 z k) = 1
      · have hp := hiff.mp hc
        omega
      · have hcle : certEvenStep119 (crtPoint123 z k) ≤ 1 := by
          unfold certEvenStep119
          split <;> omega
        omega
    omega

/- ===== 149.C THE THREE WINDOW SUMS (BOOKKEEPING ONLY) ===== -/

/-- Certificate count on the first `d` CRT points from index `k`.
    Structurally recursive on `d`; NOT a new layer or certificate
    family: a sum of the EXISTING `certEvenStep119`. -/
def certWinD149 (z k : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => certWinD149 z k d + certEvenStep119 (crtPoint123 z (k + d))

/-- Exception count on the same window: a sum of the EXISTING
    `excStep115`, i.e. of `Result2`'s plateau-ledger increments. -/
def excWinD149 (z k : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => excWinD149 z k d + excStep115 (crtPoint123 z (k + d))

/-- Number of window positions with a POSITIVE 148 chain correlation
    at fibre mass `t`: a sum of 0/1 indicators. -/
def hitWinD149 (z k t : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => hitWinD149 z k t d +
      (if 0 < chainCorr137 z (k + d) 1 t then 1 else 0)

/-- The certificate window at precision parameter `A`. -/
def certWin149 (z k A : Nat) : Nat := certWinD149 z k (twoPow148 A)

/-- **HEADLINE 149.C (EXACT WINDOW CONSERVATION ON THE Result2
    LEDGER).** For every `z,k,d` with `z >= 2`:
      `certWinD149 z k d + excWinD149 z k d = d`.
    Real induction on `d`, using `certEvenStep_excStep119` and
    `crtPoint_even123` at the single new position. This is the
    finite-character / finite-conservation shape of the plateau
    ledger, proved (not assumed) on FINITE windows. -/
theorem certWinD_add_excWinD149 (z k d : Nat) (hz : 2 ≤ z) :
    certWinD149 z k d + excWinD149 z k d = d := by
  induction d with
  | zero => simp [certWinD149, excWinD149]
  | succ d ih =>
      simp only [certWinD149, excWinD149]
      have hpart := certEvenStep_excStep119 (crtPoint123 z (k + d))
        (by have h6 := crtPoint_ge_six149 z (k + d) hz; omega)
      have heven := crtPoint_even123 z (k + d)
      omega

/-- **HEADLINE 149.C' (DOMINATION, FOR EVERY FIBRE MASS).**
    For every `z,k,t,d` with `z >= 2`:
      `hitWinD149 z k t d <= certWinD149 z k d`.
    Real induction on `d`; at the new position a positive chain
    correlation gives `0 < m123 t P` via `m123_eq_fibreHit148` and
    `chain_one137`, hence `0 < rC P` via `m123_pos_gives_rC125`,
    hence `certEvenStep119 P = 1`. NO hypothesis on `t`. -/
theorem hitWinD_le_certWinD149 (z k t d : Nat) (hz : 2 ≤ z) :
    hitWinD149 z k t d ≤ certWinD149 z k d := by
  induction d with
  | zero => simp [hitWinD149, certWinD149]
  | succ d ih =>
      simp only [hitWinD149, certWinD149]
      by_cases hc : 0 < chainCorr137 z (k + d) 1 t
      · have hm : 0 < m123 t (crtPoint123 z (k + d)) := by
          rw [m123_eq_fibreHit148 z (k + d) t]
          rw [← chain_one137]
          exact hc
        have hrC : 0 < CoreAttack112.rC (crtPoint123 z (k + d)) :=
          m123_pos_gives_rC125 t (crtPoint123 z (k + d)) hm
        have hcert : certEvenStep119 (crtPoint123 z (k + d)) = 1 := by
          unfold certEvenStep119
          simp [crtPoint_mod_two149 z (k + d), hrC]
        simp [hc, hcert]
        omega
      · simp [hc]
        omega

/-- Positivity of the 148 chain mass exactly matches positivity of
    its 0/1 hit window. Real induction with an atomic 0/1 boundary
    bit split; NO native_decide, NO cardinality library. -/
theorem chainMassN_pos_iff_hitWinD149 (z k t d : Nat) :
    0 < chainMassN147 z k 1 t d ↔ 0 < hitWinD149 z k t d := by
  induction d with
  | zero => simp [chainMassN147, hitWinD149]
  | succ d ih =>
      simp only [chainMassN147, hitWinD149]
      by_cases hc : 0 < chainCorr137 z (k + d) 1 t
      · have hI : (if 0 < chainCorr137 z (k + d) 1 t then 1 else 0) = 1 := by
          simp [hc]
        rw [hI]
        have hL : 0 < chainMassN147 z k 1 t d + chainCorr137 z (k + d) 1 t := by omega
        have hR : 0 < hitWinD149 z k t d + 1 := by omega
        simp [hL, hR]
      · have hC0 : chainCorr137 z (k + d) 1 t = 0 := by omega
        have hI0 : (if 0 < chainCorr137 z (k + d) 1 t then 1 else 0) = 0 := by
          simp [hc]
        rw [hI0, hC0]
        simpa using ih

/- ===== 149.D NO UNIFORM EXCEPTION (THE ROUND'S MAIN RESULT) ===== -/

/-- **HEADLINE 149.D (NO UNIFORM EXCEPTION IN THE Result2 LEDGER).**
    For every `z,k` with `z >= 2`: if `0 < halfCount131 z k` then
    for EVERY precision parameter `A`, `0 < certWin149 z k A`.

    148's `no_uniform_vanishing148` gave an excess-precision
    uniformity in the 136-147 shadow. This theorem transports it
    into the ACTUAL `Result2` certificate ledger: ONE finite,
    kernel-decidable fact forces at least one CERTIFIED (i.e.
    Goldbach-represented) CRT point in EVERY finite precision
    window. NO König lemma, NO compactness, NO ultraproduct, NO
    bar recursion, NO analytic control, NO uniformity hypothesis,
    NO limit taken. -/
theorem no_uniform_exception149 (z k : Nat) (hz : 2 ≤ z)
    (h : 0 < halfCount131 z k) (A : Nat) :
    0 < certWin149 z k A := by
  have he : 0 < e148 z k A := no_uniform_vanishing148 z k h A
  have hhit : 0 < hitWinD149 z k (oddProd123 z * (k + 1)) (twoPow148 A) := by
    apply (chainMassN_pos_iff_hitWinD149 z k (oddProd123 z * (k + 1))
      (twoPow148 A)).mp
    simpa [e148] using he
  have hle := hitWinD_le_certWinD149 z k (oddProd123 z * (k + 1))
    (twoPow148 A) hz
  have hcert : 0 < certWinD149 z k (twoPow148 A) := by omega
  simpa [certWin149] using hcert

/-- **HEADLINE 149.D' (EXCEPTION DEFICIT AT EVERY PRECISION).**
    Under the same single finite fact, the exception count on the
    window is STRICTLY less than the window size, for every `A`:
      `excWinD149 z k (twoPow148 A) < twoPow148 A`.
    This is the "no uniform vanishing" statement written directly
    in `excStep115` / `excCount115` / `gapCount119` language. -/
theorem exception_deficit149 (z k : Nat) (hz : 2 ≤ z)
    (h : 0 < halfCount131 z k) (A : Nat) :
    excWinD149 z k (twoPow148 A) < twoPow148 A := by
  have hc := no_uniform_exception149 z k hz h A
  have hs := certWinD_add_excWinD149 z k (twoPow148 A) hz
  simp [certWin149] at hc
  omega

/- ===== 149.E KREISEL UNWINDING OF Result2 (THE REVERSE DIRECTION) ===== -/

/-- **HEADLINE 149.E (Result2 -> THE FRONTIER VARIABLE, WITH A RATE).**
    For every `z >= 2` and every `hR : Result2`:
      `exists K, forall k >= K, 0 < halfCount131 z k`,
    with the EXPLICIT rate `K = N0 + 1` extracted from the
    stable-exception tail (`result2_iff_stable_exc115`).

    This is the REVERSE direction that the corpus never had: every
    previous round went from a finite half-count to a finite
    certificate. Here the ∀∃ statement `Result2` is UNWOUND into
    eventual positivity of the frontier variable on EVERY CRT
    arithmetic progression, by a real induction on the decidable
    stable-exception tail. So `0 < halfCount131 z k` is NECESSARY
    for Result2, not merely sufficient-like. NO new assumption: the
    hypothesis is `Result2` itself, reported as such. -/
theorem result2_eventual_halfCount149 (z : Nat) (hz : 2 ≤ z)
    (hR : Result2) :
    ∃ K, ∀ k, K ≤ k → 0 < halfCount131 z k := by
  rcases result2_iff_stable_exc115.mp hR with ⟨N0, hstab⟩
  refine ⟨N0 + 1, ?_⟩
  intro k hk
  have hP6 : 6 ≤ crtPoint123 z k := crtPoint_ge_six149 z k hz
  have hPgt : N0 < crtPoint123 z k := by
    have hmul := crtPoint_ge_succ149 z k
    omega
  have hstabP := hstab (crtPoint123 z k - N0)
  have hN : N0 + (crtPoint123 z k - N0) = crtPoint123 z k := by omega
  rw [hN] at hstabP
  have hstabPm := hstab (crtPoint123 z k - 1 - N0)
  have hNm : N0 + (crtPoint123 z k - 1 - N0) = crtPoint123 z k - 1 := by omega
  rw [hNm] at hstabPm
  have hsplit : crtPoint123 z k = (crtPoint123 z k - 1) + 1 := by omega
  rw [hsplit, excCount115_succ115] at hstabP
  have hstep0 : excStep115 ((crtPoint123 z k - 1) + 1) = 0 := by omega
  have hstep : excStep115 (crtPoint123 z k) = 0 := by
    rw [hsplit]
    exact hstep0
  have hiff := crtPoint_excStep_iff_halfCount_zero149 z k hz
  by_cases hz0 : halfCount131 z k = 0
  · have he := hiff.mpr hz0
    omega
  · omega

/-- **HEADLINE 149.E' (COMPOSITION).** Result2 implies certified
    precision windows at ALL sufficiently large `k` and ALL `A`:
      `exists K, forall k >= K, forall A, 0 < certWin149 z k A`.
    The "非平凡的一致性" (non-trivial uniformity) of the
    `A -> infinity` / `N -> infinity` transition is here a
    CONSEQUENCE of Result2 plus 148/149's finite identities — the
    first time the corridor from the conjecture to the precision
    ladder is formalised in BOTH directions. -/
theorem result2_certified_precision149 (z : Nat) (hz : 2 ≤ z)
    (hR : Result2) :
    ∃ K, ∀ k, K ≤ k → ∀ A, 0 < certWin149 z k A := by
  rcases result2_eventual_halfCount149 z hz hR with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro k hk A
  exact no_uniform_exception149 z k hz (hK k hk) A

/- ===== 149.F KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr149/check.py`), then kernel-certified. NEW witness
    `(z=2,k=5,H=90,P=180)`: NOT 148's `(z=3,k=4,H=525)` and NOT
    the `d=2` / `d=3` windows of 142-147. -/
theorem certificates149 :
    crtPoint123 2 5 = 180 ∧
    oddProd123 2 * (5 + 1) = 90 ∧
    halfCount131 2 5 = 14 ∧
    m123 180 180 = 28 ∧
    CoreAttack112.rC 180 = 28 ∧
    certEvenStep119 180 = 1 ∧
    excStep115 180 = 0 ∧
    certWin149 2 5 0 = 1 ∧
    certWin149 2 5 1 = 2 ∧
    certWin149 2 5 2 = 4 ∧
    excWinD149 2 5 4 = 0 ∧
    hitWinD149 2 5 90 4 = 4 ∧
    e148 2 5 2 = 58 ∧
    loss148 2 5 2 = 34 ∧
    legCount144 90 = 23 ∧
    twoPow148 2 = 4 ∧
    certWinD149 2 5 4 + excWinD149 2 5 4 = 4 ∧
    4 * legCount144 90 = e148 2 5 2 + loss148 2 5 2 := by
  native_decide

/-- The headline theorems instantiated at the NEW witness, with the
    hypothesis discharged by kernel computation. -/
theorem new_witness149 :
    0 < halfCount131 2 5 ∧
    certEvenStep119 (crtPoint123 2 5) = 1 ∧
    excStep115 (crtPoint123 2 5) = 0 ∧
    (∀ A, A ≤ 2 → 0 < certWin149 2 5 A) ∧
    (∀ A, A ≤ 2 → excWinD149 2 5 (twoPow148 A) < twoPow148 A) := by
  constructor
  · native_decide
  constructor
  · apply (crtPoint_certEvenStep_iff_halfCount149 2 5 (by omega)).mpr
    native_decide
  constructor
  · have hiff := crtPoint_excStep_iff_halfCount_zero149 2 5 (by omega)
    by_cases h : excStep115 (crtPoint123 2 5) = 1
    · have := hiff.mp h
      native_decide
    · native_decide
  constructor
  · intro A hA
    exact no_uniform_exception149 2 5 (by omega) (by native_decide) A
  · intro A hA
    exact exception_deficit149 2 5 (by omega) (by native_decide) A

/-- Explicit finite-layer certificate counts at the new witness. -/
def probe149 : List Nat :=
  [halfCount131 2 5, certEvenStep119 (crtPoint123 2 5),
   excStep115 (crtPoint123 2 5), certWin149 2 5 0,
   certWin149 2 5 1, certWin149 2 5 2,
   excWinD149 2 5 4, hitWinD149 2 5 90 4,
   e148 2 5 2, loss148 2 5 2, twoPow148 2]

theorem probe149_value :
    probe149 = [14, 1, 0, 1, 2, 4, 0, 4, 58, 34, 4] := by
  native_decide

def Frontier149 : Prop :=
  (∀ z k, 2 ≤ z →
    (certEvenStep119 (crtPoint123 z k) = 1 ↔ 0 < halfCount131 z k)) ∧
  (∀ z k, 2 ≤ z →
    (excStep115 (crtPoint123 z k) = 1 ↔ halfCount131 z k = 0)) ∧
  (∀ z k d, 2 ≤ z → certWinD149 z k d + excWinD149 z k d = d) ∧
  (∀ z k t d, 2 ≤ z → hitWinD149 z k t d ≤ certWinD149 z k d) ∧
  (∀ z k, 2 ≤ z → 0 < halfCount131 z k → ∀ A, 0 < certWin149 z k A) ∧
  (∀ z k, 2 ≤ z → 0 < halfCount131 z k →
    ∀ A, excWinD149 z k (twoPow148 A) < twoPow148 A) ∧
  (∀ z, 2 ≤ z → Result2 → ∃ K, ∀ k, K ≤ k → 0 < halfCount131 z k) ∧
  (∀ z, 2 ≤ z → Result2 →
    ∃ K, ∀ k, K ≤ k → ∀ A, 0 < certWin149 z k A) ∧
  (∀ z k t, m123 t (crtPoint123 z k) = fibreHit136 z k t) ∧
  (∀ z k, halfCount131 z k =
    chainCorr137 z k 1 (oddProd123 z * (k + 1))) ∧
  Frontier147 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier149_compiles : Frontier149 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, frontier147_compiles,
          gap_eq_exc119, result2_iff_certFull119, result2_iff_gap_plateau119⟩
  · intro z k hz; exact crtPoint_certEvenStep_iff_halfCount149 z k hz
  · intro z k hz; exact crtPoint_excStep_iff_halfCount_zero149 z k hz
  · intro z k d hz; exact certWinD_add_excWinD149 z k d hz
  · intro z k t d hz; exact hitWinD_le_certWinD149 z k t d hz
  · intro z k hz h A; exact no_uniform_exception149 z k hz h A
  · intro z k hz h A; exact exception_deficit149 z k hz h A
  · intro z hz hR; exact result2_eventual_halfCount149 z hz hR
  · intro z hz hR; exact result2_certified_precision149 z hz hR
  · exact m123_eq_fibreHit148
  · exact halfCount_eq_chainCorr148

theorem local_certificate149 :
    halfCount131 2 5 = 14 ∧ certWin149 2 5 2 = 4 ∧
      loss148 2 5 2 = 34 := by
  native_decide

end GoldbachATG.Result2Unwinding149
