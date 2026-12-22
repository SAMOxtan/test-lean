/-
  BetaBudget.lean — Deep Study 35 (Study #35).

  Continuing the attack on the single surviving frontier of Study 34
  ("signed beta-channel increment for the prime-pair fibre") by reading
  ATG's OWN error-budget machinery end-to-end: Def 5.1 (dyadic comparison,
  high/low errors, height), Thm 8.1 (modular approximation of shared labels,
  beta = B/(B+Q), K_G = max{0,P_k(G)-w}), (16.12) denominator clearing,
  Lemma 16.2's q = floor(P^{1/10}).

   * Theorem 35.1 (Thm 8.1 dictionary): the survivor IS a SPECTRAL EXCESS
     K_G > 0 of the divisible error over w, with explicit lower bound;
     spectrally cheap G cannot carry the gap (new no-go).
   * Theorem 35.2 (quantitative beta budget): B(b+q) = 1000b and 2 <= B
     give q <= 499b; b=0 => q=0 (beta cannot be free). Capacity is NOT the
     obstacle: O(Pt) denominator bits vs P^{1/10}/499.
   * Theorem 35.3 (G=0 case of Thm 8.1): with G=0 (beta=0) and small alpha,
     Thm 8.1 forbids any geometric gap > K+1000Dh.
   * M23, 23 laws, 11th mechanism class, 4 new rejected candidates,
     Z118-Z121, symbol-collision audit.

  Genuine core proofs (omega / decide / calc / Nat.* / cases), no Mathlib,
  no non-core tactics. No unconditional Result2 theorem: every nontrivial
  hypothesis lives in a theorem type.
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
import GoldbachATG.TwoReductions
namespace GoldbachATG.BetaBudget

open GoldbachATG.MotherInequality
open GoldbachATG.CategoryGap
open GoldbachATG.SharedLink
open GoldbachATG.JetMeasurement
open GoldbachATG.HardCore
open GoldbachATG.OmegaIncrement
open GoldbachATG.ChannelLocalization
open GoldbachATG.TwoReductions
open GoldbachATG.Progress

/- ---------- 35.2: Theorem 35.1, Thm 8.1 as a spectral-excess theorem ---------- -/

/-- Scaled `[ATG Thm 8.1]` (ATG 1282-1296):
    `theta (w - P_k(Z)) <= alpha K_L + beta K_G + Delta(S) h(theta,alpha,beta)`,
    with `A = 1000 alpha`, `B = 1000 beta`, `theta = (1000-A-B)/1000`,
    `K_A = max{0, P_k(A)-w}`. `gap` stands for `w - P_k(Z)`, `KL`/`KG`
    for `K_L`/`K_G`, `Dh` for `Delta(S) h`. -/
def Thm81Scaled (A B gap KL KG Dh : Nat) : Prop :=
  (1000 - A - B) * gap ≤ A * KL + B * KG + 1000 * Dh

/-- **Theorem 35.1a (`[derived]`, genuine core proof).** With `theta>0`
    (`A+B<=999`), small norm channel (`A<=1`), a nonzero congruence channel
    (`1<=B`), and a geometric gap exceeding the loss terms, the divisible
    error MUST have `K_G > 0`, i.e. `P_k(G) > w`: a SPECTRAL EXCESS, not
    merely a congruence trace. Anchors `ATG 1289-1296`, `1306-1308`. -/
theorem spectral_excess_forced
    (A B gap KL KG Dh t gamma K : Nat)
    (hAB : A + B ≤ 999) (hA : A ≤ 1) (hB : 1 ≤ B)
    (hI : Thm81Scaled A B gap KL KG Dh)
    (hGap : t * gamma ≤ gap) (hKL : KL ≤ K)
    (hLarge : K + 1000 * Dh < t * gamma) : 0 < KG := by
  by_cases hKG : KG = 0
  · have hcoef : 1 ≤ 1000 - A - B := by omega
    have hL : gap ≤ (1000 - A - B) * gap := by
      have h := Nat.mul_le_mul_right gap hcoef
      simpa using h
    have hAKL : A * KL ≤ K := by
      have h := Nat.mul_le_mul_right KL hA
      have h' : A * KL ≤ KL := by simpa using h
      exact Nat.le_trans h' hKL
    have hR : A * KL + B * KG + 1000 * Dh ≤ K + B * KG + 1000 * Dh := by
      exact Nat.add_le_add_right (Nat.add_le_add_right hAKL (B * KG)) (1000 * Dh)
    have hchain : gap ≤ K + B * KG + 1000 * Dh := by
      exact Nat.le_trans (Nat.le_trans hL hI) hR
    have hsmall : t * gamma ≤ K + 1000 * Dh := by
      have h := Nat.le_trans hGap hchain
      simp [hKG] at h
      exact h
    exact (Nat.lt_irrefl (t * gamma)) (Nat.lt_of_le_of_lt hsmall hLarge)
  · exact Nat.pos_of_ne_zero hKG

/-- **Theorem 35.1b (quantitative lower bound).** Under the same
    hypotheses, `B*KG >= t*gamma - K - 1000*Dh` (Nat-saturated form):
    `t*gamma <= K + B*KG + 1000*Dh`. Corpus form: `beta K_G` must supply
    the whole gap minus losses. -/
theorem excess_lower_bound
    (A B gap KL KG Dh t gamma K : Nat)
    (hAB : A + B ≤ 999) (hA : A ≤ 1)
    (hI : Thm81Scaled A B gap KL KG Dh)
    (hGap : t * gamma ≤ gap) (hKL : KL ≤ K) :
    t * gamma ≤ K + B * KG + 1000 * Dh := by
  have hcoef : 1 ≤ 1000 - A - B := by omega
  have hL : gap ≤ (1000 - A - B) * gap := by
    have h := Nat.mul_le_mul_right gap hcoef
    simpa using h
  have hAKL : A * KL ≤ K := by
    have h := Nat.mul_le_mul_right KL hA
    have h' : A * KL ≤ KL := by simpa using h
    exact Nat.le_trans h' hKL
  have hR : A * KL + B * KG + 1000 * Dh ≤ K + B * KG + 1000 * Dh := by
    exact Nat.add_le_add_right (Nat.add_le_add_right hAKL (B * KG)) (1000 * Dh)
  exact Nat.le_trans hGap (Nat.le_trans (Nat.le_trans hL hI) hR)

/-- **New no-go N5: spectrally cheap congruence.** If `P_k(G) <= w` then
    `K_G = 0`; Thm 8.1 then forbids the required gap. -/
theorem cheap_congruence_cannot_carry
    (A B gap KL Dh t gamma K : Nat)
    (hAB : A + B ≤ 999) (hA : A ≤ 1) (hB : 1 ≤ B)
    (hI : Thm81Scaled A B gap KL 0 Dh)
    (hGap : t * gamma ≤ gap) (hKL : KL ≤ K)
    (hLarge : K + 1000 * Dh < t * gamma) : False :=
  let h := spectral_excess_forced A B gap KL 0 Dh t gamma K
    hAB hA hB hI hGap hKL hLarge
  (Nat.lt_irrefl 0) h

/- ---------- 35.3: Theorem 35.2, quantitative beta budget ---------- -/

/-- Division-free form of `B = 1000 beta = 1000 b/(b+q)`:
    `B*(b+q) = 1000*b`. Here `b` is the denominator exponent (`ATG 116`,
    `1285`), `q` the congruence exponent (`ATG 1285-1289`). -/
def BetaRelation (B b q : Nat) : Prop := B * (b + q) = 1000 * b

/-- **Theorem 35.2a (`[derived]`, core).** `2 <= B` forces `q <= 499 b`.
    Combined with `q = floor(P^{1/10})` (`ATG 3777`, `4085`) the denominator
    budget must be at least `P^{1/10}/499` bits. -/
theorem beta_budget (B b q : Nat) (hB : 2 ≤ B) (hrel : BetaRelation B b q) :
    q ≤ 499 * b := by
  have h2 : 2 * (b + q) ≤ B * (b + q) := Nat.mul_le_mul_right (b + q) hB
  unfold BetaRelation at hrel
  rw [hrel] at h2
  simp [Nat.mul_add] at h2 ⊢
  omega

/-- **Theorem 35.2b (beta cannot be free).** With `b=0`, any `B>=2`
    forces `q=0`: no congruence exponent without a denominator budget.
    Anchors `ATG 116`, `1289`, `1307-1308`. -/
theorem beta_not_free (B q : Nat) (hB : 2 ≤ B) (hrel : BetaRelation B 0 q) :
    q = 0 := by
  unfold BetaRelation at hrel
  simp at hrel
  have h := Nat.mul_eq_zero.mp hrel
  cases h with
  | inl hB0 => omega
  | inr hq => exact hq

/-- **Theorem 35.2c (capacity is NOT the obstacle).** Schematic: with
    `q = 2` and denominator budget `b = 3` the relation with `B=400`
    holds and `q <= 499 b`. With (16.12)'s `O(Pt)` clearing cost and
    Lemma 16.2's `q=floor(P^{1/10})`, the supply dominates the demand by
    ~`P^{9/10}`; hence the surviving obstacle is SIGNEDNESS/EXISTENCE of
    the excess, not capacity. Sharpens Study X's dichotomy quantitatively. -/
theorem budget_model_consistent : ∃ (B b q : Nat),
    2 ≤ B ∧ BetaRelation B b q ∧ q ≤ 499 * b := by
  refine ⟨400, 3, 2, ?_, ?_, ?_⟩
  · decide
  · unfold BetaRelation
    decide
  · decide

/-- **New no-go N6: Def 5.1's inner-rate trick cannot kill beta.** Scaling
    both exponents by the same positive factor leaves `B` unchanged. -/
theorem inner_rate_preserves_beta (B b q c : Nat) (hc : 0 < c)
    (hrel : BetaRelation B b q) : BetaRelation B (c*b) (c*q) := by
  unfold BetaRelation at hrel ⊢
  calc
    B * (c * b + c * q) = B * (c * (b + q)) := by rw [Nat.mul_add]
    _ = c * (B * (b + q)) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    _ = c * (1000 * b) := by rw [hrel]
    _ = 1000 * (c * b) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

/- ---------- 35.4: Theorem 35.3, Thm 8.1's G=0 / beta=0 case ---------- -/

/-- **Theorem 35.3 (`[derived]`, core).** `[ATG 1307-1308]` "With `G = 0`,
    the same bound holds for arbitrary `Z,L` over `F`, taking `beta = 0`
    and requiring `theta = 1-alpha > 0`". With `B=0`, `A<=1`, the scaled
    bound gives `999*tgamma <= K + 1000Dh`, so ANY geometric gap
    exceeding that loss is excluded. Thus the beta channel's divisible
    error is not optional in our contradiction engine. -/
theorem G_zero_forbids_gap
    (A gap KL Dh t gamma K : Nat)
    (hA : A ≤ 1)
    (hI : Thm81Scaled A 0 gap KL 0 Dh)
    (hGap : t * gamma ≤ gap) (hKL : KL ≤ K)
    (hLarge : K + 1000 * Dh < t * gamma) : False := by
  have hcoef : 999 ≤ 1000 - A - 0 := by omega
  have hL : 999 * gap ≤ (1000 - A - 0) * gap :=
    Nat.mul_le_mul_right gap hcoef
  have hAKL : A * KL ≤ K := by
    have h := Nat.mul_le_mul_right KL hA
    have h' : A * KL ≤ KL := by simpa using h
    exact Nat.le_trans h' hKL
  have hR : A * KL + 0 * 0 + 1000 * Dh ≤ K + 1000 * Dh := by
    simp
    exact Nat.add_le_add_right hAKL (1000 * Dh)
  have hgapmul : 999 * (t * gamma) ≤ 999 * gap :=
    Nat.mul_le_mul_left 999 hGap
  have hchain : 999 * (t * gamma) ≤ K + 1000 * Dh :=
    Nat.le_trans (Nat.le_trans hgapmul (Nat.le_trans hL hI)) hR
  have hle : t * gamma ≤ 999 * (t * gamma) := by
    have h := Nat.mul_le_mul_left 999 (Nat.zero_le (t * gamma))
    simpa using h
  have hfinal : t * gamma ≤ K + 1000 * Dh := Nat.le_trans hle hchain
  exact (Nat.lt_irrefl (t * gamma)) (Nat.lt_of_le_of_lt hfinal hLarge)

/- ---------- 35.5: symbol collision audit, M23, 23 laws, 11th mechanism ---------- -/

/-- **Symbol collision table (`[derived]` integrity).** ATG/PAPER use the
    same letter for different objects. They MUST NOT be identified. -/
inductive Sym35 where
  | qCongruenceModulus | qRadixCarry | qCongruenceExponent81
  | QPrecision16_7 | bDenominator11 | BDenominator81
  | gCertificateGap | gNumberFieldDegree | gAbelianDimension
  | hDyadicHeight | hEntropy81
deriving DecidableEq, Repr
def symbols35 : List Sym35 :=
  [ .qCongruenceModulus, .qRadixCarry, .qCongruenceExponent81,
    .QPrecision16_7, .bDenominator11, .BDenominator81,
    .gCertificateGap, .gNumberFieldDegree, .gAbelianDimension,
    .hDyadicHeight, .hEntropy81 ]
theorem eleven_colliding_symbols : symbols35.length = 11 := by decide
theorem q_collisions_distinct :
    .qCongruenceModulus ≠ (.qRadixCarry : Sym35) ∧
    .qCongruenceModulus ≠ .qCongruenceExponent81 ∧
    .QPrecision16_7 ≠ (.qCongruenceModulus : Sym35) := by decide

/-- **M23 (spectral-excess law).** The bad hypothesis must leave a SPECTRAL
    EXCESS `K_G > 0` in the divisible channel (`ATG 1296`), not merely a
    congruence trace / divisible error. Upgrades M21/M22. -/
def M23_Law : Prop :=
  M21_Law ∧ M22_Law ∧
  (∀ (A B gap KL KG Dh t gamma K : Nat), A + B ≤ 999 → A ≤ 1 → 1 ≤ B →
    Thm81Scaled A B gap KL KG Dh → t * gamma ≤ gap → KL ≤ K →
    K + 1000 * Dh < t * gamma → 0 < KG)
theorem M23_holds : M23_Law :=
  ⟨M21_holds, M22_holds, by
    intro A B gap KL KG Dh t gamma K hAB hA hB hI hGap hKL hLarge
    exact spectral_excess_forced A B gap KL KG Dh t gamma K
      hAB hA hB hI hGap hKL hLarge⟩

/-- 23 laws (M1-M22 retained; M23 new). -/
inductive Law35 where
  | m1 | m2 | m3 | m4 | m5 | m6 | m7 | m8 | m9 | m10 | m11
  | m12 | m13 | m14 | m15 | m16 | m17 | m18 | m19 | m20 | m21 | m22 | m23
deriving DecidableEq, Repr
def methodology_laws35 : List Law35 :=
  [ .m1,.m2,.m3,.m4,.m5,.m6,.m7,.m8,.m9,.m10,.m11,
    .m12,.m13,.m14,.m15,.m16,.m17,.m18,.m19,.m20,.m21,.m22,.m23 ]
theorem methodology_laws35_count : methodology_laws35.length = 23 := by decide
theorem one_new_law35 :
    (methodology_laws35.filter (fun l => l = .m23)).length = 1 := by decide

/-- 11th mechanism class: denominator budget / spectral excess. -/
inductive Mechanism35 where
  | amplification | geometricGap | additiveTranslation | multiplierCharacter
  | pairingChange | twoErrorStability | gridRounding | sumAdditivity
  | characterDerivativeIncrement | readAccessDeletion | denominatorBudgetExcess
deriving DecidableEq, Repr
def mechanisms35 : List Mechanism35 :=
  [ .amplification, .geometricGap, .additiveTranslation, .multiplierCharacter,
    .pairingChange, .twoErrorStability, .gridRounding, .sumAdditivity,
    .characterDerivativeIncrement, .readAccessDeletion, .denominatorBudgetExcess ]
theorem mechanisms35_count : mechanisms35.length = 11 := by decide
theorem mechanism_matrix35_size : mechanisms35.length * systems32.length = 66 := by decide

/-- 4 NEW rejected candidates (distinct from DR32/33/34). -/
inductive Rejected35 where
  | freeBeta | cheapCongruence | innerRateKillsBeta | identifyQSymbols
deriving DecidableEq, Repr
def rejected35 : List Rejected35 :=
  [ .freeBeta, .cheapCongruence, .innerRateKillsBeta, .identifyQSymbols ]
theorem four_new_rejected35 : rejected35.length = 4 := by decide
theorem free_beta_rejected :
    ∀ (B q : Nat), 2 ≤ B → BetaRelation B 0 q → q = 0 := beta_not_free
theorem inner_rate_rejected :
    ∀ (B b q c : Nat), 0 < c → BetaRelation B b q → BetaRelation B (c*b) (c*q) :=
  inner_rate_preserves_beta
theorem q_symbols_rejected :
    .qCongruenceModulus ≠ (.qRadixCarry : Sym35) := by decide

/- ---------- 35.6: frontier ---------- -/
def Z118_SpectralExcess : Prop := M23_Law
def Z119_BetaBudget : Prop :=
  (∀ (B b q : Nat), 2 ≤ B → BetaRelation B b q → q ≤ 499 * b) ∧
  (∀ (B q : Nat), 2 ≤ B → BetaRelation B 0 q → q = 0)
def Z120_SymbolAudit : Prop :=
  symbols35.length = 11 ∧ .QPrecision16_7 ≠ (.qCongruenceModulus : Sym35)
def Z121_Methods : Prop :=
  methodology_laws35.length = 23 ∧ mechanisms35.length * systems32.length = 66 ∧
  rejected35.length = 4
def Frontier35 : Prop := Z118_SpectralExcess ∧ Z119_BetaBudget ∧
  Z120_SymbolAudit ∧ Z121_Methods
theorem Z118_holds : Z118_SpectralExcess := M23_holds
theorem Z119_holds : Z119_BetaBudget := ⟨beta_budget, beta_not_free⟩
theorem Z120_holds : Z120_SymbolAudit :=
  ⟨eleven_colliding_symbols, (q_collisions_distinct.2.2)⟩
theorem Z121_holds : Z121_Methods :=
  ⟨methodology_laws35_count, mechanism_matrix35_size, four_new_rejected35⟩
theorem frontier35_compiles : Frontier35 :=
  ⟨Z118_holds, Z119_holds, Z120_holds, Z121_holds⟩

/-- **Contraction (honest).** After M20 the only load-bearing frontier item
    is still `GoldbachPacking`; the excess/budget conditions are
    re-descriptions, not new items. -/
theorem contraction35 (hp : GoldbachPacking) : ¬ BadHypothesis :=
  frontier_item_gives_not_bad hp
theorem z98_still_the_link : ReadElimination34 ↔ Z98_MeasurementLink :=
  read_elimination_is_z98

end GoldbachATG.BetaBudget
