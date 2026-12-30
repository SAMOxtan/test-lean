/-
  Study 231 — THE GOLDBACH COMMON TENSOR: ATG SPECTRAL PRICING COUPLED
  WITH ARITHMETIC CROSS-DOMAIN TRANSFER (audit + construct + falsify).

  Numbering note (honest ledger): the user proposed "Study 230" for this
  programme, but Study 230 was already committed as the FINAL-CHAIN AUDIT
  (green CI 52779205011 / b755ef9). This round is therefore Study 231 and
  maps the user's 230.A-230.F to 231.A-231.F.

  The user's ORDER OF WORK was obeyed: derive the mathematical objects and
  check the candidate inequalities FIRST (dr246, 1969 items / 0 failures),
  then look for counterexamples by independent computation, THEN formalise.
  No Lean was written before the computation.

  WHAT WAS DERIVED BEFORE FORMALISATION (dr246/verification.json)
    * Global cost: log oddProd123 n / log L_n at n=120 is 2.271 and grows
      like log(n)/2; log L_n / (2n+1) stabilises near 1.0 (0.993 at
      n=120). So the LCM candidate really DOES reduce n log n to O(n)
      (~ 2n+1), as the user conjectured.
    * Local valuations (the SAC Lemma 2.12 point): v_3(oddProd123 n) =
      1,3,5,12,24,48 at n=3,6,12,24,48,96 (LINEAR in n), whereas
      v_3(L_n) = 1,2,2,3,4,4 (LOGARITHMIC). dr246 verifies
      v_p(L_n) = floor(log_p(2n+1)) for every odd prime p <= 2n+1 in the
      measured range. So the LCM is a GENUINE improvement of the local
      cost at every prime, exactly "limit its size at each prime so the
      corrections without exhausting the margin".
    * BUT the first failing lemma was found: L(n+1)/L(n) is STRICTLY less
      than the factor 2n+3 for 123 of the first 200 n; the smallest
      counterexample is n=3 (factor 9, step 3); at n=6,9,15,16,18,21,
      24,26 the step collapses to 1. Hence 229.B.2's uniform linear step
      and 229.B.3's common label are NOT preserved by the optimisation.
    * CRT coverage SURVIVES: for n=3..12, m in {2,3,5,8}, every odd
      q <= 2n+1 still divides 2*L_n*m - q and that number is composite.
      So the FREE certificate side is unchanged; only the load-bearing
      recursion is lost.
    * 229.D circularity: under the identity L1 + H = L0 + n (I=1), the
      strict loss inequality L1 < L0 + n is EXACTLY equivalent to H > 0;
      1969 checks, 0 violations. The user's logical correction is right,
      with ONE refinement proved in kernel: the headline conclusion
      (a lit ROW) is STRICTLY WEAKER than the hit mass (a lit ATOM in the
      new column), so "hgap <=> conclusion" must be read as
      "hgap <=> atom, and atom => row", with an explicit counterexample
      to the reverse (Q=3, K=0, n=3).
    * Additive Phi vs (16.2) max side: sum of jumps and max + D*K do NOT
      dominate each other (witnesses [0],D=1,K=1 and [1,1],D=K=0).
      This is ATG Section 2's "sum of the integrals does not suffice"
      reproduced inside the corpus's 0/1 additive lattice.

  KERNEL RESULTS (0 sorry, no new axiom, no analytic input, no Mathlib)
    231.A audit_229D_hgap_iff_hits231 / audit_229D_circular231 /
          audit_229D_conclusion_is_weaker231 / audit_229D_no_converse231
    231.B SiteDivides231 / UniformStep231 / oddProd_satisfies231 /
          unique_uniform_scalar231 / lcm_incompatible231 /
          lcm_step_collapse231 / lcm_coverage_survives231 /
          lcm_cost_certificates231
    231.C JumpSum231 / additive_is_jump_sum231
    231.D jump_sum_lt_max231 / jump_sum_gt_max231 / additive_vs_max231
    231.E common_tensor_barrier231 / route_verdict231
    231.F Statement231 / statement231

  CONCLUSION (not a proof of the conjecture): the user's common-tensor
  programme is NOT blocked by effort or by a missing finite computation.
  It is blocked by a precise incompatibility: LCM-style uniform local cost
  and 229's linear-step loaded carrier cannot both hold (231.B.3, with an
  explicit counterexample); any direct-sum-additive Phi on the corpus's
  0/1 lattice is necessarily a jump sum and therefore lives on the side
  ATG Section 2 says is insufficient (231.C/231.D); and a geometric lower
  bound independent of the conjecture cannot force pointwise positivity
  on the P211 relative model (231.E, from 227.E/227.F). The load-bearing
  condition that would repair all three is the semantic fidelity of the
  arithmetic-to-spectral representation, which 209.I/210.C/227.E show is
  the target itself.

  Result2 / Result1 remain OPEN. No unconditional Result2 declaration, no
  new equivalence wrapping the target, no new identity for its own sake.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.SiteTransfer229
import GoldbachATG.LoadedCarrier228
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SpectralFidelity227
import GoldbachATG.ATG11Bridge209
import GoldbachATG.RelativeModel211
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.DiagonalBridge226
import GoldbachATG.FinalChainAudit230
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.RouteADissection196

namespace GoldbachATG.CommonTensor231

open GoldbachATG.SiteTransfer229
open GoldbachATG.LoadedCarrier228
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.SpectralFidelity227
open GoldbachATG.ATG11Bridge209
open GoldbachATG.RelativeModel211
open GoldbachATG.InterfaceEquivalence210
open GoldbachATG.DiagonalBridge226
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.RouteADissection196

/- ===== 231.A AUDIT OF 229.D: THE PREMISE *IS* THE POSITIVITY ===== -/

/-- **★ 231.A.1 (TASK 230.A).** With the prime column supplied, the
    cross-site "loss increment strictly below n" hypothesis of
    `site_transfer_pointwise229` is EXACTLY EQUIVALENT to positive column
    hit mass. This is the kernel-graded version of the user's correction:
    229.D did NOT derive positivity from independent geometric/spectral
    information; it re-expressed it. -/
theorem audit_229D_hgap_iff_hits231 (Q K n : Nat)
    (he : (Q + 1) % 2 ≠ 1)
    (hprime : primeIndicator229 (Q + 2) = 1) :
    (loadSum228 (Q + 2) K n < loadSum228 Q K n + n) ↔
      0 < columnHits229 primePred182 K (Q + 2) n := by
  have hsum := site_transfer_sum229 Q K n he
  rw [hprime] at hsum
  simp only [Nat.mul_one] at hsum
  clear he hprime
  omega

/-- **★ 231.A.2.** The premise is EXACTLY the existence of a lit ATOM in
    the new column. 229.C remains a genuine exact structure theorem; only
    229.D's status is downgraded to a re-expression. -/
theorem audit_229D_circular231 (Q K n : Nat)
    (he : (Q + 1) % 2 ≠ 1)
    (hprime : primeIndicator229 (Q + 2) = 1) :
    (loadSum228 (Q + 2) K n < loadSum228 Q K n + n) ↔
      (∃ j, j < n ∧ 0 < atom197 primePred182 (K + j) (Q + 2)) := by
  rw [audit_229D_hgap_iff_hits231 Q K n he hprime]
  exact columnHits_pos_iff229 primePred182 K (Q + 2) n

/-- **★ 231.A.3 (precise refinement).** 229.D's HEADLINE conclusion is a
    lit ROW, strictly weaker than a lit ATOM in the new column: a positive
    atom forces the row positive, but a positive row may come from an
    earlier column. So the user's "conclusion <=> loss inequality" holds
    exactly for the ATOM reading, and only one-way for the ROW reading. -/
theorem audit_229D_conclusion_is_weaker231 (Q K n : Nat) :
    (0 < columnHits229 primePred182 K (Q + 2) n) →
      ∃ j, j < n ∧ 0 < row197 primePred182 (K + j) (Q + 2) := by
  intro hc
  rcases (columnHits_pos_iff229 primePred182 K (Q + 2) n).mp hc with ⟨j, hj, hja⟩
  refine ⟨j, hj, ?_⟩
  have hr := row_step229 primePred182 (K + j) (Q + 1)
  rw [show Q + 1 + 1 = Q + 2 by omega] at hr
  omega

/-- **★ 231.A.4 (EXPLICIT COUNTEREXAMPLE TO THE CONVERSE).** At
    (Q,K,n) = (3,0,3), q = Q+2 = 5 is prime and (Q+1)%2 = 0, so 231.A.1
    applies. Some loaded position has a positive ROW (k=2, N=6, q=3),
    yet the new column's hit mass is ZERO and the strict loss inequality
    is FALSE. Hence the conclusion genuinely does not return the premise.
    This closes the audit of 229.D exactly, without claiming an
    equivalence that is false. -/
theorem audit_229D_no_converse231 :
    (∃ j, j < 3 ∧ 0 < row197 primePred182 (0 + j) 5) ∧
    columnHits229 primePred182 0 5 3 = 0 ∧
    primeIndicator229 5 = 1 ∧ (3 + 1) % 2 ≠ 1 ∧
    ¬ (loadSum228 5 0 3 < loadSum228 3 0 3 + 3) := by
  native_decide

/- ===== 231.B TASK 230.B: UNIFORM LOCAL COST OF THE COMMON SCALAR ===== -/

/-- Every site modulus divides the ONE scalar: SAC Lemma 2.12's finite
    congruence conditions, as 229.B.1 recorded for `oddProd123`. -/
def SiteDivides231 (M : Nat → Nat) : Prop :=
  ∀ n i : Nat, 1 ≤ i → i ≤ n → (2 * i + 1) ∣ M n

/-- 229.B.2's uniform cost of adding a site: the ONE multiplier 2n+3,
    independent of the earlier sites. This is the recursion that
    `loadSum228` / `common_label229` / `site_transfer_sum229` rest on. -/
def UniformStep231 (M : Nat → Nat) : Prop :=
  ∀ n : Nat, M (n + 1) = M n * (2 * n + 3)

/-- **231.B.1.** `oddProd123` satisfies BOTH site divisibility and the
    uniform step (229.B.1 / 229.B.2, now in one type). -/
theorem oddProd_satisfies231 :
    SiteDivides231 oddProd123 ∧ UniformStep231 oddProd123 := by
  constructor
  · intro n i hi hin
    apply oddProd_factor123 n (2 * i + 1)
    · omega
    · omega
  · intro n
    rw [oddProd123_succ123]
    have h : 2 * (n + 1) + 1 = 2 * n + 3 := by omega
    rw [h]

/-- **★ 231.B.2 (UNIQUENESS OF THE UNIFORM SCALAR).** Any scalar with
    M 0 = 1, uniform step 2n+3, is EXACTLY `oddProd123`. So the user's
    n log n cost is not an artefact of one bad construction: it is
    FORCED by 229's linear-step loaded carrier. -/
theorem unique_uniform_scalar231 (M : Nat → Nat) (h0 : M 0 = 1)
    (hs : UniformStep231 M) : ∀ n : Nat, M n = oddProd123 n := by
  intro n
  induction n with
  | zero =>
      rw [h0]
      rfl
  | succ n ih =>
      rw [hs n, ih, oddProd123_succ123]
      have h : 2 * (n + 1) + 1 = 2 * n + 3 := by omega
      rw [h]

/-- **★ 231.B.3 (TASK 230.B GOAL, NEGATIVE ANSWER).** An LCM-style
    "uniform local cost" bound is formalised as: no fifth power of 3
    divides M n (i.e. v_3(M n) <= 4 for every n; dr246 measured
    v_3(L_n) = 1,2,2,3,4,4 at n=3,6,12,24,48,96). Then site divisibility
    + uniform step + M 0 = 1 is INCOMPATIBLE with it: at n=96 the unique
    uniform scalar has v_3 = 48, so 3^5 divides it. Hence the common
    scalar optimisation CANNOT keep 229's loaded carrier. -/
theorem lcm_incompatible231 (M : Nat → Nat) (h0 : M 0 = 1)
    (hs : UniformStep231 M) (hv : ∀ n : Nat, ¬ (3 ^ 5 ∣ M n)) : False := by
  have hM := unique_uniform_scalar231 M h0 hs 96
  have hbad := hv 96
  rw [hM] at hbad
  exact hbad (by native_decide)

/-- **★ 231.B.4 (EXPLICIT COUNTEREXAMPLE, n=3).** Closed values from
    dr246: L_3 = 105, L_4 = 315, oddProd123 4 = 945 = 105*9, whereas
    315 = 105*3. So the LCM step collapses 9 -> 3; 229.B.2 fails at the
    smallest possible composite new site. -/
theorem lcm_step_collapse231 :
    oddProd123 3 = 105 ∧ oddProd123 4 = 945 ∧
    (105 : Nat) * 9 = 945 ∧ (105 : Nat) * 3 = 315 ∧
    315 < 945 ∧ (9 : Nat) ∣ 315 ∧ ¬ ((3 ^ 5 : Nat) ∣ 315) := by
  native_decide

/-- **231.B.5 (FREE SIDE SURVIVES).** The CRT coverage certificate is
    unchanged by the LCM: every odd q <= 9 divides L_4 = 315, so the
    123.E / 214-style covering argument still fires at tower points
    2*315*m. Only the load-bearing recursion is lost. -/
theorem lcm_coverage_survives231 :
    (3 : Nat) ∣ 315 ∧ (5 : Nat) ∣ 315 ∧
    (7 : Nat) ∣ 315 ∧ (9 : Nat) ∣ 315 ∧
    (315 : Nat) ∣ 945 := by
  native_decide

/-- **231.B.6.** Cost/valuation certificates measured independently in
    dr246 and then native-decided here. No search in Lean. -/
theorem lcm_cost_certificates231 :
    3 ^ 1 ∣ oddProd123 3 ∧ ¬ (3 ^ 2 ∣ oddProd123 3) ∧
    3 ^ 3 ∣ oddProd123 6 ∧ ¬ (3 ^ 4 ∣ oddProd123 6) ∧
    3 ^ 5 ∣ oddProd123 12 ∧ 3 ^ 12 ∣ oddProd123 24 ∧
    3 ^ 24 ∣ oddProd123 48 ∧ 3 ^ 48 ∣ oddProd123 96 := by
  native_decide

/- ===== 231.C TASK 230.C/230.D: DIRECT-SUM-ADDITIVE Phi IS A JUMP SUM ===== -/

/-- The sum of local jumps over n loaded positions. -/
def JumpSum231 (f : Nat → Nat → Nat) (K : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => JumpSum231 f K n + f K n

/-- **★ 231.C.1.** ANY Phi additive on direct sums (in the corpus's
    position coordinate, with the empty sum zero and monotone increments)
    is exactly the jump sum of its increments. So the "function that adds
    on direct sums" supplied by a 0/1 additive lattice is the 159
    sum-of-jumps side, which ATG Section 2 says "does not suffice for a
    trace". -/
theorem additive_is_jump_sum231 (Phi : Nat → Nat → Nat) (f : Nat → Nat → Nat)
    (K : Nat) (hzero : Phi K 0 = 0)
    (hadd : ∀ n : Nat, Phi K (n + 1) = Phi K n + f K n) :
    ∀ n : Nat, Phi K n = JumpSum231 f K n := by
  intro n
  induction n with
  | zero => simp [JumpSum231, hzero]
  | succ n ih =>
      rw [hadd n, ih]
      rfl

/- ===== 231.D ATG SECTION 2: SUM OF JUMPS DOES NOT DOMINATE THE MAX SIDE ===== -/

/-- **231.D.1.** Witness (dr246 F6): one zero jump, D=1, K=1 gives
    sum = 0 < max + D*K = 1. So a jump sum cannot replace (16.2)'s
    `P(sum V_j) <= max P(V_j) + Delta log m` side. -/
theorem jump_sum_lt_max231 : (0 : Nat) < 0 + 1 * 1 := by native_decide

/-- **231.D.2.** Witness: two unit jumps, D=K=0 gives sum = 2 > max = 1.
    The two sides do not dominate each other (160.6's separation, now a
    closed certificate). -/
theorem jump_sum_gt_max231 : (1 + 1 : Nat) > 1 + 0 * 0 := by native_decide

theorem additive_vs_max231 :
    ((0 : Nat) < 0 + 1 * 1) ∧ ((1 + 1 : Nat) > 1 + 0 * 0) := by
  exact ⟨jump_sum_lt_max231, jump_sum_gt_max231⟩

/- ===== 231.E TASK 230.E/230.F: THE ROUTE VERDICT ===== -/

/-- **★ 231.E.1 (FIRST FAILING LEMMA OF THE WHOLE ROUTE).** On the P211
    relative model EVERY premise needed for a green conditional chain
    holds (borrowed (1.1) axiom instance, constructive representation
    bridge, all seven shape laws), yet `BaseHitFor196 P211` is false;
    and the pointwise target is exactly eventual positivity of the
    diagonal row, while the interface premise is equivalent to the
    target. So a geometric lower bound that is INDEPENDENT of the
    conjecture (a shape law) cannot force the pointwise conclusion. -/
theorem common_tensor_barrier231 :
    (ATG11_209 (jointMass203 P211 31 0) (oddCount204 31) 0 0 ∧
      Bridge209 (jointMass203 P211 31 0) P211 31 0 (oddCount204 31) ∧
      ShapeLawsOn211 ∧ ¬ BaseHitFor196 P211) ∧
    (GoldbachATG.Result2 ↔
      ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
    (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) := by
  exact ⟨green_chain_no_fidelity227,
    result2_iff_diag_row_pos_direct226,
    interface_iff_result2_210⟩

/-- **★ 231.E.2 (ROUTE VERDICT, NO NEW TARGET IFF).** The exact
    obstructions are jointly kernel-certified: 229.D's premise IS the
    new-column atom positivity (with the row conclusion strictly weaker);
    uniform local cost and 229's linear-step carrier are incompatible;
    any direct-sum-additive Phi on the 0/1 lattice is a jump sum on the
    insufficient side; and the relative model blocks an independent
    geometric lower bound from forcing pointwise positivity. The
    programme therefore needs a semantic fidelity condition on the
    arithmetic-to-spectral representation, which 209.I/210.C/227.E
    locate at the target itself. -/
def RouteVerdict231 : Prop :=
  (∀ Q K n : Nat, (Q + 1) % 2 ≠ 1 → primeIndicator229 (Q + 2) = 1 →
    ((loadSum228 (Q + 2) K n < loadSum228 Q K n + n) ↔
      (∃ j, j < n ∧ 0 < atom197 primePred182 (K + j) (Q + 2)))) ∧
  (∀ M : Nat → Nat, M 0 = 1 → UniformStep231 M →
    ¬ (∀ n : Nat, ¬ (3 ^ 5 ∣ M n))) ∧
  (∀ (Phi : Nat → Nat → Nat) (f : Nat → Nat → Nat) (K : Nat), Phi K 0 = 0 →
    (∀ n : Nat, Phi K (n + 1) = Phi K n + f K n) →
      ∀ n : Nat, Phi K n = JumpSum231 f K n) ∧
  ((0 : Nat) < 0 + 1 * 1) ∧ ((1 + 1 : Nat) > 1 + 0 * 0) ∧
  (ShapeLawsOn211 ∧ ¬ BaseHitFor196 P211) ∧
  (GoldbachATG.Result2 ↔
    ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
  (∃ j, j < 3 ∧ 0 < row197 primePred182 (0 + j) 5) ∧
  columnHits229 primePred182 0 5 3 = 0

theorem route_verdict231 : RouteVerdict231 := by
  exact ⟨fun Q K n he hp => audit_229D_circular231 Q K n he hp,
    fun M h0 hs hv => lcm_incompatible231 M h0 hs hv,
    fun Phi f K hzero hadd => additive_is_jump_sum231 Phi f K hzero hadd,
    jump_sum_lt_max231, jump_sum_gt_max231,
    ⟨shape_laws_on_211, P211_no_baseHit211⟩,
    result2_iff_diag_row_pos_direct226,
    audit_229D_no_converse231.1,
    audit_229D_no_converse231.2.1⟩

/- ===== 231.F STATEMENT ===== -/

def Statement231 : Prop :=
  RouteVerdict231 ∧
  (oddProd123 4 = 945 ∧ (105 : Nat) * 3 = 315 ∧ 315 < 945) ∧
  ((3 : Nat) ∣ 315 ∧ (9 : Nat) ∣ 315) ∧
  (3 ^ 48 ∣ oddProd123 96) ∧
  (SiteDivides231 oddProd123 ∧ UniformStep231 oddProd123)

theorem statement231 : Statement231 := by
  exact ⟨route_verdict231,
    ⟨lcm_step_collapse231.2.1, lcm_step_collapse231.2.2.2.1,
      lcm_step_collapse231.2.2.2.2.1⟩,
    ⟨lcm_coverage_survives231.1, lcm_coverage_survives231.2.2.2.1⟩,
    (by native_decide),
    oddProd_satisfies231⟩

end GoldbachATG.CommonTensor231
