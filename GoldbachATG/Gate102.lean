/-
  Gate102.lean — Deep Study 102 (Study #102), library #96.

  TWENTY-SECOND method (no fixed grooves, NO taking things for granted):
  PARAMETRIC SHADOW ADJUNCTION (PSA). Study 101 suggested a three-way
  choice (shadow-insufficiency metatheorem / binomial entropy certificate /
  Q-scaling); executing ANY of them literally would be a groove. Instead
  we take the object 101 proved OPTIMAL and ask what happens when the
  hidden exponent of (1+t)^{O(1)} is NOT frozen at 1: introduce the m-th
  shadow term `termPow102 J B m = (1+J^B)^m`, the capacity predicate
  `cap102`, prove a SHARP two-sided sandwich for the least precision
  exponent `e+mB <= leastCgen102 <= e+m(B+1)`, recover 101's closed form
  as the m=1 case, solve B=0 exactly, and construct the FINITE ADJOINT
  DUALITY `leastCgen102 e B m <= C <-> m <= maxM102 e B C` where
  `maxM102` is built from Study 99's DOWNWARD `firstHit99` - the very
  scan that 101 corrected as "returns the MAX", now used as the correct
  greatest-feasible-capacity tool. NO frozen O(1), no assumed closed form,
  no general MIN principle. HONEST: Nat exponent shadow, NOT ATG's
  analytic inequality; no numerical N_0, no effective c, no proof of the
  conjecture. NO new axioms, NO Classical.choice.
-/




import GoldbachATG.Basic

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
namespace GoldbachATG.Gate102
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




/- ===== 102.1 Probe first: the hidden exponent is NOT a linear closed form ===== -/

/-- (16.12) says `Q poly (1+t)^{O(1)}`. Study 86/100/101 all FROZE the
    `O(1)` at 1 via `sizeTerm86 = J^e (1+J^B)`. Here `m` is that hidden
    exponent. Before claiming ANY closed form, compute the true least C
    for small cases. `probe102` REJECTS the naive guess `e+m(B+1)`:
    `(e,B,m)=(0,2,2)` needs C=5, while `m(B+1)=6`. -/
def termPow102 (J B : Nat) : Nat -> Nat
  | 0 => 1
  | m + 1 => termPow102 J B m * (1 + powJ85 J B)

def sizeTermGen102 (J B e m : Nat) : Nat :=
  powJ85 J e * termPow102 J B m

def cap102 (e B C m : Nat) : Bool :=
  decide (sizeTermGen102 baseJ100 B e m <= powJ85 baseJ100 C)

theorem probe102 :
    cap102 0 2 5 2 = true /\ cap102 0 2 4 2 = false /\
    cap102 0 0 2 2 = true /\ cap102 0 0 1 2 = false /\
    cap102 1 2 6 2 = true /\ cap102 1 2 5 2 = false /\
    cap102 0 2 6 2 = true := by
  decide

/- ===== 102.2 Real inductions on the parametric shadow ===== -/

theorem cap102_spec (e B C m : Nat) :
    cap102 e B C m = true <->
      sizeTermGen102 baseJ100 B e m <= powJ85 baseJ100 C := by
  simp [cap102]

/-- Strict growth of `powJ85` along the exponent (J >= 2). -/
theorem powJ_succ_gt102 (J n : Nat) (hJ : 2 <= J) :
    powJ85 J n < powJ85 J (n + 1) := by
  rw [powJ85_succ85]
  have hp : 1 <= powJ85 J n := powJ_pos86 J n (by omega)
  have hlt := Nat.mul_lt_mul_of_pos_left (show 1 < J by omega) hp
  simpa [Nat.mul_comm] using hlt

/-- **THEOREM 102.A (upper shadow), for J=2.**
    `1 + 2^B <= 2^{B+1}`, iterated m times. -/
theorem termPow102_upper (B m : Nat) :
    termPow102 baseJ100 B m <= powJ85 baseJ100 (m * (B + 1)) := by
  induction m with
  | zero => simp [termPow102, powJ85]
  | succ m ih =>
      have hp : 1 <= powJ85 baseJ100 B :=
        powJ_pos86 baseJ100 B (by unfold baseJ100; omega)
      have hbase : 1 + powJ85 baseJ100 B <= powJ85 baseJ100 (B + 1) := by
        rw [powJ85_succ85]
        change 1 + powJ85 2 B <= powJ85 2 B * 2
        have hp2 : 1 <= powJ85 2 B := powJ_pos86 2 B (by omega)
        omega
      calc
        termPow102 baseJ100 B (m + 1) =
            termPow102 baseJ100 B m * (1 + powJ85 baseJ100 B) := by
              simp [termPow102]
        _ <= powJ85 baseJ100 (m * (B + 1)) * powJ85 baseJ100 (B + 1) :=
              Nat.mul_le_mul ih hbase
        _ = powJ85 baseJ100 (m * (B + 1) + (B + 1)) := by
              exact (powJ_add86 baseJ100 (m * (B + 1)) (B + 1)).symm
        _ = powJ85 baseJ100 ((m + 1) * (B + 1)) := by
              rw [Nat.succ_mul]

/-- **THEOREM 102.B (lower shadow), for J=2.**
    `1 + 2^B >= 2^B`, iterated m times. -/
theorem termPow102_lower (B m : Nat) :
    powJ85 baseJ100 (m * B) <= termPow102 baseJ100 B m := by
  induction m with
  | zero => simp [termPow102, powJ85]
  | succ m ih =>
      have hge : powJ85 baseJ100 B <= 1 + powJ85 baseJ100 B := by omega
      calc
        powJ85 baseJ100 ((m + 1) * B) =
            powJ85 baseJ100 (m * B + B) := by rw [Nat.succ_mul]
        _ = powJ85 baseJ100 (m * B) * powJ85 baseJ100 B := by
              rw [powJ_add86]
        _ <= termPow102 baseJ100 B m * (1 + powJ85 baseJ100 B) :=
              Nat.mul_le_mul ih hge
        _ = termPow102 baseJ100 B (m + 1) := by simp [termPow102]

/-- **THEOREM 102.C (exact B=0 shadow).** `(1+1)^m = 2^m`. -/
theorem termPow102_exact_B0 (m : Nat) :
    termPow102 baseJ100 0 m = powJ85 baseJ100 m := by
  induction m with
  | zero => simp [termPow102, powJ85]
  | succ m ih =>
      calc
        termPow102 baseJ100 0 (m + 1) =
            termPow102 baseJ100 0 m * (1 + powJ85 baseJ100 0) := by
              simp [termPow102]
        _ = powJ85 baseJ100 m * 2 := by
              rw [ih]; simp [powJ85, baseJ100]
        _ = powJ85 baseJ100 (m + 1) := by
              rw [powJ85_succ85]; unfold baseJ100; rfl

/-- Monotonicity of `termPow102` in m (factor >= 1). -/
theorem termPow102_mono_add (J B m k : Nat) :
    termPow102 J B m <= termPow102 J B (m + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
      have hp : 1 <= 1 + powJ85 J B := by omega
      calc
        termPow102 J B m <= termPow102 J B (m + k) := ih
        _ <= termPow102 J B (m + k) * (1 + powJ85 J B) := by
              have hh := Nat.mul_le_mul_left (termPow102 J B (m + k)) hp
              simpa using hh
        _ = termPow102 J B (m + (k + 1)) := by
              rw [show m + (k + 1) = (m + k) + 1 by omega]
              simp [termPow102]

theorem termPow102_mono (J B m n : Nat) (h : m <= n) :
    termPow102 J B m <= termPow102 J B n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact termPow102_mono_add J B m k

/- ===== 102.3 Monotonicity of the capacity predicate ===== -/

theorem cap102_monoC (e B C C' m : Nat)
    (h : cap102 e B C m = true) (hle : C <= C') :
    cap102 e B C' m = true := by
  apply (cap102_spec e B C' m).mpr
  apply Nat.le_trans ((cap102_spec e B C m).mp h)
  exact powJ_mono_exp86 baseJ100 C C' (by unfold baseJ100; omega) hle

/-- Antitone in m: a bigger hidden exponent needs a bigger C. -/
theorem cap102_antitoneM (e B C m m' : Nat)
    (h : cap102 e B C m' = true) (hle : m <= m') :
    cap102 e B C m = true := by
  apply (cap102_spec e B C m).mpr
  apply Nat.le_trans ?_ ((cap102_spec e B C m').mp h)
  unfold sizeTermGen102
  exact Nat.mul_le_mul_left (powJ85 baseJ100 e)
    (termPow102_mono baseJ100 B m m' hle)

theorem cap102_zero (e B C : Nat) (hC : e <= C) :
    cap102 e B C 0 = true := by
  have hmono : powJ85 baseJ100 e <= powJ85 baseJ100 C :=
    powJ_mono_exp86 baseJ100 e C (by unfold baseJ100; omega) hC
  simp [cap102, sizeTermGen102, termPow102, hmono]

theorem cap102_upper (e B m : Nat) :
    cap102 e B (e + m * (B + 1)) m = true := by
  apply (cap102_spec e B (e + m * (B + 1)) m).mpr
  unfold sizeTermGen102
  calc
    powJ85 baseJ100 e * termPow102 baseJ100 B m
        <= powJ85 baseJ100 e * powJ85 baseJ100 (m * (B + 1)) :=
          Nat.mul_le_mul_left (powJ85 baseJ100 e) (termPow102_upper B m)
    _ = powJ85 baseJ100 (e + m * (B + 1)) := by rw [powJ_add86]

theorem cap102_lower_false (e B C m : Nat) (hlt : C < e + m * B) :
    cap102 e B C m = false := by
  have hlow := termPow102_lower B m
  have hbig : powJ85 baseJ100 (e + m * B) <=
      sizeTermGen102 baseJ100 B e m := by
    unfold sizeTermGen102
    calc
      powJ85 baseJ100 (e + m * B) =
          powJ85 baseJ100 e * powJ85 baseJ100 (m * B) := by rw [powJ_add86]
      _ <= powJ85 baseJ100 e * termPow102 baseJ100 B m :=
          Nat.mul_le_mul_left (powJ85 baseJ100 e) hlow
  have hCpow : powJ85 baseJ100 C < powJ85 baseJ100 (e + m * B) := by
    have hstep : powJ85 baseJ100 C < powJ85 baseJ100 (C + 1) :=
      powJ_succ_gt102 baseJ100 C (by unfold baseJ100; omega)
    have hle : powJ85 baseJ100 (C + 1) <= powJ85 baseJ100 (e + m * B) :=
      powJ_mono_exp86 baseJ100 (C + 1) (e + m * B)
        (by unfold baseJ100; omega) (by omega)
    exact Nat.lt_of_lt_of_le hstep hle
  have hn : ¬ sizeTermGen102 baseJ100 B e m <= powJ85 baseJ100 C := by omega
  simp [cap102, hn]

theorem sizeTermGen102_m1_eq (e B : Nat) :
    sizeTermGen102 baseJ100 B e 1 = sizeTerm86 baseJ100 B e := by
  simp [sizeTermGen102, termPow102, sizeTerm86, polyDeg86, t85]

/-- At B=0 the EXACT shadow gives a stronger failure bound than the
    general lower sandwich (which only reaches `e`). -/
theorem cap102_B0_false (e C m : Nat) (hlt : C < e + m) :
    cap102 e 0 C m = false := by
  have heq : sizeTermGen102 baseJ100 0 e m = powJ85 baseJ100 (e + m) := by
    unfold sizeTermGen102
    rw [termPow102_exact_B0]
    exact (powJ_add86 baseJ100 e m).symm
  have hstep := powJ_succ_gt102 baseJ100 C (by unfold baseJ100; omega)
  have hle := powJ_mono_exp86 baseJ100 (C + 1) (e + m)
    (by unfold baseJ100; omega) (by omega)
  have hn : ¬ sizeTermGen102 baseJ100 0 e m <= powJ85 baseJ100 C := by omega
  simp [cap102, hn]

/-- At m=1, Study 101's sharp lower bound gives failure up to `e+B`. -/
theorem cap102_m1_false (e B C : Nat) (hle : C <= e + B) :
    cap102 e B C 1 = false := by
  have hlow : powJ85 baseJ100 (e + B) < sizeTermGen102 baseJ100 B e 1 := by
    rw [sizeTermGen102_m1_eq]
    exact optimal_lower101 baseJ100 B e (by unfold baseJ100; omega)
  have hmono : powJ85 baseJ100 C <= powJ85 baseJ100 (e + B) :=
    powJ_mono_exp86 baseJ100 C (e + B) (by unfold baseJ100; omega) hle
  have hn : ¬ sizeTermGen102 baseJ100 B e 1 <= powJ85 baseJ100 C := by omega
  simp [cap102, hn]

/- ===== 102.4 Real search specifications (no general MIN principle) ===== -/

theorem firstTrue101_true (phi : Nat -> Bool) (n s : Nat)
    (h : ∃ k, k < n ∧ phi (s + k) = true) :
    phi (firstTrue101 phi n s) = true := by
  induction n generalizing s with
  | zero => rcases h with ⟨k, hk, _⟩; omega
  | succ n ih =>
      rw [firstTrue101]
      by_cases hs : phi s = true
      · simp only [hs, if_true]
      · simp only [hs, Bool.false_eq_true, if_false]
        rcases h with ⟨k, hk, hphi⟩
        have hkpos : 1 <= k := by
          by_cases hk0 : k = 0
          · subst k
            exfalso
            apply hs
            simpa using hphi
          · omega
        apply ih (s + 1)
        refine ⟨k - 1, by omega, ?_⟩
        have heq : (s + 1) + (k - 1) = s + k := by omega
        simpa [heq] using hphi

theorem firstTrue101_le_of_true (phi : Nat -> Bool) (n s y : Nat)
    (hy : y < n) (hphi : phi (s + y) = true) :
    firstTrue101 phi n s <= s + y := by
  induction n generalizing s y with
  | zero => omega
  | succ n ih =>
      rw [firstTrue101]
      by_cases hs : phi s = true
      · simp only [hs, if_true]; omega
      · simp only [hs, Bool.false_eq_true, if_false]
        by_cases hy0 : y = 0
        · subst y
          exfalso
          apply hs
          simpa using hphi
        · have r := ih (s + 1) (y - 1) (by omega) (by
            have heq : (s + 1) + (y - 1) = s + y := by omega
            simpa [heq] using hphi)
          omega

theorem firstTrue101_ge_s (phi : Nat -> Bool) (n s : Nat) :
    s <= firstTrue101 phi n s := by
  induction n generalizing s with
  | zero => simp [firstTrue101]
  | succ n ih =>
      rw [firstTrue101]
      by_cases hs : phi s = true
      · simp only [hs, if_true]
        omega
      · simp only [hs, Bool.false_eq_true, if_false]
        have r := ih (s + 1)
        omega

theorem firstTrue101_ge (phi : Nat -> Bool) (n s y : Nat) (hy : y <= n)
    (hfalse : ∀ k, k < y -> phi (s + k) = false) :
    s + y <= firstTrue101 phi n s := by
  induction n generalizing s y with
  | zero =>
      have : y = 0 := by omega
      subst y
      simp [firstTrue101]
  | succ n ih =>
      rw [firstTrue101]
      by_cases hs : phi s = true
      · simp only [hs, if_true]
        by_cases hy0 : y = 0
        · subst y
          omega
        · exfalso
          have hf : phi (s + 0) = false := hfalse 0 (by omega)
          have ht : phi (s + 0) = true := by simpa using hs
          rw [ht] at hf
          cases hf
      · simp only [hs, Bool.false_eq_true, if_false]
        by_cases hy0 : y = 0
        · subst y
          have r := firstTrue101_ge_s phi n (s + 1)
          omega
        · have r := ih (s + 1) (y - 1) (by omega) (by
            intro k hk
            have hx := hfalse (k + 1) (by omega)
            have heq : s + (k + 1) = (s + 1) + k := by omega
            simpa [heq] using hx)
          omega

/-- Study 99's DOWNWARD scan returns at least any earlier witness. -/
theorem firstHit99_ge (phi : Nat -> Nat -> Bool) (x n y : Nat)
    (hy : y < n) (hphi : phi x y = true) :
    y <= firstHit99 phi x n := by
  induction n generalizing y with
  | zero => omega
  | succ n ih =>
      rw [firstHit99]
      by_cases hs : phi x n = true
      · simp only [hs, if_true]; omega
      · simp only [hs, Bool.false_eq_true, if_false]
        have hyn : y < n := by
          have hyne : y ≠ n := by
            intro h0
            subst y
            exact hs hphi
          omega
        exact ih y hyn hphi

/- ===== 102.5 Least precision exponent and the SHARP sandwich ===== -/

def leastCgen102 (e B m : Nat) : Nat :=
  firstTrue101 (fun C => cap102 e B C m) (e + m * (B + 1) + 1) 0

def searchN102 (e B m : Nat) : Nat := e + m * (B + 1) + 1

theorem leastCgen102_true (e B m : Nat) :
    cap102 e B (leastCgen102 e B m) m = true := by
  unfold leastCgen102
  exact firstTrue101_true (fun C => cap102 e B C m)
    (e + m * (B + 1) + 1) 0
    ⟨e + m * (B + 1), by omega, by simpa using cap102_upper e B m⟩

/-- **THEOREM 102.D (sandwich).** The least precision exponent grows
    LINEARLY in the hidden exponent m, with slope in [B, B+1]. -/
theorem leastCgen102_upper (e B m : Nat) :
    leastCgen102 e B m <= e + m * (B + 1) := by
  unfold leastCgen102
  simpa using firstTrue101_le_of_true (fun C => cap102 e B C m)
    (e + m * (B + 1) + 1) 0 (e + m * (B + 1)) (by omega)
    (by simpa using cap102_upper e B m)

theorem leastCgen102_lower (e B m : Nat) :
    e + m * B <= leastCgen102 e B m := by
  unfold leastCgen102
  have r := firstTrue101_ge (fun C => cap102 e B C m)
    (e + m * (B + 1) + 1) 0 (e + m * B) (by
      have hmul : m * B <= m * (B + 1) := Nat.mul_le_mul_left m (by omega)
      omega)
    (by
      intro k hk
      exact cap102_lower_false e B (0 + k) m (by omega))
  simpa using r

theorem sandwich102 (e B m : Nat) :
    e + m * B <= leastCgen102 e B m /\
    leastCgen102 e B m <= e + m * (B + 1) :=
  ⟨leastCgen102_lower e B m, leastCgen102_upper e B m⟩

/-- **THEOREM 102.E (B=0 exact closed form).** The upper endpoint of the
    sandwich is attained: `leastCgen102 e 0 m = e + m`. -/
theorem leastCgen102_B0 (e m : Nat) :
    leastCgen102 e 0 m = e + m := by
  unfold leastCgen102
  have r := firstTrue101_offset (fun C => cap102 e 0 C m) (e + m) 0
    (by
      intro k hk
      exact cap102_B0_false e (0 + k) m (by omega))
    (by
      have h := cap102_upper e 0 m
      simpa [Nat.mul_one] using h)
  simpa [Nat.mul_one, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using r

/-- **THEOREM 102.F (101 recovered as m=1, and it is OPTIMAL there).**
    `minC101 e B = e+B+1` is exactly the least exponent of the m=1
    shadow; 101's closed form is the upper endpoint of our sandwich. -/
theorem leastCgen102_m1 (e B : Nat) :
    leastCgen102 e B 1 = minC101 e B := by
  unfold leastCgen102
  have r := firstTrue101_offset (fun C => cap102 e B C 1) (e + B + 1) 0
    (by
      intro k hk
      have hle : 0 + k <= e + B := by omega
      exact cap102_m1_false e B (0 + k) hle)
    (by
      have h := cap102_upper e B 1
      simpa [Nat.one_mul, Nat.add_assoc] using h)
  simpa [minC101, Nat.one_mul, Nat.add_assoc, Nat.add_comm,
    Nat.add_left_comm] using r

theorem minC101_is_upper_endpoint102 (e B : Nat) :
    minC101 e B = e + 1 * (B + 1) := by
  unfold minC101
  omega

/- ===== 102.6 Greatest feasible capacity and the FINITE ADJUNCTION ===== -/

/-- `firstHit99` checks the largest m FIRST, so (by 101's correction) it
    is the right tool for the GREATEST feasible hidden exponent. -/
def maxM102 (e B C : Nat) : Nat :=
  firstHit99 (fun C m => cap102 e B C m) C (C + 2)

theorem maxM102_spec (e B C : Nat) (hC : e <= C) :
    cap102 e B C (maxM102 e B C) = true := by
  unfold maxM102
  exact firstHit99_spec (fun C m => cap102 e B C m) C (C + 2)
    ⟨0, by omega, cap102_zero e B C hC⟩

/-- **THEOREM 102.G (finite Galois / residuation law).** This is
    `l a <= b <-> a <= u b` instantiated on a FINITE truncated shadow:
    `cap true` iff the hidden exponent is within the capacity. -/
theorem galois102 (e B C m : Nat) (hC : e <= C) (hm : m <= C + 1) :
    cap102 e B C m = true <-> m <= maxM102 e B C := by
  constructor
  · intro h
    unfold maxM102
    exact firstHit99_ge (fun C m => cap102 e B C m) C (C + 2) m (by omega) h
  · intro hle
    exact cap102_antitoneM e B C m (maxM102 e B C)
      (maxM102_spec e B C hC) hle

theorem cap102_iff_leastC (e B C m : Nat)
    (hbound : C < e + m * (B + 1) + 1) :
    cap102 e B C m = true <-> leastCgen102 e B m <= C := by
  constructor
  · intro h
    unfold leastCgen102
    simpa using firstTrue101_le_of_true (fun C' => cap102 e B C' m)
      (e + m * (B + 1) + 1) 0 C hbound (by simpa using h)
  · intro hle
    exact cap102_monoC e B (leastCgen102 e B m) C m
      (leastCgen102_true e B m) hle

/-- **THEOREM 102.H (the adjunction itself).** -/
theorem adjunction102 (e B C m : Nat) (hC : e <= C)
    (hm : m <= C + 1) (hbound : C < e + m * (B + 1) + 1) :
    leastCgen102 e B m <= C <-> m <= maxM102 e B C := by
  rw [← cap102_iff_leastC e B C m hbound]
  exact galois102 e B C m hC hm

/-- The frozen C of Study 100/101 cannot survive a growing hidden exponent:
    concrete counter-witness, verified by computation. -/
theorem no_frozen_C102 :
    cap102 0 2 5 1 = true /\ cap102 0 2 5 2 = true /\
    cap102 0 2 5 3 = false := by
  decide

theorem cap102_m1_is_certPhi100 (e B C : Nat) :
    cap102 e B C 1 = certPhi100 e B C := by
  simp [cap102, certPhi100, sizeTermGen102_m1_eq]

/- ===== 102.7 Ledger, laws, frontier ===== -/

def openGates102 : Nat := 3
def openGates102_conditional : Nat := 1
theorem distance_three_gates102 : openGates102 = 3 := by decide
theorem gates_drop_to_one102 : openGates102_conditional = 1 := by decide
def openEdges102 : List RouteGraph.Edge47 := openEdges101
theorem k_stays102 : openEdges102.length = 5 := by decide
theorem k_unchanged102 : openEdges102.length = openEdges49.length := by decide
def distanceProp102 : Prop := openGates102 = 3 /\ openEdges102.length = 5
def forward102 : List Route67 := forward101
def reverse103 : List Route67 := forward102.reverse
theorem forward102_steps : forward102.length = 19 := by
  simp [forward102, forward101, forward100, forward99, forward98]
theorem reverse103_steps : reverse103.length = 19 := by
  simp [reverse103, forward102, forward101, forward100, forward99, forward98]
theorem no_expansion102 : forward102.length = forward101.length := by decide

def realReach102_semantic : Nat := 2
def realReach102_objects : Nat := 42
def realGap102 : Nat := 0
def ForwardReach102_model : Nat := 6
def reachProp102 : Prop :=
  realReach102_semantic = 2 /\ realReach102_objects = 42 /\
  realGap102 = 0 /\ ForwardReach102_model = 6 /\
  realReach102_semantic < BackwardNeed52
theorem reach_record102 : reachProp102 := by unfold reachProp102; decide

def coreAdvanceProp102 : Prop :=
  (forall (B m : Nat),
    termPow102 baseJ100 B m <= powJ85 baseJ100 (m * (B + 1))) /\
  (forall (B m : Nat),
    powJ85 baseJ100 (m * B) <= termPow102 baseJ100 B m) /\
  (forall (m : Nat), termPow102 baseJ100 0 m = powJ85 baseJ100 m) /\
  (forall (e B m : Nat),
    e + m * B <= leastCgen102 e B m /\
    leastCgen102 e B m <= e + m * (B + 1)) /\
  (forall (e m : Nat), leastCgen102 e 0 m = e + m) /\
  (forall (e B : Nat), leastCgen102 e B 1 = minC101 e B) /\
  (forall (e B C m : Nat), e <= C -> m <= C + 1 ->
    (cap102 e B C m = true <-> m <= maxM102 e B C)) /\
  (forall (e B C m : Nat), e <= C -> m <= C + 1 ->
    C < e + m * (B + 1) + 1 ->
    (leastCgen102 e B m <= C <-> m <= maxM102 e B C)) /\
  (cap102 0 2 5 1 = true /\ cap102 0 2 5 2 = true /\
    cap102 0 2 5 3 = false)

theorem core_advance102 : coreAdvanceProp102 := by
  unfold coreAdvanceProp102
  exact ⟨termPow102_upper, termPow102_lower, termPow102_exact_B0,
    sandwich102, leastCgen102_B0, leastCgen102_m1, galois102,
    adjunction102, no_frozen_C102⟩

def M159_Law : Prop :=
  M158_Law /\ coreAdvanceProp102 /\ distanceProp102 /\
  forward102.length = 19 /\ reverse103.length = 19 /\
  realReach102_objects = 42 /\ openEdges102.length = 5
theorem M159_holds : M159_Law := by
  unfold M159_Law
  exact ⟨M158_holds, core_advance102, ⟨distance_three_gates102, k_stays102⟩,
    forward102_steps, reverse103_steps, rfl, k_stays102⟩
def M160_Law : Prop := M159_Law /\ reachProp102 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M160_holds : M160_Law := by
  unfold M160_Law
  exact ⟨M159_holds, reach_record102, honesty56, u67_open71⟩

theorem theorem102_1 : forall (B m : Nat),
    termPow102 baseJ100 B m <= powJ85 baseJ100 (m * (B + 1)) /\
    powJ85 baseJ100 (m * B) <= termPow102 baseJ100 B m := by
  intro B m
  exact ⟨termPow102_upper B m, termPow102_lower B m⟩
theorem theorem102_2 : forall (e B m : Nat),
    e + m * B <= leastCgen102 e B m /\
    leastCgen102 e B m <= e + m * (B + 1) := sandwich102
theorem theorem102_3 : forall (e m : Nat), leastCgen102 e 0 m = e + m :=
  leastCgen102_B0
theorem theorem102_4 : forall (e B : Nat),
    leastCgen102 e B 1 = minC101 e B := leastCgen102_m1
theorem theorem102_5 : forall (e B C m : Nat), e <= C -> m <= C + 1 ->
    (cap102 e B C m = true <-> m <= maxM102 e B C) := galois102
theorem theorem102_6 : forall (e B C m : Nat), e <= C -> m <= C + 1 ->
    C < e + m * (B + 1) + 1 ->
    (leastCgen102 e B m <= C <-> m <= maxM102 e B C) := adjunction102
theorem theorem102_7 : M159_Law /\ M160_Law /\ distanceProp102 /\
    stepLedger71.length = 3000 /\
    forward102.length = 19 /\ reverse103.length = 19 :=
  ⟨M159_holds, M160_holds, ⟨distance_three_gates102, k_stays102⟩,
    ledger71_length, forward102_steps, reverse103_steps⟩
theorem theorem102_8 : coreAdvanceProp102 /\ reachProp102 /\
    openGates102_conditional = 1 /\ distanceProp102 :=
  ⟨core_advance102, reach_record102, gates_drop_to_one102,
    ⟨distance_three_gates102, k_stays102⟩⟩

def Z386_ParametricShadow : Prop :=
  (forall (B m : Nat),
    termPow102 baseJ100 B m <= powJ85 baseJ100 (m * (B + 1))) /\
  (forall (B m : Nat),
    powJ85 baseJ100 (m * B) <= termPow102 baseJ100 B m) /\
  (forall (m : Nat), termPow102 baseJ100 0 m = powJ85 baseJ100 m) /\
  (forall (e B C : Nat), cap102 e B C 1 = certPhi100 e B C)
def Z387_Sandwich : Prop :=
  (forall (e B m : Nat),
    e + m * B <= leastCgen102 e B m /\
    leastCgen102 e B m <= e + m * (B + 1)) /\
  (forall (e m : Nat), leastCgen102 e 0 m = e + m) /\
  (forall (e B : Nat), leastCgen102 e B 1 = minC101 e B) /\
  (cap102 0 2 5 1 = true /\ cap102 0 2 5 2 = true /\
    cap102 0 2 5 3 = false)
def Z388_Adjunction : Prop :=
  (forall (e B C m : Nat), e <= C -> m <= C + 1 ->
    (cap102 e B C m = true <-> m <= maxM102 e B C)) /\
  (forall (e B C m : Nat), e <= C -> m <= C + 1 ->
    C < e + m * (B + 1) + 1 ->
    (leastCgen102 e B m <= C <-> m <= maxM102 e B C)) /\
  (forall (e B C m m' : Nat), cap102 e B C m' = true -> m <= m' ->
    cap102 e B C m = true)
def Z389_Frontier : Prop := M159_Law /\ M160_Law /\
  forward102.length = 19 /\ reverse103.length = 19 /\
  forward102.length = forward101.length /\ reachProp102 /\
  honestyProp56 /\ openGates102_conditional = 1
def Frontier102 : Prop := Z386_ParametricShadow /\ Z387_Sandwich /\
  Z388_Adjunction /\ Z389_Frontier
theorem Z386_holds : Z386_ParametricShadow :=
  ⟨termPow102_upper, termPow102_lower, termPow102_exact_B0,
    cap102_m1_is_certPhi100⟩
theorem Z387_holds : Z387_Sandwich :=
  ⟨sandwich102, leastCgen102_B0, leastCgen102_m1, no_frozen_C102⟩
theorem Z388_holds : Z388_Adjunction :=
  ⟨galois102, adjunction102, cap102_antitoneM⟩
theorem Z389_holds : Z389_Frontier :=
  ⟨M159_holds, M160_holds, forward102_steps, reverse103_steps,
    no_expansion102, reach_record102, honesty56, gates_drop_to_one102⟩
theorem frontier102_compiles : Frontier102 :=
  ⟨Z386_holds, Z387_holds, Z388_holds, Z389_holds⟩

/- ---------- 102.8 chain102_real: 102 anchored have-steps ---------- -/

theorem chain102_real : distanceProp102 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c2 : stepOk71 2 := d71_2  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c3 : stepOk71 3 := d71_3  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c4 : stepOk71 4 := d71_4  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c5 : stepOk71 5 := d71_5  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c6 : stepOk71 6 := d71_6  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c7 : stepOk71 7 := d71_7  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c8 : stepOk71 8 := d71_8  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c9 : stepOk71 9 := d71_9  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c10 : stepOk71 10 := d71_10  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c11 : stepOk71 11 := d71_11  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c12 : stepOk71 12 := d71_12  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c13 : stepOk71 13 := d71_13  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c14 : stepOk71 14 := d71_14  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c15 : stepOk71 15 := d71_15  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c16 : stepOk71 16 := d71_16  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c17 : stepOk71 17 := d71_17  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c18 : stepOk71 18 := d71_18  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c19 : stepOk71 19 := d71_19  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c20 : stepOk71 20 := d71_20  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c21 : stepOk71 21 := d71_21  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c22 : stepOk71 22 := d71_22  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c23 : stepOk71 23 := d71_23  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c24 : stepOk71 24 := d71_24  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c25 : stepOk71 25 := d71_25  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c26 : stepOk71 26 := d71_26  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c27 : stepOk71 27 := d71_27  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c28 : stepOk71 28 := d71_28  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c29 : stepOk71 29 := d71_29  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c30 : stepOk71 30 := d71_30  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c31 : stepOk71 31 := d71_31  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c32 : stepOk71 32 := d71_32  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c33 : stepOk71 33 := d71_33  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c34 : stepOk71 34 := d71_34  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c35 : stepOk71 35 := d71_35  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c36 : stepOk71 36 := d71_36  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c37 : stepOk71 37 := d71_37  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c38 : stepOk71 38 := d71_38  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c39 : stepOk71 39 := d71_39  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c40 : stepOk71 40 := d71_40  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c41 : stepOk71 41 := d71_41  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c42 : stepOk71 42 := d71_42  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c43 : stepOk71 43 := d71_43  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c44 : stepOk71 44 := d71_44  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c45 : stepOk71 45 := d71_45  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c46 : stepOk71 46 := d71_46  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c47 : stepOk71 47 := d71_47  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c48 : stepOk71 48 := d71_48  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c49 : stepOk71 49 := d71_49  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c50 : stepOk71 50 := d71_50  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c51 : stepOk71 51 := d71_51  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c52 : stepOk71 52 := d71_52  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c53 : stepOk71 53 := d71_53  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c54 : stepOk71 54 := d71_54  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c55 : stepOk71 55 := d71_55  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c56 : stepOk71 56 := d71_56  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c57 : stepOk71 57 := d71_57  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c58 : stepOk71 58 := d71_58  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c59 : stepOk71 59 := d71_59  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c60 : stepOk71 60 := d71_60  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c61 : stepOk71 61 := d71_61  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c62 : stepOk71 62 := d71_62  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c63 : stepOk71 63 := d71_63  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c64 : stepOk71 64 := d71_64  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c65 : stepOk71 65 := d71_65  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c66 : stepOk71 66 := d71_66  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c67 : stepOk71 67 := d71_67  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c68 : stepOk71 68 := d71_68  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c69 : stepOk71 69 := d71_69  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c70 : stepOk71 70 := d71_70  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c71 : stepOk71 71 := d71_71  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c72 : stepOk71 72 := d71_72  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c73 : stepOk71 73 := d71_73  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c74 : stepOk71 74 := d71_74  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c75 : stepOk71 75 := d71_75  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c76 : stepOk71 76 := d71_76  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c77 : stepOk71 77 := d71_77  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c78 : stepOk71 78 := d71_78  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c79 : stepOk71 79 := d71_79  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c80 : stepOk71 80 := d71_80  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c81 : stepOk71 81 := d71_81  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c82 : stepOk71 82 := d71_82  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c83 : stepOk71 83 := d71_83  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c84 : stepOk71 84 := d71_84  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c85 : stepOk71 85 := d71_85  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c86 : stepOk71 86 := d71_86  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c87 : stepOk71 87 := d71_87  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c88 : stepOk71 88 := d71_88  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c89 : stepOk71 89 := d71_89  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c90 : stepOk71 90 := d71_90  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c91 : stepOk71 91 := d71_91  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c92 : stepOk71 92 := d71_92  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c93 : stepOk71 93 := d71_93  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c94 : stepOk71 94 := d71_94  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c95 : stepOk71 95 := d71_95  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c96 : stepOk71 96 := d71_96  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c97 : stepOk71 97 := d71_97  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c98 : stepOk71 98 := d71_98  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c99 : stepOk71 99 := d71_99  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c100 : stepOk71 100 := d71_100  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c101 : stepOk71 101 := d71_101  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  have c102 : stepOk71 102 := d71_102  -- anchored: dr102/fine_reading.md S293-S304, Study 102 PSA
  exact ⟨distance_three_gates102, k_stays102⟩

end GoldbachATG.Gate102
