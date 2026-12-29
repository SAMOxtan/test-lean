/-
  Study 224 — THE SPARSE PRIME COLUMNS SUPPLY AN UNCONDITIONAL
  POSITIVE-DENSITY CERTIFICATE, SO THE (1.1) LOSS DENSITY MUST GROW
  WITH THE WINDOW.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only for methodology/axioms/lemmas -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  WHY THIS ROUND MOVES (NOT ANOTHER RESTATEMENT OF 223)
  ----------------------------------------------------
  223 reduced the missing (1.1)-type stability hypothesis to the
  BOUNDEDNESS of one monotone Nat sequence DeficitUpTo223 and proved
  that no finite prefix decides it (223.J). Its honest conclusion was
  that the missing input is a TAIL property of the predicate-specific
  coefficient tensor. That is a shape theorem, and saying it again in
  new words would be exactly the "small increment" failure mode.

  This round asks a different, sharper question: is the tail property
  really out of reach for the REAL predicate primePred182, or does the
  corpus already contain an UNCONDITIONAL column fact that decides a
  whole region of it? The answer comes from the columns, not the rows:
  atom197 requires `primePred182 q = true` for the LEFT coefficient
  q <= Q. Most odd q <= Q are NOT prime. Hence EVERY row is bounded by
  s(Q) := the number of odd prime columns, and the shortfall walk
  therefore has an UNCONDITIONAL rate c(Q) = oddCount204 Q - s(Q) of
  NON-prime odd columns. This is a CertificateSide209 at rate c(Q),
  true for EVERY offset K and EVERY block length n, with NO analytic
  input and NO (1.1).

  Continuous body reading of the local corpus:
    UniformSizeBarrier197.lean:497-523 (atom197, row197, cum197);
    WBenchmarkDichotomy204.lean:116-140, :169-204 (oddCount204,
      oddGap204, atom_le_one204, row_le_odd204), :210-243
      (oddGap_partition204, colGapAt_eq204);
    IndependentScale182.lean:144 (primePred182 = primeB);
    BonferroniCeiling123.lean:435-455 (crt_composite123, the
      corpus's OWN constructive composite witness);
    CoreAttack112.lean:46-91 (primeB, IsPrime112, primeB_spec,
      allNoDivFrom2_spec);
    ATG11Bridge209.lean:74-133, :167-260 (ATG11_209, Bridge209,
      DensityStability209, CertificateSide209, atg_contradiction209,
      density_stability_of_atg11_209, Result2Interface209,
      result2_of_corpus_atg11_209);
    DeficitProfile223.lean (oddGap_succ223, oddGap_cocycle223,
      stability_iff_bounded_deficit223, certificate_iff_zero_slack223,
      certificate_forces_linear_deficit223, DeficitUpTo223,
      bounded_deficit_offset_invariant223);
    InterfaceEquivalence210.lean:63-93 (not_certificate12_210,
      interface_iff_result2_210); TowerWindow222.lean:155-305;
    ColumnCertificate198.lean:224-275 (UniformColumns198).
  Methodology calibration from the papers already read in 220-223
  (no new import, no news): Feng arXiv:2612.21913 ("an expected loss
  of at least a at places of total weight rho forces rho a <= lambda
  h_F(T)"; the price-gap / excess-expected-log-loss tangent),
  ATG Theorem 8.1 / 6.1, Zenodo 25135691's carry process,
  Eto arXiv:2612.39031's "division by the number of copies".
  The rate c(Q) below is the corpus analogue of "total weight rho",
  and lam >= c(Q) is the corpus analogue of the forced height bound.

  KERNEL RESULTS (0 sorry, no new axiom, no analytic input imported)
    224.A  oddPrimeCount224 / compositeColCount224 / SparseRate224,
           count_split224, sparse_rate_eq_composite224.
    224.B  primeB_three_odd_multiple_false224 (via crt_composite123),
           compositeColCount_mono_step224,
           compositeColCount_step_six224,
           compositeColCount_unbounded224,
           sparse_rate_step224, sparse_rate_unbounded224:
           c(6T+3) >= T, so c is UNBOUNDED.
    224.C  row_le_oddPrimeCount224: EVERY row <= s(Q).
    224.D  certificate_from_sparsity224 / certificate_side_sparsity224:
           CertificateSide209 primePred182 Q K (SparseRate224 Q),
           for EVERY Q, K. Unconditional.
    224.E  no_stability_below_sparse_rate224: lam < c(Q) refutes
           DensityStability209 ... lam cap for EVERY cap, EVERY K.
    224.F  deficit_unbounded_below_sparse_rate224: (c-lam)*N <=
           DeficitUpTo223 ... N for EVERY N; 223's tail property is
           DECIDED (unbounded) on the real predicate in this range.
    224.G  atg11_chain_inconsistent_below_sparse_rate224: (1.1) +
           the constructive bridge + lam < c <= c(Q) is INCONSISTENT,
           so 209.I's chain cannot be instantiated below the sparsity
           rate; 210.C's interface can only fire ABOVE it.
    224.H  no_uniform_loss_density224: for every lam, cap there is a
           Q (namely 6*(lam+1)+3) with NO stability at ANY offset.
           The (1.1) loss density cannot be a universal constant.
    224.I  SparseCertificates224 (native_decided), Statement224.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.DeficitProfile223
import GoldbachATG.ATG11Bridge209
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.CoreAttack112
import GoldbachATG.ColumnCertificate198
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.TowerWindow222

namespace GoldbachATG.SparseColumnCertificate224

open GoldbachATG.DeficitProfile223
open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.CoreAttack112

/- ===== 224.1 224.A: THE THREE COLUMN COUNTS ===== -/

/-- Number of ODD q <= Q that are prime (the admissible prime columns
    of the left coefficient). Recursive, exactly like oddCount204. -/
def oddPrimeCount224 : Nat → Nat
  | 0 => 0
  | q + 1 => oddPrimeCount224 q +
      (if (q + 1) % 2 = 1 ∧ CoreAttack112.primeB (q + 1) = true then 1 else 0)

/-- Number of ODD q <= Q that are NOT prime (the dead left columns).
    This is the carrier of the unconditional shortfall rate. -/
def compositeColCount224 : Nat → Nat
  | 0 => 0
  | q + 1 => compositeColCount224 q +
      (if (q + 1) % 2 = 1 ∧ CoreAttack112.primeB (q + 1) = false then 1 else 0)

/-- The sparsity rate: the number of admissible odd columns that can
    NEVER carry a hit, whatever the offset and whatever the partner. -/
def SparseRate224 (Q : Nat) : Nat := oddCount204 Q - oddPrimeCount224 Q

/-- **224.A, part 1.** Prime columns are a subset of odd columns. -/
theorem oddPrimeCount_le_oddCount224 : ∀ Q, oddPrimeCount224 Q ≤ oddCount204 Q := by
  intro Q
  induction Q with
  | zero => simp [oddCount204, oddPrimeCount224]
  | succ q ih =>
      simp only [oddCount204, oddPrimeCount224]
      by_cases ho : (q + 1) % 2 = 1
      · by_cases hp : CoreAttack112.primeB (q + 1) = true
        · simp [ho, hp]
          omega
        · simp [ho, hp]
          omega
      · simp [ho]
        omega

/-- **224.A, part 2 (EXACT SPLIT).** Every odd column is either prime
    or not, and primeB is a Bool so the two cases are exhaustive.
    No excluded-middle principle is imported: `cases` on the Bool. -/
theorem count_split224 : ∀ Q,
    oddCount204 Q = oddPrimeCount224 Q + compositeColCount224 Q := by
  intro Q
  induction Q with
  | zero => simp [oddCount204, oddPrimeCount224, compositeColCount224]
  | succ q ih =>
      simp only [oddCount204, oddPrimeCount224, compositeColCount224]
      by_cases ho : (q + 1) % 2 = 1
      · by_cases hp : CoreAttack112.primeB (q + 1) = true
        · simp [ho, hp, ih] <;> omega
        · have hf : CoreAttack112.primeB (q + 1) = false := by
            cases h : CoreAttack112.primeB (q + 1) <;> simp_all
          simp [ho, hp, hf, ih] <;> omega
      · simp [ho, ih] <;> omega

/-- **224.A (HEADLINE COUNT IDENTITY).** The sparsity rate IS the
    number of dead odd columns. Everything below is about this count. -/
theorem sparse_rate_eq_composite224 (Q : Nat) :
    SparseRate224 Q = compositeColCount224 Q := by
  unfold SparseRate224
  have h := count_split224 Q
  omega

/- ===== 224.2 224.B: THE SPARSITY RATE IS UNBOUNDED ===== -/

/-- Monotone step of the dead-column counter. -/
theorem compositeColCount_mono_step224 (q : Nat) :
    compositeColCount224 q ≤ compositeColCount224 (q + 1) := by
  by_cases h : (q + 1) % 2 = 1 ∧ CoreAttack112.primeB (q + 1) = false
  · change compositeColCount224 q ≤ compositeColCount224 q +
      (if (q + 1) % 2 = 1 ∧ CoreAttack112.primeB (q + 1) = false then 1 else 0)
    rw [if_pos h]
    omega
  · change compositeColCount224 q ≤ compositeColCount224 q +
      (if (q + 1) % 2 = 1 ∧ CoreAttack112.primeB (q + 1) = false then 1 else 0)
    rw [if_neg h]
    omega

/-- **224.B, part 1.** 6j+3 = 3*(2j+1) is composite for j >= 1.
    Proved by the corpus's OWN constructive composite witness
    `crt_composite123 3 1 (j+1)`, NOT by a new primality axiom and
    NOT by a sieve. -/
theorem primeB_three_odd_multiple_false224 (j : Nat) (hj : 1 ≤ j) :
    CoreAttack112.primeB (6 * j + 3) = false := by
  have h := crt_composite123 3 1 (j + 1) (by omega) (by omega) (by omega)
  have heq : 3 * (2 * 1 * (j + 1)) - 3 = 6 * j + 3 := by
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_add] <;> omega
  rw [heq] at h
  exact h

/-- **224.B, part 2.** One more dead odd column every six integers:
    from 6j+3 to 6j+9 the new odd numbers are 6j+5, 6j+7, 6j+9,
    and 6j+9 = 6(j+1)+3 is a composite odd multiple of 3. -/
theorem compositeColCount_step_six224 (j : Nat) :
    compositeColCount224 (6 * j + 9) ≥ compositeColCount224 (6 * j + 3) + 1 := by
  have hcomp : CoreAttack112.primeB (6 * j + 9) = false := by
    have h := primeB_three_odd_multiple_false224 (j + 1) (by omega)
    have heq : 6 * (j + 1) + 3 = 6 * j + 9 := by omega
    rwa [heq] at h
  have hstep : compositeColCount224 (6 * j + 9) =
      compositeColCount224 (6 * j + 8) + 1 := by
    have he1 : 6 * j + 9 = (6 * j + 8) + 1 := by omega
    rw [he1]
    change compositeColCount224 (6 * j + 8) +
        (if ((6 * j + 8) + 1) % 2 = 1 ∧
            CoreAttack112.primeB ((6 * j + 8) + 1) = false then 1 else 0) =
      compositeColCount224 (6 * j + 8) + 1
    have hodd : ((6 * j + 8) + 1) % 2 = 1 := by omega
    have hp : CoreAttack112.primeB ((6 * j + 8) + 1) = false := by
      have he2 : (6 * j + 8) + 1 = 6 * j + 9 := by omega
      rw [he2]
      exact hcomp
    rw [if_pos ⟨hodd, hp⟩]
  have h1 := compositeColCount_mono_step224 (6 * j + 3)
  have h2 := compositeColCount_mono_step224 (6 * j + 4)
  have h3 := compositeColCount_mono_step224 (6 * j + 5)
  have h4 := compositeColCount_mono_step224 (6 * j + 6)
  have h5 := compositeColCount_mono_step224 (6 * j + 7)
  have he4 : (6 * j + 3) + 1 = 6 * j + 4 := by omega
  have he5 : (6 * j + 4) + 1 = 6 * j + 5 := by omega
  have he6 : (6 * j + 5) + 1 = 6 * j + 6 := by omega
  have he7 : (6 * j + 6) + 1 = 6 * j + 7 := by omega
  have he8 : (6 * j + 7) + 1 = 6 * j + 8 := by omega
  rw [he4] at h1
  rw [he5] at h2
  rw [he6] at h3
  rw [he7] at h4
  rw [he8] at h5
  omega

/-- **224.B, part 3.** The dead-column count at 6T+3 is at least T. -/
theorem compositeColCount_unbounded224 : ∀ T, T ≤ compositeColCount224 (6 * T + 3) := by
  intro T
  induction T with
  | zero => omega
  | succ T ih =>
      have h := compositeColCount_step_six224 T
      have heq : 6 * (T + 1) + 3 = 6 * T + 9 := by omega
      rw [heq]
      omega

/-- **224.B (HEADLINE).** c(6T+3) >= T, so the sparsity rate is
    UNBOUNDED. Explicit witness Q = 6T+3, no infinitude of primes,
    no analytic input, no choice. -/
theorem sparse_rate_unbounded224 : ∀ T, T ≤ SparseRate224 (6 * T + 3) := by
  intro T
  rw [sparse_rate_eq_composite224 (6 * T + 3)]
  exact compositeColCount_unbounded224 T

theorem sparse_rate_step224 (T : Nat) :
    SparseRate224 (6 * (T + 1) + 3) ≥ SparseRate224 (6 * T + 3) + 1 := by
  rw [sparse_rate_eq_composite224 (6 * (T + 1) + 3),
    sparse_rate_eq_composite224 (6 * T + 3)]
  have h := compositeColCount_step_six224 T
  have heq : 6 * (T + 1) + 3 = 6 * T + 9 := by omega
  rw [heq]
  exact h

/- ===== 224.3 224.C: EVERY ROW IS BOUNDED BY THE PRIME COLUMNS ===== -/

/-- **★ 224.C (THE COLUMN FACT).** atom197 requires
    primePred182 q = true for the LEFT coefficient q <= Q, so a row
    can have at most one hit per odd prime column, whatever the
    offset k and whatever the partner. This is a property of the
    COLUMNS, not of the rows; 222's tower zero rows are the transposed
    phenomenon. -/
theorem row_le_oddPrimeCount224 (k : Nat) :
    ∀ Q, row197 primePred182 k Q ≤ oddPrimeCount224 Q := by
  intro Q
  induction Q with
  | zero => simp [row197, oddPrimeCount224]
  | succ Q ih =>
      simp only [row197, oddPrimeCount224]
      have ha := atom_le_one204 primePred182 k (Q + 1)
      by_cases hodd : (Q + 1) % 2 = 1
      · by_cases hp : CoreAttack112.primeB (Q + 1) = true
        · simp [hodd, hp]
          omega
        · have ha0 : atom197 primePred182 k (Q + 1) = 0 := by
            unfold atom197
            simp [hodd, hp, primePred182]
          simp [hodd, hp, ha0]
          omega
      · have ha0 : atom197 primePred182 k (Q + 1) = 0 := by
          unfold atom197
          simp [hodd]
        simp [hodd, ha0]
        omega

/- ===== 224.4 ★ 224.D: THE UNCONDITIONAL CERTIFICATE ===== -/

/-- **★ 224.D (HEADLINE).** The sparse odd columns force an
    UNCONDITIONAL positive-density certificate at rate c(Q), for
    EVERY offset K and EVERY block length n. Proof: each increment
    of oddGap204 is W - row >= W - s(Q) = c(Q). No (1.1), no
    analytic input, no compactness. -/
theorem certificate_from_sparsity224 (Q K : Nat) :
    ∀ n, SparseRate224 Q * n ≤ oddGap204 primePred182 Q K n := by
  intro n
  induction n with
  | zero => simp [oddGap204]
  | succ n ih =>
      rw [oddGap_succ223]
      have hr := row_le_oddPrimeCount224 (K + n) Q
      have hs := oddPrimeCount_le_oddCount224 Q
      unfold SparseRate224 at *
      rw [Nat.mul_succ]
      have hsr : oddCount204 Q - oddPrimeCount224 Q +
          oddPrimeCount224 Q = oddCount204 Q := by omega
      have hrr : oddCount204 Q - row197 primePred182 (K + n) Q +
          row197 primePred182 (K + n) Q = oddCount204 Q := by omega
      omega

theorem certificate_side_sparsity224 (Q K : Nat) :
    CertificateSide209 primePred182 Q K (SparseRate224 Q) := by
  unfold CertificateSide209
  exact certificate_from_sparsity224 Q K

/-- Rate monotonicity: a rate-c certificate implies one at every
    smaller rate. Needed for 224.G. -/
theorem certificate_monotone_rate224 (Q K c : Nat)
    (hc : c ≤ SparseRate224 Q) :
    CertificateSide209 primePred182 Q K c := by
  unfold CertificateSide209
  intro n
  have h := certificate_from_sparsity224 Q K n
  have hmul := Nat.mul_le_mul_right n hc
  omega

/- ===== 224.5 ★ 224.E/224.F: STABILITY REFUTED, DEFICIT DECIDED ===== -/

/-- **★ 224.E.** lam < c(Q) refutes the (1.1)-type stability at
    EVERY cap and EVERY offset, by 209's `atg_contradiction209`
    applied to the NOW PROVED certificate. This is unconditional;
    222.F needed the tower offset and cap = 1. -/
theorem no_stability_below_sparse_rate224 (Q K lam cap : Nat)
    (hlc : lam < SparseRate224 Q) :
    ¬ DensityStability209 primePred182 Q K lam cap := by
  intro hstab
  exact atg_contradiction209 primePred182 Q K lam cap (SparseRate224 Q)
    hlc hstab (certificate_side_sparsity224 Q K)

/-- **★ 224.F.** 223's tail property is DECIDED (unbounded) for the
    WHOLE range lam < c(Q): the deficit profile grows at least
    linearly with slope c-lam, at every N. This upgrades 223.J's
    "no finite prefix decides boundedness" into a positive decision
    on the real predicate in a large, kernel-certified region. -/
theorem deficit_unbounded_below_sparse_rate224 (Q K lam N : Nat)
    (hlc : lam < SparseRate224 Q) :
    (SparseRate224 Q - lam) * N ≤ DeficitUpTo223 primePred182 Q K lam N := by
  exact certificate_forces_linear_deficit223 primePred182 Q K lam
    (SparseRate224 Q) N hlc (certificate_side_sparsity224 Q K)

/- ===== 224.6 ★ 224.G/224.H: THE ATG CHAIN AND THE LOSS DENSITY ===== -/

/-- **★ 224.G.** Borrowing (1.1) with lam < c <= c(Q), together with
    the CONSTRUCTIVE bridge 209.A, is INCONSISTENT on the real
    predicate. So 209.I's chain cannot be instantiated at any rate
    below the sparsity rate, and by 210.C the interface premise can
    only fire ABOVE it (at a rate where the certificate is false).
    Nothing here proves Result2: this is an exact consistency
    theorem about the borrowed hypothesis, not a target claim. -/
theorem atg11_chain_inconsistent_below_sparse_rate224
    (Phi : Nat → Nat) (Q K w lam cap c : Nat)
    (hlc : lam < c) (hcle : c ≤ SparseRate224 Q)
    (h11 : ATG11_209 Phi w lam cap)
    (hb : Bridge209 Phi primePred182 Q K w) : False := by
  have hds : DensityStability209 primePred182 Q K lam cap :=
    density_stability_of_atg11_209 Phi primePred182 Q K w lam cap h11 hb
  have hcert : CertificateSide209 primePred182 Q K c :=
    certificate_monotone_rate224 Q K c hcle
  exact atg_contradiction209 primePred182 Q K lam cap c hlc hds hcert

/-- **★ 224.H (THE LOSS DENSITY MUST GROW WITH THE WINDOW).** For
    every lam, cap there is an explicit Q = 6*(lam+1)+3 at which NO
    offset K admits stability (lam,cap). Hence the (1.1) loss density
    cannot be a universal constant: by 224.E any viable lam satisfies
    lam >= c(Q), and c(Q) is unbounded by 224.B. -/
theorem no_uniform_loss_density224 (lam cap : Nat) :
    ∃ Q, ∀ K, ¬ DensityStability209 primePred182 Q K lam cap := by
  let Q := 6 * (lam + 1) + 3
  have hc : lam < SparseRate224 Q := by
    have h := sparse_rate_unbounded224 (lam + 1)
    dsimp [Q]
    omega
  refine ⟨Q, ?_⟩
  intro K
  exact no_stability_below_sparse_rate224 Q K lam cap hc

/- ===== 224.7 KERNEL CERTIFICATES (dr239) ===== -/

/-- All values computed by dr239 BEFORE these statements, then
    native-decided here. No search in Lean. -/
def SparseCertificates224 : Prop :=
  SparseRate224 3 = 1 ∧ SparseRate224 9 = 2 ∧
  SparseRate224 15 = 3 ∧ SparseRate224 21 = 4 ∧
  SparseRate224 31 = 6 ∧ SparseRate224 63 = 15 ∧
  oddCount204 31 = 16 ∧ oddPrimeCount224 31 = 10 ∧
  compositeColCount224 31 = 6 ∧
  oddGap204 primePred182 31 0 24 = 285 ∧
  DeficitUpTo223 primePred182 31 0 5 24 = 165 ∧
  DeficitUpTo223 primePred182 31 0 0 24 = 285 ∧
  row197 primePred182 270269 31 = 3 ∧
  6 * 24 ≤ oddGap204 primePred182 31 0 24 ∧
  ¬ (12 * 24 ≤ oddGap204 primePred182 31 0 24)

theorem sparse_certificates224 : SparseCertificates224 := by
  unfold SparseCertificates224
  native_decide

/- ===== 224.8 STATEMENT AGGREGATE ===== -/

def Statement224 : Prop :=
  (∀ Q, SparseRate224 Q = compositeColCount224 Q) ∧
  (∀ T, T ≤ SparseRate224 (6 * T + 3)) ∧
  (∀ T, SparseRate224 (6 * (T + 1) + 3) ≥
    SparseRate224 (6 * T + 3) + 1) ∧
  (∀ k Q, row197 primePred182 k Q ≤ oddPrimeCount224 Q) ∧
  (∀ Q K, CertificateSide209 primePred182 Q K (SparseRate224 Q)) ∧
  (∀ Q K lam cap, lam < SparseRate224 Q →
    ¬ DensityStability209 primePred182 Q K lam cap) ∧
  (∀ Q K lam N, lam < SparseRate224 Q →
    (SparseRate224 Q - lam) * N ≤
      DeficitUpTo223 primePred182 Q K lam N) ∧
  (∀ Phi Q K w lam cap c, lam < c → c ≤ SparseRate224 Q →
    ATG11_209 Phi w lam cap →
    Bridge209 Phi primePred182 Q K w → False) ∧
  (∀ lam cap, ∃ Q, ∀ K,
    ¬ DensityStability209 primePred182 Q K lam cap) ∧
  SparseCertificates224

theorem statement224 : Statement224 := by
  exact ⟨sparse_rate_eq_composite224, sparse_rate_unbounded224,
    sparse_rate_step224, row_le_oddPrimeCount224,
    certificate_side_sparsity224, no_stability_below_sparse_rate224,
    deficit_unbounded_below_sparse_rate224,
    atg11_chain_inconsistent_below_sparse_rate224,
    no_uniform_loss_density224, sparse_certificates224⟩

end GoldbachATG.SparseColumnCertificate224
