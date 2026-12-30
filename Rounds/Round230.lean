/-
  Round 230 (English). FINAL-CHAIN AUDIT AND EFFECTIVISATION — no new
  theory; rebuild the dependency graph, audit the algebraic-projection
  route, and localise the effective-constant gap.

  Answer to the user's directive "先确定当前证明究竟走到了哪里":
  BT.1 / BR.11 / BS.7 / BU9 / 第16轮 occur in NO .lean file; they are
  NARRATIVE checklist labels. The cumulative documents are at Study 229 /
  checklist ㊿㊺₁₅₄ (CI 52754959560 / 2136383 green), while "Deep Study
  159" is ONE earlier mainline section and the checklist's rolling chapters
  are the R1-R15/BU/BT series — two numbering systems, not one sequence.

  Audit A (idempotent <=> r_N>=1): REFUTED by
  nat_no_detecting_idempotent + idempotent_mod_ideal_not_global.
  Audit B (holomorphic rigidity range): bounded, by
  fixed_polydisc_impossible68.
  Audit C (certificate independence): fails by
  zero_error_iii_fails + paper_audit_claim_false; Thm16_7_iii is the
  C-fixed / J-large dependency BU9.4 must effectivise.
  Verdict: paper_chain_refuted gives StrategyRefuted, NOT
  ConjectureRefuted.

  U1/U2: the only Result2 chain (k3_impl -> result2_of_corpus_W1_W2) has
  NINE antecedents, all axioms or open conditions; Result2 is a def. The
  checklist line "(U1)→(U2) ✅ granted | user convention" is a META
  CONVENTION incompatible with (U2)'s definition and is downgraded.

  BU9: result1_reduction46 / result1_of_result2_46 /
  result1_head_tail_iff46 give the exact reduction — Result 2 supplies the
  tail, Result 1 needs the finite head verification at THAT threshold.
  N0of48 is an explicit function but its docstring says SHAPE, not an
  evaluated real constant; Thm16_7_iii has no effective J0.

  README hard rules: no `theorem Result2`; registered in lakefile.toml
  roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.FinalChainAudit230
import GoldbachATG.PaperAudit
import GoldbachATG.Gate68
import GoldbachATG.ClosingConditional
import GoldbachATG.AssumptionCombination
import GoldbachATG.W1W2
import GoldbachATG.Corpus
import GoldbachATG.SiteTransfer229
import Rounds.Round229

namespace GoldbachATG.Rounds.Round230

open GoldbachATG.FinalChainAudit230
open GoldbachATG.PaperAudit
open GoldbachATG.Gate68
open GoldbachATG.ClosingConditional
open GoldbachATG.AssumptionCombination
open GoldbachATG.SiteTransfer229

def chain230 : List String :=
  ["rebuild dependency graph from actual Lean declarations",
   "9 antecedents, k3_impl is an axiom, Result2 is a def",
   "audit A: global idempotent cannot detect r_N",
   "audit B: fixed polydisc blocked for unbounded J",
   "audit C: zero-error design kills (iii)",
   "verdict: StrategyRefuted, not ConjectureRefuted",
   "U1/U2 boundary: downgrade granted-by-convention",
   "BU9: effective J0 + head certificate at that N0",
   "Result2"]

theorem chain230_length : chain230.length = 9 := by native_decide

def Z230_Audit : Prop :=
  Statement230 ∧
  (∀ x ∈ NarrativeOnly230, ¬ (x ∈ KernelTheoremNames230)) ∧
  (Result2 ↔ ∃ N₀ : Nat, ∀ N : Nat, IsEven N → N > N₀ → r N ≥ 1) ∧
  (StrategyRefuted → Result2 → Result2) ∧
  (classification_ledger230.completeProofs = 0) ∧
  chain230.length = 9

theorem Z230_holds : Z230_Audit := by
  exact ⟨statement230, narrative_not_kernel230, by rfl,
    strategy_refutation_is_not_conjecture_refutation,
    classification_closure230.1, chain230_length⟩

theorem round230_thm1 : Statement230 := statement230

/-- The exact effectivity statement, with EVERY assumption in the type. -/
theorem round230_thm2 (hR2 : Result2) (bound steps : Nat)
    (hv : ∀ N0 : Nat, (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1) →
      EffectiveVerification46 N0 bound steps) : Result1 :=
  result2_needs_head230 hR2 bound steps hv

end GoldbachATG.Rounds.Round230
