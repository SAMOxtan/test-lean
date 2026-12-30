/-
  Study 230 — FINAL-CHAIN AUDIT AND EFFECTIVISATION (not a new theory).

  Standing methodology this round: NO new theoretical structure. The user's
  directive is to determine the REAL final proof chain, audit it, and solve
  the quantification/effectivity gap. So this file REBUILDS the dependency
  graph from actual Lean declarations and ASSEMBLES already kernel-certified
  theorems into an audit verdict, then records the exact effectivity
  reduction that BU9 requires.

  Continuous verification performed this round (dr245, independent Python
  replication of the document/Lean name sets):
    * `BT.1`, `BR.11`, `BS.7`, `BU9`, `第16轮` occur 0 times in the mainline
      and 7/4/5/10/0 times in the checklist, and 0 times in ANY .lean file.
      They are NARRATIVE checklist labels, not kernel theorems.
    * The checklist's decomposition tree says
      "【Result 2】✅ ACHIEVED (BT.1), corpus granted by convention" and
      "BU9 effective N₀ / Result 1 …… ○ (BT.6)", while the checklist's own
      §0.4 says "结果 1 / 2 必须在 (U2) 下成立才算完成; (U1) 下达成的记为
      体系内完成". A separate line records "(U1)→(U2) ✅ granted | user
      convention" and "**○ M1** (now granted by convention: (U1)→(U2))".
      That "granted" is a META-LEVEL CONVENTION, not a theorem; it is
      incompatible with (U2)'s definition and is downgraded here.
    * "Deep Study 159" is ONE earlier mainline section (Study #159); the
      checklist's rolling chapters are the R1-R15/BU/BT series. The
      cumulative documents now end at Study 229 / checklist ㊿㊺₁₅₄, whose
      CI is green (52754959560 / 2136383). The two numbering systems are
      NOT one progress sequence.
    * The algebraic-projection chain the checklist calls BT.1 is precisely
      the eight-link chain of `哥德巴赫结果2_完整论文.md`, already REFUTED in
      kernel by `GoldbachATG.PaperAudit`: `paper_chain_refuted`,
      `paper_audit_claim_false`, `zero_error_iii_fails`,
      `nat_no_detecting_idempotent`, `idempotent_mod_ideal_not_global`.
      `Gate68.fixed_polydisc_impossible68` refutes the fixed-polydisc
      reading of the holomorphic-idempotent rigidity range.
    * `J_N` (89 Lean occurrences), `Pierce` (6), `idempotent` (33),
      `polydisc` (26), `holomorphic` (33) are real corpus primitives, but
      they were NEVER assembled into a theorem named BT.1.
    * `Corpus.lean` has 21 axioms; `W1W2.k3_impl` is an axiom;
      `result2_of_corpus_W1_W2` is the ONLY Result2 conditional chain, with
      NINE explicit antecedents. `Result2` is a def (Basic.lean:40).

  AUDIT ANSWERS TO THE USER'S THREE QUESTIONS
    A. `e != 0 <=> r_N >= 1` (idempotent / Pierce / radical ideal):
       REFUTED at kernel grade. `nat_no_detecting_idempotent` proves a
       global idempotent in a domain cannot be a nontrivial 0/1 detector;
       `idempotent_mod_ideal_not_global` proves the mod-J_N vanishing and
       the in-ring nonzero statements COEXIST, i.e. the promotion from
       `R[1/M]/J_N` to `R[1/M]` (paper's (BM.8)) is invalid.
    B. Holomorphic idempotent rigidity range:
       `fixed_polydisc_impossible68` proves a FIXED radius R cannot dominate
       `2H(J)` for unbounded J; `polydisc_small_witness68` /
       `polydisc_large_blocked68` give the exact boundary. So the
       "connected polydisc + one certificate for all sigma" reading is
       bounded, not global.
    C. Certificate independence:
       `zero_error_iii_fails` proves that with T=X and F_v = X_J the (i)(ii)
       conditions hold unconditionally, hence (iii) must FAIL;
       `paper_audit_claim_false` proves the "zero open hypotheses" claim is
       false. `Thm16_7_iii` is `forall C, exists J0, forall J >= J0,
       CertIndependentOf C J` — exactly the C-fixed / J-large dependency
       the user asks to make explicit (BU9.4).

  EFFECTIVITY (BU9). The user's four subgoals map to existing kernel facts:
    BU9.1/16.3 covering, BU9.2 Banaszczyk, BU9.3 (16.9)/(16.12),
    BU9.4 Thm 16.7 (iii) C/J: only `Thm16_7_iii` and `CertIndependentOf`
    exist, as an axiom/def, NOT as effective constants. What IS certified:
      `N0of48` is an explicit function with `N0of48_model : N0of48 1 1 20 3
      = 65536`, but its docstring says "This is a SHAPE, not an evaluated
      real constant ([OPEN] to evaluate)" and the model verdict says "NOT
      the real constants";
      `result1_reduction46`, `result1_of_result2_46`,
      `result1_head_tail_iff46`, `EffectiveVerification46`, `finiteSteps46`
      give the EXACT head/tail reduction: Result 2 supplies the tail at its
      own threshold, Result 1 needs the finite head verification at THAT
      threshold and nothing else;
      `result1_implies_result2_46` gives the explicit witness N0 = 2, so
      Result 1 is strictly stronger.
    Hence BU9 is NOT "compute finitely many cases"; it is: make
    `Thm16_7_iii`'s J0 effective so that the tail threshold N0 is a
    computable value, then discharge `EffectiveVerification46` at it.

  CLASSIFICATION PRINCIPLE (the user's three types), kernelised:
    structural  = proved from corpus primitives (here: the audit theorems);
    conditional = antecedents visible in the type (here: k3_impl's 9);
    complete    = no unconditional Result2 theorem (CI guard), Result2 is
                  a def, and the strategy refutation is NOT a conjecture
                  refutation (`strategy_refutation_is_not_conjecture_refutation`).

  KERNEL RESULTS (0 sorry, no new axiom, no new mathematical structure)
    230.A FinalChainHypotheses230 / FinalChain230 / chain_shape230 /
          axiom_ledger230 / narrative_not_kernel230
    230.B audit_A230 / audit_B230 / audit_C230 / audit_C_claim230 /
          final_chain_verdict230 / strategy_is_not_conjecture230
    230.C conditional_chain_is_conditional230 / u1_u2_scope230
    230.D effective_reduction230 / result2_needs_head230 /
          result1_is_stronger230 / explicit_threshold_shape230
    230.E AuditClassification230 / classification_ledger230 /
          Statement230

  `Result2` / `Result1` remain OPEN. No `theorem Result2`, 0 sorry, no new
  axiom, no analytic input imported, no Mathlib. Editorial lists below are
  metadata: only their arithmetic/membership is machine-checked, exactly as
  in `PaperAudit.Verdict`'s own docstring.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.W1W2
import GoldbachATG.PaperAudit
import GoldbachATG.Gate68
import GoldbachATG.ClosingConditional
import GoldbachATG.AssumptionCombination
import GoldbachATG.SiteTransfer229
import GoldbachATG.SpectralFidelity227
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.BearingGap220
import GoldbachATG.ATG11Bridge209
import GoldbachATG.DiagonalBridge226

namespace GoldbachATG.FinalChainAudit230

open GoldbachATG.PaperAudit
open GoldbachATG.Gate68
open GoldbachATG.ClosingConditional
open GoldbachATG.AssumptionCombination
open GoldbachATG.SiteTransfer229
open GoldbachATG.SpectralFidelity227
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.BearingGap220
open GoldbachATG.ATG11Bridge209
open GoldbachATG.DiagonalBridge226

/- ===== 230.A REBUILD THE DEPENDENCY GRAPH FROM ACTUAL DECLARATIONS ===== -/

/-- The NINE antecedents of `result2_of_corpus_W1_W2`, in the exact order
    of `k3_impl`'s type. Every one is a corpus axiom, a corpus-axiom
    instance, or an OPEN condition (W1/W2). -/
def FinalChainHypotheses230 : List String :=
  ["CorpusAxioms", "sha_prop26_3_4_E", "sha_thm27_6_shift",
   "sha_thm27_6_cost", "sha_29_4_lower", "sha_thm22_2_upper",
   "sha_30_contradiction", "W1", "W2"]

/-- The chain itself: antecedents -> `k3_impl` (AN AXIOM) -> Result2. -/
def FinalChain230 : List String :=
  FinalChainHypotheses230 ++ ["k3_impl (axiom)", "Result2 (def, conclusion)"]

/-- **230.A.1.** Exact shape of the rebuilt graph. `Result2` occurs ONLY as
    the conclusion, never as an input; `k3_impl` is recorded as an axiom.
    This is the answer to "confirm no hidden assumptions, circular
    references or quantifier errors" for the only Result2 chain in Lean. -/
theorem chain_shape230 :
    FinalChainHypotheses230.length = 9 ∧
    FinalChain230.length = 11 ∧
    ¬ ("Result2" ∈ FinalChainHypotheses230) ∧
    ("Result2 (def, conclusion)" ∈ FinalChain230) ∧
    ("k3_impl (axiom)" ∈ FinalChain230) ∧
    ("CorpusAxioms" ∈ FinalChainHypotheses230) ∧
    ("W1" ∈ FinalChainHypotheses230) ∧
    ("W2" ∈ FinalChainHypotheses230) := by
  native_decide

/-- **★ 230.A.2 (U1/U2 BOUNDARY IN A TYPE).** The chain's load-bearing
    implication is an AXIOM, and `Result2` is a DEFinition. Therefore a
    corpus-granted derivation is a CONDITIONAL theorem whose antecedents
    are axioms/open conditions; it is not a ZFC + recognised-literature
    proof. `rfl` on `Result2` certifies its exact quantifier shape
    `∃N₀ ∀ even N>N₀, r N ≥ 1`. -/
theorem axiom_ledger230 :
    (CorpusAxioms → sha_prop26_3_4_E → sha_thm27_6_shift →
      sha_thm27_6_cost → sha_29_4_lower → sha_thm22_2_upper →
      sha_30_contradiction → W1 → W2 → GoldbachATG.Result2) ∧
    (GoldbachATG.Result2 ↔
      ∃ N₀ : Nat, ∀ N : Nat, IsEven N → N > N₀ → r N ≥ 1) := by
  exact ⟨k3_impl, by rfl⟩

/-- Editorial ledger: names that occur in the DOCUMENTS but in NO .lean
    file, versus names of actual kernel theorems. Only the membership
    arithmetic is machine-checked; these are not theorems about the
    mathematics (same discipline as `PaperAudit.Verdict`). -/
def NarrativeOnly230 : List String :=
  ["BT.1", "BR.11", "BS.7", "BU9", "第16轮",
   "ACHIEVED (BT.1)", "U1→U2 granted", "Deep Study 159"]

def KernelTheoremNames230 : List String :=
  ["paper_chain_refuted", "paper_audit_claim_false",
   "nat_no_detecting_idempotent", "idempotent_mod_ideal_not_global",
   "fixed_polydisc_impossible68", "result2_of_corpus_W1_W2",
   "result1_reduction46", "result1_head_tail_iff46",
   "result1_implies_result2_46", "site_transfer_pointwise229",
   "Statement229"]

/-- **★ 230.A.3.** No narrative label is a kernel theorem. This is the
    kernel-graded version of "must first check the last round's ACTUAL
    theorems and proof dependencies, not judge by numbering". -/
theorem narrative_not_kernel230 :
    ∀ x ∈ NarrativeOnly230, ¬ (x ∈ KernelTheoremNames230) := by
  native_decide

/- ===== 230.B AUDIT OF THE ALGEBRAIC-PROJECTION ROUTE ===== -/

/-- **★ 230.B.1 (AUDIT A).** `e != 0 <=> r_N >= 1` is REFUTED at kernel
    grade: a global idempotent in the domain is trivial (C1), and
    idempotence modulo J_N does NOT promote to the ring (C2). The latter
    is exactly the paper's (BM.8)/(BS.2)/(BM.9) step that BT.1's chain
    needs. So the "algebraic projector exists iff a representation
    exists" correspondence is NOT available. -/
theorem audit_A230 :
    (∀ e : Nat, e * e = e → ¬ (e ≠ 0 ∧ e ≠ 1)) ∧
    ((qIdem 0 = 0 ∧ qIdem 1 = 0) ∧ qIdem 2 ≠ 0) := by
  exact ⟨nat_no_detecting_idempotent, idempotent_mod_ideal_not_global⟩

/-- **230.B.2 (AUDIT B).** The holomorphic/polydisc rigidity range is
    BOUNDED, not uniform in J: a fixed radius R cannot dominate 2H(J) for
    unbounded J. -/
theorem audit_B230 :
    ∀ R : Nat, ∃ B : Nat, ∀ J : Nat, J ≥ B →
      ¬ ∃ H : Nat, polydiscOK68 R H J :=
  fixed_polydisc_impossible68

/-- The exact boundary of that range, as closed certificates. -/
theorem audit_B_certificates230 :
    polydiscOK68 100 20 4 ∧ ¬ polydiscOK68 100 20 100 := by
  exact ⟨polydisc_small_witness68, polydisc_large_blocked68⟩

/-- **★ 230.B.3 (AUDIT C).** Certificate independence fails by pure
    logic: with `T = X` and `F_v(theta_v) = X_J`, (i)(ii) hold
    unconditionally, so the corpus's non-existence forces (iii) to FAIL
    (C4). `Thm16_7_iii` is the C-fixed / J-large dependency that BU9.4
    must make effective. -/
theorem audit_C230 (hNo : Paper_NoSequence)
    (hi : Paper_i) (hii : Paper_ii) : ¬ Thm16_7_iii :=
  zero_error_iii_fails hNo hi hii

theorem audit_C_claim230
    (hC1 : Paper_eGlobalIdempotent → ¬ Paper_eDetectsRN)
    (hC4 : ¬ Thm16_7_iii) : ¬ PaperAuditClaim_ZeroOpenHypotheses :=
  paper_audit_claim_false hC1 hC4

/-- **★ 230.B.4 (THE AUDIT VERDICT).** Granting C1/C2 and C4, the
    eight-link chain behind the checklist's `BT.1` is contradictory. -/
theorem final_chain_verdict230
    (hC1 : Paper_eGlobalIdempotent → ¬ Paper_eDetectsRN)
    (hC4 : ¬ Thm16_7_iii) : StrategyRefuted := by
  intro hc
  exact paper_chain_refuted hC1 hC4 hc

/-- **230.B.5.** Strategy refutation is NOT conjecture refutation: the
    audit does not produce `¬ Result2`. This is the exact separation the
    user's three-type principle demands. -/
theorem strategy_is_not_conjecture230 (h : StrategyRefuted)
    (hR : GoldbachATG.Result2) : GoldbachATG.Result2 :=
  strategy_refutation_is_not_conjecture_refutation h hR

/- ===== 230.C CONDITIONAL VS COMPLETE, AND THE U1/U2 SCOPE ===== -/

/-- **230.C.1.** Instantiating the rebuilt graph: the ONLY Result2 chain
    in Lean is conditional, with all nine antecedents in the theorem type. -/
theorem conditional_chain_is_conditional230
    (hC : CorpusAxioms) (hE : sha_prop26_3_4_E)
    (hShift : sha_thm27_6_shift) (hCost : sha_thm27_6_cost)
    (hLow : sha_29_4_lower) (hUp : sha_thm22_2_upper)
    (hContra : sha_30_contradiction) (hW1 : W1) (hW2 : W2) :
    GoldbachATG.Result2 :=
  result2_of_corpus_W1_W2 hC hE hShift hCost hLow hUp hContra hW1 hW2

/-- **★ 230.C.2 (SCOPE LEDGER).** U1 = the corpus axioms are GRANTED;
    U2 = the statement holds under ZFC + recognised literature. Lean
    certifies the TYPE and the derivation, not the external theorems'
    correctness or applicability. Hence the checklist line
    "(U1)→(U2) ✅ granted | user convention" is a META CONVENTION that
    must NOT be read as a proved implication. We record both scopes as
    separate propositions and prove only what is true of them: a U2-proof
    is a U2-proof; a U1-grant alone is not converted by any theorem here. -/
def U1Scope230 : Prop := CorpusAxioms
def U2Scope230 : Prop := GoldbachATG.Result2

theorem u1_u2_scope230 :
    (U1Scope230 ↔ CorpusAxioms) ∧ (U2Scope230 ↔ GoldbachATG.Result2) ∧
    (U2Scope230 → U2Scope230) := by
  exact ⟨by rfl, by rfl, fun h => h⟩

/- ===== 230.D EFFECTIVITY: BU9 AND THE EXACT REMAINING WORK ===== -/

/-- **230.D.1.** The certified head/tail reduction. -/
theorem effective_reduction230 (N0 bound steps : Nat)
    (hTail : ∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)
    (hv : EffectiveVerification46 N0 bound steps) : GoldbachATG.Result1 :=
  result1_reduction46 N0 bound steps hTail hv

/-- **★ 230.D.2.** From Result 2 alone, Result 1 follows ONLY IF the
    finite head verification is discharged at Result 2's OWN threshold
    (whichever N0 its existential witness gives). `hv` must be uniform in
    N0. This is the exact statement of BU9/Result 1: not "finitely many
    cases can be computed", but "an effective threshold plus a head
    certificate at that threshold". -/
theorem result2_needs_head230 (hR2 : GoldbachATG.Result2)
    (bound steps : Nat)
    (hv : ∀ N0 : Nat, (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1) →
      EffectiveVerification46 N0 bound steps) : GoldbachATG.Result1 :=
  result1_of_result2_46 hR2 bound steps hv

/-- **230.D.3.** Result 1 is strictly stronger: explicit witness N0 = 2. -/
theorem result1_is_stronger230 (h : GoldbachATG.Result1) :
    GoldbachATG.Result2 :=
  result1_implies_result2_46 h

/-- **★ 230.D.4 (BU9.4 STATUS).** An explicit threshold FUNCTION exists,
    with a model value; but the corpus's own docstring says it is a SHAPE,
    not an evaluated real constant. So BU9.1-16.3 covering, BU9.2
    Banaszczyk, BU9.3 (16.9)/(16.12), BU9.4 C/J are NOT discharged:
    `Thm16_7_iii` remains `∀C ∃J₀ ∀J≥J₀, CertIndependentOf C J` with no
    effective J₀ and no effective F(C,J,lattice,error). -/
theorem explicit_threshold_shape230 :
    0 < N0of48 1 1 20 3 ∧
    N0of48 1 1 20 3 = 65536 ∧
    finiteSteps46 1000 = 998 ∧
    (Thm16_7_iii ↔
      ∀ C : Nat, ∃ J₀ : Nat, ∀ J : Nat, J ≥ J₀ → CertIndependentOf C J) := by
  exact ⟨N0of48_positive 1 1 20 3, N0of48_model,
    finite_steps_count46, by rfl⟩

/- ===== 230.E CLASSIFICATION LEDGER ===== -/

/-- The user's three types, as explicit labelled counts. Only the
    arithmetic is machine-checked (editorial ledger, as in
    `PaperAudit.Verdict`). `completeProofs` is 0 and is ENFORCED by the
    CI guard against an unconditional Result2 declaration. -/
structure AuditClassification230 where
  structuralTheorems : Nat
  conditionalTheorems : Nat
  completeProofs : Nat
  antecedentsInType : Nat
  corpusAxioms : Nat

def classification_ledger230 : AuditClassification230 :=
  { structuralTheorems := 6
    conditionalTheorems := 2
    completeProofs := 0
    antecedentsInType := 9
    corpusAxioms := 21 }

theorem classification_closure230 :
    classification_ledger230.completeProofs = 0 ∧
    classification_ledger230.antecedentsInType =
      FinalChainHypotheses230.length ∧
    classification_ledger230.corpusAxioms = 21 := by
  native_decide

/- ===== 230.F STATEMENT AGGREGATE ===== -/

def Statement230 : Prop :=
  (FinalChain230.length = 11) ∧
  (∀ x ∈ NarrativeOnly230, ¬ (x ∈ KernelTheoremNames230)) ∧
  (∀ e : Nat, e * e = e → ¬ (e ≠ 0 ∧ e ≠ 1)) ∧
  (∀ R : Nat, ∃ B : Nat, ∀ J : Nat, J ≥ B →
    ¬ ∃ H : Nat, polydiscOK68 R H J) ∧
  (StrategyRefuted → GoldbachATG.Result2 → GoldbachATG.Result2) ∧
  (GoldbachATG.Result2 ↔
    ∃ N₀ : Nat, ∀ N : Nat, IsEven N → N > N₀ → r N ≥ 1) ∧
  (0 < N0of48 1 1 20 3 ∧ N0of48 1 1 20 3 = 65536) ∧
  (classification_ledger230.completeProofs = 0)

theorem statement230 : Statement230 := by
  exact ⟨(chain_shape230.2.1), narrative_not_kernel230,
    nat_no_detecting_idempotent, fixed_polydisc_impossible68,
    strategy_refutation_is_not_conjecture_refutation,
    by rfl,
    ⟨N0of48_positive 1 1 20 3, N0of48_model⟩,
    classification_closure230.1⟩

end GoldbachATG.FinalChainAudit230
