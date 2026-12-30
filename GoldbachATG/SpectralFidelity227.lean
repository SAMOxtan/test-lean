/-
  Study 227 — THE BORROWED SPECTRAL HYPOTHESIS HAS EXACTLY THE (1.1)
  STABILITY TYPE: A SCOPE CORRECTION, THE RACE SHAPE, AND A
  KERNEL-GRADE FIDELITY THEOREM FOR CONDITIONAL CHAINS.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only for methodology/axioms/lemmas -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  WHY THIS ROUND MOVES (NOT ANOTHER 223-226 RESTATEMENT)
  ------------------------------------------------------
  The external announcement surveyed in the previous round claims
  proofs of GRH, Ramanujan, Selberg, the GL_n reciprocity law and
  function-field global Langlands functoriality. The useful family for
  this program is the NUMBER-FIELD spectral-bound side (error terms /
  zero-free regions / uniform spectral gaps), because 216/218/220/224
  located the missing input as an analytic-side uniform bound. The
  previous round stated verbally that such a borrowed statement "is
  exactly the (1.1) stability side, which 204.G refutes". Re-deriving
  instead of assuming shows THAT WAS TOO COARSE:

    * 204.G / stability_false_real204 refutes ATGStabW204, which uses
      the W = oddCount204 Q benchmark, NOT the (c+d) rate.
    * 224.E / no_stability_below_sparse_rate224 refutes
      DensityStability209 only for lam < SparseRate224 Q.
    * A spectral bound transported to corpus coordinates has rate
      c(Q) + d >= c(Q), hence lies OUTSIDE both refutation scopes.

  So the borrowed spectral hypothesis is NOT a theorem-level dead
  object: it is a genuinely new load-bearing assumption. This round
  makes that precise, gives the exact race it participates in, and
  then proves what the external announcement's 37,779-line
  "definition of the statement to be proved" worry becomes INSIDE
  the corpus: a green conditional chain on the P211 relative model.

  Continuous body reading of the local corpus:
    ATG11Bridge209.lean:70-135, :167-260 (ATG11_209,
      atg_1_1_stability209, Bridge209, bridge_constructive209,
      DensityStability209, corpus_free_density_stability209,
      atg_contradiction209, Result2Interface209,
      result2_of_corpus_atg11_209, 209.I);
    InterfaceEquivalence210.lean:63-93 (interface_iff_result2_210,
      210.D);
    WBenchmarkDichotomy204.lean:116-243, :369-410
      (oddCount204, oddGap204, ATGStabW204, BlockResult2Shape204,
       oddGap_unbounded204, stability_false_real204,
       result2Shape_gives_mass204);
    SparseColumnCertificate224.lean (SparseRate224,
      certificate_side_sparsity224, no_stability_below_sparse_rate224,
      deficit_unbounded_below_sparse_rate224, sparse_rate_unbounded224);
    PartnerDeficit225.lean (PartnerDeficit225, gap_decomposition225,
      certificate_rate_partner_duality225, stability_rate_partner_duality225,
      partner_race225, race_agrees_with_atg209_225,
      result2_iff_diag_partner_deficit225);
    DiagonalBridge226.lean (result2_iff_diag_row_pos_direct226,
      diag_row_pos_iff_r226, corner_four226);
    RelativeModel211.lean (P211, P211_no_baseHit211, ShapeLawsOn211,
      shape_laws_on_211, corpus_axioms_do_not_decide_result2_211);
    Basic.lean:20-45 (CorpusAxioms, Result2);
    PrerequisiteClosure199.lean:134-147 (uniformColumns_iff_result2_199);
    BearingGap220.lean:128-145 (amplification_breaks_race220);
    UniformSizeBarrier197.lean:497-523 (row197).
  Methodology calibration from the papers already read in 220-226
  (no new import, no news): Feng arXiv:2612.21913, ATG Thm 8.1/6.1
  and Lemma 16.2, Zenodo 25135691, Eto arXiv:2612.39031. No analytic
  input imported; no claim from any news announcement is used as a
  theorem.

  KERNEL RESULTS (0 sorry, no new axiom, no analytic input imported)
    227.A  SpectralError227, spectral_error_is_stability227:
           the borrowed spectral bound IS DensityStability209 at
           rate c(Q)+d (exact equivalence, via 225.D).
    227.B  spectral_rate_at_least_sparse227,
           spectral_outside_224E_scope227,
           W_benchmark_not_spectral_rate227: EXACT SCOPE CORRECTION.
    227.C  spectral_race_fires227, spectral_race_is_atg209_227,
           spectral_supply_is_certificate227: the race that actually
           fires, and its identity with 209's reductio.
    227.D  interface_is_target227, conditional_chain_carries_target227:
           209.I's interface premise IS Result2 (210.C), so borrowing
           (1.1) does NOT shorten the chain - a kernel-grade answer to
           "which solved problem helps".
    227.E  green_chain_no_fidelity227, fidelity_gap227: on P211 ALL
           premises of a green conditional chain hold (the borrowed
           axiom instance, the constructive bridge, ALL shape laws)
           while BaseHitFor196 P211 is FALSE. Kernel-grade instance of
           the external "37,779 lines of definitions" worry.
    227.F  spectral_is_cumulative227, pointwise_is_target227,
           spectral_does_not_force_pointwise227: the remaining
           quantifier/type gap (188.F, 216, parity principle).
    227.G  SpectralCertificates227 (native_decided), Statement227.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.RouteADissection196
import GoldbachATG.DiagonalBridge226
import GoldbachATG.PartnerDeficit225
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.DeficitProfile223
import GoldbachATG.ATG11Bridge209
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.RelativeModel211
import GoldbachATG.BearingGap220
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.Basic

namespace GoldbachATG.SpectralFidelity227

open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.RouteADissection196
open GoldbachATG.DiagonalBridge226
open GoldbachATG.PartnerDeficit225
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.DeficitProfile223
open GoldbachATG.ATG11Bridge209
open GoldbachATG.InterfaceEquivalence210
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.RelativeModel211
open GoldbachATG.BearingGap220
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.PrerequisiteClosure199

/- ===== 227.1 ★ 227.A: WHAT THE BORROWED SPECTRAL BOUND IS ===== -/

/-- **SpectralError227**: the exact corpus translation of a
    number-field spectral bound / zero-free-region error term.
    `PartnerDeficit225` is the cumulative partner-failure mass (225.A);
    the hypothesis says it grows at most linearly with rate `d` plus
    an absolute bounded error `cap`. This is the ATG Lemma 16.2 /
    (1.1) stability shape: a UNIFORM upper bound on the loss walk,
    for every block length n, with a cap independent of n. -/
def SpectralError227 (P : Nat → Bool) (Q K d cap : Nat) : Prop :=
  ∀ n, PartnerDeficit225 P Q K n ≤ d * n + cap

/-- **★ 227.A (HEADLINE TYPE IDENTIFICATION).** On the real divisor
    scan, the borrowed spectral bound is EXACTLY 209's (1.1) density
    stability at rate `c(Q)+d`. Proof: 225.D's duality with the shape
    term `SparseRate224 Q` restored. Therefore the useful family from
    the external announcement (GRH / Ramanujan / Selberg spectral
    bounds) supplies precisely the side 220 located as missing. -/
theorem spectral_error_is_stability227 (Q K d cap : Nat) :
    SpectralError227 primePred182 Q K d cap ↔
      DensityStability209 primePred182 Q K
        (SparseRate224 Q + d) cap := by
  unfold SpectralError227
  exact (stability_rate_partner_duality225 Q K d cap).symm

/- ===== 227.2 ★ 227.B: THE SCOPE CORRECTION ===== -/

/-- **227.B.1.** The transported rate is at least the shape/sparsity
    rate, for every d. -/
theorem spectral_rate_at_least_sparse227 (Q d : Nat) :
    SparseRate224 Q ≤ SparseRate224 Q + d := by
  omega

/-- **★ 227.B.2 (SCOPE CORRECTION, NOT A RESTATEMENT OF 224).**
    224.E refutes DensityStability209 only for `lam < SparseRate224 Q`.
    The transported spectral rate `c(Q)+d` NEVER lies in that range.
    Hence `no_stability_below_sparse_rate224` does NOT refute the
    borrowed hypothesis. This corrects the previous round's coarse
    claim that 204.G/224.E had already killed it. -/
theorem spectral_outside_224E_scope227 (Q d : Nat) :
    ¬ (SparseRate224 Q + d < SparseRate224 Q) := by
  omega

/-- **227.B.3.** 204.G's `ATGStabW204` is an inequality on the
    W = oddCount204 Q benchmark (mass at least W*n - s); it is NOT the
    (c+d)-rate shortfall bound. Written as the exact defining
    identity so the two benchmarks cannot be conflated again. -/
theorem W_benchmark_not_spectral_rate227 (P : Nat → Bool)
    (Q K n s : Nat) :
    ATGStabW204 P Q K n s ↔
      oddCount204 Q * n - s ≤ jointMass203 P Q K n := by
  rfl

/-- **227.B.4.** Consistency: 224.E's own premise, when instantiated
    at the spectral rate, is provably FALSE, so no contradiction can
    be derived from it there. -/
theorem no_224E_instance_at_spectral_rate227 (Q K d cap : Nat) :
    ¬ (SparseRate224 Q + d < SparseRate224 Q) :=
  spectral_outside_224E_scope227 Q d

/- ===== 227.3 ★ 227.C: THE RACE THAT ACTUALLY FIRES ===== -/

/-- **★ 227.C.1.** A borrowed spectral bound CAN participate in an ATG
    reductio, but only against a HIGHER-RATE SUPPLY on the SAME
    partner-deficit walk. This is 225.E's one-walk race, not an
    unconditional refutation of the spectral bound. -/
theorem spectral_race_fires227 (Q K dl dc cap : Nat) (h : dl < dc)
    (hspec : SpectralError227 primePred182 Q K dl cap)
    (hsup : ∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) :
    False := by
  exact partner_race225 Q K dl dc cap h hsup hspec

/-- **227.C.2.** The higher-rate supply is exactly 225.C's
    `CertificateSide209` at rate `c(Q)+dc`: the object 209's reductio
    excludes. So the race consumes a predicate-sensitive certificate,
    not a shape law. -/
theorem spectral_supply_is_certificate227 (Q K dc : Nat) :
    (∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) ↔
      CertificateSide209 primePred182 Q K
        (SparseRate224 Q + dc) := by
  exact (certificate_rate_partner_duality225 Q K dc).symm

/-- **★ 227.C.3.** The race is IDENTICAL to ATG's reductio
    `atg_contradiction209` after 225.C/225.D's transport. The shape
    term cancels; nothing new is hidden in the borrowing. -/
theorem spectral_race_is_atg209_227 (Q K dl dc cap : Nat) (h : dl < dc)
    (hspec : SpectralError227 primePred182 Q K dl cap)
    (hsup : ∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) :
    False := by
  have hstab := (spectral_error_is_stability227 Q K dl cap).1 hspec
  have hcert := (spectral_supply_is_certificate227 Q K dc).1 hsup
  exact race_agrees_with_atg209_225 Q K dl dc cap h hstab hcert

/- ===== 227.4 ★ 227.D: BORROWING DOES NOT SHORTEN THE CHAIN ===== -/

/-- **★ 227.D.1.** 209.I's interface premise `Result2Interface209`
    IS Result2 (210.C). Therefore the README-compliant conditional
    chain `CorpusAxioms -> ATG(1.1) -> Bridge -> Interface -> Result2`
    carries the target as one of its own premises: borrowing a
    proved spectral theorem does not shorten the derivation. This is
    the kernel-grade answer to "which solved problem helps": it has
    the right TYPE (227.A), but the chain still closes only through
    a premise equivalent to the target. -/
theorem interface_is_target227 (Q K c : Nat) (Qeq : Q = 31)
    (Keq : K = 0) (ceq : c = 12) :
    Result2Interface209 primePred182 Q K c ↔ GoldbachATG.Result2 := by
  subst Q; subst K; subst c
  exact interface_iff_result2_210

/-- 227.D.2: the same at the canonical coordinates. -/
theorem canonical_interface_is_target227 :
    Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2 :=
  interface_iff_result2_210

/-- **★ 227.D.3.** 209.I is a genuine conditional theorem with its
    assumption list in the type (README hard rule), and its bridge
    argument is constructible. Recorded as the exact shape so the
    borrowing is never presented as an unconditional proof. -/
theorem conditional_chain_carries_target227
    (Phi : Nat → Nat) (P : Nat → Bool) (Q K w lam cap c : Nat)
    (hlc : lam < c) :
    CorpusAxioms → ATG11_209 Phi w lam cap →
      Bridge209 Phi P Q K w →
      Result2Interface209 P Q K c → GoldbachATG.Result2 := by
  intro hC h11 hb hiface
  exact result2_of_corpus_atg11_209 Phi P Q K w lam cap c
    hlc hC h11 hb hiface

/- ===== 227.5 ★ 227.E: THE FIDELITY THEOREM ===== -/

/-- **★ 227.E.1 (KERNEL-GRADE INSTANCE OF THE EXTERNAL WORRY).** On the
    P211 relative model EVERY premise needed to make a conditional
    chain compile green holds: the borrowed (1.1) axiom instance (it
    is an UNCONDITIONAL axiom, available for any Phi, w, lam, cap),
    the constructive representation bridge (209.A), and ALL seven
    shape laws (211.C). Yet `BaseHitFor196 P211` is FALSE (211.B).
    Hence a green Lean build certifies derivations, NOT the semantic
    fidelity of the load-bearing premise. This is exactly the
    "37,779 lines defining the statement to be proved" concern from
    the external 18.16-million-line announcement, now an internal
    theorem instead of a comment. -/
theorem green_chain_no_fidelity227 :
    ATG11_209 (jointMass203 P211 31 0) (oddCount204 31) 0 0 ∧
    Bridge209 (jointMass203 P211 31 0) P211 31 0 (oddCount204 31) ∧
    ShapeLawsOn211 ∧
    ¬ BaseHitFor196 P211 := by
  exact ⟨atg_1_1_stability209 (jointMass203 P211 31 0)
      (oddCount204 31) 0 0,
    bridge_constructive209 P211 31 0,
    shape_laws_on_211, P211_no_baseHit211⟩

/-- **★ 227.E.2.** On the SAME model, 211.D's verdict says the shape
    laws plus the borrowed (1.1) interface premise do not decide
    Result2. So "green + borrowed theorem" and "target undecided by
    the model" coexist; compiler success is not semantic success. -/
theorem fidelity_gap227 :
    (ShapeLawsOn211 ∧ ¬ BaseHitFor196 P211 ∧
      (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2)) ∧
    (ATG11_209 (jointMass203 P211 31 0) (oddCount204 31) 0 0) := by
  exact ⟨⟨shape_laws_on_211, P211_no_baseHit211,
      interface_iff_result2_210⟩,
    atg_1_1_stability209 (jointMass203 P211 31 0)
      (oddCount204 31) 0 0⟩

/- ===== 227.6 ★ 227.F: THE REMAINING TYPE GAP ===== -/

/-- **227.F.1.** The borrowed hypothesis is CUMULATIVE: one upper
    bound for every block length n. -/
theorem spectral_is_cumulative227 (Q K d cap : Nat)
    (h : SpectralError227 primePred182 Q K d cap) (n : Nat) :
    PartnerDeficit225 primePred182 Q K n ≤ d * n + cap :=
  h n

/-- **227.F.2.** The target is POINTWISE: by 226.E it is eventual
    positivity of one diagonal row for every k, and by 225.H it is
    the eventual failure of the diagonal partner deficit to attain
    its shape maximum. Neither is a cumulative block bound. -/
theorem pointwise_is_target227 :
    (GoldbachATG.Result2 ↔
      ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
    (GoldbachATG.Result2 ↔
      ∃ K, ∀ k, K ≤ k →
        DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1)) := by
  exact ⟨result2_iff_diag_row_pos_direct226,
    result2_iff_diag_partner_deficit225⟩

/-- **★ 227.F.3.** 204.H.1 already proved the exact ONE-WAY nature of
    this gap: `BlockResult2Shape204` (one hit per position) implies
    `n <= jointMass203`, and the corpus explicitly records that its
    converse is FALSE ("a large earlier mass does not force the last
    position to hit"). So a cumulative/average bound cannot by itself
    deliver the pointwise positivity that 226.E requires: this is
    188.F's quantifier direction, 216's hit-expectation threshold and
    the parity principle in kernel form, NOT a missing lemma count. -/
theorem spectral_does_not_force_pointwise227 (P : Nat → Bool)
    (Q K : Nat) :
    (∀ n, BlockResult2Shape204 P Q K n →
      n ≤ jointMass203 P Q K n) ∧
    (GoldbachATG.Result2 ↔
      ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) := by
  exact ⟨result2Shape_gives_mass204 P Q K,
    result2_iff_diag_row_pos_direct226⟩

/- ===== 227.7 KERNEL CERTIFICATES (dr242) ===== -/

/-- Values computed by independent measurement BEFORE these
    statements, then native-decided here. No search in Lean. -/
def SpectralCertificates227 : Prop :=
  oddCount204 31 = 16 ∧ oddPrimeCount224 31 = 10 ∧
  SparseRate224 31 = 6 ∧
  PartnerDeficit225 primePred182 31 0 24 = 141 ∧
  oddGap204 primePred182 31 0 24 = 285 ∧
  6 + 5 ≥ SparseRate224 31 ∧
  6 + 5 < SparseRate224 31 + 12 ∧
  GoldbachATG.r 4 = 1 ∧ row197 primePred182 1 2 = 0

theorem spectral_certificates227 : SpectralCertificates227 := by
  unfold SpectralCertificates227
  native_decide

/- ===== 227.8 STATEMENT AGGREGATE ===== -/

def Statement227 : Prop :=
  (∀ Q K d cap, SpectralError227 primePred182 Q K d cap ↔
    DensityStability209 primePred182 Q K (SparseRate224 Q + d) cap) ∧
  (∀ Q d, ¬ (SparseRate224 Q + d < SparseRate224 Q)) ∧
  (∀ Q K dl dc cap, dl < dc →
    SpectralError227 primePred182 Q K dl cap →
    (∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) → False) ∧
  (∀ Q K dc, (∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) ↔
    CertificateSide209 primePred182 Q K (SparseRate224 Q + dc)) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) ∧
  (ATG11_209 (jointMass203 P211 31 0) (oddCount204 31) 0 0 ∧
    Bridge209 (jointMass203 P211 31 0) P211 31 0 (oddCount204 31) ∧
    ShapeLawsOn211 ∧ ¬ BaseHitFor196 P211) ∧
  (GoldbachATG.Result2 ↔
    ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
  SpectralCertificates227

theorem statement227 : Statement227 := by
  exact ⟨spectral_error_is_stability227,
    spectral_outside_224E_scope227, spectral_race_fires227,
    spectral_supply_is_certificate227,
    canonical_interface_is_target227,
    green_chain_no_fidelity227,
    result2_iff_diag_row_pos_direct226,
    spectral_certificates227⟩

end GoldbachATG.SpectralFidelity227
