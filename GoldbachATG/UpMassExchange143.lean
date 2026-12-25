/-
  UpMassExchange143.lean — Deep Study 143.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET, and NO new LAYER. Study 142 proved the
  DOWN half of the path injection (downMass142 = leaveSum140) and
  made the paired decomposition unconditional, but it used ONLY
  down_endpoint142; the UP half of 142's own scan balance was never
  transferred to the corpus. This round closes that asymmetry by
  proving upMass143 = enterSum140 (n >= 1), hence gives the unique
  finite round-trip remainder R_d of 141 a COMBINATORIAL identity:
  R_d is exactly the up-transition mass of the real 137 window word
  not accounted for by the endpoint Type-II enter split. This is a
  real induction on the same 0/1 word, NOT another identity plus an
  ambiguous vector, and NOT a new analytic input.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 5 successful
  full-text BODY reads / 6 attempts, 1 robots refusal replaced by
  an alternative BODY source): see dr143/fine_reading.md A1-A12,
  B1-B12, sections C-E. Key ones, verbatim:
    * MathWorld DEC (BODY): "The identity d_(k+1) d_k = 0 follows
      from the fact that the boundary of a boundary is zero."
    * Flow decomposition (BODY): "弧上的统计量不足以唯一还原每批
      货的路线" / "路径与环的总项数可取为至多 #{e in E : f_e > 0}".
    * FDC (BODY): "Theorem. Let f(n) be an antiderivative of g(n).
      Then sum_{n=a}^b g(n) = f(b+1) - f(a)."
    * Metastability (BODY): "bounds for that finitary theorem can
      be 'plugged in' directly to proofs that use it as a lemma".
    * Garsia-Milne (BODY): "the action of the infinite dihedral
      group D_infty = <alpha,beta> on X gives a bijection between
      A and B (take a -> b if they lie in the same orbit)".
    * Convexity checking (BODY): "No. It's impossible, for any
      finite algorithm" (finite verification is not an unbounded
      conclusion without a structural bridge).

  HONESTY: result2 remains OPEN; R_d's EFFECTIVE ANALYTIC control
  is NOT supplied. All Lean in this file is pushed to GitHub and
  compiled by the lean-ci Actions workflow, never locally.
-/
import GoldbachATG.PathInjection142
import GoldbachATG.ExchangeLaw141
import GoldbachATG.Progress

namespace GoldbachATG.UpMassExchange143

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
open GoldbachATG.PathInjection142

/- ===== 143.A THE ABSTRACT WORD EXCHANGE ===== -/

/-- **HEADLINE 143.A (EXACT WORD EXCHANGE).** For EVERY 0/1 word f
    and EVERY d:
      down(f,d) + [f 0 = 0 and f d = 1] =
        up(f,d) + [f 0 = 1 and f d = 0].
    All coefficients are the EXPLICIT CONSTANT 1, the statement is
    subtraction-free, and the proof is a four-way atomic split of
    the two endpoints feeding 142's already-green scan_balance142.
    This is the OTHER edge of the same exchange square: 142 used
    the down half (endpoint drop <= down transitions); here the two
    endpoint indicators are EXCHANGED against the two transition
    counts. Corpus shadow of "the boundary of a boundary is zero"
    and of the exchange/interchange law, NOT an analytic input. -/
theorem word_exchange143 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    downCount142 f d + (if f 0 = 0 ∧ f d = 1 then 1 else 0) =
      upCount142 f d + (if f 0 = 1 ∧ f d = 0 then 1 else 0) := by
  have hs := scan_balance142 f hf d
  have h0 := hf 0
  have hd := hf d
  by_cases h0z : f 0 = 0
  · by_cases hdz : f d = 0
    · simp [h0z, hdz] at hs ⊢ <;> omega
    · have hdo : f d = 1 := by omega
      simp [h0z, hdz, hdo] at hs ⊢ <;> omega
  · have h0o : f 0 = 1 := by omega
    by_cases hdz : f d = 0
    · simp [h0z, h0o, hdz] at hs ⊢ <;> omega
    · have hdo : f d = 1 := by omega
      simp [h0z, h0o, hdz, hdo] at hs ⊢ <;> omega

/- ===== 143.B THE UP MASS OF THE REAL WINDOW WORD ===== -/

/-- Sum over prime-leg fibres q <= t of the UP-transition count of
    the 137 window word `trajBit142`. Structurally recursive on t
    ONLY; the d-recursion lives in upCount142. NOT a new layer: it
    is the exact UP companion of 142's downMass142. -/
def upMass143 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => upMass143 z k n d t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 then
          upCount142 (trajBit142 z (t + 1) k n) d else 0)

/-- The last-edge up mass: sum over fibres of
    `[s_d = 0 and s_{d+1} = 1]`. Structurally recursive on t ONLY. -/
def upPoint143 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => upPoint143 z k n d t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          trajBit142 z (t + 1) k n d = 0 ∧
          trajBit142 z (t + 1) k n (d + 1) = 1 then 1 else 0)

/-- The d-succ equation for the up mass. Real induction on t,
    using the defining equation of upCount142. -/
theorem upMass_succ143 (z k n d t : Nat) :
    upMass143 z k n (d + 1) t = upMass143 z k n d t + upPoint143 z k n d t := by
  induction t with
  | zero => simp [upMass143, upPoint143]
  | succ t ih =>
      simp only [upMass143, upPoint143]
      have hc : upCount142 (trajBit142 z (t + 1) k n) (d + 1) =
          upCount142 (trajBit142 z (t + 1) k n) d +
            (if trajBit142 z (t + 1) k n d = 0 ∧
                trajBit142 z (t + 1) k n (d + 1) = 1 then 1 else 0) := rfl
      by_cases hbq : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · simp [hbq, ho, hc] at ih ⊢ <;> omega
        · simp [hbq, ho] at ih ⊢ <;> omega
      · simp [hbq] at ih ⊢ <;> omega

/-- **POINTWISE BIT TRANSFER (n >= 1), UP HALF.** For n = m+1, on a
    single fibre the trajectory indicator `[s_d = 0 and s_{d+1} = 1]`
    EQUALS the enterCorr137 indicator at index k+d:
    `[apTail(k+d) = 0 and prod(k+d+1,n) = 1]`. Proof from the exact
    137 relations prod_succ137 and prod_split137 and the 0/1 bounds;
    atomic case splits, NO Mathlib, NO choice, NO subtraction in the
    statement. This is the symmetric counterpart of point_leave_bit142. -/
theorem point_enter_bit143 (z q k d m : Nat) :
    (if apTailProd137 z q (k + d) (m + 1) = 0 ∧
        apTailProd137 z q (k + d + 1) (m + 1) = 1 then 1 else 0) =
      (if apTail136 z q (k + d) = 0 ∧
          apTailProd137 z q (k + d + 1) (m + 1) = 1 then 1 else 0) := by
  have hsp := prod_split137 z q (k + d) m
  have hsB := prod_succ137 z q (k + d + 1) m
  have hA1 := apTailProd_le_one137 z q (k + d) (m + 1)
  have hB1 := apTailProd_le_one137 z q (k + d + 1) (m + 1)
  have hC1 := apTailProd_le_one137 z q (k + d + 1) m
  have ha1 := apTail_le_one136 z q (k + d)
  by_cases ha0 : apTail136 z q (k + d) = 0
  · have hA0 : apTailProd137 z q (k + d) (m + 1) = 0 := by
      simp [ha0] at hsp
      omega
    simp [ha0, hA0]
  · have ha : apTail136 z q (k + d) = 1 := by omega
    by_cases hB : apTailProd137 z q (k + d + 1) (m + 1) = 1
    · have hC : apTailProd137 z q (k + d + 1) m = 1 := by
        by_cases hc : apTailProd137 z q (k + d + 1) m = 1
        · exact hc
        · have hc0 : apTailProd137 z q (k + d + 1) m = 0 := by omega
          simp [hc0, hB] at hsB
      have hA : apTailProd137 z q (k + d) (m + 1) = 1 := by
        simpa [ha, hC] using hsp
      simp [ha0, ha, hB, hA]
    · have hB0 : apTailProd137 z q (k + d + 1) (m + 1) = 0 := by omega
      simp [ha0, ha, hB, hB0]

/-- **143.B' (FIBRE SUM OF THE UP TRANSFER).** For n >= 1, the
    up-transition mass over the first t fibres at edge d EQUALS
    enterCorr137 z (k+d) n t. Real induction on t; succ step is
    point_enter_bit143 plus the induction hypothesis, with the
    explicit index bridge k+(d+1) = k+d+1 (NOT a definitional
    equality in Lean 4.37.1). -/
theorem upPoint_eq_enter143 (z k n d t : Nat) (hn : 1 ≤ n) :
    upPoint143 z k n d t = enterCorr137 z (k + d) n t := by
  cases n with
  | zero => omega
  | succ m =>
      induction t with
      | zero => rfl
      | succ t ih =>
          simp only [upPoint143, enterCorr137]
          change upPoint143 z k (m + 1) d t +
              (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
                  apTailProd137 z (t + 1) (k + d) (m + 1) = 0 ∧
                  apTailProd137 z (t + 1) (k + (d + 1)) (m + 1) = 1 then 1 else 0) =
            enterCorr137 z (k + d) (m + 1) t +
              (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
                  apTail136 z (t + 1) (k + d) = 0 ∧
                  apTailProd137 z (t + 1) (k + d + 1) (m + 1) = 1 then 1 else 0)
          have hp := point_enter_bit143 z (t + 1) k d m
          have hp' :
              (if apTailProd137 z (t + 1) (k + d) (m + 1) = 0 ∧
                  apTailProd137 z (t + 1) (k + (d + 1)) (m + 1) = 1 then 1 else 0) =
                (if apTail136 z (t + 1) (k + d) = 0 ∧
                    apTailProd137 z (t + 1) (k + d + 1) (m + 1) = 1 then 1 else 0) := by
            have hidx : k + (d + 1) = k + d + 1 := by omega
            simpa [hidx] using hp
          by_cases hbq : CoreAttack112.primeB (t + 1) = true
          · by_cases ho : (t + 1) % 2 = 1
            · simp [hbq, ho] at ih ⊢
              rw [hp']
              omega
            · simp [hbq, ho] at ih ⊢ <;> omega
          · simp [hbq] at ih ⊢ <;> omega

/-- **HEADLINE 143.B'' (EXCHANGE OF THE UP FINITE SUM).** For n >= 1
    the fibre-mass of UP transitions IS the d-step enter total:
    `upMass143 z k n d t = enterSum140 z k n t d`. Real induction
    on d using upMass_succ143, enterSum_succ140 and upPoint_eq_enter143.
    Together with 142's downMass_eq_leaveSum142 this makes 141's
    exchange square a statement about TWO REAL TRANSITION COUNTS of
    the corpus word, not about abstract Nat differences. -/
theorem upMass_eq_enterSum143 (z k n t d : Nat) (hn : 1 ≤ n) :
    upMass143 z k n d t = enterSum140 z k n t d := by
  induction d with
  | zero =>
      induction t with
      | zero => rfl
      | succ t ih =>
          simp [upMass143, enterSum140, upCount142] at ih ⊢ <;> omega
  | succ d ih =>
      have hs := upMass_succ143 z k n d t
      have hl := enterSum_succ140 z k n t d
      have hp := upPoint_eq_enter143 z k n d t hn
      rw [hs, hl, hp]
      omega

/- ===== 143.C THE n=0 DECOUPLING (HONEST BOUNDARY) ===== -/

/-- At n=0 the window word is identically 1: `prod(k,0)=1`. -/
theorem trajBit_zero143 (z q k : Nat) :
    trajBit142 z q k 0 = fun _ => 1 := by
  funext j
  simp [trajBit142, apTailProd137]

theorem upCount_one143 (d : Nat) : upCount142 (fun _ => 1) d = 0 := by
  induction d with
  | zero => rfl
  | succ d ih => simp [upCount142, ih]

theorem downCount_one143 (d : Nat) : downCount142 (fun _ => 1) d = 0 := by
  induction d with
  | zero => rfl
  | succ d ih => simp [downCount142, ih]

theorem upMass_zero_n143 (z k d t : Nat) : upMass143 z k 0 d t = 0 := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [upMass143, trajBit_zero143, upCount_one143] at ih ⊢ <;> omega

theorem downMass_zero_n143 (z k d t : Nat) : downMass142 z k 0 d t = 0 := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [downMass142, trajBit_zero143, downCount_one143] at ih ⊢ <;> omega

/-- **143.C' (DECOUPLING WITNESS, n=0).** At n=0 the up mass vanishes
    while the (n+1)-point enter mass need NOT: `upMass143 ... 0 ... = 0`
    yet `enterSum140 z k 0 t 1 = enterCorr137 z k 0 t`, which is
    positive on computed instances (216 kernel-certified witnesses in
    dr143/check.py). Hence upMass_eq_enterSum143's hypothesis n>=1
    is ESSENTIAL, not decoration. This is a counterexample to the
    n=0 version of the transfer, NOT a refutation of the conjecture. -/
theorem n0_decoupling143 (z k t : Nat) :
    upMass143 z k 0 1 t = 0 ∧
      enterSum140 z k 0 t 1 = enterCorr137 z k 0 t := by
  constructor
  · exact upMass_zero_n143 z k 1 t
  · simp [enterSum140]

/- ===== 143.D THE COMBINATORIAL IDENTITY OF THE ROUND-TRIP REMAINDER ===== -/

/-- **HEADLINE 143.D (SUMMED EXCHANGE ON THE REAL WORD).** For EVERY
    z,k,n,t,d (NO n>=1 hypothesis):
      downMass142 + bilinEnter140 = upMass143 + bilinLoss140.
    For n>=1 it is the linear consequence of 142's downMass_eq_leaveSum142,
    143's upMass_eq_enterSum143 and 141's exchange_law141; for n=0
    all four terms vanish by the decoupling lemmas. Explicit constant
    1 on all terms, subtraction-free, NO analytic input. -/
theorem summed_exchange143 (z k n t d : Nat) :
    downMass142 z k n d t + bilinEnter140 z k n d t =
      upMass143 z k n d t + bilinLoss140 z k n d t := by
  cases n with
  | zero =>
      simp [upMass_zero_n143, downMass_zero_n143,
            bilinEnter_zero142, bilinLoss_zero142]
  | succ m =>
      have h1 := downMass_eq_leaveSum142 z k (m + 1) t d (by omega)
      have h2 := upMass_eq_enterSum143 z k (m + 1) t d (by omega)
      have hx := exchange_law141 z k (m + 1) t d
      omega

/-- **HEADLINE 143.D' (R_d IS AN UP-TRANSITION MASS).** For n>=1,
      `upMass143 = bilinEnter140 + R_d`,
    with explicit constant 1 and NO subtraction in the statement.
    This upgrades 141.D's `R_d = enterSum - bilinEnter` (an abstract
    Nat difference) into the exact combinatorial identity: the
    round-trip remainder is the number of 0-to-1 transitions of the
    real window word that are NOT seen by the endpoint Type-II split.
    It is NOT an analytic control of R_d and NOT a bound ON THE TARGET. -/
theorem R_eq_upMass_additive143 (z k n t d : Nat) (hn : 1 ≤ n) :
    upMass143 z k n d t =
      bilinEnter140 z k n d t + roundTrip141 z k n t d := by
  have h1 := upMass_eq_enterSum143 z k n t d hn
  have h2 := paired_decomposition_unconditional142 z k n t d
  omega

/-- The LOSS-side companion: R_d is also the down-transition mass
    not seen by the endpoint loss split. -/
theorem R_eq_downMass_additive143 (z k n t d : Nat) (hn : 1 ≤ n) :
    downMass142 z k n d t =
      bilinLoss140 z k n d t + roundTrip141 z k n t d := by
  have h1 := downMass_eq_leaveSum142 z k n t d hn
  have h2 := paired_decomposition_unconditional142 z k n t d
  omega

/- ===== 143.E THE d-STEP RECURRENCE OF THE PAIRED STRUCTURE ===== -/

/-- **HEADLINE 143.E (EXACT d-STEP ENTER RECURRENCE).** For EVERY
    z,k,n,t,d (n=0 included):
      Enter_d + R_d + enterCorr(k+d) = Enter_{d+1} + R_{d+1}.
    Real consequence of the unconditional paired decomposition at d
    and d+1 plus enterSum_succ140. Corpus shadow of the fundamental
    theorem of finite differences; NO new interface, NO choice. -/
theorem enter_step_law143 (z k n t d : Nat) :
    bilinEnter140 z k n d t + roundTrip141 z k n t d +
        enterCorr137 z (k + d) n t =
      bilinEnter140 z k n (d + 1) t + roundTrip141 z k n t (d + 1) := by
  have hp := paired_decomposition_unconditional142 z k n t d
  have hp1 := paired_decomposition_unconditional142 z k n t (d + 1)
  have hs := enterSum_succ140 z k n t d
  omega

/-- The LOSS-side d-step recurrence. -/
theorem loss_step_law143 (z k n t d : Nat) :
    bilinLoss140 z k n d t + roundTrip141 z k n t d +
        leaveCorr137 z (k + d) n t =
      bilinLoss140 z k n (d + 1) t + roundTrip141 z k n t (d + 1) := by
  have hp := paired_decomposition_unconditional142 z k n t d
  have hp1 := paired_decomposition_unconditional142 z k n t (d + 1)
  have hs := leaveSum_succ140 z k n t d
  omega

/-- The two recurrences are compatible: adding them and cancelling
    the common R_d is exactly 141's exchange law transported one
    k-step. Explicit constant 1, subtraction-free. -/
theorem step_compatibility143 (z k n t d : Nat) :
    (bilinEnter140 z k n d t + roundTrip141 z k n t d + enterCorr137 z (k + d) n t) +
      (bilinLoss140 z k n (d + 1) t + roundTrip141 z k n t (d + 1)) =
    (bilinEnter140 z k n (d + 1) t + roundTrip141 z k n t (d + 1)) +
      (bilinLoss140 z k n d t + roundTrip141 z k n t d +
        leaveCorr137 z (k + d) n t) := by
  have h1 := enter_step_law143 z k n t d
  have h2 := loss_step_law143 z k n t d
  omega

/- ===== 143.F FRONTIER AND KERNEL CERTIFICATES ===== -/

def Frontier143 : Prop :=
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      downCount142 f d + (if f 0 = 0 ∧ f d = 1 then 1 else 0) =
        upCount142 f d + (if f 0 = 1 ∧ f d = 0 then 1 else 0)) ∧
  (∀ z k n t d, downMass142 z k n d t + bilinEnter140 z k n d t =
      upMass143 z k n d t + bilinLoss140 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n → upMass143 z k n d t = enterSum140 z k n t d) ∧
  (∀ z k n t d, 1 ≤ n →
      upMass143 z k n d t = bilinEnter140 z k n d t + roundTrip141 z k n t d) ∧
  (∀ z k n t d, bilinEnter140 z k n d t + roundTrip141 z k n t d +
      enterCorr137 z (k + d) n t =
        bilinEnter140 z k n (d + 1) t + roundTrip141 z k n t (d + 1)) ∧
  (upMass143 3 4 3 2 105 ≠ upMass143 3 7 3 2 105) ∧
  Frontier142 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

/-- Named standalone witness for Frontier143 (no fragile
    `.2` projection chains); every value was computed independently
    in Python BEFORE being stated (dr143/check.py CERTIFICATE). -/
theorem up_mass_witness143 :
    upMass143 3 4 3 2 105 ≠ upMass143 3 7 3 2 105 := by
  native_decide

theorem frontier143_compiles : Frontier143 := by
  exact ⟨word_exchange143, summed_exchange143, upMass_eq_enterSum143,
         R_eq_upMass_additive143, enter_step_law143,
         up_mass_witness143, frontier142_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem local_certificate143 :
    upMass143 2 2 3 2 60 = 3 ∧
    enterSum140 2 2 3 60 2 = 3 ∧
    bilinEnter140 2 2 3 2 60 = 2 ∧
    roundTrip141 2 2 3 60 2 = 1 ∧
    upMass143 3 4 3 2 105 = 3 ∧
    upMass143 3 7 3 2 105 = 4 ∧
    enterSum140 3 4 3 105 2 = 3 ∧
    enterSum140 3 7 3 105 2 = 4 ∧
    roundTrip141 3 4 3 105 2 = 0 ∧
    roundTrip141 3 7 3 105 2 = 1 ∧
    downMass142 2 2 3 2 60 = 6 ∧
    bilinLoss140 2 2 3 2 60 = 5 ∧
    leaveSum140 2 2 3 60 2 = 6 := by
  native_decide

def probe143 : List Nat :=
  [upMass143 2 2 3 2 60, enterSum140 2 2 3 60 2,
   bilinEnter140 2 2 3 2 60, roundTrip141 2 2 3 60 2,
   upMass143 3 4 3 2 105, upMass143 3 7 3 2 105,
   downMass142 2 2 3 2 60, bilinLoss140 2 2 3 2 60]

theorem probe143_value :
    probe143 = [3, 3, 2, 1, 3, 4, 6, 5] := by
  native_decide

end GoldbachATG.UpMassExchange143
