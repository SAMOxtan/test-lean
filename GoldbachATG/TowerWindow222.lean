/-
  Study 222 — THE TOWER WINDOW IS THE COEFFICIENT CARRIER:
  CORRECTED BETA PAIRING, WORST-CASE ROWS, AND THE KERNEL
  REFUTATION OF 221'S OPEN PREMISE.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  for methodology/axioms/lemmas only -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  THIS ROUND REFUSES 221'S FRAMING
  --------------------------------
  221 concluded that the corpus needs a "third load-bearing statement",
  a discrete modular-flat inequality `ModularFlatBound221`, and that
  BETA-STRUCTURE (beta = B/(B+Q)) repairs amplification through
  `BetaBits221 N = 2N+1` paired with `CongruenceBits221 N =
  oddProd123 (2N)`. dr236 measured that this bound holds at 0 of 64
  blocks on the real scan and called it "the sole open premise".

  Two things were assumed there rather than derived:

  (1) SCALE MISMATCH. `oddProd123 (2N)` is the tower modulus at depth
      2N, and 216.B (`tower_gap216`) says the zero window of that
      modulus has width `2*(2N)+1 = 4N+1`, NOT `2N+1`. So
      `BetaBits221 N` is NOT the correction width of its own modulus.
      The correct pairing is `(M+1)*(4N+1) <= oddProd123 (2N)`;
      `corrected_beta_amplification222` proves it constructively with
      the SAME corpus primitives (pow3_ge_succ216, a new kernel lemma
      `fourN_le_pow3_222`, Nat.pow_add, oddProd123_ge_pow3_216).
      221.A's conclusion survives in corrected form; its B was wrong.

  (2) THE OPEN PREMISE IS REFUTED, NOT UNPROVEN. The tower modulus that
      221 wanted to use as "Q (congruence bits)" is EXACTLY the corpus's
      prime-gap engine (216.B). At the offset
          K = oddProd123 n*m - 1,  m >= 2,
      `tower_gap216` kills every `primeB (2*(K+1) - q)` for q <= 2n+1,
      hence EVERY gram atom of the row vanishes on that window:
          row197 primePred182 K Q = 0   for Q <= 2n+1.
      So `oddGap204 primePred182 Q K 1 = oddCount204 Q`: the tower row
      is a WORST-CASE row (maximal shortfall, since the free bound
      `oddGap <= W*n` is 209.B / 204.A.2). Consequently ANY stability
      bound at that offset needs `lam + cap >= W`; with cap = 1,
      `lam >= W-1`. 221.D's `LambdaBound221 W M = W/(M+1) <= W/2`
      therefore FAILS for every M >= 1 at the tower offset
      (`modular_flat_refuted_at_tower222`). 221.E's "conditional chain"
      has NO instance on the real predicate at the paired coordinate.

  KERNEL RESULTS (0 sorry, all corpus-verified primitives)
    222.A tower_atom_zero222 / tower_row_zero222 : the WINDOW zeros.
    222.B tower_worst_row222 : oddGap on one row equals W exactly.
    222.C tower_lambda_lower_bound222 : stability forces lam+cap >= W.
    222.D tower_stability_lam_ge_W222 : with cap=0, lam >= W, so the
      FREE stability 209.B (lam_free = W, cap = 0) is EXACTLY sharp at
      the tower offset and no lam < c <= W stability exists there.
    222.E fourN_le_pow3_222 + corrected_beta_amplification222.
    222.F modular_flat_refuted_at_tower222 : 221's premise is FALSE on
      the real predicate, in the kernel, for every M >= 1.
    222.G corrected_pairing_carries_plateau222 : the corrected window
      is exactly the zero window of its modulus; the pairing carries a
      PLATEAU of the 2D cumulative, not a small beta.
    222.H beta_scale_mismatch222 : 221's B and the true window differ.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.ModularFlatRepair221
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATG11Bridge209
import GoldbachATG.ConstructiveGap216
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.CoreAttack112
import GoldbachATG.IndependentScale182
import GoldbachATG.MinPartnerFrontier189

namespace GoldbachATG.TowerWindow222

open GoldbachATG.ModularFlatRepair221
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATG11Bridge209
open GoldbachATG.ConstructiveGap216
open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.ColumnCertificate198
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.CoreAttack112
open GoldbachATG.IndependentScale182
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.BonferroniCeiling123

/- ===== 222.1 THE CORRECTED PAIRING OBJECTS ===== -/

/-- Width of the ZERO WINDOW at tower depth 2N (216.B's gap at
    N_point = 2*oddProd123 (2N)*m has length 2*(2N)+1 = 4N+1). -/
def TowerWindow222 (N : Nat) : Nat := 4 * N + 1

/-- The congruence modulus at that same depth. -/
def TowerModulus222 (N : Nat) : Nat := oddProd123 (2 * N)

/-- The row (dyadic index) at which the window is realised. -/
def TowerOffset222 (N m : Nat) : Nat := oddProd123 (2 * N) * m - 1

/-- The CORRECTED beta structure: (M+1) * true_window <= modulus. -/
def CorrectedBeta222 (M N : Nat) : Prop :=
  (M + 1) * TowerWindow222 N ≤ TowerModulus222 N

/- ===== 222.2 ★ 222.A: THE WHOLE WINDOW OF ATOMS IS ZERO ===== -/

/-- **★ 222.A.1 (Feng's "a loss that becomes visible only when we
    consider several coefficients together", kernel-certified).** At
    K = oddProd123 n*m - 1 every gram atom with q <= 2n+1 vanishes.
    Mechanism: 216.B's `tower_gap216` kills `primeB (2*(K+1)-q)` on
    that window; `atom197` is an `if` on exactly that triple. -/
theorem tower_atom_zero222 (n m q : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hq : q ≤ 2 * n + 1) :
    atom197 primePred182 (oddProd123 n * m - 1) q = 0 := by
  unfold atom197 primePred182
  by_cases h : CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      CoreAttack112.primeB (2 * (oddProd123 n * m - 1 + 1) - q) = true
  · have hq2 : 2 ≤ q := ((CoreAttack112.primeB_spec q).1 h.1).1
    have hA : oddProd123 n * m - 1 + 1 = oddProd123 n * m := by
      have hp := oddProd123_pos189 n
      have hAm : 1 ≤ oddProd123 n * m := by
        have hmp : 0 < oddProd123 n * m := Nat.mul_pos hp (by omega)
        omega
      omega
    have hterm : 2 * (oddProd123 n * m) - q = 2 * oddProd123 n * m - q := by
      simp [Nat.mul_assoc]
    have hcomp := tower_gap216 n m q hn hm hq2 hq
    have htrue : CoreAttack112.primeB (2 * oddProd123 n * m - q) = true := by
      have hh := h.2.2
      rw [hA] at hh
      rw [hterm] at hh
      exact hh
    rw [hcomp] at htrue
    cases htrue
  · simp [h]

/-- **★ 222.A.2.** Summing 222.A.1 along the row: a whole prefix of
    the atom matrix is zero. Q-induction via `column_superposition198`. -/
theorem tower_row_zero222 (n m Q : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hQ : Q ≤ 2 * n + 1) :
    row197 primePred182 (oddProd123 n * m - 1) Q = 0 := by
  have hgen : ∀ Q, Q ≤ 2 * n + 1 →
      row197 primePred182 (oddProd123 n * m - 1) Q = 0 := by
    intro Q hQ'
    induction Q with
    | zero => simp [row197]
    | succ Q ih =>
        rw [column_superposition198 primePred182 (oddProd123 n * m - 1) Q]
        have hz := tower_atom_zero222 n m (Q + 1) hn hm (by omega)
        have hih := ih (by omega)
        rw [hz, hih]
  exact hgen Q hQ

/- ===== 222.3 ★ 222.B: THE TOWER ROW IS A WORST-CASE ROW ===== -/

/-- **★ 222.B.** At the tower offset the one-row shortfall equals W
    EXACTLY. By 204's `colGapAt_eq204` this is also
    `colGapAt204 primePred182 Q K = oddCount204 Q` when Q <= 2n+1:
    the entire W-bench is dead at one row. -/
theorem tower_worst_row222 (n m Q : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hQ : Q ≤ 2 * n + 1) :
    oddGap204 primePred182 Q (oddProd123 n * m - 1) 1 = oddCount204 Q := by
  have hz := tower_row_zero222 n m Q hn hm hQ
  dsimp [oddGap204]
  rw [hz]
  omega

/-- Non-vacuity of W on the tower window (Q = 2n+1, n >= 2). -/
theorem tower_W_large222 (n : Nat) (hn : 2 ≤ n) :
    3 ≤ oddCount204 (2 * n + 1) := by
  have hm := oddCount_mono209 5 (2 * n + 1) (by omega)
  have h5 : oddCount204 5 = 3 := by native_decide
  omega

/- ===== 222.4 ★ 222.C/222.D: SHARPNESS OF THE FREE LAMBDA ===== -/

/-- **★ 222.C.** ANY stability bound at the tower offset must satisfy
    `lam + cap >= W`. This is the partition identity of 209/204 applied
    at the worst-case row; no analytic input. -/
theorem tower_lambda_lower_bound222 (n m lam cap : Nat)
    (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hstab : DensityStability209 primePred182 (2 * n + 1)
      (oddProd123 n * m - 1) lam cap) :
    oddCount204 (2 * n + 1) ≤ lam + cap := by
  have hgap := tower_worst_row222 n m (2 * n + 1) hn hm (by omega)
  have h1 := hstab 1
  unfold DensityStability209 at h1
  rw [hgap] at h1
  simp at h1
  omega

/-- **★ 222.D (SHARPNESS).** With cap = 0 the free stability 209.B
    (`lam_free = W`) is EXACTLY optimal at the tower offset: every
    stability there has `lam >= W`. Since 209's `hlc : lam < c` and
    `cert_iff_oddGap204` give `c <= W`, NO `lam < c` stability exists
    at that offset with cap = 0. -/
theorem tower_stability_lam_ge_W222 (n m lam : Nat)
    (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hstab : DensityStability209 primePred182 (2 * n + 1)
      (oddProd123 n * m - 1) lam 0) :
    oddCount204 (2 * n + 1) ≤ lam := by
  have h := tower_lambda_lower_bound222 n m lam 0 hn hm hstab
  omega

/-- 209.B's free stability does attain that bound at the same offset. -/
theorem free_lambda_attains222 (n m : Nat) :
    DensityStability209 primePred182 (2 * n + 1)
      (oddProd123 n * m - 1) (oddCount204 (2 * n + 1)) 0 :=
  corpus_free_density_stability209 primePred182 (2 * n + 1)
    (oddProd123 n * m - 1)

/- ===== 222.5 ★ 222.E: THE CORRECTED BETA PAIRING ===== -/

/-- New kernel lemma: 4N+1 <= 3^N for N >= 3. Induction with
    `Nat.pow_succ` and `Nat.mul_le_mul_right`; no Mathlib. -/
theorem fourN_le_pow3_222 : ∀ N, 3 ≤ N → 4 * N + 1 ≤ 3 ^ N := by
  intro N hN
  induction N with
  | zero => omega
  | succ N ih =>
      by_cases hN3 : 3 ≤ N
      · rw [Nat.pow_succ]
        have hih := ih hN3
        have hmul : (4 * N + 1) * 3 ≤ 3 ^ N * 3 :=
          Nat.mul_le_mul_right 3 hih
        omega
      · have hNe : N = 2 := by omega
        subst N
        native_decide

/-- **★ 222.E (CORRECTED 221.A).** For every M there is N >= 3 with
    `(M+1)*(4N+1) <= oddProd123 (2N)`. Take N = M+3; then
    `M+1 <= N+1 <= 3^N` (pow3_ge_succ216), `4N+1 <= 3^N`
    (fourN_le_pow3_222), so the product is at most
    `3^N * 3^N = 3^(2N) <= oddProd123 (2N)`
    (Nat.pow_add + oddProd123_ge_pow3_216). No new axiom, no new
    analytic input, no induction beyond fourN_le_pow3_222. -/
theorem corrected_beta_amplification222 (M : Nat) :
    ∃ N, 3 ≤ N ∧ CorrectedBeta222 M N := by
  let N : Nat := M + 3
  refine ⟨N, by dsimp [N]; omega, ?_⟩
  have hN3 : 3 ≤ N := by dsimp [N]; omega
  have hM3 : M + 1 ≤ 3 ^ N := by
    have h := pow3_ge_succ216 N
    dsimp [N] at h ⊢
    omega
  have h4 : 4 * N + 1 ≤ 3 ^ N := fourN_le_pow3_222 N hN3
  have hmul := Nat.mul_le_mul hM3 h4
  have hpow : 3 ^ N * 3 ^ N = 3 ^ (2 * N) := by
    rw [← Nat.pow_add]
    congr 1
    omega
  rw [hpow] at hmul
  have hodd := oddProd123_ge_pow3_216 (2 * N)
  unfold CorrectedBeta222 TowerWindow222 TowerModulus222
  omega

/-- **★ 222.H (THE SCALE ERROR).** 221's B is the gap length at tower
    depth N, while its Q is the modulus at depth 2N; those are different
    depths. `BetaBits221 N = 2N+1` and `TowerWindow222 N = 4N+1`. -/
theorem beta_scale_mismatch222 (N : Nat) (hN : 1 ≤ N) :
    BetaBits221 N ≠ TowerWindow222 N := by
  unfold BetaBits221 TowerWindow222
  omega

/- ===== 222.6 ★ 222.F: 221'S PREMISE IS REFUTED IN THE KERNEL ===== -/

/-- **★ 222.F (HEADLINE).** 221's `ModularFlatBound221` is FALSE on the
    real predicate at the tower offset, for EVERY M >= 1:
      221.D gives `DensityStability209 ... (W/(M+1)) 1`;
      222.C forces `W <= W/(M+1) + 1`;
      `Nat.div_add_mod` + `Nat.mul_le_mul_right` force `W <= 2`;
      `tower_W_large222` gives `W >= 3`.
    Hence 221.E's conditional reductio has NO instance at the paired
    coordinate: beta-smallness cannot supply `lam < c`. -/
theorem modular_flat_refuted_at_tower222 (n M m : Nat)
    (hn : 2 ≤ n) (hM : 1 ≤ M) (hm : 2 ≤ m) :
    ¬ ModularFlatBound221 primePred182 (2 * n + 1)
      (oddProd123 n * m - 1) M := by
  intro hflat
  have hstab := modular_flat_implies_density221 primePred182 (2 * n + 1)
    (oddProd123 n * m - 1) M hflat
  have hle := tower_lambda_lower_bound222 n m
    (LambdaBound221 (oddCount204 (2 * n + 1)) M) 1 hn hm hstab
  have hW3 := tower_W_large222 n hn
  have hdiv := Nat.div_add_mod (oddCount204 (2 * n + 1)) (M + 1)
  have hd2 : 2 * (oddCount204 (2 * n + 1) / (M + 1)) ≤
      (M + 1) * (oddCount204 (2 * n + 1) / (M + 1)) :=
    Nat.mul_le_mul_right _ (by omega)
  unfold LambdaBound221 at hle
  omega

/- ===== 222.7 ★ 222.G: THE PAIRING CARRIES A PLATEAU ===== -/

/-- **★ 222.G.** The corrected window IS the zero window of its own
    modulus: at `TowerOffset222 N m` the row of `row197` over the whole
    window is zero and the one-row shortfall is W. This is the corpus
    analogue of Zenodo's "carry process on consecutive coordinates"
    (dependent columns of the lower-triangular matrix) and of the
    plateau of the 2D cumulative `cum197`. -/
theorem corrected_pairing_carries_plateau222 (N m : Nat)
    (hN : 2 ≤ N) (hm : 2 ≤ m) :
    row197 primePred182 (TowerOffset222 N m) (TowerWindow222 N) = 0 ∧
    oddGap204 primePred182 (TowerWindow222 N) (TowerOffset222 N m) 1 =
      oddCount204 (TowerWindow222 N) := by
  have hn : 2 ≤ 2 * N := by omega
  have hQ : TowerWindow222 N ≤ 2 * (2 * N) + 1 := by
    unfold TowerWindow222
    omega
  constructor
  · dsimp [TowerOffset222]
    exact tower_row_zero222 (2 * N) m (TowerWindow222 N) hn hm hQ
  · dsimp [TowerOffset222]
    exact tower_worst_row222 (2 * N) m (TowerWindow222 N) hn hm hQ

/-- Infinitely many plateau rows: 222.G holds for EVERY m >= 2 at
    spacing `oddProd123 (2N)`. -/
theorem plateau_family222 (N : Nat) (hN : 2 ≤ N) :
    ∀ m, 2 ≤ m →
      row197 primePred182 (TowerOffset222 N m) (TowerWindow222 N) = 0 := by
  intro m hm
  exact (corrected_pairing_carries_plateau222 N m hN hm).1

/- ===== 222.8 KERNEL CERTIFICATES (dr237) ===== -/

def TowerCertificates222 : Prop :=
  TowerWindow222 3 = 13 ∧ TowerModulus222 3 = 135135 ∧
  oddCount204 13 = 7 ∧
  row197 primePred182 (TowerOffset222 3 2) 13 = 0 ∧
  oddGap204 primePred182 13 (TowerOffset222 3 2) 1 = 7 ∧
  CorrectedBeta222 2 5 ∧ CorrectedBeta222 10 6 ∧
  BetaBits221 3 = 7 ∧ BetaBits221 3 ≠ TowerWindow222 3 ∧
  4 * 3 + 1 ≤ 3 ^ 3 ∧ 3 ≤ oddCount204 13

theorem tower_certificates222 : TowerCertificates222 := by
  unfold TowerCertificates222 CorrectedBeta222 TowerWindow222 TowerModulus222
    TowerOffset222 BetaBits221
  native_decide

/- ===== 222.9 STATEMENT AGGREGATE ===== -/

def Statement222 : Prop :=
  (∀ M, ∃ N, 3 ≤ N ∧ CorrectedBeta222 M N) ∧
  (∀ N, 1 ≤ N → BetaBits221 N ≠ TowerWindow222 N) ∧
  (∀ n m Q, 2 ≤ n → 2 ≤ m → Q ≤ 2 * n + 1 →
     row197 primePred182 (oddProd123 n * m - 1) Q = 0) ∧
  (∀ n m Q, 2 ≤ n → 2 ≤ m → Q ≤ 2 * n + 1 →
     oddGap204 primePred182 Q (oddProd123 n * m - 1) 1 = oddCount204 Q) ∧
  (∀ n m lam cap, 2 ≤ n → 2 ≤ m →
     DensityStability209 primePred182 (2 * n + 1)
       (oddProd123 n * m - 1) lam cap →
     oddCount204 (2 * n + 1) ≤ lam + cap) ∧
  (∀ n M m, 2 ≤ n → 1 ≤ M → 2 ≤ m →
     ¬ ModularFlatBound221 primePred182 (2 * n + 1)
       (oddProd123 n * m - 1) M) ∧
  (∀ N m, 2 ≤ N → 2 ≤ m →
     row197 primePred182 (TowerOffset222 N m) (TowerWindow222 N) = 0 ∧
     oddGap204 primePred182 (TowerWindow222 N) (TowerOffset222 N m) 1 =
       oddCount204 (TowerWindow222 N)) ∧
  TowerCertificates222

theorem statement222 : Statement222 := by
  refine ⟨corrected_beta_amplification222, beta_scale_mismatch222,
    tower_row_zero222, tower_worst_row222,
    (fun n m lam cap hn hm hstab =>
      tower_lambda_lower_bound222 n m lam cap hn hm hstab),
    (fun n M m hn hM hm =>
      modular_flat_refuted_at_tower222 n M m hn hM hm),
    (fun N m hN hm => corrected_pairing_carries_plateau222 N m hN hm),
    tower_certificates222⟩

end GoldbachATG.TowerWindow222
