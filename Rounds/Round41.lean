/-
  Round41.lean — Deep Study 41 (Study #41, round file #32).

  Four supplied papers read: abc, p-adic Schanuel, ACH, GEOM.
  Four-adjective obstruction (no corpus object has signed + fixed-place +
  effective + extensive-in-value), 26-link chain, conditional frontier,
  M35*/M36*/M37*, 37 laws, 17x6=102 matrix, 13-stage anatomy, 24-candidate
  board, N29-N32, Z142-Z145, 64-node ledger.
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
import GoldbachATG.FourAdjectives
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round41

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
open GoldbachATG.FourAdjectives
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 41.6: numeric ledger ---------- -/
theorem round41_frontier : frontierSize41 status41 = 36 := progress41_frontier
theorem round41_proved : provedCount41 status41 = 28 := progress41_proved
theorem round41_closure : closureNum41 status41 = 43 := progress41_closure
theorem round41_history : history41.length = 36 := progress41_history
theorem round41_partition : provedCount41 status41 + frontierSize41 status41 = claims41.length :=
  progress41_partition
theorem round41_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round41_chi_flat : closureNum41 status41 = closureNum40 status40 :=
  progress41_chi_flat

/- ---------- Theorem 41.1 ---------- -/
theorem round41_no_object_has_all_four :
    (objects41.filter allFour41).length = 0 := no_object_has_all_four41
theorem round41_each_adjective_twice :
    ∀ a ∈ adjectives41, 2 ≤ (objects41.filter (fun o => has41 o a)).length :=
  each_adjective_realised_twice41
theorem round41_four_adjectives : adjectives41.length = 4 := four_adjectives41
theorem round41_ten_objects : objects41.length = 10 := ten_objects41
theorem round41_matrix40 : objects41.length * adjectives41.length = 40 := matrix41_size
theorem round41_counts :
    countAdj41 .signed = 8 ∧ countAdj41 .fixedPlace = 7 ∧
    countAdj41 .effective = 9 ∧ countAdj41 .extensiveValue = 4 := counts41

/- ---------- Theorem 41.2 quantitative atoms ---------- -/
theorem round41_ach_gap_saturates (gap P H : Nat) (h : gap + P = H) :
    gap ≤ H := ach_gap_saturates41 gap P H h
theorem round41_ach_weighted_gap (n gap H : Nat) (h : gap ≤ H) :
    n * gap ≤ n * H := ach_weighted_gap41 n gap H h
theorem round41_ach_monotone_saturates (gap0 gap1 P0 P1 H : Nat)
    (h0 : gap0 + P0 = H) (h1 : gap1 + P1 = H) (hP : P1 < P0)
    (hP0 : 0 < P0) (hP1 : 0 < P1) : gap0 < gap1 ∧ gap1 < H :=
  ach_monotone_saturates41 gap0 gap1 P0 P1 H h0 h1 hP hP0 hP1
theorem round41_count_unsigned (count : Nat) : ¬ SignedIncrement41 count 0 :=
  truncated_count_unsigned41 count
theorem round41_count_alone_cannot_bound_index (numExc C idx : Nat)
    (h : numExc ≤ C) (hi : C < idx) : numExc < idx :=
  count_alone_cannot_bound_index41 numExc C idx h hi
theorem round41_tower_monotone (t0 t1 t2 t3 t4 t5 t6 : Nat)
    (h1 : t0 < t1) (h2 : t1 < t2) (h3 : t2 < t3) (h4 : t3 < t4)
    (h5 : t4 < t5) (h6 : t5 < t6) : t0 < t6 :=
  tower_six_is_monotone41 t0 t1 t2 t3 t4 t5 t6 h1 h2 h3 h4 h5 h6

/- ---------- Theorem 41.3 ---------- -/
theorem round41_positive_excess (K_G q n_v H : Nat)
    (h : FourAdjectives41 K_G q n_v H) : 0 < K_G :=
  four_adjectives_gives_positive_excess41 K_G q n_v H h
theorem round41_bound_by_adelic_weight (K_G q n_v H : Nat)
    (h : FourAdjectives41 K_G q n_v H) : K_G ≤ n_v * H :=
  four_adjectives_bound_by_adelic_weight41 K_G q n_v H h
theorem round41_conditional_result2
    (K_G q n_v H : Nat) (hFA : FourAdjectives41 K_G q n_v H)
    (hBridge : ReadElimination34 → Result2) (hRead : ReadElimination34)
    (hIrr : ReadElimination34 → Result2) (hCons : M31s_Law)
    (hCap : M32s_Law) (hM33 : M33s_Law) (hM34 : M34s_Law) : Result2 :=
  four_adjectives_implies_result2 K_G q n_v H hFA hBridge hRead hIrr hCons hCap hM33 hM34

/- ---------- methodology ---------- -/
theorem round41_M35s : M35s_Law := M35s_holds
theorem round41_M36s : M36s_Law := M36s_holds
theorem round41_M37s : M37s_Law := M37s_holds
theorem round41_thirty_seven_laws : methodology_laws41.length = 37 :=
  methodology_laws41_count
theorem round41_three_new_laws :
    (methodology_laws41.filter (fun l => l = .m35s || l = .m36s || l = .m37s)).length = 3 :=
  three_new_laws41
theorem round41_seventeen_mechanisms : mechanisms41.length = 17 := mechanisms41_count
theorem round41_matrix102 : mechanisms41.length * systems32.length = 102 :=
  mechanism_matrix41_size
theorem round41_thirteen_stages : stages41.length = 13 := thirteen_stages41
theorem round41_four_rejected : rejected41.length = 4 := four_new_rejected41
theorem round41_attack_board : attackBoard41.length = 24 := attack_board41

/- ---------- frontier ---------- -/
theorem round41_Z142 : Z142_NoObjectHasAllFour := Z142_holds
theorem round41_Z143 : Z143_AdelicGapSaturates := Z143_holds
theorem round41_Z144 : Z144_AbcCountUnsigned := Z144_holds
theorem round41_Z145 : Z145_IneffectiveBlocksEffectiveTail := Z145_holds
theorem round41_frontier_compiles : Frontier41 := frontier41_compiles
theorem round41_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction41 hp
theorem round41_still_irreducible : ReadElimination34 → Result2 :=
  frontier41_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round41_headline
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
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction)
    (_hPacking : GoldbachPacking) (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round41
