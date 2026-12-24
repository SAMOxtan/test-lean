/-
  Round95.lean — Deep Study 95 (Study #95, round file #83).

  FIFTEENTH method: MINOR-GCD HEIGHT INVERSION / INVARIANT
  COEFFICIENT-SIZE EFFECTIVIZATION (MGHI). Study 94's open
  FIRST branch (effectivize ONE of the five analytic items) is
  TAKEN for the (16.12) sizes item at the ARITHMETIC level, via
  Bombieri-Vaaler Theorem 2, Vaaler's cube-slicing theorem,
  Minkowski's second theorem and the polynomial-time normalized
  determinant reformulation. 3 web_search calls (9 targeted
  queries; no direct-conjecture-related keyword, no news) +
  8 full-text fetch attempts (7 succeeded, 1 FAILED: ScienceDirect
  robots); fine-read IN FULL, NOT abstracts; all-English
  dr95/result.md; Chinese (1)-(7) summary; TWO output products.
  NO new axioms, NO Classical.choice.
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
import GoldbachATG.Gate90
import GoldbachATG.Gate91
import GoldbachATG.Gate92
import GoldbachATG.Gate93
import GoldbachATG.Gate94
import GoldbachATG.Gate95
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round95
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
open GoldbachATG.Gate90
open GoldbachATG.Gate91
open GoldbachATG.Gate92
open GoldbachATG.Gate93
open GoldbachATG.Gate94
open GoldbachATG.Gate95
open GoldbachATG.TwoReductions
/- ---------- 95.5 numeric ledger ---------- -/
theorem round95_frontier : frontierSize95 status95 = 51 := progress95_frontier
theorem round95_proved : provedCount95 status95 = 82 := progress95_proved
theorem round95_closure : closureNum95 status95 = 61 := progress95_closure
theorem round95_history : history95.length = 90 := progress95_history
theorem round95_partition : provedCount95 status95 + frontierSize95 status95 = claims95.length :=
  progress95_partition
theorem round95_closure_flat : closureNum94 status94 = closureNum95 status95 :=
  progress95_closure_flat
theorem round95_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress95_dmin
theorem round95_k_stays : openEdges95.length = 5 := k_stays95
theorem round95_reading : forward95.length = 19 /\ reverse96.length = 19 :=
  ⟨forward95_steps, reverse96_steps⟩
theorem round95_no_expansion : forward95.length = forward94.length := no_expansion95
/- Theorems 95.1-95.8 -/
theorem round95_thm1 : forall (s : Sys95),
    s.minorGcd * covolume95 s = s.gramDet := theorem95_1
theorem round95_thm2 : forall (s : Sys95) (w : Nat) (hw : 1 <= w),
    covolume95 (scaleSys95 s w hw) = covolume95 s := theorem95_2
theorem round95_thm3 : forall (a b e : Nat), a <= b -> pow95 a e <= pow95 b e :=
  theorem95_3
theorem round95_thm4 : forall b, b + 1 <= pow95 2 b := theorem95_4
theorem round95_thm5 : forall (l : List Nat) (x : Nat),
    l.all (fun y => decide (1 <= y)) = true -> x ∈ l -> x <= prod95 l :=
  theorem95_5
theorem round95_thm6 : forall (b : Basis95) (x : Nat), x ∈ b.norms ->
    forall bits, pow95 2 bits <= x -> bits <= b.covol := theorem95_6
theorem round95_thm7 : forall (s : Sys95),
    sizeChainBound95 s <= n0Shadow95 s := theorem95_7
theorem round95_thm8 : M145_Law /\ M146_Law /\ distanceProp95 /\
    eff95.size1612 = true /\ stepLedger71.length = 3000 := theorem95_8
theorem round95_Z358 : Z358_Height := Z358_holds
theorem round95_Z359 : Z359_Size := Z359_holds
theorem round95_Z360 : Z360_Status := Z360_holds
theorem round95_Z361 : Z361_Frontier := Z361_holds
theorem round95_frontier_compiles : Frontier95 := frontier95_compiles
theorem round95_invariance :
    covolume95 (scaleSys95 demoSys95 2 (by decide)) = covolume95 demoSys95 /\
    naiveScaled95 5 3 2 2 > naiveScaled95 5 3 2 1 := invariance_failure95
theorem round95_one_of_five :
    ([eff95.t9Covering, eff95.banaszczyk, eff95.t7Separations,
      eff95.size1612, eff95.errorExponent].filter (fun x => x)).length = 1 :=
  exactly_one_effectivized95
theorem round95_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round95_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round95_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round95
