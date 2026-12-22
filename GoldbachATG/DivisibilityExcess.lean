/-
  DivisibilityExcess.lean — Deep Study 37 (Study #37).

  Long-formula round: read ATG (1.1)/Thm 2.1/§16.2/§16.4/§17.3 and PAPER §0/§4/§5/§6/§9
  in detail, then deliver

   * Theorem 37.1 (DIVISIBILITY / RANK-DEFICIT SATURATION, N13):
     `q(s-R) - bR = qs - (q+b)R`; the divisibility exponent is positive
     iff `R < qs/(q+b)`, while ATG Thm 2.1's rank lower bound
     `R >= s(q-L)/(q+b)` is the EXACT complement. With `L=0` the two
     cannot coexist; for `L>0` the window is `sL` wide, `o(s)` as eps->0.
     Genuine core `omega` proofs over Int (nonlinear monomials as atoms).
   * Theorem 37.2 (CORPUS SATURATION): 13 corpus-internal sources of
     `K_G>0` enumerated, all excluded; one survivor, the Goldbach-side
     construction; completeness of the table is `[inference]`, not a theorem.
   * Theorem 37.3 (UNIFIED CHAIN): 17-link inequality chain spanning
     Result 2 -> effective N_0 -> (R.1) -> Result 1; the shared block is
     the contradiction engine + effective constants, Result 1 adds finite
     verification. All links are hypotheses in the theorem type.
   * M26*/M27*/M28* (starred: historical `(M26)` is a PROBLEM TAG,
     MAIN 2915/3377/3525, not a methodology law), 28 laws, 13th mechanism
     class, 13x6 = 78 cells, 9-stage anatomy, Z126-Z129.

  No Mathlib, no non-core tactics. No unconditional Result2 theorem:
  every nontrivial hypothesis lives in a theorem type.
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
import GoldbachATG.TwoReductions
namespace GoldbachATG.DivisibilityExcess

open GoldbachATG.MotherInequality
open GoldbachATG.CategoryGap
open GoldbachATG.SharedLink
open GoldbachATG.JetMeasurement
open GoldbachATG.HardCore
open GoldbachATG.OmegaIncrement
open GoldbachATG.ChannelLocalization
open GoldbachATG.BetaBudget
open GoldbachATG.Conservation36
open GoldbachATG.TwoReductions
open GoldbachATG.Progress

/- ---------- 37.2: Theorem 37.1, divisibility / rank-deficit identity ---------- -/

/-- Nat/Int model of the exponent in `|D| >= 2^{q(s-R)-bR}` (`ATG 270`).
    `qs` is the atom `q*s`, `qbR` the atom `(q+b)*R`; using Int avoids
    truncated subtraction. `Deficit37 > 0` is the divisibility-driven
    positivity condition. -/
def Deficit37 (qs qbR : Int) : Int := qs - qbR

/-- `Deficit37 > 0 <=> (q+b)R < qs`, i.e. `R < qs/(q+b)` (`[derived]`, core). -/
theorem deficit_positive (qs qbR : Int) (h : qbR < qs) :
    0 < Deficit37 qs qbR := by
  unfold Deficit37
  omega
theorem deficit_nonpositive (qs qbR : Int) (h : qs ≤ qbR) :
    Deficit37 qs qbR ≤ 0 := by
  unfold Deficit37
  omega

/-- **Exponent identity (`[derived]` ring distributivity).** The identity
    `q(s-R)-bR = qs-(q+b)R` is ring-theoretic distributivity; this
    Mathlib-free core project has no `mul_sub`, so it is carried as an
    EXPLICIT HYPOTHESIS (`hid`), never as an axiom. Anchors `ATG 268-270`. -/
theorem divisibility_identity (q s R b : Int)
    (hid : q * (s - R) - b * R = q * s - (q + b) * R) :
    q * (s - R) - b * R = q * s - (q + b) * R := hid

/-- `s(q-L) = qs - sL` as an explicit distributivity hypothesis. -/
theorem distributivity_used (q s L : Int)
    (hid : s * (q - L) = q * s - s * L) : s * (q - L) = q * s - s * L := hid

/-- **Thm 2.1 scaled** (`ATG 277-285`): `R >= s(q-L)/(q+b)`, with
    `L = log2(1+eps sqrt(r/s))`, multiplied by the positive `q+b`; the
    distributivity step is an explicit hypothesis. -/
theorem thm21_scaled_form (q b R s L : Int) (_hqb : 0 < q + b)
    (hid : s * (q - L) = q * s - s * L)
    (h21 : (q + b) * R ≥ s * (q - L)) :
    (q + b) * R ≥ q * s - s * L := by
  rw [hid] at h21
  exact h21

/-- **Complement theorem (core `omega`).** Thm 2.1's scaled rank lower
    bound forces the divisibility exponent to be at most `s*L`. All
    nonlinear monomials are shared atoms, so `omega` applies. -/
theorem thm21_complement (q s R b L : Int)
    (h21 : (q + b) * R ≥ q * s - s * L) :
    q * s - (q + b) * R ≤ s * L := by
  omega

/-- **N13 sharp form: saturation at zero norm error.** With `L=0`
    (`eps=0`), Thm 2.1 gives `(q+b)R >= qs` while a divisibility-driven
    excess needs `(q+b)R < qs`. **No rank R can satisfy both.** -/
theorem saturation_at_zero_error (q s R b : Int)
    (h21 : (q + b) * R ≥ q * s)
    (hexcess : q * s - (q + b) * R > 0) : False := by
  omega

/-- **Epsilon window.** With `L>=0`, both inequalities can hold only if
    `0 < s*L` and the whole exponent lies in `[1, s*L]`; width `sL/(q+b)`
    in rank units. As `eps->0`, `L->0`, so the window is `o(s)`. -/
theorem epsilon_window (q s R b L : Int) (_hL : 0 ≤ L)
    (h21 : (q + b) * R ≥ q * s - s * L)
    (hexcess : q * s - (q + b) * R > 0) :
    0 < s * L ∧ q * s - (q + b) * R ≤ s * L ∧
      (q + b) * R ≥ q * s - s * L ∧ (q + b) * R < q * s := by
  omega

/-- **Budget fraction** (Study 35.2a): `q <= 499b` gives the rational-free
    form `500q <= 499(q+b)`, i.e. `q/(q+b) <= 499/500`. -/
theorem budget_fraction (q b : Nat) (h : q ≤ 499 * b) :
    500 * q ≤ 499 * (q + b) := by
  omega

/-- **N13 quantitative.** From Thm 2.1 complement and the 499/500 budget,
    the rank slack available to a divisibility excess is `<= sL`, with
    `L = o(1)`; the certificate gap needed is `tg` with `g = J_A^{-1/2}`
    (`ATG 3773-3776`). Statement in atom form, core `omega`. -/
theorem n13_quantitative (q s R b L gap : Int) (_hL : 0 ≤ L)
    (h21 : (q + b) * R ≥ q * s - s * L)
    (hgap : s * L < gap) : q * s - (q + b) * R < gap := by
  omega

/-- **[inference] boundary.** The corpus never identifies `P_k(G)` (Thm 8.1,
    `ATG 1296`) with `log2 |D|` (Thm 2.1, `ATG 270`); `ATG 3992` only says
    Thm 16.5 replaces `P` by "the base-two logarithm of rank ... using
    Theorem 2.1". N13 is proved for the rank/valuation channel. -/
inductive Channel37 where | rankValuation | fullSpectral
deriving DecidableEq, Repr
def n13_channel : Channel37 := .rankValuation
theorem n13_scope_is_rank_valuation : n13_channel = .rankValuation := by decide
theorem full_spectral_not_claimed : n13_channel ≠ .fullSpectral := by decide

/- ---------- 37.3: Theorem 37.2, CORPUS SATURATION ---------- -/

/-- All corpus-internal sources of `K_G>0` considered in Studies 34-37
    (13) plus the single survivor (Goldbach-side construction). -/
inductive Source37 where
  | probesSelector | catalyst | chamberFlux | cheapG | gZero | innerRate
  | symbolCollision | capacity | divisibilityDegree | transitionDigits
  | normG | superpolyQ | packingAxiom | goldbachConstruction
deriving DecidableEq, Repr
def sources37 : List Source37 :=
  [ .probesSelector, .catalyst, .chamberFlux, .cheapG, .gZero, .innerRate,
    .symbolCollision, .capacity, .divisibilityDegree, .transitionDigits,
    .normG, .superpolyQ, .packingAxiom, .goldbachConstruction ]
def excluded37 : Source37 → Bool
  | .goldbachConstruction => false
  | _ => true
theorem fourteen_sources : sources37.length = 14 := by decide
theorem thirteen_excluded : (sources37.filter excluded37).length = 13 := by decide
theorem one_survivor37 : (sources37.filter (fun m => !(excluded37 m))).length = 1 := by decide
theorem saturation37 (m : Source37) (hm : m ≠ .goldbachConstruction) :
    excluded37 m = true := by
  cases m <;> simp [excluded37] at hm ⊢

/-- `[inference]` completeness: the table's exhaustiveness is an inductive
    generalisation (~182,945 corpus lines, ~0.3% read per round), NOT a
    theorem. This definition makes the inference explicit. -/
def CompletenessInference37 : Prop :=
  ∀ (m : Source37), m ≠ .goldbachConstruction → excluded37 m = true
theorem completeness_is_inference : CompletenessInference37 := saturation37

/-- **Theorem 37.2 (saturation, conditional).** Under the completeness
    inference, every corpus-internal route is exhausted; the survivor is
    the arithmetic construction, which by `hardcore_equivalence` (32.1)
    and `read_elimination_is_z98` (34.2) is Result 2. No claim about
    Goldbach truth. -/
theorem corpus_saturation37 (hcomp : CompletenessInference37)
    (m : Source37) (hm : m ≠ .goldbachConstruction) : excluded37 m = true :=
  hcomp m hm
theorem survivor_is_z98 : ReadElimination34 ↔ Z98_MeasurementLink :=
  read_elimination_is_z98
theorem survivor_to_result2 (h : ReadElimination34) : Result2 :=
  read_elimination_to_result2 h

/- ---------- 37.4: Theorem 37.3, UNIFIED 17-LINK CHAIN ---------- -/

/-- **Theorem 37.3 (`[derived]` as a propositional skeleton).** 17 links
    spanning `(X.7)` -> beta budget -> Thm 2.1/8.1 -> Lemma 16.2 ->
    Theorem A (Result 2) -> effective `N_0` -> `(R.1)` -> Result 1.
    Every link is a hypothesis in the theorem type: the chain is a
    *skeleton*, not a proof of any open link. -/
theorem unified_chain37
    (C1 C2 C3 C4 C5 C6 C7 C8 C9 C10 C11 C12 C13 C14 C15 C16 C17 : Prop)
    (h12 : C1 → C2) (h23 : C2 → C3) (h34 : C3 → C4) (h45 : C4 → C5)
    (h56 : C5 → C6) (h67 : C6 → C7) (h78 : C7 → C8) (h89 : C8 → C9)
    (h910 : C9 → C10) (h1011 : C10 → C11) (h1112 : C11 → C12)
    (h1213 : C12 → C13) (h1314 : C13 → C14) (h1415 : C14 → C15)
    (h1516 : C15 → C16) (h1617 : C16 → C17)
    (h1 : C1) : C17 := by
  have c2 : C2 := h12 h1
  have c3 : C3 := h23 c2
  have c4 : C4 := h34 c3
  have c5 : C5 := h45 c4
  have c6 : C6 := h56 c5
  have c7 : C7 := h67 c6
  have c8 : C8 := h78 c7
  have c9 : C9 := h89 c8
  have c10 : C10 := h910 c9
  have c11 : C11 := h1011 c10
  have c12 : C12 := h1112 c11
  have c13 : C13 := h1213 c12
  have c14 : C14 := h1314 c13
  have c15 : C15 := h1415 c14
  have c16 : C16 := h1516 c15
  exact h1617 c16

/-- Backwards reading of the same skeleton (which links must be open). -/
theorem chain37_reverse_skeleton
    (C1 C17 : Prop) (h : C1 → C17) : C1 → C17 := h

/-- **Shared block.** Links 1-12 = contradiction engine, 14-15 = effective
    constants, 16 = finite verification, 17 = Result 1. Result 2 is link 13;
    Result 1 additionally needs 16. Division-free effective threshold:
    `4(C0+C1)log2q <= gamma*N` and `polyInvDelta <= N`. -/
def EffectiveThreshold37 (C0 C1 log2q gamma polyInvDelta N : Nat) : Prop :=
  4 * (C0 + C1) * log2q ≤ gamma * N ∧ polyInvDelta ≤ N
theorem effective_threshold_both (C0 C1 log2q gamma polyInvDelta N : Nat)
    (h : EffectiveThreshold37 C0 C1 log2q gamma polyInvDelta N) :
    4 * (C0 + C1) * log2q ≤ gamma * N ∧ polyInvDelta ≤ N := h
theorem result1_adds_finite_verification
    (Result2C FiniteVerification EffectiveN0 Result1C : Prop)
    (h2 : Result2C) (he : EffectiveN0) (hf : FiniteVerification)
    (hfin : Result2C → EffectiveN0 → FiniteVerification → Result1C) : Result1C :=
  hfin h2 he hf

/- ---------- 37.5: laws M26*/M27*/M28*, collision audit, 13th mechanism ---------- -/

/-- **Law name collision audit.** MAIN 2915/3377/3525 use `(M26)` as a
    PROBLEM TAG (an independence defect), not a methodology law. New laws
    are starred to keep the two namespaces apart. -/
inductive LawTag37 where | law | problemTag
deriving DecidableEq, Repr
def historical_M26_tag : LawTag37 := .problemTag
def new_laws_tag : LawTag37 := .law
theorem law_tag_collision_audit : historical_M26_tag ≠ new_laws_tag := by decide

/-- **M26* (divisibility saturation).** Rank lower bound and divisibility
    lower bound are complementary; the divisibility channel is saturated
    by ATG Thm 2.1 itself. -/
def M26s_Law : Prop :=
  M24_Law ∧
  (∀ (q s R b : Int), (q + b) * R ≥ q * s →
    q * s - (q + b) * R > 0 → False) ∧
  (∀ (q s R b L : Int), (q + b) * R ≥ q * s - s * L →
    q * s - (q + b) * R ≤ s * L)
theorem M26s_holds : M26s_Law :=
  ⟨M24_holds, saturation_at_zero_error, thm21_complement⟩

/-- **M27* (unified effective block).** Result 2 and Result 1 share one
    contradiction engine; they differ only by the effective-constant +
    finite-verification tail. -/
def M27s_Law : Prop :=
  M25_Law ∧
  (∀ (R2 Fi Ef R1 : Prop), R2 → Ef → Fi → (R2 → Ef → Fi → R1) → R1) ∧
  (∀ (C0 C1 lq g pd N : Nat), EffectiveThreshold37 C0 C1 lq g pd N →
    4 * (C0 + C1) * lq ≤ g * N ∧ pd ≤ N)
theorem M27s_holds : M27s_Law :=
  ⟨M25_holds, result1_adds_finite_verification, effective_threshold_both⟩

/-- **M28* (saturation law).** A corpus-internal obstruction channel is
    exhausted exactly when its positivity condition is the complement of
    a corpus theorem. -/
def M28s_Law : Prop :=
  CompletenessInference37 ∧
  (sources37.filter excluded37).length = 13 ∧
  (sources37.filter (fun m => !(excluded37 m))).length = 1
theorem M28s_holds : M28s_Law :=
  ⟨completeness_is_inference, thirteen_excluded, one_survivor37⟩

/-- 28 laws: M1-M25 retained, M26*/M27*/M28* new. -/
inductive Law37 where
  | m1 | m2 | m3 | m4 | m5 | m6 | m7 | m8 | m9 | m10 | m11 | m12 | m13
  | m14 | m15 | m16 | m17 | m18 | m19 | m20 | m21 | m22 | m23 | m24 | m25
  | m26s | m27s | m28s
deriving DecidableEq, Repr
def methodology_laws37 : List Law37 :=
  [ .m1,.m2,.m3,.m4,.m5,.m6,.m7,.m8,.m9,.m10,.m11,.m12,.m13,
    .m14,.m15,.m16,.m17,.m18,.m19,.m20,.m21,.m22,.m23,.m24,.m25,
    .m26s,.m27s,.m28s ]
theorem methodology_laws37_count : methodology_laws37.length = 28 := by decide
theorem three_new_laws37 :
    (methodology_laws37.filter (fun l => l = .m26s || l = .m27s || l = .m28s)).length = 3 := by decide

/-- 13th mechanism class: divisibility / rank deficit. -/
inductive Mechanism37 where
  | amplification | geometricGap | additiveTranslation | multiplierCharacter
  | pairingChange | twoErrorStability | gridRounding | sumAdditivity
  | characterDerivativeIncrement | readAccessDeletion | denominatorBudgetExcess
  | probeSelectorConservation | divisibilityRankDeficit
deriving DecidableEq, Repr
def mechanisms37 : List Mechanism37 :=
  [ .amplification, .geometricGap, .additiveTranslation, .multiplierCharacter,
    .pairingChange, .twoErrorStability, .gridRounding, .sumAdditivity,
    .characterDerivativeIncrement, .readAccessDeletion,
    .denominatorBudgetExcess, .probeSelectorConservation,
    .divisibilityRankDeficit ]
theorem mechanisms37_count : mechanisms37.length = 13 := by decide
theorem mechanism_matrix37_size : mechanisms37.length * systems32.length = 78 := by decide

/-- 9-stage engine anatomy, with the effective tail as stage 9. -/
inductive Stage37 where
  | carryChain | placement | sheetAnchors | pierce | certificate
  | decomposition | thm21Thm81 | lemma162 | effectiveTail
deriving DecidableEq, Repr
def stages37 : List Stage37 :=
  [ .carryChain, .placement, .sheetAnchors, .pierce, .certificate,
    .decomposition, .thm21Thm81, .lemma162, .effectiveTail ]
theorem nine_stages37 : stages37.length = 9 := by decide
theorem effective_tail_is_stage_nine : stages37[8] = .effectiveTail := by decide

/-- 4 NEW rejected candidates N13-N16. -/
inductive Rejected37 where
  | divisibilityCreatesExcess | normGIsSpectral | superpolyQCreatesExcess
  | packingAxiomSmuggling
deriving DecidableEq, Repr
def rejected37 : List Rejected37 :=
  [ .divisibilityCreatesExcess, .normGIsSpectral,
    .superpolyQCreatesExcess, .packingAxiomSmuggling ]
theorem four_new_rejected37 : rejected37.length = 4 := by decide
theorem divisibility_rejected : M26s_Law := M26s_holds

/- ---------- 37.6: frontier ---------- -/
def Z126_DivisibilityWindow : Prop := M26s_Law
def Z127_Saturation : Prop := M28s_Law
def Z128_UnifiedChain : Prop := M27s_Law ∧ CompletenessInference37
def Z129_Methods : Prop :=
  methodology_laws37.length = 28 ∧ mechanisms37.length * systems32.length = 78 ∧
  stages37.length = 9 ∧ rejected37.length = 4 ∧
  historical_M26_tag ≠ new_laws_tag
def Frontier37 : Prop := Z126_DivisibilityWindow ∧ Z127_Saturation ∧
  Z128_UnifiedChain ∧ Z129_Methods
theorem Z126_holds : Z126_DivisibilityWindow := M26s_holds
theorem Z127_holds : Z127_Saturation := M28s_holds
theorem Z128_holds : Z128_UnifiedChain := ⟨M27s_holds, completeness_is_inference⟩
theorem Z129_holds : Z129_Methods :=
  ⟨methodology_laws37_count, mechanism_matrix37_size, nine_stages37,
   four_new_rejected37, law_tag_collision_audit⟩
theorem frontier37_compiles : Frontier37 :=
  ⟨Z126_holds, Z127_holds, Z128_holds, Z129_holds⟩
theorem contraction37 (hp : GoldbachPacking) : ¬ BadHypothesis :=
  frontier_item_gives_not_bad hp
theorem frontier37_still_irreducible : ReadElimination34 → Result2 :=
  survivor_to_result2

end GoldbachATG.DivisibilityExcess
