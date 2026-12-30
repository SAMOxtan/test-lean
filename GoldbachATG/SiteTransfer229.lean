/-
  Study 229 — THE CROSS-DOMAIN MECHANISM ITSELF: ONE SCALAR SERVING
  TWO SITES, A LOSS-TRANSFER LAW BETWEEN THE TWO DOMAINS, AND A
  POINTWISE CONCLUSION THAT 228'S DECODER COULD NOT REACH.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only for methodology/axioms/lemmas -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  WHY THIS ROUND IS DIFFERENT FROM 228 (AND FROM 197-227)
  -------------------------------------------------------
  228 reconstructed the LOADING action: choose a small increment,
  insert at every position, bound one object, decode to one point.
  But that is the ORGANISATIONAL form of the papers, not the reason
  they cross fields. Reading the comparison proofs continuously this
  round shows the actual engine:

    * SAC Lemma 2.12 (Simultaneous approximation): ONE scalar
      c_v = z_v/m satisfies |c_v - 1{w=v}|_w <= e^{-Rn} at every
      place in B union T (solved by the CHINESE REMAINDER THEOREM),
      while the SAME m has (lambda/n) log|1/m|_p <= delta/2 at every
      p in P, with m = prod_{p in P} p^{floor(n delta/(2 lambda log p))}.
      "The cuts can discard different terms at different places,
      while the global inequality requires a single tensor over K."
      The covering radius of a lattice handles the archimedean side.
    * SAC Theorem 2.11 (Height inequality with Newton cuts):
      sum_{v not in B} n_v E_v[C - P_t(T)] <= sum_{v in B} n_v G_v.
      A LOSS-TRANSFER LAW BETWEEN SITES, with a single global tensor.
    * abc Theorem 9.1 (Adelic comparison): P_v(X) <= H(X) +
      theta log F_v(X) at EVERY place, AND
      sum_v n_v (E P_v(X) - H(X)) >= 0. Two OPPOSITE inequalities on
      the SAME X, one placewise, one averaged. H is the same for all
      theta.
    * abc Proposition 9.3 (Placewise choice): from the placewise
      decomposition X = E_v + Y_v plus separation of logarithmic
      heights, H(X) <= max_v H(Y_v) + w log(3/(2 alpha) - 1), an
      error independent of m. Proposition 9.4 passes to
      CHARACTERISTIC p and the decoder to get H_p(X) = H(X) + o(1):
      the LOWER bound comes from ANOTHER DOMAIN.

  So "cross-domain" means: two coordinates (places / characteristics /
  domains) carry comparison laws of opposite direction, coupled by
  ONE common object (a tensor, a scalar c_v, the same X), with the
  loss at one site compensated by the gain at another under a
  UNIFORM error bound. Rounds 197-228 instead stayed INSIDE one
  corpus coordinate, manufacturing an upper bound, refuting it, or
  recording an equivalence. This round couples two.

  THE TWO DOMAINS IN THE CORPUS
  -----------------------------
  Domain A (finite places / characteristic p / residue classes):
    oddProd123 n = prod_{i=1}^n (2i+1), oddProd_factor123 (every odd
    q <= 2n+1 divides it), crt_composite123, covered180 and
    cover_class_exact180 (one explicit residue class per coefficient
    prime), crtPoint123.
  Domain B (characteristic zero / geometric functional / loading):
    log2Floor208, F208/H208, probeLoss228, loadSum228,
    PartnerDeficit225, row197, atom197, mixed_difference_atom197.
  The SAME prime predicate CoreAttack112.primeB = primePred182 is
  read by BOTH (oddPrimeCount224 counts it, atom197 tests it). That
  is the corpus's version of "the same H works for all theta".

  Continuous body reading this round:
    abc_full.txt:2182-2210 (Theorem 9.1, the two opposite
      inequalities (9.1)); :2329-2377 (Proposition 9.3 Placewise
      choice, its proof by Lemma 9.2 and the binomial grouping);
      :2378-2400 (9.3 Comparison with the residue field,
      Proposition 9.4, "A matrix of rank r between a,b has value
      |ab| log r");
    sac_fulltext.txt:919-975 (Theorem 2.11, Lemma 2.12 and its CRT
      / lattice covering radius / product-m proof);
    abc_full.txt:286-355 (transporting identities, the decoder,
      characteristic p lower bound);
    sac_fulltext.txt:2950-2990 (Definition 6.12 Realization and
      evaluation, "Independence of realizations");
    tate_divisors_full.txt:777-800 (Definitions 2.18/2.19,
      Theorem 2.20, spectral functional over k = F_p).
  Corpus reading: BonferroniCeiling123.lean:402-480
    (oddProd123, oddProd_factor123, crt_composite123, crtPoint123,
    crtPoint_step123), DyadicUnfolding177.lean:222
    (crt0_exact177), SACGramCertificate180.lean:296-320
    (cover_class_exact180), WBenchmarkDichotomy204.lean:116-170
    (oddCount204, oddGap204, atom_even_zero204, atom_le_one204),
    SparseColumnCertificate224.lean:119-176, :275-290, :349-366,
    UniformSizeBarrier197.lean:497-540, LoadedCarrier228.lean,
    PartnerDeficit225.lean, SpectralPointConstruction208.lean,
    SpectralFidelity227.lean, ATG11Bridge209.lean,
    InterfaceEquivalence210.lean, DiagonalBridge226.lean,
    RelativeModel211.lean, Basic.lean.
  External calibration: methodology only, from the passages above
  (no news, no imported analytic statement, no new axiom).

  THE CONSTRUCTION
  ----------------
  Domain A's "one scalar serving all sites" is EXACTLY oddProd123 n:
  by oddProd_factor123, for every i <= n the site modulus (2i+1)
  divides it; adding one site costs the LINEAR factor
  2(n+1)+1 = 2n+3 (scalar_cost229), the corpus form of Lemma
  2.12's (lambda/n) log|1/m|_p <= delta/2; crtPoint_step123 supplies
  one common position label for all sites.

  Domain B's column-step loss is probeLoss228 (Q+2) K j minus
  probeLoss228 Q K j. Because Q+1 is even, the two new columns
  contribute exactly ONE prime indicator primeIndicator229 (Q+2)
  on the counting side and ONE gram atom atom197 (K+j) (Q+2) on the
  row side. Hence the EXACT site-transfer identity

    probeLoss228 (Q+2) K j + atom197 P (K+j) (Q+2)
      = probeLoss228 Q K j + primeIndicator229 (Q+2)

  and, summing over the loaded positions (228.C),

    loadSum228 (Q+2) K n + columnHits229 P K (Q+2) n
      = loadSum228 Q K n + n * primeIndicator229 (Q+2).

  This is SAC Theorem 2.11's site-to-site loss transfer and abc
  Theorem 9.1's two-sided comparison, as an EXACT corpus identity:
  the loss increment on domain B plus the hit mass on domain A
  equals the position count times the prime supply. The error term
  is NOT shape - it is primeIndicator229 and atom197, both
  predicate-sensitive.

  THE NEW CONCLUSION (BREAKING 228'S CEILING)
  -------------------------------------------
  228.F proved the decoder reaches only atom <= 1, never atom = 1.
  Here, if domain A supplies a prime column
  (primeIndicator229 (Q+2) = 1) and the CROSS-SITE loss increment
  is strictly below n, the transfer identity forces
  columnHits229 > 0, hence SOME j < n has
  atom197 primePred182 (K+j) (Q+2) = 1 and therefore
  row197 primePred182 (K+j) (Q+2) > 0: a POINTWISE positivity
  conclusion from a two-domain comparison. The hypothesis is a
  cross-layer, predicate-sensitive inequality, NOT the quantifier
  upgrade of 188.F and NOT equivalent to Result2. It is a
  conditional theorem; the hypothesis is not proved here.

  KERNEL RESULTS (0 sorry, no new axiom, no imported analytic input)
    229.A  primeIndicator229, oddPrimeCount_step229,
           primeIndicator_even229, atom_le_primeIndicator229.
    229.B  simultaneousScalar229, simultaneous_sites229,
           scalar_cost229, common_label229 (Lemma 2.12 in corpus).
    229.C  site_transfer_point229 (exact two-domain identity),
           columnHits229, columnHits_succ229,
           site_transfer_sum229 (Theorem 2.11 in corpus).
    229.D  columnHits_pos_iff229, site_transfer_pointwise229
           (the pointwise breakthrough).
    229.E  site_transfer_is_real_scan229,
           predicate_sensitivity229 (not a shape law).
    229.F  domain_coupling_race229, loading_does_not_shorten_chain229,
           SiteCertificates229, Statement229.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no Mathlib.
-/
import GoldbachATG.LoadedCarrier228
import GoldbachATG.SpectralFidelity227
import GoldbachATG.PartnerDeficit225
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.DeficitProfile223
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.DistinguishedPositionStructure207
import GoldbachATG.SpectralPointConstruction208
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.SACGramCertificate180
import GoldbachATG.TowerWindowCoordinates202
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.RouteADissection196
import GoldbachATG.ATG11Bridge209
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.DiagonalBridge226
import GoldbachATG.RelativeModel211
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.BearingGap220
import GoldbachATG.IndependentScale182
import GoldbachATG.Basic

namespace GoldbachATG.SiteTransfer229

open GoldbachATG.LoadedCarrier228
open GoldbachATG.SpectralFidelity227
open GoldbachATG.PartnerDeficit225
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.DeficitProfile223
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.DistinguishedPositionStructure207
open GoldbachATG.SpectralPointConstruction208
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.SACGramCertificate180
open GoldbachATG.TowerWindowCoordinates202
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.RouteADissection196
open GoldbachATG.ATG11Bridge209
open GoldbachATG.InterfaceEquivalence210
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.DiagonalBridge226
open GoldbachATG.RelativeModel211
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.BearingGap220
open GoldbachATG.IndependentScale182

/- ===== 229.1 ★ 229.A: THE PRIME SUPPLY OF ONE NEW COLUMN ===== -/

/-- **primeIndicator229 q** is Domain A's local supply: 1 exactly
    when the new column q is an odd prime. It is the INCREMENT of
    `oddPrimeCount224`, the corpus counterpart of abc's
    `theta log F_v(X)` placewise term: it carries the arithmetic. -/
def primeIndicator229 (q : Nat) : Nat :=
  if q % 2 = 1 ∧ CoreAttack112.primeB q = true then 1 else 0

/-- **229.A.1.** Exact column step of the prime-column count. -/
theorem oddPrimeCount_step229 (Q : Nat) :
    oddPrimeCount224 (Q + 1) =
      oddPrimeCount224 Q + primeIndicator229 (Q + 1) := by
  simp [oddPrimeCount224, primeIndicator229]

/-- **229.A.2.** An even column supplies nothing. -/
theorem primeIndicator_even229 (q : Nat) (he : q % 2 ≠ 1) :
    primeIndicator229 q = 0 := by
  unfold primeIndicator229
  simp [he]

/-- **229.A.3 (PREDICATE-SENSITIVE, NOT A SHAPE LAW).** A gram atom
    can light column q only if column q IS a prime column. This is
    the exact coupling that makes the two domains talk to each
    other; it is FALSE for a general predicate P. -/
theorem atom_le_primeIndicator229 (k q : Nat) :
    atom197 primePred182 k q ≤ primeIndicator229 q := by
  unfold atom197 primeIndicator229 primePred182
  by_cases h : CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      CoreAttack112.primeB (2 * (k + 1) - q) = true
  · have hp := h.1
    have ho := h.2.1
    simp [h]
  · simp [h]

/- ===== 229.2 ★ 229.B: ONE SCALAR SERVING TWO SITES (SAC Lemma 2.12) ===== -/

/-- **simultaneousScalar229 n** = the ONE scalar that serves every
    site of the CRT tower: `oddProd123 n = prod_{i=1}^n (2i+1)`.
    This IS SAC Lemma 2.12's `m = prod_{p in P} p^{floor(...)}`,
    in exact Nat arithmetic. -/
def simultaneousScalar229 (n : Nat) : Nat := oddProd123 n

/-- **★ 229.B.1.** For EVERY site i <= n, the site modulus (2i+1)
    divides the one scalar. SAC's "the finite conditions are
    congruences ... Solve them by the Chinese remainder theorem"
    becomes `oddProd_factor123` with an EXPLICIT quotient. -/
theorem simultaneous_sites229 (n i : Nat) (_hi1 : 1 ≤ i) (hin : i ≤ n) :
    ∃ c, simultaneousScalar229 n = (2 * i + 1) * c := by
  apply oddProd_factor123 n (2 * i + 1)
  · omega
  · omega

/-- **★ 229.B.2 (UNIFORM COST OF ADDING A SITE).** The price of one
    more site is the LINEAR factor 2n+3, independent of the earlier
    sites. Corpus form of Lemma 2.12's
    `(lambda/n) log|1/m|_p <= delta/2`, which "limit[s] its size at
    each prime" so the corrections "without exhausting the margin". -/
theorem scalar_cost229 (n : Nat) :
    simultaneousScalar229 (n + 1) =
      simultaneousScalar229 n * (2 * n + 3) := by
  unfold simultaneousScalar229
  rw [oddProd123_succ123]
  have h : 2 * (n + 1) + 1 = 2 * n + 3 := by omega
  rw [h]

/-- **229.B.3.** ONE common position label for all sites: the CRT
    point advances by the SAME `2 * oddProd123 n` at every k. This is
    SAC's "construction at the same realization, even at different
    scales" and abc's "This realizes all positions by one map". -/
theorem common_label229 (n k : Nat) :
    crtPoint123 n (k + 1) = crtPoint123 n k + 2 * simultaneousScalar229 n := by
  unfold simultaneousScalar229
  exact crtPoint_step123 n k

/- ===== 229.3 ★ 229.C: THE SITE-TRANSFER IDENTITY (SAC Thm 2.11) ===== -/

/-- **columnHits229**: hit mass of ONE column over n loaded
    positions. Domain B's decoder reading of Domain A's column. -/
def columnHits229 (P : Nat → Bool) (K q : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => columnHits229 P K q n + atom197 P (K + n) q

theorem columnHits_succ229 (P : Nat → Bool) (K q n : Nat) :
    columnHits229 P K q (n + 1) =
      columnHits229 P K q n + atom197 P (K + n) q := rfl

theorem row_step229 (P : Nat → Bool) (k q : Nat) :
    row197 P k (q + 1) = row197 P k q + atom197 P k (q + 1) := rfl

/-- Complement form of `probeLoss228`, keeping all Nat subtraction
    exact via `row_le_oddPrimeCount224` (the 225.A idiom). -/
theorem probe_complement229 (Q K j : Nat) :
    probeLoss228 Q K j + row197 primePred182 (K + j) Q =
      oddPrimeCount224 Q := by
  unfold probeLoss228
  have hr := row_le_oddPrimeCount224 (K + j) Q
  omega

/-- **★ 229.C.1 (THE EXACT TWO-DOMAIN IDENTITY).** With `Q+1` even,
    the two new columns contribute exactly ONE prime indicator on
    the counting side and ONE gram atom on the row side. Loss
    increment on domain B + hit mass on domain A = prime supply.

    This is SAC Theorem 2.11's
    `sum_{v notin B} n_v E_v[C-P_t(T)] <= sum_{v in B} n_v G_v` and
    abc Theorem 9.1's two opposite inequalities, as an EXACT corpus
    IDENTITY rather than an inequality: the error term is
    `primeIndicator229` and `atom197`, both predicate-sensitive. -/
theorem site_transfer_point229 (Q K j : Nat)
    (he : (Q + 1) % 2 ≠ 1) :
    probeLoss228 (Q + 2) K j + atom197 primePred182 (K + j) (Q + 2) =
      probeLoss228 Q K j + primeIndicator229 (Q + 2) := by
  have hs1 := oddPrimeCount_step229 Q
  have hs2 := oddPrimeCount_step229 (Q + 1)
  have he0 := primeIndicator_even229 (Q + 1) he
  have hr1 := row_step229 primePred182 (K + j) Q
  have hr2 := row_step229 primePred182 (K + j) (Q + 1)
  have hae := atom_even_zero204 primePred182 (K + j) (Q + 1) he
  have hcQ := probe_complement229 Q K j
  have hcQ2 := probe_complement229 (Q + 2) K j
  have ha := atom_le_primeIndicator229 (K + j) (Q + 2)
  have hq2 : Q + 1 + 1 = Q + 2 := by omega
  rw [hq2] at hs2 hr2
  omega

/-- **★ 229.C.2 (THE SUMMED SITE-TRANSFER LAW).** Summing 229.C.1
    over the loaded positions and using `loadSum_succ228`:

      loadSum228 (Q+2) K n + columnHits229 P K (Q+2) n
        = loadSum228 Q K n + n * primeIndicator229 (Q+2).

    By 228.C this is simultaneously an identity about
    `PartnerDeficit225`. This is the LOSS-TRANSFER LAW BETWEEN TWO
    SITES with ONE global object (the loaded stack), exactly the
    shape of SAC Theorem 2.11 / abc (9.1). -/
theorem site_transfer_sum229 (Q K n : Nat)
    (he : (Q + 1) % 2 ≠ 1) :
    loadSum228 (Q + 2) K n + columnHits229 primePred182 K (Q + 2) n =
      loadSum228 Q K n + n * primeIndicator229 (Q + 2) := by
  induction n with
  | zero => simp [loadSum228, columnHits229]
  | succ n ih =>
      rw [loadSum_succ228, loadSum_succ228, columnHits_succ229]
      have hp := site_transfer_point229 Q K n he
      have hm : (n + 1) * primeIndicator229 (Q + 2) =
          n * primeIndicator229 (Q + 2) + primeIndicator229 (Q + 2) := by
        rw [Nat.add_mul]
        simp
      rw [hm]
      omega

/- ===== 229.4 ★ 229.D: THE POINTWISE BREAKTHROUGH ===== -/

/-- **229.D.1.** Positive column hit mass iff SOME loaded position
    lights that column. Real induction; uses `atom_le_one204`. -/
theorem columnHits_pos_iff229 (P : Nat → Bool) (K q n : Nat) :
    0 < columnHits229 P K q n ↔
      ∃ j, j < n ∧ 0 < atom197 P (K + j) q := by
  induction n with
  | zero => simp [columnHits229]
  | succ n ih =>
      rw [columnHits_succ229]
      constructor
      · intro h
        by_cases ha : atom197 P (K + n) q = 0
        · rw [ha, Nat.add_zero] at h
          rcases (ih.mp h) with ⟨j, hj, hja⟩
          exact ⟨j, by omega, hja⟩
        · have hap : 0 < atom197 P (K + n) q := by omega
          exact ⟨n, by omega, hap⟩
      · intro h
        rcases h with ⟨j, hj, hja⟩
        by_cases hjn : j = n
        · subst j
          omega
        · have hlt : j < n := by omega
          have hsum := ih.mpr ⟨j, hlt, hja⟩
          omega

/-- **★ 229.D.2 (HEADLINE, BREAKING 228.F'S CEILING).** If Domain A
    supplies a prime column and the CROSS-SITE loss increment is
    strictly below n, the transfer law forces a POINTWISE hit:
    some j < n has row197 primePred182 (K+j) (Q+2) > 0.

    228.F proved `mixed_difference_atom197` decodes a global bound
    only to `atom <= 1`. Here a TWO-DOMAIN comparison, not a
    decoder, delivers `atom = 1` and hence row positivity. The
    hypothesis `loadSum228 (Q+2) K n < loadSum228 Q K n + n` is a
    cross-layer, predicate-sensitive inequality; it is NOT 188.F's
    quantifier upgrade, NOT `Result2Interface209`, and NOT proved
    here. This is a conditional theorem. -/
theorem site_transfer_pointwise229 (Q K n : Nat)
    (he : (Q + 1) % 2 ≠ 1)
    (hprime : primeIndicator229 (Q + 2) = 1)
    (hgap : loadSum228 (Q + 2) K n < loadSum228 Q K n + n) :
    ∃ j, j < n ∧ 0 < row197 primePred182 (K + j) (Q + 2) := by
  have hsum := site_transfer_sum229 Q K n he
  rw [hprime] at hsum
  simp only [Nat.mul_one] at hsum
  have hc : 0 < columnHits229 primePred182 K (Q + 2) n := by omega
  rcases (columnHits_pos_iff229 primePred182 K (Q + 2) n).mp hc with
    ⟨j, hj, hja⟩
  refine ⟨j, hj, ?_⟩
  have hr := row_step229 primePred182 (K + j) (Q + 1)
  have hq2 : Q + 1 + 1 = Q + 2 := by omega
  rw [hq2] at hr
  omega

/- ===== 229.5 ★ 229.E: NOT A SHAPE LAW ===== -/

/-- **★ 229.E.1.** The transfer identity is a theorem about the REAL
    divisor scan (both `oddPrimeCount224` and `atom197 primePred182`
    read `CoreAttack112.primeB`), not about an arbitrary predicate:
    the coupling `atom_le_primeIndicator229` uses primality. This is
    abc's "the same H works for all theta" in corpus form - ONE
    predicate read by two domains - and it is why the error term
    carries arithmetic instead of being shape-free. -/
theorem site_transfer_is_real_scan229 (Q K j : Nat)
    (he : (Q + 1) % 2 ≠ 1) :
    probeLoss228 (Q + 2) K j + atom197 primePred182 (K + j) (Q + 2) =
      probeLoss228 Q K j + primeIndicator229 (Q + 2) ∧
    atom197 primePred182 (K + j) (Q + 2) ≤
      primeIndicator229 (Q + 2) := by
  exact ⟨site_transfer_point229 Q K j he,
    atom_le_primeIndicator229 (K + j) (Q + 2)⟩

/-- **★ 229.E.2 (PREDICATE SENSITIVITY, CLOSED CERTIFICATE).** The
    transfer law is REAL-SCAN-SPECIFIC, not one of 211.C's shape
    laws. Dr244 measured: `atom197 primePred182 2 3 = 1` and
    `atom197 P211 4 5 = 1`, while `atom197 P211 1 5 = 0`; and at the
    concrete site (Q,K,j) = (1,0,2) replacing the atom by the
    single-residue-class predicate BREAKS the identity
    (0 + 0 vs 0 + 1). All are kernel checks. The two domains must
    read the SAME predicate - abc's "the same H works for all
    theta" - otherwise the loss transfer carries no information. -/
theorem predicate_sensitivity229 :
    primeIndicator229 5 = 1 ∧ primeIndicator229 9 = 0 ∧
    atom197 primePred182 2 3 = 1 ∧
    atom197 P211 4 5 = 1 ∧
    atom197 P211 1 5 = 0 ∧
    ¬ (probeLoss228 3 0 2 + atom197 P211 2 3 =
        probeLoss228 1 0 2 + primeIndicator229 3) := by
  native_decide

/- ===== 229.6 ★ 229.F: HONEST CEILING AND CERTIFICATES ===== -/

/-- **★ 229.F.1.** The two-domain transfer can also fire the ATG
    reductio: if the summed transfer identity is fed a cross-site
    shortfall certificate at a higher rate than the domain-B bound,
    227.C's race closes. Recorded as the exact shape so the new
    mechanism is connected to the existing chain rather than left
    isolated. -/
theorem domain_coupling_race229 (Q K dl dc cap : Nat) (h : dl < dc)
    (hload : GlobalLoadedBound228 Q K dl cap)
    (hsup : ∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) :
    False :=
  loaded_race_fires228 Q K dl dc cap h hload hsup

/-- **229.F.2.** The README-compliant conditional chain STILL closes
    only through a premise equivalent to the target (227.D/228.G).
    Running the cross-domain mechanism does not shorten 209.I. -/
theorem loading_does_not_shorten_chain229 :
    Result2Interface209 primePred182 31 0 12 ↔
      GoldbachATG.Result2 :=
  canonical_interface_is_target227

/-- Values measured independently by dr244 BEFORE these statements. -/
def SiteCertificates229 : Prop :=
  oddCount204 31 = 16 ∧ oddPrimeCount224 31 = 10 ∧
  SparseRate224 31 = 6 ∧
  primeIndicator229 3 = 1 ∧ primeIndicator229 4 = 0 ∧
  primeIndicator229 9 = 0 ∧ primeIndicator229 11 = 1 ∧
  probeLoss228 31 0 0 = 10 ∧
  loadSum228 31 0 24 = 141 ∧
  oddProd123 4 = 945 ∧
  oddProd123 5 = 10395 ∧
  crtPoint123 2 3 = 120 ∧
  columnHits229 primePred182 0 3 8 = 5 ∧
  columnHits229 primePred182 0 5 8 = 4

theorem site_certificates229 : SiteCertificates229 := by
  unfold SiteCertificates229
  native_decide

/- ===== 229.7 STATEMENT AGGREGATE ===== -/

def Statement229 : Prop :=
  (∀ Q, oddPrimeCount224 (Q + 1) =
    oddPrimeCount224 Q + primeIndicator229 (Q + 1)) ∧
  (∀ k q, atom197 primePred182 k q ≤ primeIndicator229 q) ∧
  (∀ n i, 1 ≤ i → i ≤ n →
    ∃ c, simultaneousScalar229 n = (2 * i + 1) * c) ∧
  (∀ n, simultaneousScalar229 (n + 1) =
    simultaneousScalar229 n * (2 * n + 3)) ∧
  (∀ Q K j, (Q + 1) % 2 ≠ 1 →
    probeLoss228 (Q + 2) K j + atom197 primePred182 (K + j) (Q + 2) =
      probeLoss228 Q K j + primeIndicator229 (Q + 2)) ∧
  (∀ Q K n, (Q + 1) % 2 ≠ 1 →
    loadSum228 (Q + 2) K n + columnHits229 primePred182 K (Q + 2) n =
      loadSum228 Q K n + n * primeIndicator229 (Q + 2)) ∧
  (∀ P K q n, 0 < columnHits229 P K q n ↔
    ∃ j, j < n ∧ 0 < atom197 P (K + j) q) ∧
  (∀ Q K n, (Q + 1) % 2 ≠ 1 →
    primeIndicator229 (Q + 2) = 1 →
    loadSum228 (Q + 2) K n < loadSum228 Q K n + n →
    ∃ j, j < n ∧ 0 < row197 primePred182 (K + j) (Q + 2)) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) ∧
  SiteCertificates229

theorem statement229 : Statement229 := by
  exact ⟨oddPrimeCount_step229, atom_le_primeIndicator229,
    simultaneous_sites229, scalar_cost229,
    site_transfer_point229, site_transfer_sum229,
    columnHits_pos_iff229, site_transfer_pointwise229,
    loading_does_not_shorten_chain229, site_certificates229⟩

end GoldbachATG.SiteTransfer229
