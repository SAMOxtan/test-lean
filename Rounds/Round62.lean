/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  USING THE PAPER'S OWN TECHNOLOGY (Study #62). Reads the PROOFS of
  ATG §17.1 / Lemma 17.1 / Thm 16.7 / Thm 8.3 / Cor 1.2 and ERH
  Thm 7.12, then assembles (MAIN') with a READ-ACCESS GATE: the
  Mask-theorem zero increment forces the §17.1 step to be a pure read,
  so Lemma 17.1's certificate bound w-g holds with C-independence
  (the C4 avoidance). GAP62 is the one remaining precise lemma.
  T62.1-T62.8, 17-stage forward/reverse, chain62_real 62 steps,
  M78*/M79*, Z226-Z229, 100-node ledger. r STILL an axiom;
  Result1/Result2 OPEN; k=5 unchanged. Local-corpus-only,
  NO web search. NO unconditional Result2; NO new axioms.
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
import GoldbachATG.WideSpan59
import GoldbachATG.EdgeDissolve60
import GoldbachATG.CoreCrack61
import GoldbachATG.Gate62
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round62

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
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.CoreCrack61
open GoldbachATG.Gate62
open GoldbachATG.TwoReductions

/- ---------- 62.4 numeric ledger ---------- -/
theorem round62_frontier : frontierSize62 status62 = 51 := progress62_frontier
theorem round62_proved : provedCount62 status62 = 49 := progress62_proved
theorem round62_closure : closureNum62 status62 = 49 := progress62_closure
theorem round62_history : history62.length = 57 := progress62_history
theorem round62_partition : provedCount62 status62 + frontierSize62 status62 = claims62.length :=
  progress62_partition
theorem round62_closure_rises : closureNum61 status61 < closureNum62 status62 :=
  progress62_closure_rises
theorem round62_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress62_dmin
theorem round62_k_stays : openEdges62.length = 5 := k_stays62
theorem round62_k_unchanged : openEdges62.length = openEdges49.length := k_unchanged62

/- Theorems 62.1-62.8 -/
theorem round62_thm1 : gateProp62 := fun m s hg h => hg h
theorem round62_thm2 : certProp62 := fun c h hc => hc
theorem round62_thm3 : c4AvoidProp62 := c4_avoided62
theorem round62_thm4 : thm83Prop62 := fun c h => h
theorem round62_thm5 : ∀ n w k : Nat, k ≤ n → n*w ≥ n*w-k := cor12_lower62
theorem round62_thm6 : ∀ m Delta maxP : Nat, maxP+Delta*m ≥ maxP := sum_rule62
theorem round62_thm7 : chainProp62 := gatePremises_give_cert62
theorem round62_thm8 : GAP62 → GAP62 := gap62_is_open_no_claim
theorem round62_M78s : M78s_Law := M78s_holds
theorem round62_M79s : M79s_Law := M79s_holds
theorem round62_chain : forward62.length = 17 ∧ reverse62.length = 17 ∧
    (realReach62_semantic = 2 ∧ realReach62_objects = 11 ∧
     realGap62 = 0 ∧ ForwardReach62_model = 6 ∧
     realReach62_semantic < BackwardNeed52) ∧ honestyProp56 :=
  ⟨forward62_steps, reverse62_steps, reach_record62, honesty56⟩

/- gate / mask -/
theorem round62_no_increment (m : Mask62) (h : noIncrement62 m) :
    m.r1 = m.r0 + m.rd := no_increment_equality62 m h
theorem round62_mask_tight (m : Mask62) (h : noIncrement62 m) :
    m.r0+m.rd ≤ m.r1 ∧ m.r1 ≤ m.r0+m.rd := mask_bounds_tight62 m h
theorem round62_gate_chain (m : Mask62) (s : Step62) (hg : gate62 m s)
    (h : noIncrement62 m) : s.corrRank = 0 ∧ s.readRank ≤ s.memoryBits :=
  gate_chain62 m s hg h
theorem round62_all_reads_zero (c : Circuit62) (h : allReads62 c) (s : Step62)
    (hs : s ∈ c.steps) : s.corrRank = 0 := all_reads_zero_corr62 c h s hs
theorem round62_cert (c : Circuit62) (h : allReads62 c) (hc : cIndependent62 c) :
    c.certBound = c.w - c.g := cert_of_all_reads62 c h hc
theorem round62_repair (s : Nat) (h : s ≥ 3000) :
    corrCap62 s ≤ corrBound62 s := repair_bound62 s h
theorem round62_admissible (e : Error62) (h : admissibleError62 e) :
    e.archErr ≠ 0 ∧ e.finiteErr ≠ 0 := admissible_implies_nonzero62 e h
theorem round62_thm83 (c : Corr62) (h : thm83_bound62 c)
    (hw : c.wY = c.Delta*c.logGammaInv2) :
    c.P ≥ c.wY - c.Delta*c.logGammaInv2 := thm83_implies_P_lower62 c h hw
theorem round62_sharp : ∀ d q r : Nat, r ≤ q → d*r+d*(q-r) ≥ d*q := thm83_sharp62
theorem round62_sum_mono (m1 m2 Delta maxP : Nat) (h : m1 ≤ m2) :
    maxP+Delta*m1 ≤ maxP+Delta*m2 := sum_rule_monotone62 m1 m2 Delta maxP h
theorem round62_cover_suff (c : Cover62) (h : covering62 c) :
    c.Q*c.rho ≥ 5*c.t*c.H + c.q16 := covering_sufficient62 c h
theorem round62_premises (G : GateChain62) (h : gatePremises62 G) :
    G.circuit.certBound = G.circuit.w - G.circuit.g := gatePremises_give_cert62 G h
theorem round62_premises_corr (G : GateChain62) (h : gatePremises62 G)
    (s : Step62) (hs : s ∈ G.circuit.steps) : s.corrRank = 0 :=
  gatePremises_give_no_corr62 G h s hs

/- frontier -/
theorem round62_Z226 : Z226_Gate := Z226_holds
theorem round62_Z227 : Z227_CorpusMechanisms := Z227_holds
theorem round62_Z228 : Z228_Methods := Z228_holds
theorem round62_Z229 : Z229_Honest := Z229_holds
theorem round62_frontier_compiles : Frontier62 := frontier62_compiles
theorem round62_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round62_still_irreducible : ReadElimination34 → Result2 :=
  frontier61_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round62_headline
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

end GoldbachATG.Rounds.Round62
