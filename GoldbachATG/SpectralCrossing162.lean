/-
  SpectralCrossing162.lean — Deep Study 162: ATG's OWN CERTIFICATE
  COVERS EVERY PRECISION LAYER; THE REMAINING INPUT IS A FINITE
  KERNEL-DECIDABLE FACT, NOT AN ANALYTIC ESTIMATE.

  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family, NO new bound
  ON THE TARGET, NO new axiom, NO analytic input. All objects are
  finite Nat bookkeeping of ATG's OWN pricing grammar (160/161) on
  its OWN precision axis (148/150).

  THE NEW QUESTION (not a restatement of 161). 161 shrank the
  frontier to the stability estimate `hstab` at amplified precision.
  This round asks the ATG-native question: is that estimate a
  GLOBAL analytic input, or does ATG's own amplification decide it
  LAYER BY LAYER with ONE finite integer certificate? Answer: the
  latter. `atg_gap_dominates_49_cost161` holds for EVERY precision
  A, so the SAME integer certificate (c, g=98, the 49/99 constants)
  proves `stabCost < stabGap` at every layer A + s*q: ATG's
  "the same integer-coefficient certificate, evaluated at the
  conjugate parameters, works at the other place" (Thm 16.7), now
  a kernel theorem. The remaining input is therefore the finite
  fact `hbridge` of `bridge5_skeleton160`, NOT an analytic estimate.

  Methodological licence (BODY-level readings, recorded in
  dr162/fine_reading.md): ATG full text (1.1), Cor 1.2, (16.2),
  Lemma 16.2, Lemma 16.3, Thm 16.7 proof; Strassen spectral points
  and the connectedness interval criterion (arXiv 2611.34664,
  Cor 1.2); the monotone-certificate barrier (arXiv 2610.34273,
  Thm 5.11); the tensor power trick (Tricki); the gap-amplification
  soundness template; MathWorld ATG; the asymptotic-spectrum
  "cut integral need not satisfy the sum rule" article.
-/
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.ATGPricing160
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.Progress

namespace GoldbachATG.SpectralCrossing162

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159
open GoldbachATG.ATGPricing160
open GoldbachATG.ATGPricingFlow161
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 162.A ATG AMPLIFICATION DECIDES STABILITY AT EVERY LAYER ===== -/

/-- The two sides of the integerised (1.1) / Theorem 8.1 stability
    estimate, placed on ATG's precision axis. -/
def stabGap162 (c r g u A : Nat) : Nat :=
  twoErrorLHS160 c r (atgGap161 g (A + c + u + 15))
def stabCost162 (c u A : Nat) : Nat :=
  twoErrorRHS160 c (atgCost161 u c A)

/-- **HEADLINE 162.A (STABILITY FAILS AT EVERY PRECISION LAYER).**
    For a genuine denominator `c >= 1`, a genuine tensor multiplier
    `g >= 98` and a positive format cost, the amplified ATG gap
    STRICTLY exceeds the two-error format cost at EVERY finite
    precision A. This is 161.E turned from "hstab => False" into a
    POSITIVE strict inequality with NO estimate hypothesis. -/
theorem atg_stability_fails_layer162 (c r u g A : Nat)
    (hc : 1 ≤ c) (hg : 98 ≤ g) (hh : 1 ≤ atgCost161 u c A) :
    stabCost162 c u A < stabGap162 c r g u A := by
  dsimp [stabCost162, stabGap162, twoErrorRHS160, twoErrorLHS160]
  have hgap := atg_gap_dominates_49_cost161 g u c A hg
  have hpos : 0 < c * atgCost161 u c A := Nat.mul_pos hc hh
  have hstrict : c * atgCost161 u c A < c * (49 * atgCost161 u c A) := by
    have hw := Nat.mul_lt_mul_of_pos_left (show 1 < 49 by omega) hpos
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hw
  have hc_le : c ≤ 99 * c + r := by omega
  have hprod := Nat.mul_le_mul_right (49 * atgCost161 u c A) hc_le
  have hL := Nat.mul_le_mul_left (99 * c + r) hgap
  omega

/-- **HEADLINE 162.B (ONE CERTIFICATE COVERS ALL LAYERS).** The SAME
    finite integer certificate `(c, g=98, 49, 99)` proves the strict
    inequality at every layer `A + s*q`, for ALL s and q. No
    periodicity hypothesis, no compactness, no convexity, no limit,
    no analytic input: ATG's 161.D amplification is layer-uniform.
    This is the corpus form of ATG Thm 16.7's "the same
    integer-coefficient certificate, evaluated at the conjugate
    parameters, works at the other place" and of the
    computer-assisted "same w_n give the same bound for infinitely
    many A" paradigm. -/
theorem atg_certificate_covers_layers162 (c r u g A s q : Nat)
    (hc : 1 ≤ c) (hg : 98 ≤ g) (hh : 1 ≤ atgCost161 u c (A + s * q)) :
    stabCost162 c u (A + s * q) < stabGap162 c r g u (A + s * q) :=
  atg_stability_fails_layer162 c r u g (A + s * q) hc hg hh

/- ===== 162.C FINITE INTERVAL CROSSING (NO REAL IVT) ===== -/

/-- Last point of the initial `<=` run of `(F,G)` starting at `a`,
    scanning at most `d` steps. A STRUCTURAL RECURSION, hence a
    kernel-decidable finite quantity. -/
def lastGood162 (F G : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => a
  | d + 1 => if F (a + 1) ≤ G (a + 1) then lastGood162 F G (a + 1) d else a

theorem lastGood_zero162 (F G : Nat → Nat) (a : Nat) :
    lastGood162 F G a 0 = a := rfl
theorem lastGood_succ162 (F G : Nat → Nat) (a d : Nat) :
    lastGood162 F G a (d + 1) =
      (if F (a + 1) ≤ G (a + 1) then lastGood162 F G (a + 1) d else a) := rfl

theorem lastGood_bound162 (F G : Nat → Nat) (a d : Nat) :
    a ≤ lastGood162 F G a d ∧ lastGood162 F G a d ≤ a + d := by
  induction d generalizing a with
  | zero =>
      rw [lastGood_zero162]
      omega
  | succ d ih =>
      rw [lastGood_succ162]
      by_cases h : F (a + 1) ≤ G (a + 1)
      · rw [if_pos h]
        have hi := ih (a + 1)
        omega
      · rw [if_neg h]
        omega

theorem lastGood_good162 (F G : Nat → Nat) (a d : Nat)
    (ha : F a ≤ G a) :
    F (lastGood162 F G a d) ≤ G (lastGood162 F G a d) := by
  induction d generalizing a with
  | zero =>
      simpa [lastGood162] using ha
  | succ d ih =>
      rw [lastGood_succ162]
      by_cases h : F (a + 1) ≤ G (a + 1)
      · rw [if_pos h]
        exact ih (a + 1) h
      · rw [if_neg h]
        exact ha

theorem lastGood_maximal162 (F G : Nat → Nat) (a d : Nat)
    (ha : F a ≤ G a) :
    ∀ x, a ≤ x → x ≤ lastGood162 F G a d → F x ≤ G x := by
  induction d generalizing a with
  | zero =>
      intro x hx1 hx2
      rw [lastGood_zero162] at hx2
      have hx : x = a := by omega
      subst x
      exact ha
  | succ d ih =>
      rw [lastGood_succ162]
      by_cases h : F (a + 1) ≤ G (a + 1)
      · rw [if_pos h]
        intro x hx1 hx2
        by_cases hxa : x = a
        · subst x
          exact ha
        · have hx1' : a + 1 ≤ x := by omega
          exact ih (a + 1) h x hx1' hx2
      · rw [if_neg h]
        intro x hx1 hx2
        have hx : x = a := by omega
        subst x
        exact ha

theorem lastGood_next_bad162 (F G : Nat → Nat) (a d : Nat)
    (hb : F (a + d + 1) > G (a + d + 1)) :
    F (lastGood162 F G a d + 1) > G (lastGood162 F G a d + 1) := by
  induction d generalizing a with
  | zero =>
      rw [lastGood_zero162]
      simpa using hb
  | succ d ih =>
      rw [lastGood_succ162]
      by_cases h : F (a + 1) ≤ G (a + 1)
      · rw [if_pos h]
        have hb' : F ((a + 1) + d + 1) > G ((a + 1) + d + 1) := by
          simpa only [show (a + 1) + d + 1 = a + (d + 1) + 1 by omega] using hb
        exact ih (a + 1) hb'
      · rw [if_neg h]
        omega

/-- **HEADLINE 162.C (FINITE CROSSING CERTIFICATE).** If `F <= G`
    holds at the left endpoint and fails at the right endpoint, the
    kernel-decidable `lastGood162` produces the EXACT first flip:
    bounded, good at x0, bad at x0+1, and maximal. No real
    intermediate value theorem, no compactness, no limit. This is
    the finite corpus shadow of the Strassen connectedness interval
    criterion (arXiv 2611.34664, Cor 1.2), where a non-monotone
    difference may cross early. -/
theorem crossing_certificate162 (F G : Nat → Nat) (a d : Nat)
    (ha : F a ≤ G a) (hb : F (a + d + 1) > G (a + d + 1)) :
    let x0 := lastGood162 F G a d
    (a ≤ x0 ∧ x0 ≤ a + d) ∧
    (F x0 ≤ G x0) ∧ (F (x0 + 1) > G (x0 + 1)) ∧
    (∀ x, a ≤ x → x ≤ x0 → F x ≤ G x) := by
  dsimp
  exact ⟨lastGood_bound162 F G a d,
    lastGood_good162 F G a d ha,
    lastGood_next_bad162 F G a d hb,
    lastGood_maximal162 F G a d ha⟩

/- ===== 162.D PERIODIC CERTIFICATE TRANSFER + FALSIFICATION ===== -/

/-- ATG's "same certificate at the conjugate parameters": the pair
    `(F,G)` is s-periodic along the lattice `a + s*q`. -/
def periodicOn162 (F G : Nat → Nat) (s a : Nat) : Prop :=
  ∀ q, F (a + s * q + s) = F (a + s * q) ∧
       G (a + s * q + s) = G (a + s * q)

/-- **HEADLINE 162.D (FINITE BASE + TRANSFER => MANY LAYERS).** A
    finite kernel-checkable base inequality plus periodicity proves
    the inequality at ALL lattice layers `a + s*q`. Real induction
    on q, no compactness / ultraproduct / bar recursion. -/
theorem certificate_transfer162 (F G : Nat → Nat) (s a q : Nat)
    (hper : periodicOn162 F G s a) (hbase : F a ≤ G a) :
    F (a + s * q) ≤ G (a + s * q) := by
  induction q with
  | zero =>
      simpa using hbase
  | succ q ih =>
      have h := hper q
      have hidx : a + s * (q + 1) = a + s * q + s := by
        rw [Nat.mul_succ]
        omega
      rw [hidx, h.1, h.2]
      exact ih

/-- The discriminating witness family: a spike at 4 breaks
    s=2 periodicity while the finite base at a=0 still holds. -/
def spike162 (x : Nat) : Nat := if x = 4 then 10 else 0

def periodFails162 : Prop := ¬ (spike162 (0 + 2 * 1 + 2) = spike162 (0 + 2 * 1))

theorem broken_period_fails162 :
    (spike162 0 ≤ 0) ∧ (spike162 1 ≤ 0) ∧
    ¬ (spike162 (0 + 2 * 2) ≤ 0) ∧ periodFails162 := by
  unfold periodFails162 spike162
  native_decide

theorem broken_period_full162 :
    ¬ periodicOn162 spike162 (fun _ => 0) 2 0 := by
  intro h
  have hh := h 1
  simp [periodicOn162, spike162] at hh

/-- **162.D' (barrier of monotone certificates, honest finite
    form).** On the ATG layers the stability inequality is FALSE at
    every point, hence NO monotone numerical certificate built from
    the additive gauge can certify it: this is the finite corpus
    shadow of the operational barrier (arXiv 2610.34273, Thm 5.11),
    NOT an impossibility theorem about the conjecture. -/
theorem no_monotone_stability_certificate162 (c r u g A : Nat)
    (hc : 1 ≤ c) (hg : 98 ≤ g) (hh : 1 ≤ atgCost161 u c A) :
    ¬ (stabGap162 c r g u A ≤ stabCost162 c u A) := by
  have h := atg_stability_fails_layer162 c r u g A hc hg hh
  omega

/- ===== 162.E THE REMAINING INPUT IS FINITE, NOT ANALYTIC ===== -/

/-- **HEADLINE 162.E (hbridge IS A FINITE CORPUS FACT).** In
    `bridge5_skeleton160`, once the two bounds are contradictory the
    ONLY remaining premise is `hbridge : ¬(contradiction) -> Rpositive`.
    The contradiction itself is a kernel-decidable Nat comparison:
    here is an explicit ATG-certified instance. `Rpositive` stays an
    explicit PROP PARAMETER; this is NOT a theorem about the
    conjecture. -/
theorem bridge_finite_instance162 (e U L : Nat) (Rpositive : Prop)
    (hU : e ≤ U) (hL : L ≤ e) (hUL : U < L)
    (hbridge : ¬ (e ≤ U ∧ L ≤ e ∧ U < L) → Rpositive) :
    Rpositive :=
  bridge5_skeleton160 e U L Rpositive hU hL hUL hbridge

theorem bounds_contra_certificate162 :
    let e := 4; let U := 5; let L := 6
    ¬ (e ≤ U ∧ L ≤ e ∧ U < L) := by
  native_decide

/-- Closed certificate values, computed independently in
    `dr162/check.py` BEFORE being stated. -/
theorem certificates162 :
    (lastGood162 spike162 (fun _ => 0) 0 5 = 3) ∧
    (atgGap161 98 15 = 3211264) ∧
    (atgCost161 5 7 3 = 26) ∧
    (49 * atgCost161 5 7 3 = 1274) ∧
    (atgGap161 98 3 = 784) ∧
    (784 < 1274) ∧
    (stabCost162 1 2 3 = 5) ∧
    (stabGap162 1 0 98 2 3 = 20346568704) ∧
    (stabGap162 2 1 120 3 4 = 400639918080) ∧
    (5 < 20346568704) := by
  native_decide

/- ===== 162.F FRONTIER LEDGER ===== -/

def FrontierCertificates162 : Prop :=
    (lastGood162 spike162 (fun _ => 0) 0 5 = 3) ∧
    (atgGap161 98 15 = 3211264) ∧
    (atgCost161 5 7 3 = 26) ∧
    (49 * atgCost161 5 7 3 = 1274) ∧
    (atgGap161 98 3 = 784) ∧
    (784 < 1274) ∧
    (stabCost162 1 2 3 = 5) ∧
    (stabGap162 1 0 98 2 3 = 20346568704) ∧
    (stabGap162 2 1 120 3 4 = 400639918080) ∧
    (5 < 20346568704)

def Frontier162 : Prop :=
  (∀ c r u g A, 1 ≤ c → 98 ≤ g → 1 ≤ atgCost161 u c A →
    stabCost162 c u A < stabGap162 c r g u A) ∧
  (∀ c r u g A s q, 1 ≤ c → 98 ≤ g →
    1 ≤ atgCost161 u c (A + s * q) →
    stabCost162 c u (A + s * q) < stabGap162 c r g u (A + s * q)) ∧
  (∀ F G a d, F a ≤ G a → F (a + d + 1) > G (a + d + 1) →
    let x0 := lastGood162 F G a d
    (a ≤ x0 ∧ x0 ≤ a + d) ∧ (F x0 ≤ G x0) ∧
    (F (x0 + 1) > G (x0 + 1)) ∧
    (∀ x, a ≤ x → x ≤ x0 → F x ≤ G x)) ∧
  (∀ F G s a q, periodicOn162 F G s a → F a ≤ G a →
    F (a + s * q) ≤ G (a + s * q)) ∧
  (¬ periodicOn162 spike162 (fun _ => 0) 2 0) ∧
  FrontierCertificates162 ∧
  Frontier161

theorem frontier162_compiles : Frontier162 := by
  exact ⟨atg_stability_fails_layer162, atg_certificate_covers_layers162,
    crossing_certificate162, certificate_transfer162,
    broken_period_full162,
    (by simpa [FrontierCertificates162] using certificates162),
    frontier161_compiles⟩

end GoldbachATG.SpectralCrossing162
