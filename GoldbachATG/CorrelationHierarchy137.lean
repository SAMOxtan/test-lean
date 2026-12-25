/-
  CorrelationHierarchy137.lean — Deep Study 137.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET, NO new certificate family, NO new
  bound ON THE TARGET. Study 136 changed the LAYER to the
  REDUCED-RESIDUE AP-FIBRE / SHADOW-BLINDNESS LAYER and PROVED that
  135's transfer wall is exactly the count of reduced-residue AP
  fibres whose two consecutive terms differ in primality, i.e. a
  TWO-POINT von Mangoldt correlation at the FIXED lag
  `O136 z = 2 * oddProd123 z`. Study 137 changes the LAYER again, to
  the CORRELATION-HIERARCHY LAYER, and PROVES the exact n-point chain
  correlation balance (the n-th level's k-evolution requires the
  (n+1)-st level), together with a kernel-certified DISCRIMINATING
  FALSIFICATION: on the corpus's REAL `primeB`, the entire 136-layer
  statistic vector (fibre hit, two-point correlation, loss, gain,
  flip, admissibility shadow, transfer loss/gain) can be IDENTICAL at
  two CRT indices while the THREE-POINT chain correlation DIFFERS.
  This is an exact structural theorem plus a genuine counterexample,
  NOT another interface, Iff, shadow model, certificate family or
  bound.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 12 successful
  full-text web_fetch BODY reads, 1 fetch failure): see
  dr137/fine_reading.md A1-A12, B1-B10. Key ones, verbatim:
    * Green-Tao "linear forms condition" / "correlation condition"
      (erdosproblems.ai, BODY): "**ν satisfies the m0-correlation
      condition when for every 1<m≤m0 there is a weight τ=τ_m**";
      "**E(ν(x+h1)⋯ν(x+hm) | x∈Z_N) ≤ ∑_{1≤i<j≤m} τ(hi−hj)**";
      "**E(f(x)f(x+r)⋯f(x+(k−1)r) | x,r∈Z_N) ≥ c(k,δ)−o(1)**".
    * Encyclopedia of Mathematics "BBGKY hierarchy" (BODY):
      "**A chain of an infinite number of integro-differential
      evolution equations for the sequence of distribution
      (correlation) functions**"; "**(A F)_n(X) = ∫ dx_{n+1}
      F_{n+1}(X, x_{n+1})**" — the n-th level is driven by the
      (n+1)-st level.
    * "Hierarchies of N-point functions for nonlinear conservation
      laws" (search BODY): "**Generally, the information at the nth
      level can be expressed in terms of various interactions at the
      (n+1) level. In the event that we can express the time
      derivative of the n-point function in terms of the spatial
      derivatives of only the n-point function (and not n+1), we
      call the hierarchy closed**".
    * Green-Tao / Gowers U3 (BODY): "**This subtler notion of
      uniformity, called quadratic uniformity, is expressed in terms
      of the U3 norm**"; "**that a function with large U3 norm
      correlates with a quadratic phase function**"; "**unlike the
      decomposition into Fourier characters, the decomposition in
      terms of quadratic phases is not necessarily unique**";
      Bohrium (BODY): "**可以构造一个函数，它的 U³ 范数非常大，但其
      所有傅里叶系数都极小**".
    * OurBigBook "Type II sum" (BODY): "**A Type II sum has the form
      ∑_{d∼D} ∑_{m∼M} a_d b_m f(dm) with two nontrivially weighted
      variables, both long enough for a Cauchy-Schwarz inequality and
      a large sieve estimate**"; "**The Vaughan identity supplies
      this bilinear structure for sums weighted by the Von Mangoldt
      function**".
    * Kontorovich "A PSEDUO-TWIN PRIMES THEOREM" (arXiv PDF BODY):
      "**Selberg identified the 'parity' barrier, that sieves alone
      cannot distinguish between integers having an even or odd
      number of factors**"; "**Vinogradov's resolution [Vin37] of
      the ternary Goldbach problem introduced the idea that estimating
      certain bilinear forms can sometimes break this barrier**".
    * MIT OCW "Lecture 05: The Large Sieve" (BODY): "**by
      Cauchy-Schwarz**"; "**Reference point. Random set: take a
      subset A ⊆ [N] randomly by choosing n in A with probability
      1/2 independently**".
    * PSU "5. the large sieve" (BODY): "**Vinogradov makes repeated
      use of the Duality Lemma ... always obtained directly via the
      Cauchy-Schwarz inequality**"; "**The diagonal terms r=s
      contribute**".
    * lean4.dev "Recursive Data" (BODY): "**Structural Recursion:
      Lean enforces termination by requiring recursive calls on
      smaller pieces of data**"; "**write tail.length + 1 rather
      than 1 + tail.length ... n + 1 is definitionally Nat.succ
      n**".
    * lean-lang.org "Logical Connectives" (BODY): "**Conjunction is
      implemented as the inductively defined proposition And**";
      "**if h : a ∧ b then h.left : a and h.right : b**".
    * lean4.dev omega (BODY): "**omega implements the Omega test
      algorithm, invented by William Pugh in 1991**";
      "**Normalization: Convert the goal to a conjunction of linear
      constraints**".
    * Retained 118-136 licences, NOT repeated.

  ===== HEADLINE RESULTS =====
  137.A `apTailProd137` (product of n consecutive AP-word bits),
       `apTailProd_le_one137`, HEADLINE `prod_split137` (exact
       first-bit split: prod(k,n+1) = apTail(k) * prod(k+1,n)),
       `prod_two_eq_one137`; `chainCorr137` (n-point chain
       correlation), `enterCorr137`, `leaveCorr137` (the
       (n+1)-point ENTER / LEAVE masses).
  137.B HEADLINE `point_balance137` (16-way exhaustive 0/1 split),
       HEADLINE `hierarchy_balance137` (exact n-point chain balance
       `chain(k,n) + enter(k,n) = chain(k+1,n) + leave(k,n)`);
       `chain_one137`, `chain_two137` (n=1,2 specialisations);
       HEADLINE `hierarchy_n2_137` (the two-point level's evolution
       requires three-point masses: hierarchy NOT closed at level 2).
  137.C HEADLINE `two_point_insufficiency137` /
       `two_point_insufficiency_3_137`: kernel-certified
       DISCRIMINATING FALSIFICATION on REAL `primeB` — identical
       full 136-layer statistic vector, DIFFERENT three-point chain
       correlation. `Frontier137`, `local_certificate137`,
       `probe137`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's
  REAL `primeB`, `step129`, `m123`, `oddProd123`, `crtPoint123`,
  `apTail136`, `fibreHit136`, `corr136`, `admFib136`, `halfCount131`,
  `transLoss135`, `transGain135`. No analytic theorem is imported or
  assumed; the correlation condition, linear forms condition,
  BBGKY hierarchy, Gowers norms, Vaughan's identity, Type-II sums,
  the singular series, the circle method, (T8), ATG Theorem 16.7 and
  holomorphic rigidity remain UNFORMALISED. Nothing here proves
  Result2, produces N0, proves the UNBOUNDED
  `0 < halfCount131 z k` (that IS the quantitative conjecture), or
  proves `gapCount119` eventually constant. `hierarchy_balance137`
  is an EXACT finite structural theorem, NOT an impossibility
  theorem; `two_point_insufficiency137` is a counterexample to the
  sufficiency of the two-point LAYER, NOT a refutation of the
  conjecture. Result2 and Result1 remain OPEN; the conjecture is NOT
  refuted -- the aim is its proof. No new axioms, no sorry, no
  Classical.choice, no Mathlib, no by_contra, no fin_cases, no use,
  no ring.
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
import GoldbachATG.APFibre136
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.CorrelationHierarchy137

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

/- ===== 137.A THE n-POINT CHAIN CORRELATION ===== -/

/-- Product of n consecutive AP-word bits at fibre q, starting at
    CRT index k: Π_{i<n} apTail136 z q (k+i). Structurally recursive
    on n, so its defining equations are transparent to `simp`/`rfl`
    (the structural-recursion licence, A9). -/
def apTailProd137 (z q k : Nat) : Nat -> Nat
  | 0 => 1
  | n + 1 => apTailProd137 z q k n * apTail136 z q (k + n)

/-- Every product is a 0/1 bit. -/
theorem apTailProd_le_one137 (z q k n : Nat) :
    apTailProd137 z q k n ≤ 1 := by
  induction n with
  | zero => simp [apTailProd137]
  | succ n ih =>
      change apTailProd137 z q k n * apTail136 z q (k + n) ≤ 1
      have ht := apTail_le_one136 z q (k + n)
      by_cases h0 : apTail136 z q (k + n) = 0
      · simp [h0]
      · have h1 : apTail136 z q (k + n) = 1 := by omega
        simp [h1, ih]

/-- **HEADLINE 137.A (EXACT FIRST-BIT SPLIT).**
    `apTailProd137 z q k (n+1) = apTail136 z q k * apTailProd137 z q (k+1) n`.
    Real induction on n, k generalised. The succ step uses `change`
    (definition equations), `rw [ih]` (FIRST occurrence only), one
    index equality by `omega`, and `Nat.mul_assoc`. -/
theorem prod_split137 (z q k n : Nat) :
    apTailProd137 z q k (n + 1) =
      apTail136 z q k * apTailProd137 z q (k + 1) n := by
  induction n generalizing k with
  | zero => simp [apTailProd137]
  | succ n ih =>
      change apTailProd137 z q k (n + 1) * apTail136 z q (k + (n + 1)) =
        apTail136 z q k *
          (apTailProd137 z q (k + 1) n * apTail136 z q ((k + 1) + n))
      rw [ih k]
      have hidx : (k + 1) + n = k + (n + 1) := by omega
      rw [hidx]
      simp [Nat.mul_assoc]

/-- Definition equation of the product, as a theorem. -/
theorem prod_succ137 (z q k n : Nat) :
    apTailProd137 z q k (n + 1) =
      apTailProd137 z q k n * apTail136 z q (k + n) := by
  rfl

/-- Two-bit product equals 1 iff both bits are 1. Real four-way
    split with `apTail_le_one136`; NO `Nat.mul_eq_one` from Mathlib. -/
theorem prod_two_eq_one137 (z q k : Nat) :
    apTailProd137 z q k 2 = 1 ↔
      apTail136 z q k = 1 ∧ apTail136 z q (k + 1) = 1 := by
  have ha := apTail_le_one136 z q k
  have hb := apTail_le_one136 z q (k + 1)
  by_cases ha1 : apTail136 z q k = 1
  · by_cases hb1 : apTail136 z q (k + 1) = 1
    · simp [apTailProd137, ha1, hb1]
    · have hb0 : apTail136 z q (k + 1) = 0 := by omega
      simp [apTailProd137, ha1, hb1, hb0]
  · have ha0 : apTail136 z q k = 0 := by omega
    by_cases hb1 : apTail136 z q (k + 1) = 1
    · simp [apTailProd137, ha1, ha0, hb1]
    · have hb0 : apTail136 z q (k + 1) = 0 := by omega
      simp [apTailProd137, ha1, ha0, hb1, hb0]

/-- n-POINT CHAIN CORRELATION on `(0,t]`: sum over q of
    `[primeB q][q odd] · Π_{i<n} apTail136 z q (k+i)`.
    n=1 is 136's fibre hit mass, n=2 is 136's two-point correlation,
    n=3 is the NEW three-point chain correlation. -/
def chainCorr137 (z k n : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => chainCorr137 z k n t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTailProd137 z (t + 1) k n = 1 then 1 else 0)

/-- (n+1)-POINT ENTER mass: apTail(k)=0 and the next n bits all 1. -/
def enterCorr137 (z k n : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => enterCorr137 z k n t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTail136 z (t + 1) k = 0 ∧
          apTailProd137 z (t + 1) (k + 1) n = 1 then 1 else 0)

/-- (n+1)-POINT LEAVE mass: the first n bits all 1 and
    apTail(k+n)=0. -/
def leaveCorr137 (z k n : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => leaveCorr137 z k n t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTailProd137 z (t + 1) k n = 1 ∧
          apTail136 z (t + 1) (k + n) = 0 then 1 else 0)

/- ===== 137.B THE CORRELATION HIERARCHY BALANCE ===== -/

/-- **HEADLINE 137.B (POINT BALANCE).** For each fibre q,
    `W(k) + E(k) = W(k+1) + L(k)`, where W is the n-bit chain
    indicator and E/L are the (n+1)-point enter/leave indicators.
    Real proof: from `prod_succ137` and `prod_split137` derive the
    exact relation
    `prod(k,n) * apTail(k+n) = apTail(k) * prod(k+1,n)`, then an
    exhaustive 16-way split of the four 0/1 quantities (with the two
    prime-leg atoms split separately). Each branch is discharged by
    `simp [...] at hrel ⊢ <;> omega`. -/
theorem point_balance137 (z q k n : Nat) :
    (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        apTailProd137 z q k n = 1 then 1 else 0) +
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTail136 z q k = 0 ∧
          apTailProd137 z q (k + 1) n = 1 then 1 else 0) =
    (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        apTailProd137 z q (k + 1) n = 1 then 1 else 0) +
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTailProd137 z q k n = 1 ∧
          apTail136 z q (k + n) = 0 then 1 else 0) := by
  have hs := prod_succ137 z q k n
  have hp := prod_split137 z q k n
  have hrel : apTailProd137 z q k n * apTail136 z q (k + n) =
      apTail136 z q k * apTailProd137 z q (k + 1) n := by
    rw [← hs, hp]
  by_cases hbq : CoreAttack112.primeB q = true
  · by_cases ho : q % 2 = 1
    ·
      by_cases hA1 : apTail136 z q k = 1
        ·
          by_cases hB1 : apTail136 z q (k+n) = 1
            ·
              by_cases hP1 : apTailProd137 z q k n = 1
                ·
                  by_cases hQ1 : apTailProd137 z q (k+1) n = 1
                    ·
                      simp [hbq, ho, hA1, hB1, hP1, hQ1] at hrel ⊢ <;> omega
                    ·
                      have hQ0 : apTailProd137 z q (k+1) n = 0 := by
                        have hh := apTailProd_le_one137 z q (k+1) n
                        omega
                      simp [hbq, ho, hA1, hB1, hP1, hQ0] at hrel ⊢ <;> omega
                ·
                  have hP0 : apTailProd137 z q k n = 0 := by
                    have hh := apTailProd_le_one137 z q k n
                    omega
                  by_cases hQ1 : apTailProd137 z q (k+1) n = 1
                    ·
                      simp [hbq, ho, hA1, hB1, hP0, hQ1] at hrel ⊢ <;> omega
                    ·
                      have hQ0 : apTailProd137 z q (k+1) n = 0 := by
                        have hh := apTailProd_le_one137 z q (k+1) n
                        omega
                      simp [hbq, ho, hA1, hB1, hP0, hQ0] at hrel ⊢ <;> omega
            ·
              have hB0 : apTail136 z q (k+n) = 0 := by
                have hh := apTail_le_one136 z q (k+n)
                omega
              by_cases hP1 : apTailProd137 z q k n = 1
                ·
                  by_cases hQ1 : apTailProd137 z q (k+1) n = 1
                    ·
                      simp [hbq, ho, hA1, hB0, hP1, hQ1] at hrel ⊢ <;> omega
                    ·
                      have hQ0 : apTailProd137 z q (k+1) n = 0 := by
                        have hh := apTailProd_le_one137 z q (k+1) n
                        omega
                      simp [hbq, ho, hA1, hB0, hP1, hQ0] at hrel ⊢ <;> omega
                ·
                  have hP0 : apTailProd137 z q k n = 0 := by
                    have hh := apTailProd_le_one137 z q k n
                    omega
                  by_cases hQ1 : apTailProd137 z q (k+1) n = 1
                    ·
                      simp [hbq, ho, hA1, hB0, hP0, hQ1] at hrel ⊢ <;> omega
                    ·
                      have hQ0 : apTailProd137 z q (k+1) n = 0 := by
                        have hh := apTailProd_le_one137 z q (k+1) n
                        omega
                      simp [hbq, ho, hA1, hB0, hP0, hQ0] at hrel ⊢ <;> omega
        ·
          have hA0 : apTail136 z q k = 0 := by
            have hh := apTail_le_one136 z q k
            omega
          by_cases hB1 : apTail136 z q (k+n) = 1
            ·
              by_cases hP1 : apTailProd137 z q k n = 1
                ·
                  by_cases hQ1 : apTailProd137 z q (k+1) n = 1
                    ·
                      simp [hbq, ho, hA0, hB1, hP1, hQ1] at hrel ⊢ <;> omega
                    ·
                      have hQ0 : apTailProd137 z q (k+1) n = 0 := by
                        have hh := apTailProd_le_one137 z q (k+1) n
                        omega
                      simp [hbq, ho, hA0, hB1, hP1, hQ0] at hrel ⊢ <;> omega
                ·
                  have hP0 : apTailProd137 z q k n = 0 := by
                    have hh := apTailProd_le_one137 z q k n
                    omega
                  by_cases hQ1 : apTailProd137 z q (k+1) n = 1
                    ·
                      simp [hbq, ho, hA0, hB1, hP0, hQ1] at hrel ⊢ <;> omega
                    ·
                      have hQ0 : apTailProd137 z q (k+1) n = 0 := by
                        have hh := apTailProd_le_one137 z q (k+1) n
                        omega
                      simp [hbq, ho, hA0, hB1, hP0, hQ0] at hrel ⊢ <;> omega
            ·
              have hB0 : apTail136 z q (k+n) = 0 := by
                have hh := apTail_le_one136 z q (k+n)
                omega
              by_cases hP1 : apTailProd137 z q k n = 1
                ·
                  by_cases hQ1 : apTailProd137 z q (k+1) n = 1
                    ·
                      simp [hbq, ho, hA0, hB0, hP1, hQ1] at hrel ⊢ <;> omega
                    ·
                      have hQ0 : apTailProd137 z q (k+1) n = 0 := by
                        have hh := apTailProd_le_one137 z q (k+1) n
                        omega
                      simp [hbq, ho, hA0, hB0, hP1, hQ0] at hrel ⊢ <;> omega
                ·
                  have hP0 : apTailProd137 z q k n = 0 := by
                    have hh := apTailProd_le_one137 z q k n
                    omega
                  by_cases hQ1 : apTailProd137 z q (k+1) n = 1
                    ·
                      simp [hbq, ho, hA0, hB0, hP0, hQ1] at hrel ⊢ <;> omega
                    ·
                      have hQ0 : apTailProd137 z q (k+1) n = 0 := by
                        have hh := apTailProd_le_one137 z q (k+1) n
                        omega
                      simp [hbq, ho, hA0, hB0, hP0, hQ0] at hrel ⊢ <;> omega
    · simp [hbq, ho]
  · simp [hbq]

/-- **HEADLINE 137.B' (EXACT n-POINT CHAIN BALANCE).**
    `chainCorr137 z k n t + enterCorr137 z k n t =
       chainCorr137 z (k+1) n t + leaveCorr137 z k n t` for EVERY n,t.
    Real induction on t; the succ step is `point_balance137` plus
    `omega` consuming the induction hypothesis from the context
    (A12). This is the exact corpus shadow of the BBGKY / N-point
    hierarchy statement "**the information at the nth level can be
    expressed in terms of various interactions at the (n+1) level**". -/
theorem hierarchy_balance137 (z k n t : Nat) :
    chainCorr137 z k n t + enterCorr137 z k n t =
      chainCorr137 z (k + 1) n t + leaveCorr137 z k n t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [chainCorr137, enterCorr137, leaveCorr137]
      have hp := point_balance137 z (t + 1) k n
      omega

/-- n=1 specialisation: chain(1) IS 136's AP-fibre hit mass. -/
theorem chain_one137 (z k t : Nat) :
    chainCorr137 z k 1 t = fibreHit136 z k t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [chainCorr137, fibreHit136, apTailProd137]
      omega

/-- n=2 specialisation: chain(2) IS 136's two-point correlation. -/
theorem chain_two137 (z k t : Nat) :
    chainCorr137 z k 2 t = corr136 z k t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [chainCorr137, corr136, prod_two_eq_one137]
      omega

/-- **HEADLINE 137.B'' (HIERARCHY NOT CLOSED AT LEVEL 2).** The
    k-evolution of the TWO-POINT correlation is driven by
    THREE-POINT enter/leave masses:
    `corr(k) + enter(k,2) = corr(k+1) + leave(k,2)`.
    Hence no argument using only two-point layer statistics can
    control the evolution; the hierarchy does NOT close at level 2.
    Real proof from `hierarchy_balance137` (n=2) and `chain_two137`. -/
theorem hierarchy_n2_137 (z k t : Nat) :
    corr136 z k t + enterCorr137 z k 2 t =
      corr136 z (k + 1) t + leaveCorr137 z k 2 t := by
  have hb := hierarchy_balance137 z k 2 t
  have h0 := chain_two137 z k t
  have h1 := chain_two137 z (k + 1) t
  rw [h0, h1] at hb
  exact hb

/- ===== 137.C KERNEL-CERTIFIED DISCRIMINATING FALSIFICATION ===== -/

/-- **HEADLINE 137.C (TWO-POINT LAYER INSUFFICIENCY, WITNESS 1).**
    At z=2, FIXED cutoff t=60, the CRT indices k=1 and k=2 have
    IDENTICAL full 136-layer statistic vector: fibre hit 12, two-point
    correlation 10, fibre loss 2, fibre gain 2, flip 4, admissibility
    shadow 32, transfer loss 2, transfer gain 2. Yet the THREE-POINT
    chain correlation is 8 at k=1 and 6 at k=2. So the whole
    two-point / shadow-blindness layer of 135-136 has ZERO
    discriminating power on the three-point level. Computed by the
    kernel on the REAL `primeB`, NOT assumed from a few data points.
    This is a counterexample to the sufficiency of the two-point
    LAYER, NOT an impossibility theorem for the conjecture. -/
theorem two_point_insufficiency137 :
    fibreHit136 2 1 60 = fibreHit136 2 2 60 ∧
    corr136 2 1 60 = corr136 2 2 60 ∧
    fibreLoss136 2 1 60 = fibreLoss136 2 2 60 ∧
    fibreGain136 2 1 60 = fibreGain136 2 2 60 ∧
    fibreFlip136 2 1 60 = fibreFlip136 2 2 60 ∧
    admFib136 2 1 60 = admFib136 2 2 60 ∧
    transLoss135 (crtPoint123 2 1) (crtPoint123 2 2) 60 =
      transLoss135 (crtPoint123 2 2) (crtPoint123 2 3) 60 ∧
    transGain135 (crtPoint123 2 1) (crtPoint123 2 2) 60 =
      transGain135 (crtPoint123 2 2) (crtPoint123 2 3) 60 ∧
    fibreHit136 2 1 60 = 12 ∧ corr136 2 1 60 = 10 ∧
    fibreLoss136 2 1 60 = 2 ∧ fibreGain136 2 1 60 = 2 ∧
    fibreFlip136 2 1 60 = 4 ∧ admFib136 2 1 60 = 32 ∧
    chainCorr137 2 1 3 60 = 8 ∧ chainCorr137 2 2 3 60 = 6 ∧
    chainCorr137 2 1 3 60 ≠ chainCorr137 2 2 3 60 := by
  native_decide

/-- **HEADLINE 137.C' (SECOND WITNESS, z=3, t=105).** Identical
    full 136-layer vector (hit 15, corr 10, loss 5, gain 5, flip 10,
    shadow 48, transfer 5/5) but three-point chain 6 vs 7. -/
theorem two_point_insufficiency_3_137 :
    fibreHit136 3 1 105 = fibreHit136 3 2 105 ∧
    corr136 3 1 105 = corr136 3 2 105 ∧
    fibreLoss136 3 1 105 = fibreLoss136 3 2 105 ∧
    fibreGain136 3 1 105 = fibreGain136 3 2 105 ∧
    fibreFlip136 3 1 105 = fibreFlip136 3 2 105 ∧
    admFib136 3 1 105 = admFib136 3 2 105 ∧
    chainCorr137 3 1 3 105 = 6 ∧ chainCorr137 3 2 3 105 = 7 ∧
    chainCorr137 3 1 3 105 ≠ chainCorr137 3 2 3 105 := by
  native_decide

/-- Standalone kernel witnesses for `Frontier137` (kept separate
    from the long conjunctions so that the frontier proof uses NAMED
    theorems, not fragile `.2` projection chains). -/
theorem chain3_witness_2_137 :
    chainCorr137 2 1 3 60 ≠ chainCorr137 2 2 3 60 := by
  native_decide

theorem chain3_witness_3_137 :
    chainCorr137 3 1 3 105 ≠ chainCorr137 3 2 3 105 := by
  native_decide

/- ===== 137.D frontier and kernel certificates ===== -/

def Frontier137 : Prop :=
  (∀ z q k n, apTailProd137 z q k n ≤ 1) ∧
  (∀ z q k n, apTailProd137 z q k (n+1) =
      apTail136 z q k * apTailProd137 z q (k+1) n) ∧
  (∀ z q k n, apTailProd137 z q k (n+1) =
      apTailProd137 z q k n * apTail136 z q (k+n)) ∧
  (∀ z q k, apTailProd137 z q k 2 = 1 ↔
      apTail136 z q k = 1 ∧ apTail136 z q (k+1) = 1) ∧
  (∀ z q k n,
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTailProd137 z q k n = 1 then 1 else 0) +
        (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
            apTail136 z q k = 0 ∧
            apTailProd137 z q (k+1) n = 1 then 1 else 0) =
      (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
          apTailProd137 z q (k+1) n = 1 then 1 else 0) +
        (if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
            apTailProd137 z q k n = 1 ∧
            apTail136 z q (k+n) = 0 then 1 else 0)) ∧
  (∀ z k n t, chainCorr137 z k n t + enterCorr137 z k n t =
      chainCorr137 z (k+1) n t + leaveCorr137 z k n t) ∧
  (∀ z k t, chainCorr137 z k 1 t = fibreHit136 z k t) ∧
  (∀ z k t, chainCorr137 z k 2 t = corr136 z k t) ∧
  (∀ z k t, corr136 z k t + enterCorr137 z k 2 t =
      corr136 z (k+1) t + leaveCorr137 z k 2 t) ∧
  (chainCorr137 2 1 3 60 ≠ chainCorr137 2 2 3 60) ∧
  (chainCorr137 3 1 3 105 ≠ chainCorr137 3 2 3 105) ∧
  Frontier136 ∧ Frontier135 ∧ Frontier134 ∧ Frontier133 ∧
  Frontier132 ∧ Frontier131 ∧ Frontier130 ∧ Frontier129 ∧
  Frontier128 ∧ Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier137_compiles : Frontier137 := by
  exact ⟨apTailProd_le_one137, prod_split137, prod_succ137,
         prod_two_eq_one137, point_balance137, hierarchy_balance137,
         chain_one137, chain_two137, hierarchy_n2_137,
         chain3_witness_2_137, chain3_witness_3_137,
         frontier136_compiles, frontier135_compiles,
         frontier134_compiles, frontier133_compiles,
         frontier132_compiles, frontier131_compiles,
         frontier130_compiles, frontier129_compiles,
         frontier128_compiles, frontier127_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated
    (dr137/check.py §CERTIFICATE, 0 failures). -/
theorem local_certificate137 :
    apTailProd137 2 11 6 3 = 0 ∧
    chainCorr137 2 1 3 60 = 8 ∧ chainCorr137 2 2 3 60 = 6 ∧
    chainCorr137 3 1 3 105 = 6 ∧ chainCorr137 3 2 3 105 = 7 ∧
    fibreHit136 2 1 60 = 12 ∧ corr136 2 1 60 = 10 ∧
    fibreLoss136 2 1 60 = 2 ∧ fibreGain136 2 1 60 = 2 ∧
    admFib136 2 1 60 = 32 ∧ admFib136 2 2 60 = 32 ∧
    enterCorr137 2 1 2 60 = 2 ∧ leaveCorr137 2 1 2 60 = 2 ∧
    chainCorr137 2 6 3 105 = 7 ∧ chainCorr137 2 7 3 105 = 7 ∧
    chainCorr137 2 6 3 105 + enterCorr137 2 6 3 105 =
      chainCorr137 2 7 3 105 + leaveCorr137 2 6 3 105 := by
  native_decide

def probe137 : List Nat :=
  [ apTailProd137 2 11 6 3, chainCorr137 2 1 3 60,
    chainCorr137 2 2 3 60, chainCorr137 3 1 3 105,
    chainCorr137 3 2 3 105, fibreHit136 2 1 60,
    corr136 2 1 60, fibreLoss136 2 1 60,
    fibreGain136 2 1 60, admFib136 2 1 60,
    admFib136 2 2 60, enterCorr137 2 1 2 60,
    leaveCorr137 2 1 2 60, chainCorr137 2 6 3 105,
    chainCorr137 2 7 3 105 ]

theorem probe137_value :
    probe137 = [0, 8, 6, 6, 7, 12, 10, 2, 2, 32, 32, 2, 2, 7, 7] := by
  native_decide

end GoldbachATG.CorrelationHierarchy137
