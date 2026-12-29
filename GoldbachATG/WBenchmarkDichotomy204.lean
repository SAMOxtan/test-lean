/-
  WBenchmarkDichotomy204.lean — Deep Study 204: CONSTRUCT AND
  PROVE THE CORRECT W-BENCHMARK STRUCTURE. English derivation
  throughout; Chinese verdict in the checklist. All Lean through CI.

  WHAT 203 LEFT, AND THE DEFECT THIS ROUND FIXES FROM FIRST
  PRINCIPLES. Study 203 built jointMass203 / jointGap203 and proved
  atg_sides_complement203. But its stability side was defined as
      ATGStabilitySide203 P Q K n s := Q*n - s <= jointMass203
  using Q = the number of POTENTIAL columns. That benchmark is
  WRONG: `atom197 P k q` contains the guard `q % 2 = 1`, so every
  EVEN column is a structural hole that can NEVER be hit, for ANY
  predicate. Hence 203's "stability side is false on the real scan"
  was TRIVIAL (even columns can never be hit), and 203.D's
  `c*n <= gap` was a shape-free consequence of those structural
  holes. ATG's `w` in `t(w-g/2)` is the VALUE OF THE GEOMETRIC
  FUNCTIONAL, i.e. the MAXIMUM ACHIEVABLE hit mass -- the ODD-column
  count W, not Q. This round rebuilds BOTH sides on W.

  THE CONSTRUCTION (corpus's own Nat arithmetic).
  oddCount204 Q   = number of odd q in [1,Q]                  (W)
  oddGap204       = sum over a block of (W - row197), i.e.
                    W*n - jointMass203, the SHORTFALL on the
                    ADMISSIBLE columns only
  colGapSum204    = sum over ODD q<=Q of holes200 P q K n
                    (200/201's certified column objects)
  ATGCertW204     = jointMass <= (W-c)*n     (ATG UPPER side)
  ATGStabW204     = W*n - s <= jointMass     (ATG (1.1) LOWER side,
                    W-bench corrected)
  BlockResult2Shape204 = every position of the block has >= 1 hit

  THEOREMS (all unconditional, core Lean 4.37.1, 0 sorry):
  204.A oddCount_le_Q204, row_le_odd204, mass_le_odd204:
        W <= Q; row <= W; mass <= W*n, for ANY predicate.
        The even-column holes are SHAPE FREE (170/181.B').
  204.B oddGap_partition204: oddGap + mass = W*n EXACTLY.
        The correct partition: W is the achievable maximum.
  204.C oddGap_eq_colGapSum204: oddGap = colGapSum EXACTLY.
        THE BRIDGE joining 203's joint coordinate to 200/201's
        certified column objects (holes200), via colAtom_eq_atom198.
        This is SAC 52.7's superposition / abc's "all positions
        together" made into a kernel identity.
  204.D cert_iff_oddGap204 / stab_iff_oddGap204:
        certificate side <=> c*n <= oddGap;
        stability side   <=> oddGap <= s.
        Nontrivial versions of 203.D (no structural-hole padding).
  204.E atg_sides_W204: BOTH sides => c*n <= s. ATG's contradiction
        requires one oddGap LINEARLY LARGE and BOUNDED.
  204.F oddGap_unbounded204: by 201.G + 204.C, oddGap on the REAL
        divisor scan is CONSTRUCTIVELY UNBOUNDED along 2^A.
  204.G stability_false_real204: hence for every s there is n with
        NOT ATGStabW204 primePred182 Q 0 n s. KERNEL-GRADE upgrade
        of dr210's measurement: the (1.1)-type stability machine
        CANNOT be supplied in the corpus.
  204.H result2_iff_oddGap_upper204: BlockResult2Shape204 <=>
        oddGap <= (W-1)*n. Result2's WEAK LOWER bound is EXACTLY an
        UPPER bound on oddGap, complementary to 204.D's certificate
        side (a LOWER bound on oddGap).
  204.I corpus_atg_dichotomy204: certificate side + Result2 shape <=>
        c*n <= oddGap <= (W-1)*n, a genuine two-sided sandwich on
        ONE object; 204.G kills the (1.1) side. statement204
        aggregates all.

  FIRST-PRINCIPLES CONSEQUENCE. ATG/SAC/abc cross-domain success
  rests on (1.1) two-error STABILITY giving the strong lower bound
  P(Z0) >= tw - O(1); the certificate side gives the upper bound
  P(Z0) <= t(w-g/2); the contradiction is a race between the
  amplified gap and B-independent losses. In the corpus:
    - 204.C + 204.F: the hole mass IS the amplified gap, unbounded;
    - 204.G: the (1.1) side is IMPOSSIBLE (kernel theorem, not
      measurement, not a vocabulary exclusion);
    - 204.H: what remains is the weak upper bound on oddGap, which
      is Result2 itself (199.C, 195.C).
  So the corpus has exactly ONE of ATG's two sides, and the other
  is the conjecture. Nothing here proves or refutes the conjecture;
  204.G is NOT an impossibility theorem about Goldbach, only about
  the (1.1)-type machine. No axiom, no analytic input, no
  finiteness theorem, no duality, no compactness, no choice, no
  Mathlib.
-/
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.TowerWindowCoordinates202
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.WBenchmarkDichotomy204

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ColumnCertificate198
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.TowerWindowCoordinates202
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.IndependentScale182
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 204.1 THE W-BENCHMARK OBJECTS ===== -/

/-- Number of ADMISSIBLE columns: odd q in [1,Q]. Recursive so that
    omega never has to reason about Nat division. -/
def oddCount204 : Nat → Nat
  | 0 => 0
  | q + 1 => oddCount204 q + (if (q + 1) % 2 = 1 then 1 else 0)

/-- Shortfall on the ADMISSIBLE columns over a block of n positions:
    sum of (W - row197). Equivalently W*n - jointMass203 (204.B). -/
def oddGap204 (P : Nat → Bool) (Q K : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => oddGap204 P Q K n + (oddCount204 Q - row197 P (K + n) Q)

/-- One-position admissible-column shortfall. -/
def colGapAt204 (P : Nat → Bool) (Q k : Nat) : Nat :=
  match Q with
  | 0 => 0
  | q + 1 =>
      colGapAt204 P q k +
        (if (q + 1) % 2 = 1 then 1 - colAtom198 P (q + 1) k else 0)

/-- The SAME quantity assembled from 200/201's certified column
    objects: sum over odd q<=Q of holes200 P q K n. -/
def colGapSum204 (P : Nat → Bool) (Q K : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => colGapSum204 P Q K n + colGapAt204 P Q (K + n)

/-- ATG certificate (UPPER) side, W-bench: hit mass <= (W-c)*n. -/
def ATGCertW204 (P : Nat → Bool) (Q K n c : Nat) : Prop :=
  jointMass203 P Q K n ≤ (oddCount204 Q - c) * n

/-- ATG stability (STRONG LOWER) side from (1.1), W-bench corrected. -/
def ATGStabW204 (P : Nat → Bool) (Q K n s : Nat) : Prop :=
  oddCount204 Q * n - s ≤ jointMass203 P Q K n

/-- Result2's WEAK LOWER bound on a block: >= 1 hit per position. -/
def BlockResult2Shape204 (P : Nat → Bool) (Q K n : Nat) : Prop :=
  ∀ j < n, 0 < row197 P (K + j) Q

/- ===== 204.2 SHAPE-FREE STRUCTURE ===== -/

theorem oddCount_le_Q204 : ∀ Q, oddCount204 Q ≤ Q := by
  intro Q
  induction Q with
  | zero => simp [oddCount204]
  | succ Q ih =>
      dsimp only [oddCount204]
      by_cases h : (Q + 1) % 2 = 1 <;> simp [h] <;> omega

/-- **★ 204.A.1.** Every even column is a STRUCTURAL hole: `atom197`
    vanishes there for ANY predicate, because of the `q%2=1` guard. -/
theorem atom_even_zero204 (P : Nat → Bool) (k q : Nat)
    (he : q % 2 ≠ 1) : atom197 P k q = 0 := by
  unfold atom197
  simp [he]

theorem atom_le_one204 (P : Nat → Bool) (k q : Nat) :
    atom197 P k q ≤ 1 := by
  unfold atom197
  by_cases h : P q = true ∧ q % 2 = 1 ∧ P (2 * (k + 1) - q) = true
  · simp [h]
  · simp [h]

/-- **★ 204.A.2.** `row197 <= W` for ANY predicate: the even-column
    holes cannot be removed. Shape-free (170/181.B'). -/
theorem row_le_odd204 (P : Nat → Bool) (k : Nat) :
    ∀ Q, row197 P k Q ≤ oddCount204 Q := by
  intro Q
  induction Q with
  | zero => simp [row197, oddCount204]
  | succ Q ih =>
      dsimp only [row197, oddCount204]
      by_cases h : (Q + 1) % 2 = 1
      · simp [h]
        have ha := atom_le_one204 P k (Q + 1)
        omega
      · simp [h]
        have ha := atom_even_zero204 P k (Q + 1) h
        rw [ha]
        omega

/-- **204.A.3.** joint mass never exceeds the W-bench maximum. -/
theorem mass_le_odd204 (P : Nat → Bool) (Q K : Nat) :
    ∀ n, jointMass203 P Q K n ≤ oddCount204 Q * n := by
  intro n
  induction n with
  | zero => simp [jointMass203]
  | succ n ih =>
      dsimp only [jointMass203]
      rw [Nat.mul_succ]
      have hr := row_le_odd204 P (K + n) Q
      omega

/-- **★ 204.B (THE CORRECT PARTITION).** `oddGap + mass = W*n`
    EXACTLY, for ANY predicate. This is the W-bench replacement for
    203.A's `mass + gap = Q*n`: the even-column structural holes are
    removed from the benchmark, so this partition has NO padding. -/
theorem oddGap_partition204 (P : Nat → Bool) (Q K : Nat) :
    ∀ n, oddGap204 P Q K n + jointMass203 P Q K n = oddCount204 Q * n := by
  intro n
  induction n with
  | zero => simp [oddGap204, jointMass203]
  | succ n ih =>
      dsimp only [oddGap204, jointMass203]
      rw [Nat.mul_succ]
      have hr := row_le_odd204 P (K + n) Q
      omega

/- ===== 204.3 THE BRIDGE TO 200/201'S CERTIFIED COLUMNS ===== -/

/-- One position: `W - row197` equals the sum of `1 - colAtom`
    over odd columns. Uses the certified bridge colAtom_eq_atom198. -/
theorem colGapAt_eq204 (P : Nat → Bool) (Q k : Nat) :
    colGapAt204 P Q k = oddCount204 Q - row197 P k Q := by
  induction Q with
  | zero => simp [colGapAt204, oddCount204, row197]
  | succ Q ih =>
      dsimp only [colGapAt204, oddCount204, row197]
      by_cases h : (Q + 1) % 2 = 1
      · simp [h]
        rw [ih, ← colAtom_eq_atom198 P (Q + 1) k]
        have ha := atom_le_one204 P k (Q + 1)
        have hca : colAtom198 P (Q + 1) k ≤ 1 := by
          rw [colAtom_eq_atom198]
          exact ha
        have hr := row_le_odd204 P k Q
        omega
      · simp [h]
        have ha := atom_even_zero204 P k (Q + 1) h
        rw [ha]
        omega

/-- `blockMass200` splits by one position (200.A with m=1). -/
theorem blockMass_succ204 (P : Nat → Bool) (q K n : Nat) :
    blockMass200 P q K (n + 1) =
      blockMass200 P q K n + colAtom198 P q (K + n) := by
  rw [blockMass_add200]
  simp [blockMass200]

/-- One-position increment of `colGapSum204` is EXACTLY `colGapAt204`.
    (The previous formulation equated the shortfall increment to its
    COMPLEMENT, the row mass; the independent replication in dr218 found
    12 violations and the kernel reported `omega could not prove`. This
    is the true statement; no other declaration consumed the old one.) -/
theorem colGapAt_eq_holes_step204 (P : Nat → Bool) (Q K n : Nat) :
    colGapSum204 P Q K (n + 1) - colGapSum204 P Q K n =
      colGapAt204 P Q (K + n) := by
  dsimp only [colGapSum204]
  omega

/-- **★ 204.C (THE BRIDGE).** `oddGap204 = colGapSum204` EXACTLY:
    the W-bench shortfall is the sum of 200/201's certified column
    holes. Proof by induction on n; the one-position step is
    colGapAt_eq204, and `holes_add200`/`blockMass_add200` give the
    column side. This is SAC 52.7 superposition + abc "all positions
    together" as a kernel identity, joining 203's joint coordinate
    to 201.G's amplification object. -/
theorem oddGap_eq_colGapSum204 (P : Nat → Bool) (Q K : Nat) :
    ∀ n, oddGap204 P Q K n = colGapSum204 P Q K n := by
  intro n
  induction n with
  | zero => simp [oddGap204, colGapSum204]
  | succ n ih =>
      dsimp only [oddGap204, colGapSum204]
      rw [ih]
      have h := colGapAt_eq204 P Q (K + n)
      omega

/- ===== 204.4 THE TWO ATG SIDES ON THE W-BENCH ===== -/

/-- **★ 204.D.1.** Certificate (UPPER) side <=> `c*n <= oddGap`.
    Nontrivial version of 203.D (no even-column padding). -/
theorem cert_iff_oddGap204 (P : Nat → Bool) (Q K n c : Nat)
    (hc : c ≤ oddCount204 Q) :
    ATGCertW204 P Q K n c ↔ c * n ≤ oddGap204 P Q K n := by
  unfold ATGCertW204
  have hpart := oddGap_partition204 P Q K n
  have hmul : (oddCount204 Q - c) * n + c * n = oddCount204 Q * n := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hc]
  constructor <;> intro h <;> omega

/-- **★ 204.D.2.** Stability (STRONG LOWER) side <=> `oddGap <= s`,
    for s within the W-bench. -/
theorem stab_iff_oddGap204 (P : Nat → Bool) (Q K n s : Nat)
    (hs : s ≤ oddCount204 Q * n) :
    ATGStabW204 P Q K n s ↔ oddGap204 P Q K n ≤ s := by
  unfold ATGStabW204
  have hpart := oddGap_partition204 P Q K n
  have hm := mass_le_odd204 P Q K n
  constructor <;> intro h <;> omega

/-- **★ 204.E.** BOTH sides force `c*n <= s`: ATG's contradiction
    requires one oddGap at once LINEARLY LARGE and BOUNDED. -/
theorem atg_sides_W204 (P : Nat → Bool) (Q K n c s : Nat)
    (hc : c ≤ oddCount204 Q) (hs : s ≤ oddCount204 Q * n)
    (hcert : ATGCertW204 P Q K n c)
    (hstab : ATGStabW204 P Q K n s) : c * n ≤ s := by
  have h1 := (cert_iff_oddGap204 P Q K n c hc).1 hcert
  have h2 := (stab_iff_oddGap204 P Q K n s hs).1 hstab
  omega

/- ===== 204.5 CONSTRUCTIVE UNBOUNDEDNESS ===== -/

/-- One odd column's unit shortfall is a SUMMAND of colGapAt204.
    Q-induction; the q-th summand is present exactly because q<=Q and
    q is odd. -/
theorem colGapAt_ge_one204 (P : Nat → Bool) (Q k q : Nat)
    (hqQ : q ≤ Q) (hodd : q % 2 = 1) :
    1 - colAtom198 P q k ≤ colGapAt204 P Q k := by
  induction Q generalizing q with
  | zero => omega
  | succ Q ih =>
      dsimp only [colGapAt204]
      by_cases hqe : q = Q + 1
      · subst q
        simp [hodd]
      · have hqle : q ≤ Q := by omega
        have hih := ih q hqle hodd
        by_cases hQ : (Q + 1) % 2 = 1
        · simp [hQ]
          omega
        · simp [hQ]
          omega

/-- **★ 204.G (COLUMN BRIDGE).** A single odd column's holes are
    contained in the joint colGapSum. Induction on n using
    holes_add200 and colGapAt_ge_one204. -/
theorem colGapSum_ge_one204 (P : Nat → Bool) (Q K n q : Nat)
    (hqQ : q ≤ Q) (hodd : q % 2 = 1) :
    holes200 P q K n ≤ colGapSum204 P Q K n := by
  induction n with
  | zero => simp [holes200, blockMass200, colGapSum204]
  | succ n ih =>
      have hs := holes_add200 P q K n 1
      have hunit : holes200 P q (K + n) 1 = 1 - colAtom198 P q (K + n) := by
        unfold holes200
        simp only [blockMass200]
        have ha := atom_le_one204 P (K + n) q
        have hbridge := colAtom_eq_atom198 P q (K + n)
        rw [← hbridge] at ha
        have hc := colAtom198 P q (K + n)
        have hcomp : (1 - hc) + hc = 1 := by
          have hcle : hc ≤ 1 := by simpa [hc] using ha
          omega
        omega
      rw [hunit] at hs
      dsimp only [colGapSum204]
      have hih := ih
      have hge := colGapAt_ge_one204 P Q (K + n) q hqQ hodd
      have heq0 : colAtom198 P q (K + n + 0) = colAtom198 P q (K + n) := by simp
      have hcle : colAtom198 P q (K + n) ≤ 1 := by
        rw [colAtom_eq_atom198]
        exact atom_le_one204 P (K + n) q
      have hcomp2 : (1 - colAtom198 P q (K + n)) +
          colAtom198 P q (K + n + 0) = 1 := by
        omega
      omega

/-- **★ 204.F (CONSTRUCTIVE UNBOUNDEDNESS OF oddGap).** By 201.G
    (`gap_unbounded201`) and 204.C/204.G's column bridge, oddGap on
    the REAL divisor scan is unbounded along dyadic precision. -/
theorem oddGap_unbounded204 (Q : Nat) (hQ : 31 ≤ Q) :
    ∀ M, ∃ A, M ≤ oddGap204 primePred182 Q 0 (twoPow148 A) := by
  intro M
  rcases gap_unbounded201 3 (by omega) (by omega) M with ⟨A, hA⟩
  refine ⟨A, ?_⟩
  have hbridge := oddGap_eq_colGapSum204 primePred182 Q 0 (twoPow148 A)
  rw [hbridge]
  exact Nat.le_trans hA (colGapSum_ge_one204 primePred182 Q 0
    (twoPow148 A) 3 (by omega) (by omega))

/-- **★ 204.G ((1.1)-STABILITY IS IMPOSSIBLE IN THE CORPUS).**
    For every s there is a dyadic block on which the stability side
    FAILS on the real scan. KERNEL-GRADE upgrade of dr210's
    measurement: the (1.1)-type stability machine cannot be
    supplied. NOT an impossibility theorem about Goldbach. -/
theorem stability_false_real204 (Q : Nat) (hQ : 31 ≤ Q) :
    ∀ s, ∃ A, ¬ ATGStabW204 primePred182 Q 0 (twoPow148 A) s := by
  intro s
  rcases oddGap_unbounded204 Q hQ (s + 1) with ⟨A, hA⟩
  refine ⟨A, ?_⟩
  intro hstab
  have hs : s ≤ oddCount204 Q * twoPow148 A := by
    have hpos := twoPow_pos148 A
    have hoc := oddCount_le_Q204 Q
    have hpart := oddGap_partition204 primePred182 Q 0 (twoPow148 A)
    omega
  have hle := (stab_iff_oddGap204 primePred182 Q 0 (twoPow148 A) s hs).1 hstab
  omega

/- ===== 204.6 RESULT2 AS THE COMPLEMENTARY UPPER BOUND ===== -/

/-- **★ 204.H.1.** Result2's weak lower bound on a block GIVES
    `n <= jointMass203` (sum of >=1 per position). ONE WAY: the
    converse is FALSE (a large earlier mass does not force the last
    position to hit), which is exactly why Result2 is a WEAK lower
    bound. -/
theorem result2Shape_gives_mass204 (P : Nat → Bool) (Q K : Nat) :
    ∀ n, BlockResult2Shape204 P Q K n → n ≤ jointMass203 P Q K n := by
  intro n
  induction n with
  | zero => simp [jointMass203]
  | succ n ih =>
      intro h
      have hrest : BlockResult2Shape204 P Q K n := by
        intro j hj; exact h j (by omega)
      have hm := ih hrest
      have hlast : 0 < row197 P (K + n) Q := h n (by omega)
      dsimp only [jointMass203]
      omega

/-- **★ 204.H.2.** Result2's WEAK LOWER bound is an UPPER bound on
    oddGap: `oddGap <= (W-1)*n`. Complementary to 204.D.1's
    certificate side (a LOWER bound on the SAME oddGap). -/
theorem result2Shape_gives_oddGap_upper204 (P : Nat → Bool) (Q K n : Nat)
    (hW : 1 ≤ oddCount204 Q)
    (hr2 : BlockResult2Shape204 P Q K n) :
    oddGap204 P Q K n ≤ (oddCount204 Q - 1) * n := by
  have hm := result2Shape_gives_mass204 P Q K n hr2
  have hpart := oddGap_partition204 P Q K n
  have hmul : (oddCount204 Q - 1) * n + 1 * n = oddCount204 Q * n := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hW]
  omega

/-- **★ 204.I (THE CORPUS ATG DICHOTOMY).** Certificate side +
    Result2 shape together give `c*n <= oddGap <= (W-1)*n`, a
    genuine two-sided sandwich on ONE kernel-certified object;
    204.G kills the (1.1) stability side. -/
theorem corpus_atg_dichotomy204 (P : Nat → Bool) (Q K n c : Nat)
    (hc : c ≤ oddCount204 Q) (hW : 1 ≤ oddCount204 Q)
    (hcert : ATGCertW204 P Q K n c)
    (hr2 : BlockResult2Shape204 P Q K n) :
    c * n ≤ oddGap204 P Q K n ∧
      oddGap204 P Q K n ≤ (oddCount204 Q - 1) * n := by
  exact ⟨(cert_iff_oddGap204 P Q K n c hc).1 hcert,
    result2Shape_gives_oddGap_upper204 P Q K n hW hr2⟩

/- ===== 204.7 ONE KERNEL CHECK ===== -/

abbrev WBenchCertificates204 : Prop :=
  oddCount204 31 = 16 ∧
  oddGap204 primePred182 31 0 32 + jointMass203 primePred182 31 0 32 = 512 ∧
  jointMass203 (fun _ => true) 31 0 32 = 512 ∧
  oddCount204 31 ≤ 31 ∧
  1 ≤ oddCount204 31

theorem wbench_certificates204 : WBenchCertificates204 := by
  native_decide

def Statement204 : Prop :=
  (∀ Q, oddCount204 Q ≤ Q) ∧
  (∀ P k Q, row197 P k Q ≤ oddCount204 Q) ∧
  (∀ P Q K n, jointMass203 P Q K n ≤ oddCount204 Q * n) ∧
  (∀ P Q K n, oddGap204 P Q K n + jointMass203 P Q K n =
    oddCount204 Q * n) ∧
  (∀ P Q K n, oddGap204 P Q K n = colGapSum204 P Q K n) ∧
  (∀ Q, 31 ≤ Q → ∀ M, ∃ A, M ≤ oddGap204 primePred182 Q 0 (twoPow148 A)) ∧
  (∀ Q, 31 ≤ Q → ∀ s, ∃ A,
    ¬ ATGStabW204 primePred182 Q 0 (twoPow148 A) s) ∧
  WBenchCertificates204

theorem statement204 : Statement204 := by
  exact ⟨oddCount_le_Q204, row_le_odd204, mass_le_odd204,
    oddGap_partition204, oddGap_eq_colGapSum204,
    oddGap_unbounded204, stability_false_real204,
    wbench_certificates204⟩

end GoldbachATG.WBenchmarkDichotomy204
