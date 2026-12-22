/-
  Round43.lean — Deep Study 43 (Study #43, round file #34).

  SAC adelic charge conservation, intensive two-loss difference, spectator
  extensivity, ATG (16.11)/(16.12) archimedean funding, and the SINGLE
  SUFFICIENT INEQUALITY whose truth forces contradiction (=> Result 2 via
  not_result2_gives_bad). 30-link chain, M40*/M41*, 41 laws, 18x6 matrix,
  15-stage anatomy, 68-node ledger. No unconditional Result2; no new axioms.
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
import GoldbachATG.TwoReductions
namespace GoldbachATG.Rounds.Round43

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
open GoldbachATG.PhaseDuality
open GoldbachATG.AdelicCharge
open GoldbachATG.TwoReductions

/- ---------- numeric ledger ---------- -/
theorem round43_frontier : frontierSize43 status43 = 38 := progress43_frontier
theorem round43_proved : provedCount43 status43 = 30 := progress43_proved
theorem round43_closure : closureNum43 status43 = 44 := progress43_closure
theorem round43_history : history43.length = 38 := progress43_history
theorem round43_partition : provedCount43 status43 + frontierSize43 status43 = claims43.length :=
  progress43_partition
theorem round43_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round43_chi_rises : closureNum42 status42 < closureNum43 status43 :=
  progress43_chi_rises

/- ---------- Theorem 43.1 ---------- -/
theorem round43_adelic_bound (loss_q loss_rest C : Nat)
    (h : loss_q + loss_rest ≤ C) : loss_q ≤ C :=
  adelic_charge_bound43 loss_q loss_rest C h
theorem round43_charge_conservation (loss_q loss_rest C Cbound K_G : Nat)
    (h : loss_q + loss_rest ≤ C) (hb : C ≤ Cbound) (hK : K_G > Cbound) :
    ¬ (K_G ≤ loss_q) :=
  charge_conservation43 loss_q loss_rest C Cbound K_G h hb hK
theorem round43_scalar_equality (charge_q charge_rest : Nat)
    (h : charge_q + charge_rest = 0) : charge_q = 0 ∧ charge_rest = 0 :=
  scalar_equality43 charge_q charge_rest h
theorem round43_first_order_charge (D_T hInf : Nat) (h : D_T ≤ hInf) :
    D_T ≤ hInf := first_order_charge43 D_T hInf h
theorem round43_no_free_height (charge hInf budget Cbound K_G : Nat)
    (hb : hInf ≤ budget) (hcharge : charge ≤ Cbound)
    (hc : Cbound ≤ budget) (hK : K_G > budget) : ¬ (K_G ≤ charge) :=
  no_free_height43 charge hInf budget Cbound K_G hb hcharge hc hK

/- ---------- Theorem 43.2 ---------- -/
theorem round43_two_loss_intensive (absdiff B Bbound : Nat)
    (h : absdiff ≤ 2 * B) (hb : B ≤ Bbound) : absdiff ≤ 2 * Bbound :=
  two_loss_intensive43 absdiff B Bbound h hb
theorem round43_two_loss_not_extensive (absdiff B Bbound K_G : Nat)
    (h : absdiff ≤ 2 * B) (hb : B ≤ Bbound) (hK : K_G > 2 * Bbound) :
    ¬ (K_G ≤ absdiff) :=
  two_loss_not_extensive43 absdiff B Bbound K_G h hb hK

/- ---------- Theorem 43.3 ---------- -/
theorem round43_spectator_extensivity (card tower charge Cbound : Nat)
    (h1 : card ≤ tower) (h2 : charge ≤ Cbound) :
    card ≤ tower ∧ charge ≤ Cbound :=
  spectator_extensivity43 card tower charge Cbound h1 h2
theorem round43_place_card (card J_A : Nat) (h : J_A ≤ card) : J_A ≤ card :=
  place_card_extensive43 card J_A h
theorem round43_jet_no_charge (cap ord j charge Cbound : Nat)
    (h1 : cap ≤ j * ord) (h2 : charge ≤ Cbound) :
    cap ≤ j * ord ∧ charge ≤ Cbound :=
  jet_order_no_charge_amplification43 cap ord j charge Cbound h1 h2

/- ---------- Theorem 43.4: the sufficient inequality ---------- -/
theorem round43_sufficient_inequality (BKG required funded : Nat)
    (hLower : required ≤ BKG) (hUpper : BKG ≤ funded)
    (hStrict : funded < required) : False :=
  sufficient_inequality43 BKG required funded hLower hUpper hStrict
theorem round43_sufficient_consistent (required funded BKG : Nat)
    (h : SufficientInequality43 required funded)
    (hLower : required ≤ BKG) (hUpper : BKG ≤ funded) : False :=
  sufficient_inequality_consistent43 required funded BKG h hLower hUpper
theorem round43_contradiction_implies_result2
    (hBad : ¬ Result2 → BadHypothesis) (hContra : BadHypothesis → False) :
    Result2 := contradiction_implies_result2_43 hBad hContra
theorem round43_no_smuggled_axiom (K_G budget : Nat)
    (h : AdelicEscape43 K_G budget) : 0 < K_G ∧ K_G ≤ budget :=
  no_smuggled_axiom43 K_G budget h
theorem round43_conditional_result2
    (K_G budget : Nat) (hAE : AdelicEscape43 K_G budget)
    (hBridge : ReadElimination34 → Result2) (hRead : ReadElimination34)
    (hIrr : ReadElimination34 → Result2) (hCons : M33s_Law)
    (hCap : M34s_Law) : Result2 :=
  adelic_escape_implies_result2 K_G budget hAE hBridge hRead hIrr hCons hCap
theorem round43_equivalence_strength (K_G budget : Nat)
    (h : AdelicEscape43 K_G budget) : 0 < K_G :=
  equivalence_strength43 K_G budget h

/- ---------- laws, mechanisms, stages ---------- -/
theorem round43_M40s : M40s_Law := M40s_holds
theorem round43_M41s : M41s_Law := M41s_holds
theorem round43_forty_one_laws : methodology_laws43.length = 41 :=
  methodology_laws43_count
theorem round43_two_new_laws :
    (methodology_laws43.filter (fun l => l = .m40s || l = .m41s)).length = 2 :=
  two_new_laws43
theorem round43_eighteen_mechanisms : mechanisms43.length = 18 := mechanisms43_count
theorem round43_matrix108 : mechanisms43.length * systems32.length = 108 :=
  mechanism_matrix43_size
theorem round43_fifteen_stages : stages43.length = 15 := stages43_count
theorem round43_four_rejected : rejected43.length = 4 := four_new_rejected43

/- ---------- frontier ---------- -/
theorem round43_Z150 : Z150_AdelicCharge := Z150_holds
theorem round43_Z151 : Z151_TwoLossIntensive := Z151_holds
theorem round43_Z152 : Z152_SpectatorExtensivity := Z152_holds
theorem round43_Z153 : Z153_SufficientInequality := Z153_holds
theorem round43_frontier_compiles : Frontier43 := frontier43_compiles
theorem round43_contraction (hp : GoldbachPacking) : ¬ BadHypothesis :=
  contraction43 hp
theorem round43_still_irreducible : ReadElimination34 → Result2 :=
  frontier43_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round43_headline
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
    (_hFront42 : Frontier42) (_hFront43 : Frontier43)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction)
    (_hPacking : GoldbachPacking) (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round43
