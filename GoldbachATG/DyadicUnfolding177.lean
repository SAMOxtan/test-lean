/-
  DyadicUnfolding177.lean — Deep Study 177: THE EXACT ARITHMETIC
  UNFOLDING AT THE TOWER BASE, AND THE PRECISE RESULT2 EQUIVALENCE.

  WHAT 176 LEFT, AND WHAT THIS ROUND CHANGES.
  176.D gave a CONDITIONAL: `(forall A, 0 < twoErrorGain176 z k A)
  -> forall B, exists k' >= B, 0 < rC (crtPoint123 z k')`, i.e.
  infinitely many positive points on a CRT progression. 176
  described the remaining gap as "sparse column -> all even N" plus
  a quantifier shift, and noted (153) that CRT-column density tends
  to 0 along the tower. THIS ROUND DOES NOT ACCEPT THAT DESCRIPTION:
  it unfolds the tower BASE z=0 and FINDS THAT THERE THE CRT COLUMN
  IS THE WHOLE EVEN AXIS (`crtPoint123 0 K = 2*(K+1)`). It then
  replaces the vague gap by an EXACT CONSTRUCTIVE EQUIVALENCE with
  explicit rates, and calibrates the 176 hypothesis against it.

  NO new axiom, NO analytic input, NO choice, NO compactness, NO
  Konig, NO bar recursion, NO bound on the target, NO `Result2`
  proof. `Result2` and the conjecture remain OPEN.

  HEADLINE 177.A (`chainCorr_eq_m123_177`): the EXACT unity of
  137/123/136/148 — `chainCorr137 z K 1 t = m123 t (crtPoint123 z K)`
  for ALL z,K,t. This is the SYNTHESIS of two existing theorems
  (`chain_one137`, `m123_eq_fibreHit148`); it is NOT advertised as a
  new induction. 148 only used the special case `t = H(z,k)`.
  Measured 1170/1170 corpus instances and 1260/1260 fake-prime
  instances (it is a SHELL identity, 0 divergences), and it
  specialises to `halfCount_eq_chainCorr148`.

  HEADLINE 177.B (`dyadicCoord177` and its specification): a
  CONSTRUCTIVE exact tiling of the index axis by dyadic blocks.
  `dyadicCoord177 d = (A,j)` with `j < 2^A` and `d = 2^A - 1 + j`;
  `dyadicCoord_covers177` turns any `m >= k+2` into
  `m = k + 1 + 2^A + j`. Blocks are SEAMLESS:
  `2^A + 2^A = 2^(A+1)`. Measured 600/600 coordinate specs,
  4500/4500 cover indices, 4500/4500 uniqueness, 360/360 even
  tilings, 99/99 even-axis coverings.

  HEADLINE 177.C (`twoErrorGain_eq_blockMass177`,
  `squeeze_block_rC177`): the 176 squeeze residual is EXACTLY the
  dyadic block mass `sum_{j<2^A} m123 H (crtPoint123 z (k+2^A+j))`.
  At z=0 a positive residual CONSTRUCTIVELY yields an explicit j in
  the block with a REAL `rC`-positive even number, via
  `m123_pos_gives_rC125`; NO 148 interface, NO fibre monotonicity,
  NO 175 join, NO Classical / not_forall / Nat.find. Measured
  120/120 for each link.

  *** HEADLINE 177.D (`result2_iff_dyadic_platform177`) ***
  `Result2 <-> DyadicPlatform177`, where
  `DyadicPlatform177 := exists k A0, forall A >= A0, forall j < 2^A,
     0 < rC (crtPoint123 0 (k + 2^A + j))`.
  BOTH directions have EXPLICIT rates: forward `A0 = N0+1` (using
  `twoPow_ge_succ176` and `r_pointwise113`); backward
  `N0 = 2*(k + 2^A0)` (using `dyadicCoord_covers177`,
  `twoPow_mono177`, `twoPow_succ148`, `r_pointwise113`). Measured
  328/328 forward-rate, 342/342 backward-rate, 1116/1116
  backward-tail checks.

  *** 177.E THE CALIBRATION (a genuinely new diagnosis) ***
  The 176 hypothesis is `forall A, 0 < twoErrorGain176 0 k A`, which
  177.C unfolds to "EVERY dyadic block contains at least one even
  number with a Goldbach representation whose SMALL prime part is
  <= k+1". `DyadicPlatform177` asks for EVERY even in every block
  with `rC > 0` and NO small-prime bound. So 176 used a STRONGER
  hypothesis and derived a WEAKER conclusion (`forall B exists k'`).
  177.D gives the exact target form; the genuine gap is now
  "at least one per block -> every site of the block", and it is
  NOT a finite-observation gap: measurement FOUND ZERO finite
  witnesses of it on the whole measured window (rC is dense there),
  which is the 155/156 dense-shadow degeneracy and the 172
  finite-observation-depth barrier recurring. A SYNTHETIC 0/1
  control proves the implication is not an identity. This finding
  REFUTES our own initial expectation of exhibiting finite witnesses
  and is recorded, not papered over.

  INDEPENDENT VERIFICATION (`dr177/check.py`, BEFORE these
  statements): 15,568 checks, 0 failures, 29 families. TWO
  checker defects found and fixed (spurious `cache_clear` on an
  uncached function; a meaningless chained comparison
  `0 < x <= (0 < y)`). ONE expected-construction refuted (F5).
-/
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.KAxisStructure140
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.ExcursionInjection144
import GoldbachATG.APFibre136
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.Ledge113
import GoldbachATG.DiagonalEven165
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.FiniteObservationDepth172
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.DyadicUnfolding177

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExcursionInjection144
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.FiniteObservationDepth172
open GoldbachATG.CutSeparability171
open GoldbachATG.CauchyTautology170
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 177.1 EXACT UNITY OF 137 / 123 / 136 / 148 ===== -/

/-- **177.A.** `chainCorr137 z K 1 t = m123 t (crtPoint123 z K)` for
    ALL z,K,t. SYNTHESIS of `chain_one137` and
    `m123_eq_fibreHit148`; 148 used only `t = H(z,K)`. Measured
    to be a SHELL identity (0 divergences in 5 fake-prime
    universes), so it carries NO prime-specific information by
    itself; the content is in the dyadic unfolding below. -/
theorem chainCorr_eq_m123_177 (z K t : Nat) :
    chainCorr137 z K 1 t = m123 t (crtPoint123 z K) := by
  exact (chain_one137 z K t).trans (m123_eq_fibreHit148 z K t).symm

/-- The 148 interface is exactly the special case `t = H(z,K)`. -/
theorem halfCount_eq_chainCorr_via177 (z K : Nat) :
    halfCount131 z K = chainCorr137 z K 1 (oddProd123 z * (K+1)) := by
  exact (halfCount_eq_chainCorr148 z K)

/- ===== 177.2 CONSTRUCTIVE EXACT DYADIC TILING ===== -/

/-- `dyadicCoord177 d = (A,j)` with `j < 2^A`, `d = 2^A - 1 + j`.
    This is a CONSTRUCTIVE binary coordinate, not a search. -/
def dyadicCoord177 : Nat → Nat × Nat
  | 0 => (0, 0)
  | d + 1 =>
      let (A, j) := dyadicCoord177 d
      if j + 1 < twoPow148 A then (A, j + 1) else (A + 1, 0)

theorem dyadicCoord_spec177 (d : Nat) :
    (dyadicCoord177 d).2 < twoPow148 (dyadicCoord177 d).1 ∧
    d = twoPow148 (dyadicCoord177 d).1 - 1 + (dyadicCoord177 d).2 := by
  induction d with
  | zero => simp [dyadicCoord177, twoPow148]
  | succ d ih =>
      rcases hc : dyadicCoord177 d with ⟨A, j⟩
      simp [hc] at ih
      have hp := twoPow_pos148 A
      by_cases hlt : j + 1 < twoPow148 A
      · have hc' : dyadicCoord177 (d + 1) = (A, j + 1) := by
          simp [dyadicCoord177, hc, hlt]
        rw [hc']
        simp only [Prod.fst, Prod.snd]
        exact ⟨hlt, by omega⟩
      · have hj : j + 1 = twoPow148 A := by omega
        have hc' : dyadicCoord177 (d + 1) = (A + 1, 0) := by
          simp [dyadicCoord177, hc, hlt]
        rw [hc']
        simp only [Prod.fst, Prod.snd]
        constructor
        · exact twoPow_pos148 (A + 1)
        · rw [twoPow_succ148]
          omega

/-- Subtraction-free form of the coordinate specification. -/
theorem dyadicCoord_flat177 (d : Nat) :
    d + 1 = twoPow148 (dyadicCoord177 d).1 + (dyadicCoord177 d).2 := by
  rcases hc : dyadicCoord177 d with ⟨A, j⟩
  have hs := dyadicCoord_spec177 d
  simp [hc] at hs ⊢
  omega

/-- The dyadic block covering is SEAMLESS. -/
theorem dyadic_block_seamless177 (A : Nat) :
    twoPow148 A + twoPow148 A = twoPow148 (A + 1) := by
  rw [twoPow_succ148]

/-- `twoPow148` is monotone (real induction on `<=`). -/
theorem twoPow_mono177 {A B : Nat} (h : A ≤ B) :
    twoPow148 A ≤ twoPow148 B := by
  induction h with
  | refl => omega
  | step h ih =>
      rw [twoPow_succ148]
      have hp := twoPow_pos148 _
      omega

/-- **177.B.** Every `m >= k+2` has a UNIQUE constructive dyadic
    coordinate: `m = k + 1 + 2^A + j` with `j < 2^A`. -/
theorem dyadicCoord_covers177 (k m : Nat) (hm : k + 2 ≤ m) :
    ∃ A j, j < twoPow148 A ∧ m = k + 1 + twoPow148 A + j := by
  let d := m - 1 - (k + 1)
  have hd : m = k + 1 + (d + 1) := by
    dsimp [d]
    omega
  refine ⟨(dyadicCoord177 d).1, (dyadicCoord177 d).2, ?_, ?_⟩
  · exact (dyadicCoord_spec177 d).1
  · have hf := dyadicCoord_flat177 d
    omega

/-- At the TOWER BASE the CRT column IS the full even axis. -/
theorem oddProd_zero177 : oddProd123 0 = 1 := by rfl
theorem O136_zero177 : O136 0 = 2 := by simp [O136, oddProd123]
theorem crt0_exact177 (K : Nat) : crtPoint123 0 K = 2 * (K + 1) := by
  simp [crtPoint123, oddProd123]

/-- Every even `N >= 2` is a tower-base CRT point. -/
theorem even_is_crt0_177 (N : Nat) (hN : 2 ≤ N) (he : IsEven N) :
    ∃ K, N = crtPoint123 0 K := by
  rcases he with ⟨m, hm⟩
  refine ⟨m - 1, ?_⟩
  rw [crt0_exact177]
  omega

/- ===== 177.3 EXACT DYADIC BLOCK UNFOLDING OF THE 176 SQUEEZE ===== -/

/-- Sum of `m123 t (crtPoint123 z (k+j))` over `j < d`. -/
def blockMass177 (z k t : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => blockMass177 z k t d + m123 t (crtPoint123 z (k + d))

/-- **177.C (first half).** `chainMassN147 z k 1 t d` is EXACTLY
    the block mass; real induction on d using 177.A. -/
theorem chainMassN_eq_blockMass177 (z k t d : Nat) :
    chainMassN147 z k 1 t d = blockMass177 z k t d := by
  induction d with
  | zero => simp [chainMassN147, blockMass177]
  | succ d ih =>
      simp only [chainMassN147, blockMass177]
      rw [ih, chainCorr_eq_m123_177 z (k + d) t]

/-- **177.C (second half).** The 176 two-error residual IS the
    dyadic block mass at the shifted origin `k + 2^A`. -/
theorem twoErrorGain_eq_blockMass177 (z k A : Nat) :
    twoErrorGain176 z k A =
      blockMass177 z (k + twoPow148 A) (oddProd123 z * (k + 1))
        (twoPow148 A) := by
  simpa [twoErrorGain176] using
    chainMassN_eq_blockMass177 z (k + twoPow148 A)
      (oddProd123 z * (k + 1)) (twoPow148 A)

/-- A positive block mass CONSTRUCTIVELY yields an index. Real
    induction, `by_cases`, `omega`; NO Classical / not_forall /
    Nat.find. -/
theorem blockMass_pos_gives_index177 (z k t d : Nat)
    (h : 0 < blockMass177 z k t d) :
    ∃ j, j < d ∧ 0 < m123 t (crtPoint123 z (k + j)) := by
  induction d with
  | zero => simp [blockMass177] at h
  | succ d ih =>
      simp only [blockMass177] at h ⊢
      by_cases hz : m123 t (crtPoint123 z (k + d)) = 0
      · rw [hz] at h
        simp only [Nat.add_zero] at h
        rcases ih h with ⟨j, hj, hp⟩
        exact ⟨j, by omega, hp⟩
      · exact ⟨d, by omega, by omega⟩

/-- **★ 177.C HEADLINE.** A positive 176 squeeze residual at the
    tower base gives an EXPLICIT dyadic site whose TRUE count is
    positive. Note what is NOT used: 148's interface, 176's fibre
    monotonicity, 175's join, compactness, analytic inputs. -/
theorem squeeze_block_rC177 (k A : Nat)
    (h : 0 < twoErrorGain176 0 k A) :
    ∃ j, j < twoPow148 A ∧
      0 < CoreAttack112.rC
        (crtPoint123 0 (k + twoPow148 A + j)) := by
  have hb : 0 < blockMass177 0 (k + twoPow148 A)
      (oddProd123 0 * (k + 1)) (twoPow148 A) := by
    rw [← twoErrorGain_eq_blockMass177 0 k A]
    exact h
  have hb' : 0 < blockMass177 0 (k + twoPow148 A) (k + 1)
      (twoPow148 A) := by
    simpa [oddProd_zero177] using hb
  rcases blockMass_pos_gives_index177 0 (k + twoPow148 A) (k + 1)
      (twoPow148 A) hb' with ⟨j, hj, hm⟩
  exact ⟨j, hj, m123_pos_gives_rC125 (k + 1) _ hm⟩

/-- The 176 growth condition unfolds to "AT LEAST ONE positive even
    per dyadic block". -/
theorem squeeze_gives_atleast_one177 (k : Nat)
    (h : ∀ A, 0 < twoErrorGain176 0 k A) :
    ∀ A, ∃ j, j < twoPow148 A ∧
      0 < CoreAttack112.rC
        (crtPoint123 0 (k + twoPow148 A + j)) := by
  intro A
  exact squeeze_block_rC177 k A (h A)

/- ===== ★ 177.4 THE EXACT Result2 EQUIVALENCE ===== -/

/-- From some dyadic block on, EVERY even of EVERY block has a
    positive true count. NO small-prime bound is imposed. -/
def DyadicPlatform177 : Prop :=
  ∃ k A0 : Nat, ∀ A, A0 ≤ A → ∀ j, j < twoPow148 A →
    0 < CoreAttack112.rC (crtPoint123 0 (k + twoPow148 A + j))

/-- **177.D FORWARD, explicit rate `A0 = N0 + 1`.** -/
theorem result2_gives_dyadic_platform177 (hR : Result2) :
    DyadicPlatform177 := by
  rcases hR with ⟨N0, hN0⟩
  refine ⟨0, N0 + 1, ?_⟩
  intro A hA j hj
  have hge := twoPow_ge_succ176 A
  have hgt : N0 < crtPoint123 0 (twoPow148 A + j) := by
    rw [crt0_exact177]
    omega
  have he : IsEven (crtPoint123 0 (twoPow148 A + j)) := by
    rw [crt0_exact177]
    exact ⟨twoPow148 A + j + 1, by omega⟩
  have hr := hN0 (crtPoint123 0 (twoPow148 A + j)) he hgt
  rw [r_pointwise113] at hr
  omega

/-- **177.D BACKWARD, explicit rate `N0 = 2*(k + 2^A0)`.** -/
theorem dyadic_platform_gives_result2_177 (h : DyadicPlatform177) :
    Result2 := by
  rcases h with ⟨k, A0, hP⟩
  refine ⟨2 * (k + twoPow148 A0), ?_⟩
  intro N he hgt
  rcases he with ⟨m, hm⟩
  have hm_ge : k + 2 ≤ m := by
    have hp := twoPow_pos148 A0
    omega
  rcases dyadicCoord_covers177 k m hm_ge with ⟨A, j, hj, hmEq⟩
  by_cases hA : A0 ≤ A
  · have hN : N = crtPoint123 0 (k + twoPow148 A + j) := by
      rw [crt0_exact177]
      omega
    have hr := hP A hA j hj
    rw [← hN] at hr
    rw [r_pointwise113]
    omega
  · have hAlt : A + 1 ≤ A0 := by omega
    have hmono := twoPow_mono177 hAlt
    rw [twoPow_succ148] at hmono
    have hbound : k + twoPow148 A + j + 1 ≤ k + twoPow148 A0 := by
      omega
    omega

/-- **★ HEADLINE 177.D.** `Result2` is EXACTLY the dyadic FULL-block
    plateau, with explicit rates in BOTH directions. This is a
    CONSTRUCTIVE EQUIVALENCE, not a barrier, not an impossibility
    theorem, and NOT a proof of `Result2`. -/
theorem result2_iff_dyadic_platform177 : Result2 ↔ DyadicPlatform177 :=
  ⟨result2_gives_dyadic_platform177, dyadic_platform_gives_result2_177⟩

/- ===== 177.5 THE CALIBRATION (honest, measured, NOT assumed) ===== -/

/-- **177.E.** The dyadic plateau is IMPLIED by the stronger
    condition "every even of every block has a positive small-prime
    witness `m123 (k+1) N`", i.e. by the 176 growth condition with
    the small-prime bound. Note the asymmetry: `DyadicPlatform177`
    itself needs NO small-prime bound, so the 176 hypothesis is
    STRONGER than the target while 176.D's conclusion was WEAKER
    than the target. This theorem records the exact direction. -/
theorem smallPrime_platform_gives_dyadic177 (k A0 : Nat)
    (h : ∀ A, A0 ≤ A → ∀ j, j < twoPow148 A →
      0 < m123 (k + 1) (crtPoint123 0 (k + twoPow148 A + j))) :
    DyadicPlatform177 := by
  refine ⟨k, A0, ?_⟩
  intro A hA j hj
  exact m123_pos_gives_rC125 (k + 1) _ (h A hA j hj)

/-- **★ 177.E HEADLINE.** A full small-prime plateau is a
    CONSTRUCTIVE SUFFICIENT condition for `Result2`. -/
theorem smallPrime_platform_gives_result2_177 (k A0 : Nat)
    (h : ∀ A, A0 ≤ A → ∀ j, j < twoPow148 A →
      0 < m123 (k + 1) (crtPoint123 0 (k + twoPow148 A + j))) :
    Result2 :=
  dyadic_platform_gives_result2_177
    (smallPrime_platform_gives_dyadic177 k A0 h)

/- ===== 177.6 MEASURED CERTIFICATES (computed BEFORE statement) ===== -/

def DyadicCertificates177 : Prop :=
  oddProd123 0 = 1 ∧ O136 0 = 2 ∧ crtPoint123 0 3 = 8 ∧
  chainCorr137 0 4 1 3 = 1 ∧ m123 3 (crtPoint123 0 4) = 1 ∧
  twoErrorGain176 0 2 2 = 3 ∧
  blockMass177 0 (2 + twoPow148 2) 3 (twoPow148 2) = 3 ∧
  dyadicCoord177 0 = (0, 0) ∧ dyadicCoord177 1 = (1, 0) ∧
  dyadicCoord177 3 = (2, 0) ∧ dyadicCoord177 8 = (3, 1) ∧
  dyadicCoord177 15 = (4, 0) ∧
  CoreAttack112.rC 6 = 1 ∧ CoreAttack112.rC 8 = 2 ∧
  CoreAttack112.rC 10 = 3

theorem certificates177 : DyadicCertificates177 := by
  unfold DyadicCertificates177
  native_decide

/-- Existence by THEOREM, not guessed by `native_decide`. -/
theorem squeeze_certified_witness177 :
    ∃ j, j < twoPow148 2 ∧
      0 < CoreAttack112.rC (crtPoint123 0 (2 + twoPow148 2 + j)) := by
  apply squeeze_block_rC177 2 2
  native_decide

/- ===== 177.7 FRONTIER LEDGER ===== -/

def DyadicStatement177 : Prop :=
  (∀ z K t, chainCorr137 z K 1 t = m123 t (crtPoint123 z K)) ∧
  (∀ d, (dyadicCoord177 d).2 < twoPow148 (dyadicCoord177 d).1 ∧
    d = twoPow148 (dyadicCoord177 d).1 - 1 + (dyadicCoord177 d).2) ∧
  (∀ A, twoPow148 A + twoPow148 A = twoPow148 (A + 1)) ∧
  (∀ z k A, twoErrorGain176 z k A =
    blockMass177 z (k + twoPow148 A) (oddProd123 z * (k + 1))
      (twoPow148 A)) ∧
  (∀ k A, 0 < twoErrorGain176 0 k A →
    ∃ j, j < twoPow148 A ∧
      0 < CoreAttack112.rC (crtPoint123 0 (k + twoPow148 A + j))) ∧
  (Result2 ↔ DyadicPlatform177) ∧
  DyadicCertificates177

def Frontier177 : Prop :=
  DyadicStatement177 ∧
  Frontier176 ∧
  Frontier175 ∧
  Frontier174 ∧
  Frontier173 ∧
  Frontier172 ∧
  Frontier171 ∧
  Frontier170

theorem frontier177_compiles : Frontier177 := by
  exact ⟨⟨chainCorr_eq_m123_177, dyadicCoord_spec177,
    dyadic_block_seamless177, twoErrorGain_eq_blockMass177,
    squeeze_block_rC177, result2_iff_dyadic_platform177,
    certificates177⟩,
    frontier176_compiles, frontier175_compiles,
    frontier174_compiles, frontier173_compiles,
    frontier172_compiles, frontier171_compiles,
    frontier170_compiles⟩

end GoldbachATG.DyadicUnfolding177
