/-
  ChainLengthRenewal147.lean — Deep Study 147.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET,
  and NO new LAYER. Studies 140-146 all fixed the CHAIN LENGTH and
  worked on the k/window axis; 146 applied Abel summation by parts to
  the j-axis chain mass and reduced the frontier to an effective
  UPPER bound on `leaveWeighted146` (equivalently a LOWER bound on
  `enterWeighted146`), the triangularly weighted leave hierarchy at
  the FIXED chain length n+1.

  THIS ROUND TURNS THE LEDGER OVER: fix the window d and telescope
  the CHAIN-LENGTH (n) axis. The 137 chain indicator obeys an EXACT
  per-fibre 0/1 BIT SPLIT (a run decomposition / renewal identity)

      chainCorr(n) = chainCorr(n+1) + leaveCorr(n)               (147.A)
      chainCorr(k+1,n) = enterCorr(k,n) + chainCorr(k,n+1)       (147.B)

  These are NONNEGATIVE decompositions, STRICTLY STRONGER than the
  137/140 BALANCE (which is their difference), proved by a real
  t-induction with an atomic two-way split on the boundary bit
  `apTail136`. NO telescoping, NO weights, NO double counting, NO
  injection: a genuinely DIFFERENT proof technique on the SAME
  objects.

  Summing 147.A over the chain-length ladder telescopes EXACTLY:

      d * legCount t = chainMassN147(m) + leaveLenSum147(m)       (147.C)

  and comparing with 145's exact slack identity at m = n+1 gives
  the EXACT CLOSED FORM for the accumulated leave hierarchy
  (1 <= n):

      leaveLenSum147(n+1) = 2*R_d + bilinEnter + dEnd + bothZero   (147.D)

  Hence an effective analytic control of R_d is EXACTLY EQUIVALENT
  to an effective UPPER bound on the leave hierarchy accumulated
  over the WHOLE chain-length ladder 0..n — not merely the
  fixed-(n+1) weighted window hierarchy of 146. NO analytic control
  is supplied; Result2 remains OPEN.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 8 successful
  full-text BODY reads / 8 attempts): dr147/fine_reading.md.
  Key ones, verbatim:
    * "Discrete calculus / renewal" BODY on the difference operator
      and antidifference: "sum_{k=a}^b f(k) = F(b+1) - F(a)".
    * NRICH "Telescoping Series" (BODY): "terms cancel out in pairs
      (hence the name 'telescoping series')".
    * UNR "Abel's Summation by Parts Formula" (BODY): "sums play the
      role of integrals, a_k plays the role of the derivative of
      A_k".
    * UBC "The Dirichlet Test" (BODY): "The trick to this proof is
      the summation by parts formula, which we now derive."
    * "Finite verification does not entail the universal" (BODY):
      "a `by decide` proof over a finite list is not a proof of a
      conjecture over an infinite domain".
  All Lean in this file is pushed to GitHub and compiled by the
  lean-ci Actions workflow.
-/
import GoldbachATG.TelescopeExchange146
import GoldbachATG.FlatEdgeSplit145
import GoldbachATG.ExcursionInjection144
import GoldbachATG.KAxisStructure140
import GoldbachATG.ExchangeLaw141
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.Progress

namespace GoldbachATG.ChainLengthRenewal147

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

/- ===== 147.A BOOKKEEPING NAMES FOR ALREADY-EXISTING ATOMS ===== -/

/-- j-axis sum of chain correlations at chain length `n` (NO `+1`).
    `chainMass145 z k n t d` is exactly this object at `n+1`; the
    equality is proved below as a real induction on d. Structurally
    recursive on d ONLY, purely additive index. NOT a new layer. -/
def chainMassN147 (z k n t : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => chainMassN147 z k n t d + chainCorr137 z (k + d) n t

/-- The leave hierarchy accumulated over the CHAIN-LENGTH ladder
    i < m at a FIXED window d. This is the OTHER axis of the same
    (chain length, window) double ledger that 146 weighted on the
    window axis. Structurally recursive on m ONLY. -/
def leaveLenSum147 (z k t d : Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => leaveLenSum147 z k t d m + leaveSum140 z k m t d

/-- The enter hierarchy accumulated over the chain-length ladder. -/
def enterLenSum147 (z k t d : Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => enterLenSum147 z k t d m + enterSum140 z k m t d

/-- Accumulated chain mass over the chain-length ladder (dual renewal). -/
def chainMassNSum147 (z k t d : Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => chainMassNSum147 z k t d m + chainMassN147 z k m t d

/- ===== 147.B THE PER-FIBRE BIT SPLITS (RUN DECOMPOSITION) ===== -/

/-- At chain length 0 every fibre is a hit: `apTailProd137 ... 0 = 1`.
    Real induction on t; NO assumption about k or z. -/
theorem chainCorr_zero147 (z K t : Nat) :
    chainCorr137 z K 0 t = legCount144 t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [chainCorr137, legCount144, leg144, apTailProd137]
      omega

/-- **HEADLINE 147.A (EXACT CHAIN-LENGTH BIT SPLIT).** For EVERY
    z,K,n,t: `chainCorr(n) = chainCorr(n+1) + leaveCorr(n)`.
    Real induction on t; at each fibre an atomic split on the 0/1
    boundary bit `apTail136 z q (K+n)` and on the 0/1 product
    `apTailProd137 z q K n`, using `apTail_le_one136`,
    `apTailProd_le_one137` and `prod_succ137` (rfl). `omega` only
    combines linear equalities. This is a NONNEGATIVE DECOMPOSITION
    of the chain indicator by the bit that terminates the run —
    a run/renewal identity, NOT a telescoping or weighted identity. -/
theorem chainCorr_len_split147 (z K n t : Nat) :
    chainCorr137 z K n t =
      chainCorr137 z K (n + 1) t + leaveCorr137 z K n t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [chainCorr137, leaveCorr137]
      by_cases hb : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · by_cases hP : apTailProd137 z (t + 1) K n = 1
          · have hA1 := apTail_le_one136 z (t + 1) (K + n)
            by_cases hA : apTail136 z (t + 1) (K + n) = 1
            · simp [hb, ho, hP, hA, apTailProd137] <;> omega
            · have hA0 : apTail136 z (t + 1) (K + n) = 0 := by omega
              simp [hb, ho, hP, hA0, apTailProd137] <;> omega
          · have hP0 : apTailProd137 z (t + 1) K n = 0 := by
              have hh := apTailProd_le_one137 z (t + 1) K n
              omega
            simp [hb, ho, hP0, apTailProd137] <;> omega
        · simp [hb, ho] <;> omega
      · simp [hb] <;> omega

/-- **HEADLINE 147.B (EXACT ENTER BIT SPLIT, DUAL).** For EVERY
    z,K,n,t: `chainCorr(k+1,n) = enterCorr(k,n) + chainCorr(k,n+1)`.
    Real induction on t; uses 137's `prod_split137` to identify the
    (n+1)-product with `apTail136(k) * apTailProd(k+1,n)`, then the
    SAME atomic 0/1 boundary-bit split. Together with 147.A this
    REFINES (strictly implies) `hierarchy_balance137`. -/
theorem enterCorr_len_split147 (z K n t : Nat) :
    chainCorr137 z (K + 1) n t =
      enterCorr137 z K n t + chainCorr137 z K (n + 1) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [chainCorr137, enterCorr137]
      by_cases hb : CoreAttack112.primeB (t + 1) = true
      · by_cases ho : (t + 1) % 2 = 1
        · by_cases hQ : apTailProd137 z (t + 1) (K + 1) n = 1
          · have hA1 := apTail_le_one136 z (t + 1) K
            by_cases hA : apTail136 z (t + 1) K = 1
            · have hp := prod_split137 z (t + 1) K n
              simp [hb, ho, hQ, hA, hp] <;> omega
            · have hA0 : apTail136 z (t + 1) K = 0 := by omega
              have hp := prod_split137 z (t + 1) K n
              simp [hb, ho, hQ, hA0, hp] <;> omega
          · have hQ0 : apTailProd137 z (t + 1) (K + 1) n = 0 := by
              have hh := apTailProd_le_one137 z (t + 1) (K + 1) n
              omega
            have hp := prod_split137 z (t + 1) K n
            simp [hb, ho, hQ0, hp] <;> omega
        · simp [hb, ho] <;> omega
      · simp [hb] <;> omega

/- ===== 147.C WINDOW SPLITS AND THE CHAIN-LENGTH TELESCOPE ===== -/

/-- The bookkeeping name is exactly 145's object at `n+1`.
    Real induction on d; both recurrences have the SAME step. -/
theorem chainMassN_eq_chainMass145_147 (z k n t d : Nat) :
    chainMassN147 z k (n + 1) t d = chainMass145 z k n t d := by
  induction d with
  | zero => rfl
  | succ d ih =>
      simp only [chainMassN147, chainMass145]
      rw [ih]

/-- Purely additive index bridge, needed because `chainMassN147`
    shifts k by the recursion index d. -/
theorem add_index_bridge147 (k d : Nat) : (k + 1) + d = (k + d) + 1 := by
  omega

/-- The 147.A split summed over the first d window positions.
    Real induction on d. -/
theorem chainMassN_len_split147 (z k n t d : Nat) :
    chainMassN147 z k n t d =
      chainMassN147 z k (n + 1) t d + leaveSum140 z k n t d := by
  induction d with
  | zero => simp [chainMassN147, leaveSum140]
  | succ d ih =>
      simp only [chainMassN147, leaveSum140]
      have h := chainCorr_len_split147 z (k + d) n t
      omega

/-- The dual 147.B split summed over the first d window positions.
    Real induction on d with the explicit index bridge. -/
theorem chainMassN_enter_split147 (z k n t d : Nat) :
    chainMassN147 z (k + 1) n t d =
      enterSum140 z k n t d + chainMassN147 z k (n + 1) t d := by
  induction d with
  | zero => simp [chainMassN147, enterSum140]
  | succ d ih =>
      simp only [chainMassN147, enterSum140]
      rw [add_index_bridge147 k d]
      have h := enterCorr_len_split147 z (k + d) n t
      omega

/-- At chain length 0 the j-axis chain mass is `d * legCount144 t`.
    Real induction on d with 146's explicit `succ_mul_bridge146`. -/
theorem chainMassN_zero147 (z k t d : Nat) :
    chainMassN147 z k 0 t d = d * legCount144 t := by
  induction d with
  | zero => simp [chainMassN147]
  | succ d ih =>
      simp only [chainMassN147]
      have h0 := chainCorr_zero147 z (k + d) t
      rw [succ_mul_bridge146 d (legCount144 t)]
      omega

/-- **HEADLINE 147.C (CHAIN-LENGTH TELESCOPE / RENEWAL IDENTITY).**
    For EVERY z,k,t,d,m:

      `d * legCount144 t = chainMassN147 z k m t d + leaveLenSum147 z k t d m`

    Real induction on m using `chainMassN_zero147` at the base and
    `chainMassN_len_split147` at the step. This is the EXACT
    decomposition of the total mass into the chain-length-m survivor
    plus the leave hierarchy accumulated over the WHOLE ladder i<m.
    NO analytic input, NO bound ON THE TARGET. -/
theorem chain_len_telescope147 (z k t d m : Nat) :
    d * legCount144 t =
      chainMassN147 z k m t d + leaveLenSum147 z k t d m := by
  induction m with
  | zero =>
      have hz := chainMassN_zero147 z k t d
      simp [leaveLenSum147]
      omega
  | succ m ih =>
      simp only [leaveLenSum147]
      have h := chainMassN_len_split147 z k m t d
      omega

/-- **THE DUAL RENEWAL IDENTITY.** The enter ladder and the leave
    ladder are the two boundary terms of the SAME accumulated chain
    mass. Real induction on m. -/
theorem enter_len_renewal147 (z k t d m : Nat) :
    enterLenSum147 z k t d m + chainMassNSum147 z k t d m =
      chainMassNSum147 z (k + 1) t d m + leaveLenSum147 z k t d m := by
  induction m with
  | zero => simp [enterLenSum147, chainMassNSum147, leaveLenSum147]
  | succ m ih =>
      simp only [enterLenSum147, chainMassNSum147, leaveLenSum147]
      have h1 := chainMassN_enter_split147 z k m t d
      have h2 := chainMassN_len_split147 z k m t d
      omega

/- ===== 147.D THE EXACT CLOSED FORM FOR THE LEAVE LADDER ===== -/

/-- **HEADLINE 147.D (EXACT CLOSED FORM FOR THE ACCUMULATED LEAVE
    HIERARCHY).** For `1 <= n` and EVERY z,k,t,d:

      `leaveLenSum147(n+1) = 2*R_d + bilinEnter + dEnd + bothZero`

    From 145's `R_slack_identity145`, 147.C and the identification
    of `chainMassN147(n+1)` with `chainMass145(n)`, by `omega`.
    All terms are POSITIVE OBSERVABLE MASSES. Hence an effective
    analytic control of `R_d` (the frontier) is EXACTLY EQUIVALENT
    to an effective UPPER bound on the leave hierarchy accumulated
    over the WHOLE chain-length ladder 0..n. This sharpens (and is
    NOT a restatement of) 146's fixed-(n+1) weighted window
    hierarchy. NOT an analytic control, NOT a bound ON THE TARGET. -/
theorem leaveLen_equals_observables147 (z k n t d : Nat) (hn : 1 ≤ n) :
    leaveLenSum147 z k t d (n + 1) =
      2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
        dEndMass145 z k n d t + bothZeroMass145 z k n d t := by
  have h1 := R_slack_identity145 z k n t d hn
  have h2 := chain_len_telescope147 z k t d (n + 1)
  have h3 := chainMassN_eq_chainMass145_147 z k n t d
  omega

/-- Exact domination of the round-trip remainder by the leave ladder.
    General theorem, NOT a finite observation. -/
theorem R_le_leaveLen147 (z k n t d : Nat) (hn : 1 ≤ n) :
    2 * roundTrip141 z k n t d ≤ leaveLenSum147 z k t d (n + 1) := by
  have h := leaveLen_equals_observables147 z k n t d hn
  omega

/-- **EXACT R_d = 0 CRITERION ON THE CHAIN-LENGTH LADDER.** -/
theorem R_zero_iff_leaveLen147 (z k n t d : Nat) (hn : 1 ≤ n) :
    (roundTrip141 z k n t d = 0) ↔
      (leaveLenSum147 z k t d (n + 1) =
        bilinEnter140 z k n d t + dEndMass145 z k n d t +
          bothZeroMass145 z k n d t) := by
  have h := leaveLen_equals_observables147 z k n t d hn
  omega

/-- The renewal identity rewritten with 145's five observable masses.
    Subtraction-free, general theorem. -/
theorem renewal_slack147 (z k n t d : Nat) (hn : 1 ≤ n) :
    d * legCount144 t =
      chainMassN147 z k (n + 1) t d +
        2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
          dEndMass145 z k n d t + bothZeroMass145 z k n d t := by
  have h1 := R_slack_identity145 z k n t d hn
  have h3 := chainMassN_eq_chainMass145_147 z k n t d
  omega

/- ===== 147.E KERNEL CERTIFICATES AND A NEW WINDOW ===== -/

/-- **21 closed certificate values**, computed independently in
    Python BEFORE being stated (dr147/check.py). The chain-length
    profile `26, 15, 9, 4, 2` at (z=3,k=4,t=105) for n=0..4 is
    kernel-certified, together with the leave/enter ladder values
    and the five observable masses at the NEW window d=3. -/
theorem certificates147 :
    chainCorr137 3 4 0 105 = 26 ∧
    chainCorr137 3 4 1 105 = 15 ∧
    chainCorr137 3 4 2 105 = 9 ∧
    chainCorr137 3 4 3 105 = 4 ∧
    chainCorr137 3 4 4 105 = 2 ∧
    leaveCorr137 3 4 0 105 = 11 ∧
    leaveCorr137 3 4 1 105 = 6 ∧
    leaveCorr137 3 4 2 105 = 5 ∧
    leaveCorr137 3 4 3 105 = 2 ∧
    enterCorr137 3 4 1 105 = 4 ∧
    enterCorr137 3 4 3 105 = 2 ∧
    chainMassN147 3 4 0 105 3 = 78 ∧
    chainMassN147 3 4 4 105 3 = 7 ∧
    chainMass145 3 4 3 105 3 = 7 ∧
    leaveLenSum147 3 4 105 3 4 = 71 ∧
    enterLenSum147 3 4 105 3 4 = 71 ∧
    legCount144 105 = 26 ∧
    roundTrip141 3 4 3 105 3 = 2 ∧
    bilinEnter140 3 4 3 3 105 = 3 ∧
    dEndMass145 3 4 3 3 105 = 3 ∧
    bothZeroMass145 3 4 3 3 105 = 61 ∧
    3 * legCount144 105 = chainMassN147 3 4 4 105 3 +
      leaveLenSum147 3 4 105 3 4 ∧
    leaveLenSum147 3 4 105 3 4 =
      2 * roundTrip141 3 4 3 105 3 + bilinEnter140 3 4 3 3 105 +
        dEndMass145 3 4 3 3 105 + bothZeroMass145 3 4 3 3 105 := by
  native_decide

/-- **A NEW WINDOW, NOT THE d=2 PAIR OF STUDIES 142-146.** At
    z=3,k=4,t=105,d=3,n=3 the exact closed form reads
    `71 = 2*2 + 3 + 3 + 61 = 71`, and the renewal identity reads
    `3*26 = 7 + 71 = 78`. Kernel-certified. This is a finite
    certificate of the NEW identities, NOT a refutation of the
    conjecture and NOT an analytic control. -/
theorem new_window_certificate147 :
    leaveLenSum147 3 4 105 3 4 = 71 ∧
    chainMassN147 3 4 4 105 3 = 7 ∧
    roundTrip141 3 4 3 105 3 = 2 ∧
    2 * roundTrip141 3 4 3 105 3 +
      bilinEnter140 3 4 3 3 105 + dEndMass145 3 4 3 3 105 +
        bothZeroMass145 3 4 3 3 105 = 71 ∧
    3 * legCount144 105 = 78 := by
  native_decide

def Frontier147 : Prop :=
  (∀ z K n t,
      chainCorr137 z K n t =
        chainCorr137 z K (n + 1) t + leaveCorr137 z K n t) ∧
  (∀ z K n t,
      chainCorr137 z (K + 1) n t =
        enterCorr137 z K n t + chainCorr137 z K (n + 1) t) ∧
  (∀ z k t d m,
      d * legCount144 t =
        chainMassN147 z k m t d + leaveLenSum147 z k t d m) ∧
  (∀ z k n t d, 1 ≤ n →
      leaveLenSum147 z k t d (n + 1) =
        2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
          dEndMass145 z k n d t + bothZeroMass145 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      2 * roundTrip141 z k n t d ≤ leaveLenSum147 z k t d (n + 1)) ∧
  (∀ z k t d m,
      enterLenSum147 z k t d m + chainMassNSum147 z k t d m =
        chainMassNSum147 z (k + 1) t d m + leaveLenSum147 z k t d m) ∧
  Frontier146 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier147_compiles : Frontier147 := by
  exact ⟨chainCorr_len_split147, enterCorr_len_split147,
         chain_len_telescope147, leaveLen_equals_observables147,
         R_le_leaveLen147, enter_len_renewal147,
         frontier146_compiles, gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem local_certificate147 :
    leaveLenSum147 3 4 105 3 4 = 71 ∧
      chainMassN147 3 4 4 105 3 = 7 ∧
        roundTrip141 3 4 3 105 3 = 2 := by
  native_decide

def probe147 : List Nat :=
  [chainCorr137 3 4 0 105, chainCorr137 3 4 1 105,
   chainCorr137 3 4 2 105, chainCorr137 3 4 3 105,
   chainCorr137 3 4 4 105, chainMassN147 3 4 4 105 3,
   leaveLenSum147 3 4 105 3 4, enterLenSum147 3 4 105 3 4,
   roundTrip141 3 4 3 105 3]

theorem probe147_value :
    probe147 = [26, 15, 9, 4, 2, 7, 71, 71, 2] := by
  native_decide

end GoldbachATG.ChainLengthRenewal147
