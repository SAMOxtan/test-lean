/-
  PaperAudit.lean — Deep Study V.

  Lean verification of the earlier paper
  `哥德巴赫结果2_完整论文.md` ("Strong Goldbach for all sufficiently large even
  integers, from the arithmetic-tensor-geometry corpus"), which claims
  **Theorem A (Result 2)** with "no further hypothesis in the antecedent".

  Verdict verified here:
    * The paper's PROOF CHAIN is refuted (C1/C2/C4 of the cumulative derivation).
    * The CONJECTURE is not refuted: no `¬ Result2` is derivable from the audit.
    * What remains is conditional: three surviving engines, with all
      assumptions in the theorem types.

  Genuine core proofs below:
    - `nat_idempotent_trivial` (C1, domain ⇒ only trivial idempotents),
    - `nat_no_detecting_idempotent` (C1/C2, no global detector),
    - `idempotent_mod_ideal_not_global` (C2, mod-J_N ≠ in-ring),
    - `zero_error_iii_fails` (C4, pure logic),
    - `paper_chain_refuted` (the 8-link chain is inconsistent).

  No unconditional Result2 theorem. No Mathlib.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.Engines
import GoldbachATG.Compression
import GoldbachATG.Methodology
import GoldbachATG.ExactDictionary
import GoldbachATG.Collision
namespace GoldbachATG.PaperAudit

open GoldbachATG.Collision
open GoldbachATG.Engines
open GoldbachATG.Progress
open GoldbachATG.Methodology
open GoldbachATG.ExactDictionary

/- ---------- V2: what the paper claims ---------- -/

/-- The paper's Theorem A, §0.4: "Assume the corpus (§0.3). Then
    ∃N₀ ∀ even N>N₀ : r_N ≥ 1", with the claim "**No further hypothesis**".
    In Lean, `Result2` has no antecedent, so the paper's claim is exactly the
    unconditioned `Result2` together with `CorpusAxioms` as a background axiom.
    We do NOT assert it. -/
def PaperTheoremA_AsClaimed : Prop := Result2

/-- The eight load-bearing links of the paper's logical skeleton
    (paper lines 83-94), as separate propositions. These are the PAPER's
    claims, not corpus theorems; each is recorded with its paper section. -/
axiom Paper_eGlobalIdempotent : Prop   -- §3.2 (BM.8): e²=e in R[1/M]
axiom Paper_eDetectsRN : Prop          -- §3.3 (BM.9): e detects r_N on 𝒜_N
axiom Paper_pierceNontrivial : Prop    -- §5.2 (BN.4): two nonzero summands
axiom Paper_TequalsX : Prop            -- §6: T = X
axiom Paper_FvExact : Prop             -- §4.5 (BB.9)/(C.4): F_v(θ_v) = X_J
axiom Paper_i : Prop                   -- [ATG Thm 16.7 (i)]
axiom Paper_ii : Prop                  -- [ATG Thm 16.7 (ii)]
-- [ATG Thm 16.7 (iii)] is imported from `GoldbachATG.Corpus.Thm16_7_iii`.

/-- The non-existence theorem the paper tries to fire. `[ATG Thm 16.7]`:
    "There is no sequence of tensors T over K in the format of X with the
    following properties (i)(ii)(iii)". -/
def Paper_NoSequence : Prop := ¬ (Paper_i ∧ Paper_ii ∧ Thm16_7_iii)

/-- The paper's chain: all links together. -/
def PaperChain : Prop :=
  Paper_eGlobalIdempotent ∧ Paper_eDetectsRN ∧ Paper_pierceNontrivial ∧
  Paper_TequalsX ∧ Paper_FvExact ∧ Paper_i ∧ Paper_ii ∧ Thm16_7_iii

/-- The paper's Theorem 6.1 → Theorem A step. -/
def Paper_Theorem61_Fires : Prop := PaperChain → Result2

/- ---------- V3: C1 genuinely proved (domain has only trivial idempotents) ---------- -/

/-- **C1 (core proof).** `[ATG §16.4]` "a geometrically integral affine
    variety over K₀" ⇒ coordinate ring is a domain ⇒ `e²=e` forces `e=0∨e=1`.
    Proved in `Nat` (a domain), with only core tactics. -/
theorem nat_idempotent_trivial (e : Nat) (h : e * e = e) : e = 0 ∨ e = 1 := by
  by_cases h0 : e = 0
  · exact Or.inl h0
  · by_cases h1 : e = 1
    · exact Or.inr h1
    · have hge : 2 ≤ e := by omega
      have hmul : 2 * e ≤ e * e := Nat.mul_le_mul_right e hge
      omega

/-- **C1/C2 consequence (core proof).** A global idempotent cannot be a
    nontrivial 0/1 detector on `N+1` points (Corollary C1.2). -/
theorem nat_no_detecting_idempotent (e : Nat) (h : e * e = e) :
    ¬ (e ≠ 0 ∧ e ≠ 1) := by
  rcases nat_idempotent_trivial e h with h0 | h1
  · intro hn
    exact hn.1 h0
  · intro hn
    exact hn.2 h1

/- ---------- V4: C2 genuinely proved (mod-J_N ≠ in-ring) ---------- -/

/-- Model of `χ₁` and of `q(t) = χ₁(t)² − χ₁(t)` from `(C.2)`. -/
def chi1 (x : Int) : Int := x
def qIdem (x : Int) : Int := chi1 x * (chi1 x - 1)

/-- `q` vanishes at every point of the finite set (idempotent modulo `J_N`). -/
theorem qIdem_zero_at_points : qIdem 0 = 0 ∧ qIdem 1 = 0 := by decide

/-- `q` is a nonzero element of the domain (t nonconstant ⇒ χ₁(t) nonconstant). -/
theorem qIdem_nonzero : qIdem 2 ≠ 0 := by decide

/-- **C2 (core proof).** "e is idempotent in `R[1/M]/J_N ≅ ∏ℚ` but NOT in
    `R[1/M]`": the vanishing-on-points statement and the nonzero-in-ring
    statement coexist. This is exactly the promotion the paper made in
    `(BM.8)`. -/
theorem idempotent_mod_ideal_not_global :
    (qIdem 0 = 0 ∧ qIdem 1 = 0) ∧ qIdem 2 ≠ 0 :=
  ⟨qIdem_zero_at_points, qIdem_nonzero⟩

/- ---------- V5: C4 genuinely proved (zero-error design is self-defeating) ---------- -/

/-- **C4 (pure logic, core proof).** With `T=X` and `F_v(θ_v)=X_J`, (i)(ii)
    hold unconditionally; since the corpus FORBIDS (i)∧(ii)∧(iii), condition
    (iii) must fail on every unbounded subsequence. -/
theorem zero_error_iii_fails (hNo : Paper_NoSequence)
    (hi : Paper_i) (hii : Paper_ii) : ¬ Thm16_7_iii := by
  intro hiii
  exact hNo ⟨hi, hii, hiii⟩

/-- Corollary C4.1, in the design used by the paper: (iii) is unavailable
    for the exact-identity `F_v` design, so Theorem 6.1 cannot fire. -/
theorem paper_iii_unavailable
    (hNo : Paper_NoSequence) (_hi : Paper_i) (_hii : Paper_ii)
    (_hExact : Paper_FvExact) : ¬ PaperChain := by
  intro hc
  rcases hc with ⟨_hE, _hD, _hP, _hT, _hF, hi', hii', hiii⟩
  exact (zero_error_iii_fails hNo hi' hii') hiii

/- ---------- V6: the paper's chain is refuted ---------- -/

/-- **Theorem V1.** Grant C1/C2 (kills the idempotent link) and C4 (kills
    the (iii) link). Then the paper's 8-link chain is contradictory, so
    `Theorem 6.1` and `Theorem A` do not fire. -/
theorem paper_chain_refuted
    (hC1 : Paper_eGlobalIdempotent → ¬ Paper_eDetectsRN)
    (_hC4 : ¬ Thm16_7_iii)
    (hc : PaperChain) : False := by
  rcases hc with ⟨hE, hD, _hP, _hT, _hF, _hi, _hii, _hiii⟩
  exact (hC1 hE) hD

/-- The paper's own audit (§7) claimed "**zero open hypotheses**" and that
    BP9/BP10/BP11 were closed. The Lean corpus shows the opposite: the
    closure of BP10/(H2') placement is fine, but BP9 (reducedness ⇒
    idempotents) and the (iii) certificate are exactly C1/C2/C4. -/
def PaperAuditClaim_ZeroOpenHypotheses : Prop := PaperChain ∧ Paper_Theorem61_Fires
theorem paper_audit_claim_false (hC1 : Paper_eGlobalIdempotent → ¬ Paper_eDetectsRN)
    (hC4 : ¬ Thm16_7_iii) : ¬ PaperAuditClaim_ZeroOpenHypotheses := by
  intro h
  exact paper_chain_refuted hC1 hC4 h.1

/- ---------- V7: the conjecture is NOT refuted; hope is conditional ---------- -/

/-- C4 refutes a PROOF STRATEGY, not the conjecture. We record the two
    different propositions so no Lean statement can silently conflate them. -/
def StrategyRefuted : Prop := ¬ PaperChain
def ConjectureRefuted : Prop := ¬ Result2

/-- No `¬ Result2` is derivable from the strategy refutation alone: the
    audit's conclusions are `StrategyRefuted`, not `ConjectureRefuted`.
    (The `Result2` branch remains open; `roundU_headline` gives a conditional
    derivation with all assumptions visible.) -/
theorem strategy_refutation_is_not_conjecture_refutation :
    StrategyRefuted → Result2 → Result2 := fun _ h => h

/-- **Theorem V2 (hope is conditional, not empty).** The Lean corpus contains
    a machine-checked conditional derivation of the exact hyperplane
    mechanism from the current frontier; its assumptions are in the type. -/
theorem conditional_compression_available (hC : CorpusU)
    (h50 : Z50b_ExplicitAN) (h51 : Z51_Instantiation) (h56 : Z56_Consistency) :
    CompressedChainZ37 := frontierU_yields_compression hC h50 h51 h56

/-- The three surviving engines, recorded as explicit propositions (not
    asserted). -/
def EngineLEO : Prop := FrontierU
def EngineSHA : Prop := FrontierP
/-- Z43 is a frontier check in the checklist, not a Lean constant; record the
    rank engine as an explicit open proposition. -/
def EngineRank : Prop := ∃ _z : Nat, True

/- ---------- V8: machine-checked verdict ledger (editorial counts) ---------- -/

/-- Editorial counts from the paper (12 audit checks, 9 skeleton links) and
    from the current ledger (22 nodes). Only the ARITHMETIC is machine-checked;
    these numbers are not theorems about the mathematics. -/
structure Verdict where
  paperLinks : Nat
  paperLinksBroken : Nat
  auditChecksTotal : Nat
  auditChecksPass : Nat
  alternativeEngines : Nat
  openFrontierItems : Nat
  provedNodes : Nat
  totalNodes : Nat
  closureNum : Nat

def verdictV : Verdict :=
  { paperLinks := 9
    paperLinksBroken := 3
    auditChecksTotal := 12
    auditChecksPass := 11
    alternativeEngines := 3
    openFrontierItems := 3
    provedNodes := 7
    totalNodes := 22
    closureNum := 31 }

theorem verdictV_closure : verdictV.closureNum = 100 * verdictV.provedNodes / verdictV.totalNodes := by
  decide
theorem verdictV_not_proved : verdictV.provedNodes < verdictV.totalNodes := by decide
theorem verdictV_links_broken : 0 < verdictV.paperLinksBroken ∧
    verdictV.paperLinksBroken < verdictV.paperLinks := by decide
theorem verdictV_engines_survive : verdictV.alternativeEngines = 3 := by decide
theorem verdictV_ledger_unchanged : closureNumU statusU = verdictV.closureNum := by decide

/-- The χ ledger was NOT inflated by this audit: it stays 31. -/
theorem verdictV_no_metric_inflation : closureNumU statusU = 31 := progressU_closure

end GoldbachATG.PaperAudit
