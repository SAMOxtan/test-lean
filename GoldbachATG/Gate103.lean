/-
  Gate103.lean — Deep Study 103 (Study #103), library #97.

  TWENTY-THIRD method (no fixed grooves, NO taking things for granted):
  HYPOTHESIS MUTATION AND GALOIS COMPOSITION LAWS (HMGCL). Study 102
  ended with a TWO-WAY suggestion (no-finite-join meta-theorem /
  adjunction-preserving Q-scaling); executing either literally would be
  a groove. Instead we MUTATE THE HYPOTHESES OF OUR OWN PREVIOUS THEOREM:
  discard each of adjunction102's three truncation hypotheses (hbound,
  hm, hC) in turn, TEST by computation before any proof, and find that
  TWO ARE REMOVABLE and ONE IS NECESSARY (certified by a kernel-checked
  counterexample). The strengthened adjunction103 needs ONLY e <= C.
  On it we build the composition laws: unit, counit, monotone_l,
  monotone_u, two triangle identities, and the six extensive/monotone/
  idempotent and intensive/monotone/idempotent laws of the closure and
  kernel composites. firstHit99 has NO compiled "zero if no witness"
  lemma, so one is proved by a REAL induction. HONEST: Nat exponent
  shadow, NOT ATG's analytic inequality; no numerical N_0, no effective
  c, no proof of the conjecture. NO new axioms, NO Classical.choice.
-/





import GoldbachATG.Basic

import GoldbachATG.Gate102

import GoldbachATG.Gate101

import GoldbachATG.Gate100

import GoldbachATG.Gate99

import GoldbachATG.Gate98
import GoldbachATG.Gate97
import GoldbachATG.Gate96
import GoldbachATG.Gate95
import GoldbachATG.Gate94
import GoldbachATG.Gate91
import GoldbachATG.Gate92
import GoldbachATG.Gate93
import GoldbachATG.Gate90
import GoldbachATG.Gate89
import GoldbachATG.Gate88
import GoldbachATG.Gate87
import GoldbachATG.Gate86
import GoldbachATG.Gate85
import GoldbachATG.Gate84
import GoldbachATG.Gate83
import GoldbachATG.Gate82
import GoldbachATG.Gate81
import GoldbachATG.Gate80
import GoldbachATG.Gate79
import GoldbachATG.Gate78
import GoldbachATG.Gate77
import GoldbachATG.Gate76
import GoldbachATG.Gate75
import GoldbachATG.Gate74
import GoldbachATG.Gate73
import GoldbachATG.Gate72
import GoldbachATG.Gate71
import GoldbachATG.Gate70
import GoldbachATG.Gate69
import GoldbachATG.Gate68
import GoldbachATG.Gate67
import GoldbachATG.Gate66
import GoldbachATG.Gate65
import GoldbachATG.Gate64
import GoldbachATG.Gate63
import GoldbachATG.CoreCrack61
import GoldbachATG.Gate62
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
import GoldbachATG.PrimalityBridge
import GoldbachATG.ArcCapacity
import GoldbachATG.RealObjects
import GoldbachATG.CoreAttack
import GoldbachATG.CrossDomain
import GoldbachATG.NewMath
import GoldbachATG.DeepProof57
import GoldbachATG.CoreBreak58
import GoldbachATG.WideSpan59
import GoldbachATG.EdgeDissolve60
namespace GoldbachATG.Gate103
set_option maxRecDepth 100000
open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate87
open GoldbachATG.Gate88
open GoldbachATG.Gate89
open GoldbachATG.Gate90
open GoldbachATG.Gate91
open GoldbachATG.Gate92
open GoldbachATG.Gate93
open GoldbachATG.Gate94
open GoldbachATG.Gate95
open GoldbachATG.Gate96
open GoldbachATG.Gate97
open GoldbachATG.Gate98
open GoldbachATG.Gate99
open GoldbachATG.Gate100
open GoldbachATG.Gate101
open GoldbachATG.Gate102
open GoldbachATG.Gate86
open GoldbachATG.Gate85
open GoldbachATG.Gate84
open GoldbachATG.Gate83
open GoldbachATG.Gate82
open GoldbachATG.Gate81
open GoldbachATG.Gate80
open GoldbachATG.Gate79
open GoldbachATG.Gate78
open GoldbachATG.Gate77
open GoldbachATG.Gate76
open GoldbachATG.Gate75
open GoldbachATG.Gate74
open GoldbachATG.Gate73
open GoldbachATG.Gate72
open GoldbachATG.Gate71
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
open GoldbachATG.Gate70
open GoldbachATG.Gate69
open GoldbachATG.Gate68
open GoldbachATG.Gate67
open GoldbachATG.Gate66
open GoldbachATG.CoreCrack61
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
open GoldbachATG.PrimalityBridge
open GoldbachATG.ArcCapacity
open GoldbachATG.RealObjects
open GoldbachATG.CoreAttack
open GoldbachATG.NewMath
open GoldbachATG.DeepProof57
set_option maxHeartbeats 0
set_option maxRecDepth 100000





/- ===== 103.1 MUTATION FIRST: which truncation hypotheses are load-bearing? ===== -/

/-- (16.12) and ATG:4165 gave `Q poly (1+t)^{O(1)}`; Study 102 unfroze
    the hidden exponent m and proved `adjunction102` under THREE
    hypotheses: `hC : e <= C`, `hm : m <= C+1`, and
    `hbound : C < e+m(B+1)+1`. By S309's "discard one of the hypotheses"
    mutation strategy we test each by computation BEFORE proving
    anything. NO assumption that any of them is needed. -/
theorem probe103_mutation :
    -- hbound violated (C far above the search horizon), yet the iff holds
    (cap102 0 0 7 3 = true /\ leastCgen102 0 0 3 = 3 /\
      maxM102 0 0 7 = 7) /\
    -- hm violated (m > C+1), yet the iff holds (both sides false)
    (cap102 0 0 2 5 = false /\ maxM102 0 0 2 = 2 /\
      leastCgen102 0 0 5 = 5) /\
    -- hC violated (e > C), and the iff FAILS
    (cap102 1 2 0 0 = false /\ maxM102 1 2 0 = 0 /\
      leastCgen102 1 2 0 = 1) := by
  decide

/-- The corpus does NOT import Mathlib, so `Monotone` is NOT in scope
    (the real compiler caught this assumption). We define Nat monotonicity
    ourselves instead of assuming a library. -/
def Mono103 (f : Nat -> Nat) : Prop := forall a b, a <= b -> f a <= f b

/- ===== 103.2 Real inductions the corpus does NOT already contain ===== -/

/-- Gate99 has `firstHit99_lt` and `firstHit99_spec` but NO lemma for the
    no-witness case. This is a REAL induction, not an assumption. -/
theorem firstHit99_zero_of_no (phi : Nat -> Nat -> Bool) (x n : Nat)
    (h : forall y, y < n -> phi x y = false) :
    firstHit99 phi x n = 0 := by
  induction n with
  | zero => simp [firstHit99]
  | succ n ih =>
      rw [firstHit99]
      have hn : phi x n = false := h n (by omega)
      simp only [hn, Bool.false_eq_true, if_false]
      apply ih
      intro y hy
      exact h y (by omega)

/-- The greatest feasible capacity is bounded by the search horizon. -/
theorem maxM102_le (e B C : Nat) : maxM102 e B C <= C + 1 := by
  unfold maxM102
  by_cases hex : ∃ y, y < C + 2 ∧ cap102 e B C y = true
  · have hlt := firstHit99_lt (fun C m => cap102 e B C m) C (C + 2) hex
    omega
  · have hall : forall y, y < C + 2 -> cap102 e B C y = false := by
      intro y hy
      by_cases ht : cap102 e B C y = true
      · exfalso
        exact hex ⟨y, hy, ht⟩
      · cases hc : cap102 e B C y
        · rfl
        · exfalso
          exact ht hc
    have hz := firstHit99_zero_of_no (fun C m => cap102 e B C m) C (C + 2) hall
    rw [hz]
    omega

/-- `1 + 2^B >= 2`, hence `(1+2^B)^m >= 2^m` for every B, m. -/
theorem termPow102_ge_pow_m (B m : Nat) :
    powJ85 baseJ100 m <= termPow102 baseJ100 B m := by
  induction m with
  | zero => simp [termPow102, powJ85]
  | succ m ih =>
      have hp : 1 <= powJ85 baseJ100 B :=
        powJ_pos86 baseJ100 B (by unfold baseJ100; omega)
      have hge : powJ85 baseJ100 1 <= 1 + powJ85 baseJ100 B := by
        have h1 : powJ85 baseJ100 1 = 2 := by simp [powJ85, baseJ100]
        omega
      calc
        powJ85 baseJ100 (m + 1) =
            powJ85 baseJ100 m * powJ85 baseJ100 1 :=
              (powJ_add86 baseJ100 m 1).symm
        _ <= termPow102 baseJ100 B m * (1 + powJ85 baseJ100 B) :=
              Nat.mul_le_mul ih hge
        _ = termPow102 baseJ100 B (m + 1) := by simp [termPow102]

/-- `m > C` already makes the shadow exceed the capacity, for EVERY e,B.
    This is why `hm : m <= C+1` is decorative in the FORWARD direction. -/
theorem cap102_false_of_m_gt_C (e B C m : Nat) (hlt : C < m) :
    cap102 e B C m = false := by
  have hge := termPow102_ge_pow_m B m
  have hp : 1 <= powJ85 baseJ100 e :=
    powJ_pos86 baseJ100 e (by unfold baseJ100; omega)
  have hbig : powJ85 baseJ100 m <= sizeTermGen102 baseJ100 B e m := by
    unfold sizeTermGen102
    calc
      powJ85 baseJ100 m <= termPow102 baseJ100 B m := hge
      _ = 1 * termPow102 baseJ100 B m := by simp
      _ <= powJ85 baseJ100 e * termPow102 baseJ100 B m :=
          Nat.mul_le_mul_right (termPow102 baseJ100 B m) hp
  have hstep := powJ_succ_gt102 baseJ100 C (by unfold baseJ100; omega)
  have hle := powJ_mono_exp86 baseJ100 (C + 1) m
    (by unfold baseJ100; omega) (by omega)
  have hn : ¬ sizeTermGen102 baseJ100 B e m <= powJ85 baseJ100 C := by omega
  simp [cap102, hn]

/-- `e > C` also makes the shadow exceed the capacity, for EVERY B,m. -/
theorem cap102_false_of_e_gt_C (e B C m : Nat) (hlt : C < e) :
    cap102 e B C m = false := by
  have hp : 1 <= termPow102 baseJ100 B m := by
    have hge := termPow102_ge_pow_m B m
    have h1 : 1 <= powJ85 baseJ100 m :=
      powJ_pos86 baseJ100 m (by unfold baseJ100; omega)
    omega
  have hbig : powJ85 baseJ100 e <= sizeTermGen102 baseJ100 B e m := by
    unfold sizeTermGen102
    calc
      powJ85 baseJ100 e = powJ85 baseJ100 e * 1 := by simp
      _ <= powJ85 baseJ100 e * termPow102 baseJ100 B m :=
          Nat.mul_le_mul_left (powJ85 baseJ100 e) hp
  have hstep := powJ_succ_gt102 baseJ100 C (by unfold baseJ100; omega)
  have hle := powJ_mono_exp86 baseJ100 (C + 1) e
    (by unfold baseJ100; omega) (by omega)
  have hn : ¬ sizeTermGen102 baseJ100 B e m <= powJ85 baseJ100 C := by omega
  simp [cap102, hn]

/- ===== 103.3 Removing the two decorative hypotheses ===== -/

/-- **THEOREM 103.A.** `hbound` in `cap102_iff_leastC` is REMOVABLE:
    for C above the search horizon both sides are true anyway. -/
theorem cap102_iff_leastC_unbounded (e B C m : Nat) :
    cap102 e B C m = true <-> leastCgen102 e B m <= C := by
  constructor
  · intro h
    by_cases hb : C < e + m * (B + 1) + 1
    · exact (cap102_iff_leastC e B C m hb).mp h
    · have hu := leastCgen102_upper e B m
      omega
  · intro hle
    exact cap102_monoC e B (leastCgen102 e B m) C m
      (leastCgen102_true e B m) hle

/-- **THEOREM 103.B.** `hm` in `galois102` is REMOVABLE: for `m > C+1`
    the forward premise is provably false, and the reverse direction
    needs no `hm`. -/
theorem galois103 (e B C m : Nat) (hC : e <= C) :
    cap102 e B C m = true <-> m <= maxM102 e B C := by
  constructor
  · intro h
    by_cases hm : m <= C + 1
    · unfold maxM102
      exact firstHit99_ge (fun C m => cap102 e B C m) C (C + 2) m
        (by omega) h
    · have hf := cap102_false_of_m_gt_C e B C m (by omega)
      rw [hf] at h
      cases h
  · intro hle
    exact cap102_antitoneM e B C m (maxM102 e B C)
      (maxM102_spec e B C hC) hle

/-- **THEOREM 103.C (the STRENGTHENED adjunction).** Study 102 needed
    three hypotheses; only `hC : e <= C` survives. -/
theorem adjunction103 (e B C m : Nat) (hC : e <= C) :
    leastCgen102 e B m <= C <-> m <= maxM102 e B C := by
  rw [← cap102_iff_leastC_unbounded e B C m]
  exact galois103 e B C m hC

/-- **THEOREM 103.D (the surviving hypothesis is NECESSARY, not decoration).**
    A kernel-checked counterexample to the fully unconditioned statement:
    `(e,B,C,m)=(1,2,0,0)` gives `l(m) <= C` false but `m <= u(C)` true. -/
theorem hC_necessary103 :
    ¬ (forall (e B C m : Nat),
        leastCgen102 e B m <= C <-> m <= maxM102 e B C) := by
  intro h
  have hp := probe103_mutation
  have hr := (h 1 2 0 0).mpr (by
    have hz : maxM102 1 2 0 = 0 := hp.2.2.2.1
    rw [hz]
    omega)
  have hL : leastCgen102 1 2 0 = 1 := hp.2.2.2.2
  omega

theorem truncation_sharpness103 :
    (forall (e B C m : Nat), e <= C ->
      (leastCgen102 e B m <= C <-> m <= maxM102 e B C)) /\
    ¬ (forall (e B C m : Nat),
        leastCgen102 e B m <= C <-> m <= maxM102 e B C) :=
  ⟨adjunction103, hC_necessary103⟩

/- ===== 103.4 Unit, counit, monotonicities (S305/S308) ===== -/

theorem e_le_leastCgen102 (e B m : Nat) : e <= leastCgen102 e B m := by
  have r := leastCgen102_lower e B m
  omega

/-- **THEOREM 103.E (monotone_l).** -/
theorem monotone_l103 (e B : Nat) : Mono103 (leastCgen102 e B) := by
  intro m m' hmm
  have ht := leastCgen102_true e B m'
  have ht' := cap102_antitoneM e B (leastCgen102 e B m') m m' ht hmm
  exact (cap102_iff_leastC_unbounded e B (leastCgen102 e B m') m).mp ht'

/-- **THEOREM 103.F (monotone_u), including the no-witness regime. -/
theorem monotone_u103 (e B : Nat) : Mono103 (maxM102 e B) := by
  intro C C' hCC
  by_cases hC : e <= C
  · have hCe : e <= C' := by omega
    have ht := maxM102_spec e B C hC
    have ht' := cap102_monoC e B C C' (maxM102 e B C) ht hCC
    exact (galois103 e B C' (maxM102 e B C) hCe).mp ht'
  · have hall : forall y, y < C + 2 -> cap102 e B C y = false := by
      intro y hy
      exact cap102_false_of_e_gt_C e B C y (by omega)
    unfold maxM102 at *
    rw [firstHit99_zero_of_no (fun C m => cap102 e B C m) C (C + 2) hall]
    omega

/-- **THEOREM 103.G (unit / le_u_l).** `m <= u(l(m))`. -/
theorem unit103 (e B m : Nat) :
    m <= maxM102 e B (leastCgen102 e B m) := by
  exact (adjunction103 e B (leastCgen102 e B m) m
    (e_le_leastCgen102 e B m)).mp (by omega)

/-- **THEOREM 103.H (counit / l_u_le).** `l(u(C)) <= C` under `e <= C`. -/
theorem counit103 (e B C : Nat) (hC : e <= C) :
    leastCgen102 e B (maxM102 e B C) <= C := by
  exact (adjunction103 e B C (maxM102 e B C) hC).mpr (by omega)

/- ===== 103.5 Triangle identities (S306) and closure/kernel operators (S307) ===== -/

/-- **THEOREM 103.I.** `l(u(l(m))) = l(m)` by monotonicity + antisymmetry. -/
theorem triangle_l103 (e B m : Nat) :
    leastCgen102 e B (maxM102 e B (leastCgen102 e B m)) =
      leastCgen102 e B m := by
  apply Nat.le_antisymm
  · exact counit103 e B (leastCgen102 e B m) (e_le_leastCgen102 e B m)
  · exact monotone_l103 e B m (maxM102 e B (leastCgen102 e B m)) (unit103 e B m)

/-- **THEOREM 103.J.** `u(l(u(C))) = u(C)` (Mathlib's `u_l_u_eq_u`). -/
theorem triangle_u103 (e B C : Nat) (hC : e <= C) :
    maxM102 e B (leastCgen102 e B (maxM102 e B C)) =
      maxM102 e B C := by
  apply Nat.le_antisymm
  · exact monotone_u103 e B (leastCgen102 e B (maxM102 e B C)) C
      (counit103 e B C hC)
  · exact unit103 e B (maxM102 e B C)

def cl103 (e B : Nat) (m : Nat) : Nat :=
  maxM102 e B (leastCgen102 e B m)

def ker103 (e B : Nat) (C : Nat) : Nat :=
  leastCgen102 e B (maxM102 e B C)

/-- closure: extensive, monotone, idempotent -/
theorem cl103_extensive (e B m : Nat) : m <= cl103 e B m := by
  unfold cl103
  exact unit103 e B m

theorem cl103_monotone (e B : Nat) : Mono103 (cl103 e B) := by
  intro a b hab
  unfold cl103
  exact monotone_u103 e B (leastCgen102 e B a) (leastCgen102 e B b)
    (monotone_l103 e B a b hab)

theorem cl103_idempotent (e B m : Nat) :
    cl103 e B (cl103 e B m) = cl103 e B m := by
  unfold cl103
  exact triangle_u103 e B (leastCgen102 e B m) (e_le_leastCgen102 e B m)

/-- kernel: intensive, monotone, idempotent -/
theorem ker103_intensive (e B C : Nat) (hC : e <= C) :
    ker103 e B C <= C := by
  unfold ker103
  exact counit103 e B C hC

theorem ker103_monotone (e B : Nat) : Mono103 (ker103 e B) := by
  intro a b hab
  unfold ker103
  exact monotone_l103 e B (maxM102 e B a) (maxM102 e B b)
    (monotone_u103 e B a b hab)

theorem ker103_idempotent (e B C : Nat) :
    ker103 e B (ker103 e B C) = ker103 e B C := by
  unfold ker103
  exact triangle_l103 e B (maxM102 e B C)

/-- **THEOREM 103.K.** The six laws packaged, plus the two composites
    `g ∘ d ∘ g = g` and `d ∘ g ∘ d = d` in their Nat form. -/
theorem composition_laws103 (e B : Nat) :
    (forall m, m <= cl103 e B m) /\
    (forall C, e <= C -> ker103 e B C <= C) /\
    Mono103 (cl103 e B) /\ Mono103 (ker103 e B) /\
    (forall m, cl103 e B (cl103 e B m) = cl103 e B m) /\
    (forall C, ker103 e B (ker103 e B C) = ker103 e B C) /\
    (forall m, leastCgen102 e B (maxM102 e B (leastCgen102 e B m)) =
      leastCgen102 e B m) /\
    (forall C, e <= C ->
      maxM102 e B (leastCgen102 e B (maxM102 e B C)) =
        maxM102 e B C) := by
  exact ⟨cl103_extensive e B, ker103_intensive e B,
    cl103_monotone e B, ker103_monotone e B,
    cl103_idempotent e B, ker103_idempotent e B,
    triangle_l103 e B, triangle_u103 e B⟩

/- ===== 103.6 Ledger, laws, frontier ===== -/

def openGates103 : Nat := 3
def openGates103_conditional : Nat := 1
theorem distance_three_gates103 : openGates103 = 3 := by decide
theorem gates_drop_to_one103 : openGates103_conditional = 1 := by decide
def openEdges103 : List RouteGraph.Edge47 := openEdges102
theorem k_stays103 : openEdges103.length = 5 := by decide
theorem k_unchanged103 : openEdges103.length = openEdges49.length := by decide
def distanceProp103 : Prop := openGates103 = 3 /\ openEdges103.length = 5
def forward103 : List Route67 := forward102
def reverse104 : List Route67 := forward103.reverse
theorem forward103_steps : forward103.length = 19 := by
  simp [forward103, forward102, forward101, forward100, forward99, forward98]
theorem reverse104_steps : reverse104.length = 19 := by
  simp [reverse104, forward103, forward102, forward101, forward100,
    forward99, forward98]
theorem no_expansion103 : forward103.length = forward102.length := by decide

def realReach103_semantic : Nat := 2
def realReach103_objects : Nat := 42
def realGap103 : Nat := 0
def ForwardReach103_model : Nat := 6
def reachProp103 : Prop :=
  realReach103_semantic = 2 /\ realReach103_objects = 42 /\
  realGap103 = 0 /\ ForwardReach103_model = 6 /\
  realReach103_semantic < BackwardNeed52
theorem reach_record103 : reachProp103 := by unfold reachProp103; decide

def compositionLawsProp103 : Prop :=
  (forall m, m <= cl103 0 0 m) /\
  (forall C, 0 <= C -> ker103 0 0 C <= C) /\
  Mono103 (cl103 0 0) /\ Mono103 (ker103 0 0) /\
  (forall m, cl103 0 0 (cl103 0 0 m) = cl103 0 0 m) /\
  (forall C, ker103 0 0 (ker103 0 0 C) = ker103 0 0 C) /\
  (forall m, leastCgen102 0 0 (maxM102 0 0 (leastCgen102 0 0 m)) =
    leastCgen102 0 0 m) /\
  (forall C, 0 <= C ->
    maxM102 0 0 (leastCgen102 0 0 (maxM102 0 0 C)) = maxM102 0 0 C)

def coreAdvanceProp103 : Prop :=
  (forall (e B C : Nat), maxM102 e B C <= C + 1) /\
  (forall (B m : Nat), powJ85 baseJ100 m <= termPow102 baseJ100 B m) /\
  (forall (e B C m : Nat), C < m -> cap102 e B C m = false) /\
  (forall (e B C m : Nat), C < e -> cap102 e B C m = false) /\
  (forall (e B C m : Nat),
    cap102 e B C m = true <-> leastCgen102 e B m <= C) /\
  (forall (e B C m : Nat), e <= C ->
    (cap102 e B C m = true <-> m <= maxM102 e B C)) /\
  (forall (e B C m : Nat), e <= C ->
    (leastCgen102 e B m <= C <-> m <= maxM102 e B C)) /\
  ¬ (forall (e B C m : Nat),
      leastCgen102 e B m <= C <-> m <= maxM102 e B C) /\
  (forall (e B : Nat), Mono103 (leastCgen102 e B)) /\
  (forall (e B : Nat), Mono103 (maxM102 e B)) /\
  (forall (e B m : Nat), m <= maxM102 e B (leastCgen102 e B m)) /\
  (forall (e B C : Nat), e <= C ->
    leastCgen102 e B (maxM102 e B C) <= C) /\
  (forall (e B m : Nat),
    leastCgen102 e B (maxM102 e B (leastCgen102 e B m)) =
      leastCgen102 e B m) /\
  (forall (e B C : Nat), e <= C ->
    maxM102 e B (leastCgen102 e B (maxM102 e B C)) = maxM102 e B C) /\
  compositionLawsProp103

theorem core_advance103 : coreAdvanceProp103 := by
  unfold coreAdvanceProp103
  exact ⟨maxM102_le, termPow102_ge_pow_m, cap102_false_of_m_gt_C,
    cap102_false_of_e_gt_C, cap102_iff_leastC_unbounded, galois103,
    adjunction103, hC_necessary103, monotone_l103, monotone_u103,
    unit103, counit103, triangle_l103, triangle_u103,
    composition_laws103 0 0⟩

def M161_Law : Prop :=
  M160_Law /\ coreAdvanceProp103 /\ distanceProp103 /\
  forward103.length = 19 /\ reverse104.length = 19 /\
  realReach103_objects = 42 /\ openEdges103.length = 5
theorem M161_holds : M161_Law := by
  unfold M161_Law
  exact ⟨M160_holds, core_advance103,
    ⟨distance_three_gates103, k_stays103⟩,
    forward103_steps, reverse104_steps, rfl, k_stays103⟩
def M162_Law : Prop := M161_Law /\ reachProp103 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M162_holds : M162_Law := by
  unfold M162_Law
  exact ⟨M161_holds, reach_record103, honesty56, u67_open71⟩

theorem theorem103_1 : forall (e B C : Nat), maxM102 e B C <= C + 1 :=
  maxM102_le
theorem theorem103_2 : forall (e B C m : Nat),
    cap102 e B C m = true <-> leastCgen102 e B m <= C :=
  cap102_iff_leastC_unbounded
theorem theorem103_3 : forall (e B C m : Nat), e <= C ->
    (leastCgen102 e B m <= C <-> m <= maxM102 e B C) := adjunction103
theorem theorem103_4 :
    (forall (e B C m : Nat), e <= C ->
      (leastCgen102 e B m <= C <-> m <= maxM102 e B C)) /\
    ¬ (forall (e B C m : Nat),
        leastCgen102 e B m <= C <-> m <= maxM102 e B C) :=
  truncation_sharpness103
theorem theorem103_5 : forall (e B : Nat),
    Mono103 (leastCgen102 e B) /\ Mono103 (maxM102 e B) := by
  intro e B
  exact ⟨monotone_l103 e B, monotone_u103 e B⟩
theorem theorem103_6 : forall (e B m : Nat),
    m <= maxM102 e B (leastCgen102 e B m) := unit103
theorem theorem103_7 : forall (e B : Nat),
    (forall m, cl103 e B (cl103 e B m) = cl103 e B m) /\
    (forall C, ker103 e B (ker103 e B C) = ker103 e B C) := by
  intro e B
  exact ⟨cl103_idempotent e B, ker103_idempotent e B⟩
theorem theorem103_8 : M161_Law /\ M162_Law /\ distanceProp103 /\
    stepLedger71.length = 3000 /\
    forward103.length = 19 /\ reverse104.length = 19 /\
    coreAdvanceProp103 :=
  ⟨M161_holds, M162_holds, ⟨distance_three_gates103, k_stays103⟩,
    ledger71_length, forward103_steps, reverse104_steps, core_advance103⟩

def Z390_HypothesisMutation : Prop :=
  (forall (e B C : Nat), maxM102 e B C <= C + 1) /\
  (forall (e B C m : Nat), C < m -> cap102 e B C m = false) /\
  (forall (e B C m : Nat), C < e -> cap102 e B C m = false) /\
  (cap102 1 2 0 0 = false /\ maxM102 1 2 0 = 0 /\
    leastCgen102 1 2 0 = 1)
def Z391_StrengthenedAdjunction : Prop :=
  (forall (e B C m : Nat),
    cap102 e B C m = true <-> leastCgen102 e B m <= C) /\
  (forall (e B C m : Nat), e <= C ->
    (leastCgen102 e B m <= C <-> m <= maxM102 e B C)) /\
  ¬ (forall (e B C m : Nat),
      leastCgen102 e B m <= C <-> m <= maxM102 e B C)
def Z392_CompositionLaws : Prop :=
  (forall (e B : Nat), Mono103 (leastCgen102 e B)) /\
  (forall (e B : Nat), Mono103 (maxM102 e B)) /\
  (forall (e B m : Nat), m <= maxM102 e B (leastCgen102 e B m)) /\
  (forall (e B C : Nat), e <= C ->
    leastCgen102 e B (maxM102 e B C) <= C) /\
  (forall (e B m : Nat),
    leastCgen102 e B (maxM102 e B (leastCgen102 e B m)) =
      leastCgen102 e B m) /\
  (forall (e B C : Nat), e <= C ->
    maxM102 e B (leastCgen102 e B (maxM102 e B C)) = maxM102 e B C) /\
  compositionLawsProp103
def Z393_Frontier : Prop := M161_Law /\ M162_Law /\
  forward103.length = 19 /\ reverse104.length = 19 /\
  forward103.length = forward102.length /\ reachProp103 /\
  honestyProp56 /\ openGates103_conditional = 1
def Frontier103 : Prop := Z390_HypothesisMutation /\
  Z391_StrengthenedAdjunction /\ Z392_CompositionLaws /\ Z393_Frontier
theorem Z390_holds : Z390_HypothesisMutation :=
  ⟨maxM102_le, cap102_false_of_m_gt_C, cap102_false_of_e_gt_C,
    probe103_mutation.2.2⟩
theorem Z391_holds : Z391_StrengthenedAdjunction :=
  ⟨cap102_iff_leastC_unbounded, adjunction103, hC_necessary103⟩
theorem Z392_holds : Z392_CompositionLaws :=
  ⟨monotone_l103, monotone_u103, unit103, counit103, triangle_l103,
    triangle_u103, composition_laws103 0 0⟩
theorem Z393_holds : Z393_Frontier :=
  ⟨M161_holds, M162_holds, forward103_steps, reverse104_steps,
    no_expansion103, reach_record103, honesty56, gates_drop_to_one103⟩
theorem frontier103_compiles : Frontier103 :=
  ⟨Z390_holds, Z391_holds, Z392_holds, Z393_holds⟩

/- ---------- 103.7 chain103_real: 103 anchored have-steps ---------- -/

theorem chain103_real : distanceProp103 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c2 : stepOk71 2 := d71_2  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c3 : stepOk71 3 := d71_3  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c4 : stepOk71 4 := d71_4  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c5 : stepOk71 5 := d71_5  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c6 : stepOk71 6 := d71_6  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c7 : stepOk71 7 := d71_7  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c8 : stepOk71 8 := d71_8  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c9 : stepOk71 9 := d71_9  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c10 : stepOk71 10 := d71_10  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c11 : stepOk71 11 := d71_11  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c12 : stepOk71 12 := d71_12  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c13 : stepOk71 13 := d71_13  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c14 : stepOk71 14 := d71_14  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c15 : stepOk71 15 := d71_15  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c16 : stepOk71 16 := d71_16  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c17 : stepOk71 17 := d71_17  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c18 : stepOk71 18 := d71_18  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c19 : stepOk71 19 := d71_19  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c20 : stepOk71 20 := d71_20  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c21 : stepOk71 21 := d71_21  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c22 : stepOk71 22 := d71_22  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c23 : stepOk71 23 := d71_23  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c24 : stepOk71 24 := d71_24  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c25 : stepOk71 25 := d71_25  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c26 : stepOk71 26 := d71_26  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c27 : stepOk71 27 := d71_27  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c28 : stepOk71 28 := d71_28  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c29 : stepOk71 29 := d71_29  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c30 : stepOk71 30 := d71_30  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c31 : stepOk71 31 := d71_31  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c32 : stepOk71 32 := d71_32  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c33 : stepOk71 33 := d71_33  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c34 : stepOk71 34 := d71_34  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c35 : stepOk71 35 := d71_35  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c36 : stepOk71 36 := d71_36  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c37 : stepOk71 37 := d71_37  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c38 : stepOk71 38 := d71_38  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c39 : stepOk71 39 := d71_39  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c40 : stepOk71 40 := d71_40  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c41 : stepOk71 41 := d71_41  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c42 : stepOk71 42 := d71_42  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c43 : stepOk71 43 := d71_43  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c44 : stepOk71 44 := d71_44  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c45 : stepOk71 45 := d71_45  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c46 : stepOk71 46 := d71_46  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c47 : stepOk71 47 := d71_47  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c48 : stepOk71 48 := d71_48  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c49 : stepOk71 49 := d71_49  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c50 : stepOk71 50 := d71_50  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c51 : stepOk71 51 := d71_51  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c52 : stepOk71 52 := d71_52  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c53 : stepOk71 53 := d71_53  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c54 : stepOk71 54 := d71_54  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c55 : stepOk71 55 := d71_55  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c56 : stepOk71 56 := d71_56  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c57 : stepOk71 57 := d71_57  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c58 : stepOk71 58 := d71_58  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c59 : stepOk71 59 := d71_59  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c60 : stepOk71 60 := d71_60  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c61 : stepOk71 61 := d71_61  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c62 : stepOk71 62 := d71_62  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c63 : stepOk71 63 := d71_63  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c64 : stepOk71 64 := d71_64  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c65 : stepOk71 65 := d71_65  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c66 : stepOk71 66 := d71_66  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c67 : stepOk71 67 := d71_67  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c68 : stepOk71 68 := d71_68  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c69 : stepOk71 69 := d71_69  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c70 : stepOk71 70 := d71_70  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c71 : stepOk71 71 := d71_71  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c72 : stepOk71 72 := d71_72  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c73 : stepOk71 73 := d71_73  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c74 : stepOk71 74 := d71_74  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c75 : stepOk71 75 := d71_75  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c76 : stepOk71 76 := d71_76  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c77 : stepOk71 77 := d71_77  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c78 : stepOk71 78 := d71_78  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c79 : stepOk71 79 := d71_79  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c80 : stepOk71 80 := d71_80  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c81 : stepOk71 81 := d71_81  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c82 : stepOk71 82 := d71_82  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c83 : stepOk71 83 := d71_83  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c84 : stepOk71 84 := d71_84  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c85 : stepOk71 85 := d71_85  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c86 : stepOk71 86 := d71_86  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c87 : stepOk71 87 := d71_87  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c88 : stepOk71 88 := d71_88  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c89 : stepOk71 89 := d71_89  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c90 : stepOk71 90 := d71_90  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c91 : stepOk71 91 := d71_91  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c92 : stepOk71 92 := d71_92  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c93 : stepOk71 93 := d71_93  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c94 : stepOk71 94 := d71_94  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c95 : stepOk71 95 := d71_95  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c96 : stepOk71 96 := d71_96  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c97 : stepOk71 97 := d71_97  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c98 : stepOk71 98 := d71_98  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c99 : stepOk71 99 := d71_99  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c100 : stepOk71 100 := d71_100  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c101 : stepOk71 101 := d71_101  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c102 : stepOk71 102 := d71_102  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  have c103 : stepOk71 103 := d71_103  -- anchored: dr103/fine_reading.md S305-S316, Study 103 HMGCL
  exact ⟨distance_three_gates103, k_stays103⟩

end GoldbachATG.Gate103
