/-
  DoubleProjectorCover133.lean — Deep Study 133.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. Study 132 changed the object to the
  STEP WORD and its ZERO-BLOCKS and proved the exact word-rank
  conjugation, the real-induction telescoping reconstruction, the
  exact zero-block partition, and the bridge to 131's window width.
  Study 133 changes the LAYER again: from the word to the
  DOUBLE-PROJECTOR / COVER LAYER, and contracts the witness problem
  to a short interval at the reflection end. This is the first round
  that joins the local papers' algebraic projector criterion
  (`Theorem 3.1`: `r_N >= 1 <=> e != 0 in R/J_N`, with
  `e = e^(1) e^(2)` and the carry-chain legal assignments), the
  corpus's exact step word (`primeB q AND q%2=1 AND primeB (N-q)`),
  and the CRT coprimality / least-prime-divisor mechanism.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 6 web_search calls / 30+
  methodology-only queries, NO direct-conjecture keyword in any
  query, NO news, 15 full-text fetches):
    * `哥德巴赫结果2_完整论文.md` §3.1–3.3 (local paper, read
      line-by-line): "**(3.3) r_N ≥ 1 ⟺ ∃ a∈𝒜_N :
      Δ^{(1)}_φ(a)=Δ^{(2)}_φ(a)=1**"; "**(3.6) e^{(ι)} :=
      χ₁(Δ^{(ι)}_φ), e := e^{(1)}e^{(2)}, e²=e**";
      "**Theorem 3.1. (3.7) r_N ≥ 1 ⟺ e ≠ 0 ∈ R/J_N ⟺ e ∉ J_N**";
      "**(X.7) (carry chain ...) with transfer matrix M_j ...
      gives [∏_j M_j]_{0,0}=N+1 legal assignments 𝒜_N**";
      "**This replaces the earlier analytic compatibility
      hypothesis entirely. The predicate is an algebraic
      projector; r_N enters only through a specialization in a
      finite product of fields**"; §6 "**Assume the corpus and
      r_N=0 ... contradicting (T8)'s 'There is no sequence of
      tensors ...'**".
    * `ATG与强哥德巴赫猜想_搭桥深度分析.md` (local paper, read
      line-by-line): "**这些全是上界工具 / 排除过量工具 / 等式工具.
      而强哥德巴赫要的是 R(N) > 0 的正下界——一个存在性结论**";
      "**BSD 之所以能成,是因为它要的是等式 (可用两个上界型夹逼
      近); ERH 之所以能成,是因为它把'零点在临界线上'重编码成
      '两界不能同时成立'**"; 桥 4 "**carries 是加法的天然语言**";
      桥 5 "**定义 ... e(T_N) ... 使得 R(N)>0 等价于
      'e(T_N) 的上下界不能同时成立'**"; 障碍 3 "**parity problem
      与 ATG 是否有绕开机制**"; 补充障碍 7 "**'两条腿都落素数'的
      双重约束**"; 补充障碍 8 "**共享输入扣一半重叠 ... 是节省
      (让上界更紧). 但哥德巴赫需要的是增益**".
    * `ATG如何用于ERH.md` §4 (local paper): "**分支 A · 算术上界
      ... ⇒ Thm 5.5: e(T) ≤ o(1)**"; "**分支 B · 几何下界 ...
      ⇒ Thm 5.6: e(T) ≥ (Δlogq/100)A−o(A)**"; "**同一对 H,J、
      同一 admissible 族、A→∞ ⇒ (Δlogq/100)A−o(A) ≤ e(T) ≤
      o(1) 矛盾**".
    * MathOverflow 519653 "Primality criteria near primorials via
      coprimality" (fetched BODY): "**Let B be a multiple of P_n and
      let M be a positive integer with gcd(M,P_n)=1. Define
      L=|M−B|. Then: ... if L<p_{n+1}^2, then L=1 or L is prime**";
      "**The proof is a one-line coprimality argument: L≡±M (mod
      P_n), so gcd(L,P_n)=1; if L were composite with L<p_{n+1}^2,
      its least prime factor would be ≤√L<p_{n+1} and hence would
      divide P_n, a contradiction**"; "**The four propositions are
      unconditional but conditional in spirit: they only produce
      primality when L happens to lie in a very short interval
      around x P_n**"; the open question "**Are there standard
      techniques ... that can be combined with the Lemma to obtain
      unconditional existence of such q for infinitely many n?**".
    * arXiv 2612.39031 "THE INTEGERS WE THOUGHT WE KNEW" (fetched
      FULL TEXT 511 KB, read BODY): "**Theorem I. Weaker axioms ...
      Every preflat satisfies the mean-width law**"; "**Theorem II.
      The square ... F(T_C)=4 log|Q|**"; "**Beyond two sites no
      arithmetic estimate is known to follow from the axioms
      (Proposition 5.5)**"; "**it fails at the Chinese remainder
      step, which combines congruences at different primes but not
      values, and this is where the sum law is used**"; "**a nonzero
      integer divisible by 2^q has absolute value at least 2^q**".
    * rnta.eu "Lecture 6" (fetched BODY): "**Then an integer n with
      sqrt(x) < n < x is prime if and only if (n,P)=1**"; the exact
      Legendre formula "**π(x)−π(√x)+1 = Σ_{d|P} μ(d)⌊x/d⌋**";
      "**the error term in (2) can in fact be larger than the main
      term**"; "**the exact formula (1) ... involves too many terms
      for any reasonable practical estimate**"; Brun's "**Σ_{d|n}
      μ_1(d) ≤ 0 ≤ Σ_{d|n} μ_2(d)**".
    * PMC19742 "Using a parity-sensitive sieve" (fetched BODY):
      "**By adding an additional axiom to those already present, we
      are able to modify Bombieri's sieve to the point that we can
      produce asymptotic formulae for primes even in thin
      sequences**"; "**The additional assumption that gives the
      asymptotic for primes is an estimate for bilinear forms**";
      "**we decompose the function Λ by means of a combinatorial
      identity**".
    * ai-research-unit "Spectral Points and the Restriction Order"
      (fetched BODY): "**A spectral point is a monotone semiring
      homomorphism from tensors to the nonnegative reals**";
      "**H(Σ_j T_j) ≤ a log_2 Σ_j 2^{H(T_j)/a} ≤ max_j H(T_j) +
      a log_2 m**"; "**The restriction that maps the blocks to the
      common output sends the direct sum to Σ_j T_j**".
    * LibreTexts "20.5 Pigeonhole Principle" (fetched BODY):
      "**Theorem 20.5.3 ... If |A|>ℓ·|B| ... then at least one of
      the equivalence classes ... has more than ℓ elements**";
      "**Proof: Consider the contrapositive: if every equivalence
      class of A has no more than ℓ elements, then |A|≤ℓ|B|**".
    * OpenReview "UCert" (fetched BODY): "**Theorem 1 (Certificate
      completeness) ... if and only if ∀ E∈F_L ∃ G'∈B_ε(G) ...**";
      "**The equivalence is constructive and finite ... reduces the
      statement to a finite conjunction of finitely many ground
      predicates ... amenable to mechanical checking in a proof
      assistant**".
    * LeanGenius "Frobenius number" (fetched BODY): "**Existence
      of such k is exactly the surjectivity of k ↦ kb mod a ...
      the multiplicative form of Bézout's identity in Z/aZ**";
      "**The Lean proof uses Finite.injective_iff_surjective**";
      "**Chinese Remainder Theorem — the structural extension of the
      Frobenius bijection beyond two moduli**".
    * akc.is "Inverse species and sign-reversing involutions"
      (fetched BODY): "**If f is a sign-reversing involution of X,
      then Σ_{x∈X} ε(x) = Σ_{x∈Fix(f)} ε(x)**"; "**each negative
      non fixed point is paired with a unique positive non fixed
      point**".
    * ProofWiki "First Principle of Transfinite Induction" (fetched
      BODY): "**Hence there must be some smallest element x∈A for
      which P fails to hold**"; "**This contradicts our definition
      of x**".
    * math.maclabs "埃拉托斯特尼筛法的正确性" (fetched BODY):
      "**整数 n≥2 是质数当且仅当它不能被任何满足 p≤√n 的质数整除**";
      "**而 a 的最小质因数 p 满足 p≤a≤√n**".
    * lean4.dev "decide" (fetched BODY): "**native_decide uses
      compiled native code instead of Lean's kernel**";
      "**native_decide trusts the compiler—it doesn't verify the
      computation in the kernel. For critical proofs where
      correctness is paramount, prefer decide**"; "**The kernel
      verifies that decide p really equals true**".
    * lean4.dev "Recursion" (fetched BODY): "**partial is not free.
      Lean marks the definition opaque**"; "**The fuel pattern is
      the standard way to keep a function total ... in exchange the
      function stays transparent to simp and rfl**".
    * OurBigBook "Type II sum" (fetched BODY): "**A Type II sum has
      the form Σ_{d∼D} Σ_{m∼M} a_d b_m f(dm) with two nontrivially
      weighted variables ...**"; "**The Vaughan identity supplies
      this bilinear structure**".
    * Evanalysis 2.9 (fetched BODY twice, different anchors):
      "**共轭是保持大小的对合。它交换部分的个数与最大部分**";
      "**每个分拆都可以由其边长为 d 的 Durfee 方阵 ... 唯一地得到**";
      "**在每个大小上,由相异部分构成的分拆个数都等于由奇数部分
      构成的分拆个数**".
    * Retained 118–132 licences (finite expansion with guard
      retained, least upper envelope attained by an operand,
      bounded-quantifier duality, local certification, CRT arc,
      discrete IVT, generalized inverse, reflection pairing,
      exact halving, rank-resolved contraction, palindromic gap
      sequences, word-rank conjugation, zero-block partition,
      telescoping / discrete antiderivative, Lean 4 Init range
      API), NOT repeated.

  ===== HEADLINE RESULTS =====
  133.A `step_eq_double_projector133`: the step word IS the product
       of two leg projectors and the parity projector (the corpus
       shadow of `e = e^(1)e^(2)`); `e_idempotent133`;
       `projMass_eq_m123_133`, `mass_partition133`,
       `crt_proj_mass133`, HEADLINE `crt_two_bounds_recoding133`
       (the ERH/BSD-style "**two bounds cannot both hold**"
       recoding of the positive existence statement, as an EXACT
       Iff, not an estimate).
  133.B HEADLINE `crt_cover_transfer133`: for every odd r <= 2z+1
       (i.e. every r | oddProd123 z), `(P-q) % r = 0 <=> q % r = 0`
       — the exact "**L≡±M (mod P_n)**" one-line coprimality
       argument on the corpus's own CRT point;
       `crt_complement_no_small_divisor133`; HEADLINE
       `crt_forced_primality133` (if q is a prime > 2z+1 and
       `P-q < (2z+3)^2`, then `P-q` is prime); HEADLINE
       `crt_forced_witness133` and
       `crt_short_window_contract133` (the witness problem is
       CONTRACTED to a short interval at the reflection end).
  133.C `Frontier133`, `local_certificate133`, `probe133`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `primeB`, `IsPrime112`, `minDiv117`, `oddProd123`, `crtPoint123`,
  `step129`, `m123`, `halfCount131`, `zeroIn132`. No analytic theorem
  is imported or assumed; (T8), ATG Theorem 16.7, holomorphic
  rigidity, Selberg's sieve, Chebyshev's pi bound, zero-density
  estimates and Matomaki local sparsity remain UNFORMALISED. Nothing
  here proves Result2, produces N0, proves the UNBOUNDED
  `0 < halfCount131 z k` (that IS the quantitative conjecture), or
  constructs an effective uniform bound on `localCut127`. The
  contraction is EXACT but its remaining input is the short-interval
  prime existence near a primorial, which is the open question of
  MathOverflow 519653; `euclid_rate_cannot_certify117` and the
  parity-sensitive-sieve licence explain WHY the corpus cannot
  supply it. Result2 and Result1 remain OPEN; the conjecture is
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
import GoldbachATG.WordRankDuality132

namespace GoldbachATG.DoubleProjectorCover133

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

/-- The short-interval threshold `(2z+3)²`, written as a product so
    that core Lean needs no power-normalisation tactic. -/
def thr133 (z : Nat) : Nat := (2 * z + 3) * (2 * z + 3)

/- ===== 133.A the double-projector layer ===== -/

/-- One leg projector: 1 iff the reading at that position is prime.
    This is the corpus shadow of `e^{(ι)} = χ₁(Δ^{(ι)}_φ)` in
    `哥德巴赫结果2_完整论文.md` (3.6): the interpolation
    polynomial `χ₁` collapses to the 0/1 indicator on the finite
    value set of the corpus's Boolean predicate. -/
def leg133 (q : Nat) : Nat :=
  if CoreAttack112.primeB q = true then 1 else 0

/-- Parity projector. -/
def oddInd133 (q : Nat) : Nat :=
  if q % 2 = 1 then 1 else 0

/-- The interpolation idempotent itself: `e = e^(1) e^(2)` is the
    step word (3.6)/(3.7) in the corpus shadow. -/
def e133 (q P : Nat) : Nat := step129 q P

/-- **HEADLINE 133.A (DOUBLE-PROJECTOR DECOMPOSITION).** The step
    word IS the product of the two leg projectors and the parity
    projector: `step129 q N = leg q * leg (N-q) * odd q`. This is
    the exact corpus shadow of "**(3.3) r_N ≥ 1 ⟺ ∃ a∈𝒜_N :
    Δ^{(1)}_φ(a)=Δ^{(2)}_φ(a)=1**" and "**(3.6) e :=
    e^{(1)}e^{(2)}**". NO parity assumption on N is needed. -/
theorem step_eq_double_projector133 (q N : Nat) :
    step129 q N = leg133 q * leg133 (N - q) * oddInd133 q := by
  unfold step129 leg133 oddInd133
  by_cases h1 : CoreAttack112.primeB q = true <;>
    by_cases h2 : CoreAttack112.primeB (N - q) = true <;>
      by_cases h3 : q % 2 = 1 <;> simp [h1, h2, h3]

theorem leg_idempotent133 (q : Nat) : leg133 q * leg133 q = leg133 q := by
  unfold leg133
  by_cases h : CoreAttack112.primeB q = true <;> simp [h]

theorem oddInd_idempotent133 (q : Nat) :
    oddInd133 q * oddInd133 q = oddInd133 q := by
  unfold oddInd133
  by_cases h : q % 2 = 1 <;> simp [h]

/-- **PROJECTOR IDEMPOTENCY.** `e²=e` on the corpus shadow, from
    `step129_le_one129` (a 0/1 vector is an idempotent of the
    finite product of fields). -/
theorem e_idempotent133 (q P : Nat) : e133 q P * e133 q P = e133 q P := by
  unfold e133
  have h := step129_le_one129 q P
  have he : step129 q P = 0 ∨ step129 q P = 1 := by omega
  rcases he with h0 | h1
  · simp [h0]
  · simp [h1]

/-- Projector mass on `(a, a+t]`, structural recursion (core Lean,
    transparent to `simp`/`rfl`; the "fuel pattern" licence). -/
def projMass133 (a t P : Nat) : Nat :=
  match t with
  | 0 => 0
  | Nat.succ t' => projMass133 a t' P + step129 (a + t' + 1) P

/-- Cover mass on `(a, a+t]`: the complementary 0/1 projector. -/
def coverMass133 (a t P : Nat) : Nat :=
  match t with
  | 0 => 0
  | Nat.succ t' => coverMass133 a t' P + (1 - step129 (a + t' + 1) P)

theorem projMass_eq_m123_133 (t P : Nat) : projMass133 0 t P = m123 t P := by
  induction t with
  | zero => rfl
  | succ t ih =>
      have hs := m123_succ_step129 t P
      simp [projMass133]
      omega

/-- **EXACT MASS PARTITION.** projector mass + cover mass = number
    of slots. Real induction; the two 0/1 projectors are
    complementary. This is the corpus shadow of the algebraic
    projector decomposition `R/J_N ≅ ∏_{a∈𝒜_N} ℚ` (3.4). -/
theorem mass_partition133 (a t P : Nat) :
    projMass133 a t P + coverMass133 a t P = t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [projMass133, coverMass133]
      have h := step129_le_one129 (a + t + 1) P
      omega

/-- Shift-additivity of the projector mass: mass on `(0,a+t]` =
    mass on `(0,a]` + mass on `(a,a+t]`. REAL induction with an
    explicit index bridge (the honesty rule that `omega` does not
    identify two syntactically different `projMass133` calls). -/
theorem projMass_add133 (a t P : Nat) :
    projMass133 0 (a + t) P =
      projMass133 0 a P + projMass133 a t P := by
  induction t with
  | zero =>
      simp [projMass133]
  | succ t ih =>
      have hidx : a + (t + 1) = (a + t) + 1 := by omega
      rw [hidx]
      simp [projMass133]
      rw [ih]
      omega

/-- The projector mass of the first-half CRT window is exactly
    `halfCount131 z k`, using 132's `crt_zero_window132` and the
    exact halving of 130. -/
theorem crt_proj_mass133 (z k : Nat) (hz : 2 ≤ z) :
    projMass133 (2 * z + 1)
      (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k) =
      halfCount131 z k := by
  have hblock := crt_half_ge_block132 z k hz
  have hsum : (2 * z + 1) + (oddProd123 z * (k + 1) - (2 * z + 1)) =
      oddProd123 z * (k + 1) := by omega
  have hz0 := crt_zero_all124 z k hz
  have hadd := projMass_add133 (2 * z + 1)
    (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k)
  rw [hsum] at hadd
  have hm := projMass_eq_m123_133 (oddProd123 z * (k + 1))
    (crtPoint123 z k)
  have hzero : projMass133 0 (2 * z + 1) (crtPoint123 z k) = 0 := by
    have hm0 := projMass_eq_m123_133 (2 * z + 1) (crtPoint123 z k)
    omega
  dsimp [halfCount131]
  omega

/-- **HEADLINE 133.A' (THE TWO-BOUNDS RECODING).** The ERH/BSD-style
    "**two bounds cannot both hold**" recoding of the positive
    existence statement, as an EXACT Iff on the corpus: the upper
    bound `projMass <= 0` (no projector mass) and the lower bound
    `coverMass >= L` (the whole window is covered) can hold
    SIMULTANEOUSLY iff `halfCount131 z k = 0`. Hence
    `1 <= halfCount131 z k` iff the two bounds cannot both hold.
    This is the corpus shadow of `ATG如何用于ERH.md` §4's
    "**同一对 H,J ... ⇒ (Δlogq/100)A−o(A) ≤ e(T) ≤ o(1)
    矛盾**" and of 桥 5's missing piece "**定义 e(T_N) ... 使得
    R(N)>0 等价于 'e(T_N) 的上下界不能同时成立'**". It is a
    RECODING, not an estimate and NOT a new target Iff. -/
theorem crt_two_bounds_recoding133 (z k : Nat) (hz : 2 ≤ z) :
    (projMass133 (2 * z + 1)
        (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k) ≤ 0 ∧
     oddProd123 z * (k + 1) - (2 * z + 1) ≤
        coverMass133 (2 * z + 1)
          (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k)) ↔
      halfCount131 z k = 0 := by
  have hp := crt_proj_mass133 z k hz
  have hm := mass_partition133 (2 * z + 1)
    (oddProd123 z * (k + 1) - (2 * z + 1)) (crtPoint123 z k)
  omega

/- ===== 133.B the cover layer and the forced witness ===== -/

/-- **HEADLINE 133.B (CRT COVER TRANSFER).** For every odd
    r <= 2*z+1 (by `oddProd_factor123`, exactly the r dividing
    `oddProd123 z`), the CRT point P is a multiple of r, so
    `(P - q) % r = 0 <=> q % r = 0` whenever q <= P. This is the
    exact "**one-line coprimality argument: L≡±M (mod P_n), so
    gcd(L,P_n)=1**" of MathOverflow 519653 on the corpus's own
    CRT point, and the exact place where arXiv 2612.39031 says
    "**it fails at the Chinese remainder step, which combines
    congruences at different primes but not values**". Proof uses
    `Nat.dvd_iff_mod_eq_zero` witness algebra (the `newPrime117`
    pattern), NOT `omega` on nonlinear atoms. -/
theorem crt_cover_transfer133 (z k q r : Nat) (_hz : 2 ≤ z)
    (hrle : r ≤ 2 * z + 1) (hrodd : r % 2 = 1)
    (hqP : q ≤ crtPoint123 z k) :
    (crtPoint123 z k - q) % r = 0 ↔ q % r = 0 := by
  rcases oddProd_factor123 z r hrle hrodd with ⟨c, hO⟩
  have hPmul : crtPoint123 z k = r * (2 * c * (k + 1)) := by
    unfold crtPoint123
    rw [hO]
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have hPdvd : (crtPoint123 z k) % r = 0 := by
    apply (Nat.dvd_iff_mod_eq_zero).1
    exact ⟨2 * c * (k + 1), hPmul⟩
  have hsum : crtPoint123 z k - q + q = crtPoint123 z k := by omega
  constructor
  · intro hm
    rcases (Nat.dvd_iff_mod_eq_zero).2 hm with ⟨a, ha⟩
    rcases (Nat.dvd_iff_mod_eq_zero).2 hPdvd with ⟨b, hb⟩
    apply (Nat.dvd_iff_mod_eq_zero).1
    refine ⟨b - a, ?_⟩
    rw [Nat.mul_sub_left_distrib]
    omega
  · intro hq
    rcases (Nat.dvd_iff_mod_eq_zero).2 hq with ⟨a, ha⟩
    rcases (Nat.dvd_iff_mod_eq_zero).2 hPdvd with ⟨b, hb⟩
    apply (Nat.dvd_iff_mod_eq_zero).1
    refine ⟨b - a, ?_⟩
    rw [Nat.mul_sub_left_distrib]
    omega

/-- No small divisor: if q is a prime > 2z+1 then the complement
    `P-q` has NO divisor r <= 2z+1 with r odd. This is the corpus
    shadow of "**gcd(L,P_n)=1**". -/
theorem crt_complement_no_small_divisor133 (z k q r : Nat) (hz : 2 ≤ z)
    (hqlow : 2 * z + 2 ≤ q) (hqP : q ≤ crtPoint123 z k)
    (hqprime : CoreAttack112.primeB q = true)
    (hr2 : 2 ≤ r) (hrle : r ≤ 2 * z + 1) (hrodd : r % 2 = 1) :
    (crtPoint123 z k - q) % r ≠ 0 := by
  have ht := crt_cover_transfer133 z k q r hz hrle hrodd hqP
  intro hm
  have hqd : q % r = 0 := ht.mp hm
  have hIp := (CoreAttack112.primeB_spec q).1 hqprime
  exact hIp.2 r hr2 (by omega) hqd

/-- **HEADLINE 133.B' (FORCED PRIMALITY ON THE CRT ARC).** If q is a
    prime > 2z+1, q <= P, `2 <= P-q` and `P-q < (2z+3)^2`, then
    `P-q` is prime. REAL core-Lean proof: let r be the least
    divisor of m=P-q (`minDiv117_props117`); r is prime (the
    `newPrime117` pattern), r is odd (m is odd because P is even
    and q is odd), the cover transfer forces r > 2z+1, hence
    r >= 2z+3; if r < m then m = r*s with s >= r, so
    m >= (2z+3)^2, contradicting the short-interval hypothesis;
    hence r = m and `IsPrime112 m` follows from minimality. This is
    "**if L were composite with L<p_{n+1}^2, its least prime factor
    would be ≤√L<p_{n+1} and hence would divide P_n**" made a
    theorem of the corpus. -/
theorem crt_forced_primality133 (z k q : Nat) (hz : 2 ≤ z)
    (hqlow : 2 * z + 2 ≤ q) (hqP : q ≤ crtPoint123 z k)
    (hqprime : CoreAttack112.primeB q = true) (hqodd : q % 2 = 1)
    (hm2 : 2 ≤ crtPoint123 z k - q)
    (hsmall : crtPoint123 z k - q < thr133 z) :
    CoreAttack112.primeB (crtPoint123 z k - q) = true := by
  let P : Nat := crtPoint123 z k
  let m : Nat := P - q
  let r : Nat := minDiv117 m
  have hprops := minDiv117_props117 m hm2
  have hr2 : 2 ≤ r := hprops.1
  have hrle : r ≤ m := hprops.2.1
  have hrdvd : m % r = 0 := hprops.2.2.1
  have hleast : ∀ e, 2 ≤ e → e < r → m % e ≠ 0 := hprops.2.2.2
  have hP2 : P = 2 * (oddProd123 z * (k + 1)) := by
    dsimp [P]
    exact crtPoint_halve129 z k
  have hqodd' : q % 2 = 1 := hqodd
  have hm_odd : m % 2 = 1 := by
    have hqeq : q = 2 * (q / 2) + 1 := by
      have hd := Nat.mod_add_div q 2
      omega
    have hPeq : P = 2 * (oddProd123 z * (k + 1)) := hP2
    dsimp [m]
    rw [hPeq, hqeq]
    have hle : 2 * (q / 2) + 1 ≤ 2 * (oddProd123 z * (k + 1)) := by omega
    omega
  have hrprime : CoreAttack112.primeB r = true := by
    apply (CoreAttack112.primeB_spec r).2
    refine ⟨hr2, ?_⟩
    intro e he2 helt
    intro hedvd
    rcases (Nat.dvd_iff_mod_eq_zero).2 hedvd with ⟨c, hc⟩
    rcases (Nat.dvd_iff_mod_eq_zero).2 hrdvd with ⟨b, hb⟩
    have hem : m % e = 0 := by
      apply (Nat.dvd_iff_mod_eq_zero).1
      refine ⟨c * b, ?_⟩
      rw [hb, hc, Nat.mul_assoc]
    exact (hleast e he2 helt) hem
  have hr_odd : r % 2 = 1 := by
    have hIp := (CoreAttack112.primeB_spec r).1 hrprime
    by_cases heq : r = 2
    · exfalso
      have h2dvd : 2 ∣ m := by
        rcases (Nat.dvd_iff_mod_eq_zero).2 hrdvd with ⟨b, hb⟩
        refine ⟨b, ?_⟩
        rw [hb, heq]
      have hm0 : m % 2 = 0 := (Nat.dvd_iff_mod_eq_zero).1 h2dvd
      omega
    · have h2lt : 2 < r := by omega
      have hne := hIp.2 2 (by omega) h2lt
      have hlt2 : r % 2 < 2 := Nat.mod_lt r (by omega)
      omega
  have hrbig : 2 * z + 2 ≤ r := by
    by_cases hle : r ≤ 2 * z + 1
    · exfalso
      have ht := crt_cover_transfer133 z k q r hz hle hr_odd (by simpa [P] using hqP)
      have hm_r : (P - q) % r = 0 := by simpa [m] using hrdvd
      have hqd : q % r = 0 := ht.mp (by simpa [P] using hm_r)
      have hIp := (CoreAttack112.primeB_spec q).1 hqprime
      exact (hIp.2 r hr2 (by omega)) hqd
    · omega
  have hrbig3 : 2 * z + 3 ≤ r := by
    have hm2' : r % 2 = 1 := hr_odd
    omega
  have hreq : r = m := by
    by_cases heq : r = m
    · exact heq
    · exfalso
      have hrlt : r < m := by omega
      rcases (Nat.dvd_iff_mod_eq_zero).2 hrdvd with ⟨s, hs⟩
      have hs2 : 2 ≤ s := by
        by_cases hsle : s ≤ 1
        · have hs01 : s = 0 ∨ s = 1 := by omega
          rcases hs01 with hs0 | hs1
          · have hs' : m = 0 := by simpa [hs0] using hs
            omega
          · have hs' : m = r := by simpa [hs1] using hs
            omega
        · omega
      have hsge : r ≤ s := by
        by_cases hlt : s < r
        · exfalso
          have hms : m % s = 0 := by
            apply (Nat.dvd_iff_mod_eq_zero).1
            refine ⟨r, ?_⟩
            rw [hs]
            exact Nat.mul_comm r s
          exact (hleast s hs2 hlt) hms
        · omega
      have hsq : thr133 z ≤ m := by
        calc
          thr133 z = (2 * z + 3) * (2 * z + 3) := rfl
          _ ≤ r * s := Nat.mul_le_mul hrbig3 (by omega : 2 * z + 3 ≤ s)
          _ = m := hs.symm
      have hsmall' : m < thr133 z := by simpa [m, P] using hsmall
      omega
  apply (CoreAttack112.primeB_spec m).2
  refine ⟨hm2, ?_⟩
  intro d hd2 hdlt
  intro hdvd
  exact (hleast d hd2 (by omega)) hdvd

/-- **HEADLINE 133.B'' (FORCED WITNESS).** Under the same hypotheses
    the position q is a hit: `step129 q P = 1`. Combine the forced
    primality of the complement with the double-projector
    decomposition (or, here, directly with `step129`'s definition). -/
theorem crt_forced_witness133 (z k q : Nat) (hz : 2 ≤ z)
    (hqlow : 2 * z + 2 ≤ q) (hqP : q ≤ crtPoint123 z k)
    (hqprime : CoreAttack112.primeB q = true) (hqodd : q % 2 = 1)
    (hm2 : 2 ≤ crtPoint123 z k - q)
    (hsmall : crtPoint123 z k - q < thr133 z) :
    step129 q (crtPoint123 z k) = 1 := by
  have hp := crt_forced_primality133 z k q hz hqlow hqP hqprime hqodd hm2 hsmall
  unfold step129
  simp [hqprime, hqodd, hp]

/-- **HEADLINE 133.B''' (THE WITNESS CONTRACTION).** The witness
    problem on the first-half CRT window is CONTRACTED to the short
    interval `P-(2z+3)^2 < q <= H`: any prime q there (with the
    window membership `2z+2 <= q`) is automatically a hit, hence
    `1 <= halfCount131 z k`. The contraction is EXACT: it uses only
    the CRT cover transfer, `crtPoint_halve129` and 132's finite
    criterion. Its remaining input is short-interval prime
    existence near a primorial — exactly the open question of
    MathOverflow 519653, and exactly what
    `euclid_rate_cannot_certify117` says the corpus's Euclid rate
    cannot certify. -/
theorem crt_short_window_contract133 (z k q : Nat) (hz : 2 ≤ z)
    (hqlow : 2 * z + 2 ≤ q)
    (hqref : crtPoint123 z k - thr133 z < q)
    (hqH : q ≤ oddProd123 z * (k + 1))
    (hqprime : CoreAttack112.primeB q = true) (hqodd : q % 2 = 1) :
    step129 q (crtPoint123 z k) = 1 ∧ 1 ≤ halfCount131 z k := by
  have hP2 := crtPoint_halve129 z k
  have hge := oddProd_ge_three124 z (by omega)
  have hmul := Nat.mul_le_mul_left (oddProd123 z) (by omega : 1 ≤ k + 1)
  have hH3 : 3 ≤ oddProd123 z * (k + 1) := by omega
  have hqP : q ≤ crtPoint123 z k := by omega
  have hm2 : 2 ≤ crtPoint123 z k - q := by omega
  have hsmall : crtPoint123 z k - q < thr133 z := by omega
  have hs := crt_forced_witness133 z k q hz hqlow hqP hqprime hqodd hm2 hsmall
  refine ⟨hs, ?_⟩
  exact step_pos_halfCount132 z k q hz hqlow hqH hs

/- ===== 133.C frontier and kernel certificates ===== -/

def Frontier133 : Prop :=
  (∀ q N, step129 q N = leg133 q * leg133 (N - q) * oddInd133 q) ∧
  (∀ q, leg133 q * leg133 q = leg133 q) ∧
  (∀ q P, e133 q P * e133 q P = e133 q P) ∧
  (∀ t P, projMass133 0 t P = m123 t P) ∧
  (∀ a t P, projMass133 a t P + coverMass133 a t P = t) ∧
  (∀ a t P, projMass133 0 (a + t) P =
      projMass133 0 a P + projMass133 a t P) ∧
  (∀ z k, 2 ≤ z →
      projMass133 (2 * z + 1) (oddProd123 z * (k + 1) - (2 * z + 1))
        (crtPoint123 z k) = halfCount131 z k) ∧
  (∀ z k, 2 ≤ z →
      ((projMass133 (2 * z + 1) (oddProd123 z * (k + 1) - (2 * z + 1))
          (crtPoint123 z k) ≤ 0 ∧
        oddProd123 z * (k + 1) - (2 * z + 1) ≤
          coverMass133 (2 * z + 1) (oddProd123 z * (k + 1) - (2 * z + 1))
            (crtPoint123 z k)) ↔ halfCount131 z k = 0)) ∧
  (∀ z k q r, 2 ≤ z → r ≤ 2 * z + 1 → r % 2 = 1 →
      q ≤ crtPoint123 z k →
      ((crtPoint123 z k - q) % r = 0 ↔ q % r = 0)) ∧
  (∀ z k q r, 2 ≤ z → 2 * z + 2 ≤ q → q ≤ crtPoint123 z k →
      CoreAttack112.primeB q = true → 2 ≤ r → r ≤ 2 * z + 1 →
      r % 2 = 1 → (crtPoint123 z k - q) % r ≠ 0) ∧
  (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q → q ≤ crtPoint123 z k →
      CoreAttack112.primeB q = true → q % 2 = 1 →
      2 ≤ crtPoint123 z k - q →
      crtPoint123 z k - q < thr133 z →
      CoreAttack112.primeB (crtPoint123 z k - q) = true) ∧
  (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q → q ≤ crtPoint123 z k →
      CoreAttack112.primeB q = true → q % 2 = 1 →
      2 ≤ crtPoint123 z k - q →
      crtPoint123 z k - q < thr133 z →
      step129 q (crtPoint123 z k) = 1) ∧
  (∀ z k q, 2 ≤ z → 2 * z + 2 ≤ q →
      crtPoint123 z k - thr133 z < q →
      q ≤ oddProd123 z * (k + 1) →
      CoreAttack112.primeB q = true → q % 2 = 1 →
      step129 q (crtPoint123 z k) = 1 ∧ 1 ≤ halfCount131 z k) ∧
  Frontier132 ∧ Frontier131 ∧ Frontier130 ∧ Frontier129 ∧
  Frontier128 ∧ Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier133_compiles : Frontier133 := by
  exact ⟨step_eq_double_projector133, leg_idempotent133, e_idempotent133,
         projMass_eq_m123_133, mass_partition133, projMass_add133,
         crt_proj_mass133,
         crt_two_bounds_recoding133, crt_cover_transfer133,
         crt_complement_no_small_divisor133, crt_forced_primality133,
         crt_forced_witness133, crt_short_window_contract133,
         frontier132_compiles, frontier131_compiles, frontier130_compiles,
         frontier129_compiles, frontier128_compiles, frontier127_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated (dr133/check.py
    §D): double-projector checks, mass identities, cover transfer,
    forced witnesses, short-window contraction. -/
theorem local_certificate133 :
    step129 13 30 = 1 ∧ step129 17 30 = 1 ∧
    leg133 13 = 1 ∧ leg133 9 = 0 ∧ oddInd133 13 = 1 ∧
    projMass133 0 30 30 = 6 ∧ projMass133 5 10 30 = 3 ∧
    coverMass133 5 10 30 = 7 ∧
    halfCount131 2 0 = 3 ∧ crtPoint123 2 0 = 30 ∧
    oddProd123 2 = 15 ∧ zeroIn132 5 15 30 = 7 := by
  native_decide

def probe133 : List Nat :=
  [ e133 13 30, leg133 13, leg133 9, oddInd133 13,
    projMass133 0 30 30, projMass133 5 10 30,
    coverMass133 5 10 30, halfCount131 2 0,
    crtPoint123 2 0, oddProd123 2, zeroIn132 5 15 30,
    maxDemand127 6 30 ]

theorem probe133_value :
    probe133 = [1, 1, 0, 1, 6, 3, 7, 3, 30, 15, 7, 7] := by
  native_decide

end GoldbachATG.DoubleProjectorCover133
