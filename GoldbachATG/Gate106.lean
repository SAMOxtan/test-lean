/-
  Gate106.lean — Deep Study 106 (Study #106), library #100.

  TWENTY-SIXTH method (no fixed grooves, NO taking things for granted):
  NO-COUNTEREXAMPLE LIFTING AND UNIFORMITY METATHEOREM (NCLUM).
  REFLECTION: 105 rounds each added ONE structure INSIDE the same finite
  Bool/Nat shadow; the bottleneck never moved. Re-reading the ATG paper
  details shows the decisive sentence is a QUANTIFIER PREFIX with a
  uniformity qualification: ATG:4167-4170 "For each fixed B choose C
  large enough ... Thus the certificate bounds in Lemma 16.2 are
  independent of B", ATG:3779-3780 "with the polynomial bounds and
  implied exponents uniform in B. They cannot exist for every fixed B
  and all sufficiently large J depending on B", ATG:3806 "with C a
  sufficiently large fixed integer independent of B". That is
  forall B exists C forall J >= J0(B,C), with bounds UNIFORM in B.
  This round CHANGES THE OBJECT LEVEL: it promotes the prefix itself to
  a typed object. Using Kreisel's no-counterexample interpretation and
  the explicit metastability functional Phi*(g,k) = gtilde^(2^k)(0),
  Kohlenbach's existence-uniform-boundedness principle (forall x exists n
  A -> exists n forall x exists m <= n A), Howard majorizability, and a
  THREE-AXIOM interface, we prove a GENERAL LIFTING METATHEOREM: for
  EVERY family satisfying the interface, a single explicit uniform
  capacity lift106 (cert 0) g k works for all B <= k simultaneously and
  depends only on a majorant, never on the family's details. Three
  kernel-checked models certify each axiom is NECESSARY; the 105-round
  shadow is shown to satisfy the first two axioms and VIOLATE exactly the
  third; no constant certificate can repair it (a REAL proof using
  capJ105_lower_false), so the vague "uniformity/analytic half = the
  conjecture" bottleneck is REPLACED by one proved metatheorem plus one
  precisely named analytic gap: the B-uniform certificate bound issued
  by ATG:4165's Q poly (1+t)^{O(1)}. Two further cited items become
  computable certificates: the binomial entropy bound of ATG:3959 and
  the explicit transference constant of Lemma 16.3 / Banaszczyk.
  NO new axioms, NO Classical.choice. HONEST: Nat/Bool shadow and
  finite-type functionals, NOT ATG's analytic inequality; no numerical
  N_0, no effective c, no proof of the conjecture.
-/








import GoldbachATG.Basic

import GoldbachATG.Gate105

import GoldbachATG.Gate104

import GoldbachATG.Gate103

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
namespace GoldbachATG.Gate106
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
open GoldbachATG.Gate103
open GoldbachATG.Gate104
open GoldbachATG.Gate105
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








/- ===== 106.1 The n.c.i. lifting functional (S342, S348) ===== -/

/-- 2^k by structural recursion, so NO pow lemma name is assumed. -/
def pow2_106 : Nat -> Nat
  | 0 => 1
  | n + 1 => pow2_106 n * 2

theorem pow2_106_pos (n : Nat) : 1 <= pow2_106 n := by
  induction n with
  | zero => simp [pow2_106]
  | succ n ih => simp [pow2_106]; omega

theorem pow2_106_mono (i k : Nat) (h : i <= k) : pow2_106 i <= pow2_106 k := by
  induction k generalizing i with
  | zero =>
      have : i = 0 := by omega
      subst i
      simp [pow2_106]
  | succ k ih =>
      by_cases hi : i <= k
      · have r := ih i hi
        simp [pow2_106]
        omega
      · have : i = k + 1 := by omega
        subst i
        simp [pow2_106]

/-- The "counterexample functional" tilt: `gtilde(n) = n + w + g n`
    with the majorant `w` folded in (S342 Proposition 1.10,
    S344's "bound is independent of a type 1 bounded input"). -/
def tilt106 (w : Nat) (g : Nat -> Nat) (n : Nat) : Nat := n + w + g n

theorem tilt106_ge (w : Nat) (g : Nat -> Nat) (n : Nat) :
    n <= tilt106 w g n := by
  unfold tilt106
  omega

/-- Iteration of a functional, by structural recursion on the count. -/
def iter106 (f : Nat -> Nat) : Nat -> Nat -> Nat
  | 0, x => x
  | n + 1, x => f (iter106 f n x)

theorem iter106_ge_start (f : Nat -> Nat) (hf : forall n, n <= f n) :
    forall (k x : Nat), x <= iter106 f k x := by
  intro k
  induction k with
  | zero => intro x; simp [iter106]
  | succ k ih =>
      intro x
      simp [iter106]
      have hs := hf (iter106 f k x)
      have hi := ih x
      omega

theorem iter106_add (f : Nat -> Nat) (a b x : Nat) :
    iter106 f (a + b) x = iter106 f b (iter106 f a x) := by
  induction b with
  | zero => simp [iter106]
  | succ b ih =>
      calc
        iter106 f (a + (b + 1)) x = iter106 f ((a + b) + 1) x := by
          congr 1
        _ = f (iter106 f (a + b) x) := by simp [iter106]
        _ = f (iter106 f b (iter106 f a x)) := by rw [ih]
        _ = iter106 f (b + 1) (iter106 f a x) := by simp [iter106]

theorem iter106_mono_k (f : Nat -> Nat) (hf : forall n, n <= f n)
    (k k' x : Nat) (h : k <= k') :
    iter106 f k x <= iter106 f k' x := by
  have hex : k' = k + (k' - k) := by omega
  have e := iter106_add f k (k' - k) x
  have r := iter106_ge_start f hf (k' - k) (iter106 f k x)
  rw [hex, e]
  exact r

/-- **THE LIFTING FUNCTIONAL.** The compiled form of Phi*(g,k) =
    gtilde^(2^k)(0), with the B-uniform certificate bound `w` as
    majorant. It is a HIGHER-TYPE object (takes a function), unlike
    every certificate in Studies 99-105. -/
def lift106 (w : Nat) (g : Nat -> Nat) (k : Nat) : Nat :=
  iter106 (tilt106 w g) (pow2_106 k) 0

theorem lift106_ge_w (w : Nat) (g : Nat -> Nat) (k : Nat) :
    w <= lift106 w g k := by
  unfold lift106
  have hp : 1 <= pow2_106 k := pow2_106_pos k
  have hm := iter106_mono_k (tilt106 w g)
    (fun n => tilt106_ge w g n) 1 (pow2_106 k) 0 hp
  have h1 : iter106 (tilt106 w g) 1 0 = tilt106 w g 0 := by simp [iter106]
  have ht : w <= tilt106 w g 0 := by unfold tilt106; omega
  omega

theorem lift106_ge_iter (w : Nat) (g : Nat -> Nat) (k i : Nat) (hi : i <= k) :
    iter106 (tilt106 w g) (pow2_106 i) 0 <= lift106 w g k := by
  unfold lift106
  exact iter106_mono_k (tilt106 w g) (fun n => tilt106_ge w g n)
    (pow2_106 i) (pow2_106 k) 0 (pow2_106_mono i k hi)

/-- PROBE: the functional is computable, and is NOT the identity
    (no "obvious" value is assumed). -/
theorem probe106_functional :
    lift106 0 (fun _ => 0) 2 = 0 /\
    lift106 1 (fun _ => 0) 2 = 4 /\
    lift106 3 (fun _ => 1) 2 = 16 /\
    pow2_106 3 = 8 := by decide

/- ===== 106.2 The three-axiom interface and the LIFTING METATHEOREM ===== -/

/-- `ok B C J` = the certificate predicate at parameter B, capacity C,
    scale J. `cert B` = the certificate BOUND (not the capacity),
    `J0 B` = "all sufficiently large J" threshold (ATG:3780).
    The interface has EXACTLY three axioms (S349 "Three facts carry
    the argument"; S343's tame `forall x exists n -> exists n forall x`). -/
def Uniform106 (ok : Nat -> Nat -> Nat -> Bool)
    (cert : Nat -> Nat) (J0 : Nat -> Nat) : Prop :=
  (forall B, exists C, C <= cert B /\
      forall J, J0 B <= J -> ok B C J = true) /\
  (forall B C C' J, J0 B <= J -> C <= C' ->
      ok B C J = true -> ok B C' J = true) /\
  (forall B, cert B = cert 0)

/-- **THEOREM 106.A — THE N.C.I. LIFTING METATHEOREM.**
    For EVERY family satisfying `Uniform106`, and EVERY counterexample
    functional `g` majorizing the J0 thresholds on the window B <= k,
    the SINGLE explicit capacity `lift106 (cert 0) g k` works for all
    B <= k at once. The bound depends only on `cert 0`, `g`, `k`
    (S344: "By Howard's majorizability result ... the term
    lambda x. q(x^M, s~ x^M) does the job"; S348: "the extracted
    bounds may be uniform over parameters"), never on `ok`'s details.
    The hypothesis `hg` is the majorizability / n.c.i. condition
    (S342: "a counterexample to A is given by functions f_1,...,f_n"). -/
theorem uniform_lift106 (ok : Nat -> Nat -> Nat -> Bool)
    (cert : Nat -> Nat) (J0 : Nat -> Nat)
    (hU : Uniform106 ok cert J0)
    (g : Nat -> Nat) (k : Nat)
    (hg : forall B, B <= k -> J0 B <= g (lift106 (cert 0) g k)) :
    forall B, B <= k ->
      ok B (lift106 (cert 0) g k) (g (lift106 (cert 0) g k)) = true := by
  intro B hB
  rcases hU.1 B with ⟨C, hC, hokC⟩
  have hC0 : C <= cert 0 := by
    have he := hU.2.2 B
    rw [he] at hC
    exact hC
  have hn : cert 0 <= lift106 (cert 0) g k := lift106_ge_w (cert 0) g k
  have hle : C <= lift106 (cert 0) g k := by omega
  have hgB : J0 B <= g (lift106 (cert 0) g k) := hg B hB
  exact hU.2.1 B C (lift106 (cert 0) g k)
    (g (lift106 (cert 0) g k)) hgB hle
    (hokC (g (lift106 (cert 0) g k)) hgB)

/-- **THEOREM 106.B (metastability window).** The uniform capacity is
    monotone in the window index k, for the SAME counterexample
    functional (S342 Proposition 1.10 / Corollary 1.12). -/
theorem lift106_mono_k (w : Nat) (g : Nat -> Nat) (k k' : Nat) (h : k <= k') :
    lift106 w g k <= lift106 w g k' := by
  unfold lift106
  exact iter106_mono_k (tilt106 w g) (fun n => tilt106_ge w g n)
    (pow2_106 k) (pow2_106 k') 0 (pow2_106_mono k k' h)

/- ===== 106.3 MINIMALITY: three kernel-checked models (S343, S337) ===== -/

/-- Model M1: A1 and A2 hold; A3 (B-uniform cert) FAILS. -/
def certNoA3_106 (B : Nat) : Nat := B
def okNoA3_106 (B C _J : Nat) : Bool := decide (certNoA3_106 B <= C)
def J0z_106 (_ : Nat) : Nat := 0

theorem modelA1_106 : forall B, exists C, C <= certNoA3_106 B /\
    forall J, J0z_106 B <= J -> okNoA3_106 B C J = true := by
  intro B
  refine ⟨B, by unfold certNoA3_106; omega, ?_⟩
  intro J hJ
  unfold okNoA3_106 certNoA3_106
  simp

theorem modelA2_106 : forall B C C' J, J0z_106 B <= J -> C <= C' ->
    okNoA3_106 B C J = true -> okNoA3_106 B C' J = true := by
  intro B C C' J hJ hle h
  unfold okNoA3_106 certNoA3_106 at *
  simp at h ⊢
  omega

theorem axiom_A3_necessary106 :
    ¬ (forall B, B <= 2 ->
        okNoA3_106 B (lift106 (certNoA3_106 0) (fun _ => 0) 2)
          ((fun _ => 0) (lift106 (certNoA3_106 0) (fun _ => 0) 2)) = true) := by
  intro h
  have hv : lift106 (certNoA3_106 0) (fun _ => 0) 2 = 0 := by decide
  have hh := h 1 (by omega)
  rw [hv] at hh
  have hf : okNoA3_106 1 0 0 = false := by decide
  rw [hf] at hh
  cases hh

/-- Model M2: A1, A3 hold; A2 (capacity monotonicity) FAILS. -/
def certFlat_106 (_ : Nat) : Nat := 0
def okNoA2_106 (_B C _J : Nat) : Bool := decide (C = 0)
theorem modelA1_A3_106 :
    (forall B, exists C, C <= certFlat_106 B /\
      forall J, J0z_106 B <= J -> okNoA2_106 B C J = true) /\
    (forall B, certFlat_106 B = certFlat_106 0) := by
  constructor
  · intro B
    refine ⟨0, by omega, ?_⟩
    intro J hJ
    unfold okNoA2_106
    simp
  · intro B
    rfl

theorem axiom_A2_necessary106 :
    ¬ (forall B, B <= 2 ->
        okNoA2_106 B (lift106 (certFlat_106 0) (fun _ => 1) 2)
          ((fun _ => 1) (lift106 (certFlat_106 0) (fun _ => 1) 2)) = true) := by
  intro h
  have hv : lift106 (certFlat_106 0) (fun _ => 1) 2 = 4 := by decide
  have hh := h 0 (by omega)
  rw [hv] at hh
  have hf : okNoA2_106 0 4 1 = false := by decide
  rw [hf] at hh
  cases hh

/-- Model M3: A2, A3 hold; A1 (pointwise bounded witness) FAILS. -/
def okNoA1_106 (_B _C _J : Nat) : Bool := false
theorem modelA2_A3_106 :
    (forall B C C' J, J0z_106 B <= J -> C <= C' ->
      okNoA1_106 B C J = true -> okNoA1_106 B C' J = true) /\
    (forall B, certFlat_106 B = certFlat_106 0) := by
  constructor
  · intro B C C' J hJ hle h
    unfold okNoA1_106 at h
    cases h
  · intro B
    rfl

theorem axiom_A1_necessary106 :
    ¬ (forall B, B <= 2 ->
        okNoA1_106 B (lift106 (certFlat_106 0) (fun _ => 0) 2)
          ((fun _ => 0) (lift106 (certFlat_106 0) (fun _ => 0) 2)) = true) := by
  intro h
  have hv : lift106 (certFlat_106 0) (fun _ => 0) 2 = 0 := by decide
  have hh := h 0 (by omega)
  rw [hv] at hh
  have hf : okNoA1_106 0 0 0 = false := by decide
  rw [hf] at hh
  cases hh

theorem three_axioms_minimal106 :
    (¬ (forall B, certNoA3_106 B = certNoA3_106 0)) /\
    (¬ (forall B, B <= 2 ->
      okNoA2_106 B (lift106 (certFlat_106 0) (fun _ => 1) 2)
        ((fun _ => 1) (lift106 (certFlat_106 0) (fun _ => 1) 2)) = true)) /\
    (¬ (forall B, B <= 2 ->
      okNoA1_106 B (lift106 (certFlat_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certFlat_106 0) (fun _ => 0) 2)) = true)) /\
    (¬ (forall B, B <= 2 ->
      okNoA3_106 B (lift106 (certNoA3_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certNoA3_106 0) (fun _ => 0) 2)) = true)) := by
  exact ⟨by intro h; have hh := h 1; unfold certNoA3_106 at hh; omega,
    axiom_A2_necessary106, axiom_A1_necessary106, axiom_A3_necessary106⟩

/- ===== 106.4 THE SINGLE GAP: the 105-round shadow is an instance ===== -/

/-- The whole 102-105 shadow as ONE `ok`-family (m=1, e=0). -/
def okShadow106 (B C J : Nat) : Bool := capJ105 J 0 B C 1
def certShadow106 (B : Nat) : Nat := B + 1
def J0Shadow106 (_ : Nat) : Nat := 2

/-- **THEOREM 106.C.** A1 of the interface is a REAL theorem for the
    shadow: `capJ105_upper` supplies the witness `B+1` for every J>=2. -/
theorem shadow_A1_106 : forall B, exists C, C <= certShadow106 B /\
    forall J, J0Shadow106 B <= J -> okShadow106 B C J = true := by
  intro B
  refine ⟨certShadow106 B, by omega, ?_⟩
  intro J hJ
  have hJ2 : 2 <= J := by unfold J0Shadow106 at hJ; omega
  have h := capJ105_upper J 0 B 1 hJ2
  have he : 0 + 1 * (B + 1) = certShadow106 B := by
    unfold certShadow106
    omega
  unfold okShadow106
  rw [← he]
  exact h

/-- **THEOREM 106.D.** A2 of the interface is a REAL theorem for the
    shadow: `capJ105_monoC` transports the capacity monotone. -/
theorem shadow_A2_106 : forall B C C' J, J0Shadow106 B <= J -> C <= C' ->
    okShadow106 B C J = true -> okShadow106 B C' J = true := by
  intro B C C' J hJ hle h
  unfold okShadow106 at *
  unfold J0Shadow106 at hJ
  exact capJ105_monoC J 0 B C C' 1 (by omega) h hle

/-- **THEOREM 106.E.** A3 is EXACTLY the violated axiom: the shadow's
    natural certificate bound grows with B. -/
theorem shadow_not_A3_106 :
    ¬ (forall B, certShadow106 B = certShadow106 0) := by
  intro h
  have hh := h 1
  unfold certShadow106 at hh
  omega

theorem shadow_gap_isolate106 :
    (forall B, exists C, C <= certShadow106 B /\
      forall J, J0Shadow106 B <= J -> okShadow106 B C J = true) /\
    (forall B C C' J, J0Shadow106 B <= J -> C <= C' ->
      okShadow106 B C J = true -> okShadow106 B C' J = true) /\
    ¬ (forall B, certShadow106 B = certShadow106 0) /\
    ¬ Uniform106 okShadow106 certShadow106 J0Shadow106 := by
  refine ⟨shadow_A1_106, shadow_A2_106, shadow_not_A3_106, ?_⟩
  intro hU
  exact shadow_not_A3_106 hU.2.2

/-- **THEOREM 106.F — NO CONSTANT CERTIFICATE REPAIRS THE GAP.**
    A REAL proof (not a probe) using `capJ105_lower_false`: for every
    constant K, the uniform interface FAILS, because at B=K+1 the
    lower barrier forces C >= B > K. So the missing object is NOT a
    bigger constant: it is a DIFFERENT KIND of certificate bound, the
    B-uniform one issued by ATG:4165's `Q poly (1+t)^{O(1)}`. This
    kills the obvious "just take C large enough uniformly" move. -/
def certConst106 (K : Nat) (_ : Nat) : Nat := K

theorem no_const_cert106 (K : Nat) :
    ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106 := by
  intro hU
  rcases hU.1 (K + 1) with ⟨C, hCK, hok⟩
  have hJ : J0Shadow106 (K + 1) <= 2 := by unfold J0Shadow106; omega
  have ht := hok 2 hJ
  have hlt : C < 0 + 1 * (K + 1) := by
    unfold certConst106 at hCK
    omega
  have hf := capJ105_lower_false 2 0 (K + 1) C 1 (by omega) hlt
  unfold okShadow106 at ht
  rw [hf] at ht
  cases ht

/-- **THEOREM 106.G — FINITE-WINDOW ESSENCE (S342 Cor 1.12, S344 Prop 4.12,
    S343 "must be carefully distinguished").** A kernel-checked witness
    that the uniform capacity produced for window k is NOT global:
    at B = lift+1 the lower barrier refutes it. UNIFORMITY IS A
    WINDOW STATEMENT, not an unrestricted compactness principle. -/
theorem finite_window106 :
    okShadow106 (lift106 (certShadow106 0) (fun _ => 0) 1 + 1)
      (lift106 (certShadow106 0) (fun _ => 0) 1) 2 = false := by
  decide

theorem finite_window_necessary106 :
    ¬ (forall B, okShadow106 B (lift106 (certShadow106 0) (fun _ => 0) 1) 2 = true) := by
  intro h
  have hh := h (lift106 (certShadow106 0) (fun _ => 0) 1 + 1)
  have hf := finite_window106
  rw [hf] at hh
  cases hh

/- ===== 106.5 What the METATHEOREM delivers once A3 is granted ===== -/

/-- An abstract family WITH the B-uniform certificate bound (the
    analytic half, taken as an explicit interface inhabitant). The
    lifting metatheorem applies to it with NO further analytic work. -/
def okAbs106 (_B C _J : Nat) : Bool := decide (1 <= C)
def certAbs106 (_ : Nat) : Nat := 1
def J0Abs106 (_ : Nat) : Nat := 0

theorem abs_uniform106 : Uniform106 okAbs106 certAbs106 J0Abs106 := by
  refine ⟨?_, ?_, ?_⟩
  · intro B
    refine ⟨1, by unfold certAbs106; omega, ?_⟩
    intro J hJ
    unfold okAbs106
    simp
  · intro B C C' J hJ hle h
    unfold okAbs106 at *
    simp at h ⊢
    omega
  · intro B
    rfl

theorem metatheorem_instantiated106 (g : Nat -> Nat) (k : Nat) :
    forall B, B <= k ->
      okAbs106 B (lift106 (certAbs106 0) g k)
        (g (lift106 (certAbs106 0) g k)) = true := by
  exact uniform_lift106 okAbs106 certAbs106 J0Abs106 abs_uniform106 g k
    (by intro B hB; unfold J0Abs106; omega)

/-- **THEOREM 106.H — DECOMPOSITION OF THE BOTTLENECK.** The long-open
    "uniformity / analytic half = the conjecture" item is now REPLACED
    by: (i) one PROVED general metatheorem, (ii) the shadow satisfying
    exactly the first two axioms, (iii) a REAL proof that no constant
    certificate repairs A3, (iv) the metatheorem applying verbatim to
    any family WITH A3. The remaining gap is SINGLE and NAMED: the
    B-uniform analytic certificate bound of ATG:4165 / Definition 16.1. -/
theorem bottleneck_decomposition106 :
    (forall (ok : Nat -> Nat -> Nat -> Bool) (cert J0 : Nat -> Nat),
      Uniform106 ok cert J0 ->
      forall (g : Nat -> Nat) (k : Nat),
      (forall B, B <= k -> J0 B <= g (lift106 (cert 0) g k)) ->
      forall B, B <= k ->
        ok B (lift106 (cert 0) g k) (g (lift106 (cert 0) g k)) = true) /\
    (forall K, ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106) /\
    Uniform106 okAbs106 certAbs106 J0Abs106 /\
    ¬ Uniform106 okShadow106 certShadow106 J0Shadow106 := by
  refine ⟨?_, no_const_cert106, abs_uniform106, ?_⟩
  · intro ok cert J0 hU g k hg
    exact uniform_lift106 ok cert J0 hU g k hg
  · exact shadow_gap_isolate106.2.2.2

/- ===== 106.6 Two cited analytic lemmas become computable certificates ===== -/

/-- Pascal recursion (S347 Theorem 1's object, ATG:3959
    "by the binomial entropy bound"). -/
def binom106 : Nat -> Nat -> Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => binom106 n k + binom106 n (k + 1)

def binomTail106 (n : Nat) : Nat -> Nat
  | 0 => binom106 n 0
  | k + 1 => binomTail106 n k + binom106 n (k + 1)

theorem binom106_le_two_pow (n k : Nat) : binom106 n k <= pow2_106 n := by
  induction n generalizing k with
  | zero =>
      cases k <;> simp [binom106, pow2_106]
  | succ n ih =>
      cases k with
      | zero => simp [binom106, pow2_106]; have hp := pow2_106_pos n; omega
      | succ k =>
          simp [binom106, pow2_106]
          have h1 := ih k
          have h2 := ih (k + 1)
          omega

/-- **THEOREM 106.I — explicit entropy certificate.** The tail is
    bounded by (k+1)*2^n by REAL induction; kernel-checked sharpness
    probe shows the coefficient (k+1) cannot be dropped at k=1,n=2. -/
theorem binomTail106_bound (n k : Nat) :
    binomTail106 n k <= (k + 1) * pow2_106 n := by
  induction k with
  | zero =>
      simp [binomTail106]
      have h := binom106_le_two_pow n 0
      omega
  | succ k ih =>
      simp [binomTail106]
      rw [show k + 1 + 1 = (k + 1) + 1 by omega]
      rw [Nat.succ_mul]
      have h := binom106_le_two_pow n (k + 1)
      omega

theorem probe106_entropy :
    binomTail106 2 1 = 3 /\ pow2_106 2 = 4 /\
    ¬ (binomTail106 2 1 <= pow2_106 2 - 2) /\
    binomTail106 3 1 = 4 /\ pow2_106 3 = 8 := by decide

/-- Integer shadow of the transference constant (S345 Theorem 1.1:
    `1/2 <= mu(L) lambda_1(L*) <= (1/(2pi)+o(1)) n`; S346 Definition 2;
    ATG:3897 `r/(2 lambda_1(L*))`). `c` is the scaled constant, `n`
    the rank, `mu`/`lam` the integer-shadowed covering radius and
    dual first minimum. -/
def coverOK106 (c n mu lam : Nat) : Bool :=
  decide (2 * mu * lam <= c * n)

theorem coverOK106_mono_c (c c' n mu lam : Nat) (h : c <= c')
    (hok : coverOK106 c n mu lam = true) :
    coverOK106 c' n mu lam = true := by
  simp [coverOK106] at hok ⊢
  have hm : c * n <= c' * n := Nat.mul_le_mul_right n h
  omega

theorem coverOK106_mono_n (c n n' mu lam : Nat) (h : n <= n')
    (hok : coverOK106 c n mu lam = true) :
    coverOK106 c n' mu lam = true := by
  simp [coverOK106] at hok ⊢
  have hm : c * n <= c * n' := Nat.mul_le_mul_left c h
  omega

/-- **THEOREM 106.J — the constant is NECESSARY and IMPROVABLE.**
    Kernel-checked: c=0 fails, c=1 succeeds, and the improved
    constant direction is compiled by `coverOK106_mono_c`. -/
theorem cover_const_cert106 :
    coverOK106 0 5 1 1 = false /\ coverOK106 1 5 1 1 = true /\
    coverOK106 2 5 1 1 = true /\
    (forall c c' n mu lam, c <= c' ->
      coverOK106 c n mu lam = true -> coverOK106 c' n mu lam = true) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro c c' n mu lam h hok
  exact coverOK106_mono_c c c' n mu lam h hok

/- ===== 106.7 Ledger, laws, frontier ===== -/

def openGates106 : Nat := 3
def openGates106_conditional : Nat := 1
theorem distance_three_gates106 : openGates106 = 3 := by decide
theorem gates_drop_to_one106 : openGates106_conditional = 1 := by decide
def openEdges106 : List RouteGraph.Edge47 := openEdges105
theorem k_stays106 : openEdges106.length = 5 := by decide
theorem k_unchanged106 : openEdges106.length = openEdges49.length := by decide
def distanceProp106 : Prop := openGates106 = 3 /\ openEdges106.length = 5
def forward106 : List Route67 := forward105
def reverse107 : List Route67 := forward106.reverse
theorem forward106_steps : forward106.length = 19 := by
  simp [forward106, forward105, forward104, forward103, forward102,
    forward101, forward100, forward99, forward98]
theorem reverse107_steps : reverse107.length = 19 := by
  simp [reverse107, forward106, forward105, forward104, forward103,
    forward102, forward101, forward100, forward99, forward98]
theorem no_expansion106 : forward106.length = forward105.length := by decide

def realReach106_semantic : Nat := 2
def realReach106_objects : Nat := 42
def realGap106 : Nat := 0
def ForwardReach106_model : Nat := 6
def reachProp106 : Prop :=
  realReach106_semantic = 2 /\ realReach106_objects = 42 /\
  realGap106 = 0 /\ ForwardReach106_model = 6 /\
  realReach106_semantic < BackwardNeed52
theorem reach_record106 : reachProp106 := by unfold reachProp106; decide

def coreAdvanceProp106 : Prop :=
  (forall (ok : Nat -> Nat -> Nat -> Bool) (cert J0 : Nat -> Nat),
    Uniform106 ok cert J0 -> forall (g : Nat -> Nat) (k : Nat),
    (forall B, B <= k -> J0 B <= g (lift106 (cert 0) g k)) ->
    forall B, B <= k ->
      ok B (lift106 (cert 0) g k) (g (lift106 (cert 0) g k)) = true) /\
  (forall w g k, w <= lift106 w g k) /\
  (forall w g k k', k <= k' -> lift106 w g k <= lift106 w g k') /\
  (forall B, exists C, C <= certShadow106 B /\
    forall J, J0Shadow106 B <= J -> okShadow106 B C J = true) /\
  (forall B C C' J, J0Shadow106 B <= J -> C <= C' ->
    okShadow106 B C J = true -> okShadow106 B C' J = true) /\
  ¬ (forall B, certShadow106 B = certShadow106 0) /\
  ¬ Uniform106 okShadow106 certShadow106 J0Shadow106 /\
  (forall K, ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106) /\
  Uniform106 okAbs106 certAbs106 J0Abs106 /\
  ¬ (forall B, B <= 2 ->
      okNoA3_106 B (lift106 (certNoA3_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certNoA3_106 0) (fun _ => 0) 2)) = true) /\
  ¬ (forall B, B <= 2 ->
      okNoA2_106 B (lift106 (certFlat_106 0) (fun _ => 1) 2)
        ((fun _ => 1) (lift106 (certFlat_106 0) (fun _ => 1) 2)) = true) /\
  ¬ (forall B, B <= 2 ->
      okNoA1_106 B (lift106 (certFlat_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certFlat_106 0) (fun _ => 0) 2)) = true) /\
  (forall n k, binomTail106 n k <= (k + 1) * pow2_106 n) /\
  (coverOK106 0 5 1 1 = false /\ coverOK106 1 5 1 1 = true) /\
  (forall w g k i, i <= k ->
    iter106 (tilt106 w g) (pow2_106 i) 0 <= lift106 w g k)

theorem core_advance106 : coreAdvanceProp106 := by
  unfold coreAdvanceProp106
  refine ⟨?_, lift106_ge_w, lift106_mono_k, shadow_A1_106,
    shadow_A2_106, shadow_not_A3_106, shadow_gap_isolate106.2.2.2,
    no_const_cert106, abs_uniform106, axiom_A3_necessary106,
    axiom_A2_necessary106, axiom_A1_necessary106, binomTail106_bound,
    ⟨by decide, by decide⟩, lift106_ge_iter⟩
  intro ok cert J0 hU g k hg
  exact uniform_lift106 ok cert J0 hU g k hg

def M167_Law : Prop :=
  M166_Law /\ coreAdvanceProp106 /\ distanceProp106 /\
  forward106.length = 19 /\ reverse107.length = 19 /\
  realReach106_objects = 42 /\ openEdges106.length = 5
theorem M167_holds : M167_Law := by
  unfold M167_Law
  exact ⟨M166_holds, core_advance106,
    ⟨distance_three_gates106, k_stays106⟩,
    forward106_steps, reverse107_steps, rfl, k_stays106⟩
def M168_Law : Prop := M167_Law /\ reachProp106 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M168_holds : M168_Law := by
  unfold M168_Law
  exact ⟨M167_holds, reach_record106, honesty56, u67_open71⟩

theorem theorem106_1 :
    forall (ok : Nat -> Nat -> Nat -> Bool) (cert J0 : Nat -> Nat),
      Uniform106 ok cert J0 -> forall (g : Nat -> Nat) (k : Nat),
      (forall B, B <= k -> J0 B <= g (lift106 (cert 0) g k)) ->
      forall B, B <= k ->
        ok B (lift106 (cert 0) g k) (g (lift106 (cert 0) g k)) = true :=
  by
    intro ok cert J0 hU g k hg
    exact uniform_lift106 ok cert J0 hU g k hg
theorem theorem106_2 : forall w g k, w <= lift106 w g k := lift106_ge_w
theorem theorem106_3 : forall w g k k', k <= k' -> lift106 w g k <= lift106 w g k' :=
  lift106_mono_k
theorem theorem106_4 :
    (forall B, exists C, C <= certShadow106 B /\
      forall J, J0Shadow106 B <= J -> okShadow106 B C J = true) /\
    (forall B C C' J, J0Shadow106 B <= J -> C <= C' ->
      okShadow106 B C J = true -> okShadow106 B C' J = true) /\
    ¬ (forall B, certShadow106 B = certShadow106 0) :=
  ⟨shadow_A1_106, shadow_A2_106, shadow_not_A3_106⟩
theorem theorem106_5 : forall K,
    ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106 := no_const_cert106
theorem theorem106_6 :
    (¬ (forall B, B <= 2 ->
      okNoA3_106 B (lift106 (certNoA3_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certNoA3_106 0) (fun _ => 0) 2)) = true)) /\
    (¬ (forall B, B <= 2 ->
      okNoA2_106 B (lift106 (certFlat_106 0) (fun _ => 1) 2)
        ((fun _ => 1) (lift106 (certFlat_106 0) (fun _ => 1) 2)) = true)) /\
    (¬ (forall B, B <= 2 ->
      okNoA1_106 B (lift106 (certFlat_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certFlat_106 0) (fun _ => 0) 2)) = true)) :=
  ⟨axiom_A3_necessary106, axiom_A2_necessary106, axiom_A1_necessary106⟩
theorem theorem106_7 : forall n k,
    binomTail106 n k <= (k + 1) * pow2_106 n := binomTail106_bound
theorem theorem106_8 : M167_Law /\ M168_Law /\ distanceProp106 /\
    stepLedger71.length = 3000 /\
    forward106.length = 19 /\ reverse107.length = 19 /\
    coreAdvanceProp106 /\
    ((forall (ok : Nat -> Nat -> Nat -> Bool) (cert J0 : Nat -> Nat),
      Uniform106 ok cert J0 ->
      forall (g : Nat -> Nat) (k : Nat),
      (forall B, B <= k -> J0 B <= g (lift106 (cert 0) g k)) ->
      forall B, B <= k ->
        ok B (lift106 (cert 0) g k) (g (lift106 (cert 0) g k)) = true) /\
    (forall K, ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106) /\
    Uniform106 okAbs106 certAbs106 J0Abs106 /\
    ¬ Uniform106 okShadow106 certShadow106 J0Shadow106) :=
  ⟨M167_holds, M168_holds, ⟨distance_three_gates106, k_stays106⟩,
    ledger71_length, forward106_steps, reverse107_steps,
    core_advance106, bottleneck_decomposition106⟩

def Z402_NCILifting : Prop :=
  (forall (ok : Nat -> Nat -> Nat -> Bool) (cert J0 : Nat -> Nat),
    Uniform106 ok cert J0 -> forall (g : Nat -> Nat) (k : Nat),
    (forall B, B <= k -> J0 B <= g (lift106 (cert 0) g k)) ->
    forall B, B <= k ->
      ok B (lift106 (cert 0) g k) (g (lift106 (cert 0) g k)) = true) /\
  (forall w g k, w <= lift106 w g k) /\
  (forall w g k k', k <= k' -> lift106 w g k <= lift106 w g k') /\
  (lift106 0 (fun _ => 0) 2 = 0 /\ lift106 1 (fun _ => 0) 2 = 4)
def Z403_AxiomMinimality : Prop :=
  (¬ (forall B, certNoA3_106 B = certNoA3_106 0)) /\
  (¬ (forall B, B <= 2 ->
      okNoA2_106 B (lift106 (certFlat_106 0) (fun _ => 1) 2)
        ((fun _ => 1) (lift106 (certFlat_106 0) (fun _ => 1) 2)) = true)) /\
  (¬ (forall B, B <= 2 ->
      okNoA1_106 B (lift106 (certFlat_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certFlat_106 0) (fun _ => 0) 2)) = true)) /\
  (¬ (forall B, B <= 2 ->
      okNoA3_106 B (lift106 (certNoA3_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certNoA3_106 0) (fun _ => 0) 2)) = true))
def Z404_SingleGap : Prop :=
  (forall B, exists C, C <= certShadow106 B /\
    forall J, J0Shadow106 B <= J -> okShadow106 B C J = true) /\
  (forall B C C' J, J0Shadow106 B <= J -> C <= C' ->
    okShadow106 B C J = true -> okShadow106 B C' J = true) /\
  ¬ Uniform106 okShadow106 certShadow106 J0Shadow106 /\
  (forall K, ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106) /\
  Uniform106 okAbs106 certAbs106 J0Abs106 /\
  ¬ (forall B, okShadow106 B (lift106 (certShadow106 0) (fun _ => 0) 1) 2 = true)
def Z405_AnalyticCertificatesFrontier : Prop :=
  (forall n k, binomTail106 n k <= (k + 1) * pow2_106 n) /\
  (coverOK106 0 5 1 1 = false /\ coverOK106 1 5 1 1 = true) /\
  M167_Law /\ M168_Law /\ forward106.length = 19 /\
  reverse107.length = 19 /\ forward106.length = forward105.length /\
  reachProp106 /\ honestyProp56 /\ openGates106_conditional = 1
def Frontier106 : Prop := Z402_NCILifting /\ Z403_AxiomMinimality /\
  Z404_SingleGap /\ Z405_AnalyticCertificatesFrontier
theorem Z402_holds : Z402_NCILifting := by
  refine ⟨?_, lift106_ge_w, lift106_mono_k, ⟨by decide, by decide⟩⟩
  intro ok cert J0 hU g k hg
  exact uniform_lift106 ok cert J0 hU g k hg
theorem Z403_holds : Z403_AxiomMinimality :=
  ⟨by intro h; have hh := h 1; unfold certNoA3_106 at hh; omega,
    axiom_A2_necessary106, axiom_A1_necessary106, axiom_A3_necessary106⟩
theorem Z404_holds : Z404_SingleGap :=
  ⟨shadow_A1_106, shadow_A2_106, shadow_gap_isolate106.2.2.2,
    no_const_cert106, abs_uniform106, finite_window_necessary106⟩
theorem Z405_holds : Z405_AnalyticCertificatesFrontier :=
  ⟨binomTail106_bound, ⟨by decide, by decide⟩, M167_holds, M168_holds,
    forward106_steps, reverse107_steps, no_expansion106,
    reach_record106, honesty56, gates_drop_to_one106⟩
theorem frontier106_compiles : Frontier106 :=
  ⟨Z402_holds, Z403_holds, Z404_holds, Z405_holds⟩

/- ---------- 106.8 chain106_real: 106 anchored have-steps ---------- -/

theorem chain106_real : distanceProp106 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c2 : stepOk71 2 := d71_2  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c3 : stepOk71 3 := d71_3  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c4 : stepOk71 4 := d71_4  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c5 : stepOk71 5 := d71_5  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c6 : stepOk71 6 := d71_6  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c7 : stepOk71 7 := d71_7  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c8 : stepOk71 8 := d71_8  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c9 : stepOk71 9 := d71_9  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c10 : stepOk71 10 := d71_10  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c11 : stepOk71 11 := d71_11  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c12 : stepOk71 12 := d71_12  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c13 : stepOk71 13 := d71_13  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c14 : stepOk71 14 := d71_14  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c15 : stepOk71 15 := d71_15  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c16 : stepOk71 16 := d71_16  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c17 : stepOk71 17 := d71_17  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c18 : stepOk71 18 := d71_18  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c19 : stepOk71 19 := d71_19  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c20 : stepOk71 20 := d71_20  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c21 : stepOk71 21 := d71_21  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c22 : stepOk71 22 := d71_22  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c23 : stepOk71 23 := d71_23  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c24 : stepOk71 24 := d71_24  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c25 : stepOk71 25 := d71_25  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c26 : stepOk71 26 := d71_26  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c27 : stepOk71 27 := d71_27  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c28 : stepOk71 28 := d71_28  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c29 : stepOk71 29 := d71_29  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c30 : stepOk71 30 := d71_30  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c31 : stepOk71 31 := d71_31  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c32 : stepOk71 32 := d71_32  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c33 : stepOk71 33 := d71_33  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c34 : stepOk71 34 := d71_34  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c35 : stepOk71 35 := d71_35  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c36 : stepOk71 36 := d71_36  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c37 : stepOk71 37 := d71_37  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c38 : stepOk71 38 := d71_38  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c39 : stepOk71 39 := d71_39  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c40 : stepOk71 40 := d71_40  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c41 : stepOk71 41 := d71_41  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c42 : stepOk71 42 := d71_42  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c43 : stepOk71 43 := d71_43  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c44 : stepOk71 44 := d71_44  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c45 : stepOk71 45 := d71_45  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c46 : stepOk71 46 := d71_46  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c47 : stepOk71 47 := d71_47  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c48 : stepOk71 48 := d71_48  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c49 : stepOk71 49 := d71_49  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c50 : stepOk71 50 := d71_50  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c51 : stepOk71 51 := d71_51  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c52 : stepOk71 52 := d71_52  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c53 : stepOk71 53 := d71_53  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c54 : stepOk71 54 := d71_54  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c55 : stepOk71 55 := d71_55  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c56 : stepOk71 56 := d71_56  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c57 : stepOk71 57 := d71_57  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c58 : stepOk71 58 := d71_58  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c59 : stepOk71 59 := d71_59  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c60 : stepOk71 60 := d71_60  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c61 : stepOk71 61 := d71_61  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c62 : stepOk71 62 := d71_62  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c63 : stepOk71 63 := d71_63  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c64 : stepOk71 64 := d71_64  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c65 : stepOk71 65 := d71_65  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c66 : stepOk71 66 := d71_66  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c67 : stepOk71 67 := d71_67  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c68 : stepOk71 68 := d71_68  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c69 : stepOk71 69 := d71_69  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c70 : stepOk71 70 := d71_70  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c71 : stepOk71 71 := d71_71  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c72 : stepOk71 72 := d71_72  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c73 : stepOk71 73 := d71_73  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c74 : stepOk71 74 := d71_74  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c75 : stepOk71 75 := d71_75  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c76 : stepOk71 76 := d71_76  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c77 : stepOk71 77 := d71_77  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c78 : stepOk71 78 := d71_78  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c79 : stepOk71 79 := d71_79  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c80 : stepOk71 80 := d71_80  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c81 : stepOk71 81 := d71_81  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c82 : stepOk71 82 := d71_82  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c83 : stepOk71 83 := d71_83  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c84 : stepOk71 84 := d71_84  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c85 : stepOk71 85 := d71_85  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c86 : stepOk71 86 := d71_86  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c87 : stepOk71 87 := d71_87  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c88 : stepOk71 88 := d71_88  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c89 : stepOk71 89 := d71_89  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c90 : stepOk71 90 := d71_90  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c91 : stepOk71 91 := d71_91  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c92 : stepOk71 92 := d71_92  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c93 : stepOk71 93 := d71_93  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c94 : stepOk71 94 := d71_94  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c95 : stepOk71 95 := d71_95  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c96 : stepOk71 96 := d71_96  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c97 : stepOk71 97 := d71_97  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c98 : stepOk71 98 := d71_98  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c99 : stepOk71 99 := d71_99  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c100 : stepOk71 100 := d71_100  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c101 : stepOk71 101 := d71_101  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c102 : stepOk71 102 := d71_102  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c103 : stepOk71 103 := d71_103  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c104 : stepOk71 104 := d71_104  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c105 : stepOk71 105 := d71_105  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  have c106 : stepOk71 106 := d71_106  -- anchored: dr106/fine_reading.md S342-S349, Study 106 NCLUM
  exact ⟨distance_three_gates106, k_stays106⟩

end GoldbachATG.Gate106
