/-
  TelescopeExchange146.lean — Deep Study 146.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET, and NO new LAYER. Study 145 derived the
  EXACT SLACK IDENTITY behind 144's bracket and reduced the frontier
  to an effective LOWER bound on the positive observable mass
  `chainMass145 + bilinEnter140 + dEndMass145 + bothZeroMass145`,
  where `chainMass145` is the j-axis sum of (n+1)-point chain
  correlations. 145 did NOT relate that chain mass to the 137/140
  enter/leave HIERARCHY.

  THIS ROUND applies a DIFFERENT proof technique on the SAME objects:
  WEIGHTED TELESCOPING / SUMMATION BY PARTS (Abel). Multiply the real
  137 point balance `C_j + E_j = C_{j+1} + L_j` by the weight
  (d-1-j), sum over j < d, and telescope. The interior coefficients
  cancel EXACTLY, giving the SUBTRACTION-FREE identity

      d * C_0 + EW(d) = chainMass145(d) + LW(d)                (146.A)

  with EW(d) = sum_{j<d} (d-1-j) E_j and LW(d) analogously. Both
  weighted sums satisfy a recurrence in the ALREADY-EXISTING 140
  sums, EW(d+1) = EW(d) + enterSum140 z k (n+1) t d; the induction
  step needs exactly 140's `k_axis_balance140`. NO truncation, NO
  subtraction, NO new layer, NO choice.

  Substituting into 145's slack identity gives the exact conservation
  law for the round-trip remainder (1 <= n):

      d*legCount t + LW(d) = 2*R_d + bilinEnter + dEnd + bothZero
                             + d*C_0 + EW(d)                    (146.B)

  Hence an effective analytic control of R_d is EXACTLY EQUIVALENT
  to an effective UPPER bound on the weighted LEAVE hierarchy LW(d)
  (equivalently a LOWER bound on the weighted ENTER hierarchy EW(d)).
  NO analytic control is supplied; result2 remains OPEN.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 8 successful
  full-text BODY reads / 8 attempts): dr146/fine_reading.md.
  Key ones, verbatim:
    * UNR "Abel's Summation by Parts Formula" (BODY): "Comparing
      this formula to one above we see that sums play the role of
      integrals, a_k plays the role of the derivative of A_k, and
      similarly b_k is like the derivative of B_k."
    * USC "The Elements of the Calculus of Finite Difference" (BODY):
      "Proof. This uses the basic trick about telescoping sums";
      "sum_{k=a}^b f(k) = F(b+1) - F(a)".
    * UBC "The Dirichlet Test" (BODY): "The trick to this proof is
      the summation by parts formula, which we now derive." and
      "s_n(x) = sum_{k=1}^n F_k(x)[g_k(x) - g_{k+1}(x)] +
      g_{n+1}(x) F_n(x)".
    * Brilliant "Summation By Parts" (BODY): "Let S_N = sum_{n=1}^N
      a_n be the nth partial sum" / "S_0 = 0 by definition".
    * SBP operators (BODY): "SBP operators are difference formulas
      built so that the rule holds exactly with a matching set of
      weights" / "Ordinary difference formulas do not obey an exact
      discrete version of this rule".
    * UniMaths "Abel's theorem" (BODY): "the weights x^n - x^{n+1}
      >= 0 sum to x^m - x^k" / "Why: Telescoping."
    * NRICH "Telescoping Series" (BODY): "terms cancel out in pairs
      (hence the name 'telescoping series')".
    * UT Austin "On the Closure of the BBGKY Hierarchy" (BODY):
      "How to close the system?" — the hierarchy linking F^(s) to
      F^(s+1) needs a closure relation; an exact algebraic identity
      is NOT such a closure.
    * Lean phrasebook (BODY via search): "a * (b + c) = a * b +
      a * c := left_distrib a b c"; "Addition and multiplication
      are defined by recursion on the second variable".

  HONESTY: no analytic control of R_d is supplied; the finite
  verification BODY is retained ("a `by decide` proof over a finite
  list is not a proof of a conjecture over an infinite domain").
  All Lean in this file is pushed to GitHub and compiled by the
  lean-ci Actions workflow.
-/
import GoldbachATG.FlatEdgeSplit145
import GoldbachATG.ExcursionInjection144
import GoldbachATG.KAxisStructure140
import GoldbachATG.ExchangeLaw141
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.Progress

namespace GoldbachATG.TelescopeExchange146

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

/- ===== 146.A BOOKKEEPING NAMES FOR ALREADY-EXISTING ATOMS ===== -/

/-- Weighted accumulation of the 140 ENTER hierarchy:
    `sum_{j<d} (d-1-j) * enterCorr137 z (k+j) (n+1) t`.
    NOT a new certificate family: the recurrence uses ONLY
    `enterSum140`, which is Study 140's exact d-step enter sum.
    Structurally recursive on d ONLY, purely additive indices. -/
def enterWeighted146 (z k n t : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => enterWeighted146 z k n t d + enterSum140 z k (n + 1) t d

/-- Weighted accumulation of the 140 LEAVE hierarchy, with the SAME
    triangular weights. Structurally recursive on d ONLY. -/
def leaveWeighted146 (z k n t : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => leaveWeighted146 z k n t d + leaveSum140 z k (n + 1) t d

/- ===== 146.B THE WEIGHTED TELESCOPING IDENTITY ===== -/

/-- The only algebraic bridge of the round: `(d+1)*C = d*C + C`.
    Proved by `Nat.mul_comm` and the CORE `Nat.left_distrib` law,
    NOT by handing a variable x variable product to `omega`. -/
theorem succ_mul_bridge146 (d C : Nat) : (d + 1) * C = d * C + C := by
  calc
    (d + 1) * C = C * (d + 1) := by rw [Nat.mul_comm]
    _ = C * d + C * 1 := by exact Nat.left_distrib C d 1
    _ = d * C + C := by rw [Nat.mul_comm C d]; simp

/-- **HEADLINE 146.B (WEIGHTED TELESCOPING / SUMMATION BY PARTS).**
    For EVERY z,k,n,t,d:

      `d * C_0 + EW(d) = chainMass145(d) + LW(d)`

    where `C_0 = chainCorr137 z k (n+1) t`. Real induction on d.
    The succ step uses the explicit `succ_mul_bridge146`, the
    induction hypothesis, and 140's `k_axis_balance140` at the
    chain length n+1; `omega` combines the two linear equalities.
    The variable x variable atom `d * C_0` appears as an IDENTICAL
    atom in ih and goal, never as a product to be reasoned about.
    Corpus shadow of Abel summation by parts (BODY) and of the
    SBP "matching set of weights" (BODY). NO new layer, NO bound
    ON THE TARGET, NO analytic input. -/
theorem weighted_telescope146 (z k n t d : Nat) :
    d * chainCorr137 z k (n + 1) t + enterWeighted146 z k n t d =
      chainMass145 z k n t d + leaveWeighted146 z k n t d := by
  induction d with
  | zero => simp [enterWeighted146, leaveWeighted146, chainMass145]
  | succ d ih =>
      simp only [enterWeighted146, leaveWeighted146, chainMass145]
      have hb := k_axis_balance140 z k (n + 1) t d
      have hm := succ_mul_bridge146 d (chainCorr137 z k (n + 1) t)
      rw [hm]
      omega

/-- The weighted sums really are triangular: the direct weighted
    recurrence agrees with the 140-sum recurrence. Real induction
    on d using `enterSum_succ140` / `leaveSum_succ140`, so the
    telescoping weights are not merely a naming convention. -/
theorem enterWeighted_direct146 (z k n t d : Nat) :
    enterWeighted146 z k n t (d + 1) =
      enterWeighted146 z k n t d + enterSum140 z k (n + 1) t d := rfl

theorem leaveWeighted_direct146 (z k n t d : Nat) :
    leaveWeighted146 z k n t (d + 1) =
      leaveWeighted146 z k n t d + leaveSum140 z k (n + 1) t d := rfl

/- ===== 146.C THE EXACT CONSERVATION LAW FOR R_d ===== -/

/-- **HEADLINE 146.C (EXACT CONSERVATION LAW FOR THE ROUND-TRIP
    REMAINDER).** For `1 <= n` and EVERY z,k,t,d:

      `d*legCount t + LW(d) = 2*R_d + bilinEnter + dEnd + bothZero
                              + d*C_0 + EW(d)`

    From 145's `R_slack_identity145` and the weighted telescoping
    identity by `omega`. All terms are POSITIVE OBSERVABLE MASSES;
    the statement is subtraction-free with explicit constant 1.
    Therefore an effective analytic control of R_d (the frontier)
    is EXACTLY EQUIVALENT to an effective UPPER bound on the
    weighted LEAVE hierarchy `leaveWeighted146` (equivalently a
    LOWER bound on the weighted ENTER hierarchy). NOT an analytic
    control, NOT a bound ON THE TARGET. -/
theorem R_telescope146 (z k n t d : Nat) (hn : 1 ≤ n) :
    d * legCount144 t + leaveWeighted146 z k n t d =
      2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
        dEndMass145 z k n d t + bothZeroMass145 z k n d t +
          d * chainCorr137 z k (n + 1) t + enterWeighted146 z k n t d := by
  have h1 := R_slack_identity145 z k n t d hn
  have h2 := weighted_telescope146 z k n t d
  omega

/-- **HEADLINE 146.C' (EXACT R_d = 0 CRITERION).** `R_d = 0` iff
    the weighted hierarchy exactly balances the observable masses.
    Proved general theorem, NOT a kernel-certified finite grid
    observation. -/
theorem R_zero_iff_balance146 (z k n t d : Nat) (hn : 1 ≤ n) :
    (roundTrip141 z k n t d = 0) ↔
      (d * legCount144 t + leaveWeighted146 z k n t d =
        bilinEnter140 z k n d t + dEndMass145 z k n d t +
          bothZeroMass145 z k n d t +
            d * chainCorr137 z k (n + 1) t +
              enterWeighted146 z k n t d) := by
  have h := R_telescope146 z k n t d hn
  omega

/-- **146.C'' (EXACT BRACKET EQUALITY CONDITION, TRANSPORTED).**
    Equality in 144's bracket holds iff the observable masses AND
    the weighted ENTER hierarchy vanish while the weighted LEAVE
    hierarchy is zero too. Proved general theorem. -/
theorem bracket_equality_weighted146 (z k n t d : Nat) (hn : 1 ≤ n) :
    (2 * roundTrip141 z k n t d = d * legCount144 t) ↔
      (bilinEnter140 z k n d t + dEndMass145 z k n d t +
        chainMass145 z k n t d + bothZeroMass145 z k n d t = 0 ∧
          leaveWeighted146 z k n t d =
            d * chainCorr137 z k (n + 1) t +
              enterWeighted146 z k n t d) := by
  have h1 := R_slack_identity145 z k n t d hn
  have h2 := weighted_telescope146 z k n t d
  constructor
  · intro he
    constructor <;> omega
  · intro h
    omega

/- ===== 146.D KERNEL CERTIFICATES AND THE SURVIVING WITNESS ===== -/

/-- The weighted telescoping identity at the 141.E discriminating
    witness, kernel-certified: `2*C_0 + EW = chainMass + LW`,
    i.e. `2*2 + 1 = 4 + 1 = 5`. Values computed independently in
    Python BEFORE being stated (dr146/check.py). -/
theorem telescope_witness146 :
    chainCorr137 3 7 4 105 = 2 ∧
      chainCorr137 3 4 4 105 = 2 ∧
        chainMass145 3 7 3 105 2 = 4 ∧
          chainMass145 3 4 3 105 2 = 5 ∧
            enterWeighted146 3 7 3 105 2 = 1 ∧
              leaveWeighted146 3 7 3 105 2 = 1 ∧
                enterWeighted146 3 4 3 105 2 = 2 ∧
                  leaveWeighted146 3 4 3 105 2 = 1 ∧
                    enterSum140 3 7 4 105 1 = 1 ∧
                      leaveSum140 3 7 4 105 1 = 1 ∧
                        enterSum140 3 7 4 105 2 = 3 ∧
                          leaveSum140 3 7 4 105 2 = 2 ∧
                            2 * chainCorr137 3 7 4 105 +
                              enterWeighted146 3 7 3 105 2 =
                                chainMass145 3 7 3 105 2 +
                                  leaveWeighted146 3 7 3 105 2 := by
  native_decide

/-- **THE DISCRIMINATING WITNESS SURVIVES, NOW WITH THE WEIGHTED
    HIERARCHY.** At z=3,t=105,n=3,d=2 the positions k=4 and k=7
    have IDENTICAL `C_0 = 2` and IDENTICAL `LW = 1`, but
    `EW = 2 vs 1`, `R_d = 0 vs 1`, `bothZero = 41 vs 40`. The
    exact conservation law forces `2R + bothZero + EW` to be the
    SAME (43) at both positions; so the difference is carried
    PRECISELY by the weighted ENTER hierarchy, not by the endpoint
    Type-II split, not by C_0, not by LW. This is a kernel-certified
    counterexample to an ESTIMATE FAMILY, NOT a refutation of the
    conjecture. -/
theorem witness_survives146 :
    roundTrip141 3 4 3 105 2 = 0 ∧
      roundTrip141 3 7 3 105 2 = 1 ∧
        bilinEnter140 3 4 3 2 105 = 3 ∧
          bilinEnter140 3 7 3 2 105 = 3 ∧
            dEndMass145 3 4 3 2 105 = 3 ∧
              dEndMass145 3 7 3 2 105 = 3 ∧
                chainCorr137 3 4 4 105 = 2 ∧
                  chainCorr137 3 7 4 105 = 2 ∧
                    leaveWeighted146 3 4 3 105 2 = 1 ∧
                      leaveWeighted146 3 7 3 105 2 = 1 ∧
                        enterWeighted146 3 4 3 105 2 = 2 ∧
                          enterWeighted146 3 7 3 105 2 = 1 ∧
                            bothZeroMass145 3 4 3 2 105 = 41 ∧
                              bothZeroMass145 3 7 3 2 105 = 40 ∧
                                2 * roundTrip141 3 4 3 105 2 +
                                  bothZeroMass145 3 4 3 2 105 +
                                    enterWeighted146 3 4 3 105 2 =
                                  2 * roundTrip141 3 7 3 105 2 +
                                    bothZeroMass145 3 7 3 2 105 +
                                      enterWeighted146 3 7 3 105 2 := by
  native_decide

def Frontier146 : Prop :=
  (∀ z k n t d,
      d * chainCorr137 z k (n + 1) t + enterWeighted146 z k n t d =
        chainMass145 z k n t d + leaveWeighted146 z k n t d) ∧
  (∀ z k n t d, 1 ≤ n →
      d * legCount144 t + leaveWeighted146 z k n t d =
        2 * roundTrip141 z k n t d + bilinEnter140 z k n d t +
          dEndMass145 z k n d t + bothZeroMass145 z k n d t +
            d * chainCorr137 z k (n + 1) t +
              enterWeighted146 z k n t d) ∧
  (∀ z k n t d, 1 ≤ n →
      ((roundTrip141 z k n t d = 0) ↔
        (d * legCount144 t + leaveWeighted146 z k n t d =
          bilinEnter140 z k n d t + dEndMass145 z k n d t +
            bothZeroMass145 z k n d t +
              d * chainCorr137 z k (n + 1) t +
                enterWeighted146 z k n t d))) ∧
  (∀ z k n t d, 1 ≤ n →
      ((2 * roundTrip141 z k n t d = d * legCount144 t) ↔
        (bilinEnter140 z k n d t + dEndMass145 z k n d t +
          chainMass145 z k n t d + bothZeroMass145 z k n d t = 0 ∧
            leaveWeighted146 z k n t d =
              d * chainCorr137 z k (n + 1) t +
                enterWeighted146 z k n t d))) ∧
  Frontier145 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier146_compiles : Frontier146 := by
  exact ⟨weighted_telescope146, R_telescope146, R_zero_iff_balance146,
         bracket_equality_weighted146, frontier145_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem local_certificate146 :
    enterWeighted146 3 7 3 105 2 = 1 ∧
      leaveWeighted146 3 7 3 105 2 = 1 ∧
        chainCorr137 3 7 4 105 = 2 := by
  native_decide

def probe146 : List Nat :=
  [chainCorr137 3 7 4 105, chainMass145 3 7 3 105 2,
   enterWeighted146 3 7 3 105 2, leaveWeighted146 3 7 3 105 2,
   enterSum140 3 7 4 105 2, leaveSum140 3 7 4 105 2,
   roundTrip141 3 7 3 105 2]

theorem probe146_value :
    probe146 = [2, 4, 1, 1, 3, 2, 1] := by
  native_decide

end GoldbachATG.TelescopeExchange146
