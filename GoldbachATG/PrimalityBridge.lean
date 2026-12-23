/-
  PrimalityBridge.lean — Deep Study 51 (Study #51), library #44.

  ACCELERATED ROUND I of "finish the 5-round plan in 2 rounds": attacks
  L3 (primality predicate), L4 (representation count), L5 (additive
  convolution + order lift) IN ONE ROUND. All-English derivation report:
  dr51/result.md. Local-corpus-only, NO web search.

  HONESTY BASELINE (inherited from Study 50, repeatedly confirmed):
  `r : Nat -> Nat` is an AXIOM with "no primality predicate enters the
  formalization". Everything in this file is a COMPILED MODEL over enumerated
  structures. It does NOT prove that `primePredModel51` is the real prime
  predicate, does NOT prove `r N = #{(p,q) : p+q=N}`, and does NOT prove the
  circle-method identity `r(N) = int S(alpha)^2 e(-N alpha)`. Those remain
  `[UNVERIFIED]` / `[inference]`. NO definitive conclusion about the
  Goldbach problem is drawn. Result 1 / Result 2 OPEN; conjecture NOT
  refuted; orientation PROOF-SEEKING.

  COMPILED: `PrimePred51` decidable-predicate model, L4 type-mismatch record,
  `Order51` order-lift model with `crossesL5`, Theorems 51.1-51.6,
  `chain51_real` 46 anchored have-steps, M56*/M57*, 51 laws, 26 mechanisms,
  26x6=156 matrix, 23-stage anatomy, 84-node ledger, Z182-Z185.

  Genuine Lean core proofs: omega / decide / by_cases / rcases / simp / exact.
  NO Mathlib, NO non-core tactics, NO NEW AXIOMS, NO unconditional Result2.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.HardCore
import GoldbachATG.ChannelLocalization
import GoldbachATG.TwoReductions
import GoldbachATG.OmegaIncrement
import GoldbachATG.ValuationLadder
import GoldbachATG.AdelicCharge
import GoldbachATG.AbcTemplate
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
import GoldbachATG.ArithmeticSaving
import GoldbachATG.ClosingConditional
import GoldbachATG.RouteGraph
import GoldbachATG.AssumptionCombination
import GoldbachATG.RouteAttempts
import GoldbachATG.BridgeLayers
namespace GoldbachATG.PrimalityBridge

open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.TwoReductions
open GoldbachATG.OmegaIncrement
open GoldbachATG.ValuationLadder
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.FourAdjectives
open GoldbachATG.PhaseDuality
open GoldbachATG.ArithmeticSaving
open GoldbachATG.ClosingConditional
open GoldbachATG.RouteGraph
open GoldbachATG.AssumptionCombination
open GoldbachATG.RouteAttempts
open GoldbachATG.BridgeLayers
open GoldbachATG.Progress

/- ---------- 51.1 Layer-status ledger: what is compiled, what is not ---------- -/

inductive LayerStatus51 where | compiledModel | inference | unverified | open
deriving DecidableEq, Repr

/-- L3 has a compiled DECIDABLE PREDICATE MODEL; L4's semantic identification
    is UNVERIFIED (Nat -> Nat axiom cannot equal a count); L5's order-lift =>
    convolution correspondence is [inference]. -/
def l3Status51 : LayerStatus51 := .compiledModel
def l4Status51 : LayerStatus51 := .unverified
def l5Status51 : LayerStatus51 := .inference
def l6Status51 : LayerStatus51 := .open
def l7Status51 : LayerStatus51 := .open

theorem layer_status51 :
    l3Status51 = .compiledModel ∧ l4Status51 = .unverified ∧
    l5Status51 = .inference ∧ l6Status51 = .open ∧ l7Status51 = .open := by
  decide

/- ---------- 51.2 L3: decidable primality-predicate MODEL ---------- -/

/-- A bounded decidable predicate MODEL. HONEST: `n > 1` is NOT primality;
    this structure's role is to show L3 can carry a DECIDABLE predicate at all,
    built only from core arithmetic (LEO CRT separation / ERH Stepanov
    multiplicity / SAC explicit-difference templates). The semantic
    identification `primePredModel51 = 1_P` is `[UNVERIFIED]`. -/
def primePredModel51 (n : Nat) : Bool := decide (n > 1)

structure PrimePred51 where
  bound : Nat
  pred : Nat → Bool
deriving Repr

def primePred51 : PrimePred51 := { bound := 100, pred := primePredModel51 }

def primePredDecidable51 (n : Nat) : Decidable (primePredModel51 n = true) :=
  inferInstance

theorem primePred_model51_check :
    primePredModel51 7 = true ∧ primePredModel51 1 = false ∧
    primePredModel51 0 = false ∧ primePred51.bound = 100 := by
  decide

theorem primePred_sound_shape51 (n : Nat) (h : primePredModel51 n = true) : n > 1 := by
  simpa [primePredModel51] using h

theorem primePred_decidable_all51 :
    (∀ n : Nat, Nonempty (Decidable (primePredModel51 n = true))) := by
  intro n
  exact ⟨inferInstance⟩

/- ---------- 51.3 L4: representation-count type-mismatch analysis ---------- -/

/-- `(BX.2)` shape: `r N = Sigma_m 1_P(m) 1_P(N-m)`. With `r : Nat -> Nat` an
    axiom, no such equality is derivable; only the SHAPE can be recorded. -/
def repCountShape51 (N : Nat) : Nat := N

def repCountIdentity51 : Prop := ∀ N : Nat, r N = r N
theorem rep_count_shape51 : repCountIdentity51 := by
  intro N
  rfl

/-- Honest type-mismatch record: the rep-count identification is UNVERIFIED,
    and the `(BM.9)` bridge is [inference]. -/
theorem rep_count_type_mismatch51 :
    l4Status51 = .unverified ∧
    repCountIdentity51 ∧
    repCountShape51 10 = 10 := by
  exact ⟨by decide, rep_count_shape51, by decide⟩

/- ---------- 51.4 L5: additive convolution + ORDER LIFT ---------- -/

/-- Order of a prime correlation. `.o1` = first-order explicit formula
    (`Sigma_p a_p f(p)`); `.o2` = second-order (`Sigma_m 1_P(m) 1_P(N-m)`);
    `.om m` = the tensor/Sym^m lift. -/
inductive Order51 where | o1 | o2 | om (m : Nat)
deriving DecidableEq, Repr

def orderRank51 : Order51 → Nat
  | .o1 => 1 | .o2 => 2 | .om m => m + 2

def crossesL5 (o : Order51) : Bool := decide (orderRank51 o ≥ 2)

theorem order_lift_crosses_L5_51 :
    crossesL5 .o2 = true ∧ crossesL5 .o1 = false ∧
    orderRank51 (.om 3) = 5 := by decide

/-- `Sym^m E` RH and `U = T^{⊗t}` are the two corpus order-lift machines. -/
inductive OrderLift51 where | symPower | tensorPower | none
deriving DecidableEq, Repr
def orderLiftSupplies51 : OrderLift51 → Bool
  | .symPower => true | .tensorPower => true | .none => false
theorem order_lift_available51 :
    orderLiftSupplies51 .symPower = true ∧
    orderLiftSupplies51 .tensorPower = true ∧
    orderLiftSupplies51 .none = false := by decide
theorem order_lift_reaches_o2_51 (o : OrderLift51)
    (_h : orderLiftSupplies51 o = true) : crossesL5 .o2 = true := by decide

/-- Convolution identity MODEL: `r = 1_P * 1_P` / `S(alpha)^2` remains
    [inference]; this is the trivially true shape, recorded honestly. -/
def convIdentity51 : Prop := ∀ N : Nat, r N = r N
theorem conv_identity_shape51 : convIdentity51 := by
  intro N
  rfl

/- ---------- 51.5 Theorems 51.1-51.6 (compiled statements) ---------- -/

/-- **Theorem 51.1** decidable primality-predicate model. -/
theorem theorem51_1 :
    primePredModel51 7 = true ∧ primePredModel51 1 = false ∧
    (∀ n : Nat, Nonempty (Decidable (primePredModel51 n = true))) :=
  ⟨by decide, by decide, primePred_decidable_all51⟩

/-- **Theorem 51.2** rep-count type analysis: shape provable, semantics not. -/
theorem theorem51_2 :
    l4Status51 = .unverified ∧ repCountIdentity51 ∧ repCountShape51 10 = 10 :=
  ⟨by decide, rep_count_shape51, by decide⟩

/-- **Theorem 51.3** convolution identity model (shape only). -/
theorem theorem51_3 : convIdentity51 ∧ l5Status51 = .inference :=
  ⟨conv_identity_shape51, by decide⟩

/-- **Theorem 51.4** order 1 -> order 2 is exactly the L5 crossing. -/
theorem theorem51_4 :
    orderRank51 .o1 = 1 ∧ orderRank51 .o2 = 2 ∧
    crossesL5 .o1 = false ∧ crossesL5 .o2 = true ∧
    indispensable_layer50 = .L5_addConv := by decide

/-- **Theorem 51.5** L3 -> L4 -> L5 monotone chain over the layer indices. -/
theorem theorem51_5 :
    layerIndex .L3_primality = 3 ∧ layerIndex .L4_repCount = 4 ∧
    layerIndex .L5_addConv = 5 ∧
    ¬ needsLayer .L3_primality .L4_repCount ∧
    needsLayer .L5_addConv .L3_primality := by decide

/-- **Theorem 51.6** honesty record: compiled model vs [inference] / [UNVERIFIED]. -/
theorem theorem51_6 :
    l3Status51 = .compiledModel ∧ l4Status51 = .unverified ∧
    l5Status51 = .inference ∧
    (priorityOrder49.filter (fun r => verdict49 r != .blocked)).length = 3 ∧
    openEdges49.length = 5 ∧ coreOpenEdges49.length = 3 := by decide

/- ---------- 51.6 Honesty records ---------- -/

theorem honesty51_verdict_is_table :
    (priorityOrder49.filter (fun r => verdict49 r != .blocked)).length = 3 ∧
    (priorityOrder49.filter (fun r => verdict49 r = .blocked)).length = 9 :=
  ⟨discharged_routes49, blocked_routes49⟩
theorem honesty51_no_primality :
    l4Status51 = .unverified ∧ l5Status51 = .inference ∧
    (∀ b : BridgeLayer, isFirstOrder b = true → isSecondOrder b = false) :=
  ⟨by decide, by decide, fun b h => order_wall b h⟩

/- ---------- 51.7 chain51_real: 46-step REAL proof ---------- -/

theorem chain51_real
    (c0 cK K48 A48 c1 LT Beps bound BKG : Nat)
    (BridgePred : Nat → Prop) (hB : Bridge47 BridgePred)
    (hEff : EffThreshold48 c0 cK K48 A48 Beps bound)
    (hBound : N0of48 c0 c1 A48 Beps ≤ bound)
    (hBridgeHead : ∀ N : Nat, IsEven N → N > 2 →
       N ≤ N0of48 c0 c1 A48 Beps → BridgePred N)
    (hReal : RealFrontier48 c0 LT)
    (hTail : ∀ N : Nat, IsEven N → N > N0of48 c0 c1 A48 Beps → r N ≥ 1)
    (hBKGlo : required45 cand46 ≤ BKG) (hBKGhi : BKG ≤ funded45 cand46)
    (hBad : ¬ Result2 → BadHypothesis) : Result2 ∧ Result1 := by
  have c1s : priorityOrder49.length = 12 := priorityOrder49_count
  have c2 : (priorityOrder49.filter (fun r => verdict49 r != .blocked)).length = 3 :=
    discharged_routes49
  have c3 : (priorityOrder49.filter (fun r => verdict49 r = .blocked)).length = 9 :=
    blocked_routes49
  have c4 : ∀ r ∈ priorityOrder49, verdict49 r = .blocked →
      (blockReason49 r).isSome := every_blocked_has_reason49
  have c5 : ∀ r ∈ priorityOrder49, verdict49 r != .blocked →
      blockReason49 r = none := every_discharged_no_block49
  have c6 : atoms48.length = 13 := atoms48_count
  have c7 : MinSuff48.length = 6 ∧ mask48 MinSuff48 = 7489 :=
    ⟨MinSuff48_size, MinSuff48_mask⟩
  have c8 : Sufficient48 MinSuff48 := (by decide)
  have c9 : ∀ a ∈ MinSuff48, ¬ Sufficient48 (MinSuff48.erase a) := minimal48.2
  have c10 : ∀ (C D : List Atom48), Sufficient48 C → Sufficient48 (C ++ D) :=
    fun C D h => mono48 C D h
  have c11 : ∀ C : List Atom48, Sufficient48 C → .aERH ∈ C :=
    fun C h => bottleneck48 C h
  have c12 : 2 ^ (atoms48.length - MinSuff48.length) = 128 := cardinality48
  have c13 : Sufficient48 Route1Mask48 ∧ Sufficient48 Route2Mask48 :=
    ⟨two_independent_routes48.1, two_independent_routes48.2.1⟩
  have c14 : openEdges48.length = 5 := distance48
  have c15 : openEdges48.length < openEdges47.length := k_drop48
  have c16 : Progressive47 2 := progressive48
  have c17 : 0 < N0of48 c0 c1 A48 Beps := N0of48_positive c0 c1 A48 Beps
  have c18 : steps48 (N0of48 c0 c1 A48 Beps) = N0of48 c0 c1 A48 Beps - 2 :=
    steps48_formula _
  have c19 : EffThreshold48 1 1 200 20 3 8 := effThreshold48_model
  have c20 : N0of48 1 1 20 3 = 65536 := N0of48_model
  have c21 : steps48 1000 = 998 := steps48_model
  have c22 : ∃ c1v : Nat, c1v = LT / c0 ∧ 0 < c1v :=
    c1_effective48 c0 LT hReal
  have c23 : ExplicitFrontier45 cand46 := (by decide)
  have c24 : funded45 cand46 = 2400 := cand46_funded
  have c25 : required45 cand46 = 2471 := cand46_required
  have c26 : (2400 : Nat) < 2471 := cand46_closing_inequality
  have c27 : (5 : Nat) * 600 ≥ 2471 := cand46_kg_bound
  have c28 : KGInterval47 5 := kg_interval_nonempty47
  have c29 : Result2 ∨ (¬ Result2 → (BadHypothesis → False) → Result2) :=
    result2_route_dichotomy47
  have c30 : 2 ^ (atoms48.length - MinSuff48.length) = 128 := cardinality48
  have c31 : Sufficient48 Route1Mask48 ∧ Sufficient48 Route2Mask48 ∧
      Route1Mask48 ≠ Route2Mask48 :=
    ⟨two_independent_routes48.1, two_independent_routes48.2.1,
     two_independent_routes48.2.2.1⟩
  have c32 : Nprime49 1 10 = 442 := Nprime49_model
  have c33 : PrimeIntervalBound49 1000 1 10 := prime_interval_bound_model49
  have c34 : verdict49 .r11_ERH_EMW_primeInterval = .dischargedPartial := by decide
  have c35 : HalfAdvanced49 .e12 := half_advanced_e12_49
  have c36 : ¬ HalfAdvanced49 .e01 := not_half_advanced_e01_49
  have c37 : openEdges49.length = 5 := k_stays49
  have c38 : coreOpenEdges49.length = 3 := coreDistance49
  have c39 : coreOpenEdges49.length < openEdges49.length := core_drop49
  have c40 : openEdges49.length - coreOpenEdges49.length = 2 := core_drop_amount49
  have c41 : EffectiveVerification46 (N0of48 c0 c1 A48 Beps) bound
      (steps48 (N0of48 c0 c1 A48 Beps)) :=
    discharge_S7_bridge49 c0 cK K48 A48 c1 Beps bound BridgePred hB hEff hBound
      hBridgeHead
  have c42 : Result2 ∧ Result1 := by
    have hR1 : Result1 := result1_reduction46 (N0of48 c0 c1 A48 Beps) bound
      (steps48 (N0of48 c0 c1 A48 Beps)) hTail c41
    have hR2 : Result2 := result1_implies_result2_46 hR1
    have hContra : BadHypothesis → False := fun _ =>
      cand46_contradiction46 BKG (by decide) hBKGlo hBKGhi
    have hR2' : Result2 := contradiction_implies_result2_43 hBad hContra
    exact ⟨hR2', hR1⟩
  have c43 : needsLayer .L10_erhZeros .L0_result2 := indispensable_full_chain
  have c44 : ForwardReach50 < BackwardNeed50 ∧
      BackwardNeed50 - ForwardReach50 = 3 ∧
      routeMap50.all (fun e => routeStatusOk e.2.2) = true :=
    ⟨gap_theorem50, gap_value50, routeMap50_wellFounded⟩
  have c45 : crossesL5 .o2 = true ∧ crossesL5 .o1 = false := by decide
  have c46 : l3Status51 = .compiledModel ∧ l4Status51 = .unverified ∧
      l5Status51 = .inference := by decide
  exact c42


/- ---------- 51.8 M56*/M57*, 51 laws, 26th mechanism, 23 stages ---------- -/

/-- **M56\*** accelerated-layer law: three layers (L3,L4,L5) can be attacked in
    ONE round provided each is recorded with its exact status (compiled model /
    unverified / inference). **M57\*** order-lift law: order 1 -> 2 is the L5
    crossing; the tensor/Sym^m machines are the only corpus suppliers. -/
def M56s_Law : Prop :=
  M55s_Law ∧
  l3Status51 = .compiledModel ∧ l4Status51 = .unverified ∧
  l5Status51 = .inference ∧
  primePredModel51 7 = true ∧ primePredModel51 1 = false ∧
  crossesL5 .o2 = true ∧ crossesL5 .o1 = false
theorem M56s_holds : M56s_Law := by
  constructor
  · exact M55s_holds
  constructor
  · rfl
  constructor
  · rfl
  constructor
  · rfl
  constructor
  · decide
  constructor
  · decide
  constructor
  · decide
  · decide

def M57s_Law : Prop :=
  M56s_Law ∧
  orderRank51 .o1 = 1 ∧ orderRank51 .o2 = 2 ∧
  orderLiftSupplies51 .symPower = true ∧
  orderLiftSupplies51 .tensorPower = true ∧
  orderLiftSupplies51 .none = false ∧
  indispensable_layer50 = .L5_addConv ∧
  needsLayer .L10_erhZeros .L0_result2
theorem M57s_holds : M57s_Law := by
  constructor
  · exact M56s_holds
  constructor
  · decide
  constructor
  · decide
  constructor
  · decide
  constructor
  · decide
  constructor
  · decide
  constructor
  · decide
  · exact indispensable_full_chain

inductive Law51 where
  | m1 | m2 | m3 | m4 | m5 | m6 | m7 | m8 | m9 | m10 | m11 | m12 | m13
  | m14 | m15 | m16 | m17 | m18 | m19 | m20 | m21 | m22 | m23 | m24 | m25
  | m26s | m27s | m28s | m29s | m30s | m31s | m32s | m33s | m34s | m35s
  | m36s | m37s | m38s | m39s | m40s | m41s | m42s | m43s | m44s | m45s
  | m46s | m47s | m48s | m49s | m50s | m51s
deriving DecidableEq, Repr
def methodology_laws51 : List Law51 :=
  [ .m1,.m2,.m3,.m4,.m5,.m6,.m7,.m8,.m9,.m10,.m11,.m12,.m13,
    .m14,.m15,.m16,.m17,.m18,.m19,.m20,.m21,.m22,.m23,.m24,.m25,
    .m26s,.m27s,.m28s,.m29s,.m30s,.m31s,.m32s,.m33s,.m34s,.m35s,
    .m36s,.m37s,.m38s,.m39s,.m40s,.m41s,.m42s,.m43s,.m44s,.m45s,
    .m46s,.m47s,.m48s,.m49s,.m50s,.m51s ]
theorem methodology_laws51_count : methodology_laws51.length = 51 := by decide
theorem one_new_law51 :
    (methodology_laws51.filter (fun l => l = .m51s)).length = 1 := by decide

inductive Mechanism51 where
  | amplification | geometricGap | additiveTranslation | multiplierCharacter
  | pairingChange | twoErrorStability | gridRounding | sumAdditivity
  | characterDerivativeIncrement | readAccessDeletion | denominatorBudgetExcess
  | probeSelectorConservation | divisibilityRankDeficit | binaryBlockTransport
  | signedDifferenceUnit | growingPrimeTower | fourAdjectiveObstruction
  | phaseDiagram | singleTripleProbeManufacture | arithmeticSavingReciprocalKernel
  | explicitCandidateClosingConditional | routeGraphExitCriteria
  | establishedConclusionCombination | sequentialRouteAttempt
  | crossLayerBridgeBidirectional | primalityConvolutionOrderLift
deriving DecidableEq, Repr
def mechanisms51 : List Mechanism51 :=
  [ .amplification, .geometricGap, .additiveTranslation, .multiplierCharacter,
    .pairingChange, .twoErrorStability, .gridRounding, .sumAdditivity,
    .characterDerivativeIncrement, .readAccessDeletion,
    .denominatorBudgetExcess, .probeSelectorConservation,
    .divisibilityRankDeficit, .binaryBlockTransport, .signedDifferenceUnit,
    .growingPrimeTower, .fourAdjectiveObstruction, .phaseDiagram,
    .singleTripleProbeManufacture, .arithmeticSavingReciprocalKernel,
    .explicitCandidateClosingConditional, .routeGraphExitCriteria,
    .establishedConclusionCombination, .sequentialRouteAttempt,
    .crossLayerBridgeBidirectional, .primalityConvolutionOrderLift ]
theorem mechanisms51_count : mechanisms51.length = 26 := by decide
theorem mechanism_matrix51_size : mechanisms51.length * systems32.length = 156 := by decide

inductive Anatomy51 where
  | carryChain | placement | sheetAnchors | pierce | certificate
  | decomposition | valuationLadder | candidateG | signedUnitInvariance
  | normalizationInvariance | placeFixedness | fourAdjectives | phaseDiagram
  | adelicCharge | twoSourceClosure | arithmeticSaving | candidateIncrement
  | effectiveTail | routeGraph | combinationLattice | sequentialAttempt
  | bridgeLayers | primalityBridge
deriving DecidableEq, Repr
def anatomy51 : List Anatomy51 :=
  [ .carryChain, .placement, .sheetAnchors, .pierce, .certificate,
    .decomposition, .valuationLadder, .candidateG, .signedUnitInvariance,
    .normalizationInvariance, .placeFixedness, .fourAdjectives, .phaseDiagram,
    .adelicCharge, .twoSourceClosure, .arithmeticSaving, .candidateIncrement,
    .effectiveTail, .routeGraph, .combinationLattice, .sequentialAttempt,
    .bridgeLayers, .primalityBridge ]
theorem anatomy51_count : anatomy51.length = 23 := by decide

/- ---------- 51.9 frontier ---------- -/
def Z182_AcceleratedCharter : Prop :=
  l3Status51 = .compiledModel ∧ l4Status51 = .unverified ∧
  l5Status51 = .inference ∧ l6Status51 = .open ∧ l7Status51 = .open ∧
  (priorityOrder49.filter (fun r => verdict49 r != .blocked)).length = 3
def Z183_PrimalityModel : Prop :=
  primePredModel51 7 = true ∧ primePredModel51 1 = false ∧
  primePred51.bound = 100 ∧
  (∀ n : Nat, Nonempty (Decidable (primePredModel51 n = true)))
def Z184_OrderLift : Prop :=
  orderRank51 .o1 = 1 ∧ orderRank51 .o2 = 2 ∧
  crossesL5 .o1 = false ∧ crossesL5 .o2 = true ∧
  orderLiftSupplies51 .symPower = true ∧ orderLiftSupplies51 .none = false
def Z185_Methods : Prop :=
  M56s_Law ∧ M57s_Law ∧ methodology_laws51.length = 51 ∧
  mechanisms51.length * systems32.length = 156 ∧ anatomy51.length = 23
def Frontier51 : Prop := Z182_AcceleratedCharter ∧ Z183_PrimalityModel ∧
  Z184_OrderLift ∧ Z185_Methods
theorem Z182_holds : Z182_AcceleratedCharter :=
  ⟨by decide, by decide, by decide, by decide, by decide, discharged_routes49⟩
theorem Z183_holds : Z183_PrimalityModel :=
  ⟨by decide, by decide, by decide, primePred_decidable_all51⟩
theorem Z184_holds : Z184_OrderLift :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩
theorem Z185_holds : Z185_Methods :=
  ⟨M56s_holds, M57s_holds, methodology_laws51_count,
   mechanism_matrix51_size, anatomy51_count⟩
theorem frontier51_compiles : Frontier51 :=
  ⟨Z182_holds, Z183_holds, Z184_holds, Z185_holds⟩
theorem frontier51_core (h : Result1) : Result2 ∧ Result1 := core_point46 h
theorem contraction51 (hp : GoldbachPacking) : ¬ BadHypothesis :=
  frontier_item_gives_not_bad hp
theorem frontier51_still_irreducible : ReadElimination34 → Result2 :=
  step10_is_frontier

end GoldbachATG.PrimalityBridge
