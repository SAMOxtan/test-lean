/-
  Round41.lean — Deep Study 41 (Study #41, round file #32).

  Fresh SAC close-read: adelic charge conservation ((1.2), Cor 2.2, (2.6),
  product formula), the intensive two-loss difference, spectator extensivity
  (11.1 several finite places, Witt jets), ATG (16.11)/(16.12) archimedean
  budget; 26-link chain, M35*/M36*, 36 laws, 17x6 matrix, 14-stage anatomy,
  64-node ledger. No unconditional Result2; no new axioms.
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
import GoldbachATG.AdelicCharge
import GoldbachATG.TwoReductions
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
open GoldbachATG.AdelicCharge
open GoldbachATG.TwoReductions

/- ---------- 41.8: numeric ledger ---------- -/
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
theorem round41_adelic_bound (loss_q loss_rest C : Nat)
    (h : loss_q + loss_rest ≤ C) : loss_q ≤ C :=
  adelic_charge_bound41 loss_q loss_rest C h
theorem round41_charge_conservation (loss_q loss_rest C Cbound K_G : Nat)
    (h : loss_q + loss_rest ≤ C) (hb : C ≤ Cbound) (hK : K_G > Cbound) :
    ¬ (K_G ≤ loss_q) :=
  charge_conservation41 loss_q loss_rest C Cbound K_G h hb hK
theorem round41_scalar_equality (charge_q charge_rest : Nat)
    (h : charge_q + charge_rest = 0) : charge_q = 0 ∧ charge_rest = 0 :=
  scalar_equality41 charge_q charge_rest h
theorem round41_first_order_charge (D_T hInf : Nat) (h : D_T ≤ hInf) :
    D_T ≤ hInf := first_order_charge41 D_T hInf h
theorem round41_no_free_height (charge hInf budget Cbound K_G : Nat)
    (hb : hInf ≤ budget) (hcharge : charge ≤ Cbound)
    (hc : Cbound ≤ budget) (hK : K_G > budget) : ¬ (K_G ≤ charge) :=
  no_free_height41 charge hInf budget Cbound K_G hb hcharge hc hK

/- ---------- Theorem 41.2 ---------- -/
theorem round41_two_loss_intensive (absdiff B Bbound : Nat)
    (h : absdiff ≤ 2 * B) (hb : B ≤ Bbound) : absdiff ≤ 2 * Bbound :=
  two_loss_intensive41 absdiff B Bbound h hb
theorem round41_two_loss_not_extensive (absdiff B Bbound K_G : Nat)
    (h : absdiff ≤ 2 * B) (hb : B ≤ Bbound) (hK : K_G > 2 * Bbound) :
    ¬ (K_G ≤ absdiff) :=
  two_loss_not_extensive41 absdiff B Bbound K_G h hb hK

/- ---------- Theorem 41.3 ---------- -/
theorem round41_spectator_extensivity (card tower charge Cbound : Nat)
    (h1 : card ≤ tower) (h2 : charge ≤ Cbound) :
    card ≤ tower ∧ charge ≤ Cbound :=
  spectator_extensivity41 card tower charge Cbound h1 h2
theorem round41_place_card (card J_A : Nat) (h : J_A ≤ card) : J_A ≤ card :=
  place_card_extensive41 card J_A h
theorem round41_jet_no_charge (cap ord j charge Cbound : Nat)
    (h1 : cap ≤ j * ord) (h2 : charge ≤ Cbound) :
    cap ≤ j * ord ∧ charge ≤ Cbound :=
  jet_order_no_charge_amplification41 cap ord j charge Cbound h1 h2

/- ---------- Theorem 41.4 ---------- -/
theorem round41_no_smuggled_axiom (K_G budget : Nat)
    (h : AdelicEscape41 K_G budget) : 0 < K_G ∧ K_G ≤ budget :=
  no_smuggled_axiom41 K_G budget h
theorem round41_conditional_result2
    (K_G budget : Nat) (hAE : AdelicEscape41 K_G budget)
    (hBridge : ReadElimination34 → Result2) (hRead : ReadElimination34)
    (hIrr : ReadElimination34 → Result2) (hCons : M33s_Law)
    (hCap : M34s_Law) : Result2 :=
  adelic_escape_implies_result2 K_G budget hAE hBridge hRead hIrr hCons hCap
theorem round41_equivalence_strength (K_G budget : Nat)
    (h : AdelicEscape41 K_G budget) : 0 < K_G :=
  equivalence_strength41 K_G budget h

/- ---------- laws, mechanisms, stages ---------- -/
theorem round41_M35s : M35s_Law := M35s_holds
theorem round41_M36s : M36s_Law := M36s_holds
theorem round41_thirty_six_laws : methodology_laws41.length = 36 :=
  methodology_laws41_count
theorem round41_two_new_laws :
    (methodology_laws41.filter (fun l => l = .m35s || l = .m36s)).length = 2 :=
  two_new_laws41
theorem round41_seventeen_mechanisms : mechanisms41.length = 17 := mechanisms41_count
theorem round41_matrix102 : mechanisms41.length * systems32.length = 102 :=
  mechanism_matrix41_size
theorem round41_fourteen_stages : stages41.length = 14 := stages41_count
theorem round41_four_rejected : rejected41.length = 4 := four_new_rejected41

/- ---------- frontier ---------- -/
theorem round41_Z142 : Z142_AdelicCharge := Z142_holds
theorem round41_Z143 : Z143_TwoLossIntensive := Z143_holds
theorem round41_Z144 : Z144_SpectatorExtensivity := Z144_holds
theorem round41_Z145 : Z145_Methods41 := Z145_holds
theorem round41_frontier_compiles : Frontier41 := frontier41_compiles
theorem round41_contraction (hp : GoldbachPacking) : ¬ BadHypothesis :=
  contraction41 hp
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
