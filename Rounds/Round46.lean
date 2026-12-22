/-
  Round46.lean — Deep Study 46 (Study #46, round file #34).

  PROOF-SEEKING ROUND: explicit candidate increment G_46, the shortest
  conditional proof of Result 2, reduction of Result 1 to ONE effective
  verification, ClosingHypothesis46 -> Result2 AND Result1, and chain46_real
  — a REAL 36-step proof terminating in `Result2 AND Result1` under explicit
  hypotheses. KEY POSITIVE THEOREM: result1_implies_result2_46 (Result1 =>
  Result2 with witness 2). M46*/M47*, 46 laws, 21x6=126 matrix, 18-stage
  anatomy, 74-node ledger. NO unconditional Result2; NO new axioms.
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
import GoldbachATG.MethodologyCompare
import GoldbachATG.KJChannel
import GoldbachATG.FirstOrderJet
import GoldbachATG.ReadingIncrement
import GoldbachATG.NormalizedUnits
import GoldbachATG.EntropyUnits
import GoldbachATG.SingleModel
import GoldbachATG.CategoryGap
import GoldbachATG.MotherInequality
import GoldbachATG.SharedLink
import GoldbachATG.JetMeasurement
import GoldbachATG.HardCore
import GoldbachATG.OmegaIncrement
import GoldbachATG.ChannelLocalization
import GoldbachATG.BetaBudget
import GoldbachATG.Conservation36
import GoldbachATG.DivisibilityExcess
import GoldbachATG.ValuationLadder
import GoldbachATG.SignedUnit
import GoldbachATG.PlaceFixedness
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
import GoldbachATG.AdelicCharge
import GoldbachATG.AbcTemplate
import GoldbachATG.ArithmeticSaving
import GoldbachATG.ClosingConditional
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round46

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.ArithmeticSaving
open GoldbachATG.ClosingConditional
open GoldbachATG.TwoReductions

/- ---------- 46.7 numeric ledger ---------- -/
theorem round46_frontier : frontierSize46 status46 = 41 := progress46_frontier
theorem round46_proved : provedCount46 status46 = 33 := progress46_proved
theorem round46_closure : closureNum46 status46 = 44 := progress46_closure
theorem round46_history : history46.length = 41 := progress46_history
theorem round46_partition : provedCount46 status46 + frontierSize46 status46 = claims46.length :=
  progress46_partition
theorem round46_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round46_chi_flat : closureNum46 status46 = closureNum45 status45 :=
  progress46_chi_flat

/- ---------- Theorem 46.1: candidate and shortest Result 2 ---------- -/
theorem round46_cand_all_six : ExplicitFrontier45 cand46 := cand46_all_six
theorem round46_funded : funded45 cand46 = 2400 := cand46_funded
theorem round46_required : required45 cand46 = 2471 := cand46_required
theorem round46_closing_ineq : (2400:Nat) < 2471 := cand46_closing_inequality
theorem round46_kg_bound : (5:Nat)*600 ≥ 2471 := cand46_kg_bound
theorem round46_contradiction (BKG : Nat)
    (hW : ExplicitFrontier45 cand46) (hLo : required45 cand46 ≤ BKG)
    (hHi : BKG ≤ funded45 cand46) : False :=
  cand46_contradiction46 BKG hW hLo hHi
theorem round46_closing_result2 (BKG : Nat) (hLo : required45 cand46 ≤ BKG)
    (hHi : BKG ≤ funded45 cand46) (hBad : ¬ Result2 → BadHypothesis) : Result2 :=
  closing_result2_46 BKG hLo hHi hBad

/- ---------- Theorem 46.2: Result 1 reduction ---------- -/
theorem round46_finite_steps : finiteSteps46 1000 = 998 := finite_steps_count46
theorem round46_finite_bound : (1000:Nat) ≤ 2^64 := finite_bound46
theorem round46_result1_reduction (N0 bound steps : Nat)
    (hTail : ∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)
    (hv : EffectiveVerification46 N0 bound steps) : Result1 :=
  result1_reduction46 N0 bound steps hTail hv
theorem round46_result1_of_result2 (hR2 : Result2) (bound steps : Nat)
    (hv : ∀ N0 : Nat, (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1) →
          EffectiveVerification46 N0 bound steps) : Result1 :=
  result1_of_result2_46 hR2 bound steps hv
theorem round46_KEY_result1_implies_result2 (h : Result1) : Result2 :=
  result1_implies_result2_46 h
theorem round46_iff (N0 bound steps : Nat) (hN0 : 2 ≤ N0) :
    Result1 ↔ ((∀ N : Nat, IsEven N → N > 2 → N ≤ N0 → r N ≥ 1) ∧
               (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)) :=
  result1_head_tail_iff46 N0 bound steps hN0
theorem round46_core_point (h : Result1) : Result2 ∧ Result1 := core_point46 h

/- ---------- Theorem 46.3: closing conditional ---------- -/
theorem round46_closing (N0 bound steps BKG : Nat)
    (h : ClosingHypothesis46 N0 bound steps BKG) : Result2 ∧ Result1 :=
  closing46 N0 bound steps BKG h
theorem round46_strength (N0 bound steps BKG : Nat)
    (hC : ClosingHypothesis46 N0 bound steps BKG) (hRead : ReadElimination34) :
    Result2 ∧ Result2 := strength46 N0 bound steps BKG hC hRead
theorem round46_closing_core (N0 bound steps BKG : Nat)
    (h : ClosingHypothesis46 N0 bound steps BKG) : Result1 :=
  closing46_core N0 bound steps BKG h

/- ---------- methodology ---------- -/
theorem round46_M46s : M46s_Law := M46s_holds
theorem round46_M47s : M47s_Law := M47s_holds
theorem round46_forty_six_laws : methodology_laws46.length = 46 := methodology_laws46_count
theorem round46_twenty_one_mechanisms : mechanisms46.length = 21 := mechanisms46_count
theorem round46_matrix126 : mechanisms46.length * systems32.length = 126 :=
  mechanism_matrix46_size
theorem round46_eighteen_stages : stages46.length = 18 := stages46_count

/- ---------- frontier ---------- -/
theorem round46_Z162 : Z162_CandidateIncrement := Z162_holds
theorem round46_Z163 : Z163_ShortestConditional := Z163_holds
theorem round46_Z164 : Z164_Result1Reduction := Z164_holds
theorem round46_Z165 : Z165_Methods := Z165_holds
theorem round46_frontier_compiles : Frontier46 := frontier46_compiles
theorem round46_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction46 hp
theorem round46_still_irreducible : ReadElimination34 → Result2 :=
  frontier46_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round46_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27) (_hFront28 : Frontier28) (_hFront29 : Frontier29)
    (_hFront30 : Frontier30) (_hFront31 : Frontier31) (_hFront32 : Frontier32)
    (_hFront33 : Frontier33) (_hFront34 : Frontier34) (_hFront35 : Frontier35)
    (_hFront36 : Frontier36) (_hFront37 : Frontier37) (_hFront38 : Frontier38)
    (_hFront39 : Frontier39) (_hFront40 : Frontier40) (_hFront41 : Frontier41)
    (_hFront42 : Frontier42) (_hFront43 : Frontier43) (_hFront44 : Frontier44)
    (_hFront45 : Frontier45) (_hFront46 : Frontier46)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction)
    (_hPacking : GoldbachPacking) (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round46
