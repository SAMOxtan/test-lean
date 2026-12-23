/-
  Round58.lean — Deep Study 58 (Study #58, round file #46).

  CORE BREAK (Study #58). Four gaps from Study 57 are CLOSED by GENERAL
  forall theorems: sqrt-cutoff sufficiency for primePred53 (all n), all-point
  spectral comparison (all J,w,k), sieve budget <J*w, and Prop 3.1/Lemma 5.3
  literalisation. The two non-derivable gaps are CONVERTED into explicit
  interface contracts (SpectralInterface58 instantiated by phi_rank57;
  SemanticInterface58 + finite head), proven SUFFICIENT. Head extension shown
  COMPUTATIONAL. 13-stage forward/reverse, chain58_real 58 steps, M70*/M71*,
  33rd mechanism, 30-stage anatomy, Z210-Z213, 96-node ledger.
  Semantic edge STILL [inference]; k=5 unchanged. Local-corpus-only,
  NO web search. NO unconditional Result2; NO new axioms;
  NO proof of Goldbach.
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
import GoldbachATG.RouteGraph
import GoldbachATG.AssumptionCombination
import GoldbachATG.RouteAttempts
import GoldbachATG.BridgeLayers
import GoldbachATG.PrimalityBridge
import GoldbachATG.ArcCapacity
import GoldbachATG.RealObjects
import GoldbachATG.CoreAttack
import GoldbachATG.CrossDomain
import GoldbachATG.NewMath
import GoldbachATG.DeepProof57
import GoldbachATG.CoreBreak58
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round58

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.ArithmeticSaving
open GoldbachATG.ClosingConditional
open GoldbachATG.RouteGraph
open GoldbachATG.AssumptionCombination
open GoldbachATG.RouteAttempts
open GoldbachATG.BridgeLayers
open GoldbachATG.PrimalityBridge
open GoldbachATG.ArcCapacity
open GoldbachATG.RealObjects
open GoldbachATG.CoreAttack
open GoldbachATG.CrossDomain
open GoldbachATG.NewMath
open GoldbachATG.DeepProof57
open GoldbachATG.CoreBreak58
open GoldbachATG.TwoReductions

/- ---------- 58.7 numeric ledger ---------- -/
theorem round58_frontier : frontierSize58 status58 = 51 := progress58_frontier
theorem round58_proved : provedCount58 status58 = 45 := progress58_proved
theorem round58_closure : closureNum58 status58 = 46 := progress58_closure
theorem round58_history : history58.length = 53 := progress58_history
theorem round58_partition : provedCount58 status58 + frontierSize58 status58 = claims58.length :=
  progress58_partition
theorem round58_closure_flat : closureNum57 status57 = closureNum58 status58 :=
  progress58_closure_flat
theorem round58_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress58_dmin
theorem round58_k_stays : openEdges58.length = 5 := k_stays58
theorem round58_k_unchanged : openEdges58.length = openEdges49.length := k_unchanged58

/- ---------- Theorems 58.0-58.6 ---------- -/
theorem round58_thm0 (p : Nat → Bool) (k : Nat) :
    allUpTo58 p k = (List.range (k + 1)).all p := allUpTo_eq_range_all58 p k
theorem round58_thm1a : sqrtGeneralProp58 := sqrt_sufficiency_real58
theorem round58_thm1b (n : Nat) : primeSelf58 n = primePred53 n :=
  primeSelf_eq_primePred58 n
theorem round58_thm2 : allPointsGeneralProp58 := all_points_strict_general58
theorem round58_thm3 : sieveBudgetProp58 := sieve_budget_general58
theorem round58_thm4 : spectralContractProp58 := prop31_literal58
theorem round58_thm5 : semanticContractProp58 ∧ bridgeTailProp58 ∧ headMonotoneProp58 :=
  ⟨semantic_interface_gives_bridge58, bridge_tail_contract58, realHeadOk_monotone58⟩
theorem round58_thm6 : forward58.length = 13 ∧ reverse58.length = 13 ∧
    M70s_Law ∧ M71s_Law ∧ honestyProp56 :=
  ⟨forward58_steps, reverse58_steps, M70s_holds, M71s_holds, honesty56⟩

/- ---------- general sqrt ---------- -/
theorem round58_allUpTo_true (p : Nat → Bool) (k : Nat) :
    allUpTo58 p k = true ↔ ∀ d, d ≤ k → p d = true := allUpTo58_true58 p k
theorem round58_sq_gt_self (d : Nat) (h : 2 ≤ d) : d < d * d := sq_gt_self58 d h
theorem round58_sqrt_general (n : Nat) :
    primeSelf58 n = true ↔ (n > 1 ∧ noProperDiv58 n = true) :=
  sqrt_sufficiency_general58 n
theorem round58_noProper_eq (n : Nat) : noProperDiv58 n = noProperDivisor57 n :=
  noProper_eq_noProperDivisor58 n
theorem round58_prime_general_model :
    primePred53 97 = true ∧ noProperDivisor57 97 = true ∧
    primePred53 91 = false ∧ noProperDivisor57 91 = false :=
  primePred_general_model58

/- ---------- general all-point ---------- -/
theorem round58_pow2_pos (n : Nat) : 0 < pow2_57 n := pow2_pos58 n
theorem round58_pow2_strict (a b : Nat) (h : a < b) : pow2_57 a < pow2_57 b :=
  pow2_strict58 a b h
theorem round58_mul_sub_strict (J w k : Nat) (hk : 0 < k) (hkle : k ≤ J) (hw : 0 < w) :
    (J - k) * w < J * w := mul_sub_strict58 J w k hk hkle hw
theorem round58_all_points_big :
    allPointsStrict57 (circuit58 (1000 - 37) 7) (circuit58 1000 7) :=
  all_points_general_model58
theorem round58_obstruction_general (J w k : Nat)
    (hk : 0 < k) (hkle : k ≤ J) (hw : 0 < w)
    (hgap : phi_exp57 (circuit58 (J-k) w) < phi_exp57 (circuit58 J w)) :
    ¬ (∀ φ ∈ pointFamily57, phi_exp57 (circuit58 J w) ≤ φ (circuit58 (J-k) w)) :=
  comparison_obstruction_general58 J w k hk hkle hw hgap

/- ---------- sieve budget / contracts ---------- -/
theorem round58_sieve_closed (J w k : Nat) (hkle : k ≤ J) :
    (circuit56 (J-k) w).pi + k*w = (circuit56 J w).pi :=
  sieve_budget_closed58 J w k hkle
theorem round58_nonlocal_necessity (J w k C : Nat) (hkle : k ≤ J) (hC : C < k*w) :
    0 < (circuit56 J w).pi - ((circuit56 (J-k) w).pi + C) :=
  nonlocal_sieve_necessity58 J w k C hkle hC
theorem round58_nonlocal_cert : notPeriodicProp56 := nonlocal_certificate58
theorem round58_interface_instance :
    (∀ A B : SpecObj56, spectralInterface_rank58.phi (tensor56 A B) =
      spectralInterface_rank58.phi A * spectralInterface_rank58.phi B) ∧
    spectralInterface_rank58.gap 8 2 3 (by decide) (by decide) (by decide) :=
  ⟨(by intro A B; simpa [spectralInterface_rank58] using spectralInterface_rank58.hom A B),
   (by simpa [spectralInterface_rank58] using
      spectralInterface_rank58.gap 8 2 3 (by decide) (by decide) (by decide))⟩
theorem round58_interface_obstruction (I : SpectralInterface58) (J w k : Nat)
    (hk : 0 < k) (hkle : k ≤ J) (hw : 0 < w) :
    ¬ (I.phi (circuit58 J w) ≤ I.phi (circuit58 (J-k) w)) :=
  spectral_interface_obstruction58 I J w k hk hkle hw
theorem round58_semantic_results (I : SemanticInterface58) (h : RealGoldbach54) :
    Result2 ∧ Result1 := semantic_interface_gives_results58 I h
theorem round58_head20 : realHeadOk54 20 = true := realHeadOk20_58
theorem round58_route_statuses : routeStatusProp58 := route58_statuses

/- ---------- reach / methods ---------- -/
theorem round58_reach : reachRecordProp58 := reach_record58
theorem round58_M70s : M70s_Law := M70s_holds
theorem round58_M71s : M71s_Law := M71s_holds
theorem round58_58laws : methodology_laws58.length = 58 := methodology_laws58_count
theorem round58_33mechanisms : mechanisms58.length = 33 := mechanisms58_count
theorem round58_matrix198 : mechanisms58.length * systems32.length = 198 :=
  mechanism_matrix58_size
theorem round58_30stages : anatomy58.length = 30 := anatomy58_count

/- ---------- frontier ---------- -/
theorem round58_Z210 : Z210_GeneralSqrt := Z210_holds
theorem round58_Z211 : Z211_GeneralAllPoints := Z211_holds
theorem round58_Z212 : Z212_Contracts := Z212_holds
theorem round58_Z213 : Z213_Methods := Z213_holds
theorem round58_frontier_compiles : Frontier58 := frontier58_compiles
theorem round58_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction58 hp
theorem round58_still_irreducible : ReadElimination34 → Result2 :=
  frontier58_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round58_headline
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

end GoldbachATG.Rounds.Round58
