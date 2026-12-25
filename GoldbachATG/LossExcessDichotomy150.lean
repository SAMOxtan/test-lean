/-
  LossExcessDichotomy150.lean — Deep Study 150.

  NO new layer name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET,
  and NO new LAYER. The two new definitions `hitWindow150` and the
  two Prop abbreviations are bookkeeping sums / names for EXISTING
  corpus quantities, exactly as `certWinD149` and `e148` were.

  REFLECTION ON THE PREVIOUS ROUND (why 150 is NOT another ledger
  identity, and why it does NOT "固化思维").
  Study 149 unified the THIRD branch (115-127 Result2 exception/
  certificate ledger) with the 148 frontier variable and performed
  the FIRST Kreisel unwinding of Result2. Its honest frontier was
  pinned to ONE input: `0 < halfCount131 z k`, a POSITIVE LOWER
  BOUND / existence conclusion. The local ATG bridge analysis is
  explicit: "这些全是上界工具 / 排除过量工具 / 等式工具" — the
  corpus has ONLY upper-bound tools, over-count exclusion tools
  and equality tools. ERH (2.7) closed its machine because the
  prime excess (2.4) supplied Theorem 5.5; the corpus supplies no
  analogous input.

  150 does NOT try to prove that lower bound with those same tools
  (that would be "想当然"). Instead it proves the EXACT TWO-WAY
  TRANSFER of the missing existence input into the corpus's OWN
  UPPER-BOUND language, and the EXACT FINITE <-> UNBOUNDED bridge
  with an explicit rate:

  (1) LOSS-EXCESS DICHOTOMY. From 148's EXACT subtraction-free
      structure identity `T = e148 + loss148` with
      `T = 2^A * legCount144 H(z,k)`:
        `0 < e148 z k A  <->  loss148 z k A < T`.
      An EXISTENCE conclusion (excess positive) is EXACTLY an
      UPPER BOUND on the leave / lower-allowance mass. Combined
      with `e148_zero_iff_window148`, uniform loss saturation is
      equivalent to "no chain hit at any j". This is the corpus's
      own version of ERH's "Two bounds for the same quantity".

  (2) EXACT WINDOW IDENTIFICATION. `hitWindow150` (the 0/1 sum
      of `0 < halfCount131 z (k+j)`) satisfies
        `certWinD149 z k d = hitWindow150 z k d`  (EXACT equality),
        `0 < hitWindow150 z k d <-> exists j < d, 0 < halfCount131 z (k+j)`.
      149 had only the ONE-WAY domination `hitWin <= certWin`; 150
      makes the Result2 certificate window an EXACT bounded
      existential over the frontier variable. Consequently
        `(forall A, 0 < certWin149 z k A) <-> 0 < halfCount131 z k`
      — the apparent infinite-precision uniformity COLLAPSES to
      the single A=0 finite fact. 149.D becomes an exact iff.

  (3) BARRIER THEOREM ABOUT THE CORPUS (NOT about the conjecture).
        `uniformLossDeficit150 z <-> eventualHalfCount150 z`,
      and hence `Result2 -> uniformLossDeficit150 z` via 149.E.
      So the missing upper bound is NECESSARY: proving it for a
      fixed z is AT LEAST as strong as eventual positivity on that
      CRT progression. This is the corpus analogue of ERH's
      Thm 5.5 side, identified as an explicit family of finite,
      kernel-decidable strict inequalities. It is NOT an
      impossibility theorem for the conjecture.

  (4) EXACT FINITE-WINDOW <-> UNBOUNDED-HIT BRIDGE (metastability
      with an explicit rate). 
        `unboundedHit150 z k <-> windowCover150 z k`,
      proved CONSTRUCTIVELY with `k' = k + d` and `A = j + 1`:
      NO compactness, NO ultraproduct, NO König lemma, NO bar
      recursion, NO limit. Tao's "Compactness and Compactification"
      BODY delimits the shape: "This local-to-global principle is
      only valid as stated when the domain X is finite; it is easily
      seen to fail when X is infinite" — here the finite WINDOW
      structure supplies the rate explicitly.

  METHODOLOGY LICENCES (BODY-level full-text reads; NO
  direct-conjecture keyword in ANY query, NO news, NO abstract used
  as evidence; details in dr150/fine_reading.md).
    * Tao "Compactness and Compactification" BODY: "the behaviour
      of finite sets and the behaviour of infinite sets can be
      rather different"; "(All covers have finite subcovers)";
      "This local-to-global principle is only valid as stated when
      the domain X is finite; it is easily seen to fail when X is
      infinite"; "these 'almost finite' objects are known as
      compact spaces"; "the formal definition of compactness uses
      only the fourth version: that every open cover has a finite
      subcover".
    * ERH (2.7) BODY: "e(T ) = J(T +)−H(T )−Blow / n"; "Two bounds
      for the same quantity"; "Given the prime excess (2.4), the
      arithmetic argument gives lim supX→∞e(T )≤ 0 for every
      admissible family (Theorem 5.5)"; "we construct one
      admissible family for which e(T )≥c0A−o(A) with c0 > 0 fixed
      (Theorem 5.6)"; "With A extra digits, we obtain an increase
      of at least c0A per integer ... If RH fails ... forces the
      same increase to tend to zero as A→∞, a contradiction".
    * ATG Lemma 16.2 BODY: "They cannot exist for every fixed B
      and all sufficiently large J depending on B"; Lemma 16.3
      BODY: "There exists an element of K belonging to all the
      balls if sum_v dv rv >= log(r|disc K|^{1/r})"; Theorem 16.7
      BODY: "Fix a positive integer B and put t = ⌈JB⌉"; "This is
      where we use the smaller certificate bound on complex
      points".
    * Kohlenbach "Herbrand's theorem and extractive proof theory"
      §1 BODY: "Since the 1950's Georg Kreisel pushed ... to
      analyze given proofs P e.g. of ineffectively proved ∀∃-
      statements C with the aim to extract new information on C
      that could not be read off from P directly"; "Goal:
      Additional information on C: - effective bounds ...";
      "Proposition 1.1 ... there is no computable bound f"; "Then
      f is not computable since, otherwise, we could use f to
      decide Q(x)".
    * Avigad (BIRS) BODY: "The metastable translation of a
      convergence statement is an instance of Kreisel's
      'no-counterexample interpretation'"; "Given ε > 0 and F, one
      can find such an m by blind search".
    * "A rate of metastability for monotone bounded sequences"
      BODY: "The sum telescopes"; "The main feature is uniformity:
      Φ depends only on ε and g, not on the sequence"; "The
      argument is a finite form of the classical proof, with the
      no-counterexample interpretation of the Cauchy property in
      place of the Cauchy property itself"; "A rate of convergence
      cannot be uniform in this way".
    * ECCC 2021/125 BODY: "we should describe a tractable side that
      characterizes the lower bound techniques and a bootstrapping
      side that characterizes the bootstrapping techniques, and
      then demonstrate how they refute the improvements of each
      other"; "conflicting upper and lower bounds".
    * Farkas alternative BODY: "以下两个系统恰有一个有解";
      "此证书证明的是不可行, 不是近似解"; MIT Lecture 11 BODY:
      "Lemma 1 (Farkas'). Exactly 1 of the following holds".
    * Oliva "Unifying Functional Interpretations" BODY: "the
      Dialectica interpretation must, in loose terms, pick one
      counterexample out of two candidates ... This checking
      relies on the decidability of atomic formulas"; "The trick
      suggested is simply to collect all such counterexamples,
      postponing the actual decision".
    * arXiv 2604.8078 BODY: "one can extract effective and highly
      uniform computational information"; "model-theoretic
      results can only guarantee existence of such uniform bounds
      ... [and] do not offer considerations on complexity or an
      approach to extracting them from proofs".
    * Tricki BODY: "It is of course essential that the problem
      'commutes' or otherwise 'plays well' with the tensor power
      operation".
    * Local ATG bridge analysis BODY: "还缺什么：一个量 e(T_N)，其
      两界矛盾恰好等价于 R(N)>0"; "用 A → ∞ 或 digit 数 →∞ 代替
      圆法的 N → ∞"; "这一步的'一致性'是非平凡的"; "正下界——一个
      存在性结论"; "这些全是上界工具 / 排除过量工具 / 等式工具".

  HONESTY. `0 < halfCount131 z k` is NOT proved unconditionally:
  it is the finite CRT shadow of the open conjecture. All headline
  theorems state their hypotheses explicitly. Result2 and Result1
  remain OPEN. Every piece of Lean in this file is pushed to
  GitHub and compiled by the lean-ci Actions workflow.
-/
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.APFibre136
import GoldbachATG.KAxisStructure140
import GoldbachATG.ExcursionInjection144
import GoldbachATG.RankContraction131
import GoldbachATG.ReflectionDuality130
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.CoverageRadius125
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ExactAccounting119
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Progress

namespace GoldbachATG.LossExcessDichotomy150

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.Progress
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141
open GoldbachATG.PathInjection142
open GoldbachATG.UpMassExchange143
open GoldbachATG.ExcursionInjection144
open GoldbachATG.FlatEdgeSplit145
open GoldbachATG.TelescopeExchange146
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149

/- ===== 150.A GROWTH AND MONOTONICITY (REAL INDUCTIONS) ===== -/

/-- `twoPow148 A >= A`. Real induction from `twoPow_succ148`; this
    is the EXACT unboundedness used by the finite/unbounded bridge,
    proved instead of imported from any compactness principle. -/
theorem twoPow_ge_self150 (A : Nat) : A ≤ twoPow148 A := by
  induction A with
  | zero => simp [twoPow148]
  | succ A ih =>
      rw [twoPow_succ148]
      have hpos := twoPow_pos148 A
      omega

/-- `twoPow148 (A+1) > A`. The STRICT growth needed for the
    explicit rate `A = j + 1` in the bridge. -/
theorem twoPow_gt_self150 (A : Nat) : A < twoPow148 (A + 1) := by
  rw [twoPow_succ148]
  have hge := twoPow_ge_self150 A
  have hpos := twoPow_pos148 A
  omega

/-- `chainCorr137` is monotone in the FIBRE MASS `t`. Real
    induction on the added mass `s`, with an explicit `rfl` step
    for the structurally recursive definition. Needed because
    `e148` uses the FIXED mass `H(z,k)` while
    `halfCount131 z (k+j)` uses the GROWING mass `H(z,k+j)`. -/
theorem chainCorr_mono_add150 (z k n t s : Nat) :
    chainCorr137 z k n t ≤ chainCorr137 z k n (t + s) := by
  induction s with
  | zero => simp
  | succ s ih =>
      have hbr : t + (s + 1) = (t + s) + 1 := by omega
      rw [hbr]
      have hstep : chainCorr137 z k n ((t + s) + 1) =
          chainCorr137 z k n (t + s) +
            (if CoreAttack112.primeB (t + s + 1) = true ∧
                (t + s + 1) % 2 = 1 ∧
                apTailProd137 z (t + s + 1) k n = 1 then 1 else 0) := by
        rfl
      rw [hstep]
      omega

/-- Monotonicity in the `t <= u` form, with an explicit
    `Nat.le.dest` bridge (no choice, no Classical). -/
theorem chainCorr_mono150 (z k n t u : Nat) (h : t ≤ u) :
    chainCorr137 z k n t ≤ chainCorr137 z k n u := by
  rcases Nat.le.dest h with ⟨s, hs⟩
  rw [← hs]
  exact chainCorr_mono_add150 z k n t s

/-- The CRT half-interval mass is monotone along the AP. Explicit
    linear bridge so `omega` never sees a product to reason about. -/
theorem H_mono_add150 (z k j : Nat) :
    oddProd123 z * (k + 1) ≤ oddProd123 z * (k + j + 1) := by
  have h : k + 1 ≤ k + j + 1 := by omega
  exact Nat.mul_le_mul_left (oddProd123 z) h

/-- **THE FIXED-MASS -> GROWING-MASS LIFT.** A positive chain
    correlation at the fixed fibre mass `H(z,k')` forces the
    frontier variable `halfCount131 z (k'+j)` to be positive.
    Real proof from `chainCorr_mono150`, `H_mono_add150` and
    `halfCount_eq_chainCorr148`. This is the exact interface
    between 148's excess machine and 149's Result2 ledger. -/
theorem chainCorr_lift_to_halfCount150 (z k' j : Nat)
    (h : 0 < chainCorr137 z (k' + j) 1 (oddProd123 z * (k' + 1))) :
    0 < halfCount131 z (k' + j) := by
  have hH := H_mono_add150 z k' j
  have hm := chainCorr_mono150 z (k' + j) 1
    (oddProd123 z * (k' + 1)) (oddProd123 z * (k' + j + 1)) hH
  have hcc : 0 < chainCorr137 z (k' + j) 1 (oddProd123 z * (k' + j + 1)) := by
    omega
  rw [halfCount_eq_chainCorr148]
  exact hcc

/- ===== 150.B THE EXACT LOSS-EXCESS DICHOTOMY ===== -/

/-- **HEADLINE 150.B (THE TWO BOUNDS FOR THE SAME QUANTITY).**
    For every `z,k,A`:
      `0 < e148 z k A <-> loss148 z k A < 2^A * legCount144 H(z,k)`.
    From 148's EXACT subtraction-free structure identity; `omega`
    only sees a linear equality in opaque atoms. An EXISTENCE
    conclusion (excess positive) is EXACTLY a STRICT UPPER BOUND
    on the leave / lower-allowance mass. -/
theorem e148_pos_iff_loss_deficit150 (z k A : Nat) :
    0 < e148 z k A ↔
      loss148 z k A < twoPow148 A * legCount144 (oddProd123 z * (k + 1)) := by
  have hs := e148_structure148 z k A
  omega

/-- Uniform loss saturation (`loss148 = T` for every A) is EXACTLY
    "no chain hit at any window position with the fixed fibre
    mass". Real proof from `e148_structure148` and
    `e148_zero_iff_window148`; NO compactness, NO limit. -/
theorem loss_saturation_iff_no_window_hit150 (z k A : Nat) :
    loss148 z k A = twoPow148 A * legCount144 (oddProd123 z * (k + 1)) ↔
      (∀ j, j < twoPow148 A →
        chainCorr137 z (k + j) 1 (oddProd123 z * (k + 1)) = 0) := by
  have hs := e148_structure148 z k A
  have hz := e148_zero_iff_window148 z k A
  constructor
  · intro h
    apply hz.mp
    omega
  · intro h
    have he : e148 z k A = 0 := hz.mpr h
    omega

/-- The A=0 excess IS the chain correlation at the starting index:
    a `rfl`-level computation, not an assumption. -/
theorem e148_at_zero150 (z k : Nat) :
    e148 z k 0 = chainCorr137 z k 1 (oddProd123 z * (k + 1)) := by
  simp [e148, chainMassN147, twoPow148]

/-- The A=0 certificate window IS `certEvenStep119` at the starting
    CRT point: a `rfl`-level computation. -/
theorem certWin_at_zero150 (z k : Nat) :
    certWin149 z k 0 = certEvenStep119 (crtPoint123 z k) := by
  simp [certWin149, certWinD149, twoPow148]

/- ===== 150.C EXACT WINDOW IDENTIFICATION ===== -/

/-- 0/1 hit window along the CRT AP: a sum of the EXISTING
    `0 < halfCount131 z (k+j)` indicators. Structurally recursive
    on `d` ONLY. Bookkeeping, not a new layer. -/
def hitWindow150 (z k : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => hitWindow150 z k d +
      (if 0 < halfCount131 z (k + d) then 1 else 0)

/-- **HEADLINE 150.C (EXACT IDENTIFICATION, completing 149's
    one-way domination).** For `z >= 2`:
      `certWinD149 z k d = hitWindow150 z k d`.
    Real induction on `d`, using
    `crtPoint_certEvenStep_iff_halfCount149` at the single new
    position and an atomic 0/1 boundary-bit split. -/
theorem certWinD_eq_hitWindow150 (z k d : Nat) (hz : 2 ≤ z) :
    certWinD149 z k d = hitWindow150 z k d := by
  induction d with
  | zero => simp [certWinD149, hitWindow150]
  | succ d ih =>
      simp only [certWinD149, hitWindow150]
      have hiff := crtPoint_certEvenStep_iff_halfCount149 z (k + d) hz
      by_cases hp : 0 < halfCount131 z (k + d)
      · have hc := hiff.mpr hp
        simp [hp, hc] <;> omega
      · have hc0 : certEvenStep119 (crtPoint123 z (k + d)) = 0 := by
          by_cases hc : certEvenStep119 (crtPoint123 z (k + d)) = 1
          · exact (False.elim (hp (hiff.mp hc)))
          · have hle : certEvenStep119 (crtPoint123 z (k + d)) ≤ 1 := by
              unfold certEvenStep119
              split <;> omega
            omega
        simp [hp, hc0] <;> omega

/-- **EXACT BOUNDED EXISTENTIAL.** `0 < hitWindow150 z k d` iff
    some `j < d` has `0 < halfCount131 z (k+j)`. Real induction
    with an atomic 0/1 boundary-bit split; NO cardinality library,
    NO Finset, NO `native_decide`. -/
theorem hitWindow_pos_iff150 (z k d : Nat) :
    0 < hitWindow150 z k d ↔
      ∃ j, j < d ∧ 0 < halfCount131 z (k + j) := by
  induction d with
  | zero => simp [hitWindow150]
  | succ d ih =>
      constructor
      · intro h
        by_cases hp : 0 < halfCount131 z (k + d)
        · by_cases hprev : 0 < hitWindow150 z k d
          · rcases ih.mp hprev with ⟨j, hj, hpos⟩
            exact ⟨j, by omega, hpos⟩
          · exact ⟨d, by omega, hp⟩
        · have h0 : (if 0 < halfCount131 z (k + d) then 1 else 0) = 0 := by
            simp [hp]
          simp only [hitWindow150] at h
          rw [h0] at h
          simp at h
          rcases ih.mp h with ⟨j, hj, hpos⟩
          exact ⟨j, by omega, hpos⟩
      · intro h
        rcases h with ⟨j, hj, hpos⟩
        have hI : (if 0 < halfCount131 z (k + d) then 1 else 0) ≤ 1 := by
          split <;> omega
        by_cases hjd : j = d
        · subst j
          have hI1 : (if 0 < halfCount131 z (k + d) then 1 else 0) = 1 := by
            simp [hpos]
          simp only [hitWindow150]
          rw [hI1]
          omega
        · have hj' : j < d := by omega
          have hprev : 0 < hitWindow150 z k d := ih.mpr ⟨j, hj', hpos⟩
          simp only [hitWindow150]
          omega

/-- The precision-`A` certificate window is EXACTLY the hit window
    of length `2^A`, and positivity is an EXACT bounded existential
    over the frontier variable. -/
theorem certWin_pos_iff_exists150 (z k A : Nat) (hz : 2 ≤ z) :
    0 < certWin149 z k A ↔
      ∃ j, j < twoPow148 A ∧ 0 < halfCount131 z (k + j) := by
  have heq := certWinD_eq_hitWindow150 z k (twoPow148 A) hz
  have hp := hitWindow_pos_iff150 z k (twoPow148 A)
  simp [certWin149] at *
  rw [heq]
  exact hp

/-- **HEADLINE 150.C' (THE COLLAPSE OF THE UNIFORMITY).**
    For `z >= 2`:
      `(forall A, 0 < certWin149 z k A) <-> 0 < halfCount131 z k`.
    Forward: take `A = 0`, where `certWin149 z k 0` is literally
    `certEvenStep119 (crtPoint123 z k)`, then apply 149.B.
    Backward: 149.D (`no_uniform_exception149`).
    So the apparent infinite-precision uniformity in the ACTUAL
    Result2 ledger is EXACTLY the single finite fact; 149.D is an
    EXACT iff, not merely an amplification. NO compactness, NO
    König lemma, NO limit: the A=0 window already covers the
    starting point. -/
theorem certWin_all_precisions_iff_halfCount150 (z k : Nat) (hz : 2 ≤ z) :
    (∀ A, 0 < certWin149 z k A) ↔ 0 < halfCount131 z k := by
  constructor
  · intro h
    have h0 := h 0
    have hc : certEvenStep119 (crtPoint123 z k) = 1 := by
      have heq := certWin_at_zero150 z k
      rw [heq] at h0
      have hle : certEvenStep119 (crtPoint123 z k) ≤ 1 := by
        unfold certEvenStep119
        split <;> omega
      omega
    exact (crtPoint_certEvenStep_iff_halfCount149 z k hz).mp hc
  · intro h A
    exact no_uniform_exception149 z k hz h A

/- ===== 150.D THE BARRIER THEOREM ABOUT THE CORPUS ===== -/

/-- The missing upper bound, as an EXPLICIT family of finite,
    kernel-decidable strict inequalities: `exists K` such that for
    all `k >= K` and all precisions `A`, the leave mass has a
    strict deficit against the total. -/
def uniformLossDeficit150 (z : Nat) : Prop :=
  ∃ K, ∀ k, K ≤ k → ∀ A,
    loss148 z k A < twoPow148 A * legCount144 (oddProd123 z * (k + 1))

/-- Eventual positivity of the frontier variable on the z-th CRT
    arithmetic progression. This is EXACTLY the conclusion of
    `result2_eventual_halfCount149`; the name is bookkeeping. -/
def eventualHalfCount150 (z : Nat) : Prop :=
  ∃ K, ∀ k, K ≤ k → 0 < halfCount131 z k

/-- Uniform loss deficit at A=0 forces eventual half-count
    positivity. Real proof from `e148_at_zero150`,
    `e148_pos_iff_loss_deficit150` and
    `halfCount_eq_chainCorr148`. NO choice, NO compactness. -/
theorem eventual_halfCount_of_uniform_loss_deficit150 (z : Nat)
    (h : uniformLossDeficit150 z) : eventualHalfCount150 z := by
  rcases h with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro k hk
  have hd := hK k hk 0
  have hp : 0 < e148 z k 0 := by
    apply (e148_pos_iff_loss_deficit150 z k 0).mpr
    simpa [twoPow148] using hd
  have hcc : 0 < chainCorr137 z k 1 (oddProd123 z * (k + 1)) := by
    rw [e148_at_zero150] at hp
    exact hp
  rw [halfCount_eq_chainCorr148]
  exact hcc

/-- Eventual half-count positivity forces the uniform loss deficit
    at EVERY precision. Real proof from
    `chainCorr_le_chainMassN148` and the exact dichotomy 150.B. -/
theorem uniform_loss_deficit_of_eventual_halfCount150 (z : Nat)
    (h : eventualHalfCount150 z) : uniformLossDeficit150 z := by
  rcases h with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro k hk A
  apply (e148_pos_iff_loss_deficit150 z k A).mp
  have hp : 0 < halfCount131 z k := hK k hk
  have hcc : 0 < chainCorr137 z k 1 (oddProd123 z * (k + 1)) := by
    rw [← halfCount_eq_chainCorr148]
    exact hp
  have hd : 1 ≤ twoPow148 A := by
    have hpos := twoPow_pos148 A
    omega
  have hle := chainCorr_le_chainMassN148 z k
    (oddProd123 z * (k + 1)) (twoPow148 A) hd
  have he : 0 < chainMassN147 z k 1 (oddProd123 z * (k + 1)) (twoPow148 A) := by
    omega
  simpa [e148] using he

/-- **HEADLINE 150.D (THE EXACT BARRIER THEOREM ABOUT THE CORPUS).**
      `uniformLossDeficit150 z <-> eventualHalfCount150 z`.
    The open "positive lower bound / existence conclusion" is
    EXACTLY an upper-bound-side statement in the corpus's OWN
    language — an explicit family of finite, kernel-decidable
    strict inequalities on `loss148`. Hence proving that upper
    bound for a fixed `z` is AT LEAST as strong as eventual
    positivity on the z-th CRT progression. This is a barrier
    theorem about the corpus's ledger, NOT an impossibility
    theorem about the conjecture. -/
theorem dichotomy_iff150 (z : Nat) :
    uniformLossDeficit150 z ↔ eventualHalfCount150 z :=
  ⟨eventual_halfCount_of_uniform_loss_deficit150 z,
   uniform_loss_deficit_of_eventual_halfCount150 z⟩

/-- Result2 implies the uniform loss deficit on EVERY CRT
    progression (`z >= 2`), via 149.E's explicit rate `K = N0 + 1`
    and 150.D. So the missing upper bound is NECESSARY for the
    conjecture; the corpus does not supply it independently. -/
theorem result2_gives_uniform_loss_deficit150 (z : Nat) (hz : 2 ≤ z)
    (hR : Result2) : uniformLossDeficit150 z := by
  apply uniform_loss_deficit_of_eventual_halfCount150
  simpa [eventualHalfCount150] using result2_eventual_halfCount149 z hz hR

/- ===== 150.E THE EXACT FINITE-WINDOW <-> UNBOUNDED-HIT BRIDGE ===== -/

/-- The hit set on the z-th CRT progression is unbounded. -/
def unboundedHit150 (z k : Nat) : Prop :=
  ∀ d, ∃ j, d ≤ j ∧ 0 < halfCount131 z j

/-- Every tail index `k' >= k` admits SOME finite precision window
    with a positive certificate count. This is the "arbitrarily
    large finite domain" / metastable side. -/
def windowCover150 (z k : Nat) : Prop :=
  ∀ k', k ≤ k' → ∃ A, 0 < certWin149 z k' A

/-- **HEADLINE 150.E (EXACT BRIDGE WITH AN EXPLICIT RATE).**
    For `z >= 2`:
      `unboundedHit150 z k <-> windowCover150 z k`.
    Forward rate: `k' = k + d`, then ANY `A` from `windowCover150`
    gives a hit at `k' + j'` with `j' < 2^A`.
    Backward rate: given a hit at `j >= k'`, take `A = j + 1` and
    the window position `j - k'`, using `twoPow_gt_self150` and
    `hitWindow_pos_iff150`.
    CONSTRUCTIVE: NO compactness, NO ultraproduct, NO König lemma,
    NO bar recursion, NO limit, NO choice. Tao's compactness BODY
    delimits the shape ("**This local-to-global principle is only
    valid as stated when the domain X is finite**"); the corpus's
    finite WINDOW structure supplies the rate explicitly. -/
theorem unbounded_hit_iff_window_cover150 (z k : Nat) (hz : 2 ≤ z) :
    unboundedHit150 z k ↔ windowCover150 z k := by
  constructor
  · intro h k' hk'
    have hd := h k'
    rcases hd with ⟨j, hjk', hpos⟩
    have hA : j - k' < twoPow148 (j + 1) := by
      have hg := twoPow_gt_self150 j
      have hsub : j - k' ≤ j := by omega
      omega
    refine ⟨j + 1, ?_⟩
    apply (certWin_pos_iff_exists150 z k' (j + 1) hz).mpr
    refine ⟨j - k', hA, ?_⟩
    have heq : k' + (j - k') = j := by omega
    rw [heq]
    exact hpos
  · intro h d
    rcases h (k + d) (by omega) with ⟨A, hA⟩
    rcases (certWin_pos_iff_exists150 z (k + d) A hz).mp hA with ⟨j, hj, hpos⟩
    refine ⟨k + d + j, ?_, ?_⟩
    · omega
    · have heq : k + d + j = (k + d) + j := by omega
      rw [heq]
      exact hpos

/-- Eventual positivity implies unbounded hits (one-way, honest). -/
theorem eventual_gives_unbounded150 (z k : Nat)
    (h : ∀ j, k ≤ j → 0 < halfCount131 z j) : unboundedHit150 z k := by
  intro d
  refine ⟨k + d, by omega, ?_⟩
  exact h (k + d) (by omega)

/-- Result2 implies the finite-window cover on every CRT
    progression, by composing 149.E, 150.E's `eventual` lemma and
    `unbounded_hit_iff_window_cover150`. -/
theorem result2_gives_window_cover150 (z k : Nat) (hz : 2 ≤ z)
    (hR : Result2) : windowCover150 z k := by
  rcases result2_eventual_halfCount149 z hz hR with ⟨K, hK⟩
  apply (unbounded_hit_iff_window_cover150 z k hz).mp
  exact eventual_gives_unbounded150 z K (by
    intro j hj
    exact hK j hj)

/- ===== 150.F KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr150/check.py`), then kernel-certified. NEW witness
    `(z=3,k=2,H=315,P=630)`: NOT 148's `(3,4,525,1050)`, NOT
    149's `(2,5,90,180)`, and NOT the `d=2`/`d=3` windows of
    142-147. -/
theorem certificates150 :
    crtPoint123 3 2 = 630 ∧
    oddProd123 3 = 105 ∧
    oddProd123 3 * (2 + 1) = 315 ∧
    halfCount131 3 2 = 41 ∧
    legCount144 315 = 64 ∧
    twoPow148 2 = 4 ∧
    e148 3 2 2 = 155 ∧
    loss148 3 2 2 = 101 ∧
    twoPow148 2 * legCount144 315 = 256 ∧
    e148 3 2 2 + loss148 3 2 2 = 256 ∧
    certWin149 3 2 2 = 4 ∧
    hitWindow150 3 2 4 = 4 ∧
    excWinD149 3 2 4 = 0 ∧
    hitWinD149 3 2 315 4 = 4 ∧
    chainCorr137 3 2 1 315 = 41 ∧
    certEvenStep119 630 = 1 ∧
    excStep115 630 = 0 ∧
    CoreAttack112.rC 630 = 82 ∧
    m123 630 630 = 82 ∧
    certWinD149 3 2 4 + excWinD149 3 2 4 = 4 ∧
    loss148 3 2 2 < twoPow148 2 * legCount144 315 := by
  native_decide

/-- The headline theorems instantiated at the NEW witness, with
    hypotheses discharged by kernel computation. -/
theorem new_witness150 :
    0 < halfCount131 3 2 ∧
    certEvenStep119 (crtPoint123 3 2) = 1 ∧
    excStep115 (crtPoint123 3 2) = 0 ∧
    (∀ A, A ≤ 2 → 0 < certWin149 3 2 A) ∧
    (∀ A, A ≤ 2 → loss148 3 2 A < twoPow148 A * legCount144 315) ∧
    (∀ d, d ≤ 4 → ∃ j, j < 4 ∧ 0 < halfCount131 3 (2 + j)) := by
  constructor
  · native_decide
  constructor
  · apply (crtPoint_certEvenStep_iff_halfCount149 3 2 (by omega)).mpr
    native_decide
  constructor
  · have hiff := crtPoint_excStep_iff_halfCount_zero149 3 2 (by omega)
    by_cases h : excStep115 (crtPoint123 3 2) = 1
    · have := hiff.mp h
      native_decide
    · native_decide
  constructor
  · intro A hA
    exact no_uniform_exception149 3 2 (by omega) (by native_decide) A
  constructor
  · intro A hA
    apply (e148_pos_iff_loss_deficit150 3 2 A).mp
    exact no_uniform_vanishing148 3 2 (by native_decide) A
  · intro d hd
    exact (certWin_pos_iff_exists150 3 2 2 (by omega)).mp (by native_decide)

/-- Explicit finite-layer certificate counts at the new witness. -/
def probe150 : List Nat :=
  [halfCount131 3 2, certEvenStep119 (crtPoint123 3 2),
   excStep115 (crtPoint123 3 2), legCount144 315,
   e148 3 2 2, loss148 3 2 2,
   certWin149 3 2 2, hitWindow150 3 2 4,
   excWinD149 3 2 4, hitWinD149 3 2 315 4,
   chainCorr137 3 2 1 315, twoPow148 2]

theorem probe150_value :
    probe150 = [41, 1, 0, 64, 155, 101, 4, 4, 0, 4, 41, 4] := by
  native_decide

def Frontier150 : Prop :=
  (∀ A, A ≤ twoPow148 A) ∧
  (∀ z k n t s, chainCorr137 z k n t ≤ chainCorr137 z k n (t + s)) ∧
  (∀ z k j, oddProd123 z * (k + 1) ≤ oddProd123 z * (k + j + 1)) ∧
  (∀ z k' j, 0 < chainCorr137 z (k' + j) 1 (oddProd123 z * (k' + 1)) →
    0 < halfCount131 z (k' + j)) ∧
  (∀ z k A, 0 < e148 z k A ↔
    loss148 z k A < twoPow148 A * legCount144 (oddProd123 z * (k + 1))) ∧
  (∀ z k d, 2 ≤ z → certWinD149 z k d = hitWindow150 z k d) ∧
  (∀ z k d, 0 < hitWindow150 z k d ↔
    ∃ j, j < d ∧ 0 < halfCount131 z (k + j)) ∧
  (∀ z k, 2 ≤ z → ((∀ A, 0 < certWin149 z k A) ↔ 0 < halfCount131 z k)) ∧
  (∀ z, uniformLossDeficit150 z ↔ eventualHalfCount150 z) ∧
  (∀ z, 2 ≤ z → Result2 → uniformLossDeficit150 z) ∧
  (∀ z k, 2 ≤ z → (unboundedHit150 z k ↔ windowCover150 z k)) ∧
  (∀ z k, 2 ≤ z → Result2 → windowCover150 z k) ∧
  Frontier149 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier150_compiles : Frontier150 := by
  refine ⟨twoPow_ge_self150, chainCorr_mono_add150, H_mono_add150,
          ?_, e148_pos_iff_loss_deficit150, certWinD_eq_hitWindow150,
          hitWindow_pos_iff150, certWin_all_precisions_iff_halfCount150,
          dichotomy_iff150, result2_gives_uniform_loss_deficit150,
          unbounded_hit_iff_window_cover150, result2_gives_window_cover150,
          frontier149_compiles, gap_eq_exc119, result2_iff_certFull119,
          result2_iff_gap_plateau119⟩
  · exact chainCorr_lift_to_halfCount150

theorem local_certificate150 :
    halfCount131 3 2 = 41 ∧ loss148 3 2 2 = 101 ∧
      e148 3 2 2 = 155 ∧ hitWindow150 3 2 4 = 4 := by
  native_decide

end GoldbachATG.LossExcessDichotomy150
