/-
  Round40.lean — Deep Study 40 (Study #40, round file #31).

  What the earlier paper solved, why the direct route is refuted, the
  surviving growing-prime Vandermonde mechanism, the extensive-zero /
  normalization-invariance theorem, place-fixedness, 24-link chain,
  M33*/M34*, 34 laws, 16x6 = 96 matrix, 12-stage anatomy, 62-node ledger.
  No unconditional Result2; no new axioms.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round40

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.SharedLink
open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.BetaBudget
open GoldbachATG.Conservation36
open GoldbachATG.DivisibilityExcess
open GoldbachATG.ValuationLadder
open GoldbachATG.SignedUnit
open GoldbachATG.PlaceFixedness
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 40.7: numeric ledger ---------- -/
theorem round40_frontier : frontierSize40 status40 = 35 := progress40_frontier
theorem round40_proved : provedCount40 status40 = 27 := progress40_proved
theorem round40_closure : closureNum40 status40 = 43 := progress40_closure
theorem round40_history : history40.length = 35 := progress40_history
theorem round40_partition : provedCount40 status40 + frontierSize40 status40 = claims40.length :=
  progress40_partition
theorem round40_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round40_chi_flat : closureNum40 status40 = closureNum39 status39 :=
  progress40_chi_flat

/- ---------- 40.2: Theorem 40.1 ---------- -/
theorem round40_thirteen : difficulty40.length = 13 := thirteen_difficulties40
theorem round40_seven_retracted :
    (difficulty40.filter (fun d => status40Of d = .retracted)).length = 7 := five_retracted40
theorem round40_four_survive :
    (difficulty40.filter (fun d => status40Of d = .survivesMethodology)).length = 4 :=
  four_survive40
theorem round40_two_open :
    (difficulty40.filter (fun d => status40Of d = .openItem)).length = 2 := two_open40
theorem round40_partition_difficulties :
    (difficulty40.filter (fun d => status40Of d = .retracted)).length +
    (difficulty40.filter (fun d => status40Of d = .survivesMethodology)).length +
    (difficulty40.filter (fun d => status40Of d = .openItem)).length = 13 :=
  ledger_partition40
theorem round40_no_reuse : status40Of .idempotentRefutation = .retracted :=
  no_direct_reuse40

/- ---------- 40.3: Theorem 40.2 ---------- -/
theorem round40_normalization_collapse (inc B C : Nat) (hB : C < B)
    (h : inc * B ≤ C) : inc = 0 := normalization_collapse40 inc B C hB h
theorem round40_tower_bits (J_A towerBits : Nat)
    (h : TowerBits40 J_A towerBits) : J_A ≤ towerBits :=
  tower_bits_extensive40 J_A towerBits h
theorem round40_deficit_bounded (deficit cBound : Nat)
    (h : DeficitBounded40 deficit cBound) : deficit ≤ cBound :=
  deficit_bounded40 deficit cBound h
theorem round40_extensive_zero (cap deficit : Nat)
    (hcap : cap = 0) (hd : 1 ≤ deficit) : ¬ Supplies39 cap deficit :=
  extensive_zero_cannot_supply40 cap deficit hcap hd
theorem round40_normalization_invariance (inc B1 B2 C1 C2 : Nat)
    (h1 : C1 < B1) (h2 : C2 < B2) (a : inc * B1 ≤ C1)
    (b : inc * B2 ≤ C2) : inc = 0 :=
  normalization_invariance40 inc B1 B2 C1 C2 h1 h2 a b

/- ---------- 40.4: Theorem 40.3 ---------- -/
theorem round40_place_distinct : (.growingPrime : Place40) ≠ .fixedCongruence :=
  place_distinct40
theorem round40_no_free_transfer (p q : Place40)
    (hg : p = .growingPrime) (hf : q = .fixedCongruence) : p ≠ q :=
  no_free_transfer40 p q hg hf
theorem round40_no_smuggled_axiom (K_G : Nat) (hPT : PlaceTransfer40 K_G) :
    0 < K_G := no_smuggled_axiom40 K_G hPT
theorem round40_conditional_result2
    (K_G : Nat) (hPT : PlaceTransfer40 K_G)
    (hBridge : ReadElimination34 → Result2) (hRead : ReadElimination34)
    (hIrr : ReadElimination34 → Result2) (hCons : M31s_Law)
    (hCap : M32s_Law) : Result2 :=
  place_transfer_implies_result2 K_G hPT hBridge hRead hIrr hCons hCap

/- ---------- 40.5: laws, mechanisms, stages ---------- -/
theorem round40_M33s : M33s_Law := M33s_holds
theorem round40_M34s : M34s_Law := M34s_holds
theorem round40_thirty_four_laws : methodology_laws40.length = 34 :=
  methodology_laws40_count
theorem round40_two_new_laws :
    (methodology_laws40.filter (fun l => l = .m33s || l = .m34s)).length = 2 :=
  two_new_laws40
theorem round40_sixteen_mechanisms : mechanisms40.length = 16 := mechanisms40_count
theorem round40_matrix96 : mechanisms40.length * systems32.length = 96 :=
  mechanism_matrix40_size
theorem round40_twelve_stages : stages40.length = 12 := twelve_stages40
theorem round40_four_rejected : rejected40.length = 4 := four_new_rejected40

/- ---------- 40.6: frontier ---------- -/
theorem round40_Z138 : Z138_DifficultyLedger := Z138_holds
theorem round40_Z139 : Z139_ExtensiveZero := Z139_holds
theorem round40_Z140 : Z140_PlaceFixedness := Z140_holds
theorem round40_Z141 : Z141_Methods := Z141_holds
theorem round40_frontier_compiles : Frontier40 := frontier40_compiles
theorem round40_contraction (hp : GoldbachPacking) : ¬ BadHypothesis :=
  contraction40 hp
theorem round40_still_irreducible : ReadElimination34 → Result2 :=
  frontier40_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round40_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27) (_hFront28 : Frontier28) (_hFront29 : Frontier29)
    (_hFront30 : Frontier30) (_hFront31 : Frontier31) (_hFront32 : Frontier32)
    (_hFront33 : Frontier33) (_hFront34 : Frontier34) (_hFront35 : Frontier35)
    (_hFront36 : Frontier36) (_hFront37 : Frontier37) (_hFront38 : Frontier38)
    (_hFront39 : Frontier39) (_hFront40 : Frontier40)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction)
    (_hPacking : GoldbachPacking) (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round40
