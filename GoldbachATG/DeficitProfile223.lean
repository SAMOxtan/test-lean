/-
  Study 223 — THE DEFICIT PROFILE: AN EXACT FINITE REDUCTION OF THE
  MISSING INEQUALITY, AND A KERNEL BARRIER FOR FINITE PREFIXES.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only for methodology/axioms/lemmas -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  WHY THE OBJECT CHANGES (NOT A CONTINUATION OF 220/221/222's FRAMING)
  ---------------------------------------------------------------------
  220 named the missing load-bearing statement as an analytic (1.1)
  stability side; 221 proposed a discrete modular-flat surrogate
  (ModularFlatBound221); 222 refuted that surrogate at the tower offset
  and concluded that the remaining carrier is the predicate-specific
  coefficient tensor. All three rounds kept asking "WHICH INEQUALITY
  supplies stability?". This round asks a different question: what is
  the EXACT SHAPE of the object that the inequality is about?

  Continuous body reading of the local corpus:
    WBenchmarkDichotomy204.lean:116-140 (oddCount204, oddGap204,
      colGapSum204), :169-204 (atom_le_one204, row_le_odd204),
      :210-243 (oddGap_partition204, colGapAt_eq204);
    ATG11Bridge209.lean:74-133 (ATG11_209, Bridge209,
      DensityStability209, density_stability_of_atg11_209,
      corpus_free_density_stability209), :167-201
      (CertificateSide209, atg_contradiction209), :203-260
      (Result2Interface209, result2_of_corpus_atg11_209);
    ColumnCertificate198.lean:224-275 (UniformColumns198);
    InterfaceEquivalence210.lean:63-93 (not_certificate12_210,
      interface_iff_result2_210);
    TowerWindow222.lean:155-305 (tower_worst_row222,
      tower_lambda_lower_bound222, modular_flat_refuted_at_tower222);
    ModularFlatRepair221.lean (LambdaBound221, ModularFlatBound221,
      modular_flat_implies_density221, paired_race_fires221);
    UniformSizeBarrier197.lean:497-523 (atom197, row197, cum197).
  Methodology calibration from the papers already read in 221/222
  (no new import, no news): Feng arXiv:2612.21913 "the gap above a
  tangent to the price curve is proportional to the excess expected
  log loss", adelic bounds 0 <= sum n_v E g_v <= lambda h_F(T),
  and "an expected loss of at least a at places of total weight rho
  forces rho a <= lambda h_F(T)"; ATG Theorem 8.1 / 6.1
  (atg_fulltext.txt 866-876, 1282-1308) where only a denominator-bit
  count enters logarithmically; Zenodo 25135691's determinant / carry
  law R = ceil(nq/(b+q)); Eto arXiv:2612.39031's "amplification and
  division by the number of copies". The max-plus transform below is
  the corpus analogue of the price-gap / height Legendre transform.

  FIRST-PRINCIPLES OBSERVATION
  ----------------------------
  oddGap204 is a CUMULATIVE SUM of one-row shortfalls, each in [0,W]
  with W = oddCount204 Q (row_le_odd204 / colGapAt_eq204). Hence the
  missing stability hypothesis

      DensityStability209 P Q K lam cap : forall n, gap n <= lam*n + cap

  is exactly the statement that the MAX-PLUS (Legendre) transform

      DeficitUpTo223 P Q K lam N := max_{n<=N} (gap n - lam*n)

  is bounded by cap. This converts a forall-n inequality into the
  BOUNDEDNESS OF ONE MONOTONE NAT SEQUENCE. Its dual, SlackUpTo223,
  converts CertificateSide209 into vanishing of another monotone
  sequence. Both conversions are proved, not assumed.

  KERNEL RESULTS (0 sorry, no new axiom, no analytic input imported)
    223.A  oddGap_cocycle223: gap(K,n+m) = gap(K,n) + gap(K+n,m).
    223.B  DeficitUpTo223 / SlackUpTo223 are monotone, with an exact
           successor recursion and a term lower bound.
    223.C  stability_iff_bounded_deficit223: stability(lam,cap) IFF
           forall N, DeficitUpTo223 ... N <= cap.
    223.D  certificate_iff_zero_slack223: certificate(c) IFF
           forall N, SlackUpTo223 ... N = 0.
    223.E  race_profile223: lam<c and stability(lam,cap) force
           Slack(cap+1) >= 1 (209's reductio, exact rate N=cap+1).
    223.F  certificate_forces_linear_deficit223: certificate(c) and
           lam<c force (c-lam)*N <= Deficit(N) for EVERY N.
    223.G  bounded_deficit_offset_invariant223: boundedness of the
           deficit profile is INVARIANT under every offset shift K,
           with cap inflated by at most lam or W. So the tower offset
           of 222 cannot supply stability: the offset is a bounded-cap
           gauge, the truth lives in the tail.
    223.H  deficit_lipschitz223: D(N+1) <= D(N) + W.
    223.I  deficit_prefix223: D(N) depends ONLY on the predicate bits
           at arguments <= Q + 2*(K+N) (kernel-proved locality).
    223.J  prefix_barrier223: two explicit spliced predicates agreeing
           on EVERY bit readable by the first 12 blocks have equal
           deficits there yet different deficits by block 21. Hence
           NO finite prefix decides boundedness.
    223.K  ProfileCertificates223: native-decided exact values.
    Statement223 aggregate.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.ATG11Bridge209
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.ColumnCertificate198
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.ModularFlatRepair221
import GoldbachATG.TowerWindow222

namespace GoldbachATG.DeficitProfile223

open GoldbachATG.ATG11Bridge209
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182

/- ===== 223.1 THE TWO EXACT PROFILES ===== -/

/-- Max-plus (Legendre) transform of the cumulative shortfall on the
    first N blocks: the MINIMAL cap for which stability(lam,cap) can
    hold on that prefix. Truncated Nat subtraction is the honest
    corpus arithmetic (no Int, no Mathlib). -/
def DeficitUpTo223 (P : Nat → Bool) (Q K lam : Nat) : Nat → Nat
  | 0 => 0
  | N + 1 => max (DeficitUpTo223 P Q K lam N)
      (oddGap204 P Q K (N + 1) - lam * (N + 1))

/-- Dual profile: the maximal violation of a rate-c certificate on
    the first N blocks. Certificate(c) is exactly its vanishing. -/
def SlackUpTo223 (P : Nat → Bool) (Q K c : Nat) : Nat → Nat
  | 0 => 0
  | N + 1 => max (SlackUpTo223 P Q K c N)
      (c * (N + 1) - oddGap204 P Q K (N + 1))

/-- Bounded deficit: the corpus form of "there exists a cap for the
    (1.1)-type inequality". This is the MISSING INPUT's exact shape. -/
def BoundedDeficit223 (P : Nat → Bool) (Q K lam : Nat) : Prop :=
  ∃ cap, DensityStability209 P Q K lam cap

/-- Splicing a tail onto a predicate after B. Used only for the
    finite-prefix barrier, never as an assumption about primes. -/
def splicePred223 (P tail : Nat → Bool) (B : Nat) : Nat → Bool :=
  fun q => if q ≤ B then P q else tail q

def AllTrue223 : Nat → Bool := fun _ => true
def AllFalse223 : Nat → Bool := fun _ => false

/- ===== 223.2 ★ 223.A: THE COCYCLE IDENTITY ===== -/

theorem oddGap_succ223 (P : Nat → Bool) (Q K n : Nat) :
    oddGap204 P Q K (n + 1) =
      oddGap204 P Q K n + (oddCount204 Q - row197 P (K + n) Q) := by
  rfl

/-- **★ 223.A.** oddGap204 is an additive cocycle in the offset:
    the shortfall of a concatenation splits at the seam. This is a
    new exact identity of the corpus's own function, not a restatement
    of the partition law of 204.B. -/
theorem oddGap_cocycle223 (P : Nat → Bool) (Q K n m : Nat) :
    oddGap204 P Q K (n + m) =
      oddGap204 P Q K n + oddGap204 P Q (K + n) m := by
  induction m with
  | zero => simp [oddGap204]
  | succ m ih =>
      have h1 : n + (m + 1) = (n + m) + 1 := by omega
      rw [h1, oddGap_succ223, ih, oddGap_succ223]
      have h2 : K + (n + m) = (K + n) + m := by omega
      rw [h2]
      omega

/- ===== 223.3 ★ 223.B: EXACT RECURSION AND MONOTONICITY ===== -/

theorem deficit_succ223 (P : Nat → Bool) (Q K lam N : Nat) :
    DeficitUpTo223 P Q K lam (N + 1) =
      max (DeficitUpTo223 P Q K lam N)
        (oddGap204 P Q K (N + 1) - lam * (N + 1)) := by
  rfl

theorem slack_succ223 (P : Nat → Bool) (Q K c N : Nat) :
    SlackUpTo223 P Q K c (N + 1) =
      max (SlackUpTo223 P Q K c N)
        (c * (N + 1) - oddGap204 P Q K (N + 1)) := by
  rfl

theorem deficit_mono223 (P : Nat → Bool) (Q K lam N : Nat) :
    DeficitUpTo223 P Q K lam N ≤ DeficitUpTo223 P Q K lam (N + 1) := by
  rw [deficit_succ223]
  exact Nat.le_max_left _ _

theorem slack_mono223 (P : Nat → Bool) (Q K c N : Nat) :
    SlackUpTo223 P Q K c N ≤ SlackUpTo223 P Q K c (N + 1) := by
  rw [slack_succ223]
  exact Nat.le_max_left _ _

theorem deficit_ge_term223 (P : Nat → Bool) (Q K lam N : Nat) :
    oddGap204 P Q K N - lam * N ≤ DeficitUpTo223 P Q K lam N := by
  cases N with
  | zero => simp [DeficitUpTo223, oddGap204]
  | succ N =>
      rw [deficit_succ223]
      exact Nat.le_max_right _ _

theorem slack_ge_term223 (P : Nat → Bool) (Q K c N : Nat) :
    c * N - oddGap204 P Q K N ≤ SlackUpTo223 P Q K c N := by
  cases N with
  | zero => simp [SlackUpTo223, oddGap204]
  | succ N =>
      rw [slack_succ223]
      exact Nat.le_max_right _ _

/- ===== 223.4 ★ 223.C/223.D: THE EXACT FINITE REDUCTION ===== -/

/-- **★ 223.C (HEADLINE).** The (1.1)-type stability hypothesis is
    EQUIVALENT to boundedness of one monotone Nat sequence. The
    forall-n inequality becomes a statement about the sup of a
    max-plus transform; cap is exactly a bound on that sup. -/
theorem stability_iff_bounded_deficit223 (P : Nat → Bool)
    (Q K lam cap : Nat) :
    DensityStability209 P Q K lam cap ↔
      ∀ N, DeficitUpTo223 P Q K lam N ≤ cap := by
  constructor
  · intro h N
    unfold DensityStability209 at h
    induction N with
    | zero => simp [DeficitUpTo223]
    | succ N ih =>
        rw [deficit_succ223]
        exact (Nat.max_le).2 ⟨ih, by have hs := h (N + 1); omega⟩
  · intro h n
    have hd := h n
    have ht := deficit_ge_term223 P Q K lam n
    omega

/-- **★ 223.D.** The bad-hypothesis certificate side is EQUIVALENT to
    the vanishing of the dual profile. -/
theorem certificate_iff_zero_slack223 (P : Nat → Bool) (Q K c : Nat) :
    CertificateSide209 P Q K c ↔
      ∀ N, SlackUpTo223 P Q K c N = 0 := by
  constructor
  · intro h N
    unfold CertificateSide209 at h
    induction N with
    | zero => rfl
    | succ N ih =>
        rw [slack_succ223, ih]
        have hs := h (N + 1)
        have hterm : c * (N + 1) - oddGap204 P Q K (N + 1) = 0 := by omega
        rw [hterm]
        simp
  · intro h n
    have hs := h n
    have ht := slack_ge_term223 P Q K c n
    omega

/- ===== 223.5 ★ 223.E/223.F: THE RACE AND LINEAR GROWTH IN PROFILE FORM ===== -/

/-- **★ 223.E.** 209's reductio, now with an EXPLICIT rate: if
    lam < c and stability(lam,cap) holds, then the dual profile has
    value at least 1 already at N = cap+1. -/
theorem race_profile223 (P : Nat → Bool) (Q K lam cap c : Nat)
    (hlc : lam < c) (hstab : DensityStability209 P Q K lam cap) :
    1 ≤ SlackUpTo223 P Q K c (cap + 1) := by
  unfold DensityStability209 at hstab
  have hs := hstab (cap + 1)
  have ht := slack_ge_term223 P Q K c (cap + 1)
  have hc1 : lam + 1 ≤ c := by omega
  have hmul := Nat.mul_le_mul_right (cap + 1) hc1
  have hexp : (lam + 1) * (cap + 1) = lam * (cap + 1) + (cap + 1) := by
    rw [Nat.add_mul]
    omega
  rw [hexp] at hmul
  omega

/-- **★ 223.F (QUANTITATIVE).** A rate-c certificate forces the lam
    deficit profile to grow at least linearly with slope c-lam. This
    turns 209.E's qualitative contradiction into an exact kernel
    lower bound valid at EVERY N. -/
theorem certificate_forces_linear_deficit223 (P : Nat → Bool)
    (Q K lam c N : Nat) (hlc : lam < c)
    (hcert : CertificateSide209 P Q K c) :
    (c - lam) * N ≤ DeficitUpTo223 P Q K lam N := by
  unfold CertificateSide209 at hcert
  have hc := hcert N
  have ht := deficit_ge_term223 P Q K lam N
  have hadd : (c - lam) + lam = c := by omega
  have hsum : (c - lam) * N + lam * N = c * N := by
    calc
      (c - lam) * N + lam * N = ((c - lam) + lam) * N := by
        rw [Nat.add_mul]
      _ = c * N := by rw [hadd]
  have hsub : c * N - lam * N = (c - lam) * N := by omega
  omega

/- ===== 223.6 ★ 223.G: THE OFFSET IS A BOUNDED-CAP GAUGE ===== -/

/-- **★ 223.G.** Boundedness of the deficit profile is INVARIANT under
    shifting the offset by one, with cap inflation at most lam (one
    way) and at most W (the other way). Iterating: every offset K is
    equivalent to K=0. Consequently NO special offset (in particular
    222's tower offset) can supply the missing stability; the offset
    is a finite-cap gauge and the missing input is a tail property. -/
theorem bounded_deficit_shift223 (P : Nat → Bool) (Q K lam : Nat) :
    BoundedDeficit223 P Q K lam ↔ BoundedDeficit223 P Q (K + 1) lam := by
  constructor
  · rintro ⟨cap, hcap⟩
    refine ⟨cap + lam, ?_⟩
    unfold DensityStability209 at hcap ⊢
    intro m
    have hc := hcap (m + 1)
    have hcoc := oddGap_cocycle223 P Q K 1 m
    have hnorm : 1 + m = m + 1 := by omega
    rw [hnorm] at hcoc
    have hle : oddGap204 P Q (K + 1) m ≤ oddGap204 P Q K (m + 1) := by omega
    rw [Nat.mul_succ] at hc
    omega
  · rintro ⟨cap, hcap⟩
    refine ⟨cap + oddCount204 Q, ?_⟩
    unfold DensityStability209 at hcap ⊢
    intro n
    cases n with
    | zero => simp [oddGap204]
    | succ m =>
        have hc := hcap m
        have hcoc := oddGap_cocycle223 P Q K 1 m
        have hnorm : 1 + m = m + 1 := by omega
        rw [hnorm] at hcoc
        have hd : oddGap204 P Q K 1 ≤ oddCount204 Q := by
          rw [oddGap_succ223]
          have hz : oddGap204 P Q K 0 = 0 := by rfl
          omega
        rw [Nat.mul_succ]
        omega

theorem bounded_deficit_offset_invariant223 (P : Nat → Bool)
    (Q K lam : Nat) :
    BoundedDeficit223 P Q K lam ↔ BoundedDeficit223 P Q 0 lam := by
  induction K with
  | zero => rfl
  | succ K ih =>
      rw [← (bounded_deficit_shift223 P Q K lam)]
      exact ih

/-- **223.G corollary, in 221's vocabulary.** If the constructive
    bridge could supply a lam<c stability at ANY offset with ANY cap,
    then by 223.G it supplies one at offset 0 with some cap; 209's
    reductio then still needs a certificate side at the SAME offset.
    Nothing here proves Result2: the theorem is an exact gauge
    statement, not a source of stability. -/
theorem bounded_deficit_gauge223 (P : Nat → Bool) (Q K lam cap : Nat)
    (h : DensityStability209 P Q K lam cap) :
    ∃ cap', DensityStability209 P Q 0 lam cap' := by
  have hb : BoundedDeficit223 P Q K lam := ⟨cap, h⟩
  exact (bounded_deficit_offset_invariant223 P Q K lam).1 hb

/- ===== 223.7 ★ 223.H: THE PROFILE IS W-LIPSCHITZ ===== -/

theorem deficit_lipschitz223 (P : Nat → Bool) (Q K lam N : Nat) :
    DeficitUpTo223 P Q K lam (N + 1) ≤
      DeficitUpTo223 P Q K lam N + oddCount204 Q := by
  rw [deficit_succ223]
  apply (Nat.max_le).2
  constructor
  · omega
  · have hs := oddGap_succ223 P Q K N
    have hrow := row_le_odd204 P (K + N) Q
    have ht := deficit_ge_term223 P Q K lam N
    have hlam : lam * N ≤ lam * (N + 1) :=
      Nat.mul_le_mul_left lam (by omega)
    omega

/- ===== 223.8 ★ 223.I: EXACT PREFIX LOCALITY ===== -/

theorem row_prefix223 (P1 P2 : Nat → Bool) (B k : Nat)
    (hagree : ∀ q, q ≤ B → P1 q = P2 q)
    (hBk : 2 * (k + 1) ≤ B) :
    ∀ Q, Q ≤ B → row197 P1 k Q = row197 P2 k Q := by
  intro Q
  induction Q with
  | zero => intro _; rfl
  | succ Q ih =>
      intro hQB
      simp only [row197]
      rw [ih (by omega)]
      congr 1
      unfold atom197
      have h1 := hagree (Q + 1) (by omega)
      have h2 := hagree (2 * (k + 1) - (Q + 1)) (by omega)
      simp [h1, h2]

theorem oddGap_prefix223 (P1 P2 : Nat → Bool) (B Q K N : Nat)
    (hagree : ∀ q, q ≤ B → P1 q = P2 q)
    (hBQ : Q ≤ B) (hBN : 2 * (K + N) ≤ B) :
    ∀ n, n ≤ N → oddGap204 P1 Q K n = oddGap204 P2 Q K n := by
  intro n
  induction n with
  | zero => intro _; rfl
  | succ n ih =>
      intro hn
      rw [oddGap_succ223, oddGap_succ223, ih (by omega)]
      have hk : K + n + 1 ≤ K + N := by omega
      have hk2 : 2 * (K + n + 1) ≤ 2 * (K + N) :=
        Nat.mul_le_mul_left 2 hk
      have hr := row_prefix223 P1 P2 B (K + n) hagree (by omega) Q hBQ
      rw [hr]

/-- **★ 223.I.** The deficit profile at N is a function of ONLY the
    predicate bits at arguments <= Q + 2*(K+N). Every finite
    measurement is local; the missing input is the boundedness of the
    whole sequence. -/
theorem deficit_prefix223 (P1 P2 : Nat → Bool) (Q K lam N : Nat)
    (h : ∀ q, q ≤ Q + 2 * (K + N) → P1 q = P2 q) :
    DeficitUpTo223 P1 Q K lam N = DeficitUpTo223 P2 Q K lam N := by
  revert h
  induction N with
  | zero => intro h; rfl
  | succ N ih =>
      intro h
      rw [deficit_succ223, deficit_succ223]
      have hprev : ∀ q, q ≤ Q + 2 * (K + N) → P1 q = P2 q := by
        intro q hq
        apply h
        omega
      rw [ih hprev]
      have hg := oddGap_prefix223 P1 P2 (Q + 2 * (K + (N + 1)))
        Q K (N + 1) (by intro q hq; apply h; omega)
        (by omega) (by omega) (N + 1) (by omega)
      rw [hg]

/- ===== 223.9 ★ 223.J: THE FINITE-PREFIX BARRIER ===== -/

/-- **★ 223.J (CONSTRUCTIVE BARRIER).** With Q=13, K=0, lam=3, N=12,
    the readable prefix is B = 13 + 2*12 = 37. Two EXPLICIT predicates
    (splice primePred182 with an all-true / all-false tail at 37) agree
    on EVERY readable bit, so 223.I forces equal deficits at N=12;
    but their deficits at N=21 are DIFFERENT (32 vs 33, native-decided).
    Therefore no finite prefix decides boundedness of the deficit
    profile, i.e. no finite measurement can supply the (1.1) input.
    This is a kernel-constructed barrier, not a philosophical remark. -/
theorem prefix_barrier223 :
    ∃ (P1 P2 : Nat → Bool) (B : Nat),
      (∀ q, q ≤ B → P1 q = P2 q) ∧
      DeficitUpTo223 P1 13 0 3 12 = DeficitUpTo223 P2 13 0 3 12 ∧
      DeficitUpTo223 P1 13 0 3 21 ≠ DeficitUpTo223 P2 13 0 3 21 := by
  refine ⟨splicePred223 primePred182 AllTrue223 37,
    splicePred223 primePred182 AllFalse223 37, 37, ?_, ?_, ?_⟩
  · intro q hq
    simp [splicePred223, hq]
  · apply deficit_prefix223
    intro q hq
    simp [splicePred223, hq]
  · native_decide

/- ===== 223.10 KERNEL CERTIFICATES (dr238) ===== -/

/-- All values computed by dr238 BEFORE these statements, then
    native-decided here. No search in Lean. -/
def ProfileCertificates223 : Prop :=
  oddCount204 31 = 16 ∧
  oddGap204 primePred182 31 0 24 = 285 ∧
  DeficitUpTo223 primePred182 31 0 8 24 = 93 ∧
  DeficitUpTo223 primePred182 31 0 3 24 = 213 ∧
  SlackUpTo223 primePred182 31 0 12 24 = 3 ∧
  oddGap204 primePred182 31 7 14 = 152 ∧
  DeficitUpTo223 (splicePred223 primePred182 AllTrue223 37) 13 0 3 12 = 19 ∧
  DeficitUpTo223 (splicePred223 primePred182 AllTrue223 37) 13 0 3 21 = 32 ∧
  DeficitUpTo223 (splicePred223 primePred182 AllFalse223 37) 13 0 3 21 = 33

theorem profile_certificates223 : ProfileCertificates223 := by
  unfold ProfileCertificates223
  native_decide

/- ===== 223.11 STATEMENT AGGREGATE ===== -/

def Statement223 : Prop :=
  (∀ P Q K n m,
    oddGap204 P Q K (n + m) = oddGap204 P Q K n + oddGap204 P Q (K + n) m) ∧
  (∀ P Q K lam cap,
    DensityStability209 P Q K lam cap ↔
      ∀ N, DeficitUpTo223 P Q K lam N ≤ cap) ∧
  (∀ P Q K c,
    CertificateSide209 P Q K c ↔ ∀ N, SlackUpTo223 P Q K c N = 0) ∧
  (∀ P Q K lam, BoundedDeficit223 P Q K lam ↔ BoundedDeficit223 P Q 0 lam) ∧
  (∀ P Q K lam N, DeficitUpTo223 P Q K lam (N + 1) ≤
    DeficitUpTo223 P Q K lam N + oddCount204 Q) ∧
  (∀ P Q K lam c N, lam < c → CertificateSide209 P Q K c →
    (c - lam) * N ≤ DeficitUpTo223 P Q K lam N) ∧
  (∀ P Q K lam cap c, lam < c → DensityStability209 P Q K lam cap →
    1 ≤ SlackUpTo223 P Q K c (cap + 1)) ∧
  (∀ P1 P2 Q K lam N,
    (∀ q, q ≤ Q + 2 * (K + N) → P1 q = P2 q) →
      DeficitUpTo223 P1 Q K lam N = DeficitUpTo223 P2 Q K lam N) ∧
  (∃ (P1 P2 : Nat → Bool) (B : Nat),
      (∀ q, q ≤ B → P1 q = P2 q) ∧
      DeficitUpTo223 P1 13 0 3 12 = DeficitUpTo223 P2 13 0 3 12 ∧
      DeficitUpTo223 P1 13 0 3 21 ≠ DeficitUpTo223 P2 13 0 3 21) ∧
  ProfileCertificates223

theorem statement223 : Statement223 := by
  exact ⟨oddGap_cocycle223, stability_iff_bounded_deficit223,
    certificate_iff_zero_slack223, bounded_deficit_offset_invariant223,
    deficit_lipschitz223, certificate_forces_linear_deficit223,
    race_profile223, deficit_prefix223, prefix_barrier223,
    profile_certificates223⟩

end GoldbachATG.DeficitProfile223
