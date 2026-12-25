/-
  PathInjection142.lean — Deep Study 142.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET, and NO new LAYER. Study 141 identified
  the exact missing finite input: the endpoint-domination /
  pointwise path-injection lemma `Enter_d <= E_d` (equivalently
  `Loss_d <= L_d` by the exchange law). Study 141 did NOT prove it
  and made its paired decomposition CONDITIONAL. This round supplies
  the missing proof, on the SAME objects, and thereby makes the
  paired decomposition UNCONDITIONAL. It is a real induction over
  the 0/1 window word, not a new identity plus an ambiguous vector.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 12
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 12 successful
  full-text BODY reads / 16 attempts): see dr142/fine_reading.md
  A1-A12, B1-B12, sections C-E. Key ones, verbatim:
    * MathWorld DEC (BODY): "The identity d_{k+1} d_k = 0 follows
      from the fact that the boundary of a boundary is zero."
    * Flow decomposition (BODY): "内部有向环可以携带流，却既不从源
      带出新货物，也不向汇增加净值；所以流值只由源汇路径系数之和
      决定。"
    * Proof Mining (BODY): "Proof mining is the logical analysis of
      mathematical proofs in order to extract explicit quantitative
      information."
    * Finite means, infinite evolution (BODY): "A finite computation
      ending in a halting configuration witnesses termination.
      Continued execution, by itself, establishes only that the
      machine has not halted yet; it does not certify that the
      computation will continue forever."

  HONESTY: this file is registered as a Lake root and committed
  locally. GitHub Actions CI is UNAVAILABLE in this round's
  environment; see the mainline chapter 142.6 for the exact,
  measured channel diagnosis, which CORRECTS three claims of
  Study 141. No theorem here is claimed to have been compiler-
  verified by an Actions run this round.
-/
import GoldbachATG.ExchangeLaw141
import GoldbachATG.Progress

namespace GoldbachATG.PathInjection142

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.Progress
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141

/- ===== 142.A THE ABSTRACT 0/1 WORD SCAN ===== -/

/-- Number of 1-to-0 transitions in the first d edges of a word.
    Structurally recursive on d ONLY (single-argument structural
    recursion discipline); purely additive index shifts. -/
def downCount142 (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => downCount142 f d +
      (if f d = 1 ∧ f (d + 1) = 0 then 1 else 0)

/-- Number of 0-to-1 transitions in the first d edges of a word. -/
def upCount142 (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => upCount142 f d +
      (if f d = 0 ∧ f (d + 1) = 1 then 1 else 0)

/-- **HEADLINE 142.A (EXACT SCAN BALANCE).** For EVERY 0/1 word f
    (the hypothesis `hf` says every value is 0 or 1) and EVERY d:
      `up(f,d) + [f 0 = 1] = down(f,d) + [f d = 1]`.
    All coefficients are the EXPLICIT CONSTANT 1, the statement is
    subtraction-free, and the proof is a real induction on d with
    an atomic four-way split of the last edge. This is the finite
    boundary-of-a-boundary identity on a two-state path, NOT an
    analytic input. -/
theorem scan_balance142 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    upCount142 f d + (if f 0 = 1 then 1 else 0) =
      downCount142 f d + (if f d = 1 then 1 else 0) := by
  induction d with
  | zero => simp [upCount142, downCount142]
  | succ d ih =>
      simp only [upCount142, downCount142]
      have hd := hf d
      have hd1 := hf (d + 1)
      by_cases h0 : f d = 0
      · by_cases h1 : f (d + 1) = 0
        · simp [h0, h1] at ih ⊢ <;> omega
        · have h1' : f (d + 1) = 1 := by omega
          simp [h0, h1, h1'] at ih ⊢ <;> omega
      · have h0' : f d = 1 := by omega
        by_cases h1 : f (d + 1) = 0
        · simp [h0, h0', h1] at ih ⊢ <;> omega
        · have h1' : f (d + 1) = 1 := by omega
          simp [h0, h0', h1, h1'] at ih ⊢ <;> omega

/-- **HEADLINE 142.B (THE POINTWISE DOWN-INJECTION).** For EVERY
    0/1 word and EVERY d, the endpoint-loss indicator
    `[f 0 = 1 ∧ f d = 0]` is at most the number of 1-to-0
    transitions: an endpoint drop forces at least one down edge.
    Real induction on d; the succ step either uses the induction
    hypothesis (last edge not a drop) or the explicit last drop. -/
theorem down_endpoint142 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    (if f 0 = 1 ∧ f d = 0 then 1 else 0) ≤ downCount142 f d := by
  by_cases hf0 : f 0 = 1
  · induction d with
    | zero => simp [downCount142, hf0]
    | succ d ih =>
        simp only [downCount142]
        have hd := hf d
        have hd1 := hf (d + 1)
        by_cases h0 : f d = 0
        · by_cases h1 : f (d + 1) = 0
          · simp [hf0, h0, h1] at ih ⊢ <;> omega
          · have h1' : f (d + 1) = 1 := by omega
            simp [hf0, h0, h1, h1'] at ih ⊢ <;> omega
        · have h0' : f d = 1 := by omega
          by_cases h1 : f (d + 1) = 0
          · simp [hf0, h0, h0', h1] at ih ⊢ <;> omega
          · have h1' : f (d + 1) = 1 := by omega
            simp [hf0, h0, h0', h1, h1'] at ih ⊢ <;> omega
  · have hf0' : f 0 = 0 := by have h := hf 0; omega
    simp [hf0, hf0']

/-- **HEADLINE 142.C (THE POINTWISE UP-INJECTION).** Symmetric
    statement for 0-to-1 transitions; the endpoint-enter indicator
    `[f 0 = 0 ∧ f d = 1]` is at most the number of up edges. Same
    real induction, no classical logic, no subtraction. -/
theorem up_endpoint142 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    (if f 0 = 0 ∧ f d = 1 then 1 else 0) ≤ upCount142 f d := by
  by_cases hf0 : f 0 = 0
  · induction d with
    | zero => simp [upCount142, hf0]
    | succ d ih =>
        simp only [upCount142]
        have hd := hf d
        have hd1 := hf (d + 1)
        by_cases h0 : f d = 0
        · by_cases h1 : f (d + 1) = 0
          · simp [hf0, h0, h1] at ih ⊢ <;> omega
          · have h1' : f (d + 1) = 1 := by omega
            simp [hf0, h0, h1, h1'] at ih ⊢ <;> omega
        · have h0' : f d = 1 := by omega
          by_cases h1 : f (d + 1) = 0
          · simp [hf0, h0, h0', h1] at ih ⊢ <;> omega
          · have h1' : f (d + 1) = 1 := by omega
            simp [hf0, h0, h0', h1, h1'] at ih ⊢ <;> omega
  · have hf0' : f 0 = 1 := by have h := hf 0; omega
    simp [hf0, hf0']

/- ===== 142.D TRANSFER TO THE CORPUS WINDOW WORD ===== -/

/-- The 0/1 window word of fibre q along the k-axis:
    `s_j = apTailProd137 z q (k+j) n`. NOT a new layer: it is only
    a name for the 137 product already used by 140 and 141. -/
def trajBit142 (z q k n : Nat) : Nat → Nat :=
  fun j => apTailProd137 z q (k + j) n

/-- Sum over fibres q <= t of the down-transition count of the
    window word (prime-leg fibres only). Structurally recursive
    on t ONLY. -/
def downMass142 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => downMass142 z k n d t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 then
          downCount142 (trajBit142 z (t + 1) k n) d else 0)

/-- The last-edge down mass: sum over fibres of
    `[s_d = 1 ∧ s_{d+1} = 0]`. Structurally recursive on t ONLY. -/
def downPoint142 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => downPoint142 z k n d t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          trajBit142 z (t + 1) k n d = 1 ∧
          trajBit142 z (t + 1) k n (d + 1) = 0 then 1 else 0)

/-- The d-succ equation for the fibre mass. Real induction on t,
    using the definitional equation of `downCount142`. -/
theorem downMass_succ142 (z k n d t : Nat) :
    downMass142 z k n (d + 1) t =
      downMass142 z k n d t + downPoint142 z k n d t := by
  induction t with
  | zero => simp [downMass142, downPoint142]
  | succ t ih =>
      simp only [downMass142, downPoint142]
      have hc : downCount142 (trajBit142 z (t + 1) k n) (d + 1) =
          downCount142 (trajBit142 z (t + 1) k n) d +
            (if trajBit142 z (t + 1) k n d = 1 ∧
                trajBit142 z (t + 1) k n (d + 1) = 0 then 1 else 0) := rfl
      by_cases hbq : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · simp [hbq, ho, hc] at ih ⊢ <;> omega
        · simp [hbq, ho] at ih ⊢ <;> omega
      · simp [hbq] at ih ⊢ <;> omega

/-- **POINTWISE BIT TRANSFER (n >= 1).** For n = m+1, on a single
    fibre the trajectory indicator `[s_d = 1 ∧ s_{d+1} = 0]`
    EQUALS the `leaveCorr137` indicator at index k+d:
    `[prod(k+d,n)=1 ∧ apTail(k+d+n)=0]`. Proof from the exact
    137 relations `prod_succ137` and `prod_split137` (giving
    `prod(k+d,n)*apTail(k+d+n) = apTail(k+d)*prod(k+d+1,n)`),
    the 0/1 bounds `apTail_le_one136` / `apTailProd_le_one137`,
    and an atomic case split. NO Mathlib, NO choice, NO subtraction
    in the statement. -/
theorem point_leave_bit142 (z q k d m : Nat) :
    (if apTailProd137 z q (k + d) (m + 1) = 1 ∧
        apTailProd137 z q (k + d + 1) (m + 1) = 0 then 1 else 0) =
    (if apTailProd137 z q (k + d) (m + 1) = 1 ∧
        apTail136 z q ((k + d) + (m + 1)) = 0 then 1 else 0) := by
  have hs := prod_succ137 z q (k + d) (m + 1)
  have hp := prod_split137 z q (k + d) (m + 1)
  have hrel : apTailProd137 z q (k + d) (m + 1) *
        apTail136 z q ((k + d) + (m + 1)) =
      apTail136 z q (k + d) * apTailProd137 z q (k + d + 1) (m + 1) := by
    rw [← hs, hp]
  have hfirst : apTailProd137 z q (k + d) (m + 1) = 1 →
      apTail136 z q (k + d) = 1 := by
    intro hs1
    have hp' := prod_split137 z q (k + d) m
    have ha := apTail_le_one136 z q (k + d)
    by_cases ha0 : apTail136 z q (k + d) = 0
    · simp [ha0] at hp'
      omega
    · omega
  have hS := apTailProd_le_one137 z q (k + d) (m + 1)
  have hT := apTailProd_le_one137 z q (k + d + 1) (m + 1)
  have hU := apTail_le_one136 z q ((k + d) + (m + 1))
  by_cases hs1 : apTailProd137 z q (k + d) (m + 1) = 1
  · have ha1 := hfirst hs1
    by_cases ht1 : apTailProd137 z q (k + d + 1) (m + 1) = 1
    · simp [hs1, ht1, ha1] at hrel ⊢ <;> omega
    · have ht0 : apTailProd137 z q (k + d + 1) (m + 1) = 0 := by omega
      simp [hs1, ht0, ha1] at hrel ⊢ <;> omega
  · have hs0 : apTailProd137 z q (k + d) (m + 1) = 0 := by omega
    simp [hs1, hs0]

/-- **142.D' (FIBRE SUM OF THE POINTWISE TRANSFER).** For n >= 1,
    the down-transition mass over the first t fibres at edge d
    EQUALS `leaveCorr137 z (k+d) n t`. Real induction on t; the
    succ step is `point_leave_bit142` plus the induction hypothesis. -/
theorem downPoint_eq_leave142 (z k n d t : Nat) (hn : 1 ≤ n) :
    downPoint142 z k n d t = leaveCorr137 z (k + d) n t := by
  cases n with
  | zero => omega
  | succ m =>
      induction t with
      | zero => rfl
      | succ t ih =>
          simp only [downPoint142, leaveCorr137]
          change downPoint142 z k (m + 1) d t +
              (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
                  apTailProd137 z (t + 1) (k + d) (m + 1) = 1 ∧
                  apTailProd137 z (t + 1) (k + (d + 1)) (m + 1) = 0 then 1 else 0) =
            leaveCorr137 z (k + d) (m + 1) t +
              (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
                  apTailProd137 z (t + 1) (k + d) (m + 1) = 1 ∧
                  apTail136 z (t + 1) (k + d + (m + 1)) = 0 then 1 else 0)
          have hp := point_leave_bit142 z (t + 1) k d m
          have hp' :
              (if apTailProd137 z (t + 1) (k + d) (m + 1) = 1 ∧
                  apTailProd137 z (t + 1) (k + (d + 1)) (m + 1) = 0 then 1 else 0) =
                (if apTailProd137 z (t + 1) (k + d) (m + 1) = 1 ∧
                    apTail136 z (t + 1) (k + d + (m + 1)) = 0 then 1 else 0) := by
            have hidx : k + d + 1 = k + (d + 1) := by omega
            simpa [hidx] using hp
          by_cases hbq : CoreAttack112.primeB (t + 1) = true
          · by_cases ho : (t + 1) % 2 = 1
            · simp [hbq, ho] at ih ⊢
              rw [hp']
              omega
            · simp [hbq, ho] at ih ⊢ <;> omega
          · simp [hbq] at ih ⊢ <;> omega

/-- **142.D'' (EXCHANGE OF THE TWO FINITE SUMS).** For n >= 1 the
    fibre-mass of down transitions IS the d-step leave total:
    `downMass142 z k n d t = leaveSum140 z k n t d`. Real induction
    on d using `downMass_succ142`, `leaveSum_succ140` and
    `downPoint_eq_leave142`. -/
theorem downMass_eq_leaveSum142 (z k n t d : Nat) (hn : 1 ≤ n) :
    downMass142 z k n d t = leaveSum140 z k n t d := by
  induction d with
  | zero =>
      induction t with
      | zero => rfl
      | succ t ih =>
          simp [downMass142, downCount142, leaveSum140] at ih ⊢
          omega
  | succ d ih =>
      have hs := downMass_succ142 z k n d t
      have hl := leaveSum_succ140 z k n t d
      have hp := downPoint_eq_leave142 z k n d t hn
      rw [hs, hl, hp]
      omega

/-- **142.E (ENDPOINT LOSS <= TRANSITION MASS).** The exact corpus
    form of `down_endpoint142` summed over fibres: for EVERY
    z,k,n,d,t, `bilinLoss140 <= downMass142`. Real induction on t;
    at each fibre the abstract down-injection applies to the window
    word, whose 0/1 bound is `apTailProd_le_one137`. -/
theorem bilinLoss_le_downMass142 (z k n d t : Nat) :
    bilinLoss140 z k n d t ≤ downMass142 z k n d t := by
  induction t with
  | zero => exact Nat.le_refl _
  | succ t ih =>
      simp only [bilinLoss140, downMass142]
      have hf : ∀ j, trajBit142 z (t + 1) k n j ≤ 1 := by
        intro j
        exact apTailProd_le_one137 z (t + 1) (k + j) n
      have hd := down_endpoint142 (trajBit142 z (t + 1) k n) hf d
      have hd' :
          (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
              apTailProd137 z (t + 1) k n = 1 ∧
              apTailProd137 z (t + 1) (k + d) n = 0 then 1 else 0) ≤
            downCount142 (trajBit142 z (t + 1) k n) d := by
        by_cases hbq : CoreAttack112.primeB (t + 1) = true
        · by_cases ho : (t + 1) % 2 = 1
          · simp [hbq, ho, trajBit142] at hd ⊢
            exact hd
          · simp [hbq, ho]
        · simp [hbq]
      by_cases hbq : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · simp [hbq, ho] at ih hd' ⊢
          omega
        · simp [hbq, ho] at ih ⊢ <;> omega
      · simp [hbq] at ih ⊢ <;> omega

/-- At n=0 the endpoint loss vanishes: `apTailProd137 _ _ _ 0 = 1`
    identically, so the "first window not fully prime" case is empty. -/
theorem bilinLoss_zero142 (z k d t : Nat) :
    bilinLoss140 z k 0 d t = 0 := by
  induction t with
  | zero => rfl
  | succ t ih => simp [bilinLoss140, apTailProd137] at ih ⊢ <;> omega

/-- At n=0 the endpoint enter vanishes for the same reason. -/
theorem bilinEnter_zero142 (z k d t : Nat) :
    bilinEnter140 z k 0 d t = 0 := by
  induction t with
  | zero => rfl
  | succ t ih => simp [bilinEnter140, apTailProd137] at ih ⊢ <;> omega

/- ===== 142.F HEADLINE: THE INJECTION AND THE UNCONDITIONAL DECOMPOSITION ===== -/

/-- **HEADLINE 142.F (ENDPOINT DOMINATION, UNCONDITIONAL).** For
    EVERY z,k,n,t,d:
      `Enter_d <= E_d`  and  `Loss_d <= L_d`.
    For n >= 1 this is the pointwise path-injection lemma supplied
    by 142.A-142.E; for n=0 both endpoint masses vanish. The ENTER
    half follows from the LOSS half by the exact exchange law
    `E_d + Loss_d = L_d + Enter_d` of 141.A (a linear consequence,
    independently certified in dr142/check.py section (7)). NO new
    layer, NO analytic input, NO bound on the target. -/
theorem endpoint_domination142 (z k n t d : Nat) :
    bilinEnter140 z k n d t ≤ enterSum140 z k n t d ∧
      bilinLoss140 z k n d t ≤ leaveSum140 z k n t d := by
  cases n with
  | zero =>
      constructor
      · simp [bilinEnter_zero142]
      · simp [bilinLoss_zero142]
  | succ m =>
      constructor
      · have hx := exchange_law141 z k (m + 1) t d
        have h1 := bilinLoss_le_downMass142 z k (m + 1) d t
        have heq := downMass_eq_leaveSum142 z k (m + 1) t d (by omega)
        rw [heq] at h1
        omega
      · have h1 := bilinLoss_le_downMass142 z k (m + 1) d t
        have heq := downMass_eq_leaveSum142 z k (m + 1) t d (by omega)
        rw [heq] at h1
        exact h1

/-- **HEADLINE 142.G (UNCONDITIONAL PAIRED DECOMPOSITION).** The
    conditional `paired_decomposition141` of Study 141 is now a
    theorem with NO hypotheses:
      `E_d = Enter_d + R_d`,  `L_d = Loss_d + R_d`,
    with explicit constant 1 on all terms and
    `R_d = roundTrip141 z k n t d`. This closes the finite half of
    141's two-layered gap. It is NOT the analytic control of R_d
    and NOT a bound ON THE TARGET. -/
theorem paired_decomposition_unconditional142 (z k n t d : Nat) :
    enterSum140 z k n t d =
        bilinEnter140 z k n d t + roundTrip141 z k n t d ∧
      leaveSum140 z k n t d =
        bilinLoss140 z k n d t + roundTrip141 z k n t d := by
  have hd := endpoint_domination142 z k n t d
  exact paired_decomposition141 z k n t d hd.1 hd.2

/-- The round-trip remainder is well defined from BOTH sides,
    now unconditionally. -/
theorem round_trip_well_defined_unconditional142 (z k n t d : Nat) :
    roundTrip141 z k n t d =
      leaveSum140 z k n t d - bilinLoss140 z k n d t := by
  have hd := endpoint_domination142 z k n t d
  exact round_trip_well_defined141 z k n t d hd.1 hd.2

/-- **142.H (THE SURVIVING DISCRIMINATING WITNESS).** The new
    domination theorem does NOT make the endpoint split determine
    R_d: the kernel-certified 141.E witness is retained verbatim.
    This is a TRUE COUNTEREXAMPLE TO AN ESTIMATE FAMILY, not a
    refutation of the conjecture. -/
theorem witness_survives142 :
    roundTrip141 3 4 3 105 2 ≠ roundTrip141 3 7 3 105 2 ∧
    bilin140 3 4 3 2 105 = bilin140 3 7 3 2 105 ∧
    bilinEnter140 3 4 3 2 105 = bilinEnter140 3 7 3 2 105 ∧
    bilinLoss140 3 4 3 2 105 = bilinLoss140 3 7 3 2 105 := by
  native_decide

/- ===== 142.I FRONTIER AND KERNEL CERTIFICATES ===== -/

def Frontier142 : Prop :=
  (∀ z k n t d, bilinEnter140 z k n d t ≤ enterSum140 z k n t d ∧
      bilinLoss140 z k n d t ≤ leaveSum140 z k n t d) ∧
  (∀ z k n t d, enterSum140 z k n t d =
      bilinEnter140 z k n d t + roundTrip141 z k n t d ∧
      leaveSum140 z k n t d =
        bilinLoss140 z k n d t + roundTrip141 z k n t d) ∧
  (∀ z k n t d, roundTrip141 z k n t d =
      leaveSum140 z k n t d - bilinLoss140 z k n d t) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      upCount142 f d + (if f 0 = 1 then 1 else 0) =
        downCount142 f d + (if f d = 1 then 1 else 0)) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      (if f 0 = 1 ∧ f d = 0 then 1 else 0) ≤ downCount142 f d) ∧
  (roundTrip141 3 4 3 105 2 ≠ roundTrip141 3 7 3 105 2) ∧
  Frontier141 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier142_compiles : Frontier142 := by
  exact ⟨endpoint_domination142, paired_decomposition_unconditional142,
         round_trip_well_defined_unconditional142, scan_balance142,
         down_endpoint142, round_trip_ne141, frontier141_compiles,
         gap_eq_exc119, result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated (dr142/check.py
    section (8) CERTIFICATE, final 0 failures). -/
theorem local_certificate142 :
    chainCorr137 3 4 3 105 = 4 ∧ chainCorr137 3 7 3 105 = 4 ∧
    chainCorr137 3 6 3 105 = 4 ∧ chainCorr137 3 9 3 105 = 4 ∧
    bilin140 3 4 3 2 105 = 1 ∧ bilin140 3 7 3 2 105 = 1 ∧
    bilinEnter140 3 4 3 2 105 = 3 ∧ bilinEnter140 3 7 3 2 105 = 3 ∧
    bilinLoss140 3 4 3 2 105 = 3 ∧ bilinLoss140 3 7 3 2 105 = 3 ∧
    enterSum140 3 4 3 105 2 = 3 ∧ enterSum140 3 7 3 105 2 = 4 ∧
    leaveSum140 3 4 3 105 2 = 3 ∧ leaveSum140 3 7 3 105 2 = 4 ∧
    roundTrip141 3 4 3 105 2 = 0 ∧ roundTrip141 3 7 3 105 2 = 1 ∧
    stabRank138 3 4 105 = 5 ∧ stabRank138 3 7 105 = 5 ∧
    chainCorr137 2 0 3 60 = 4 ∧ chainCorr137 2 1 3 60 = 8 ∧
    enterSum140 2 0 3 60 1 = 4 ∧ leaveSum140 2 0 3 60 1 = 0 ∧
    bilin140 2 0 3 1 60 = 4 ∧
    bilinEnter140 2 0 3 1 60 = 4 ∧
    bilinLoss140 2 0 3 1 60 = 0 ∧
    bilinEnter140 2 0 0 1 60 = 0 ∧
    bilinLoss140 2 0 0 1 60 = 0 ∧
    roundTrip141 2 0 3 60 1 = 0 ∧
    roundTrip141 2 2 3 60 2 = 1 ∧
    roundTrip141 2 5 3 60 2 = 1 ∧
    roundTrip141 2 6 3 60 2 = 1 := by
  native_decide

def probe142 : List Nat :=
  [ chainCorr137 3 4 3 105, chainCorr137 3 7 3 105,
    chainCorr137 3 6 3 105, chainCorr137 3 9 3 105,
    bilin140 3 4 3 2 105, bilin140 3 7 3 2 105,
    bilinEnter140 3 4 3 2 105, bilinEnter140 3 7 3 2 105,
    bilinLoss140 3 4 3 2 105, bilinLoss140 3 7 3 2 105,
    enterSum140 3 4 3 105 2, enterSum140 3 7 3 105 2,
    leaveSum140 3 4 3 105 2, leaveSum140 3 7 3 105 2,
    roundTrip141 3 4 3 105 2, roundTrip141 3 7 3 105 2,
    stabRank138 3 4 105, stabRank138 3 7 105,
    bilinEnter140 2 0 0 1 60, bilinLoss140 2 0 0 1 60,
    roundTrip141 2 2 3 60 2, roundTrip141 2 5 3 60 2,
    roundTrip141 2 6 3 60 2 ]

theorem probe142_value :
    probe142 = [4, 4, 4, 4, 1, 1, 3, 3, 3, 3, 3, 4, 3, 4,
                0, 1, 5, 5, 0, 0, 1, 1, 1] := by
  native_decide

end GoldbachATG.PathInjection142
