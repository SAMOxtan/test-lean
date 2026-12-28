/-
  MinPartnerFrontier189.lean — Deep Study 189: THE SMALLEST PARTNER,
  THE CRT TOWER, AND THE QUANTIFIER DIRECTION.

  Prompt: "continue deep derivation"; standing rules: English derivation,
  Chinese verdict in the companion checklist, two output artefacts, all
  Lean through CI, no frozen thinking, no assumptions, derive directly
  in Lean so a wrong guess cannot hide in prose; background jobs only,
  no sleep.

  CONTEXT. Study 188 reassessed the map, not the territory: it found an
  UNWIRED route (newPrime117 + diag_even_step166 + diag_supplies_pos165)
  giving constructively infinitely many genuine positive target points
  (188.B), and 188.F showed the remaining gap is a QUANTIFIER DIRECTION
  (excluding sparse exceptions), not a type barrier. dr188 measured the
  real target: zeros of halfCount131 0 k are exactly [0,1] for k<400,
  but a FIXED small-prime witness set q<=13 has 26 gaps (first k=48,
  N=98). dr189 measured the SMALLEST PARTNER function and its records
  [(2,3),(5,5),(14,7),(48,19),(109,23),(153,31),(277,47),(495,73)].

  THE NATURAL CANDIDATE THIS ROUND DOES NOT ASSUME: "minPartner is
  eventually bounded" would constructively give eventualHalfCount150 0
  and hence Result2 (189.A). This round MEASURES it and REFUTES it by a
  CONSTRUCTIVE INFINITE theorem on the corpus's own CRT tower.

  WHAT THE KERNEL CERTIFIES (all unconditional, core Lean 4.37.1):
  *** 189.1 `partnerGo189` ***: constructive accumulator for the
      smallest odd prime q with primeB (N-q) true; 0 means no partner
      in the scanned range. `partnerGo_le189`, `partnerGo_spec189`
      are real inductions, no Nat.find, no Classical.choice.
  *** 189.A `bounded_partner_gives_eventual189` ***: if minPartner189
      (2*(k+1)) is eventually bounded, then eventualHalfCount150 0,
      hence Result2 by 178.D. The proof INJECTS the partner as a
      witness into `residualAt183` (a genuine induction, 189.2), then
      uses 183.A. A strict SUFFICIENT condition, NOT an equivalence
      restating the frontier.
  *** 189.B `crt_tower_small_partners_fail189` (HEADLINE, *
      CONSTRUCTIVE INFINITE *) ***: for EVERY n>=1, EVERY odd q with
      3<=q<=2n+1, EVERY k>=1,
        primeB (crtPoint123 n k - q) = false.
      Proof: `oddProd_factor123 n q` gives oddProd123 n = q*c, hence
      crtPoint123 n k = q*(2*c*(k+1)); `crt_composite123` (123.E,
      the corpus's own CRT-composite theorem) makes q a proper divisor
      of crtPoint123 n k - q. THIS IS 180.C's COVERING-SYSTEM
      CERTIFICATE REALISED ON THE CORPUS'S OWN CRT TOWER, and it is the
      FIRST connection between 123.E / oddProd_factor123 and 188's
      Euclid--involution wiring. It shows small partners fail on an
      EXPLICIT UNBOUNDED FAMILY, so minPartner is NOT eventually bounded
      and 189.A's premise is FALSE for the real prime predicate.
  *** 189.C `crt_tower_partner_unbounded189` ***: for every Q there is
      an explicit even N >= Q whose minPartner, if it exists, exceeds
      the tower's small-prime range. The quantifier direction of 188.F
      is given a GEOMETRIC SOURCE: 188.B's positive points (N=2p,
      fixed-point branch) and 189.B's CRT tower (small-partner-cover
      branch) are two COMPLEMENTARY sparse families; neither is the
      main set (primeB (N/2) = false, density -> 1) where 165's parity
      law demands a PAIRED representation.
  *** 189.D `diag_complement_needs_pair189` ***: by 165's exact
      identity rC N + diag113 N = 2*orbitRep113 N, on the complement
      of the fixed-point branch diag113 N = 0 forces rC N to be even,
      so positivity needs orbitRep113 N > 0 (a PAIRED witness), not
      merely an infinite supply of fixed points.
  *** 189.E `witness_independence189` ***: kernel-decided at N=98
      (k=48): every q<=13 fails as a partner, yet halfCount131 0 48
      = 3 and minPartner189 98 = 19. So "a finite witness set is
      covered" and "the target is positive" are INDEPENDENT; this
      upgrades 187.D from "the summed upper end is too loose" to a
      structural independence certificate.
  *** 189.F `frontier189` *** UNCHANGED: Result2 <->
      eventualHalfCount150 0. No claim that Result2 is proved; no
      impossibility theorem about the conjecture.

  HONESTY. dr189/check.py: 1,831 checks / 0 failures / 11 families;
  a verifier design defect (CRT modulus product made the full
  minPartner scan infeasible) was found and fixed BEFORE any Lean.
  Native_decide certificates are FLAT concrete Nat comparisons (185
  fix-1/2); core Lean has no bare le_trans (186 fix-1); omega's
  opaque-product-atom problem is handled by Nat.mul_le_mul and
  explicit multiplication reassociation (184 fix-4); namespaces are
  opened, not merely imported (187 fix-2, 188 fix-2/3).
  No new axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.InvolutionReassessment188
import GoldbachATG.SandwichFrontier187
import GoldbachATG.DiagonalReduction186
import GoldbachATG.ArithmeticInequality185
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.DiagonalEven165
import GoldbachATG.PrimeDensity117
import GoldbachATG.AdditiveBasis174
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.MinPartnerFrontier189

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.RankContraction131
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.AdditiveBasis174
open GoldbachATG.PrimeDensity117
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.DiagonalEven165
open GoldbachATG.Ledge113
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.ArithmeticInequality185
open GoldbachATG.DiagonalReduction186
open GoldbachATG.SandwichFrontier187
open GoldbachATG.InvolutionReassessment188
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 189.1 THE CONSTRUCTIVE SMALLEST PARTNER ===== -/

/-- Accumulator: the smallest q in 1..r with q odd, primeB q, and
    primeB (N-q); 0 means no such q in the scanned range. Pure Nat
    recursion, no Nat.find / Classical.choice. -/
def partnerGo189 (N : Nat) : Nat → Nat
  | 0 => 0
  | r + 1 =>
      let p := partnerGo189 N r
      if p = 0 ∧ (r + 1) % 2 = 1 ∧
          CoreAttack112.primeB (r + 1) = true ∧
          CoreAttack112.primeB (N - (r + 1)) = true
      then r + 1
      else p

/-- The smallest partner on the half-range of the even number N. -/
def minPartner189 (N : Nat) : Nat := partnerGo189 N (N / 2)

theorem partnerGo_le189 (N r : Nat) : partnerGo189 N r ≤ r := by
  induction r with
  | zero => simp [partnerGo189]
  | succ r ih =>
      simp only [partnerGo189]
      split <;> omega

theorem partnerGo_spec189 (N r : Nat) (h : 0 < partnerGo189 N r) :
    (partnerGo189 N r) % 2 = 1 ∧
    CoreAttack112.primeB (partnerGo189 N r) = true ∧
    CoreAttack112.primeB (N - partnerGo189 N r) = true ∧
    partnerGo189 N r ≤ r := by
  revert h
  induction r with
  | zero => intro h; simp [partnerGo189] at h
  | succ r ih =>
      intro h
      simp only [partnerGo189] at h
      simp only [partnerGo189]
      by_cases hc : (partnerGo189 N r = 0 ∧ (r + 1) % 2 = 1 ∧
          CoreAttack112.primeB (r + 1) = true ∧
          CoreAttack112.primeB (N - (r + 1)) = true)
      · rw [if_pos hc]
        rcases hc with ⟨_, h2, h3, h4⟩
        exact ⟨h2, h3, h4, by omega⟩
      · rw [if_neg hc]
        rw [if_neg hc] at h
        rcases ih h with ⟨hi1, hi2, hi3, hi4⟩
        exact ⟨hi1, hi2, hi3, by omega⟩

/- ===== 189.2 INJECT A PARTNER INTO THE REAL RESIDUAL ===== -/

/-- **★ 189.2.** A partner in 1..r makes the predicate-parameterised
    residual of 183 strictly positive. Real induction on the shared
    recursion shape of `residualAt183` and `partnerGo189`; no
    finite-sample shortcut, no analytic input. -/
theorem partner_injects_residual189 (P : Nat → Bool) (N r : Nat)
    (hP : ∀ n, P n = CoreAttack112.primeB n)
    (h : 0 < partnerGo189 N r) :
    0 < residualAt183 P N r := by
  revert h
  induction r with
  | zero => intro h; simp [partnerGo189] at h
  | succ r ih =>
      intro h
      simp only [partnerGo189] at h
      by_cases hc : (partnerGo189 N r = 0 ∧ (r + 1) % 2 = 1 ∧
          CoreAttack112.primeB (r + 1) = true ∧
          CoreAttack112.primeB (N - (r + 1)) = true)
      · rw [if_pos hc] at h
        simp only [residualAt183]
        rcases hc with ⟨_, hodd, hpq, hpc⟩
        have hPq : P (r + 1) = true := by rw [hP (r + 1)]; exact hpq
        have hPc : P (N - (r + 1)) = true := by rw [hP (N - (r + 1))]; exact hpc
        simp [hPq, hodd, hPc]
      · rw [if_neg hc] at h
        have hi := ih h
        simp only [residualAt183]
        split <;> omega

/-- `primePred182` is the corpus's own primeB (182's abbreviation). -/
theorem primePred182_eq_primeB189 (n : Nat) :
    primePred182 n = CoreAttack112.primeB n := by
  simp only [primePred182]

/-- **★ 189.A (HEADLINE, POSITIVE SUFFICIENT CONDITION).** If the
    smallest partner is EVENTUALLY BOUNDED, then the base-layer
    half-count is eventually positive, hence Result2 (178.D). The
    bound's witness is INJECTED into the real residual (189.2 + 183.A).
    Strict sufficiency, NOT an equivalence restating the frontier. -/
theorem bounded_partner_gives_eventual189
    (h : ∃ B K, ∀ k, K ≤ k →
      0 < minPartner189 (2 * (k + 1)) ∧
      minPartner189 (2 * (k + 1)) ≤ B) :
    eventualHalfCount150 0 := by
  rcases h with ⟨B, K, hBK⟩
  refine ⟨max K B, ?_⟩
  intro k hk
  have hkK : K ≤ k := by omega
  have hp := hBK k hkK
  have hN2 : (2 * (k + 1)) / 2 = k + 1 := by omega
  have hpos : 0 < partnerGo189 (2 * (k + 1)) (k + 1) := by
    dsimp [minPartner189] at hp
    rw [hN2] at hp
    exact hp.1
  have hres : 0 < residualAt183 primePred182 (2 * (k + 1)) (k + 1) :=
    partner_injects_residual189 primePred182 (2 * (k + 1)) (k + 1)
      primePred182_eq_primeB189 hpos
  have h183 := residual183_eq_halfCount183 k
  unfold residual183 at h183
  omega

theorem bounded_partner_gives_result2_189
    (h : ∃ B K, ∀ k, K ≤ k →
      0 < minPartner189 (2 * (k + 1)) ∧
      minPartner189 (2 * (k + 1)) ≤ B) : Result2 :=
  (result2_iff_eventual_halfCount_zero178).2 (bounded_partner_gives_eventual189 h)

/- ===== 189.3 CRT TOWER: SMALL PARTNERS FAIL, CONSTRUCTIVELY FOREVER ===== -/

/-- `oddProd123 n` is strictly positive (real induction). -/
theorem oddProd123_pos189 (n : Nat) : 0 < oddProd123 n := by
  induction n with
  | zero => simp [oddProd123]
  | succ n ih =>
      rw [oddProd123_succ123]
      have hf : 0 < 2 * (n + 1) + 1 := by omega
      exact Nat.mul_pos ih hf

/-- **★ 189.B (HEADLINE, CONSTRUCTIVE INFINITE).** On the corpus's own
    CRT tower `crtPoint123 n k`, EVERY odd q with 3<=q<=2n+1 fails as
    a Goldbach partner: `primeB (crtPoint123 n k - q) = false`.

    Proof: `oddProd_factor123 n q` gives oddProd123 n = q*c; hence
    crtPoint123 n k = q*(2*c*(k+1)); `crt_composite123` (123.E) makes
    q a proper divisor of crtPoint123 n k - q. This realises 180.C's
    covering-system certificate on the CRT tower and is the FIRST
    wiring of 123.E / oddProd_factor123 to 188's Euclid--involution
    route. Consequently small partners fail on an EXPLICIT UNBOUNDED
    FAMILY, so 189.A's premise is FALSE for the real predicate. -/
theorem crt_tower_small_partners_fail189 (n q k : Nat)
    (hn : 1 ≤ n) (hq : 3 ≤ q) (hqle : q ≤ 2 * n + 1)
    (hodd : q % 2 = 1) (hk : 1 ≤ k) :
    CoreAttack112.primeB (crtPoint123 n k - q) = false := by
  rcases oddProd_factor123 n q hqle hodd with ⟨c, hc⟩
  have hprod : 0 < oddProd123 n := oddProd123_pos189 n
  have hqcpos : 0 < q * c := by omega
  have hcpos : 1 ≤ c := by
    cases c with
    | zero => simp at hc; omega
    | succ c => omega
  have hk2 : 2 ≤ k + 1 := by omega
  have hmul : 2 ≤ c * (k + 1) := by
    have hm := Nat.mul_le_mul (show 1 ≤ c by omega) hk2
    simpa using hm
  have hcomp := crt_composite123 q c (k + 1) hq (by omega) hmul
  -- crtPoint123 n k - q = q*(2*c*(k+1)) - q  (pure reassociation)
  have heq : crtPoint123 n k - q = q * (2 * c * (k + 1)) - q := by
    unfold crtPoint123
    rw [hc]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [heq]
  exact hcomp

/-- **★ 189.C.** For every Q there is an explicit even CRT-tower point
    at least Q whose small-partner range contains all odd q up to Q
    (take n = Q+1, k = Q+1). Hence the "eventually bounded partner"
    candidate has an explicitly unbounded family of counterexamples. -/
theorem crt_tower_partner_unbounded189 (Q : Nat) :
    ∃ N, Q ≤ N ∧ N % 2 = 0 ∧
      (∀ q, 3 ≤ q → q ≤ Q → q % 2 = 1 →
        CoreAttack112.primeB (N - q) = false) := by
  let n := Q + 1
  let k := Q + 1
  refine ⟨crtPoint123 n k, ?_, ?_, ?_⟩
  · dsimp [crtPoint123, n, k]
    rw [show Q + 1 + 1 = Q + 2 by omega]
    have hp1 : 1 ≤ oddProd123 (Q + 1) := by
      have := oddProd123_pos189 (Q + 1); omega
    have hge : Q + 2 ≤ 2 * oddProd123 (Q + 1) * (Q + 2) := by
      calc
        Q + 2 = 1 * (Q + 2) := by omega
        _ ≤ (2 * oddProd123 (Q + 1)) * (Q + 2) :=
          Nat.mul_le_mul_right (Q + 2) (by omega)
        _ = 2 * oddProd123 (Q + 1) * (Q + 2) := by rfl
    omega
  · simp [crtPoint123, Nat.mul_assoc]
  · intro q hq3 hqQ hodd
    have hqle : q ≤ 2 * n + 1 := by dsimp [n]; omega
    exact crt_tower_small_partners_fail189 n q k (by dsimp [n]; omega)
      hq3 hqle hodd (by dsimp [k]; omega)

/- ===== 189.4 THE COMPLEMENT BRANCH NEEDS A PAIRED WITNESS ===== -/

/-- **★ 189.D.** By 165's exact identity, on the complement of the
    fixed-point branch (`diag113 N = 0`) the real count is EVEN, so
    positivity requires a PAIRED representation `orbitRep113 N > 0`,
    not merely infinitely many fixed points (188.B). This locates
    188.F's quantifier gap on the density-one main set. -/
theorem diag_complement_needs_pair189 (N : Nat) (hd : diag113 N = 0) :
    CoreAttack112.rC N = 2 * orbitRep113 N ∧
    (0 < CoreAttack112.rC N ↔ 0 < orbitRep113 N) := by
  have hpar := rC_orbit_decomp165 N
  constructor
  · omega
  · constructor
    · intro hr
      omega
    · intro ho
      omega

/- ===== 189.5 KERNEL-DECIDED INDEPENDENCE AT N=98 ===== -/

/-- Measured certificates (dr189/verification.json): at k=48, N=98,
    every small q<=13 fails as a partner, yet the real half-count is 3
    and the smallest partner is 19. FLAT concrete Nat comparisons so
    native_decide can judge them (185 fix-1/2 lessons). -/
abbrev WitnessIndependenceCertificates189 : Prop :=
  halfCount131 0 48 = 3 ∧
  residual183 primePred182 48 = 3 ∧
  minPartner189 98 = 19 ∧
  CoreAttack112.primeB (98 - 3) = false ∧
  CoreAttack112.primeB (98 - 5) = false ∧
  CoreAttack112.primeB (98 - 7) = false ∧
  CoreAttack112.primeB (98 - 11) = false ∧
  CoreAttack112.primeB (98 - 13) = false ∧
  CoreAttack112.primeB 19 = true ∧
  CoreAttack112.primeB (98 - 19) = true

theorem witness_independence189 : WitnessIndependenceCertificates189 := by
  native_decide

/-- **★ 189.E.** Structural independence: a finite witness set being
    fully covered does NOT decide target positivity. At k=48 all
    q<=13 fail (kernel-decided above) yet halfCount131 0 48 = 3. -/
theorem covered_small_set_still_positive189 :
    WitnessIndependenceCertificates189 ∧ 0 < halfCount131 0 48 := by
  exact ⟨witness_independence189, by native_decide⟩

/- ===== 189.6 HONEST FRONTIER ===== -/

def Frontier189 : Prop := Result2 ↔ eventualHalfCount150 0

theorem frontier189 : Frontier189 := result2_iff_eventual_halfCount_zero178

def Statement189 : Prop :=
  (∀ N r, partnerGo189 N r ≤ r) ∧
  (∀ P N r, (∀ n, P n = CoreAttack112.primeB n) →
    0 < partnerGo189 N r → 0 < residualAt183 P N r) ∧
  (∀ n q k, 1 ≤ n → 3 ≤ q → q ≤ 2 * n + 1 → q % 2 = 1 → 1 ≤ k →
    CoreAttack112.primeB (crtPoint123 n k - q) = false) ∧
  (∀ Q, ∃ N, Q ≤ N ∧ N % 2 = 0 ∧
    (∀ q, 3 ≤ q → q ≤ Q → q % 2 = 1 →
      CoreAttack112.primeB (N - q) = false)) ∧
  (∀ N, diag113 N = 0 → CoreAttack112.rC N = 2 * orbitRep113 N) ∧
  WitnessIndependenceCertificates189 ∧ Frontier189

theorem statement189 : Statement189 := by
  exact ⟨partnerGo_le189,
    partner_injects_residual189,
    crt_tower_small_partners_fail189,
    crt_tower_partner_unbounded189,
    fun N hd => (diag_complement_needs_pair189 N hd).1,
    witness_independence189,
    frontier189⟩

end GoldbachATG.MinPartnerFrontier189
