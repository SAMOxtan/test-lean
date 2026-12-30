/-
  Study 225 — THE PARTNER-DEFICIT DECOMPOSITION: AN EXACT SEPARATION
  OF SHAPE FROM GOLDBACH INFORMATION, AND THE TARGET AS AN EVENTUAL
  FAILURE OF A DIAGONAL MAXIMUM.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only for methodology/axioms/lemmas -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  WHY THIS ROUND MOVES (NOT ANOTHER 223/224 RESTATEMENT)
  ------------------------------------------------------
  223 reduced the missing (1.1) stability input to the boundedness of
  ONE monotone Nat sequence (DeficitUpTo223); 224 produced an
  UNCONDITIONAL certificate at the sparsity rate c(Q) = #dead odd
  columns, proved c(Q) unbounded, and refuted stability for lam<c(Q).
  Both rounds still treated oddGap204 as one opaque walk. Repeating
  their conclusions in new words would be exactly the "small
  increment" failure mode.

  This round SPLITS the walk exactly. Because
      oddCount204 Q = oddPrimeCount224 Q + compositeColCount224 Q
  and row197 primePred182 k Q <= oddPrimeCount224 Q (224.C), every
  increment of the shortfall walk decomposes as
      W - row = c(Q) + (s(Q) - row),
  where s(Q) := oddPrimeCount224 Q. The first term is SHAPE-FREE
  (column sparsity, already decided by 224); the second is the
  PARTNER DEFICIT: the number of prime columns whose partner
  2*(k+1)-q failed to be prime. This is the predicate-specific
  coefficient information, isolated in ONE monotone Nat walk.

  Continuous body reading of the local corpus:
    SparseColumnCertificate224.lean (oddPrimeCount224,
      compositeColCount224, SparseRate224, count_split224,
      sparse_rate_eq_composite224, row_le_oddPrimeCount224,
      certificate_side_sparsity224, no_uniform_loss_density224);
    DeficitProfile223.lean (oddGap_succ223, oddGap_cocycle223,
      DeficitUpTo223, stability_iff_bounded_deficit223,
      certificate_iff_zero_slack223,
      certificate_forces_linear_deficit223,
      bounded_deficit_offset_invariant223, deficit_prefix223);
    WBenchmarkDichotomy204.lean:116-140, :169-243 (oddCount204,
      oddGap204, atom_le_one204, row_le_odd204, oddGap_partition204);
    UniformSizeBarrier197.lean:497-523 (atom197, row197, cum197);
    ATG11Bridge209.lean:74-133, :167-260 (DensityStability209,
      CertificateSide209, atg_contradiction209,
      Result2Interface209, result2_of_corpus_atg11_209);
    CrossFibreCoupling183.lean:122-151 (residualAt183, residual183,
      residual183_eq_halfCount183);
    SACPlatformCertificate179.lean:296-318 (BaseHit179,
      result2_iff_sac_certificate179);
    PrerequisiteClosure199.lean:134-147 (uniformColumns_iff_baseHit199,
      uniformColumns_iff_result2_199);
    ColumnCertificate198.lean:224-275 (UniformColumns198);
    InterfaceEquivalence210.lean:63-93 (interface_iff_result2_210);
    RankContraction131.lean:263 (halfCount131);
    BonferroniCeiling123.lean:402-468 (oddProd123, crtPoint123);
    IndependentScale182.lean:144 (primePred182 = primeB).
  Methodology calibration from the papers already read in 220-224
  (no new import, no news): Feng arXiv:2612.21913 (tangent gap =
  excess expected log loss; "expected loss of at least a at places
  of total weight rho forces rho a <= lambda h_F(T)"), ATG Thm
  8.1/6.1, Zenodo 25135691 (carry process / dependent columns),
  Eto arXiv:2612.39031 ("division by the number of copies").
  The decomposition is the corpus analogue of splitting an adelic
  height into a shape term and an arithmetic term; the partner
  deficit is the "several coefficients considered together" loss
  of Feng's remark, now an exact Nat walk.

  KERNEL RESULTS (0 sorry, no new axiom, no analytic input imported)
    225.A  PartnerDeficit225, partner_deficit_succ225,
           gap_decomposition225: gap = c(Q)*n + PD(n) EXACTLY.
    225.B  partner_deficit_cocycle225, partner_deficit_mono225,
           partner_deficit_le_s_n225.
    225.C  certificate_rate_partner_duality225: a certificate at
           rate c(Q)+d IFF d*n <= PD(n) for every n.
    225.D  stability_rate_partner_duality225: stability at
           rate c(Q)+d, cap IFF PD(n) <= d*n + cap for every n.
           BOTH sides of 209's race are now statements about ONE walk.
    225.E  partner_race225 / race_via_partner_duality225:
           dl < dc, a lower rate-dc bound and an upper rate-dl bound
           on the SAME PD are contradictory at n = cap+1.
    225.F  residualAt_eq_row_aux225 / residual183_eq_row197_225:
           residual183 P k = row197 P k (k+1) for EVERY predicate.
           A new shape-free kernel identity.
    225.G  DiagPartnerDeficit225, diag_deficit_lt_s_iff_row_pos225.
    225.H  result2_iff_eventual_row_pos225 and
           result2_iff_diag_partner_deficit225: THE TARGET IS EXACTLY
           the eventual failure of the diagonal partner deficit to
           attain its shape maximum s(k+1). An EQUIVALENCE, not a proof.
    225.I  PartnerCertificates225 (native_decided), Statement225.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.DeficitProfile223
import GoldbachATG.ATG11Bridge209
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112

namespace GoldbachATG.PartnerDeficit225

open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.DeficitProfile223
open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198

/- ===== 225.1 225.A: THE EXACT DECOMPOSITION ===== -/

/-- The PARTNER DEFICIT walk: cumulative number of prime columns whose
    partner failed, over n consecutive rows starting at offset K.
    Well-defined for every predicate (Nat subtraction is truncated);
    the interpretation needs row <= s(Q), proved for primePred182
    in 224.C. -/
def PartnerDeficit225 (P : Nat → Bool) (Q K : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => PartnerDeficit225 P Q K n +
      (oddPrimeCount224 Q - row197 P (K + n) Q)

theorem partner_deficit_succ225 (P : Nat → Bool) (Q K n : Nat) :
    PartnerDeficit225 P Q K (n + 1) =
      PartnerDeficit225 P Q K n +
        (oddPrimeCount224 Q - row197 P (K + n) Q) := by
  rfl

/-- **★ 225.A (HEADLINE DECOMPOSITION).** The shortfall walk splits
    EXACTLY into the shape-free sparsity term and the partner deficit:
      oddGap204 primePred182 Q K n = SparseRate224 Q * n + PD(n).
    Proof by induction on n from oddGap_succ223, the exact count
    split 224.A and the column bound 224.C. No analytic input. -/
theorem gap_decomposition225 (Q K n : Nat) :
    oddGap204 primePred182 Q K n =
      SparseRate224 Q * n + PartnerDeficit225 primePred182 Q K n := by
  induction n with
  | zero => simp [oddGap204, PartnerDeficit225]
  | succ n ih =>
      rw [oddGap_succ223, partner_deficit_succ225, ih]
      have hsplit := count_split224 Q
      have hc := sparse_rate_eq_composite224 Q
      have hr := row_le_oddPrimeCount224 (K + n) Q
      have hsubW : oddCount204 Q - row197 primePred182 (K + n) Q +
          row197 primePred182 (K + n) Q = oddCount204 Q := by omega
      have hsubs : oddPrimeCount224 Q - row197 primePred182 (K + n) Q +
          row197 primePred182 (K + n) Q = oddPrimeCount224 Q := by omega
      rw [Nat.mul_succ]
      omega

/- ===== 225.2 225.B: THE WALK IS AN ADDITIVE COCYCLE ===== -/

/-- **225.B.1.** PD is a cumulative sum indexed by the offset, so it
    satisfies the SAME cocycle as oddGap204 (223.A). -/
theorem partner_deficit_cocycle225 (P : Nat → Bool) (Q K n m : Nat) :
    PartnerDeficit225 P Q K (n + m) =
      PartnerDeficit225 P Q K n + PartnerDeficit225 P Q (K + n) m := by
  induction m with
  | zero => simp [PartnerDeficit225]
  | succ m ih =>
      have h1 : n + (m + 1) = (n + m) + 1 := by omega
      rw [h1, partner_deficit_succ225, ih, partner_deficit_succ225]
      have h2 : K + (n + m) = (K + n) + m := by omega
      rw [h2]
      omega

theorem partner_deficit_mono225 (P : Nat → Bool) (Q K n : Nat) :
    PartnerDeficit225 P Q K n ≤ PartnerDeficit225 P Q K (n + 1) := by
  rw [partner_deficit_succ225]
  omega

theorem partner_deficit_le_s_n225 (P : Nat → Bool) (Q K n : Nat) :
    PartnerDeficit225 P Q K n ≤ oddPrimeCount224 Q * n := by
  induction n with
  | zero => simp [PartnerDeficit225]
  | succ n ih =>
      rw [partner_deficit_succ225, Nat.mul_succ]
      omega

/- ===== 225.3 ★ 225.C/225.D: BOTH RACE SIDES ON ONE WALK ===== -/

/-- **★ 225.C.** A rate-(c(Q)+d) certificate is EQUIVALENT to linear
    growth of the partner deficit at rate d. The ONLY nonlinear step
    is Nat.add_mul, written out so omega sees linear atoms. -/
theorem certificate_rate_partner_duality225 (Q K d : Nat) :
    CertificateSide209 primePred182 Q K (SparseRate224 Q + d) ↔
      ∀ n, d * n ≤ PartnerDeficit225 primePred182 Q K n := by
  constructor
  · intro h n
    unfold CertificateSide209 at h
    have hc := h n
    have hdec := gap_decomposition225 Q K n
    have hexp : (SparseRate224 Q + d) * n =
        SparseRate224 Q * n + d * n := by rw [Nat.add_mul]
    rw [hexp] at hc
    omega
  · intro h n
    have hp := h n
    have hdec := gap_decomposition225 Q K n
    have hexp : (SparseRate224 Q + d) * n =
        SparseRate224 Q * n + d * n := by rw [Nat.add_mul]
    rw [hexp]
    omega

/-- **★ 225.D.** Stability at rate c(Q)+d with cap is EQUIVALENT to
    a two-error upper bound on the SAME partner deficit walk. Hence
    209's race is a contest between a lower linear bound and an upper
    two-error bound on ONE monotone Nat sequence. -/
theorem stability_rate_partner_duality225 (Q K d cap : Nat) :
    DensityStability209 primePred182 Q K (SparseRate224 Q + d) cap ↔
      ∀ n, PartnerDeficit225 primePred182 Q K n ≤ d * n + cap := by
  constructor
  · intro h n
    unfold DensityStability209 at h
    have hs := h n
    have hdec := gap_decomposition225 Q K n
    have hexp : (SparseRate224 Q + d) * n =
        SparseRate224 Q * n + d * n := by rw [Nat.add_mul]
    rw [hexp] at hs
    omega
  · intro h n
    have hu := h n
    have hdec := gap_decomposition225 Q K n
    have hexp : (SparseRate224 Q + d) * n =
        SparseRate224 Q * n + d * n := by rw [Nat.add_mul]
    rw [hexp]
    omega

/-- **★ 225.E.** 209's reductio, transported to the single walk:
    dl < dc, a lower rate-dc bound and an upper rate-dl bound on PD
    are contradictory EXACTLY at n = cap+1. -/
theorem partner_race225 (Q K dl dc cap : Nat) (h : dl < dc)
    (hl : ∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n)
    (hu : ∀ n, PartnerDeficit225 primePred182 Q K n ≤ dl * n + cap) :
    False := by
  have h1 := hl (cap + 1)
  have h2 := hu (cap + 1)
  have hc1 : dl + 1 ≤ dc := by omega
  have hmul := Nat.mul_le_mul_right (cap + 1) hc1
  have hexp : (dl + 1) * (cap + 1) = dl * (cap + 1) + (cap + 1) := by
    rw [Nat.add_mul]
    omega
  rw [hexp] at hmul
  omega

/-- **225.E.2.** The same contradiction reached THROUGH the two
    dualities from 209's original hypotheses. -/
theorem race_via_partner_duality225 (Q K dl dc cap : Nat) (h : dl < dc)
    (hstab : DensityStability209 primePred182 Q K
      (SparseRate224 Q + dl) cap)
    (hcert : CertificateSide209 primePred182 Q K
      (SparseRate224 Q + dc)) : False := by
  apply partner_race225 Q K dl dc cap h
  · exact (certificate_rate_partner_duality225 Q K dc).1 hcert
  · exact (stability_rate_partner_duality225 Q K dl cap).1 hstab

/-- Consistency check against 209's original contradiction: the
    transported race is the SAME theorem (the shape term cancels). -/
theorem race_agrees_with_atg209_225 (Q K dl dc cap : Nat) (h : dl < dc)
    (hstab : DensityStability209 primePred182 Q K
      (SparseRate224 Q + dl) cap)
    (hcert : CertificateSide209 primePred182 Q K
      (SparseRate224 Q + dc)) : False := by
  exact atg_contradiction209 primePred182 Q K
    (SparseRate224 Q + dl) cap (SparseRate224 Q + dc)
    (by omega) hstab hcert

/- ===== 225.4 ★ 225.F: A NEW SHAPE-FREE KERNEL IDENTITY ===== -/

/-- Auxiliary: residualAt183 at N = 2*(k+1) IS row197 at offset k,
    for EVERY predicate, by Q-induction. The two ifs are literally
    the same expression since atom197's partner is 2*(k+1)-q. -/
theorem residualAt_eq_row_aux225 (P : Nat → Bool) (k : Nat) :
    ∀ Q, residualAt183 P (2 * (k + 1)) Q = row197 P k Q := by
  intro Q
  induction Q with
  | zero => rfl
  | succ Q ih =>
      change residualAt183 P (2 * (k + 1)) Q +
          (if P (Q + 1) = true ∧ (Q + 1) % 2 = 1 ∧
             P (2 * (k + 1) - (Q + 1)) = true then 1 else 0) =
        row197 P k Q + atom197 P k (Q + 1)
      rw [ih]
      unfold atom197
      rfl

/-- **★ 225.F.** residual183 P k = row197 P k (k+1) for EVERY
    predicate P. This is shape-free (no primality, no axiom); it
    identifies the corpus's base-layer residual with ONE ROW of the
    atom matrix. -/
theorem residual183_eq_row197_225 (P : Nat → Bool) (k : Nat) :
    residual183 P k = row197 P k (k + 1) := by
  exact residualAt_eq_row_aux225 P k (k + 1)

/- ===== 225.5 ★ 225.G/225.H: THE TARGET AS A DIAGONAL MAXIMUM ===== -/

/-- The DIAGONAL partner deficit: at offset k, on its own natural
    window Q = k+1, how far the row falls short of the number of
    prime columns. -/
def DiagPartnerDeficit225 (k : Nat) : Nat :=
  oddPrimeCount224 (k + 1) - row197 primePred182 k (k + 1)

/-- **225.G.** On the diagonal, "the deficit is NOT at its shape
    maximum" is EXACTLY "the row has a hit", for every k (including
    the s=0 corner k=0,1 recorded by dr240). -/
theorem diag_deficit_lt_s_iff_row_pos225 (k : Nat) :
    DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1) ↔
      0 < row197 primePred182 k (k + 1) := by
  unfold DiagPartnerDeficit225
  have hr := row_le_oddPrimeCount224 k (k + 1)
  omega

/-- **★ 225.H, part 1.** Result2 is EXACTLY eventual positivity of
    the diagonal row function. Chain:
      result2_iff_sac_certificate179 (Result2 <-> BaseHit179),
      residual183_eq_halfCount183 (183.A),
      residual183_eq_row197_225 (225.F).
    An EQUIVALENCE, not a proof of Result2. -/
theorem result2_iff_eventual_row_pos225 :
    GoldbachATG.Result2 ↔
      ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1) := by
  rw [result2_iff_sac_certificate179]
  unfold BaseHit179
  constructor
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    have h := hK k hk
    have hr := residual183_eq_halfCount183 k
    have heq := residual183_eq_row197_225 primePred182 k
    omega
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    have h := hK k hk
    have hr := residual183_eq_halfCount183 k
    have heq := residual183_eq_row197_225 primePred182 k
    omega

/-- **★ 225.H (HEADLINE, EXACT RE-EXPRESSION OF THE TARGET).**
    Result2 holds IFF, eventually, the diagonal partner deficit
    FAILS to attain its shape maximum s(k+1). Together with 225.A
    this says: the shape term c(Q) is completely decided (224), and
    the whole remaining Goldbach information is the single question
    of whether PD's diagonal increments ever leave their maximum.
    Nothing here proves Result2: this is an equivalence certified by
    the kernel, closing the loop from 223/224 back to 199.C. -/
theorem result2_iff_diag_partner_deficit225 :
    GoldbachATG.Result2 ↔
      ∃ K, ∀ k, K ≤ k →
        DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1) := by
  rw [result2_iff_eventual_row_pos225]
  constructor
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    exact (diag_deficit_lt_s_iff_row_pos225 k).2 (hK k hk)
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    exact (diag_deficit_lt_s_iff_row_pos225 k).1 (hK k hk)

/-- **225.H corollary.** By 199.C the uniform column certificate is
    equivalent to the same eventual failure. This makes the exact
    "what is left" statement of 199.C a statement about the atom
    matrix's diagonal row, not about a separate certificate object. -/
theorem uniformColumns_iff_diag_partner_deficit225 :
    UniformColumns198 ↔
      ∃ K, ∀ k, K ≤ k →
        DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1) := by
  rw [uniformColumns_iff_result2_199]
  exact result2_iff_diag_partner_deficit225

/- ===== 225.6 KERNEL CERTIFICATES (dr240) ===== -/

/-- All values computed by dr240 BEFORE these statements, then
    native-decided here. No search in Lean. -/
def PartnerCertificates225 : Prop :=
  oddCount204 31 = 16 ∧ oddPrimeCount224 31 = 10 ∧
  SparseRate224 31 = 6 ∧
  PartnerDeficit225 primePred182 31 0 24 = 141 ∧
  oddGap204 primePred182 31 0 24 = 285 ∧
  DeficitUpTo223 primePred182 31 0 0 24 = 285 ∧
  residual183 primePred182 10 = row197 primePred182 10 11 ∧
  row197 primePred182 10 11 = 3 ∧
  DiagPartnerDeficit225 10 = 1 ∧
  DiagPartnerDeficit225 3 = 0 ∧
  row197 primePred182 0 1 = 0 ∧ row197 primePred182 1 2 = 0 ∧
  oddPrimeCount224 11 = 4 ∧
  6 * 24 + 141 = 285

theorem partner_certificates225 : PartnerCertificates225 := by
  unfold PartnerCertificates225
  native_decide

/- ===== 225.7 STATEMENT AGGREGATE ===== -/

def Statement225 : Prop :=
  (∀ Q K n, oddGap204 primePred182 Q K n =
    SparseRate224 Q * n + PartnerDeficit225 primePred182 Q K n) ∧
  (∀ P Q K n m, PartnerDeficit225 P Q K (n + m) =
    PartnerDeficit225 P Q K n + PartnerDeficit225 P Q (K + n) m) ∧
  (∀ Q K d, CertificateSide209 primePred182 Q K (SparseRate224 Q + d) ↔
    ∀ n, d * n ≤ PartnerDeficit225 primePred182 Q K n) ∧
  (∀ Q K d cap,
    DensityStability209 primePred182 Q K (SparseRate224 Q + d) cap ↔
      ∀ n, PartnerDeficit225 primePred182 Q K n ≤ d * n + cap) ∧
  (∀ Q K dl dc cap, dl < dc →
    (∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) →
    (∀ n, PartnerDeficit225 primePred182 Q K n ≤ dl * n + cap) → False) ∧
  (∀ P k, residual183 P k = row197 P k (k + 1)) ∧
  (∀ k, DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1) ↔
    0 < row197 primePred182 k (k + 1)) ∧
  (GoldbachATG.Result2 ↔ ∃ K, ∀ k, K ≤ k →
    DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1)) ∧
  (UniformColumns198 ↔ ∃ K, ∀ k, K ≤ k →
    DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1)) ∧
  PartnerCertificates225

theorem statement225 : Statement225 := by
  exact ⟨gap_decomposition225, partner_deficit_cocycle225,
    certificate_rate_partner_duality225, stability_rate_partner_duality225,
    partner_race225, residual183_eq_row197_225,
    diag_deficit_lt_s_iff_row_pos225,
    result2_iff_diag_partner_deficit225,
    uniformColumns_iff_diag_partner_deficit225,
    partner_certificates225⟩

end GoldbachATG.PartnerDeficit225
