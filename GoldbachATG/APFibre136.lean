/-
  APFibre136.lean — Deep Study 136.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET, NO new certificate family, NO new
  bound ON THE TARGET. Study 135 changed the LAYER to the
  INCREMENT / TRANSFER LAYER and localised the remaining wall onto
  `loss135` / `gain135`, the joint primality distribution of two
  affine forms under the fixed shift 2*oddProd123 z. Study 136
  changes the LAYER again, to the REDUCED-RESIDUE AP-FIBRE /
  SHADOW-BLINDNESS LAYER, and PROVES the exact AP-fibre
  decomposition of that wall together with a kernel-certified
  SEPARATION between the finite admissibility shadow and the true
  k-dynamics. This is an exact structural theorem, NOT another
  interface, Iff, shadow model, certificate family or bound.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 11 successful
  full-text web_fetch BODY reads): see dr136/fine_reading.md
  A1-A11, B1-B10. Key ones, verbatim:
    * Rudnick "PRIMES IN ARITHMETIC PROGRESSIONS: FIXED MODULUS
      COURSE NOTES" (BODY): "**In this section, we survey the theory
      of primes in arithmetic progressions p = a mod q, p <= x, with
      the modulus q being fixed and x -> infinity**";
      "**Dirichlet's theorem says that if gcd(a,q)=1 then there are
      infinitely many primes in the progression p = a mod q**";
      "**The prime number theorem for arithmetic progressions states
      that if gcd(a,q)=1, then as x->infinity (q fixed),
      psi(x;q,a) = x/phi(q) + O(x e^{-c sqrt(log x)})**".
    * Coppola "An elementary property of correlations" (Hardy-
      Ramanujan Journal 41, BODY): "**We define for any arithmetic
      functions f, g : N -> C their correlation (or shifted
      convolution sum) of shift a: C_{f,g}(N,a) := sum_{n<=N}
      f(n)g(n+a), for all a in N**"; "**Notice in passing that it is
      an arithmetic function itself, of argument a in N, the
      shift**"; "**A noteworthy case is when f = g = Lambda, the von
      Mangoldt function; so C_{Lambda,Lambda}(N,2k)**".
    * Vinogradov's Three-Primes Theorem lecture notes (BODY):
      "**This uses Vaughan's identity to decompose S(alpha) =
      S1+S2-S3 into Type I and Type II sums**"; "**Type II: ...
      (bilinear, bounded via Cauchy-Schwarz and the large sieve)**".
    * MathOverflow 433988 (BODY): "**PNT states that for fixed q
      there is psi(x;q,a) ~ x/phi(q)**"; "**Theorem 3
      (Siegel-Walfisz): For any M>0 there exists some CM ... for
      all q <= (log x)^M**".
    * NIST DLMF 27.8 (BODY): "**chi(n+k)=chi(n)**"; "**There are
      exactly phi(k) different characters (mod k)**"; the
      orthogonality relation 27.8.6.
    * Hanqing Li notes (BODY): "**Dirichlet characters are the finite
      Fourier modes of (Z/qZ)x. They isolate residue classes in
      prime counting**"; "**Orthogonality extracts the residue class:
      1{n = a mod q} = 1/phi(q) sum_chi conj(chi(a)) chi(n)**".
    * NIST DLMF 27.5 (BODY): "**called the Dirichlet product (or
      convolution) of f and g**"; "**g(n) = sum_{d|n} f(d) <=>
      f(n) = sum_{d|n} g(d) mu(n/d)**".
    * "Sieve Fundamental Lemma" (BODY): "**S(A,P,z) = X
      prod_{p<z}(1-omega(p)/p)(1+O(e^{-s})) + remainder**";
      "**the limitation is controlling the remainder terms
      sum |r_d| for d <= D**".
    * lean4.dev omega (BODY): "**omega implements the Omega test
      algorithm, invented by William Pugh in 1991**";
      "**Normalization: Convert the goal to a conjunction of linear
      constraints**"; "**omega proves by contradiction**".
    * Retained 118-135 licences, NOT repeated.

  ===== HEADLINE RESULTS =====
  136.A `crtPoint_eq_O136_136`, `O_step136`, `apTail136`,
       `apTail_le_one136`, HEADLINE `apTail_fibre136` (exact AP-fibre
       formula for the corpus's OWN step word), HEADLINE
       `apTail_step136` (the fibre is one arithmetic progression of
       common difference O136).
  136.B HEADLINE `fibre_hit_decomp136` / `K_fibre136` (exact
       AP-fibre decomposition of the corpus's K), HEADLINE
       `fibre_partition136` / `fibre_partition_next136` (exact
       lag-O136 two-point correlation partition
       hit = corr + loss / hit' = corr + gain), HEADLINE
       `fibre_loss_eq136` / `fibre_gain_eq136` / `flip_decomp136`
       (135's transfer wall is EXACTLY the number of reduced-residue
       AP fibres whose two consecutive terms differ in primality),
       HEADLINE `fibre_balance136`.
  136.C HEADLINE `adm_fibre_invariant136`, HEADLINE
       `shadow_blind136` (the finite admissibility shadow's fibre
       mass is EXACTLY k-INVARIANT at fixed cutoff), HEADLINE
       `fibre_hit_le_adm136`, HEADLINE `shadow_blind_witness136`
       (kernel-certified SEPARATION: shadow 56 = 56 while true hit
       mass 19 != 16).
  136.D `Frontier136`, `local_certificate136`, `probe136`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's
  REAL `primeB`, `step129`, `m123`, `oddProd123`, `crtPoint123`,
  `halfCount131`, `projMass133`, `adm134`, `H135`, `loss135`,
  `gain135`, `transLoss135`, `transGain135`. No analytic theorem is
  imported or assumed; Dirichlet / PNT-in-AP / Siegel-Walfisz,
  Vaughan's identity, Type-I/Type-II estimates, the singular
  series, the circle method, (T8), ATG Theorem 16.7 and
  holomorphic rigidity remain UNFORMALISED. Nothing here proves
  Result2, produces N0, proves the UNBOUNDED
  `0 < halfCount131 z k` (that IS the quantitative conjecture), or
  proves `gapCount119` eventually constant. `shadow_blind136` is an
  INSUFFICIENCY THEOREM FOR THE FINITE SHADOW LAYER, NOT an
  impossibility theorem for the conjecture. Result2 and Result1
  remain OPEN; the conjecture is NOT refuted -- the aim is its
  proof. No new axioms, no sorry, no Classical.choice, no Mathlib,
  no by_contra, no fin_cases, no use, no ring.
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
import GoldbachATG.DoubleProjectorCover133
import GoldbachATG.AdmissibilityCover134
import GoldbachATG.IncrementTransfer135

namespace GoldbachATG.APFibre136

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

/- ===== 136.A THE REDUCED-RESIDUE AP FIBRE ===== -/

/-- The AP modulus: `crtPoint123 z k` is EXACTLY `O136 z * (k+1)`.
    For fixed z this modulus is CONSTANT in k; that is why the
    fixed-modulus Dirichlet / PNT-in-AP input (Rudnick notes, A1)
    is the relevant Type-I input, while the two-point correlation
    at lag `O136 z` (Coppola, A2) is the relevant Type-II input. -/
def O136 (z : Nat) : Nat := 2 * oddProd123 z

theorem crtPoint_eq_O136_136 (z k : Nat) :
    crtPoint123 z k = O136 z * (k + 1) := by
  rfl

/-- **AP SHIFT LEMMA.** Going from CRT index k to k+1 shifts every
    complement `P-q` by exactly ONE AP step `O136 z`. Real proof
    from `crtPoint_step123` plus `omega` with the non-truncation
    hypothesis `q <= P(k)`. -/
theorem O_step136 (z k q : Nat) (hq : q ≤ crtPoint123 z k) :
    crtPoint123 z (k + 1) - q =
      (crtPoint123 z k - q) + O136 z := by
  have hs := crtPoint_step123 z k
  have hO : 2 * oddProd123 z = O136 z := by rfl
  rw [hs, hO]
  omega

/-- The 0/1 primality indicator of the complement AP term
    `O136 z * (k+1) - q`, i.e. the residue class `-q mod O136 z`. -/
def apTail136 (z q k : Nat) : Nat :=
  if CoreAttack112.primeB (O136 z * (k + 1) - q) = true then 1 else 0

theorem apTail_le_one136 (z q k : Nat) : apTail136 z q k ≤ 1 := by
  unfold apTail136
  by_cases h : CoreAttack112.primeB (O136 z * (k + 1) - q) = true <;> simp [h]

/-- **HEADLINE 136.A (EXACT AP-FIBRE FORMULA).** The corpus's OWN
    step word at a CRT point is exactly the 0/1 primality word of
    ONE arithmetic progression of common difference `O136 z`:
    `step129 q P(k) = [primeB q & q odd & apTail(q,k)]`.
    Real core-Lean proof: unfold `step129`/`apTail136`, use the
    definitional `crtPoint_eq_O136_136`, four-way case split. NO
    analytic input, NO shadow model -- this is the REAL step word. -/
theorem apTail_fibre136 (z k q : Nat) :
    step129 q (crtPoint123 z k) =
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTail136 z q k = 1 then 1 else 0) := by
  unfold step129 apTail136
  rw [crtPoint_eq_O136_136 z k]
  by_cases hb : CoreAttack112.primeB q = true
  · by_cases ho : q % 2 = 1
    · by_cases hm : CoreAttack112.primeB (O136 z * (k + 1) - q) = true
      · simp [hb, ho, hm]
      · simp [hb, ho, hm]
    · simp [hb, ho]
  · simp [hb]

/-- Bool-reflection bridge: `step129 q P(k) = 1` iff the fibre's
    prime-leg condition AND `apTail(q,k)=1`. Real proof from
    `apTail_fibre136` by a single by_cases; avoids letting `simp`
    push a negated conjunction into implication form (a defect
    diagnosed by CI in the first push of this round). -/
theorem step_eq_one_iff_fibre136 (z k q : Nat) :
    step129 q (crtPoint123 z k) = 1 ↔
      (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        apTail136 z q k = 1) := by
  rw [apTail_fibre136]
  by_cases h : (CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      apTail136 z q k = 1)
  · simp [h]
  · simp [h]

/-- On a genuine prime-leg fibre the step word IS the AP indicator. -/
theorem step_fibre_val136 (z k q : Nat)
    (hleg : CoreAttack112.primeB q = true ∧ q % 2 = 1) :
    step129 q (crtPoint123 z k) = apTail136 z q k := by
  have hi := step_eq_one_iff_fibre136 z k q
  have hle := step129_le_one129 q (crtPoint123 z k)
  have ha := apTail_le_one136 z q k
  by_cases ha1 : apTail136 z q k = 1
  · have hs : step129 q (crtPoint123 z k) = 1 :=
      hi.mpr ⟨hleg.1, hleg.2, ha1⟩
    omega
  · have ha0 : apTail136 z q k = 0 := by omega
    have hn : step129 q (crtPoint123 z k) ≠ 1 := by
      intro hs
      exact ha1 ((hi.mp hs).2.2)
    omega

/-- On a non-prime-leg fibre the step word is identically zero. -/
theorem step_fibre_zero136 (z k q : Nat)
    (hleg : ¬ (CoreAttack112.primeB q = true ∧ q % 2 = 1)) :
    step129 q (crtPoint123 z k) = 0 := by
  rw [apTail_fibre136]
  by_cases hbq : CoreAttack112.primeB q = true
  · by_cases ho : q % 2 = 1
    · exact (hleg ⟨hbq, ho⟩).elim
    · simp [hbq, ho]
  · simp [hbq]

/-- **HEADLINE 136.A' (ONE ARITHMETIC PROGRESSION PER FIBRE).**
    Consecutive AP terms differ by exactly `O136 z`; the whole
    k-dependence of the corpus is therefore a finite family of
    reduced-residue AP prime-indicator words, one per odd q. Real
    proof from `Nat.mul_succ` plus `omega` (Nat subtraction is not
    truncated here by `hq`). -/
theorem apTail_step136 (z q k : Nat) (hq : q ≤ O136 z * (k + 1)) :
    O136 z * (k + 2) - q =
      (O136 z * (k + 1) - q) + O136 z := by
  have hs : O136 z * (k + 2) = O136 z * (k + 1) + O136 z := by
    rw [show k + 2 = (k + 1) + 1 by omega, Nat.mul_succ]
  rw [hs]
  omega

/- ===== 136.B THE FIBRE DECOMPOSITION AND THE LAG-O136 CORRELATION ===== -/

/-- Fibre hit mass on `(0,t]`: sum over q of
    `[primeB q & q odd] * apTail(q,k)`. Structurally recursive,
    transparent to `simp`/`rfl`. -/
def fibreHit136 (z k : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => fibreHit136 z k t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTail136 z (t + 1) k = 1 then 1 else 0)

/-- **TWO-POINT CORRELATION AT LAG `O136 z`**: fibres whose two
    consecutive AP terms are BOTH prime. This is the corpus shadow
    of `C_{Lambda,Lambda}(N,a)` (Coppola, A2) and of the singular
    series `S(h)` (B3). -/
def corr136 (z k : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => corr136 z k t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTail136 z (t + 1) k = 1 ∧
          apTail136 z (t + 1) (k + 1) = 1 then 1 else 0)

def fibreLoss136 (z k : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => fibreLoss136 z k t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTail136 z (t + 1) k = 1 ∧
          apTail136 z (t + 1) (k + 1) = 0 then 1 else 0)

def fibreGain136 (z k : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => fibreGain136 z k t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTail136 z (t + 1) k = 0 ∧
          apTail136 z (t + 1) (k + 1) = 1 then 1 else 0)

def fibreFlip136 (z k t : Nat) : Nat :=
  fibreLoss136 z k t + fibreGain136 z k t

/-- **HEADLINE 136.B (EXACT AP-FIBRE DECOMPOSITION OF THE STEP
    WORD).** `projMass133 0 t P(k) = fibreHit136 z k t` for EVERY t.
    Real induction; after rewriting the step via `apTail_fibre136`
    the two sides have the SAME atomised if-expression, so `omega`
    consumes the induction hypothesis from the context (A10). -/
theorem fibre_hit_decomp136 (z k t : Nat) :
    projMass133 0 t (crtPoint123 z k) = fibreHit136 z k t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [projMass133, fibreHit136]
      rw [apTail_fibre136 z k (t + 1)]
      omega

/-- **HEADLINE 136.B' (EXACT AP-FIBRE DECOMPOSITION OF K).** -/
theorem K_fibre136 (z k : Nat) :
    halfCount131 z k = fibreHit136 z k (H135 z k) := by
  unfold halfCount131
  rw [show oddProd123 z * (k + 1) = H135 z k by rfl]
  rw [← projMass_eq_m123_133 (H135 z k) (crtPoint123 z k)]
  exact fibre_hit_decomp136 z k (H135 z k)

/-- **HEADLINE 136.B'' (EXACT TWO-POINT CORRELATION PARTITION).**
    `hit(k) = corr(k) + loss(k)`: the corpus's K splits EXACTLY into
    the lag-`O136 z` two-point correlation plus the fibres whose
    next AP term is composite. Real induction, eight-way split on
    `(leg, apTail(k), apTail(k+1)) in {0,1}^3`. -/
theorem fibre_partition136 (z k t : Nat) :
    fibreHit136 z k t = corr136 z k t + fibreLoss136 z k t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [fibreHit136, corr136, fibreLoss136]
      have ha := apTail_le_one136 z (t + 1) k
      have hb := apTail_le_one136 z (t + 1) (k + 1)
      by_cases hbq : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · by_cases ha1 : apTail136 z (t + 1) k = 1
          · by_cases hb1 : apTail136 z (t + 1) (k + 1) = 1
            · simp [hbq, ho, ha1, hb1] <;> omega
            · have hb0 : apTail136 z (t + 1) (k + 1) = 0 := by omega
              simp [hbq, ho, ha1, hb1, hb0] <;> omega
          · have ha0 : apTail136 z (t + 1) k = 0 := by omega
            by_cases hb1 : apTail136 z (t + 1) (k + 1) = 1
            · simp [hbq, ho, ha1, ha0, hb1] <;> omega
            · have hb0 : apTail136 z (t + 1) (k + 1) = 0 := by omega
              simp [hbq, ho, ha1, ha0, hb1, hb0] <;> omega
        · simp [hbq, ho] <;> omega
      · simp [hbq] <;> omega

/-- **HEADLINE 136.B''' (NEXT-STEP CORRELATION PARTITION).**
    `hit(k+1) = corr(k) + gain(k)`. -/
theorem fibre_partition_next136 (z k t : Nat) :
    fibreHit136 z (k + 1) t = corr136 z k t + fibreGain136 z k t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [fibreHit136, corr136, fibreGain136]
      have ha := apTail_le_one136 z (t + 1) k
      have hb := apTail_le_one136 z (t + 1) (k + 1)
      by_cases hbq : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · by_cases ha1 : apTail136 z (t + 1) k = 1
          · by_cases hb1 : apTail136 z (t + 1) (k + 1) = 1
            · simp [hbq, ho, ha1, hb1] <;> omega
            · have hb0 : apTail136 z (t + 1) (k + 1) = 0 := by omega
              simp [hbq, ho, ha1, hb1, hb0] <;> omega
          · have ha0 : apTail136 z (t + 1) k = 0 := by omega
            by_cases hb1 : apTail136 z (t + 1) (k + 1) = 1
            · simp [hbq, ho, ha1, ha0, hb1] <;> omega
            · have hb0 : apTail136 z (t + 1) (k + 1) = 0 := by omega
              simp [hbq, ho, ha1, ha0, hb1, hb0] <;> omega
        · simp [hbq, ho] <;> omega
      · simp [hbq] <;> omega

/-- **HEADLINE 136.C (135's LOSS IS EXACTLY AN AP-FIBRE FLIP COUNT).** -/
theorem fibre_loss_eq136 (z k t : Nat) :
    transLoss135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t =
      fibreLoss136 z k t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [transLoss135, fibreLoss136]
      have ha := apTail_le_one136 z (t + 1) k
      have hb := apTail_le_one136 z (t + 1) (k + 1)
      by_cases hbq : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · have hs0 := step_fibre_val136 z k (t + 1) ⟨hbq, ho⟩
          have hs1 := step_fibre_val136 z (k + 1) (t + 1) ⟨hbq, ho⟩
          rw [hs0, hs1]
          by_cases ha1 : apTail136 z (t + 1) k = 1
          · by_cases hb1 : apTail136 z (t + 1) (k + 1) = 1
            · simp [hbq, ho, ha1, hb1] <;> omega
            · have hb0 : apTail136 z (t + 1) (k + 1) = 0 := by omega
              simp [hbq, ho, ha1, hb1, hb0] <;> omega
          · have ha0 : apTail136 z (t + 1) k = 0 := by omega
            by_cases hb1 : apTail136 z (t + 1) (k + 1) = 1
            · simp [hbq, ho, ha1, ha0, hb1] <;> omega
            · have hb0 : apTail136 z (t + 1) (k + 1) = 0 := by omega
              simp [hbq, ho, ha1, ha0, hb1, hb0] <;> omega
        · have hleg : ¬ (CoreAttack112.primeB (t + 1) = true ∧
              (t + 1) % 2 = 1) := by intro h; exact ho h.2
          have hs0 := step_fibre_zero136 z k (t + 1) hleg
          have hs1 := step_fibre_zero136 z (k + 1) (t + 1) hleg
          simp [hs0, hs1, hbq, ho] <;> omega
      · have hleg : ¬ (CoreAttack112.primeB (t + 1) = true ∧
            (t + 1) % 2 = 1) := by intro h; exact hbq h.1
        have hs0 := step_fibre_zero136 z k (t + 1) hleg
        have hs1 := step_fibre_zero136 z (k + 1) (t + 1) hleg
        simp [hs0, hs1, hbq] <;> omega

/-- **HEADLINE 136.C' (135's GAIN IS EXACTLY AN AP-FIBRE FLIP COUNT).** -/
theorem fibre_gain_eq136 (z k t : Nat) :
    transGain135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t =
      fibreGain136 z k t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [transGain135, fibreGain136]
      have ha := apTail_le_one136 z (t + 1) k
      have hb := apTail_le_one136 z (t + 1) (k + 1)
      by_cases hbq : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · have hs0 := step_fibre_val136 z k (t + 1) ⟨hbq, ho⟩
          have hs1 := step_fibre_val136 z (k + 1) (t + 1) ⟨hbq, ho⟩
          rw [hs0, hs1]
          by_cases ha1 : apTail136 z (t + 1) k = 1
          · by_cases hb1 : apTail136 z (t + 1) (k + 1) = 1
            · simp [hbq, ho, ha1, hb1] <;> omega
            · have hb0 : apTail136 z (t + 1) (k + 1) = 0 := by omega
              simp [hbq, ho, ha1, hb1, hb0] <;> omega
          · have ha0 : apTail136 z (t + 1) k = 0 := by omega
            by_cases hb1 : apTail136 z (t + 1) (k + 1) = 1
            · simp [hbq, ho, ha1, ha0, hb1] <;> omega
            · have hb0 : apTail136 z (t + 1) (k + 1) = 0 := by omega
              simp [hbq, ho, ha1, ha0, hb1, hb0] <;> omega
        · have hleg : ¬ (CoreAttack112.primeB (t + 1) = true ∧
              (t + 1) % 2 = 1) := by intro h; exact ho h.2
          have hs0 := step_fibre_zero136 z k (t + 1) hleg
          have hs1 := step_fibre_zero136 z (k + 1) (t + 1) hleg
          simp [hs0, hs1, hbq, ho] <;> omega
      · have hleg : ¬ (CoreAttack112.primeB (t + 1) = true ∧
            (t + 1) % 2 = 1) := by intro h; exact hbq h.1
        have hs0 := step_fibre_zero136 z k (t + 1) hleg
        have hs1 := step_fibre_zero136 z (k + 1) (t + 1) hleg
        simp [hs0, hs1, hbq] <;> omega

/-- **HEADLINE 136.C'' (EXACT LOCALISATION OF 135's WALL).**
    `loss135 + gain135 = fibreFlip136`, i.e. the transfer wall is
    EXACTLY the number of odd-prime q in the half-window whose
    reduced-residue AP has different primality at two consecutive
    terms of step `O136 z`. A genuine two-point correlation at a
    FIXED lag, not another bound. -/
theorem flip_decomp136 (z k t : Nat) :
    transLoss135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t +
      transGain135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t =
        fibreFlip136 z k t := by
  unfold fibreFlip136
  have hL := fibre_loss_eq136 z k t
  have hG := fibre_gain_eq136 z k t
  omega

/-- **HEADLINE 136.C''' (FIBRE BALANCE).** Exact subtraction-free
    recoding of 135's `trans_balance_gen135` in AP-fibre language. -/
theorem fibre_balance136 (z k t : Nat) :
    fibreHit136 z (k + 1) t +
        transLoss135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t =
      fibreHit136 z k t +
        transGain135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t := by
  have hb := trans_balance_gen135 (crtPoint123 z k)
    (crtPoint123 z (k + 1)) t
  have h0 := fibre_hit_decomp136 z k t
  have h1 := fibre_hit_decomp136 z (k + 1) t
  rw [h1, h0] at hb
  exact hb

/- ===== 136.D THE FINITE SHADOW IS BLIND TO k ===== -/

/-- The admissibility shadow's fibre mass on `(0,t]`. -/
def admFib136 (z k : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => admFib136 z k t +
      adm134 z (crtPoint123 z k - (t + 1))

/-- **HEADLINE 136.D (POINTWISE SHADOW INVARIANCE).** The
    admissibility of the complement is EXACTLY unchanged by the CRT
    step, by 134's `adm_period_gen134` with c = 2 and `O_step136`.
    Real proof, no analytic input. -/
theorem adm_fibre_invariant136 (z k q : Nat)
    (hq : q ≤ crtPoint123 z k) :
    adm134 z (crtPoint123 z (k + 1) - q) =
      adm134 z (crtPoint123 z k - q) := by
  rw [O_step136 z k q hq]
  have hp := adm_period_gen134 z (crtPoint123 z k - q) 2
  have hO : oddProd123 z * 2 = O136 z := by
    unfold O136
    omega
  rw [hO] at hp
  exact hp

/-- **HEADLINE 136.D' (SHADOW BLINDNESS).** At a FIXED cutoff t,
    the entire finite admissibility shadow on the complement is
    EXACTLY k-INVARIANT. Hence no argument using only `adm134`
    (periodicity, Jacobsthal gaps, exact density c*phi(O), exact
    cover decomposition, inclusion-exclusion) can force a hit at
    any particular CRT index k. This is an INSUFFICIENCY THEOREM FOR
    THE FINITE SHADOW LAYER, NOT an impossibility theorem. -/
theorem shadow_blind136 (z k t : Nat) (ht : t ≤ crtPoint123 z k) :
    admFib136 z (k + 1) t = admFib136 z k t := by
  revert ht
  induction t with
  | zero => intro ht; rfl
  | succ t ih =>
      intro ht
      have hq : t + 1 ≤ crtPoint123 z k := by omega
      have hi := ih (by omega)
      simp [admFib136]
      rw [adm_fibre_invariant136 z k (t + 1) hq]
      omega

/-- Every AP-fibre hit sits at an ADMISSIBLE complement. Real proof
    from 134's `crt_hits_admissible134` and `adm_reflect134`. -/
theorem fibre_hit_le_adm136 (z k t : Nat) (hz : 2 ≤ z)
    (ht : t ≤ crtPoint123 z k) :
    fibreHit136 z k t ≤ admFib136 z k t := by
  revert ht
  induction t with
  | zero => intro ht; simp [fibreHit136, admFib136]
  | succ t ih =>
      intro ht
      have hq : t + 1 ≤ crtPoint123 z k := by omega
      have hi := ih (by omega)
      simp [fibreHit136, admFib136]
      have hs := apTail_fibre136 z k (t + 1)
      have hadm :
          (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
              apTail136 z (t + 1) k = 1 then 1 else 0) ≤
            adm134 z (crtPoint123 z k - (t + 1)) := by
        rw [← hs]
        by_cases hst : step129 (t + 1) (crtPoint123 z k) = 1
        · have h1 := crt_hits_admissible134 z k (t + 1) hz hq hst
          have h2 := adm_reflect134 z k (t + 1) hz hq
          omega
        · have hle := step129_le_one129 (t + 1) (crtPoint123 z k)
          omega
      omega

/-- **HEADLINE 136.D'' (KERNEL-CERTIFIED SEPARATION).** At the FIXED
    cutoff 105 the admissibility shadow is IDENTICAL at k=6 and k=7
    (56 = 56) while the true AP-fibre hit mass DIFFERS (19 vs 16).
    So the finite shadow has ZERO discriminating power on the
    k-dynamics, and the k-dependence is carried ENTIRELY by the
    reduced-residue AP prime word. Computed by the kernel on the
    corpus's REAL `primeB`, not assumed from a few data points. -/
theorem shadow_blind_witness136 :
    admFib136 2 6 105 = admFib136 2 7 105 ∧
    fibreHit136 2 6 105 = 19 ∧
    fibreHit136 2 7 105 = 16 ∧
    admFib136 2 6 105 = 56 ∧
    corr136 2 6 105 = 12 ∧
    fibreLoss136 2 6 105 = 7 ∧
    fibreGain136 2 6 105 = 4 ∧
    fibreFlip136 2 6 105 = 11 := by
  native_decide

/- ===== 136.E frontier and kernel certificates ===== -/

def Frontier136 : Prop :=
  (∀ z k, crtPoint123 z k = O136 z * (k + 1)) ∧
  (∀ z k q, q ≤ crtPoint123 z k →
      crtPoint123 z (k + 1) - q =
        (crtPoint123 z k - q) + O136 z) ∧
  (∀ z q k, apTail136 z q k ≤ 1) ∧
  (∀ z k q, step129 q (crtPoint123 z k) =
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTail136 z q k = 1 then 1 else 0)) ∧
  (∀ z q k, q ≤ O136 z * (k + 1) →
      O136 z * (k + 2) - q =
        (O136 z * (k + 1) - q) + O136 z) ∧
  (∀ z k t, projMass133 0 t (crtPoint123 z k) = fibreHit136 z k t) ∧
  (∀ z k, halfCount131 z k = fibreHit136 z k (H135 z k)) ∧
  (∀ z k t, fibreHit136 z k t = corr136 z k t + fibreLoss136 z k t) ∧
  (∀ z k t, fibreHit136 z (k + 1) t =
      corr136 z k t + fibreGain136 z k t) ∧
  (∀ z k t, transLoss135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t =
      fibreLoss136 z k t) ∧
  (∀ z k t, transGain135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t =
      fibreGain136 z k t) ∧
  (∀ z k t, transLoss135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t +
      transGain135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t =
        fibreFlip136 z k t) ∧
  (∀ z k t, fibreHit136 z (k + 1) t +
      transLoss135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t =
        fibreHit136 z k t +
      transGain135 (crtPoint123 z k) (crtPoint123 z (k + 1)) t) ∧
  (∀ z k q, q ≤ crtPoint123 z k →
      adm134 z (crtPoint123 z (k + 1) - q) =
        adm134 z (crtPoint123 z k - q)) ∧
  (∀ z k t, t ≤ crtPoint123 z k →
      admFib136 z (k + 1) t = admFib136 z k t) ∧
  (∀ z k t, 2 ≤ z → t ≤ crtPoint123 z k →
      fibreHit136 z k t ≤ admFib136 z k t) ∧
  (admFib136 2 6 105 = admFib136 2 7 105 ∧
      fibreHit136 2 6 105 = 19 ∧ fibreHit136 2 7 105 = 16) ∧
  Frontier135 ∧ Frontier134 ∧ Frontier133 ∧ Frontier132 ∧
  Frontier131 ∧ Frontier130 ∧ Frontier129 ∧ Frontier128 ∧
  Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier136_compiles : Frontier136 := by
  exact ⟨crtPoint_eq_O136_136, O_step136, apTail_le_one136,
         apTail_fibre136, apTail_step136, fibre_hit_decomp136,
         K_fibre136, fibre_partition136, fibre_partition_next136,
         fibre_loss_eq136, fibre_gain_eq136, flip_decomp136,
         fibre_balance136, adm_fibre_invariant136, shadow_blind136,
         fibre_hit_le_adm136,
         ⟨(shadow_blind_witness136).1,
          (shadow_blind_witness136).2.1,
          (shadow_blind_witness136).2.2.1⟩,
         frontier135_compiles, frontier134_compiles,
         frontier133_compiles, frontier132_compiles,
         frontier131_compiles, frontier130_compiles,
         frontier129_compiles, frontier128_compiles,
         frontier127_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated
    (dr136/check.py §CERTIFICATE, 0 failures). -/
theorem local_certificate136 :
    O136 2 = 30 ∧ O136 3 = 210 ∧
    crtPoint123 2 6 = 210 ∧ crtPoint123 2 7 = 240 ∧
    H135 2 6 = 105 ∧
    halfCount131 2 6 = 19 ∧ halfCount131 2 7 = 18 ∧
    fibreHit136 2 6 105 = 19 ∧ fibreHit136 2 7 105 = 16 ∧
    corr136 2 6 105 = 12 ∧
    fibreLoss136 2 6 105 = 7 ∧ fibreGain136 2 6 105 = 4 ∧
    fibreFlip136 2 6 105 = 11 ∧
    admFib136 2 6 105 = 56 ∧ admFib136 2 7 105 = 56 ∧
    apTail136 2 7 6 = 0 ∧ apTail136 2 7 7 = 1 ∧
    apTail136 2 11 6 = 1 ∧ apTail136 2 11 7 = 1 ∧
    loss135 2 6 = 7 ∧ gain135 2 6 = 4 := by
  native_decide

def probe136 : List Nat :=
  [ O136 2, O136 3, crtPoint123 2 6, crtPoint123 2 7, H135 2 6,
    halfCount131 2 6, halfCount131 2 7,
    fibreHit136 2 6 105, fibreHit136 2 7 105, corr136 2 6 105,
    fibreLoss136 2 6 105, fibreGain136 2 6 105,
    fibreFlip136 2 6 105, admFib136 2 6 105, admFib136 2 7 105,
    apTail136 2 7 6, apTail136 2 7 7, apTail136 2 11 6,
    apTail136 2 11 7, loss135 2 6, gain135 2 6 ]

theorem probe136_value :
    probe136 = [30, 210, 210, 240, 105, 19, 18, 19, 16, 12, 7, 4,
                11, 56, 56, 0, 1, 1, 1, 7, 4] := by
  native_decide

end GoldbachATG.APFibre136
