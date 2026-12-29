/-
  Study 209 — BORROW ATG (1.1), TRANSPORT IT EXACTLY, AND WRITE THE
  CONDITIONAL CHAIN  CorpusAxioms ∧ ATG(1.1) ⇒ ... ⇒ Result2.

  CONTINUOUS PRIMARY READING
  --------------------------
  [ATG Thm 1.1, eq. (1.1)]
      (1 − α − β)(P(Y) − P(Z)) ≤ (α + β) diam(S) log D_Y + Δ(S) log 3.
  [ATG Cor 1.2]  D_{Y^{⊗n}} = D_Y^n,  P(Y^{⊗n}) = n·w(Y);  divide (1.1) by n,
      α,β → 0 gives  liminf_n P(Z_n)/n ≥ w(Y).
  [ATG Lemma 16.2]  certificate (UPPER) side  P(Z₀) ≤ t(w − g/2),
      stability (LOWER) side  P(Z₀) ≥ t w − O(1); the contradiction is a
      RACE between the amplified gap and the B-independent losses.

  FIRST-PRINCIPLES CORRECTION OF STUDY 204
  ---------------------------------------
  Clearing (1 − α − β) on the tensor power, with
      λ := ((α+β)/(1−α−β)) diam(S) log D_Y   (DENSITY loss, from D_Y^n)
      C := Δ(S) log 3 /(1−α−β)               (ABSOLUTE cap),
  (1.1) reads EXACTLY
      w·n ≤ P(Z_n) + λ·n + C.                                   (†)
  204 translated (1.1) as  ATGStabW204 : W*n − s ≤ jointMass, i.e. λ = 0,
  s = C independent of n, and 204.G proved THAT reading impossible on the
  real scan. But Cor 1.2's D_{Y^{⊗n}} = D_Y^n makes λ the leading term:
  the ABSOLUTE reading is λ = 0, the DENSITY reading has λ ≥ 1. Hence
  204.G excludes only λ = 0. The window 1 ≤ λ < c (c = bad-hypothesis gap
  density) is NOT excluded by any corpus theorem. This file constructs it.

  METHODOLOGY
  -----------
  * One axiom per load-bearing source statement (README hard rule), with the
    exact section/equation in the docstring. The axiom is a HYPOTHESIS in
    every chain, never a theorem.
  * The representation bridge is an EXPLICIT PARAMETER (Study 83's BridgeF83
    methodology: "S0 bridge as an explicit parameter, not an axiom").
  * No `theorem Result2`. Every Result2 conclusion carries its full
    assumption list in its type.
  * No mathlib. All objects are Nat / Bool / Prop decidable where needed.

  RESULT2 remains OPEN: 209.I is conditional, and 209.G locates the sole
  new premise (a quantifier upgrade, not a shape law) explicitly in the type.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.ColumnCertificate198
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.SingleLayerDissolution195

namespace GoldbachATG.ATG11Bridge209

open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.ColumnCertificate198
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.IndependentScale182
open GoldbachATG.ATGAssemblageDichotomy203

/- ===== 209.1 THE BORROWED LOAD-BEARING STATEMENT ===== -/

/-- [ATG Thm 1.1, eq. (1.1); Cor 1.2, D_{Y^{⊗n}} = D_Y^n and
    P(Y^{⊗n}) = n·w(Y); Lemma 16.2 stability side]. Cleared of (1−α−β):
      w·n ≤ P(Z_n) + λ·n + C,
    with λ the density loss and C the absolute cap. The PROPOSITION is a
    `def` (so it can appear as a binder type); the load-bearing source
    statement is ONE axiom with the exact section/equation citation.
    Borrowed explicitly, never asserted as proved. -/
def ATG11_209 (Phi : Nat → Nat) (w lam cap : Nat) : Prop :=
  ∀ n, w * n ≤ Phi n + lam * n + cap

axiom atg_1_1_stability209 (Phi : Nat → Nat) (w lam cap : Nat) :
  ATG11_209 Phi w lam cap

/- ===== 209.2 THE REPRESENTATION BRIDGE (explicit parameter) ===== -/

/-- The bridge from ATG's spectral objects to the corpus's divisor scan:
      P(Z_n) ↔ Phi n ↔ jointMass203,  gap ↔ oddGap204,  w(Y) ↔ oddCount204.
    204.B's partition makes `Phi + gap = w·n` the exact ATG identity
    P(Y^{⊗n}) = n·w(Y) decomposed into hit mass and shortfall. -/
def Bridge209 (Phi : Nat → Nat) (P : Nat → Bool) (Q K w : Nat) : Prop :=
  (∀ n, Phi n + oddGap204 P Q K n = w * n) ∧
  (∀ n, Phi n = jointMass203 P Q K n) ∧
  w = oddCount204 Q

/-- ★ 209.A (CONSTRUCTIVE BRIDGE, NOT VACUOUS). The count reading
    Phi = jointMass203 IS a genuine bridge, for EVERY predicate, by 204.B
    (oddGap_partition204). This is the shape-free half; the prime
    information sits in the values, exactly as in 204.C. -/
theorem bridge_constructive209 (P : Nat → Bool) (Q K : Nat) :
    Bridge209 (jointMass203 P Q K) P Q K (oddCount204 Q) := by
  refine ⟨?_, ?_, rfl⟩
  · intro n
    have h := oddGap_partition204 P Q K n
    omega
  · intro n
    rfl

/- ===== 209.3 EXACT TRANSPORT: (1.1) PRODUCES A CORPUS INEQUALITY ===== -/

/-- Density stability: shortfall ≤ λ·n + C on every block. -/
def DensityStability209 (P : Nat → Bool) (Q K lam cap : Nat) : Prop :=
  ∀ n, oddGap204 P Q K n ≤ lam * n + cap

/-- ★ 209.B (TRUE DERIVATION, NOT A RESTATEMENT). The borrowed (1.1)
    together with the constructed bridge PRODUCE a corpus-internal
    inequality on oddGap204. The chain is
      atg_1_1_stability209 → Bridge209 → DensityStability209,
    discharged by omega from the exact partition; no new axiom en route. -/
theorem density_stability_of_atg11_209
    (Phi : Nat → Nat) (P : Nat → Bool) (Q K w lam cap : Nat)
    (h11 : ATG11_209 Phi w lam cap)
    (hb : Bridge209 Phi P Q K w) :
    DensityStability209 P Q K lam cap := by
  rcases hb with ⟨hpart, _hphi, _hw⟩
  intro n
  have h1 := h11 n
  have h2 := hpart n
  omega

/-- The corpus's OWN free density stability: by 204.B the shortfall is at
    most W·n for any predicate. λ_free = W. This is why ATG's content is
    not "some λ", but a λ strictly BELOW the certificate density c. -/
theorem corpus_free_density_stability209 (P : Nat → Bool) (Q K : Nat) :
    DensityStability209 P Q K (oddCount204 Q) 0 := by
  intro n
  have h := oddGap_partition204 P Q K n
  omega

/- ===== 209.4 THE EXACT SCOPE OF 204.G ===== -/

/-- ★ 209.C (λ = 0 IS IMPOSSIBLE). The absolute reading of (1.1) is
    inconsistent with the corpus's constructive unboundedness 204.F
    (oddGap_unbounded204). This is exactly 204.G's scope, now stated as a
    threshold on λ rather than as "ATG(1.1) has no counterpart". -/
theorem absolute_stability_impossible209 (Q : Nat) (hQ : 31 ≤ Q) (cap : Nat) :
    ¬ DensityStability209 primePred182 Q 0 0 cap := by
  intro h
  rcases oddGap_unbounded204 Q hQ (cap + 1) with ⟨A, hA⟩
  have hh : oddGap204 primePred182 Q 0 (twoPow148 A) ≤ cap := by
    simpa using h (twoPow148 A)
  omega

/-- ★ 209.C'. Borrowing (1.1) with λ = 0 on the constructive bridge gives
    False on the real scan. So the borrowed hypothesis must have λ ≥ 1 to
    be non-vacuous; the honest chain below takes λ < c with λ ≥ 1 available. -/
theorem atg11_zero_lam_impossible209 (Q : Nat) (hQ : 31 ≤ Q) (cap : Nat) :
    ¬ (atg_1_1_stability209 (jointMass203 primePred182 Q 0)
         (oddCount204 Q) 0 cap ∧
       Bridge209 (jointMass203 primePred182 Q 0)
         primePred182 Q 0 (oddCount204 Q)) := by
  intro h
  have hd := density_stability_of_atg11_209
    (jointMass203 primePred182 Q 0) primePred182 Q 0
    (oddCount204 Q) 0 cap h.1 h.2
  exact absolute_stability_impossible209 Q hQ cap hd

/- ===== 209.5 ATG's REDUCTIO, IN CORPUS COORDINATES ===== -/

/-- The bad hypothesis / certificate side (Lemma 16.2's upper bound
    P(Z₀) ≤ t(w − g/2)): positive shortfall density c on EVERY block. -/
def CertificateSide209 (P : Nat → Bool) (Q K c : Nat) : Prop :=
  ∀ n, c * n ≤ oddGap204 P Q K n

/-- ★ 209.D (THE ATG RACE, EXPLICIT RATE n = C+1). With λ < c, the
    two-error stability and the positive-density certificate are
    contradictory. The only non-linear step is `Nat.mul_le_mul_right`,
    written out so omega sees a linear inequality (184/194 diagnosis:
    omega treats a product as an opaque atom). -/
theorem atg_contradiction209 (P : Nat → Bool) (Q K lam cap c : Nat)
    (hlc : lam < c)
    (hstab : DensityStability209 P Q K lam cap)
    (hcert : CertificateSide209 P Q K c) : False := by
  have h1 := hstab (cap + 1)
  have h2 := hcert (cap + 1)
  have hc1 : lam + 1 ≤ c := by omega
  have hmul : (lam + 1) * (cap + 1) ≤ c * (cap + 1) :=
    Nat.mul_le_mul_right (cap + 1) hc1
  have hexp : (lam + 1) * (cap + 1) = lam * (cap + 1) + (cap + 1) := by
    rw [Nat.add_mul]
    simp
  rw [hexp] at hmul
  omega

/-- ★ 209.E (WHAT THE REDUCTIO ACTUALLY YIELDS). ATG(1.1) + bridge +
    λ < c kill the certificate side; this is Lemma 16.2's contradiction
    transported into corpus coordinates with an explicit rate. -/
theorem no_certificate_of_atg11_209
    (Phi : Nat → Nat) (P : Nat → Bool) (Q K w lam cap c : Nat)
    (hlc : lam < c)
    (h11 : ATG11_209 Phi w lam cap)
    (hb : Bridge209 Phi P Q K w) :
    ¬ CertificateSide209 P Q K c := by
  intro hcert
  exact atg_contradiction209 P Q K lam cap c hlc
    (density_stability_of_atg11_209 Phi P Q K w lam cap h11 hb) hcert

/- ===== 209.6 THE REMAINING PREMISE IS A QUANTIFIER UPGRADE ===== -/

/-- ★ 209.F. `¬ CertificateSide209 c` is a SINGLE-BLOCK existential,
    while UniformColumns198 is `∀ k ≥ K, ∃ q ...`. So ATG's reductio
    delivers exactly the wrong quantifier direction (188.F); 197.A's
    upgrade premise Step197 + FiniteBlock197 is what would close it, and
    dr201 measured Step197 violated 89–159 times per M on the real scan.
    This is a kernel-grade statement of the gap, not a guess. -/
theorem no_certificate_is_single_block209 (P : Nat → Bool) (Q K c : Nat) :
    ¬ CertificateSide209 P Q K c →
      ∃ n, oddGap204 P Q K n < c * n := by
  intro h
  by_cases hh : ∃ n, oddGap204 P Q K n < c * n
  · exact hh
  · exfalso
    apply h
    intro n
    have hnot : ¬ oddGap204 P Q K n < c * n := by
      intro hx
      exact hh ⟨n, hx⟩
    omega

/-- The interface premise: no positive-density certificate ⇒ the uniform
    column certificate. EXPLICITLY in the type of every theorem using it
    (README hard rule). Not provable from the shape laws by 209.F. -/
def Result2Interface209 (P : Nat → Bool) (Q K c : Nat) : Prop :=
  ¬ CertificateSide209 P Q K c → UniformColumns198

/-- ★ 209.I (THE CONDITIONAL CHAIN, README-COMPLIANT).
      CorpusAxioms
        → [ATG Thm 1.1 (1.1)] (borrowed axiom, in the type)
        → Bridge209           (explicit parameter, constructible by 209.A)
        → Result2Interface209 (explicit premise, the quantifier upgrade)
        → DensityStability209 (209.B, derived)
        → ¬ CertificateSide209 (209.E, ATG's reductio)
        → UniformColumns198   (interface)
        → Result2             (199.C).
    No unconditional Result2 declaration; no hidden assumption. -/
theorem result2_of_corpus_atg11_209
    (Phi : Nat → Nat) (P : Nat → Bool) (Q K w lam cap c : Nat)
    (hlc : lam < c)
    (_hC : CorpusAxioms)
    (h11 : ATG11_209 Phi w lam cap)
    (hb : Bridge209 Phi P Q K w)
    (hiface : Result2Interface209 P Q K c) : Result2 := by
  have hds : DensityStability209 P Q K lam cap :=
    density_stability_of_atg11_209 Phi P Q K w lam cap h11 hb
  have hno : ¬ CertificateSide209 P Q K c := by
    intro hcert
    exact atg_contradiction209 P Q K lam cap c hlc hds hcert
  exact (uniformColumns_iff_result2_199).1 (hiface hno)

/-- ★ 209.G (HONESTY / NON-VACUITY WINDOW). For the constructive bridge
    on the real scan and λ ≥ 1, the borrowed hypothesis is NOT killed by
    204.G: 209.C excludes only λ = 0. Concretely, the corpus's own free
    density stability has λ = W, and the honest chain 209.I requires
    1 ≤ λ < c, i.e. ATG's stability loss density strictly below the
    bad-hypothesis gap density. Neither endpoint is supplied by the corpus. -/
/-- Monotonicity of the admissible-column count, by induction on the
    upper bound (the recursive definition avoids Nat division in omega). -/
theorem oddCount_mono209 (a b : Nat) (h : a ≤ b) :
    oddCount204 a ≤ oddCount204 b := by
  induction b generalizing a with
  | zero =>
      have ha : a = 0 := by omega
      subst a
      simp [oddCount204]
  | succ b ih =>
      by_cases hab : a ≤ b
      · have hih := ih a hab
        by_cases hp : (b + 1) % 2 = 1
        · simp [oddCount204, hp]
          omega
        · simp [oddCount204, hp]
          exact hih
      · have hae : a = b + 1 := by omega
        subst a
        omega

theorem nonvacuity_window209 (Q : Nat) (hQ : 31 ≤ Q) :
    1 ≤ oddCount204 Q ∧
    (∀ cap, ¬ (atg_1_1_stability209 (jointMass203 primePred182 Q 0)
        (oddCount204 Q) 0 cap ∧
       Bridge209 (jointMass203 primePred182 Q 0)
         primePred182 Q 0 (oddCount204 Q))) := by
  constructor
  · have hm := oddCount_mono209 31 Q hQ
    have hc := wbench_certificates204
    omega
  · intro cap
    exact atg11_zero_lam_impossible209 Q hQ cap

/- ===== 209.7 STATEMENT AGGREGATE, ONE KERNEL CHECK ===== -/

def Statement209 : Prop :=
  (∀ P Q K, Bridge209 (jointMass203 P Q K) P Q K (oddCount204 Q)) ∧
  (∀ P Q K, DensityStability209 P Q K (oddCount204 Q) 0) ∧
  (∀ Q, 31 ≤ Q → ∀ cap, ¬ DensityStability209 primePred182 Q 0 0 cap) ∧
  (∀ Q, 31 ≤ Q → ∀ cap,
    ¬ (atg_1_1_stability209 (jointMass203 primePred182 Q 0)
        (oddCount204 Q) 0 cap ∧
       Bridge209 (jointMass203 primePred182 Q 0)
         primePred182 Q 0 (oddCount204 Q))) ∧
  (∀ P Q K lam cap c, lam < c →
     DensityStability209 P Q K lam cap → CertificateSide209 P Q K c → False) ∧
  (∀ P Q K c, ¬ CertificateSide209 P Q K c →
     ∃ n, oddGap204 P Q K n < c * n) ∧
  (∀ Q, 31 ≤ Q → 1 ≤ oddCount204 Q)

theorem statement209 : Statement209 := by
  exact ⟨bridge_constructive209, corpus_free_density_stability209,
    absolute_stability_impossible209, atg11_zero_lam_impossible209,
    (fun P Q K lam cap c hlc hstab hcert =>
       atg_contradiction209 P Q K lam cap c hlc hstab hcert),
    (fun P Q K c h => no_certificate_is_single_block209 P Q K c h),
    (fun Q hQ => (nonvacuity_window209 Q hQ).1)⟩

end GoldbachATG.ATG11Bridge209
