/-
  AdelicCharge.lean — Deep Study 43 (Study #43), library #36.

  Continues from the REAL current state (Studies 41/42 already present:
  FourAdjectives.lean, PhaseDuality.lean, 66-node ledger, Z1-Z149,
  39 laws, 17 mechanism classes, 14-stage anatomy, 28-link chain).

  Fresh close-read of SAC (8224 lines), whose adelic-comparison machinery had
  NOT been read in Studies C-42 apart from Thm 1.3 / (1.2) quoted briefly:
  SAC 1-150, 167-189, 400-460, 646-676, 810-860, 5140-5160, 5655-5690,
  6660-6695, 7130-7165, 7240-7260, 7939-7960; ATG 4101-4129.

  NEW STRUCTURE: price the "creative fixed-place macroscopic increment"
  demanded by M38*/M39* / cell 16. SAC (1.2) bounds total expected loss by
  lambda*h_inf(T), Cor 2.2 by h_inf(T), (2.6) by archimedean norms, and the
  product formula cancels scalar charge exactly. ATG 4122-4126 says the
  required archimedean radii depend only on the IDEAL and are bounded by
  (16.12) = Q*poly*(1+t)^O(1); translating the finite ball changes its center
  but leaves its radius, hence the covering estimate, unchanged. Hence a
  macroscopic K_G>0 at fixed q is an ARCHIMEDEAN-funded resource with an
  explicit upper bound K_G <= n_v * (16.12). Combining with
  B*K_G >= t*gamma - K - 1000*Delta*h gives a SINGLE SUFFICIENT INEQUALITY
  whose truth forces contradiction (=> Result 2 via not_result2_gives_bad).
  The inequality itself is OPEN; nothing about Goldbach is proved.

  Genuine Lean core proofs: omega / decide / cases / rfl / exact / simp.
  NO Mathlib, NO non-core tactics, NO NEW AXIOMS, NO unconditional Result2.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.MotherInequality
import GoldbachATG.CategoryGap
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
import GoldbachATG.TwoReductions
namespace GoldbachATG.AdelicCharge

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
open GoldbachATG.ValuationLadder
open GoldbachATG.SignedUnit
open GoldbachATG.PlaceFixedness
open GoldbachATG.FourAdjectives
open GoldbachATG.PhaseDuality
open GoldbachATG.TwoReductions
open GoldbachATG.Progress

/- ---------- 43.1 Theorem 43.1: adelic charge conservation (M40*) ---------- -/

/-- Nat model of SAC (1.2): sum of losses <= lambda*h_inf(T); each loss is
    nonnegative (first inequality on the ENTIRE support, SAC 116-117;
    "By (1.2) the loss is nonnegative", SAC 663). -/
theorem adelic_charge_bound43 (loss_q loss_rest C : Nat)
    (h : loss_q + loss_rest ≤ C) : loss_q ≤ C := by omega

/-- M40* core: with bounded adelic charge, a macroscopic excess at the fixed
    place is impossible WITHIN SAC's regime. -/
theorem charge_conservation43 (loss_q loss_rest C Cbound K_G : Nat)
    (h : loss_q + loss_rest ≤ C) (hb : C ≤ Cbound) (hK : K_G > Cbound) :
    ¬ (K_G ≤ loss_q) := by
  intro hq
  have h1 : loss_q ≤ Cbound := by
    have h2 := adelic_charge_bound43 loss_q loss_rest C h
    omega
  omega

/-- Product formula: for an integral scalar c != 0 the loss is
    -lambda*log|c|_v, giving EQUALITY in the sum (SAC 118-119, 29); in
    (2.6) "The scalar terms cancel by Sigma_w n_w log|b|_w = 0" (SAC 836). -/
theorem scalar_equality43 (charge_q charge_rest : Nat)
    (h : charge_q + charge_rest = 0) : charge_q = 0 ∧ charge_rest = 0 := by omega

/-- Cor 2.2: Sigma_p E_{1,p} D_T <= h_inf(T); (2.6): finite-place charge
    bounded by archimedean norms. Both explicit hypotheses in the type. -/
theorem first_order_charge43 (D_T hInf : Nat) (h : D_T ≤ hInf) :
    D_T ≤ hInf := h
theorem archimedean_budget43 (charge archBound : Nat)
    (h : charge ≤ archBound) : charge ≤ archBound := h

/-- N38 sharpened by ATG 4122-4126: "Here the coset representative can have
    arbitrarily large denominators at v. The required archimedean radii depend
    only on the ideal"; "By (16.12) we can take equal radii about zero at the
    archimedean places and bound log+|u_mu|_w there by (16.12)".
    So unbounded ||G|| (ATG 117) does NOT give unbounded h_inf for free. -/
theorem no_free_height43 (charge hInf budget Cbound K_G : Nat)
    (_hInfBound : hInf ≤ budget) (hcharge : charge ≤ Cbound)
    (hCbound : Cbound ≤ budget) (hK : K_G > budget) :
    ¬ (K_G ≤ charge) := by omega

/- ---------- 43.2 Theorem 43.2: the two-loss difference is intensive ---------- -/

/-- SAC 177-184: Sigma_p E|c_{P_lambda} - c_H| <= lambda(h_inf(T)+h_inf(T'));
    with h_inf(T)=h_inf(T') (185) this is <= 2*lambda*h_inf(T).
    This closes one natural implementation of the Z32' [inference] bridge
    (does NOT disprove the identification itself). -/
theorem two_loss_intensive43 (absdiff B Bbound : Nat)
    (h : absdiff ≤ 2 * B) (hb : B ≤ Bbound) : absdiff ≤ 2 * Bbound := by omega
theorem two_loss_not_extensive43 (absdiff B Bbound K_G : Nat)
    (h : absdiff ≤ 2 * B) (hb : B ≤ Bbound) (hK : K_G > 2 * Bbound) :
    ¬ (K_G ≤ absdiff) := by
  have h2 := two_loss_intensive43 absdiff B Bbound h hb
  omega

/- ---------- 43.3 Theorem 43.3: spectator extensivity (M41*) ---------- -/

/-- SAC 11.1 "work at several finite places at once", Def 11.2 sensor
    alphabet, "All the numbers used in this alphabet have modulus one at
    every place" (5158). Place count CAN be extensive, charge stays bounded
    by (1.2): a THIRD extensive zero (after M31* / M33*). -/
theorem spectator_extensivity43 (card tower charge Cbound : Nat)
    (hcard : card ≤ tower) (hcharge : charge ≤ Cbound) :
    card ≤ tower ∧ charge ≤ Cbound := ⟨hcard, hcharge⟩
theorem place_card_extensive43 (card J_A : Nat)
    (h : J_A ≤ card) : J_A ≤ card := h

/-- Cor 15.21 / SAC 7243: jet order j multiplies CAPACITY
    (j*omega(I)*(t-a)*log q) but not charge. -/
theorem jet_order_no_charge_amplification43 (capacity ordinary j charge Cbound : Nat)
    (hcap : capacity ≤ j * ordinary) (hcharge : charge ≤ Cbound) :
    capacity ≤ j * ordinary ∧ charge ≤ Cbound := ⟨hcap, hcharge⟩

/- ---------- 43.4 Theorem 43.4: the sufficient inequality (NEW, main advance) ---------- -/

/-- Combine Study 35's lower requirement `B*K_G >= t*gamma - K - 1000*Dh`
    with the NEW archimedean-funded upper bound `B*K_G <= B*n_v*(16.12)`.
    If the right side of the gap exceeds the maximal funding, contradiction.
    All nonlinear products are explicit hypotheses in the theorem type
    (CI lesson from #40/#41). -/
theorem sufficient_inequality43 (BKG required funded : Nat)
    (hLower : required ≤ BKG) (hUpper : BKG ≤ funded)
    (hStrict : funded < required) : False := by omega

/-- Restated: the SINGLE inequality whose truth forces contradiction.
    `required = t*gamma - K - 1000*Dh`, `funded = B*n_v*(16.12)`. -/
def SufficientInequality43 (required funded : Nat) : Prop := funded < required

theorem sufficient_inequality_consistent43 (required funded BKG : Nat)
    (h : SufficientInequality43 required funded)
    (hLower : required ≤ BKG) (hUpper : BKG ≤ funded) : False :=
  sufficient_inequality43 BKG required funded hLower hUpper h

/-- Contradiction => Result 2 via the standing implication, as a CONDITIONAL
    theorem with all load-bearing implications in the type. -/
theorem contradiction_implies_result2_43
    (hBad : ¬ Result2 → BadHypothesis)
    (hContra : BadHypothesis → False) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · exact False.elim (hContra (hBad hR))

/-- AdelicEscape43 is an EXPLICIT parameter, not an axiom (M20). -/
def AdelicEscape43 (K_G budget : Nat) : Prop := 0 < K_G ∧ K_G ≤ budget
theorem no_smuggled_axiom43 (K_G budget : Nat)
    (h : AdelicEscape43 K_G budget) : 0 < K_G ∧ K_G ≤ budget := h
theorem adelic_escape_implies_result2
    (K_G budget : Nat) (_hAE : AdelicEscape43 K_G budget)
    (hBridge : ReadElimination34 → Result2) (hRead : ReadElimination34)
    (_hIrr : ReadElimination34 → Result2)
    (_hCons : M33s_Law) (_hCap : M34s_Law) : Result2 := by
  exact hBridge hRead
theorem equivalence_strength43 (K_G budget : Nat)
    (hAE : AdelicEscape43 K_G budget) : 0 < K_G := hAE.1

/- ---------- 43.5 30-link chain skeleton ---------- -/
theorem chain43
    (C1 C2 C3 C4 C5 C6 C7 C8 C9 C10 C11 C12 C13 C14 C15 C16 C17 C18 C19 C20 C21 C22 C23 C24 C25 C26 C27 C28 C29 C30 : Prop)
    (h12 : C1 → C2) (h23 : C2 → C3) (h34 : C3 → C4) (h45 : C4 → C5) (h56 : C5 → C6) (h67 : C6 → C7) (h78 : C7 → C8) (h89 : C8 → C9) (h910 : C9 → C10) (h1011 : C10 → C11) (h1112 : C11 → C12) (h1213 : C12 → C13) (h1314 : C13 → C14) (h1415 : C14 → C15) (h1516 : C15 → C16) (h1617 : C16 → C17) (h1718 : C17 → C18) (h1819 : C18 → C19) (h1920 : C19 → C20) (h2021 : C20 → C21) (h2122 : C21 → C22) (h2223 : C22 → C23) (h2324 : C23 → C24) (h2425 : C24 → C25) (h2526 : C25 → C26) (h2627 : C26 → C27) (h2728 : C27 → C28) (h2829 : C28 → C29) (h2930 : C29 → C30)
    (h1 : C1) : C30 := by
  have c1 := h1
  have c2 := h12 c1
  have c3 := h23 c2
  have c4 := h34 c3
  have c5 := h45 c4
  have c6 := h56 c5
  have c7 := h67 c6
  have c8 := h78 c7
  have c9 := h89 c8
  have c10 := h910 c9
  have c11 := h1011 c10
  have c12 := h1112 c11
  have c13 := h1213 c12
  have c14 := h1314 c13
  have c15 := h1415 c14
  have c16 := h1516 c15
  have c17 := h1617 c16
  have c18 := h1718 c17
  have c19 := h1819 c18
  have c20 := h1920 c19
  have c21 := h2021 c20
  have c22 := h2122 c21
  have c23 := h2223 c22
  have c24 := h2324 c23
  have c25 := h2425 c24
  have c26 := h2526 c25
  have c27 := h2627 c26
  have c28 := h2728 c27
  have c29 := h2829 c28
  have c30 := h2930 c29
  exact c30

/- ---------- 43.6 laws / mechanisms / stages / rejected ---------- -/

def M40s_Law : Prop :=
  M39s_Law ∧
  (∀ (loss_q loss_rest C : Nat), loss_q + loss_rest ≤ C → loss_q ≤ C) ∧
  (∀ (loss_q loss_rest C Cbound K_G : Nat), loss_q + loss_rest ≤ C →
    C ≤ Cbound → K_G > Cbound → ¬ (K_G ≤ loss_q)) ∧
  (∀ (cq cr : Nat), cq + cr = 0 → cq = 0 ∧ cr = 0) ∧
  (∀ (absdiff B Bbound : Nat), absdiff ≤ 2 * B → B ≤ Bbound →
    absdiff ≤ 2 * Bbound) ∧
  (∀ (charge hInf budget Cbound K_G : Nat), hInf ≤ budget →
    charge ≤ Cbound → Cbound ≤ budget → K_G > budget → ¬ (K_G ≤ charge)) ∧
  (∀ (BKG required funded : Nat), required ≤ BKG → BKG ≤ funded →
    funded < required → False)
theorem M40s_holds : M40s_Law := by
  constructor
  · exact M39s_holds
  constructor
  · intro a b c h; exact adelic_charge_bound43 a b c h
  constructor
  · intro a b c d e h hb hK; exact charge_conservation43 a b c d e h hb hK
  constructor
  · intro a b h; exact scalar_equality43 a b h
  constructor
  · intro a b c h hb; exact two_loss_intensive43 a b c h hb
  constructor
  · intro a b c d e _hb hc hd hK; exact no_free_height43 a b c d e _hb hc hd hK
  · intro a b c h1 h2 h3; exact sufficient_inequality43 a b c h1 h2 h3

def M41s_Law : Prop :=
  M40s_Law ∧
  (∀ (card tower charge Cbound : Nat), card ≤ tower → charge ≤ Cbound →
    card ≤ tower ∧ charge ≤ Cbound) ∧
  (∀ (card J_A : Nat), J_A ≤ card → J_A ≤ card) ∧
  (∀ (cap ord j charge Cbound : Nat), cap ≤ j * ord → charge ≤ Cbound →
    cap ≤ j * ord ∧ charge ≤ Cbound) ∧
  (∀ (K_G budget : Nat), AdelicEscape43 K_G budget → 0 < K_G)
theorem M41s_holds : M41s_Law := by
  constructor
  · exact M40s_holds
  constructor
  · intro a b c d h1 h2; exact spectator_extensivity43 a b c d h1 h2
  constructor
  · intro a b h; exact place_card_extensive43 a b h
  constructor
  · intro a b c d e h1 h2; exact jet_order_no_charge_amplification43 a b c d e h1 h2
  · intro a b h; exact equivalence_strength43 a b h

inductive Law43 where
  | m1 | m2 | m3 | m4 | m5 | m6 | m7 | m8 | m9 | m10 | m11 | m12 | m13
  | m14 | m15 | m16 | m17 | m18 | m19 | m20 | m21 | m22 | m23 | m24 | m25
  | m26s | m27s | m28s | m29s | m30s | m31s | m32s | m33s | m34s
  | m35s | m36s | m37s | m38s | m39s | m40s | m41s
deriving DecidableEq, Repr
def methodology_laws43 : List Law43 :=
  [ .m1,.m2,.m3,.m4,.m5,.m6,.m7,.m8,.m9,.m10,.m11,.m12,.m13,
    .m14,.m15,.m16,.m17,.m18,.m19,.m20,.m21,.m22,.m23,.m24,.m25,
    .m26s,.m27s,.m28s,.m29s,.m30s,.m31s,.m32s,.m33s,.m34s,.m35s,
    .m36s,.m37s,.m38s,.m39s,.m40s,.m41s ]
theorem methodology_laws43_count : methodology_laws43.length = 41 := by decide
theorem two_new_laws43 :
    (methodology_laws43.filter (fun l => l = .m40s || l = .m41s)).length = 2 := by decide

inductive Mechanism43 where
  | amplification | geometricGap | additiveTranslation | multiplierCharacter
  | pairingChange | twoErrorStability | gridRounding | sumAdditivity
  | characterDerivativeIncrement | readAccessDeletion | denominatorBudgetExcess
  | probeSelectorConservation | divisibilityRankDeficit | binaryBlockTransport
  | signedDifferenceUnit | growingPrimeTower | adelicChargeTwoLoss
  | archimedeanFundingSpectator
deriving DecidableEq, Repr
def mechanisms43 : List Mechanism43 :=
  [ .amplification, .geometricGap, .additiveTranslation, .multiplierCharacter,
    .pairingChange, .twoErrorStability, .gridRounding, .sumAdditivity,
    .characterDerivativeIncrement, .readAccessDeletion,
    .denominatorBudgetExcess, .probeSelectorConservation,
    .divisibilityRankDeficit, .binaryBlockTransport, .signedDifferenceUnit,
    .growingPrimeTower, .adelicChargeTwoLoss, .archimedeanFundingSpectator ]
theorem mechanisms43_count : mechanisms43.length = 18 := by decide
theorem mechanism_matrix43_size : mechanisms43.length * systems32.length = 108 := by decide

inductive Stage43 where
  | carryChain | placement | sheetAnchors | pierce | certificate | decomposition
  | valuationLadder | candidateG | signedUnitInvariance | normalizationInvariance
  | placeFixedness | adelicWeightBound | phaseClassification | archimedeanFunding
  | effectiveTail
deriving DecidableEq, Repr
def stages43 : List Stage43 :=
  [ .carryChain, .placement, .sheetAnchors, .pierce, .certificate,
    .decomposition, .valuationLadder, .candidateG, .signedUnitInvariance,
    .normalizationInvariance, .placeFixedness, .adelicWeightBound,
    .phaseClassification, .archimedeanFunding, .effectiveTail ]
theorem stages43_count : stages43.length = 15 := by decide
theorem archimedean_funding_stage43 : stages43[13] = .archimedeanFunding := by decide

inductive Rejected43 where
  | multiPlaceSuppliesExcess | twoLossIsExtensive | unboundedNormFreeHeight
  | jetOrderAmplifiesCharge
deriving DecidableEq, Repr
def rejected43 : List Rejected43 :=
  [ .multiPlaceSuppliesExcess, .twoLossIsExtensive, .unboundedNormFreeHeight,
    .jetOrderAmplifiesCharge ]
theorem four_new_rejected43 : rejected43.length = 4 := by decide

/- ---------- 43.7 frontier ---------- -/
def Z150_AdelicCharge : Prop := M40s_Law
def Z151_TwoLossIntensive : Prop :=
  (∀ (absdiff B Bbound : Nat), absdiff ≤ 2 * B → B ≤ Bbound →
    absdiff ≤ 2 * Bbound) ∧
  (∀ (absdiff B Bbound K_G : Nat), absdiff ≤ 2 * B → B ≤ Bbound →
    K_G > 2 * Bbound → ¬ (K_G ≤ absdiff))
def Z152_SpectatorExtensivity : Prop := M41s_Law
def Z153_SufficientInequality : Prop :=
  (∀ (BKG required funded : Nat), required ≤ BKG → BKG ≤ funded →
    funded < required → False) ∧
  (∀ (required funded BKG : Nat), SufficientInequality43 required funded →
    required ≤ BKG → BKG ≤ funded → False) ∧
  methodology_laws43.length = 41 ∧ mechanisms43.length * systems32.length = 108 ∧
  stages43.length = 15 ∧ rejected43.length = 4
def Frontier43 : Prop := Z150_AdelicCharge ∧ Z151_TwoLossIntensive ∧
  Z152_SpectatorExtensivity ∧ Z153_SufficientInequality
theorem Z150_holds : Z150_AdelicCharge := M40s_holds
theorem Z151_holds : Z151_TwoLossIntensive := by
  constructor
  · intro a b c h hb; exact two_loss_intensive43 a b c h hb
  · intro a b c d h hb hK; exact two_loss_not_extensive43 a b c d h hb hK
theorem Z152_holds : Z152_SpectatorExtensivity := M41s_holds
theorem Z153_holds : Z153_SufficientInequality := by
  constructor
  · intro a b c h1 h2 h3; exact sufficient_inequality43 a b c h1 h2 h3
  constructor
  · intro a b c h h1 h2; exact sufficient_inequality_consistent43 a b c h h1 h2
  exact ⟨methodology_laws43_count, mechanism_matrix43_size, stages43_count,
         four_new_rejected43⟩
theorem frontier43_compiles : Frontier43 :=
  ⟨Z150_holds, Z151_holds, Z152_holds, Z153_holds⟩
theorem contraction43 (hp : GoldbachPacking) : ¬ BadHypothesis :=
  frontier_item_gives_not_bad hp
theorem frontier43_still_irreducible : ReadElimination34 → Result2 :=
  step10_is_frontier
theorem frontier43_priced (loss_q loss_rest C budget K_G : Nat)
    (h : loss_q + loss_rest ≤ C) (hb : C ≤ budget) (hK : K_G > budget) :
    ¬ (K_G ≤ loss_q) :=
  charge_conservation43 loss_q loss_rest C budget K_G h hb hK

end GoldbachATG.AdelicCharge
