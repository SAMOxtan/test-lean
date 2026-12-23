/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  THE PRECISE SHAPE OF J_A(C), A DEPENDENCY-GRAPH NECESSITY
  THEOREM, AND THE READING-DEPENDENCE OF THE ERROR EXPONENT
  (Study #86). Method = DEPENDENCY-GRAPH / INFORMATION-FLOW
  NECESSITY ANALYSIS WITH AN EXPLICIT READING-TAG AUDIT (SIXTH
  method in six rounds, no fixed grooves): 6 targeted web queries
  (2 calls) + 4 FULL-TEXT fetches (4/4 succeeded); NO direct
  conjecture-related keyword in ANY query; NO news; papers /
  lecture notes / reference / API docs only; fine-read sources
  fetched IN FULL (dr86/fine_reading.md), NOT abstracts.
  All-English dr86/result.md; Chinese (1)-(7) summary separate;
  TWO output products. Study 85's mandate: do NOT repeat the
  constant-shadow derivation or the countermodel separation;
  derive the precise J_A(C) shape from ATG:4086-4092 / (T8)(iii)
  / PAPER:430, OR prove that uniform C(B) does NOT yield
  effective N0 without poly constant effectivization. THIS
  ROUND DOES BOTH AND ADDS A THIRD RESULT.
  VERBATIM: ATG:4085 "**Fix a positive integer B and put
  t = ceil(J^B), q = floor(P^{1/10}), m = 2q, and
  U = T^{otimes t}**"; ATG:4090 "**The allowed contribution
  from Sigma dominates 5tH+q and the covering thresholds since
  Q/H is superpolynomial**"; ATG:4092 "**(16.10) X^{otimes t}
  = Tr_{K/Q}(xi U) + L, ||L||_F = J^{-omega(1)}**";
  ATG:4074 "**For arbitrarily large fixed C and all
  sufficiently large J depending on C**"; ATG:4077 "**sigma(F_v)
  can be approximated to Q J^C bits**"; ATG:4078-4079 "**The
  subset may depend on C, while the polynomials F_v, the gap g
  and all certificate bounds are independent of C**";
  PAPER:418 "**Error 2^{-Q J_A^C + Q*poly*(1+t)^{O(1)}} ->
  J_A^{-omega(1)}**", "**take the whole Pi ... independent of
  C**"; PAPER:430 "**J_A=m asymp log N -> infinity ... let N0
  be its supremum**"; PAPER:473 "**then extracting explicit
  J_A(C), gives N0**"; PAPER:476 "**OCR/formula check against
  original PDFs**" = AUDIT.
  THEOREM 86.A: powJ_pos86, powJ_add86, powJ_mono_exp86,
  powJ_two_ge_succ86; polyDeg86 / sizeTerm86 / errDom86;
  errDom_shape86 : 2 <= J -> errDom86 J (B+e+2) B e via calc
  J^e(1+J^B) <= 2J^{e+B} <= J*J^{e+B} = J^{e+B+1} <=
  J^{B+e+2}. ==> DERIVED SHAPE C = jAShape86 B e := B+e+2.
  THEOREM 86.B: Read86 = prod | pow; bits86; errDomRead86;
  bits86_agree_at_C1 (both Q*J); bits86_differ86 (6 vs 8 at
  Q=1,J=2,C=3); not_uniform_prod_reading86;
  jA_shape_reading_dependent86. ==> shape is READING-DEPENDENT;
  resolving the OCR superscript is PAPER:476's AUDIT, NOT
  decided here; do NOT generalize a flattened-superscript
  reading; do NOT take things for granted.
  THEOREM 86.C (S40 arXiv:2112.3677 FULL FETCH barrier plus
  "**not absolutely correct**" warning; S42 arXiv:2601.09702
  "**What is needed is a proof that evades all three
  barriers**"; S41 Hexagon "**explicit lower bounds ... for
  all q >= Q_0**", "**epistemic tier**", "**do not replace
  formal human peer review**"; S43 Lean Boolean quantifiers):
  Node86 (10 nodes), edges86 (13 edges = verbatim PAPER:473
  order), edgeOk86, wf86, all_pair_spec86, necessityB86
  (DERIVED transitive-closure invariant, NOT an asserted
  axiom), no_effective_N0_without_poly_eff86,
  uniformC_and_head_insufficient86 (explicit witness
  effNoPoly86 by decide) ==> Study 85 branch (b).
  HONEST: necessity INSIDE the corpus's dependency graph, NOT
  an unconditional impossibility theorem; monomial Nat shadows;
  no numerical N0; no decision on the OCR reading.
  CONCLUSION: the uniformity/analytic half REMAINS the single
  open gate and IS the conjecture itself.
  openGates86_conditional = 1, openGates86 = 3, k = 5.
  HONEST: no numerical N0; no uniform bound on poly constants;
  no proof Theorem 3.1 has an effective form; G3 NOT proved;
  Result1/Result2 OPEN; conjecture NOT refuted; no
  unconditional Result2; NO new axioms; NO proof smuggled;
  Nat/Bool/graph shadows NOT analytic theorems; forward86/
  reverse86 MODEL; corpus statements remain cited axioms;
  CI proves consistency only; NO ETA/probability;
  OPPORTUNISTIC but answers BOTH branches with REAL
  derivations and adds the reading-tag audit.
  NO pure expansion: forward86.length = forward85.length = 19.
  T86.1-T86.8, M127/M128, Z322-Z325, chain86_real 86
  anchored have-steps, 124-node ledger.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round86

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
open GoldbachATG.TwoReductions

/- ---------- 86.7 numeric ledger ---------- -/
theorem round86_frontier : frontierSize86 status86 = 51 := progress86_frontier
theorem round86_proved : provedCount86 status86 = 73 := progress86_proved
theorem round86_closure : closureNum86 status86 = 58 := progress86_closure
theorem round86_history : history86.length = 81 := progress86_history
theorem round86_partition : provedCount86 status86 + frontierSize86 status86 = claims86.length :=
  progress86_partition
theorem round86_closure_flat : closureNum85 status85 = closureNum86 status86 :=
  progress86_closure_flat
theorem round86_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress86_dmin
theorem round86_k_stays : openEdges86.length = 5 := k_stays86
theorem round86_reading : forward86.length = 19 /\ reverse86.length = 19 :=
  ⟨forward86_steps, reverse86_steps⟩
theorem round86_no_expansion : forward86.length = forward85.length := no_expansion86
/- Theorems 86.1-86.8 -/
theorem round86_thm1 (J B e : Nat) (hJ : 2 <= J) :
    errDom86 J (jAShape86 B e) B e := theorem86_1 J B e hJ
theorem round86_thm2 : jA_shape_reading_dependent86 := theorem86_2
theorem round86_thm3 (eff : Node86 -> Bool) (hwf : wf86 eff = true)
    (hn0 : eff .n0 = true) : eff .polyEff = true := theorem86_3 eff hwf hn0
theorem round86_thm4 (h : G3Shape84) :
    UniformA1A6_72 -> u67Statement68Prop := theorem86_4 h
theorem round86_thm5 : coreAdvanceProp86 := theorem86_5
theorem round86_thm6 : M127_Law := theorem86_6
theorem round86_thm7 : M128_Law := theorem86_7
theorem round86_thm8 : distanceProp86 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem86_8
theorem round86_Z322 : Z322_JAShape := Z322_holds
theorem round86_Z323 : Z323_ReadingAudit := Z323_holds
theorem round86_Z324 : Z324_Necessity := Z324_holds
theorem round86_Z325 : Z325_Frontier := Z325_holds
theorem round86_frontier_compiles : Frontier86 := frontier86_compiles
theorem round86_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round86_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round86_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round86
