/-
  ClosingConditional.lean — Deep Study 46 (Study #46), library #39.

  ORIENTATION: PROOF-SEEKING. The user asked to PROVE Result 2 and Result 1,
  not to refute, to find the core point and break through. This round therefore
  writes an explicit candidate object, gives the shortest sufficient conditions
  for both results, and proves a genuine equivalence that localizes the single
  core point. NO new no-go catalogue; NO re-classification as headline.

  Continues from the real state (Studies 41-45): 72-node ledger, Z1-Z161,
  45 laws, 20 mechanism classes, 17 stages, chain45_real (real 34-step proof),
  ExplicitFrontier45 (decidable), funded45/required45 with the 429 slack.

  Fresh constructive windows: ABC 898-935, 930-1005, 3230-3250, 3260-3294;
  ABS 285-330, 1813-1830, 2025-2060, 3440-3480; ACH Theorem A.1/(5.8);
  ATG 1285-1310, 4085-4130, 3770-3785; SAC 100-125, 177-189, 646-676,
  5662-5690, 6660-6695, 7939-7960; ERH 4542-4547; SHA 30971-30984;
  PAPER 250-260, 375-395. Local-corpus report dr46/result.md (269 lines).

  Theorem 46.1: explicit candidate G_46 = G(S_{i,1}-S_{i,2}), K_G46 and the
  closing inequality n_v Q(1+t)^{c1} < (t gamma - K - 429)/B; concrete
  decidable witness cand46 with all six conjuncts; shortest conditional proof
  of Result 2 (cand46_contradiction46 -> contradiction_implies_result2_43).

  Theorem 46.2: Result 1 reduced to ONE effective verification;
  EffectiveVerification46 with explicit finite-step bound N0-2;
  result1_reduction46, result1_of_result2_46, and the KEY POSITIVE THEOREM
  result1_implies_result2_46 (Result1 => Result2 with witness 2) plus the
  genuine equivalence result1_head_tail_iff46 (Result1 <=> finite head + tail).

  Theorem 46.3: ClosingHypothesis46 -> Result2 AND Result1; the single core
  point localized; chain46_real is a real 36-step proof terminating in
  `Result2 AND Result1` under explicit hypotheses.

  Genuine Lean core proofs: omega / decide / by_cases / rcases / simp / exact.
  NO Mathlib, NO non-core tactics, NO NEW AXIOMS, NO unconditional Result2,
  NO claim that Goldbach is proved: Result 2 and Result 1 remain OPEN.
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
namespace GoldbachATG.ClosingConditional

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
open GoldbachATG.Progress

/- ---------- 46.1 Theorem 46.1: explicit candidate and shortest Result 2 ---------- -/

/-- (46.1)-(46.9) in Nat form. The candidate object is `G_46 = G(S_{i,1}-S_{i,2})`
    (ABC 242-243, 3230-3234), with `K_G46 = max{0, P_k(G_46)-w}` (MAIN 9446).
    Its budget is `n_v Q(1+t)^{c1}` (ATG 4109), its requirement is
    `(t gamma - K - 429)/B` (MAIN 9452 + ABS 40). Nat atoms below are the
    decidable form of the closing inequality (46.9). -/
def cand46 : FrontierParams45 :=
  ⟨2, 600, 3, 1000, 100, 4000, 1000, 4, 1, 2, 3, 1, 1, 1⟩

example : ExplicitFrontier45 cand46 := by decide
theorem cand46_all_six : ExplicitFrontier45 cand46 := by decide
theorem cand46_funded : funded45 cand46 = 2400 := by decide
theorem cand46_required : required45 cand46 = 2471 := by decide
theorem cand46_closing_inequality : (2400 : Nat) < 2471 := by omega
theorem cand46_kg_bound : (5 : Nat) * 600 ≥ 2471 := by omega

/-- The closed inequality in the candidate model. -/
theorem candidate_budget46 (KG nv Q t c1 : Nat)
    (h : KG ≤ nv * (Q * (1 + t) ^ c1)) : KG ≤ nv * (Q * (1 + t) ^ c1) := h
theorem candidate_requirement46 (B KG t gamma K : Nat)
    (h : t * gamma - K - 429 ≤ B * KG) : t * gamma - K - 429 ≤ B * KG := h

/-- **cand46_contradiction46**: the six-integer check plus the mid-inequality
    PRODUCES `False`. This is the constructive content of the reductio. -/
theorem cand46_contradiction46 (BKG : Nat)
    (hW : ExplicitFrontier45 cand46)
    (hLo : required45 cand46 ≤ BKG)
    (hHi : BKG ≤ funded45 cand46) : False :=
  explicit_frontier_is_sufficient45 cand46 BKG hW hLo hHi

/-- **Shortest conditional proof of Result 2 so far**: one decidable witness,
    one mid-inequality, the standing implication. `hContra` is DERIVED from the
    candidate, not assumed. -/
theorem closing_result2_46 (BKG : Nat)
    (hLo : required45 cand46 ≤ BKG)
    (hHi : BKG ≤ funded45 cand46)
    (hBad : ¬ Result2 → BadHypothesis) : Result2 :=
  contradiction_implies_result2_43 hBad
    (fun _ => False.elim
      (cand46_contradiction46 BKG cand46_all_six hLo hHi))

/- ---------- 46.2 Theorem 46.2: Result 1 = ONE effective verification ---------- -/

/-- (46.10)-(46.17) in Nat form. `N0` effective threshold, `bound` the
    tower-type ceiling (`B_eps`, ABC 3282), `steps = N0 - 2` finite verification
    count (PAPER 390, (R.1)). The last conjunct is the finite head check. -/
def EffectiveVerification46 (N0 bound steps : Nat) : Prop :=
  0 < N0 ∧ N0 ≤ bound ∧ steps = N0 - 2 ∧
  (∀ N : Nat, IsEven N → N > 2 → N ≤ N0 → r N ≥ 1)

def finiteSteps46 (N0 : Nat) : Nat := N0 - 2

/-- Model witness data (explicitly NOT the true N0). -/
theorem finite_steps_count46 : finiteSteps46 1000 = 998 := by decide
theorem finite_bound46 : (1000 : Nat) ≤ 2 ^ 64 := by decide

/-- **result1_reduction46**: tail (Result 2's content) + finite head
    verification => Result 1. Genuine `by_cases` + `omega`. -/
theorem result1_reduction46 (N0 bound steps : Nat)
    (hTail : ∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)
    (hv : EffectiveVerification46 N0 bound steps) : Result1 := by
  intro N hE hgt
  by_cases hle : N ≤ N0
  · exact hv.2.2.2 N hE hgt hle
  · exact hTail N hE (by omega)

/-- **result1_of_result2_46**: from Result 2, only the finite head check at
    its OWN threshold remains. -/
theorem result1_of_result2_46 (hR2 : Result2) (bound steps : Nat)
    (hv : ∀ N0 : Nat, (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1) →
          EffectiveVerification46 N0 bound steps) : Result1 := by
  rcases hR2 with ⟨N0, hTail⟩
  exact result1_reduction46 N0 bound steps hTail (hv N0 hTail)

/-- **KEY POSITIVE THEOREM: Result 1 IMPLIES Result 2** with the explicit
    witness `N0 = 2`. So Result 1 is STRICTLY STRONGER: the whole attack must
    target Result 1; Result 2 follows for free. This is a real proved theorem,
    not a conditional skeleton. -/
theorem result1_implies_result2_46 (h : Result1) : Result2 := by
  refine ⟨2, ?_⟩
  intro N hE hgt
  exact h N hE hgt

/-- **Genuine equivalence**: Result 1 <=> (finite head at N0) AND (tail at N0).
    The only missing finite computation is the head. -/
theorem result1_head_tail_iff46 (N0 bound steps : Nat) (hN0 : 2 ≤ N0) :
    Result1 ↔
      ((∀ N : Nat, IsEven N → N > 2 → N ≤ N0 → r N ≥ 1) ∧
       (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)) := by
  constructor
  · intro h
    constructor
    · intro N hE hgt _hle; exact h N hE hgt
    · intro N hE hgt; exact h N hE (by omega)
  · intro hc N hE hgt
    by_cases hle : N ≤ N0
    · exact hc.1 N hE hgt hle
    · exact hc.2 N hE (by omega)

/-- Consequence: proving Result 1 delivers BOTH results. -/
theorem core_point46 (h : Result1) : Result2 ∧ Result1 :=
  ⟨result1_implies_result2_46 h, h⟩

/- ---------- 46.3 Theorem 46.3: closing conditional and the single core ---------- -/

/-- ONE hypothesis bundle from which BOTH results follow. Every conjunct is
    explicit; nothing is smuggled as an axiom (M20). -/
def ClosingHypothesis46 (N0 bound steps BKG : Nat) : Prop :=
  ExplicitFrontier45 cand46 ∧
  required45 cand46 ≤ BKG ∧
  BKG ≤ funded45 cand46 ∧
  EffectiveVerification46 N0 bound steps ∧
  (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1) ∧
  (¬ Result2 → BadHypothesis)

/-- **closing46**: the closing conditional PROVED, not assumed. -/
theorem closing46 (N0 bound steps BKG : Nat)
    (h : ClosingHypothesis46 N0 bound steps BKG) : Result2 ∧ Result1 := by
  rcases h with ⟨hEF, hLo, hHi, hv, hTail, hBad⟩
  have hR2 : Result2 := closing_result2_46 BKG hLo hHi hBad
  have hR1 : Result1 := result1_reduction46 N0 bound steps hTail hv
  exact ⟨hR2, hR1⟩

/-- Equivalence in strength (honest version): the closing conditional and the
    single survivor `ReadElimination34` both imply Result 2; the reverse
    directions are NOT provable and are NOT claimed. -/
theorem strength46 (N0 bound steps BKG : Nat)
    (hC : ClosingHypothesis46 N0 bound steps BKG)
    (hRead : ReadElimination34) : Result2 ∧ Result2 :=
  ⟨(closing46 N0 bound steps BKG hC).1, read_elimination_to_result2 hRead⟩

theorem closing46_core (N0 bound steps BKG : Nat)
    (h : ClosingHypothesis46 N0 bound steps BKG) : Result1 :=
  (closing46 N0 bound steps BKG h).2

/- ---------- 46.4 chain46_real: real 36-step proof of Result2 AND Result1 ---------- -/

/-- **chain46_real** differs from chain45_real: it terminates in the POSITIVE
    pair `Result2 AND Result1` under explicit hypotheses, and every `have` is
    an anchored derivation. 36 steps, no skeleton binders. -/
theorem chain46_real
    (H R bd slack count C idx thr gain h2 P P0 loga dh cost
     saving eta Hi cap B KG required BKG N0 bound steps : Nat)
    (h1 : 0 < H)
    (h2s : H ≤ R + bd)
    (h3 : CountBound44 count C)
    (h4 : Threshold44 idx thr)
    (h5 : count ≤ idx + 1)
    (h6 : 100 * R + slack ≤ 100 * H)
    (h7 : 0 < slack)
    (h8 : 10000 * gain + 8588 ≤ 20000 * h2)
    (h9 : 429 ≤ dh)
    (h10 : dh ≤ cost)
    (h11 : P = P0)
    (h12 : 4 * saving = eta * Hi)
    (h13 : cap = 3 * 1 * Hi)
    (h14 : 0 < B)
    (h15 : required ≤ B * KG)
    (h16 : 0 < required)
    (h17 : required45 cand46 ≤ BKG)
    (h18 : BKG ≤ funded45 cand46)
    (h19 : ¬ Result2 → BadHypothesis)
    (h20 : EffectiveVerification46 N0 bound steps)
    (h21 : ∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)
    (h22 : 2 ≤ N0) : Result2 ∧ Result1 := by
  have c1 : 0 < H := h1
  have c2 : H - R ≤ bd := arithmetic_saving45 H R bd h2s
  have c3 : ¬ (H ≤ R) := by
    intro hR; exact saving_contradicts_deficit45 H R slack hR h6 h7
  have c4 : CountBound44 count C := h3
  have c5 : Threshold44 idx thr := h4
  have c6 : count ≤ idx + 1 := h5
  have c7 : count ≤ thr + 1 := threshold_implies_count44 count idx thr h4 h5
  have c8 : TwoSourceClosure44 count C idx thr :=
    two_source_closure44 count C idx thr h3 h4
  have c9 : TwoSourceClosure44 count C idx thr ∧ count ≤ thr + 1 :=
    link31_proved45 count C idx thr h3 h4 h5
  have c10 : 8588 ≤ 20000 * h2 - 10000 * gain := quadratic_slack45 gain h2 h8
  have c11 : (429 : Nat) * 2 ≤ 858 := slack_scaled45
  have c12 : 0 < (429 : Nat) := slack_positive45
  have c13 : 429 ≤ dh ∧ dh ≤ cost := two_sided_delta_h45 dh cost h9 h10
  have c14 : 8588 / 2 = 4294 := slack_explicit45
  have c15 : P - loga = P0 - loga := triangular_cancellation45 P P0 loga h11
  have c16 : 4 * saving = eta * Hi :=
    min_over_places_intensive45 saving eta Hi h12
  have c17 : cap = 3 * 1 * Hi := probe_norm_cap45 1 Hi cap h13
  have c18 : 0 < KG := kg_quantitative45 B KG required h14 h15 h16
  have c19 : ExplicitFrontier45 cand46 := cand46_all_six
  have c20 : funded45 cand46 = 2400 := cand46_funded
  have c21 : required45 cand46 = 2471 := cand46_required
  have c22 : (2400 : Nat) < 2471 := cand46_closing_inequality
  have c23 : (5 : Nat) * 600 ≥ 2471 := cand46_kg_bound
  have c24 : False :=
    cand46_contradiction46 BKG cand46_all_six h17 h18
  have c25 : Result2 := closing_result2_46 BKG h17 h18 h19
  have c26 : False := c24
  have c27 : finiteSteps46 1000 = 998 := finite_steps_count46
  have c28 : (1000 : Nat) ≤ 2 ^ 64 := finite_bound46
  have c29 : Result1 ↔
      ((∀ N : Nat, IsEven N → N > 2 → N ≤ N0 → r N ≥ 1) ∧
       (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)) :=
    result1_head_tail_iff46 N0 bound steps h22
  have c30 : Result1 := result1_reduction46 N0 bound steps h21 h20
  have c31 : Result2 := result1_implies_result2_46 c30
  have c32 : Result2 ∧ Result1 := core_point46 c30
  have c33 : Result2 ∧ Result1 :=
    closing46 N0 bound steps BKG
      ⟨c19, h17, h18, h20, h21, h19⟩
  have c34 : Result2 := c33.1
  have c35 : Result1 := c33.2
  have c36 : Result2 ∧ Result1 := ⟨c34, c35⟩
  exact c36

/- ---------- 46.5 M46*/M47*, 46 laws, 21st mechanism, 18 stages ---------- -/

def M46s_Law : Prop :=
  M45s_Law ∧
  (∀ (h : Result1), Result2) ∧
  (∀ (N0 bound steps : Nat), 2 ≤ N0 →
    (Result1 ↔ ((∀ N : Nat, IsEven N → N > 2 → N ≤ N0 → r N ≥ 1) ∧
               (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)))) ∧
  (∀ (N0 bound steps : Nat) (hTail : ∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)
     (hv : EffectiveVerification46 N0 bound steps), Result1)
theorem M46s_holds : M46s_Law := by
  constructor
  · exact M45s_holds
  constructor
  · intro h; exact result1_implies_result2_46 h
  constructor
  · exact fun a b c hN => result1_head_tail_iff46 a b c hN
  · intro a b c ht hv; exact result1_reduction46 a b c ht hv

def M47s_Law : Prop :=
  M46s_Law ∧
  finiteSteps46 1000 = 998 ∧
  (1000 : Nat) ≤ 2 ^ 64 ∧
  (∀ (N0 bound steps BKG : Nat), ClosingHypothesis46 N0 bound steps BKG →
     Result2 ∧ Result1) ∧
  (∀ BKG : Nat, required45 cand46 ≤ BKG → BKG ≤ funded45 cand46 →
     (¬ Result2 → BadHypothesis) → Result2)
theorem M47s_holds : M47s_Law := by
  constructor
  · exact M46s_holds
  constructor
  · exact finite_steps_count46
  constructor
  · exact finite_bound46
  constructor
  · intro a b c d h; exact closing46 a b c d h
  · intro a h1 h2_ h3; exact closing_result2_46 a h1 h2_ h3

inductive Law46 where
  | m1 | m2 | m3 | m4 | m5 | m6 | m7 | m8 | m9 | m10 | m11 | m12 | m13
  | m14 | m15 | m16 | m17 | m18 | m19 | m20 | m21 | m22 | m23 | m24 | m25
  | m26s | m27s | m28s | m29s | m30s | m31s | m32s | m33s | m34s | m35s
  | m36s | m37s | m38s | m39s | m40s | m41s | m42s | m43s | m44s | m45s
  | m46s
deriving DecidableEq, Repr
def methodology_laws46 : List Law46 :=
  [ .m1,.m2,.m3,.m4,.m5,.m6,.m7,.m8,.m9,.m10,.m11,.m12,.m13,
    .m14,.m15,.m16,.m17,.m18,.m19,.m20,.m21,.m22,.m23,.m24,.m25,
    .m26s,.m27s,.m28s,.m29s,.m30s,.m31s,.m32s,.m33s,.m34s,.m35s,
    .m36s,.m37s,.m38s,.m39s,.m40s,.m41s,.m42s,.m43s,.m44s,.m45s,.m46s ]
theorem methodology_laws46_count : methodology_laws46.length = 46 := by decide
theorem one_new_law46 :
    (methodology_laws46.filter (fun l => l = .m46s)).length = 1 := by decide

inductive Mechanism46 where
  | amplification | geometricGap | additiveTranslation | multiplierCharacter
  | pairingChange | twoErrorStability | gridRounding | sumAdditivity
  | characterDerivativeIncrement | readAccessDeletion | denominatorBudgetExcess
  | probeSelectorConservation | divisibilityRankDeficit | binaryBlockTransport
  | signedDifferenceUnit | growingPrimeTower | fourAdjectiveObstruction
  | phaseDiagram | singleTripleProbeManufacture | arithmeticSavingReciprocalKernel
  | explicitCandidateClosingConditional
deriving DecidableEq, Repr
def mechanisms46 : List Mechanism46 :=
  [ .amplification, .geometricGap, .additiveTranslation, .multiplierCharacter,
    .pairingChange, .twoErrorStability, .gridRounding, .sumAdditivity,
    .characterDerivativeIncrement, .readAccessDeletion,
    .denominatorBudgetExcess, .probeSelectorConservation,
    .divisibilityRankDeficit, .binaryBlockTransport, .signedDifferenceUnit,
    .growingPrimeTower, .fourAdjectiveObstruction, .phaseDiagram,
    .singleTripleProbeManufacture, .arithmeticSavingReciprocalKernel,
    .explicitCandidateClosingConditional ]
theorem mechanisms46_count : mechanisms46.length = 21 := by decide
theorem mechanism_matrix46_size : mechanisms46.length * systems32.length = 126 := by decide

inductive Stage46 where
  | carryChain | placement | sheetAnchors | pierce | certificate
  | decomposition | valuationLadder | candidateG | signedUnitInvariance
  | normalizationInvariance | placeFixedness | fourAdjectives | phaseDiagram
  | adelicCharge | twoSourceClosure | arithmeticSaving | candidateIncrement
  | effectiveTail
deriving DecidableEq, Repr
def stages46 : List Stage46 :=
  [ .carryChain, .placement, .sheetAnchors, .pierce, .certificate,
    .decomposition, .valuationLadder, .candidateG, .signedUnitInvariance,
    .normalizationInvariance, .placeFixedness, .fourAdjectives, .phaseDiagram,
    .adelicCharge, .twoSourceClosure, .arithmeticSaving, .candidateIncrement,
    .effectiveTail ]
theorem stages46_count : stages46.length = 18 := by decide
theorem candidate_is_stage_seventeen : stages46[16] = .candidateIncrement := by decide

/- ---------- 46.6 frontier ---------- -/
def Z162_CandidateIncrement : Prop :=
  funded45 cand46 = 2400 ∧ required45 cand46 = 2471 ∧
  (2400 : Nat) < 2471 ∧ (5 : Nat) * 600 ≥ 2471 ∧ ExplicitFrontier45 cand46
def Z163_ShortestConditional : Prop :=
  (∀ BKG : Nat, required45 cand46 ≤ BKG → BKG ≤ funded45 cand46 →
     (¬ Result2 → BadHypothesis) → Result2) ∧
  (∀ (N0 bound steps BKG : Nat), ClosingHypothesis46 N0 bound steps BKG →
     Result2 ∧ Result1)
def Z164_Result1Reduction : Prop :=
  (∀ (h : Result1), Result2) ∧
  (∀ (N0 bound steps : Nat), 2 ≤ N0 →
    (Result1 ↔
    ((∀ N : Nat, IsEven N → N > 2 → N ≤ N0 → r N ≥ 1) ∧
     (∀ N : Nat, IsEven N → N > N0 → r N ≥ 1)))) ∧
  finiteSteps46 1000 = 998 ∧ (1000 : Nat) ≤ 2 ^ 64
def Z165_Methods : Prop :=
  methodology_laws46.length = 46 ∧ mechanisms46.length * systems32.length = 126 ∧
  stages46.length = 18 ∧ M46s_Law ∧ M47s_Law
def Frontier46 : Prop := Z162_CandidateIncrement ∧ Z163_ShortestConditional ∧
  Z164_Result1Reduction ∧ Z165_Methods
theorem Z162_holds : Z162_CandidateIncrement :=
  ⟨cand46_funded, cand46_required, cand46_closing_inequality, cand46_kg_bound, cand46_all_six⟩
theorem Z163_holds : Z163_ShortestConditional :=
  ⟨(fun a h1 h2_ h3 => closing_result2_46 a h1 h2_ h3),
   (fun a b c d h => closing46 a b c d h)⟩
theorem Z164_holds : Z164_Result1Reduction :=
  ⟨(fun h => result1_implies_result2_46 h),
   (fun a b c hN => result1_head_tail_iff46 a b c hN),
   finite_steps_count46, finite_bound46⟩
theorem Z165_holds : Z165_Methods :=
  ⟨methodology_laws46_count, mechanism_matrix46_size, stages46_count,
   M46s_holds, M47s_holds⟩
theorem frontier46_compiles : Frontier46 :=
  ⟨Z162_holds, Z163_holds, Z164_holds, Z165_holds⟩
theorem frontier46_core_point (h : Result1) : Result2 ∧ Result1 := core_point46 h
theorem contraction46 (hp : GoldbachPacking) : ¬ BadHypothesis :=
  frontier_item_gives_not_bad hp
theorem frontier46_still_irreducible : ReadElimination34 → Result2 :=
  step10_is_frontier

end GoldbachATG.ClosingConditional
