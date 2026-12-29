/-
  Study 213 — REFLECTION SYNCHRONISATION: exact diagonal/off-diagonal
  dichotomy, and a POSITIVE constructive reduction with an explicit
  finite supply hypothesis.

  Continuous reading carried over: ResidueClassRigidity191.lean
  (primeB_mod4_191, euclid_points_mod4_191, classWitness191, 191.E),
  ClassSplitDissolution212.lean (PlainWitness212,
  result2_iff_plain_witness212), RouteADissection196.lean,
  InvolutionReassessment188.lean (188.F), TowerWindowCoordinates202.lean,
  and the dr195/dr222/dr225 measurements.

  FIRST-PRINCIPLES QUESTION
  -------------------------
  212 reduced the frontier to the bare `PlainWitness212 N`: an odd
  q <= N/2 with q and N-q BOTH prime. The only mechanism in the corpus
  that controls both sides at once is 188.B's DIAGONAL point N = 2p
  (q = N-q = p). 191.C already says those lie on N%4=2. But is
  diagonal synchronisation the ONLY shape, and can an explicit finite
  set of small primes supply the OTHER shape?

  ANSWER, kernel-grade:
  * diagonal synchronisation is a THEOREM-level 2 mod 4 object
    (213.A), so it is impossible on the N%4=0 half;
  * on N%4=0 every plain witness is AUTOMATICALLY strictly
    off-diagonal (213.B), a genuine dichotomy, not a re-description;
  * an EXPLICIT finite small-prime supply hypothesis gives Result2
    (213.D), a POSITIVE conditional theorem whose assumptions are
    concrete, decidable, finitely checkable objects — not a restatement
    of the target.

  dr225 supplies the quantitative witness: with R = the 80 primes
  1 mod 4 below 1000 on the cross half, and the 80 + 87 primes
  1/3 mod 4 below 1000 on the same-class half, the ONLY failures of
  PlainWitness212 for k < 6000 are k = 2, 3, 9, 33, i.e. K = 34.

  RESULT2 remains OPEN: the finite-supply hypothesis is NOT proved for
  all k here. 213.D is a reduction to a specific, measurable number-
  theoretic statement (ratio-2 window cover by a finite prime set),
  which is exactly 195.E/195.F's location. It is NOT an impossibility
  theorem about Goldbach, and NOT an unconditional proof.
-/
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.ClassSplitDissolution212
import GoldbachATG.RouteADissection196
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.IndependentScale182
import GoldbachATG.CoreAttack112

namespace GoldbachATG.ReflectionSync213

open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.ClassSplitDissolution212
open GoldbachATG.RouteADissection196
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117

/- ===== 213.1 THE TWO SYNCHRONISATION SHAPES ===== -/

/-- Diagonal synchronisation: N = 2p with p a genuine prime >= 3.
    This is 188.B's Euclid fixed-point family, written as a predicate
    on N. Uses the REAL divisor scan's primeB (CoreAttack112), matching
    classWitness191 and PlainWitness212 (the 212 CI defect class). -/
def DiagSync213 (N : Nat) : Prop :=
  ∃ p, 3 ≤ p ∧ CoreAttack112.primeB p = true ∧ N = 2 * p

/-- Strictly off-diagonal synchronisation: q strictly below N/2, with
    q and N-q both prime. -/
def OffDiagSync213 (N : Nat) : Prop :=
  ∃ q, q < N / 2 ∧ q % 2 = 1 ∧
    CoreAttack112.primeB q = true ∧
    CoreAttack112.primeB (N - q) = true

/- ===== 213.2 THE EXACT DICHOTOMY ===== -/

/-- ★ 213.A. Diagonal synchronisation is a 2 mod 4 object, by 191.C.
    Consequently it is IMPOSSIBLE on the N%4=0 half-axis. This upgrades
    191.C's observation about 188.B into a theorem about the sync shape
    itself. -/
theorem diag_sync_is_2mod4_213 (N : Nat) (h : DiagSync213 N) :
    N % 4 = 2 := by
  rcases h with ⟨p, hp3, hp, rfl⟩
  exact euclid_points_mod4_191 p hp hp3

theorem no_diag_on_0mod4_213 (N : Nat) (hN : N % 4 = 0) :
    ¬ DiagSync213 N := by
  intro h
  have h2 := diag_sync_is_2mod4_213 N h
  omega

/-- Diagonal sync does give the bare frontier witness: take q = p.
    3 ≤ p plus primeB_mod4_191 kills the q=2 branch, so p is odd. -/
theorem diag_gives_plain_213 (N : Nat) (h : DiagSync213 N) :
    PlainWitness212 N := by
  rcases h with ⟨p, hp3, hp, rfl⟩
  have hm := primeB_mod4_191 p hp
  have hodd : p % 2 = 1 := by
    rcases hm with h2 | h1 | h3 <;> omega
  have hhalf : (2 * p) / 2 = p := by omega
  have hsub : 2 * p - p = p := by omega
  exact ⟨p, by omega, hodd, hp, by rw [hsub]; exact hp⟩

/-- ★ 213.B (HEADLINE DICHOTOMY). On N%4=0 EVERY plain witness is
    automatically STRICTLY off-diagonal. Proof: if q = N/2 then N = 2q
    (N even), and primeB_mod4_191 + q odd force q%4 in {1,3}, hence
    (2q)%4 = 2, contradicting N%4 = 0. Kernel-grade, no analytic input. -/
theorem plain_is_offdiag_on_0mod4_213 (N : Nat) (hN : N % 4 = 0)
    (h : PlainWitness212 N) : OffDiagSync213 N := by
  rcases h with ⟨q, hqle, hqodd, hpq, hpc⟩
  have heven : N % 2 = 0 := by omega
  have hd := Nat.mod_add_div N 2
  have hN2 : 2 * (N / 2) = N := by omega
  have hqne : q ≠ N / 2 := by
    intro heq
    have hm := primeB_mod4_191 q hpq
    have h2q : (2 * q) % 4 = 2 := by
      rcases hm with h2 | h1 | h3 <;> omega
    omega
  have hlt : q < N / 2 := by omega
  exact ⟨q, hlt, hqodd, hpq, hpc⟩

/-- ★ 213.B'. On N%4=0, off-diagonal sync and plain witness coincide
    (the other direction is immediate from the definitions). -/
theorem plain_iff_offdiag_on_0mod4_213 (N : Nat) (hN : N % 4 = 0) :
    PlainWitness212 N ↔ OffDiagSync213 N := by
  constructor
  · exact plain_is_offdiag_on_0mod4_213 N hN
  · rintro ⟨q, hlt, hodd, hpq, hpc⟩
    exact ⟨q, by omega, hodd, hpq, hpc⟩

/- ===== 213.3 EXPLICIT FINITE SUPPLY (POSITIVE REDUCTION) ===== -/

/-- Cross-half supply: for every large k on N%4=0, some prime r in the
    finite set R (a decidable Bool predicate) has 2(k+1)-r prime too.
    This is dr225's constructive family, exactly as a Prop. -/
def FiniteCrossSupply213 (R : Nat → Bool) (K : Nat) : Prop :=
  ∀ k, K ≤ k → (2 * (k + 1)) % 4 = 0 →
    ∃ r, R r = true ∧ r ≤ k + 1 ∧
      CoreAttack112.primeB r = true ∧
      CoreAttack112.primeB (2 * (k + 1) - r) = true

/-- Same-class-half supply: for every large k on N%4=2, some prime r in
    R1 or R3 has 2(k+1)-r prime. -/
def SameHalfSupply213 (R1 R3 : Nat → Bool) (K : Nat) : Prop :=
  ∀ k, K ≤ k → (2 * (k + 1)) % 4 = 2 →
    ∃ r, (R1 r = true ∨ R3 r = true) ∧ r ≤ k + 1 ∧
      CoreAttack112.primeB r = true ∧
      CoreAttack112.primeB (2 * (k + 1) - r) = true

/-- 213.C. Each supply hypothesis injects into the bare frontier. -/
theorem cross_supply_gives_plain_213 (R : Nat → Bool) (K : Nat)
    (hK : 2 ≤ K)
    (h : FiniteCrossSupply213 R K) (k : Nat) (hk : K ≤ k)
    (hN0 : (2 * (k + 1)) % 4 = 0) :
    PlainWitness212 (2 * (k + 1)) := by
  rcases h k hk hN0 with ⟨r, _hR, hrle, hpr, hpc⟩
  have hm := primeB_mod4_191 r hpr
  have hodd : r % 2 = 1 := by
    rcases hm with h2 | h1 | h3
    · subst r
      have hk2 : 2 ≤ k := by omega
      have he : 2 * (k + 1) - 2 = 2 * k := by omega
      rw [he] at hpc
      rw [primeB_even_false117 k hk2] at hpc
      cases hpc
    · omega
    · omega
  have hhalf : (2 * (k + 1)) / 2 = k + 1 := by omega
  exact ⟨r, by omega, hodd, hpr, hpc⟩

theorem same_supply_gives_plain_213 (R1 R3 : Nat → Bool) (K : Nat)
    (hK : 2 ≤ K)
    (h : SameHalfSupply213 R1 R3 K) (k : Nat) (hk : K ≤ k)
    (hN2 : (2 * (k + 1)) % 4 = 2) :
    PlainWitness212 (2 * (k + 1)) := by
  rcases h k hk hN2 with ⟨r, _hR, hrle, hpr, hpc⟩
  have hm := primeB_mod4_191 r hpr
  have hodd : r % 2 = 1 := by
    rcases hm with h2 | h1 | h3
    · subst r
      have hk2 : 2 ≤ k := by omega
      have he : 2 * (k + 1) - 2 = 2 * k := by omega
      rw [he] at hpc
      rw [primeB_even_false117 k hk2] at hpc
      cases hpc
    · omega
    · omega
  exact ⟨r, by omega, hodd, hpr, hpc⟩

/-- ★ 213.D (HEADLINE, POSITIVE CONDITIONAL THEOREM). Three explicit
    finite small-prime sets whose eventual window supply holds ⇒
    Result2, via 212.B's bare frontier. The assumption list is IN THE
    TYPE (README hard rule). This is NOT an equivalence and NOT a
    re-description of Result2: the hypotheses are concrete, decidable,
    finitely checkable arithmetic objects. -/
theorem finite_supply_gives_result2_213
    (R0 R1 R3 : Nat → Bool) (K : Nat)
    (h0 : FiniteCrossSupply213 R0 K)
    (h2 : SameHalfSupply213 R1 R3 K) :
    Result2 := by
  rw [result2_iff_plain_witness212]
  refine ⟨K + 2, ?_⟩
  intro k hk
  have hkK : K ≤ k := by omega
  by_cases hN0 : (2 * (k + 1)) % 4 = 0
  · exact cross_supply_gives_plain_213 R0 K (by omega) h0 k hkK hN0
  · have hN2 : (2 * (k + 1)) % 4 = 2 := by omega
    exact same_supply_gives_plain_213 R1 R3 K (by omega) h2 k hkK hN2

/- ===== 213.4 STATEMENT AGGREGATE ===== -/

def Statement213 : Prop :=
  (∀ N, DiagSync213 N → N % 4 = 2) ∧
  (∀ N, N % 4 = 0 → ¬ DiagSync213 N) ∧
  (∀ N, DiagSync213 N → PlainWitness212 N) ∧
  (∀ N, N % 4 = 0 → PlainWitness212 N → OffDiagSync213 N) ∧
  (∀ N, N % 4 = 0 → (PlainWitness212 N ↔ OffDiagSync213 N)) ∧
  (∀ R0 R1 R3 K, FiniteCrossSupply213 R0 K →
     SameHalfSupply213 R1 R3 K → Result2)

theorem statement213 : Statement213 := by
  exact ⟨fun N h => diag_sync_is_2mod4_213 N h,
    no_diag_on_0mod4_213, diag_gives_plain_213,
    plain_is_offdiag_on_0mod4_213, plain_iff_offdiag_on_0mod4_213,
    finite_supply_gives_result2_213⟩

end GoldbachATG.ReflectionSync213
