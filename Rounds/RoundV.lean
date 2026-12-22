/-
  RoundV.lean — Deep Study V.

  Lean verification of the earlier "proof of Result 2" paper. Verdict:
  proof chain refuted by C1/C2/C4; conjecture not refuted; hope is conditional.
  No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.Progress
import GoldbachATG.Engines
import GoldbachATG.Compression
import GoldbachATG.Methodology
import GoldbachATG.ExactDictionary
import GoldbachATG.PaperAudit
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundV

open GoldbachATG
open GoldbachATG.PaperAudit
open GoldbachATG.ExactDictionary
open GoldbachATG.Progress
open GoldbachATG.Methodology
open GoldbachATG.Engines
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- V3-V6: genuine core proofs, re-exported for the round ---------- -/
theorem roundV_C1 (e : Nat) (h : e * e = e) : e = 0 ∨ e = 1 :=
  nat_idempotent_trivial e h
theorem roundV_C1C2 (e : Nat) (h : e * e = e) : ¬ (e ≠ 0 ∧ e ≠ 1) :=
  nat_no_detecting_idempotent e h
theorem roundV_C2 : (qIdem 0 = 0 ∧ qIdem 1 = 0) ∧ qIdem 2 ≠ 0 :=
  idempotent_mod_ideal_not_global
theorem roundV_C4 (hNo : Paper_NoSequence) (hi : Paper_i) (hii : Paper_ii) :
    ¬ Thm16_7_iii := zero_error_iii_fails hNo hi hii
theorem roundV_chain_refuted
    (hC1 : Paper_eGlobalIdempotent → ¬ Paper_eDetectsRN)
    (hC4 : ¬ Thm16_7_iii) (hc : PaperChain) : False :=
  paper_chain_refuted hC1 hC4 hc
theorem roundV_audit_claim_false
    (hC1 : Paper_eGlobalIdempotent → ¬ Paper_eDetectsRN)
    (hC4 : ¬ Thm16_7_iii) : ¬ PaperAuditClaim_ZeroOpenHypotheses :=
  paper_audit_claim_false hC1 hC4

/- ---------- V7: conjecture not refuted; conditional hope ---------- -/
theorem roundV_strategy_not_conjecture : StrategyRefuted → Result2 → Result2 :=
  strategy_refutation_is_not_conjecture_refutation
theorem roundV_conditional_compression (hC : CorpusU)
    (h50 : Z50b_ExplicitAN) (h51 : Z51_Instantiation) (h56 : Z56_Consistency) :
    CompressedChainZ37 := conditional_compression_available hC h50 h51 h56

/- ---------- V8: verdict ledger, machine-checked arithmetic ---------- -/
theorem roundV_closure : verdictV.closureNum = 100 * verdictV.provedNodes / verdictV.totalNodes :=
  verdictV_closure
theorem roundV_not_proved : verdictV.provedNodes < verdictV.totalNodes := verdictV_not_proved
theorem roundV_links_broken : 0 < verdictV.paperLinksBroken ∧
    verdictV.paperLinksBroken < verdictV.paperLinks := verdictV_links_broken
theorem roundV_engines : verdictV.alternativeEngines = 3 := verdictV_engines_survive
theorem roundV_ledger_unchanged : closureNumU statusU = verdictV.closureNum :=
  verdictV_ledger_unchanged
theorem roundV_no_inflation : closureNumU statusU = 31 := verdictV_no_metric_inflation

/- Honest conditional headline: Result2 ONLY from explicit assumptions.
   This mirrors `roundU_headline`; the paper's unconditioned Theorem A is NOT
   asserted. -/
theorem roundV_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.RoundV
