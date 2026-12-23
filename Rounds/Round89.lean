/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  PADOA TWO-MODEL / FINITE-MODEL INDEPENDENCE DERIVATION +
  TILING-LOCATION DUAL: THE FIVE EFFECTIVIZATIONS ARE LOGICALLY
  INDEPENDENT (NO FOUR IMPLY THE FIFTH), AND THE CONVERSE
  Metastable87 -> Eventual87 IS DERIVED UNDER A LOCATION BOUND
  (Study #89). NINTH method (no fixed grooves): 81 expressibility;
  82 quantifier shape; 83 Padoa on FORMULAS; 84 derivation
  +cross-check; 85 constant chain+countermodel; 86 dependency
  graph necessity+reading audit; 87 proof-mining/Herbrand
  unwinding/majorant composition; 88 oscillation/fluctuation
  budget/learnability; 89 = PADOA TWO-MODEL COUNTERMODEL FAMILY
  ON THE FINITE DEPENDENCY GRAPH wf86 (a DIFFERENT object from
  83's formula Padoa) PLUS the TILING / LOCATION-BOUND DUAL on
  the block-index sequence. 3 web_search calls (9 targeted
  queries) + 10 full-text fetch attempts (8 succeeded, 2 FAILED:
  Hodges history06.pdf not retrievable; ScienceDirect
  S0168007213001139 robots-forbidden); NO direct conjecture-
  related keyword, NO news, papers/lecture notes/reference pages
  only; fine-read sources fetched IN FULL (dr89/fine_reading.md),
  NOT abstracts. All-English dr89/result.md; Chinese (1)-(7)
  summary separate; TWO output products. Study 88's mandate:
  NO fluctuation/learnability derivation repeat, NO rate-
  unification repeat; prove the five effectivizations LOGICALLY
  INDEPENDENT via a Padoa-style family of explicit assignments and
  a REAL List.all reflection, OR derive Metastable87 -> Eventual87
  under S65's learnability bound by supplying a LOCATION bound on
  bad indices. BOTH BRANCHES ARE CLOSED HERE.
  VERBATIM: Gate86 "**Verbatim transcription of PAPER:473's
  dependency ORDER: five effectivizations -> J_A(C) -> N_0**",
  13 edges, edgeOk86/wf86; Gate87 "**Five slots = verbatim
  PAPER:473 order: (T9) covering, Banaszczyk, (T7) separations,
  (16.12) sizes, error exponent**"; Gate88 shiftCounter88,
  goodBlock88, all_nat_spec88, shift_iter_ge_k88;
  PAPER:473 "**then extracting explicit J_A(C), gives N0. This
  is effective analytic/geometric number theory, not parameter
  tuning**".
  S79 (Princeton FULL FETCH) "**To prove the independence of a
  concept from the other concepts occurring in a theory Padoa
  proposed a new method: find a true interpretation ... that
  remains a true interpretation when solely the meaning of that
  concept is changed**"; "**his so-called 'two-model method'**";
  "**Sufficiency is clear ... two such models could not exist**";
  "**Beth showed that ... two models of the theory exist that
  differ only in the interpretation of the term in question**".
  S80 (RAND FULL FETCH) "**finding two interpretations of the
  axioms of the theory such that 'a' ... has two different
  interpretations, while the remaining primitives, in set B,
  have the same interpretation**"; "**in order to use the method
  nontrivially, one must have a nontrivial theory**".
  S81 (Zoboko FULL FETCH) "**it is sufficient to provide two
  models m and m' of Sigma in each of which the terms of T have
  the same meaning, but in which t has different meanings**".
  S82 (BIRS Avigad FULL FETCH) "**1. For some n, there are no
  1's beyond position n. 2. For some k, there are at most
  k-many 1's ... These make very different existence claims**";
  "**What other data can be computed?**".
  S83 (Specker FULL FETCH) "**The sequence marks the limit of
  proof mining**"; "**only in the metastable form**".
  S84 (Pischke FULL FETCH) "**Definition 1 (Fluctuations for
  formulas) ... J_{N,A} ... < N**"; "**e is a learnability
  bound for A <=> J_{infty, not A} <= e**".
  S85 (zbMATH FULL FETCH) "**if a certain gap condition is
  satisfied, then B and L yield a bound on the number of
  possible fluctuations**". S86 (MSE FULL FETCH) "**I0 and I1,
  as well as I1 and I2, are consecutive closed intervals ...
  which is very simple to prove by induction**"; Dedekind
  "**h(0)=x and forall m (h(m+1)=f(h(m)))**".
  THEOREM 89.A: five89, all_node_spec89 (REAL List.all
  reflection), padoa89/padoaTwin89 (EXPLICIT twin family),
  wf86_padoa89, wf86_padoaTwin89 (HONEST restriction to five89;
  FAILS for i=n0), padoa_omits89, padoa_keeps89,
  padoa_agrees_off89, PadoaPair89, padoa_pair89,
  FourImplyFifth89, padoa_kills_four_implies89 (Padoa
  SUFFICIENCY), not_four_imply_fifth89, FiveIndep89,
  five_indep89 ==> NO FOUR IMPLY THE FIFTH over wf86.
  wf86_jAofC_all_five89 JOINT NECESSITY (independence NOT
  refutation), necessityB86 still gives n0 -> polyEff.
  THEOREM 89.A': field89, majorantExcept89, FourSlots89,
  IndepMajorant89, not_four_slots89, slots_indep89 ==> the
  SAME independence at the Majorant87 FUNCTION-SLOT level.
  THEOREM 89.B: blockStep89, tile89 (REAL induction tiling
  lemma), LocBound89, loc_to_eventual89, eventual_to_loc89,
  metastable_and_loc_to_eventual89, LocEventualIff89,
  loc_eventual_iff89 ==> the CONVERSE Metastable87 -> Eventual87
  DERIVED CONSTRUCTIVELY under the LOCATION bound on bad BLOCK
  indices (S82 claim 1 NOT claim 2; S84 < N; S85 gap condition).
  NO Classical.choice.
  HONEST: (T8) remains cited corpus axiom; r has no primality
  predicate; NO numerical N_0; NO unconditional Result2;
  NO proof of the conjecture; the five ANALYTIC effectivizations
  are NOT effected here; independence is NOT refutation; a
  Metastable87 rate ALONE is not asserted to give Eventual87;
  NO new axioms; NO Classical.choice; OPPORTUNISTIC (k=5) but
  BOTH branches of 88's mandate closed with a NINTH new method.
  openGates89_conditional=1, openGates89=3, k=5; NO pure
  expansion forward89.length=forward88.length=19; T89.1-T89.8
  M133/M134 Z334-Z337 chain89_real 89 steps 127-node ledger.
  NO unconditional Result2; NO new axioms.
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
import GoldbachATG.Gate63
import GoldbachATG.Gate64
import GoldbachATG.Gate65
import GoldbachATG.Gate66
import GoldbachATG.Gate67
import GoldbachATG.Gate68
import GoldbachATG.Gate69
import GoldbachATG.Gate70
import GoldbachATG.Gate71
import GoldbachATG.Gate72
import GoldbachATG.Gate73
import GoldbachATG.Gate74
import GoldbachATG.Gate75
import GoldbachATG.Gate76
import GoldbachATG.Gate77
import GoldbachATG.Gate78
import GoldbachATG.Gate79
import GoldbachATG.Gate80
import GoldbachATG.Gate81
import GoldbachATG.Gate82
import GoldbachATG.Gate83
import GoldbachATG.Gate84
import GoldbachATG.Gate85
import GoldbachATG.Gate86
import GoldbachATG.Gate87
import GoldbachATG.Gate88
import GoldbachATG.Gate89
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round89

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
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
open GoldbachATG.Gate66
open GoldbachATG.Gate67
open GoldbachATG.Gate68
open GoldbachATG.Gate69
open GoldbachATG.Gate70
open GoldbachATG.Gate71
open GoldbachATG.Gate72
open GoldbachATG.Gate73
open GoldbachATG.Gate74
open GoldbachATG.Gate75
open GoldbachATG.Gate76
open GoldbachATG.Gate77
open GoldbachATG.Gate78
open GoldbachATG.Gate79
open GoldbachATG.Gate80
open GoldbachATG.Gate81
open GoldbachATG.Gate82
open GoldbachATG.Gate83
open GoldbachATG.Gate84
open GoldbachATG.Gate85
open GoldbachATG.Gate86
open GoldbachATG.Gate87
open GoldbachATG.Gate88
open GoldbachATG.Gate89
open GoldbachATG.TwoReductions

/- ---------- 89.7 numeric ledger ---------- -/
theorem round89_frontier : frontierSize89 status89 = 51 := progress89_frontier
theorem round89_proved : provedCount89 status89 = 76 := progress89_proved
theorem round89_closure : closureNum89 status89 = 59 := progress89_closure
theorem round89_history : history89.length = 84 := progress89_history
theorem round89_partition : provedCount89 status89 + frontierSize89 status89 = claims89.length :=
  progress89_partition
theorem round89_closure_flat : closureNum88 status88 = closureNum89 status89 :=
  progress89_closure_flat
theorem round89_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress89_dmin
theorem round89_k_stays : openEdges89.length = 5 := k_stays89
theorem round89_reading : forward89.length = 19 /\ reverse89.length = 19 :=
  ⟨forward89_steps, reverse89_steps⟩
theorem round89_no_expansion : forward89.length = forward88.length := no_expansion89
/- Theorems 89.1-89.8 -/
theorem round89_thm1 (l : List Node86) (P : Node86 -> Bool) :
    l.all P = true ↔ ∀ x, x ∈ l → P x = true := theorem89_1 l P
theorem round89_thm2 (i : Node86) (hi : i ∈ five89) : PadoaPair89 i :=
  theorem89_2 i hi
theorem round89_thm3 : FiveIndep89 := theorem89_3
theorem round89_thm4 : SlotsIndep89 := theorem89_4
theorem round89_thm5 (eff : Node86 -> Bool) (hwf : wf86 eff = true)
    (hj : eff Node86.jAofC = true) : five89.all eff = true :=
  theorem89_5 eff hwf hj
theorem round89_thm6 (g : Nat -> Nat) (B : Nat) :
    forall d m : Nat, iter87 (shiftCounter88 g) B 0 <= m ->
      m = iter87 (shiftCounter88 g) B 0 + d ->
      exists n, B <= n ∧ iter87 (shiftCounter88 g) n 0 <= m ∧
        m < iter87 (shiftCounter88 g) (n + 1) 0 := theorem89_6 g B
theorem round89_thm7 (G : Nat -> Bool) (g : Nat -> Nat) (B : Nat)
    (h : Metastable87 G) (hloc : LocBound89 G g B) : Eventual87 G :=
  theorem89_7 G g B h hloc
theorem round89_thm8 : M133_Law /\ M134_Law /\ distanceProp89 /\
    stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem89_8
theorem round89_Z334 : Z334_Padoa := Z334_holds
theorem round89_Z335 : Z335_Independence := Z335_holds
theorem round89_Z336 : Z336_Location := Z336_holds
theorem round89_Z337 : Z337_Frontier := Z337_holds
theorem round89_frontier_compiles : Frontier89 := frontier89_compiles
theorem round89_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round89_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round89_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round89
