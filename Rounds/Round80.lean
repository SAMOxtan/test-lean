/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  THE PROOF-OBLIGATION DAG OF THE VARYING-FAMILY TRANSFER,
  AND FRONTIER MINIMALITY (Study #80). Method changes
  AGAIN (do NOT think in fixed grooves): instead of
  splitting a statement (76), compiling an inequality
  chain (77), building an exponent dictionary (78), or
  attempting falsification (79), this round COMPILES THE
  PROOF OF THEOREM 16.7 AS A FINITE DEPENDENCY GRAPH of
  verbatim-anchored obligations and proves a FRONTIER-
  MINIMALITY theorem by a genuine reachability closure
  computation plus a REAL list induction. The point:
  stop treating himpl as an opaque implication field
  and LOCATE precisely which node remains.
  12 windows / 205 verbatim lines from 3 PRIMARY texts
  printed in THIS session (dr80/close_reading.md);
  all-English dr80/result.md; Chinese (1)-(7) summary
  separate; NO derived doc opened for reasoning; PAPER
  notice block filtered; local corpus only, NO web
  search, NO conjecture-related keyword.
  KEY ANCHORS: ATG:4080-4082 "We first isolate the
  distinguished tensor in the trace. Next we restore
  divisibility by lifting the finite-place approximants.
  Finally we use complex evaluations to approximate the
  correction tensors by sums of products with the
  required certificate bounds"; ATG:4083-4092 multiplier
  t=ceil(J^B), "5tH+q ... since Q/H is superpolynomial",
  (16.10); ATG:4094-4100 local inequality by telescoping;
  ATG:4101-4107 (16.11) "Here D=O(Pt) ... number is
  (Pt)^{O(1)}"; ATG:4109-4116 (16.12); ATG:4117-4128
  Lemma 16.3 coset, "Translating the finite ball changes
  its center but leaves its radius, hence the covering
  estimate, unchanged", Mv = sum u_mu c_mu; ATG:4139-4153
  "we use the smaller certificate bound on complex points
  in condition (iii)", "inverse Vandermonde matrices are
  therefore uniformly bounded", "Apply Lemma 16.6 ...
  with lambda >= 1/2"; ATG:4154-4170 term count
  poly+O(log t), "2^{-QJC+Q poly (1+t)^{O(1)}}",
  "For each fixed B choose C large enough", "bounds
  independent of C include those on degrees, coefficient
  norms and sizes ... Thus the certificate bounds in
  Lemma 16.2 are independent of B. That lemma now gives
  the contradiction"; ATG:4017 / 4033 / 4063 "Fix a prime
  p", "fix a closed polydisc", "the fixed parameter space
  above"; ATG:4058 "We keep the chart equation F fixed.
  The polynomial tensors Fv ... may vary with the place
  and with J"; ATG:4171 Cor 16.8 "without the flat
  theorem, using Theorem 2.1".
  THE DAG: 12 obligations (node 0 = ParameterSpace ...
  node 11 = Lemma 16.2 contradiction), 17 forward edges
  read off the proof's OWN cross-references; each edge
  anchored to a printed line, NONE invented.
  COMPILED: all_edges_forward80 (List.all, decide),
  forward_no_cycle80 (REAL omega), dag_acyclic80,
  reachIter80 (12-round transitive closure),
  reachable_from_gap80, allNodesReachable80,
  no_incoming80, unresolved_count80 = 1,
  unresolved_is_gap80 = [0], flip_all_closed80,
  flip_other_gap_fails80, cor168_scope80.
  GENUINE REAL INDUCTION (no decide):
  flip_resolves_of_only_gap80: for ANY list of
  (id,flag) pairs, if the only false flags sit at x,
  flipping x resolves the whole list.
  FRONTIER MINIMALITY: himpl is NOT an opaque one-line
  implication but a 12-node acyclic proof, 11 of whose
  nodes are discharged by Studies 72-79, with EXACTLY ONE
  frontier node (varying-family parameter-space
  uniformization), coherent with Studies 67-68's
  quantifier mismatch and Study 76's
  CUniformPolynomials76. This LOCATES G1's remaining
  core; it does NOT prove himpl.
  HONEST: DAG is a compiled MODEL of proof DEPENDENCIES,
  NOT a formalization of analytic statements; himpl NOT
  proved; node 0 NOT discharged; exact O(1) constants
  inside poly NOT recovered; 2JC verdict NOT a typeset
  recovery; U67 OPEN; GAP69 OPEN; Result1/Result2 OPEN;
  conjecture NOT refuted; NO proof claimed; r axiom;
  corpus granted; Nat shadows NOT analytic theorems;
  certificate fields and himpl remain [inference];
  CI proves consistency only; k=5 unchanged;
  openGates80=3; OPPORTUNISTIC by the ledger rule with
  a genuine dependency-graph compilation, reachability
  closure computation and real induction theorem.
  T80.1-T80.8, M115/M116, Z298-Z301, chain80_real 80
  anchored have-steps, 118-node ledger.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round80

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
open GoldbachATG.TwoReductions

/- ---------- 80.9 numeric ledger ---------- -/
theorem round80_frontier : frontierSize80 status80 = 51 := progress80_frontier
theorem round80_proved : provedCount80 status80 = 67 := progress80_proved
theorem round80_closure : closureNum80 status80 = 56 := progress80_closure
theorem round80_history : history80.length = 75 := progress80_history
theorem round80_partition : provedCount80 status80 + frontierSize80 status80 = claims80.length :=
  progress80_partition
theorem round80_closure_flat : closureNum79 status79 = closureNum80 status80 :=
  progress80_closure_flat
theorem round80_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress80_dmin
theorem round80_k_stays : openEdges80.length = 5 := k_stays80
theorem round80_reading : forward80.length = 15 /\ reverse80.length = 15 :=
  ⟨forward80_steps, reverse80_steps⟩
/- Theorems 80.1-80.8 -/
theorem round80_thm1 (x : Nat) (bs : List (Nat × Bool))
    (h : forall p, p ∈ bs -> p.2 = false -> p.1 = x) :
    allResolved80 (flip80 x bs) = true := theorem80_1 x bs h
theorem round80_thm2 : reachIter80 dag_edges80 12 0 11 = true := theorem80_2
theorem round80_thm3 : (obligationFlags80.filter (fun p => !(p.2))).length = 1 := theorem80_3
theorem round80_thm4 : forward80.length = 15 /\ reverse80.length = 15 := theorem80_4
theorem round80_thm5 : coreAdvanceProp80 := theorem80_5
theorem round80_thm6 : M115_Law := theorem80_6
theorem round80_thm7 : M116_Law := theorem80_7
theorem round80_thm8 : distanceProp80 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem80_8
theorem round80_Z298 : Z298_DAG := Z298_holds
theorem round80_Z299 : Z299_Minimality := Z299_holds
theorem round80_Z300 : Z300_Chain := Z300_holds
theorem round80_Z301 : Z301_Frontier := Z301_holds
theorem round80_frontier_compiles : Frontier80 := frontier80_compiles
theorem round80_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round80_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round80_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round80
