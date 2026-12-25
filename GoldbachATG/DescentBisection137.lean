/-
  DescentBisection137.lean — Deep Study 137.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET, NO new certificate family, NO new
  bound ON THE TARGET. Studies 135 and 136 changed the LAYER to the
  INCREMENT / TRANSFER and then the REDUCED-RESIDUE AP-FIBRE layers.
  Study 136 localised the wall to `corr136` / `fibreLoss136` /
  `fibreGain136`, a two-point correlation at the FIXED lag
  `O136 z = 2*oddProd123 z`, and proved the finite admissibility
  shadow k-invariant at fixed cutoff. Study 137 changes the LAYER
  again, to the MINIMAL-COUNTEREXAMPLE / BISECTION-DESCENT /
  STRUCTURAL-INVERSE LAYER: it MERGES 135's dynamical recurrence
  with 136's correlation partition into two new exact identities,
  proves a SECOND-ORDER CONSERVATION LAW, converts 135's
  monotonicity refutation into an EXACT IFF, proves a genuine
  STRUCTURAL INVERSE THEOREM (no flips => plateau transfers),
  writes the FIRST-ZERO (minimal-counterexample) necessary
  condition as a finite decidable triple, formalises the DYADIC
  BISECTION of the CRT index with a proved n-fold shadow-stability
  theorem, and proves that the NEW WINDOW's admissibility support is
  a k-FREE finite set. Finally it reduces the unbounded plateau to
  a per-k decidable finite triple (`plateau_reduce137`).

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 24
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 5 successful
  full-text BODY reads): see dr137/fine_reading.md A1-A12, B1-B8.
  Key ones, verbatim:
    * Alsalem arXiv:2612.03970 (HTML FULL TEXT, BODY):
      "**the key tool is Theorem 3.1 in both**"; "**In fact
      Theorem 3.1 implies both the inverse conjecture and the
      strong conjecture**"; "**For h in Z, we define the
      translation and difference operators, tau_h a(n) := a(n-h),
      delta_h a(n) = a(n) - tau_h a(n)**"; "**by induction on the
      least n after which all rays are simple, with Lemma 4.11
      providing the base case**"; "**After passing n times to an
      even or odd part, each ray respectively has the form
      alpha(2^n k + r)**"; "**Even finding an explicit N0 ...
      should be impossible with our indirect methods; in
      particular it is not clear ... how to replace the
      compactness and contradiction arguments**".
    * Alsalem arXiv:2612.39753 (PDF FULL TEXT, BODY, read
      line-by-line): "**The proof uses a computer search**";
      "**It therefore suffices to bound M_t from below for
      finitely many t in [1,2]**"; "**the same w_n give the same
      bound for every A which agrees up to m**"; "**the same choice
      may be used for infinitely many A**"; "**This reduces (3.2)
      to finitely many cases, which are computer-checked in [2]**".
    * MIT 6.042 "The Well Ordering Principle" (PDF BODY):
      "**Every non-empty set of natural numbers has a minimum
      element**"; "**Something can be proved by induction iff
      it can be proved by the well-ordering principle**";
      "**Invoke the well-ordering principle to select the
      minimum element c of C**"; "**conclude that both not P(c)
      and P(0), P(1), ..., P(c-1). Use these to arrive at a
      contradiction**"; "**it is equivalent to induction**".
    * Fermat's Method of Descent (BODY): "**The method is
      essentially a combination of two ideas: Well-ordering/least
      positive integer principle ... Descent ... Given a solution
      ... construct a smaller solution**".
    * "The Elements of the Calculus of Finite Difference" (PDF
      BODY): "**The difference, Delta f, of f is Delta f(x) =
      f(x+1) - f(x)**"; "**the basic trick about telescoping
      sums**"; "**Theorem 1 (Fundamental Theorem of Summation
      Theory)**".
    * lean4.dev omega (BODY): "**omega implements the Omega test
      algorithm, invented by William Pugh in 1991**";
      "**omega proves by contradiction**"; "**First use unfold
      or simp, until only arithmetic is left. Then use omega**".
    * Retained 118-136 licences, NOT repeated.

  ===== HEADLINE RESULTS =====
  137.A `transfer_fibre137`; HEADLINE `K_curr_fibre137`
       (`K(k) = corr(k) + loss(k)`), HEADLINE `K_next_fibre137`
       (`K(k+1) = corr(k) + gain(k) + newHit(k)`), HEADLINE
       `corr_conservation137` (second-order conservation law).
  137.B HEADLINE `monotone_defect_iff137` (exact Iff upgrading
       135's monotonicity refutation), HEADLINE
       `no_flip_transfer137` / `no_flip_platform137` (structural
       inverse theorem), HEADLINE `first_zero_iff_triple137` /
       `first_zero_triple137` (minimal-counterexample necessary
       condition), `double_hit_bridge137`, HEADLINE
       `plateau_reduce137`.
  137.C `pow2_137`, `bisectIdx137`, `bisectMod137`,
       `bisectIdx_pow137`, `bisectMod_pow137`; HEADLINE
       `bisect_crt137`, `bisect_apTail137`, HEADLINE
       `bisect_shadow_stable137` (n-fold dyadic shadow stability,
       the corpus version of "after passing n times to an even or
       odd part ... these rays are simple"); HEADLINE
       `newWin_shadow_k_free137` / `newWin_forced_zero137`.
  137.D `Frontier137`, `local_certificate137`, `probe137`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's
  REAL `primeB`, `step129`, `m123`, `oddProd123`, `crtPoint123`,
  `halfCount131`, `projMass133`, `adm134`, `H135`, `loss135`,
  `gain135`, `newHit135`, `fibreHit136`, `corr136`. No analytic
  theorem is imported or assumed; Dirichlet / PNT-in-AP /
  Siegel-Walfisz, Type-II bilinear estimates, the singular series,
  the circle method, (T8), ATG Theorem 16.7, holomorphic
  rigidity and zero-density estimates remain UNFORMALISED.
  Nothing here proves Result2, produces N0, proves the UNBOUNDED
  `0 < halfCount131 z k`, or proves `gapCount119` eventually
  constant. The descent / conservation laws give EXACT
  IDENTITIES, NOT a contradiction: the surviving input is the
  unbounded positivity of `corr136` or `newHit135` on the now
  k-FREE finite admissible support. Result2 and Result1 remain
  OPEN; the conjecture is NOT refuted. No new axioms, no sorry,
  no Classical.choice, no Mathlib, no by_contra, no use, no ring.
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

namespace GoldbachATG.DescentBisection137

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

/- ===== 137.A THE MERGE OF 135 AND 136 ===== -/

/-- The old-window transfer mass IS the next-step AP fibre mass.
    Real proof from `projMass_eq_m123_133` and
    `fibre_hit_decomp136`. This is the bridge that merges 135's
    dynamical recurrence with 136's correlation partition. -/
theorem transfer_fibre137 (z k : Nat) :
    transfer135 z k = fibreHit136 z (k + 1) (H135 z k) := by
  unfold transfer135
  rw [← projMass_eq_m123_133 (H135 z k) (crtPoint123 z (k + 1))]
  exact fibre_hit_decomp136 z (k + 1) (H135 z k)

/-- **HEADLINE 137.A (EXACT CORRELATION DECOMPOSITION OF K).**
    `K(k) = corr(k) + loss(k)` where `corr` is the lag-`O136`
    two-point correlation and `loss` is 135's transfer loss.
    Real proof from `K_fibre136` and `fibre_partition136`. -/
theorem K_curr_fibre137 (z k : Nat) :
    halfCount131 z k =
      corr136 z k (H135 z k) + fibreLoss136 z k (H135 z k) := by
  have hf := K_fibre136 z k
  have hp := fibre_partition136 z k (H135 z k)
  omega

/-- **HEADLINE 137.A' (EXACT NEXT-STEP CORRELATION DECOMPOSITION).**
    `K(k+1) = corr(k) + gain(k) + newHit(k)`. This is a NEW exact
    identity: it merges 135's `halfCount_increment135` with 136's
    `fibre_partition_next136` through `transfer_fibre137`. It says
    the NEXT counter is exactly the two-point correlation PLUS the
    0->1 flips PLUS the new-window hits. -/
theorem K_next_fibre137 (z k : Nat) :
    halfCount131 z (k + 1) =
      corr136 z k (H135 z k) + fibreGain136 z k (H135 z k) +
        newHit135 z k := by
  have hi := halfCount_increment135 z k
  have ht := transfer_fibre137 z k
  have hp := fibre_partition_next136 z k (H135 z k)
  omega

/-- **HEADLINE 137.A'' (SECOND-ORDER CONSERVATION LAW).**
    At ANY fixed cutoff t,
    `corr(k) + gain(k) = corr(k+1) + loss(k+1)`.
    Both sides are the SAME quantity `fibreHit136 z (k+1) t`
    decomposed in two different ways (by
    `fibre_partition_next136` at k and by `fibre_partition136`
    at k+1). This is the corpus shadow of the telescoping /
    anti-difference identity of the calculus of finite
    differences, now at the level of the TWO-POINT CORRELATION
    itself, not merely of the counting sequence. Real proof: two
    exact decompositions plus `omega`. NO subtraction. -/
theorem corr_conservation137 (z k t : Nat) :
    corr136 z k t + fibreGain136 z k t =
      corr136 z (k + 1) t + fibreLoss136 z (k + 1) t := by
  have h1 := fibre_partition_next136 z k t
  have h2 := fibre_partition136 z (k + 1) t
  omega

/- ===== 137.B MINIMAL COUNTEREXAMPLE, STRUCTURAL INVERSE, PLATEAU ===== -/

/-- **HEADLINE 137.B (EXACT MONOTONICITY DEFECT IFF).** 135 proved
    `monotonicity_refuted135` (a kernel-certified counterexample to
    monotone-in-k). This upgrades that to a NECESSARY AND
    SUFFICIENT condition: the counter drops exactly when the
    transfer loss exceeds the gains plus the new-window hits.
    Real proof from `increment_balance135` plus `omega`. -/
theorem monotone_defect_iff137 (z k : Nat) :
    (halfCount131 z (k + 1) < halfCount131 z k) ↔
      (loss135 z k > gain135 z k + newHit135 z k) := by
  have hb := increment_balance135 z k
  omega

/-- **HEADLINE 137.B' (STRUCTURAL INVERSE THEOREM).** If NO AP
    fibre flips between k and k+1, then the whole AP word on the
    old window is unchanged, so `K(k+1) = K(k) + newHit(k)` and
    the counter CANNOT drop. This is the corpus shadow of the
    inverse-theorem shape "if the difference delta_h a is small
    then a is close to a progression sum" (Alsalem Lemma 2.21 /
    Lemma 1.4), now with an EXACT conclusion: `delta = 0`
    implies `a` is constant on the old window. Real proof from
    `fibre_loss_eq136`, `fibre_gain_eq136` and 135's balance.
    NO analytic input, NO asymptotic. -/
theorem no_flip_transfer137 (z k : Nat)
    (h : fibreFlip136 z k (H135 z k) = 0) :
    halfCount131 z k ≤ halfCount131 z (k + 1) := by
  have hl := fibre_loss_eq136 z k (H135 z k)
  have hg := fibre_gain_eq136 z k (H135 z k)
  have hb := increment_balance135 z k
  unfold fibreFlip136 at h
  change loss135 z k = fibreLoss136 z k (H135 z k) at hl
  change gain135 z k = fibreGain136 z k (H135 z k) at hg
  omega

/-- Platform TRANSFER: a positive counter cannot die at the next
    step unless some AP fibre flips. -/
theorem no_flip_platform137 (z k : Nat)
    (hpos : 0 < halfCount131 z k)
    (h : fibreFlip136 z k (H135 z k) = 0) :
    0 < halfCount131 z (k + 1) := by
  have ht := no_flip_transfer137 z k h
  omega

/-- **HEADLINE 137.B'' (EXACT FIRST-ZERO / MINIMAL-COUNTEREXAMPLE
    IFF).** `K(k+1) = 0` iff the two-point correlation, the 0->1
    flips and the new-window hits vanish SIMULTANEOUSLY. This is
    the well-ordering / least-counterexample necessary condition
    written as a FINITE DECIDABLE TRIPLE over the corpus's real
    Nat/Bool objects (MIT 6.042: "**Invoke the well-ordering
    principle to select the minimum element c of C**"). Real proof
    from `K_next_fibre137` and `fibre_gain_eq136`. -/
theorem first_zero_iff_triple137 (z k : Nat) :
    halfCount131 z (k + 1) = 0 ↔
      (corr136 z k (H135 z k) = 0 ∧ gain135 z k = 0 ∧
        newHit135 z k = 0) := by
  have hn := K_next_fibre137 z k
  have hg := fibre_gain_eq136 z k (H135 z k)
  change gain135 z k = fibreGain136 z k (H135 z k) at hg
  constructor
  · intro h; omega
  · intro h; omega

/-- **HEADLINE 137.B''' (FIRST ZERO = TOTAL FLIP EVENT).**
    If the counter dies at k+1 and was alive at k, then the
    ENTIRE previous counter consisted of fibres that flip 1->0:
    `fibreFlip(k) = K(k) = loss(k)`, with `corr(k)=gain(k)=
    newHit(k)=0`. A minimal counterexample is therefore exactly a
    TOTAL-FLIP EVENT. Real proof from `K_curr_fibre137`,
    `K_next_fibre137`, `fibre_loss_eq136`, `fibre_gain_eq136`. -/
theorem first_zero_triple137 (z k : Nat)
    (h : halfCount131 z (k + 1) = 0) :
    corr136 z k (H135 z k) = 0 ∧ gain135 z k = 0 ∧
      newHit135 z k = 0 ∧
      fibreFlip136 z k (H135 z k) = halfCount131 z k := by
  have hn := K_next_fibre137 z k
  have hc := K_curr_fibre137 z k
  have hl := fibre_loss_eq136 z k (H135 z k)
  have hg := fibre_gain_eq136 z k (H135 z k)
  unfold fibreFlip136
  change loss135 z k = fibreLoss136 z k (H135 z k) at hl
  change gain135 z k = fibreGain136 z k (H135 z k) at hg
  omega

/-- **TWO-HIT BRIDGE.** The two-point correlation is bounded by
    BOTH adjacent counters; hence ONE double-hit fibre
    (`corr > 0`) certifies `K(k)>0` AND `K(k+1)>0` at once. This
    is the exact finite witness form of the Type-II input. -/
theorem double_hit_bridge137 (z k : Nat) :
    corr136 z k (H135 z k) ≤ halfCount131 z k ∧
    corr136 z k (H135 z k) ≤ halfCount131 z (k + 1) ∧
    (0 < corr136 z k (H135 z k) →
      0 < halfCount131 z k ∧ 0 < halfCount131 z (k + 1)) := by
  have hc := K_curr_fibre137 z k
  have hn := K_next_fibre137 z k
  omega

/-- The unbounded plateau predicate. -/
def Plateau137 (z : Nat) : Prop := ∀ k, 0 < halfCount131 z k

/-- **HEADLINE 137.B'''' (EXACT PLATEAU REDUCTION).**
    The UNBOUNDED statement `forall k, 0 < K(k)` is EQUIVALENT to
    one finite initial value plus the per-k positivity of
    `corr(k) + gain(k) + newHit(k)`, a FINITE DECIDABLE quantity
    at each k. This is a genuine reduction of the infinite
    statement to a per-instance finite check, not another bound:
    it is the corpus version of "**This reduces (3.2) to finitely
    many cases, which are computer-checked**" combined with the
    finite-witness shape of `first_zero_iff_triple137`. -/
theorem plateau_reduce137 (z : Nat) :
    Plateau137 z ↔ 0 < halfCount131 z 0 ∧
      (∀ k, 0 < corr136 z k (H135 z k) + gain135 z k +
        newHit135 z k) := by
  unfold Plateau137
  constructor
  · intro h
    constructor
    · exact h 0
    · intro k
      have hn := K_next_fibre137 z k
      have hg := fibre_gain_eq136 z k (H135 z k)
      change gain135 z k = fibreGain136 z k (H135 z k) at hg
      have hp := h (k + 1)
      omega
  · intro h k
    cases k with
    | zero => exact h.1
    | succ j =>
        have hn := K_next_fibre137 z j
        have hg := fibre_gain_eq136 z j (H135 z j)
        change gain135 z j = fibreGain136 z j (H135 z j) at hg
        have hp := h.2 j
        omega

/- ===== 137.C DYADIC BISECTION AND THE k-FREE FINITE SUPPORT ===== -/

/-- Powers of two, by structural recursion (no `Nat.pow`
    normalisation needed). -/
def pow2_137 : Nat -> Nat
  | 0 => 1
  | n + 1 => 2 * pow2_137 n

/-- n-fold ODD-PART index: `bisectIdx137 n k + 1 = 2^n (k+1)`.
    This is the corpus version of "**After passing n times to an
    even or odd part, each ray ... has the form alpha(2^n k+r)**". -/
def bisectIdx137 : Nat -> Nat -> Nat
  | 0, k => k
  | n + 1, k => 2 * bisectIdx137 n k + 1

/-- n-fold bisected AP modulus: `O136 z * 2^n`. -/
def bisectMod137 (z : Nat) : Nat -> Nat
  | 0 => O136 z
  | n + 1 => 2 * bisectMod137 z n

theorem bisectIdx_pow137 (n k : Nat) :
    bisectIdx137 n k + 1 = pow2_137 n * (k + 1) := by
  induction n with
  | zero => simp [bisectIdx137, pow2_137]
  | succ n ih =>
      simp only [bisectIdx137, pow2_137]
      rw [Nat.mul_assoc]
      rw [← ih]
      omega

theorem bisectMod_pow137 (z n : Nat) :
    bisectMod137 z n = O136 z * pow2_137 n := by
  induction n with
  | zero => simp [bisectMod137, pow2_137]
  | succ n ih =>
      simp only [bisectMod137, pow2_137]
      rw [ih]
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

/-- **HEADLINE 137.C (n-FOLD DYADIC BISECTION OF THE CRT POINT).**
    `crtPoint123 z (bisectIdx137 n k) = bisectMod137 z n * (k+1)`.
    Real proof from the definitional `crtPoint_eq_O136_136` and
    the two recursions above. NO analytic input. -/
theorem bisect_crt137 (z n k : Nat) :
    crtPoint123 z (bisectIdx137 n k) =
      bisectMod137 z n * (k + 1) := by
  rw [crtPoint_eq_O136_136]
  rw [bisectIdx_pow137]
  rw [bisectMod_pow137]
  simp [Nat.mul_assoc]

/-- **HEADLINE 137.C' (BISECTED AP FIBRE).** After n dyadic
    bisections the AP fibre is the prime indicator of the AP with
    modulus `bisectMod137 z n`. -/
theorem bisect_apTail137 (z n k q : Nat) :
    apTail136 z q (bisectIdx137 n k) =
      (if CoreAttack112.primeB (bisectMod137 z n * (k + 1) - q) =
          true then 1 else 0) := by
  unfold apTail136
  rw [bisectIdx_pow137]
  rw [bisectMod_pow137]
  simp [Nat.mul_assoc]

/-- **HEADLINE 137.C'' (n-FOLD SHADOW STABILITY).** For EVERY n,
    the admissibility projector on the complement of the bisected
    CRT point equals `adm134 z q`. Bisecting the index ANY number
    of times leaves the finite shadow EXACTLY unchanged. This is
    the corpus version of "**For 2^n > k1-k0 ... these rays are
    simple**" / "**by induction on the least n after which all
    rays are simple**": the shadow becomes simple IMMEDIATELY
    (n=0) and stays simple forever. Consequently the descent
    must be driven by `apTail136`, NOT by `adm134` -- which is
    exactly what `shadow_blind136` proved for n=0. Real proof:
    `adm_reflect134` at index `bisectIdx137 n k`. -/
theorem bisect_shadow_stable137 (z n k q : Nat) (hz : 2 ≤ z)
    (hq : q ≤ crtPoint123 z (bisectIdx137 n k)) :
    adm134 z (crtPoint123 z (bisectIdx137 n k) - q) =
      adm134 z q := by
  exact adm_reflect134 z (bisectIdx137 n k) q hz hq

/-- **HEADLINE 137.C''' (k-FREE NEW-WINDOW SHADOW).** In the new
    window `(H(k), H(k)+O]`, the admissibility of the complement
    at offset u is `adm134 z u`, INDEPENDENT of k. Hence the finite
    admissible support of `newHit135 z k` is ONE fixed finite set
    (the `phi(O)` admissible residues), for every k. This is the
    corpus version of "**the same w_n give the same bound for
    every A which agrees up to m**" / "**the same choice may be
    used for infinitely many A**". Real proof from
    `adm_reflect134` and `adm_period_gen134`. -/
theorem newWin_shadow_k_free137 (z k u : Nat) (hz : 2 ≤ z)
    (hu : H135 z k + u ≤ crtPoint123 z (k + 1)) :
    adm134 z (crtPoint123 z (k + 1) - (H135 z k + u)) =
      adm134 z u := by
  have hr := adm_reflect134 z (k + 1) (H135 z k + u) hz hu
  rw [hr]
  have hp := adm_period_gen134 z u (k + 1)
  unfold H135
  rw [Nat.add_comm (oddProd123 z * (k + 1)) u]
  exact hp

/-- **HEADLINE 137.C'''' (k-FREE FORCED ZEROS IN THE NEW WINDOW).**
    If u is NOT an admissible residue, the new-window position is
    a CRT-forced zero at EVERY k. Real proof from
    `adm_period_gen134` and `adm_forced_zero134`. -/
theorem newWin_forced_zero137 (z k u : Nat) (hz : 2 ≤ z)
    (hu : H135 z k + u ≤ crtPoint123 z (k + 1))
    (ha : adm134 z u = 0) :
    step129 (H135 z k + u) (crtPoint123 z (k + 1)) = 0 := by
  have hp := adm_period_gen134 z u (k + 1)
  have hq : adm134 z (H135 z k + u) = 0 := by
    unfold H135
    rw [Nat.add_comm (oddProd123 z * (k + 1)) u]
    rw [hp, ha]
  exact adm_forced_zero134 z (k + 1) (H135 z k + u) hz hu hq

/- ===== 137.D FRONTIER AND CERTIFICATES ===== -/

def Frontier137 : Prop :=
  (∀ z k, transfer135 z k = fibreHit136 z (k+1) (H135 z k)) ∧
  (∀ z k, halfCount131 z k =
      corr136 z k (H135 z k) + fibreLoss136 z k (H135 z k)) ∧
  (∀ z k, halfCount131 z (k+1) =
      corr136 z k (H135 z k) + fibreGain136 z k (H135 z k) +
        newHit135 z k) ∧
  (∀ z k t, corr136 z k t + fibreGain136 z k t =
      corr136 z (k+1) t + fibreLoss136 z (k+1) t) ∧
  (∀ z k, (halfCount131 z (k+1) < halfCount131 z k) ↔
      (loss135 z k > gain135 z k + newHit135 z k)) ∧
  (∀ z k, fibreFlip136 z k (H135 z k) = 0 →
      halfCount131 z k ≤ halfCount131 z (k+1)) ∧
  (∀ z k, halfCount131 z (k+1) = 0 ↔
      (corr136 z k (H135 z k) = 0 ∧ gain135 z k = 0 ∧
        newHit135 z k = 0)) ∧
  (∀ z k, corr136 z k (H135 z k) ≤ halfCount131 z k ∧
      corr136 z k (H135 z k) ≤ halfCount131 z (k+1)) ∧
  (∀ z, Plateau137 z ↔ 0 < halfCount131 z 0 ∧
      (∀ k, 0 < corr136 z k (H135 z k) + gain135 z k +
        newHit135 z k)) ∧
  (∀ z n k, crtPoint123 z (bisectIdx137 n k) =
      bisectMod137 z n * (k+1)) ∧
  (∀ z n k q, apTail136 z q (bisectIdx137 n k) =
      (if CoreAttack112.primeB (bisectMod137 z n * (k+1) - q) =
          true then 1 else 0)) ∧
  (∀ z n k q, 2 ≤ z → q ≤ crtPoint123 z (bisectIdx137 n k) →
      adm134 z (crtPoint123 z (bisectIdx137 n k) - q) =
        adm134 z q) ∧
  (∀ z k u, 2 ≤ z → H135 z k + u ≤ crtPoint123 z (k+1) →
      adm134 z (crtPoint123 z (k+1) - (H135 z k + u)) =
        adm134 z u) ∧
  (∀ z k u, 2 ≤ z → H135 z k + u ≤ crtPoint123 z (k+1) →
      adm134 z u = 0 →
        step129 (H135 z k + u) (crtPoint123 z (k+1)) = 0) ∧
  (admFib136 2 6 105 = admFib136 2 7 105 ∧
      fibreHit136 2 6 105 = 19 ∧ fibreHit136 2 7 105 = 16) ∧
  Frontier136 ∧ Frontier135 ∧ Frontier134 ∧ Frontier133 ∧
  Frontier132 ∧ Frontier131 ∧ Frontier130 ∧ Frontier129 ∧
  Frontier128 ∧ Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier137_compiles : Frontier137 := by
  exact ⟨transfer_fibre137, K_curr_fibre137, K_next_fibre137,
         corr_conservation137, monotone_defect_iff137,
         no_flip_transfer137, first_zero_iff_triple137,
         (fun z k => ⟨(double_hit_bridge137 z k).1,
                      (double_hit_bridge137 z k).2.1⟩),
         plateau_reduce137, bisect_crt137, bisect_apTail137,
         bisect_shadow_stable137, newWin_shadow_k_free137,
         newWin_forced_zero137,
         ⟨(shadow_blind_witness136).1,
          (shadow_blind_witness136).2.1,
          (shadow_blind_witness136).2.2.1⟩,
         frontier136_compiles, frontier135_compiles,
         frontier134_compiles, frontier133_compiles,
         frontier132_compiles, frontier131_compiles,
         frontier130_compiles, frontier129_compiles,
         frontier128_compiles, frontier127_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated (dr137/check.py,
    0 failures). -/
theorem local_certificate137 :
    pow2_137 3 = 8 ∧ bisectIdx137 3 2 = 23 ∧
    bisectMod137 2 3 = 240 ∧
    crtPoint123 2 23 = 720 ∧
    crtPoint123 2 (bisectIdx137 3 2) =
      bisectMod137 2 3 * (2 + 1) ∧
    halfCount131 2 6 = 19 ∧ halfCount131 2 7 = 18 ∧
    corr136 2 6 105 = 12 ∧
    fibreLoss136 2 6 105 = 7 ∧ fibreGain136 2 6 105 = 4 ∧
    fibreFlip136 2 6 105 = 11 ∧
    newHit135 2 6 = 2 ∧ loss135 2 6 = 7 ∧
    gain135 2 6 = 4 ∧
    corr136 2 6 105 + fibreGain136 2 6 105 +
      newHit135 2 6 = 18 ∧
    corr136 2 6 105 + fibreLoss136 2 6 105 = 19 ∧
    corr136 2 7 105 + fibreLoss136 2 7 105 = 16 ∧
    admFib136 2 6 105 = 56 ∧ admFib136 2 7 105 = 56 ∧
    (halfCount131 2 7 < halfCount131 2 6) ∧
    (loss135 2 6 > gain135 2 6 + newHit135 2 6) ∧
    (halfCount131 2 7 ≠ 0) ∧
    (corr136 2 6 105 ≠ 0 ∨ gain135 2 6 ≠ 0 ∨
      newHit135 2 6 ≠ 0) := by
  native_decide

def probe137 : List Nat :=
  [ pow2_137 3, bisectIdx137 3 2, bisectMod137 2 3,
    crtPoint123 2 23, halfCount131 2 6, halfCount131 2 7,
    corr136 2 6 105, fibreLoss136 2 6 105,
    fibreGain136 2 6 105, fibreFlip136 2 6 105,
    newHit135 2 6, loss135 2 6, gain135 2 6,
    corr136 2 7 105, fibreLoss136 2 7 105,
    admFib136 2 6 105, admFib136 2 7 105 ]

theorem probe137_value :
    probe137 = [8, 23, 240, 720, 19, 18, 12, 7, 4, 11, 2, 7, 4,
                10, 6, 56, 56] := by
  native_decide

end GoldbachATG.DescentBisection137
