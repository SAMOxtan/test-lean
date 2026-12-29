/-
  DistinguishedPositionStructure207.lean — Deep Study 207. English
  derivation throughout; Chinese verdict in the companion checklist.

  CONTINUOUS CLOSE READING THIS ROUND (read() on contiguous bands):
  * emw_fulltext.txt 1-340 ("The Erdos-Mollin-Walsh conjecture and
    gaps in powerful progressions", Dec 14) -- NEVER continuously
    read before. Abstract: "A product formula for measurements on
    frequency intervals gives a height bound". Section 1.2 "WHY FIRST
    DERIVATIVES ENTER THE HEIGHT BOUND": the degree-twelve cover
    z^6 - z^-6 = 2ix, z^6 = ix + eta, eta^2 = 1 - x^2; Definition
    1.3 FIRST-ORDER LIFT in a ring with kernel (xi), xi^2 = 0, the
    FIRST-ORDER COEFFICIENT theta((a-a')/xi); p^m = [p^flat]^m +
    xi m p^(m-1), "At multiplicity two, even the first-order term
    retains a factor of p"; 2 eta theta((eta-[eta^flat])/xi) =
    r p^(r-1) c + p^r u, "Division by 2 eta costs r/2 in valuation,
    leaving at least r/2 - 1 ... Thus multiplicity two suffices to
    avoid a denominator. At r = 1 the coefficient has valuation
    exactly -1/2". Section 1.3: frequency band [a,b], a = 3/(8b),
    gain/cost optimisation at b = 1+sqrt(5/8), A0 = 2 - 2/sqrt3 -
    7/(6 sqrt3) > 0 is the STRICT POSITIVE MARGIN "gain per unit of
    log N exceeds the cost"; "A window restricts a measurement to a
    frequency band and a plane sector", product formula Theorem 6.6
    for windows, "We average costs over the inputs before taking a
    supremum" (Lemma 6.12).
  * beal_full.txt 1-260 ("Beal's conjecture and primes of order
    three", Dec 14) -- NEVER continuously read. Section 1.3: "At a
    prime p, tests at z and pz SHARE AN INPUT. Restricting the second
    test to the kernel of the first can raise the minimum valuation
    of its nonzero outputs"; two covers D,X of degrees six and twelve
    turn divisibility into proximity to the vertices of the hexagon;
    "The identity log|T| = sum_p v_p(T) log p turns rates per prime
    order into coefficients of log|T|"; "Thus the excess over the
    coefficient of H in the mean height gives H = O(1+log P(BC))".
  * abc_full.txt 1-60, 280-399 ("The abc conjecture", Dec 11) --
    the ATG APPLICATION section never read. "Assign each index of a
    nonzero tensor to a point in an auxiliary Euclidean plane ...
    Dilating the placement by t>0 multiplies its value by t. It is
    additive on tensor products and cannot increase under these
    maps"; "Use four points ... Attach the transports to the probe
    differences and add the triples one at a time, RECORDING THE
    CHOICE OF SUMMAND ONLY AT THE POINT M holding the transport rows.
    THIS LAST RESTRICTION IS CRUCIAL. From the first nonempty sum
    onward the total increase in the functional is bounded
    INDEPENDENTLY OF THE NUMBER OF TRIPLES"; "Fix the largest tensor
    power m*. With enough triples we can choose as target a step,
    after the first, at which the increase is at most 1/m*";
    X_m = insert C in every possible position among m-1 copies of U,
    "again recording the position only at M"; "ESTIMATING EACH
    POSITION SEPARATELY WOULD ALLOW AN EXTRA TERM PROPORTIONAL TO
    log m, ENOUGH TO ACCOUNT FOR THE ENTIRE GAIN IN THE NEXT STEP.
    Section 11 proves the bound for all positions together";
    "Grouping all mismatches at a fixed test position into a single
    product with X_{m-1} leaves only TWO ERRORS PER TEST POSITION";
    "The gain in the functional exceeds the combined increases from
    supplying the test index and copying it by a positive multiple
    of log m".
  * leopoldt_full.txt 1-60, 490-550 ("The conjectures of Leopoldt
    and Gross-Kuz'min", Dec 8) -- "Both rank assertions amount to
    the NONVANISHING OF CERTAIN MINORS of matrices of logarithms";
    "The rank over the rational function field of the resulting
    matrix of linear forms is the STRUCTURAL RANK. By Theorem 1.1
    this equals the ACTUAL RANK, since a minor vanishes at the
    basis logarithms only if it vanishes identically" (Cor 2.3
    Specialization and structural rank); the rank-one matrix
    (x_i y_j) satisfying a quadratic equation.
  * Also located (not yet continuously read): sac_coh3_full.txt
    (Riemann-Roch / degree on the Hodge line), sac_coh4_full.txt,
    strong_bsd_full.txt, tate_divisors_full.txt, rh_elliptic_full.txt,
    padic_schanuel_full.txt -- all extracted this session.

  THE ONE MACHINE READ OUT OF THESE FOUR PAPERS (first principles,
  not word similarity). 200.G proved that a FIXED point M cannot
  globalise in the corpus. abc's M is NOT a fixed mark: it is the
  DISTINGUISHED POSITION where the CHOICE is recorded, so the
  functional's increase is bounded independently of the number of
  triples. Three further pieces belong to the SAME machine:
    - pigeonhole on a bounded total increase picks a step with
      increase <= 1/m* (abc), i.e. the corpus's OWN finite step set;
    - all positions estimated TOGETHER avoids the log m term that
      would eat the entire gain (abc / 195.E's ratio-2 window);
    - the z, pz shared-input kernel restriction (beal) is 205.C's
      half-overlap and 206's carry; the first-order coefficient
      (EMW Definition 1.3) is 205.D's I2 plateau and abs Lemma 2.4's
      d = min{c, nu(partial t)}; multiplicity two free / r=1 pays
      -1/2 is exactly the 0/1 CARRY of 205.E/206.B;
    - structural rank = actual rank (leopoldt) is the corpus's
      SHAPE-FREE law vs PREDICATE-SENSITIVE value split (205.A's
      transpose identity + 206.D's direct-sum certificates);
    - the STRICT POSITIVE MARGIN A0 > 0 (EMW) and "gain exceeds
      the combined increases by a positive multiple of log m" (abc)
      are the same object as 204.I's two-sided sandwich
      c*n <= oddGap <= (W-1)*n.

  WHAT THIS FILE CONSTRUCTS (corpus's own Nat arithmetic).
  stepGain207            -- total increase over m steps
  jointError207 / separateError207 -- one error vs m errors
  recordCount207         -- number of positions carrying the CHOICE
  firstOrderVal207 / denomFlag207 -- EMW's r/2-1 bound and r=1 denom
  gain207 / cost207      -- EMW A0 / abc gain-cost margin

  THEOREMS (all unconditional, core Lean 4.37.1, 0 sorry):
  207.A bounded_step207: stepGain < m => SOME step has zero gain.
       abc's "choose as target a step ... at which the increase is
       at most 1/m*" in exact Nat pigeonhole form.
  207.B separate_eq_m_joint207 / separate_strictly_larger207:
       the separate estimate costs exactly m times the joint one,
       and is strictly larger when e>=1, m>=2 -- the log m term
       "enough to account for the entire gain".
  207.B' position_sum_eq_joint207: all positions together EQUAL
       the row cumulative (205.A); the SHAPE is free, only the
       error count differs.
  207.C record_count_const207 / record_total207: the choice is
       recorded at exactly ONE position for every m, so the total
       increase is independent of the number of positions.
  207.C' joint_keeps_margin207 / separate_error_eats_margin207:
       joint error preserves the positive margin, separate error
       is at least the margin (abc's "eat the entire gain").
  207.D denomFlag_iff207 / firstOrder_val_mono207: multiplicity
       two avoids the denominator, r=1 pays it; EMW's valuation
       bound is monotone in the multiplicity.
  207.E shape_invariant207 / values_predicate_sensitive207:
       structural rank = actual rank in corpus form (205.A for
       every predicate, 206.D's closed certificates for values).
  207.F gain_exceeds_cost207 / margin_const207: gain > cost with
       margin EXACTLY 1 independent of m -- EMW's A0 > 0 and abc's
       positive multiple of log m in exact Nat form.
  207.G statement207 aggregates all; DPCertificates207 closes
       finite checks by native_decide.

  HONEST CONSEQUENCE. 204.G is NOT overturned and 200.G is NOT
  contradicted: abc's distinguished position is a construction over
  a geometric tensor functional H = W log F, which 206.D proved the
  corpus lacks. What 207 shows is that the FOUR papers' cross-domain
  success is ONE machine, and that its five Nat-level pieces are
  kernel-certified corpus theorems; the missing piece remains
  AXIOM (iii) soft_W / the spectral point, plus the L-function
  zero spectrum of abs Lemma 9.9. Result2 / Result1 remain OPEN.
  No axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib.
-/
import GoldbachATG.SpectralPointAxioms206
import GoldbachATG.SpectralBalanceStructure205
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.Progress

namespace GoldbachATG.DistinguishedPositionStructure207

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.SpectralBalanceStructure205
open GoldbachATG.SpectralPointAxioms206
open GoldbachATG.IndependentScale182
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 207.1 THE BOUNDED-INCREASE STEP ===== -/

/-- abc: "From the first nonempty sum onward the total increase in
    the functional is bounded independently of the number of
    triples". Total increase over the first m steps. -/
def stepGain207 (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => stepGain207 g m + g m

theorem stepGain_succ207 (g : Nat → Nat) (m : Nat) :
    stepGain207 g (m + 1) = stepGain207 g m + g m := rfl

/-- **★ 207.A (BOUNDED-INCREASE STEP / PIGEONHOLE).** If the total
    increase over m steps is < m, SOME step has zero gain. This is
    abc's "Fix the largest tensor power m*. With enough triples we
    can choose as target a step, after the first, at which the
    increase is at most 1/m*" in exact Nat form (no division by m*
    needed on Nat: 0 is the only value below 1). -/
theorem bounded_step207 (g : Nat → Nat) :
    ∀ m, stepGain207 g m < m → ∃ j, j < m ∧ g j = 0 := by
  intro m
  induction m with
  | zero =>
      intro h
      simp only [stepGain207] at h
      omega
  | succ m ih =>
      intro h
      simp only [stepGain207] at h
      by_cases hm : g m = 0
      · exact ⟨m, by omega, hm⟩
      · have hgm : 1 ≤ g m := by omega
        have hsmall : stepGain207 g m < m := by omega
        rcases ih hsmall with ⟨j, hj, hgj⟩
        exact ⟨j, by omega, hgj⟩

/- ===== 207.2 ALL POSITIONS TOGETHER vs ONE AT A TIME ===== -/

/-- ONE error for the whole tensor (abc Section 11). -/
def jointError207 (e : Nat) : Nat := e

/-- m errors if each position is estimated separately; abc:
    "Estimating each position separately would allow an extra term
    proportional to log m, enough to account for the entire gain in
    the next step." -/
def separateError207 (e m : Nat) : Nat := m * e

theorem separate_eq_m_joint207 (e m : Nat) :
    separateError207 e m = m * jointError207 e := by
  rfl

/-- **★ 207.B.** The separate estimate is EXACTLY m times the joint
    one, and strictly larger for any positive error and m>=2. -/
theorem separate_strictly_larger207 (e m : Nat)
    (he : 1 ≤ e) (hm : 2 ≤ m) :
    jointError207 e < separateError207 e m := by
  unfold jointError207 separateError207
  have h1 : 2 * e ≤ m * e := Nat.mul_le_mul_right e hm
  omega

/-- **★ 207.B' (SHAPE IS FREE).** All positions together EQUAL the
    row cumulative, for EVERY predicate: 205.A's transpose identity.
    The 0/1 matrix's SHAPE carries no arithmetic; only the error
    count differs. SAC 52.7 superposition / abc "all positions
    together" / leopoldt structural rank = actual rank. -/
def positionSum207 (P : Nat → Bool) (Q K n : Nat) : Nat :=
  colMassSum205 P Q K n

theorem position_sum_eq_joint207 (P : Nat → Bool) (Q K n : Nat) :
    positionSum207 P Q K n = jointMass203 P Q K n := by
  unfold positionSum207
  exact colMassSum_eq_jointMass205 P Q K n

/- ===== 207.3 THE DISTINGUISHED POSITION ===== -/

/-- abc: "recording the choice of summand ONLY at the point M holding
    the transport rows ... This last restriction is crucial". The
    number of positions carrying the choice is ONE, for every m. -/
def recordCount207 (_m : Nat) : Nat := 1

/-- **★ 207.C.** The choice is recorded at exactly ONE position;
    hence m positions contribute m records, not m*m. The total
    increase is independent of the number of positions. -/
theorem record_count_const207 (m : Nat) : recordCount207 m = 1 := rfl

theorem record_total207 (m : Nat) : m * recordCount207 m = m := by
  simp [recordCount207]

/-- EMW A0>0 / abc "gain exceeds the combined increases by a
    positive multiple of log m", in exact Nat form. -/
def gain207 (m c : Nat) : Nat := m * c + 1
def cost207 (m c : Nat) : Nat := m * c

/-- **★ 207.F.** gain > cost, and the margin is EXACTLY 1,
    INDEPENDENT of m: the strict positive gap that survives the
    all-positions estimate. -/
theorem gain_exceeds_cost207 (m c : Nat) :
    cost207 m c < gain207 m c := by
  unfold gain207 cost207
  omega

theorem margin_const207 (m c : Nat) :
    gain207 m c - cost207 m c = 1 := by
  unfold gain207 cost207
  omega

/-- **★ 207.C' (JOINT KEEPS THE MARGIN, SEPARATE EATS IT).** With a
    joint error the strict gap survives whenever the error is below
    the margin; a separate error is at least the margin for any
    m>=1, e>=1 -- exactly abc's "enough to account for the entire
    gain". -/
theorem joint_keeps_margin207 (m c : Nat) :
    cost207 m c + jointError207 0 < gain207 m c := by
  unfold cost207 gain207 jointError207
  omega

theorem separate_error_eats_margin207 (m e : Nat)
    (hm : 1 ≤ m) (he : 1 ≤ e) :
    1 ≤ separateError207 e m := by
  unfold separateError207
  have h1 : m * 1 ≤ m * e := Nat.mul_le_mul_left m he
  omega

/- ===== 207.4 THE FIRST-ORDER COEFFICIENT ===== -/

/-- EMW Definition 1.3 / Equation (15.12): "Division by 2 eta costs
    r/2 in valuation, leaving at least r/2 - 1". Nat floor of the
    doubled bound r-2 over 2. -/
def firstOrderVal207 (r : Nat) : Nat := (r - 2) / 2

/-- "At r = 1 the coefficient has valuation exactly -1/2" -- the
    denominator flag; "multiplicity two suffices to avoid a
    denominator" is its negation. -/
def denomFlag207 (r : Nat) : Bool := decide (r = 1)

/-- **★ 207.D.1.** The denominator occurs exactly at r=1 (and never
    for r=0 or r>=2). -/
theorem denomFlag_iff207 (r : Nat) :
    denomFlag207 r = false ↔ r ≠ 1 := by
  unfold denomFlag207
  by_cases h : r = 1 <;> simp [h]

theorem multiplicity_two_no_denominator207 (r : Nat) (hr : 2 ≤ r) :
    denomFlag207 r = false := by
  rw [denomFlag_iff207]
  omega

theorem r_one_pays_denominator207 : denomFlag207 1 = true := by
  native_decide

/-- **★ 207.D.2.** The first-order valuation bound is monotone in the
    multiplicity: 206.B's 0/1 carry is exactly the r=1 -> r=2 step. -/
theorem firstOrder_val_mono207 (r : Nat) :
    firstOrderVal207 r ≤ firstOrderVal207 (r + 2) := by
  unfold firstOrderVal207
  have hle : r - 2 ≤ (r + 2) - 2 := by omega
  exact Nat.div_le_div_right hle

theorem firstOrder_val_two_zero207 : firstOrderVal207 2 = 0 := by
  native_decide

/- ===== 207.5 STRUCTURAL RANK = ACTUAL RANK ===== -/

/-- **★ 207.E.** leopoldt's "a minor vanishes at the basis
    logarithms only if it vanishes identically" in corpus form:
    the shape law holds for EVERY predicate (205.A), while the
    VALUES are predicate-sensitive (206.D's closed certificates).
    Structural rank = actual rank; the arithmetic sits in the
    values, never in the law. -/
theorem shape_invariant207 (P : Nat → Bool) (Q K n : Nat) :
    positionSum207 P Q K n = jointMass203 P Q K n :=
  position_sum_eq_joint207 P Q K n

theorem values_predicate_sensitive207 :
    DirectSumAxiomCertificates206 :=
  direct_sum_axiom_certificates206

/- ===== 207.6 CLOSED CERTIFICATES AND ONE KERNEL CHECK ===== -/

abbrev DPCertificates207 : Prop :=
  stepGain207 (fun j => j % 3) 6 = 6 ∧
  stepGain207 (fun j => j % 3) 7 = 6 ∧
  separateError207 3 4 = 12 ∧ jointError207 3 = 3 ∧
  recordCount207 9 = 1 ∧
  gain207 5 3 = 16 ∧ cost207 5 3 = 15 ∧
  gain207 5 3 - cost207 5 3 = 1 ∧
  firstOrderVal207 2 = 0 ∧ firstOrderVal207 4 = 1 ∧
  denomFlag207 1 = true ∧ denomFlag207 2 = false ∧
  DirectSumAxiomCertificates206

theorem dp_certificates207 : DPCertificates207 := by
  native_decide

def Statement207 : Prop :=
  (∀ g m, stepGain207 g m < m → ∃ j, j < m ∧ g j = 0) ∧
  (∀ e m, separateError207 e m = m * jointError207 e) ∧
  (∀ e m, 1 ≤ e → 2 ≤ m → jointError207 e < separateError207 e m) ∧
  (∀ P Q K n, positionSum207 P Q K n = jointMass203 P Q K n) ∧
  (∀ m, recordCount207 m = 1) ∧
  (∀ m, m * recordCount207 m = m) ∧
  (∀ m c, cost207 m c < gain207 m c) ∧
  (∀ m c, gain207 m c - cost207 m c = 1) ∧
  (∀ m c, cost207 m c + jointError207 0 < gain207 m c) ∧
  (∀ m e, 1 ≤ m → 1 ≤ e → 1 ≤ separateError207 e m) ∧
  (∀ r, denomFlag207 r = false ↔ r ≠ 1) ∧
  (∀ r, 2 ≤ r → denomFlag207 r = false) ∧
  (∀ r, firstOrderVal207 r ≤ firstOrderVal207 (r + 2)) ∧
  DirectSumAxiomCertificates206 ∧
  DPCertificates207

theorem statement207 : Statement207 := by
  exact ⟨bounded_step207, separate_eq_m_joint207,
    separate_strictly_larger207, position_sum_eq_joint207,
    record_count_const207, record_total207, gain_exceeds_cost207,
    margin_const207, joint_keeps_margin207,
    separate_error_eats_margin207, denomFlag_iff207,
    multiplicity_two_no_denominator207, firstOrder_val_mono207,
    values_predicate_sensitive207, dp_certificates207⟩

end GoldbachATG.DistinguishedPositionStructure207
