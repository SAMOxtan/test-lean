/-
  Study 226 — A DIRECT CONSTRUCTIVE BRIDGE FROM THE DIAGONAL ATOM ROW
  TO THE CORPUS COUNT `r N`, WITH THE EVEN-PRIME CORNER EXACTLY
  ISOLATED.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only for methodology/axioms/lemmas -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  WHY THIS ROUND MOVES (NOT ANOTHER 223/224/225 RESTATEMENT)
  ----------------------------------------------------------
  225.H re-expressed Result2 as the eventual failure of the diagonal
  partner deficit to attain its shape maximum. Its proof went through
  the LONG chain Result2 <-> BaseHit179 (179), 183.A
  (residual183 = halfCount131), and 225.F (residual183 = diagonal row).
  That chain is correct but it makes the equivalence look like a
  byproduct of the SAC platform certificate machinery. One should ask,
  rather than assume: is there a DIRECT, POINTWISE bridge between the
  atom matrix's diagonal row and the corpus's OWN representation count
  `GoldbachATG.r N` from Basic.lean, with NO SAC chain at all?

  There is. This round proves, for each k >= 2, the exact pointwise
  equivalence
      0 < row197 primePred182 k (k+1)  <->  1 <= r (2*(k+1)),
  and derives Result2 <-> eventual diagonal row positivity DIRECTLY
  from the Definition of Result2 (no 179, no 183, no 225.F). The
  mechanism is a genuine construction in both directions:
    row -> r : extract one q <= k+1 with atom197 = 1 (a real
      induction on the row), use primeB_spec to get IsPrime112,
      then rC_ge_one_of_pair and r_pointwise113.
    r -> row : extract a prime pair p, N-p from
      countPairs112_pos_gives_pair, prove BOTH are ODD by a new
      kernel lemma (the even prime 2 is excluded from odd columns),
      take the smaller half q = min(p, N-p) <= k+1, and inject that
      single atom back into the row.
  The k=0,1 corner (N=2,4) is NOT swept under the rug: at N=4 the
  even prime 2 gives r 4 = 1 while the diagonal row is 0 and
  s(2) = 0. This is why the reverse direction needs k >= 2, and why
  BaseHit179's eventual positivity needs K >= 2.

  Continuous body reading of the local corpus:
    Basic.lean:20-45 (primeB, divScan, countPairs, r, IsEven,
      Result1, Result2);
    CoreAttack112.lean:46-91, :96-180 (primeB, IsPrime112,
      primeB_spec, allNoDivFrom2_spec, countPairs112, rC,
      countPairs112_pos_of_index, rC_ge_one_of_pair,
      countPairs112_pos_gives_pair, concrete_iff_tail,
      DefinitionalBridge112);
    Ledge113.lean:115-135 (countPairs_agree113, r_pointwise113,
      definitional_bridge_is_theorem113, unconditional_core_reduction113);
    UniformSizeBarrier197.lean:497-523 (atom197, row197, cum197);
    IndependentScale182.lean:144 (primePred182 = primeB);
    AdditiveBasis174.lean:275-300 (primeB_even_composite174);
    SparseColumnCertificate224.lean (oddPrimeCount224,
      row_le_oddPrimeCount224, SparseRate224);
    PartnerDeficit225.lean (DiagPartnerDeficit225,
      diag_deficit_lt_s_iff_row_pos225,
      result2_iff_eventual_row_pos225,
      result2_iff_diag_partner_deficit225);
    SACPlatformCertificate179.lean:296-318 (BaseHit179,
      result2_iff_sac_certificate179);
    PrerequisiteClosure199.lean:134-147 (uniformColumns_iff_result2_199);
    WBenchmarkDichotomy204.lean:116-243; ATG11Bridge209.lean:74-260;
    DeficitProfile223.lean; InterfaceEquivalence210.lean:63-93.
  Methodology calibration from the papers already read in 220-225
  (no new import, no news): Feng arXiv:2612.21913 ("several
  coefficients considered together"), ATG Thm 8.1/6.1, Zenodo
  25135691, Eto arXiv:2612.39031. No analytic input imported.

  KERNEL RESULTS (0 sorry, no new axiom, no analytic input imported)
    226.A  row_pos_gives_atom226, atom_one_gives_conditions226,
           row_pos_of_atom226 (real row induction, no choice).
    226.B  odd_of_prime_pair226: in a prime pair for an even N >= 6,
           the first member is ODD; proved from primeB_even_composite174
           by excluding p = 2 via N - p >= 4 even.
    226.C  diag_row_pos_gives_r226: diagonal row > 0 implies
           1 <= r (2*(k+1)) for EVERY k.
    226.D  r_gives_diag_row_pos226: for k >= 2, 1 <= r (2*(k+1))
           implies diagonal row > 0; diag_row_pos_iff_r226.
    226.E  result2_iff_diag_row_pos_direct226: Result2 <-> eventual
           diagonal row positivity, DIRECTLY from the definition.
    226.F  direct_path_agrees_with_225H_226,
           baseHit_iff_diag_row_pos226: consistency with the SAC path.
    226.G  corner_four226, corner_mechanism226: the even-prime corner
           N = 4 is certified explicitly (r 4 = 1, row = 0, s = 0).
    226.H  DiagonalCertificates226 (native_decided), Statement226.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.AdditiveBasis174
import GoldbachATG.PartnerDeficit225
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.DeficitProfile223
import GoldbachATG.ATG11Bridge209
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.InterfaceEquivalence210

namespace GoldbachATG.DiagonalBridge226

open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.AdditiveBasis174
open GoldbachATG.PartnerDeficit225
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.DeficitProfile223
open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.PrerequisiteClosure199

/- ===== 226.1 226.A: ROW ARITHMETIC, NO CHOICE ===== -/

/-- An atom197 value is 0 or 1. -/
theorem atom_le_one226 (P : Nat → Bool) (k q : Nat) :
    atom197 P k q ≤ 1 := by
  unfold atom197
  by_cases h : P q = true ∧ q % 2 = 1 ∧ P (2 * (k + 1) - q) = true
  · simp [h]
  · simp [h]

/-- **226.A.1.** atom197 = 1 gives back exactly the three conditions. -/
theorem atom_one_gives_conditions226 (P : Nat → Bool) (k q : Nat)
    (h : atom197 P k q = 1) :
    P q = true ∧ q % 2 = 1 ∧ P (2 * (k + 1) - q) = true := by
  unfold atom197 at h
  by_cases hc : P q = true ∧ q % 2 = 1 ∧ P (2 * (k + 1) - q) = true
  · exact hc
  · simp [hc] at h

/-- **226.A.2.** A positive row CONTAINS a real atom: genuine
    induction on Q, no choice, no finite sets. -/
theorem row_pos_gives_atom226 (P : Nat → Bool) (k Q : Nat)
    (h : 0 < row197 P k Q) :
    ∃ q, q ≤ Q ∧ 1 ≤ q ∧ atom197 P k q = 1 := by
  induction Q with
  | zero =>
      simp [row197] at h
  | succ Q ih =>
      change 0 < row197 P k Q + atom197 P k (Q + 1) at h
      by_cases ha : atom197 P k (Q + 1) = 1
      · exact ⟨Q + 1, by omega, by omega, ha⟩
      · have hb := atom_le_one226 P k (Q + 1)
        have ha0 : atom197 P k (Q + 1) = 0 := by omega
        have hprev : 0 < row197 P k Q := by omega
        rcases ih hprev with ⟨q, hqQ, hq1, hqa⟩
        exact ⟨q, by omega, hq1, hqa⟩

/-- **226.A.3.** Conversely, a single atom inside the window forces
    the row to be positive. -/
theorem row_pos_of_atom226 (P : Nat → Bool) (k Q q : Nat)
    (hqQ : q ≤ Q) (ha : atom197 P k q = 1) :
    0 < row197 P k Q := by
  induction Q with
  | zero =>
      have hq0 : q = 0 := by omega
      subst q
      unfold atom197 at ha
      simp at ha
  | succ Q ih =>
      by_cases hq : q ≤ Q
      · have h := ih hq
        change 0 < row197 P k Q + atom197 P k (Q + 1)
        omega
      · have hqe : q = Q + 1 := by omega
        change 0 < row197 P k Q + atom197 P k (Q + 1)
        rw [hqe] at ha
        omega

/- ===== 226.2 ★ 226.B: THE EVEN PRIME IS THE ONLY OBSTRUCTION ===== -/

/-- **★ 226.B.** If N is even and N >= 6, and BOTH p and N-p are
    (concretely) prime with p <= N, then p is ODD. Proof: if p is even,
    write p = 2*(p/2). For p/2 >= 2 the corpus's own
    primeB_even_composite174 contradicts IsPrime112 p; hence p = 2.
    But then N - p = N - 2 >= 4 is even, so the same lemma contradicts
    IsPrime112 (N-p). NO sieve, NO infinitude of primes, NO axiom. -/
theorem odd_of_prime_pair226 (N p : Nat) (hN6 : 6 ≤ N)
    (hNeven : N % 2 = 0)
    (hp : CoreAttack112.IsPrime112 p)
    (hq : CoreAttack112.IsPrime112 (N - p)) (hple : p ≤ N) :
    p % 2 = 1 := by
  have hp2 : 2 ≤ p := hp.1
  by_cases hodd : p % 2 = 1
  · exact hodd
  · have heven : p % 2 = 0 := by omega
    have hpb : CoreAttack112.primeB p = true :=
      (CoreAttack112.primeB_spec p).2 hp
    have hmad := Nat.mod_add_div p 2
    have hdecomp : p = 2 * (p / 2) := by omega
    by_cases hm : p / 2 ≤ 1
    · have hp_eq2 : p = 2 := by omega
      have hqb : CoreAttack112.primeB (N - p) = true :=
        (CoreAttack112.primeB_spec (N - p)).2 hq
      have hmad2 := Nat.mod_add_div (N - p) 2
      have hqp_even : (N - p) % 2 = 0 := by omega
      have hdecomp2 : N - p = 2 * ((N - p) / 2) := by omega
      have hNm : 2 ≤ (N - p) / 2 := by omega
      have hfalse := primeB_even_composite174 ((N - p) / 2) hNm
      rw [hdecomp2] at hqb
      rw [hfalse] at hqb
      cases hqb
    · have hm2 : 2 ≤ p / 2 := by omega
      have hfalse := primeB_even_composite174 (p / 2) hm2
      rw [hdecomp] at hpb
      rw [hfalse] at hpb
      cases hpb

/- ===== 226.3 ★ 226.C: DIAGONAL ROW GIVES THE CORPUS COUNT ===== -/

/-- **★ 226.C.** For EVERY k, a positive diagonal row forces
    1 <= r (2*(k+1)) on the corpus's OWN Goldbach count `r` from
    Basic.lean. Chain: extract q -> primeB_spec -> rC_ge_one_of_pair
    -> r_pointwise113 (Ledge113's genuine scanner agreement). -/
theorem diag_row_pos_gives_r226 (k : Nat)
    (h : 0 < row197 primePred182 k (k + 1)) :
    1 ≤ GoldbachATG.r (2 * (k + 1)) := by
  rcases row_pos_gives_atom226 primePred182 k (k + 1) h with
    ⟨q, hqQ, _hq1, hqa⟩
  have hc := atom_one_gives_conditions226 primePred182 k q hqa
  have hp : CoreAttack112.IsPrime112 q :=
    (CoreAttack112.primeB_spec q).1 (by simpa [primePred182] using hc.1)
  have hq : CoreAttack112.IsPrime112 (2 * (k + 1) - q) :=
    (CoreAttack112.primeB_spec (2 * (k + 1) - q)).1
      (by simpa [primePred182] using hc.2.2)
  have hle : q ≤ 2 * (k + 1) := by omega
  have hrC := CoreAttack112.rC_ge_one_of_pair (2 * (k + 1)) q hp hq hle
  have hrp := r_pointwise113 (2 * (k + 1))
  omega

/- ===== 226.4 ★ 226.D: THE CORPUS COUNT GIVES THE DIAGONAL ROW ===== -/

/-- **★ 226.D.** For k >= 2, 1 <= r (2*(k+1)) forces the diagonal row
    to be positive. Chain: r_pointwise113 -> countPairs112_pos_gives_pair
    -> 226.B (oddness) -> take q = p or q = N-p, whichever is <= k+1
    -> row_pos_of_atom226. The `min` is done by an explicit by_cases,
    no choice and no sorting. -/
theorem r_gives_diag_row_pos226 (k : Nat) (hk : 2 ≤ k)
    (h : 1 ≤ GoldbachATG.r (2 * (k + 1))) :
    0 < row197 primePred182 k (k + 1) := by
  have hrp := r_pointwise113 (2 * (k + 1))
  have hcC : 1 ≤ CoreAttack112.rC (2 * (k + 1)) := by omega
  have hc : 1 ≤ CoreAttack112.countPairs112 (2 * (k + 1)) (2 * (k + 1) + 1) := by
    unfold CoreAttack112.rC at hcC
    simpa using hcC
  rcases CoreAttack112.countPairs112_pos_gives_pair
      (2 * (k + 1)) (2 * (k + 1) + 1) hc with ⟨p, hpk, hp, hq⟩
  have hple : p ≤ 2 * (k + 1) := by omega
  have hN6 : 6 ≤ 2 * (k + 1) := by omega
  have hNeven : (2 * (k + 1)) % 2 = 0 := by omega
  have hpodd := odd_of_prime_pair226 (2 * (k + 1)) p hN6 hNeven hp hq hple
  have hqodd : (2 * (k + 1) - p) % 2 = 1 := by
    have hmad := Nat.mod_add_div (2 * (k + 1) - p) 2
    omega
  have hpB : primePred182 p = true := by
    simpa [primePred182] using (CoreAttack112.primeB_spec p).2 hp
  have hqB : primePred182 (2 * (k + 1) - p) = true := by
    simpa [primePred182] using
      (CoreAttack112.primeB_spec (2 * (k + 1) - p)).2 hq
  by_cases hle : p ≤ k + 1
  · have hatom : atom197 primePred182 k p = 1 := by
      unfold atom197
      simp [hpB, hpodd, hqB]
    exact row_pos_of_atom226 primePred182 k (k + 1) p hle hatom
  · have hqle : 2 * (k + 1) - p ≤ k + 1 := by omega
    have hpartner : 2 * (k + 1) - (2 * (k + 1) - p) = p := by omega
    have hatom : atom197 primePred182 k (2 * (k + 1) - p) = 1 := by
      unfold atom197
      rw [hpartner]
      simp [hqB, hqodd, hpB]
    exact row_pos_of_atom226 primePred182 k (k + 1)
      (2 * (k + 1) - p) hqle hatom

/-- **226.D.2.** The exact pointwise equivalence, k >= 2. -/
theorem diag_row_pos_iff_r226 (k : Nat) (hk : 2 ≤ k) :
    0 < row197 primePred182 k (k + 1) ↔
      1 ≤ GoldbachATG.r (2 * (k + 1)) := by
  exact ⟨diag_row_pos_gives_r226 k, r_gives_diag_row_pos226 k hk⟩

/- ===== 226.5 ★ 226.E: THE DIRECT PATH TO RESULT2 ===== -/

/-- **★ 226.E (HEADLINE).** Result2 <-> eventual positivity of the
    diagonal atom row, proved DIRECTLY from Basic.lean's definition
    of Result2 (an exists N0, forall even N > N0, r N >= 1), with
    NO SAC certificate chain, NO 183.A and NO 225.F. Both directions
    construct their own witnesses: K = N0 + 2 and N0 = 2*(K+1).
    An EQUIVALENCE, not a proof of Result2. -/
theorem result2_iff_diag_row_pos_direct226 :
    GoldbachATG.Result2 ↔
      ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1) := by
  constructor
  · rintro ⟨N0, hN0⟩
    refine ⟨N0 + 2, ?_⟩
    intro k hk
    have hk2 : 2 ≤ k := by omega
    have heven : GoldbachATG.IsEven (2 * (k + 1)) := by
      unfold GoldbachATG.IsEven
      exact ⟨k + 1, rfl⟩
    have hgt : 2 * (k + 1) > N0 := by omega
    have hr := hN0 (2 * (k + 1)) heven hgt
    exact r_gives_diag_row_pos226 k hk2 hr
  · rintro ⟨K, hK⟩
    refine ⟨2 * (K + 1), ?_⟩
    intro N he hgt
    unfold GoldbachATG.IsEven at he
    rcases he with ⟨t, ht⟩
    have ht1 : 1 ≤ t := by omega
    have htK : K ≤ t - 1 := by omega
    have hrow := hK (t - 1) htK
    have hr := diag_row_pos_gives_r226 (t - 1) hrow
    have heq : 2 * ((t - 1) + 1) = N := by omega
    rwa [heq] at hr

/- ===== 226.6 226.F: CONSISTENCY WITH THE SAC PATH ===== -/

/-- The DIRECT path and 225.H's SAC path agree, since both are
    equivalences with Result2. This certifies that 226 did not
    silently change the target. -/
theorem direct_path_agrees_with_225H_226 :
    (∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ↔
      (∃ K, ∀ k, K ≤ k →
        DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1)) := by
  exact result2_iff_eventual_row_pos225.symm.trans
    result2_iff_diag_partner_deficit225

/-- An INDEPENDENT derivation of BaseHit179 <-> eventual diagonal row
    positivity (179's chain plus the direct path, no 183.A). -/
theorem baseHit_iff_diag_row_pos226 :
    BaseHit179 ↔
      ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1) := by
  rw [← result2_iff_sac_certificate179]
  exact result2_iff_diag_row_pos_direct226

/- ===== 226.7 ★ 226.G: THE EVEN-PRIME CORNER, CERTIFIED ===== -/

/-- **★ 226.G.** The corner is REAL and EXACT: at N = 4 the even prime
    2 supplies r 4 = 1 while the odd-column diagonal row is 0 and
    oddPrimeCount224 2 = 0. This is exactly why 226.D needs k >= 2 and
    why the eventual positivity in BaseHit179 needs K >= 2. -/
theorem corner_four226 :
    GoldbachATG.r 4 = 1 ∧ GoldbachATG.r 2 = 0 ∧
    row197 primePred182 1 2 = 0 ∧ oddPrimeCount224 2 = 0 ∧
    DiagPartnerDeficit225 1 = 0 := by
  native_decide

theorem corner_mechanism226 :
    (1 ≤ GoldbachATG.r 4) ∧
    ¬ (0 < row197 primePred182 1 2) ∧
    (∀ k, 2 ≤ k →
      (0 < row197 primePred182 k (k + 1) ↔
        1 ≤ GoldbachATG.r (2 * (k + 1)))) := by
  exact ⟨by native_decide, by native_decide,
    fun k hk => diag_row_pos_iff_r226 k hk⟩

/- ===== 226.8 KERNEL CERTIFICATES (dr241) ===== -/

/-- All values computed by dr241 BEFORE these statements, then
    native-decided here. No search in Lean. -/
def DiagonalCertificates226 : Prop :=
  GoldbachATG.r 4 = 1 ∧ GoldbachATG.r 2 = 0 ∧
  GoldbachATG.r 6 = 1 ∧ GoldbachATG.r 22 = 5 ∧
  row197 primePred182 1 2 = 0 ∧ row197 primePred182 2 3 = 1 ∧
  row197 primePred182 10 11 = 3 ∧
  oddPrimeCount224 11 = 4 ∧ DiagPartnerDeficit225 10 = 1

theorem diagonal_certificates226 : DiagonalCertificates226 := by
  unfold DiagonalCertificates226
  native_decide

/- ===== 226.9 STATEMENT AGGREGATE ===== -/

def Statement226 : Prop :=
  (∀ P k Q, 0 < row197 P k Q →
    ∃ q, q ≤ Q ∧ 1 ≤ q ∧ atom197 P k q = 1) ∧
  (∀ P k Q q, q ≤ Q → atom197 P k q = 1 → 0 < row197 P k Q) ∧
  (∀ N p, 6 ≤ N → N % 2 = 0 → CoreAttack112.IsPrime112 p →
     CoreAttack112.IsPrime112 (N - p) → p ≤ N → p % 2 = 1) ∧
  (∀ k, 0 < row197 primePred182 k (k + 1) →
    1 ≤ GoldbachATG.r (2 * (k + 1))) ∧
  (∀ k, 2 ≤ k → 1 ≤ GoldbachATG.r (2 * (k + 1)) →
    0 < row197 primePred182 k (k + 1)) ∧
  (GoldbachATG.Result2 ↔
    ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
  (BaseHit179 ↔
    ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) ∧
  (1 ≤ GoldbachATG.r 4 ∧ ¬ (0 < row197 primePred182 1 2)) ∧
  DiagonalCertificates226

theorem statement226 : Statement226 := by
  exact ⟨row_pos_gives_atom226, row_pos_of_atom226,
    odd_of_prime_pair226, diag_row_pos_gives_r226,
    r_gives_diag_row_pos226, result2_iff_diag_row_pos_direct226,
    baseHit_iff_diag_row_pos226,
    ⟨(corner_mechanism226).1, (corner_mechanism226).2.1⟩,
    diagonal_certificates226⟩

end GoldbachATG.DiagonalBridge226
