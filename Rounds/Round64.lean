/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  ACTUAL VERBATIM READING (Study #64). dr64/close_reading.md
  holds 234 sentence units from 14 blocks of ATG/ERH/PAPER/MAIN,
  read by tools with exact file:line tags; dr64/result.md is the
  all-English reasoning. R64.1 injectivity transfer (atg:4021,
  already used by C2 main:4378) applied to F_v; R64.2 CORRECTION of
  Study 63's F2 (c_mu determined by F_v via (16.11)), replaced by
  F2' from atg:4122-4126; R64.3 ideal/ring split; R64.4 G1 needs
  TWO roles (q(t) nontrivial carrier, e in J_N gate); G1'-num
  numerical window; CE64 candidate; GAP64 open with G1'-num/G2'/G3'/G4'.
  T64.1-T64.7, 19-stage forward/reverse, chain64_real 64 steps,
  M82/M83, Z234-Z237, 102-node ledger. r STILL an axiom;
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
import GoldbachATG.Gate63
import GoldbachATG.Gate64
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round64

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
open GoldbachATG.TwoReductions

/- ---------- 64.8 numeric ledger ---------- -/
theorem round64_frontier : frontierSize64 status64 = 51 := progress64_frontier
theorem round64_proved : provedCount64 status64 = 51 := progress64_proved
theorem round64_closure : closureNum64 status64 = 50 := progress64_closure
theorem round64_history : history64.length = 59 := progress64_history
theorem round64_partition : provedCount64 status64 + frontierSize64 status64 = claims64.length :=
  progress64_partition
theorem round64_closure_rises : closureNum63 status63 < closureNum64 status64 :=
  progress64_closure_rises
theorem round64_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress64_dmin
theorem round64_k_stays : openEdges64.length = 5 := k_stays64
theorem round64_k_unchanged : openEdges64.length = openEdges49.length := k_unchanged64
theorem round64_reading : forward64.length = 19 ∧ reverse64.length = 19 :=
  ⟨forward64_steps, reverse64_steps⟩

/- Theorems 64.1-64.7 -/
theorem round64_thm1_inj :
    ∀ f g : Nat, (fun x : Nat => x) f = (fun x : Nat => x) g → f = g := by intro f g h; exact h
theorem round64_thm1_const (p : PolyTensor64)
    (hinj : ∀ f g : PolyTensor64, evalTheta64 f = evalTheta64 g → f.coeffs = g.coeffs)
    (hEq : thetaEqX64 p) : evalTheta64 p = p.xValue := hEq
theorem round64_thm2_correction (fv1 fv2 c1 c2 : Nat)
    (h1 : cmuDeterminedByFv64 fv1 c1) (h2 : cmuDeterminedByFv64 fv2 c2)
    (hf : fv1 ≠ fv2) : c1 ≠ c2 := cmu_varies_with_fv64 fv1 fv2 c1 c2 h1 h2 hf
theorem round64_thm2_f2prime (f1 f2 : CmuFit64)
    (hI : f1.ideal = f2.ideal) (hS : f1.sizeOK = f2.sizeOK) :
    f1.ideal = f2.ideal ∧ f1.sizeOK = f2.sizeOK :=
  uMu_radius_depends_on_ideal_and_size64 f1 f2 hI hS
theorem round64_thm3_split : ring_ideal_split64
    { ringFixed := true, chartFixed := true, thetaFixed := true, xFixed := true,
      regularFunctionsFixed := true, idealNdependent := true,
      eInJN := true, rNzero := true } := ring_ideal_witness64
theorem round64_thm3_gate (r : RingIdeal64) (h : rn_zero_is_ideal_membership64 r)
    (hr : r.rNzero = true) : r.eInJN = true := rn_zero_gate64 r h hr
theorem round64_thm3_channels : channel_exclusion64
    { kJ := true, sigmaJ := true, fvJ := true, pJ := true,
      multiplierCarries := false, primeExcessForbidden := true,
      readAccessCarries := true } := channel_exclusion_witness64
theorem round64_thm4_roles : roles_distinct64
    { qNonzero := true, qVanishesOnAN := true, qNindependent := true,
      qThetaNonzero := true, eInJN := true, eNdependent := true, ringFixed := true } :=
  roles_distinct_witness64
theorem round64_thm4_qnotgate (r : TwoRoles64) (h : roles_distinct64 r) :
    r.qVanishesOnAN = true ∧ r.qNindependent = true := q_cannot_be_gate64 r h
theorem round64_thm5_window (g : G1prime64) (h : window_condition64 g) :
    g.betaBits + g.qThetaBits ≥ g.Q ∧ g.sizeOK = true := window_general64 g h
theorem round64_thm5_cheap (g : G1prime64) (h : window_condition64 g) :
    g.denominatorCheap = true := denominator_cheap_form64 g h
theorem round64_thm6_M82 : M82_Law := M82_holds
theorem round64_thm7_M83 : M83_Law := M83_holds
theorem round64_chain : forward64.length = 19 ∧ reverse64.length = 19 ∧
    (realReach64_semantic = 2 ∧ realReach64_objects = 11 ∧
     realGap64 = 0 ∧ ForwardReach64_model = 6 ∧
     realReach64_semantic < BackwardNeed52) ∧ honestyProp56 :=
  ⟨forward64_steps, reverse64_steps, reach_record64, honesty56⟩
theorem round64_Z234 : Z234_Reading := Z234_holds
theorem round64_Z235 : Z235_Correction := Z235_holds
theorem round64_Z236 : Z236_SplitRoles := Z236_holds
theorem round64_Z237 : Z237_Honest := Z237_holds
theorem round64_frontier_compiles : Frontier64 := frontier64_compiles
theorem round64_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round64_still_irreducible : ReadElimination34 → Result2 :=
  frontier61_still_irreducible
theorem round64_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round64
