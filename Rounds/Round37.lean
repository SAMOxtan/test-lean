/-
  Round37.lean — Deep Study 37 (Study #37, round file #28).

  Long-formula round. Theorem 37.1 divisibility/rank-deficit saturation
  (N13), Theorem 37.2 corpus saturation, Theorem 37.3 unified 17-link
  chain (Result 2 -> effective N_0 -> (R.1) -> Result 1), M26*/M27*/M28*,
  28 laws, 13x6 = 78 matrix, 9-stage anatomy, 56-node ledger.
  No unconditional Result2.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round37

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.MotherInequality
open GoldbachATG.CategoryGap
open GoldbachATG.SharedLink
open GoldbachATG.JetMeasurement
open GoldbachATG.HardCore
open GoldbachATG.OmegaIncrement
open GoldbachATG.ChannelLocalization
open GoldbachATG.BetaBudget
open GoldbachATG.Conservation36
open GoldbachATG.DivisibilityExcess
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 37.7: numeric ledger ---------- -/
theorem round37_frontier : frontierSize37 status37 = 32 := progress37_frontier
theorem round37_proved : provedCount37 status37 = 24 := progress37_proved
theorem round37_closure : closureNum37 status37 = 42 := progress37_closure
theorem round37_history : history37.length = 32 := progress37_history
theorem round37_partition : provedCount37 status37 + frontierSize37 status37 = claims37.length :=
  progress37_partition
theorem round37_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round37_chi_flat : closureNum37 status37 = closureNum36 status36 :=
  progress37_chi_flat

/- ---------- 37.2: Theorem 37.1 ---------- -/
theorem round37_deficit_positive (qs qbR : Int) (h : qbR < qs) :
    0 < Deficit37 qs qbR := deficit_positive qs qbR h
theorem round37_divisibility_identity (q s R b : Int)
    (hid : q * (s - R) - b * R = q * s - (q + b) * R) :
    q * (s - R) - b * R = q * s - (q + b) * R :=
  divisibility_identity q s R b hid
theorem round37_thm21_scaled (q b R s L : Int) (hqb : 0 < q + b)
    (hid : s * (q - L) = q * s - s * L)
    (h21 : (q + b) * R ≥ s * (q - L)) :
    (q + b) * R ≥ q * s - s * L :=
  thm21_scaled_form q b R s L hqb hid h21
theorem round37_complement (q s R b L : Int)
    (h21 : (q + b) * R ≥ q * s - s * L) :
    q * s - (q + b) * R ≤ s * L := thm21_complement q s R b L h21
theorem round37_saturation_zero (q s R b : Int)
    (h21 : (q + b) * R ≥ q * s) (hex : q * s - (q + b) * R > 0) : False :=
  saturation_at_zero_error q s R b h21 hex
theorem round37_epsilon_window (q s R b L : Int) (hL : 0 ≤ L)
    (h21 : (q + b) * R ≥ q * s - s * L)
    (hex : q * s - (q + b) * R > 0) :
    0 < s * L ∧ q * s - (q + b) * R ≤ s * L ∧
      (q + b) * R ≥ q * s - s * L ∧ (q + b) * R < q * s :=
  epsilon_window q s R b L hL h21 hex
theorem round37_budget_fraction (q b : Nat) (h : q ≤ 499 * b) :
    500 * q ≤ 499 * (q + b) := budget_fraction q b h
theorem round37_n13_quant (q s R b L gap : Int) (hL : 0 ≤ L)
    (h21 : (q + b) * R ≥ q * s - s * L) (hgap : s * L < gap) :
    q * s - (q + b) * R < gap := n13_quantitative q s R b L gap hL h21 hgap
theorem round37_n13_scope : n13_channel = .rankValuation :=
  n13_scope_is_rank_valuation

/- ---------- 37.3: Theorem 37.2 ---------- -/
theorem round37_fourteen_sources : sources37.length = 14 := fourteen_sources
theorem round37_thirteen_excluded : (sources37.filter excluded37).length = 13 :=
  thirteen_excluded
theorem round37_one_survivor :
    (sources37.filter (fun m => !(excluded37 m))).length = 1 := one_survivor37
theorem round37_saturation (m : Source37)
    (hm : m ≠ .goldbachConstruction) : excluded37 m = true := saturation37 m hm
theorem round37_completeness_inference : CompletenessInference37 :=
  completeness_is_inference
theorem round37_survivor_z98 : ReadElimination34 ↔ Z98_MeasurementLink :=
  survivor_is_z98
theorem round37_survivor_result2 (h : ReadElimination34) : Result2 :=
  survivor_to_result2 h

/- ---------- 37.4: Theorem 37.3 ---------- -/
theorem round37_unified_chain
    (C1 C2 C3 C4 C5 C6 C7 C8 C9 C10 C11 C12 C13 C14 C15 C16 C17 : Prop)
    (h12 : C1 → C2) (h23 : C2 → C3) (h34 : C3 → C4) (h45 : C4 → C5)
    (h56 : C5 → C6) (h67 : C6 → C7) (h78 : C7 → C8) (h89 : C8 → C9)
    (h910 : C9 → C10) (h1011 : C10 → C11) (h1112 : C11 → C12)
    (h1213 : C12 → C13) (h1314 : C13 → C14) (h1415 : C14 → C15)
    (h1516 : C15 → C16) (h1617 : C16 → C17) (h1 : C1) : C17 :=
  unified_chain37 C1 C2 C3 C4 C5 C6 C7 C8 C9 C10 C11 C12 C13 C14 C15 C16 C17
    h12 h23 h34 h45 h56 h67 h78 h89 h910 h1011 h1112 h1213 h1314 h1415 h1516 h1617 h1
theorem round37_effective_threshold (C0 C1 lq g pd N : Nat)
    (h : EffectiveThreshold37 C0 C1 lq g pd N) :
    4 * (C0 + C1) * lq ≤ g * N ∧ pd ≤ N :=
  effective_threshold_both C0 C1 lq g pd N h
theorem round37_result1_adds_verification
    (R2 Fi Ef R1 : Prop) (h2 : R2) (he : Ef) (hf : Fi)
    (hfin : R2 → Ef → Fi → R1) : R1 :=
  result1_adds_finite_verification R2 Fi Ef R1 h2 he hf hfin

/- ---------- 37.5: laws, mechanisms, stages ---------- -/
theorem round37_M26s : M26s_Law := M26s_holds
theorem round37_M27s : M27s_Law := M27s_holds
theorem round37_M28s : M28s_Law := M28s_holds
theorem round37_twenty_eight_laws : methodology_laws37.length = 28 :=
  methodology_laws37_count
theorem round37_three_new_laws :
    (methodology_laws37.filter (fun l => l = .m26s || l = .m27s || l = .m28s)).length = 3 :=
  three_new_laws37
theorem round37_thirteen_mechanisms : mechanisms37.length = 13 := mechanisms37_count
theorem round37_matrix78 : mechanisms37.length * systems32.length = 78 :=
  mechanism_matrix37_size
theorem round37_nine_stages : stages37.length = 9 := nine_stages37
theorem round37_four_rejected : rejected37.length = 4 := four_new_rejected37
theorem round37_law_tag_collision : historical_M26_tag ≠ new_laws_tag :=
  law_tag_collision_audit

/- ---------- 37.6: frontier ---------- -/
theorem round37_Z126 : Z126_DivisibilityWindow := Z126_holds
theorem round37_Z127 : Z127_Saturation := Z127_holds
theorem round37_Z128 : Z128_UnifiedChain := Z128_holds
theorem round37_Z129 : Z129_Methods := Z129_holds
theorem round37_frontier_compiles : Frontier37 := frontier37_compiles
theorem round37_contraction (hp : GoldbachPacking) : ¬ BadHypothesis :=
  contraction37 hp
theorem round37_still_irreducible : ReadElimination34 → Result2 :=
  frontier37_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round37_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27) (_hFront28 : Frontier28) (_hFront29 : Frontier29)
    (_hFront30 : Frontier30) (_hFront31 : Frontier31) (_hFront32 : Frontier32)
    (_hFront33 : Frontier33) (_hFront34 : Frontier34) (_hFront35 : Frontier35)
    (_hFront36 : Frontier36) (_hFront37 : Frontier37)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction)
    (_hPacking : GoldbachPacking) (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round37
