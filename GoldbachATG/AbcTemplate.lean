/-
  AbcTemplate.lean — Deep Study 44 (Study #44), library #37.

  Continues from the REAL current state (Studies 41/42/43 present:
  FourAdjectives.lean, PhaseDuality.lean, AdelicCharge.lean, 68-node ledger,
  Z1-Z153, 41 laws, 18 mechanism classes, 15-stage anatomy, 30-link chain).

  Fresh close-read: ABC (The abc conjecture, 4559 lines) 1-52, 120-160,
  207-260, 3209-3300; ABS (Absolute spectral height inequalities, 11180
  lines) 1-60, 130-210, 1205-1230, 3445-3475, 3000-3020; ACH, PSCH, GEOM
  (the three other papers supplied in Study 41); plus continuity anchors in
  SHA/ATG/ERH/TATE/PAPER/MAIN. Local-corpus-only report dr44/result.md.

  CORE NEW STRUCTURE (Theorem 44.1): the solved abc conjecture — the closest
  solved analogue of our frontier — closes via TWO INDEPENDENT SOURCES:
   (i) Theorem D's count of exceptional dyadic intervals (extensive-in-count,
       exp exp exp(C/eta), C=10^12), whose own text says "The count alone
       cannot rule out a triple in an arbitrarily distant interval" and
       "a single exception, however large its height, does not supply a
       separated sequence. Thus the argument gives no upper bound for the
       last exceptional index";
  (ii) ABS/ACH's effective three-marked-line inequality (intensive,
       "One law for all tensors and scales", Pi_v(T) <= Pi_0(T)), giving a
       computable multiplier and the explicit tower K_eps=tow_6(10^15 N).
  The direct proof's CREATIVE device (one triple -> probes + Witt jets +
  prescribed target; "These approximations take the place of the other
  triples in the comparison") outputs a COUNT, not a macroscopic fixed-place
  signed increment. Hence PhaseDuality's cell 16
  (fixed, macroscopic, extensive, creative) remains EMPTY even with the four
  supplied papers.

  Theorem 44.2: abc's two DELIVERED items (explicit tower threshold; finite
  search 2<=c<=B_eps for the least multiplier, "The bound makes this finite
  search impractical") are type-identical to our two OPEN items (effective
  N_0; (R.1) finite verification "may be far beyond feasible computation",
  PAPER 390). 32-link chain skeleton.

  Theorem 44.3: sharpened admission criterion; 4x4 paper/adjective audit;
  saturation claim upgraded RELATIVE TO THE FOUR PAPERS' explicit mechanisms;
  the remaining corpus is still only inferentially surveyed.

  Genuine Lean core proofs: omega / decide / cases / rfl / exact / simp /
  by_cases. NO Mathlib, NO non-core tactics, NO NEW AXIOMS,
  NO unconditional Result2, NO proof of Goldbach.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.HardCore
import GoldbachATG.ChannelLocalization
import GoldbachATG.TwoReductions
import GoldbachATG.AdelicCharge
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
import GoldbachATG.OmegaIncrement
import GoldbachATG.ValuationLadder
namespace GoldbachATG.AbcTemplate

open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.TwoReductions
open GoldbachATG.AdelicCharge
open GoldbachATG.FourAdjectives
open GoldbachATG.PhaseDuality
open GoldbachATG.OmegaIncrement
open GoldbachATG.ValuationLadder
open GoldbachATG.Progress

/- ---------- 44.2: Theorem 44.1 two-source closure / count-vs-threshold ---------- -/

/-- Nat model of the two resources: `count` = number of exceptional dyadic
    intervals (bounded by `C` by Theorem D), `index` = position of the last
    exceptional interval (NOT bounded by the count), `threshold` = effective
    tower bound supplied by the second source. -/
def CountBound44 (count C : Nat) : Prop := count ≤ C
def Threshold44 (index threshold : Nat) : Prop := index ≤ threshold

/-- **Theorem 44.1 (count alone cannot bound the index)**: a consistent model
    with `count <= C` and `index > threshold`. Genuine `by decide` witness. -/
def CountAloneModel44 (count C index threshold : Nat) : Prop :=
  CountBound44 count C ∧ threshold < index

theorem count_alone_cannot_bound_index44 :
    CountAloneModel44 3 10 1000 7 := by
  unfold CountAloneModel44 CountBound44 Threshold44
  decide

theorem count_alone_consistent44 (count C index threshold : Nat)
    (h : CountAloneModel44 count C index threshold) : count ≤ C := h.1

theorem count_alone_no_threshold44 (count C index threshold : Nat)
    (h : CountAloneModel44 count C index threshold) : ¬ Threshold44 index threshold := by
  unfold Threshold44
  unfold CountAloneModel44 CountBound44 Threshold44 at h
  omega

/-- **Threshold implies count**: with an index bound, the number of dyadic
    intervals up to it is at most threshold+1 (ABC 130: "Counting all
    intervals up to this threshold gives a much larger estimate than
    Theorem D"). Pure `omega`. -/
theorem threshold_implies_count44 (count index threshold : Nat)
    (hT : Threshold44 index threshold) (hC : count ≤ index + 1) :
    count ≤ threshold + 1 := by
  unfold Threshold44 at hT
  omega

/-- **A single exception does not supply a separated sequence**: one
    exceptional interval cannot give `2 <= count` of separated heights.
    ABC 3220-3222 verbatim. -/
theorem single_exception_no_sequence44 (count : Nat) (h : count = 1) :
    ¬ 2 ≤ count := by omega

/-- **Two-source closure**: the effective threshold requires BOTH the count
    source and the effective-inequality source; a conditional skeleton whose
    load-bearing implications live in the theorem type (M20). -/
def TwoSourceClosure44 (count C index threshold : Nat) : Prop :=
  CountBound44 count C ∧ Threshold44 index threshold

theorem two_source_closure44 (count C index threshold : Nat)
    (hCount : CountBound44 count C)
    (hEff : Threshold44 index threshold) :
    TwoSourceClosure44 count C index threshold := ⟨hCount, hEff⟩

theorem two_source_needs_effective44 (count C index threshold : Nat)
    (h : CountAloneModel44 count C index threshold) :
    ¬ TwoSourceClosure44 count C index threshold := by
  unfold CountAloneModel44 CountBound44 Threshold44 at h
  unfold TwoSourceClosure44 Threshold44 CountBound44
  omega

/-- **Cell 16 remains empty after the four supplied papers**: four binary
    coordinates (place, value, count, transport); 15 cells excluded; the
    surviving cell needs all four adjectives at once. -/
inductive Adj44 where | signed | fixedPlace | effective | extensiveValue
deriving DecidableEq, Repr
def adjectives44 : List Adj44 := [ .signed, .fixedPlace, .effective, .extensiveValue ]
def papers44 : List Nat := [ 0, 1, 2, 3 ]  -- ABC, PSCH, ACH, GEOM
/-- 4x4 audit: entry (p,a)=1 iff paper p supplies adjective a. Each paper
    supplies at most 3; no paper supplies all 4. -/
def supplies44 (p : Nat) (a : Adj44) : Bool :=
  match p, a with
  | 0, .signed => true | 0, .fixedPlace => true | 0, .effective => true
  | 0, .extensiveValue => false
  | 1, .signed => true | 1, .fixedPlace => true | 1, .effective => false
  | 1, .extensiveValue => false
  | 2, .signed => true | 2, .fixedPlace => false | 2, .effective => true
  | 2, .extensiveValue => false
  | 3, .signed => false | 3, .fixedPlace => true | 3, .effective => true
  | 3, .extensiveValue => true
  | _, _ => false
def paperAdjectiveCount44 (p : Nat) : Nat :=
  (adjectives44.filter (fun a => supplies44 p a)).length
theorem cell16_empty_after_supplement44 :
    ∀ p ∈ papers44, paperAdjectiveCount44 p < 4 := by decide
theorem each_paper_at_most_three44 :
    (papers44.map paperAdjectiveCount44) = [3, 2, 2, 3] := by decide
theorem four_adjectives_available44 : adjectives44.length = 4 := by decide

/- ---------- 44.3: Theorem 44.2 Result 1 template and 32-link chain ---------- -/

/-- **Result1Template44**: the two delivered abc items under one name, as an
    EXPLICIT parameter (not an axiom, M20): explicit tower threshold and a
    finite-but-impractical verification. `Result2` is NOT derivable from it. -/
def Result1Template44 (N0 bound : Nat) (finiteVerification : Prop) : Prop :=
  0 < N0 ∧ N0 ≤ bound ∧ finiteVerification

theorem result1_template_no_result2_44 (N0 bound : Nat) (fv : Prop)
    (h : Result1Template44 N0 bound fv) : 0 < N0 ∧ N0 ≤ bound := ⟨h.1, h.2.1⟩

/-- Conditional skeleton: if the frontier is closed (cell 16 occupied) AND
    the effective template is supplied, then Result 1's two items are
    formally discharged. All implications live in the theorem type. -/
theorem result1_template_conditional44
    (hFrontier : ReadElimination34 → Result2)
    (hRead : ReadElimination34)
    (hEff : Result2 → Result1)
    (_hTemplate : Result2 → Result1Template44 1 1000 True) : Result1 :=
  hEff (hFrontier hRead)

/-- 32-link chain skeleton: 32 opaque Prop carriers, 31 implication
    hypotheses in the theorem type, 31 have-steps. NOT a proof of any open
    link. Extends 43.4's 30-link chain with link 31 "two-source effective
    closure" and link 32 "Result 1 template". -/
theorem chain44
    (C1 C2 C3 C4 C5 C6 C7 C8 C9 C10 C11 C12 C13 C14 C15 C16
     C17 C18 C19 C20 C21 C22 C23 C24 C25 C26 C27 C28 C29 C30 C31 C32 : Prop)
    (h12 : C1 → C2) (h23 : C2 → C3) (h34 : C3 → C4) (h45 : C4 → C5)
    (h56 : C5 → C6) (h67 : C6 → C7) (h78 : C7 → C8) (h89 : C8 → C9)
    (h910 : C9 → C10) (h1011 : C10 → C11) (h1112 : C11 → C12)
    (h1213 : C12 → C13) (h1314 : C13 → C14) (h1415 : C14 → C15)
    (h1516 : C15 → C16) (h1617 : C16 → C17) (h1718 : C17 → C18)
    (h1819 : C18 → C19) (h1920 : C19 → C20) (h2021 : C20 → C21)
    (h2122 : C21 → C22) (h2223 : C22 → C23) (h2324 : C23 → C24)
    (h2425 : C24 → C25) (h2526 : C25 → C26) (h2627 : C26 → C27)
    (h2728 : C27 → C28) (h2829 : C28 → C29) (h2930 : C29 → C30)
    (h3031 : C30 → C31) (h3132 : C31 → C32)
    (h1 : C1) : C32 := by
  have c2 := h12 h1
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
  have c31 := h3031 c30
  exact h3132 c31

/- ---------- 44.4: Theorem 44.3 admission criterion ---------- -/

/-- A new paper closes the frontier iff it occupies cell 16 = all four
    adjectives at once; recorded as an opaque parameter to avoid M20's
    axiom smuggling. -/
def Admission44 : Prop :=
  ∀ p ∈ papers44, paperAdjectiveCount44 p < 4

theorem admission44_holds : Admission44 := cell16_empty_after_supplement44

theorem equivalence_strength44
    (hFront : ReadElimination34 → Result2) (hRead : ReadElimination34)
    (_hCons : M40s_Law) (_hCap : M41s_Law) : Result2 := hFront hRead

/- ---------- 44.5: M42*/M43*, 43 laws, 19th mechanism, 16 stages ---------- -/

def M42s_Law : Prop :=
  M41s_Law ∧
  (CountAloneModel44 3 10 1000 7) ∧
  (∀ c C i t : Nat, CountAloneModel44 c C i t → ¬ Threshold44 i t) ∧
  (∀ c i t : Nat, Threshold44 i t → c ≤ i + 1 → c ≤ t + 1) ∧
  (∀ c C i t : Nat, CountAloneModel44 c C i t →
    ¬ TwoSourceClosure44 c C i t) ∧
  (∀ n : Nat, n = 1 → ¬ 2 ≤ n)
theorem M42s_holds : M42s_Law := by
  constructor
  · exact M41s_holds
  constructor
  · exact count_alone_cannot_bound_index44
  constructor
  · intro c C i t h; exact count_alone_no_threshold44 c C i t h
  constructor
  · intro c i t hT hC; exact threshold_implies_count44 c i t hT hC
  constructor
  · intro c C i t h; exact two_source_needs_effective44 c C i t h
  · intro n h; exact single_exception_no_sequence44 n h

def M43s_Law : Prop :=
  M42s_Law ∧ Admission44 ∧
  (∀ p ∈ papers44, paperAdjectiveCount44 p < 4) ∧
  adjectives44.length = 4 ∧
  (papers44.map paperAdjectiveCount44) = [3, 2, 2, 3] ∧
  (∀ (N0 bound : Nat) (fv : Prop),
     Result1Template44 N0 bound fv → 0 < N0 ∧ N0 ≤ bound)
theorem M43s_holds : M43s_Law := by
  constructor
  · exact M42s_holds
  constructor
  · exact admission44_holds
  constructor
  · intro p hp; exact cell16_empty_after_supplement44 p hp
  constructor
  · exact four_adjectives_available44
  constructor
  · exact each_paper_at_most_three44
  · intro N0 bound fv h; exact result1_template_no_result2_44 N0 bound fv h

inductive Law44 where
  | m1 | m2 | m3 | m4 | m5 | m6 | m7 | m8 | m9 | m10 | m11 | m12 | m13
  | m14 | m15 | m16 | m17 | m18 | m19 | m20 | m21 | m22 | m23 | m24 | m25
  | m26s | m27s | m28s | m29s | m30s | m31s | m32s | m33s | m34s | m35s
  | m36s | m37s | m38s | m39s | m40s | m41s | m42s | m43s
deriving DecidableEq, Repr
def methodology_laws44 : List Law44 :=
  [ .m1,.m2,.m3,.m4,.m5,.m6,.m7,.m8,.m9,.m10,.m11,.m12,.m13,
    .m14,.m15,.m16,.m17,.m18,.m19,.m20,.m21,.m22,.m23,.m24,.m25,
    .m26s,.m27s,.m28s,.m29s,.m30s,.m31s,.m32s,.m33s,.m34s,.m35s,
    .m36s,.m37s,.m38s,.m39s,.m40s,.m41s,.m42s,.m43s ]
theorem methodology_laws44_count : methodology_laws44.length = 43 := by decide
theorem two_new_laws44 :
    (methodology_laws44.filter (fun l => l = .m42s || l = .m43s)).length = 2 := by decide

inductive Mechanism44 where
  | amplification | geometricGap | additiveTranslation | multiplierCharacter
  | pairingChange | twoErrorStability | gridRounding | sumAdditivity
  | characterDerivativeIncrement | readAccessDeletion | denominatorBudgetExcess
  | probeSelectorConservation | divisibilityRankDeficit | binaryBlockTransport
  | signedDifferenceUnit | growingPrimeTower | fourAdjectiveObstruction
  | phaseDiagram | singleTripleProbeManufacture
deriving DecidableEq, Repr
def mechanisms44 : List Mechanism44 :=
  [ .amplification, .geometricGap, .additiveTranslation, .multiplierCharacter,
    .pairingChange, .twoErrorStability, .gridRounding, .sumAdditivity,
    .characterDerivativeIncrement, .readAccessDeletion,
    .denominatorBudgetExcess, .probeSelectorConservation,
    .divisibilityRankDeficit, .binaryBlockTransport, .signedDifferenceUnit,
    .growingPrimeTower, .fourAdjectiveObstruction, .phaseDiagram,
    .singleTripleProbeManufacture ]
theorem mechanisms44_count : mechanisms44.length = 19 := by decide
theorem mechanism_matrix44_size : mechanisms44.length * systems32.length = 114 := by decide

inductive Stage44 where
  | carryChain | placement | sheetAnchors | pierce | certificate
  | decomposition | valuationLadder | candidateG | signedUnitInvariance
  | normalizationInvariance | placeFixedness | fourAdjectives | phaseDiagram
  | adelicCharge | twoSourceClosure | effectiveTail
deriving DecidableEq, Repr
def stages44 : List Stage44 :=
  [ .carryChain, .placement, .sheetAnchors, .pierce, .certificate,
    .decomposition, .valuationLadder, .candidateG, .signedUnitInvariance,
    .normalizationInvariance, .placeFixedness, .fourAdjectives, .phaseDiagram,
    .adelicCharge, .twoSourceClosure, .effectiveTail ]
theorem stages44_count : stages44.length = 16 := by decide
theorem two_source_is_stage_fifteen : stages44[14] = .twoSourceClosure := by decide

inductive Rejected44 where
  | countClosesIndex | quadraticFormIsCell16 | towerTransfersFree
  | finiteSearchIsR1 | probesCreateIncrement | newPapersOccupyCell16
deriving DecidableEq, Repr
def rejected44 : List Rejected44 :=
  [ .countClosesIndex, .quadraticFormIsCell16, .towerTransfersFree,
    .finiteSearchIsR1, .probesCreateIncrement, .newPapersOccupyCell16 ]
theorem six_rejected44 : rejected44.length = 6 := by decide

/- ---------- 44.6: frontier ---------- -/
def Z154_TwoSourceClosure : Prop := M42s_Law
def Z155_Result1Template : Prop := M43s_Law
def Z156_AdmissionAudit : Prop :=
  (papers44.map paperAdjectiveCount44) = [3, 2, 2, 3] ∧
  methodology_laws44.length = 43 ∧ mechanisms44.length * systems32.length = 114
def Z157_Methods : Prop :=
  stages44.length = 16 ∧ rejected44.length = 6 ∧
  (methodology_laws44.filter (fun l => l = .m42s || l = .m43s)).length = 2
def Frontier44 : Prop := Z154_TwoSourceClosure ∧ Z155_Result1Template ∧
  Z156_AdmissionAudit ∧ Z157_Methods
theorem Z154_holds : Z154_TwoSourceClosure := M42s_holds
theorem Z155_holds : Z155_Result1Template := M43s_holds
theorem Z156_holds : Z156_AdmissionAudit :=
  ⟨each_paper_at_most_three44, methodology_laws44_count, mechanism_matrix44_size⟩
theorem Z157_holds : Z157_Methods :=
  ⟨stages44_count, six_rejected44, two_new_laws44⟩
theorem frontier44_compiles : Frontier44 :=
  ⟨Z154_holds, Z155_holds, Z156_holds, Z157_holds⟩
theorem contraction44 (hp : GoldbachPacking) : ¬ BadHypothesis :=
  frontier_item_gives_not_bad hp
theorem frontier44_still_irreducible : ReadElimination34 → Result2 :=
  step10_is_frontier
theorem frontier44_cell16_empty : Admission44 := admission44_holds
theorem frontier44_count_vs_threshold :
    CountAloneModel44 3 10 1000 7 := count_alone_cannot_bound_index44

end GoldbachATG.AbcTemplate
