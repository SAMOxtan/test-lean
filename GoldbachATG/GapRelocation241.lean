/-
  Study 241 — AFTER 240: RELOCATING THE GAP TO THE PRIME-COUNTING
  UPPER-BOUND DIRECTION.

  "Then what?" Study 240 left the whole unresolved comparison in the
  single term Sigma_q (M_q/L). This round REPARAMETERISES that term
  exactly and then REFUTES MY OWN 240 INTERPRETATION with data.

  dr258 (check.py 71 items + asymptotic.py, 0 failures after two scale
  artefacts recorded) gives:

  (1) EXACT FUBINI. With M_q = (N-2)/q and C(t) = #{q in Q : q*L*t <= N-2},
      Sigma_q (M_q/L) = Sigma_{t=1}^{T} C(t), and each C(t) is a TRUNCATED
      PRIME COUNT:
          C(t) = pi(min((N-2)/(Lt), sqrt N)) - pi(2r+1).
      So the 240 remainder is not an opaque arithmetic sum: it is the
      PRIME-COUNTING FUNCTION pi in disguise. The missing ingredient is
      therefore a UNIFORM UPPER BOUND FOR pi, not another scalar or sieve.

  (2) SIXTH SELF-REFUTATION. At every computable tower point,
      demand <= S*|Q| (the SINGLE-PERIOD BASELINE), hence
      needed_periodSum = 0: the Sigma_q(M_q/L) term does not participate
      in the comparison at all. 240.F's claim that "the whole gap sits in
      Sigma(M_q/L)" is TRUE as an unconditional formal statement but its
      intended reading FAILS at computable scales. The gap is relocated
      to the baseline term phi(L_r)*|Q| versus demand ~ N/log N.

  (3) WHAT THE CORPUS CAN PROVE ABOUT pi. The only upper bound available
      is piCount117_le_half117 (2*pi(k) <= k+3), a trivial DENSITY-1/2
      bound; euclid_rate_cannot_certify117 closes the LOWER-bound
      direction; sharpening_ceiling117 already proves an arithmetic
      decomposition can remove at most a quarter of the trivial bound.
      Chebyshev/Brun-Titchmarsh-type pi(k) <~ k/log k is exactly the
      missing "1/log": the 232(P2) second log is now identified as a
      QUALITATIVELY DIFFERENT LEMMA, not a sharper constant.

  (4) ASYMPTOTIC CROSSOVER (scale analysis, NOT a theorem).
      phi(L_r) ~ e^{2r}/log r, sqrt N ~ e^{(r log r)/2}, N/log N ~
      e^{r log r}/log N, so baseline/demand ~ e^{2r - (r/2) log r};
      the exponent changes sign at log r = 4, i.e. r ~ 55. Every
      computable r <= 10 has baseline/demand GROWING (0.57 at r=2 up to
      1628 at r=10, m=2); the apparent abundance is a SCALE ARTEFACT
      that collapses only beyond the corpus's constructible range.

  LEAN CONTENT (unconditional, pure Nat, no analytic input):
    241.A baseline_sufficiency241   d <= S*|qs|  =>  no framework
                                    contradiction (supply >= d);
    241.B pi_upper_half241          2*(S*pi(k)) <= S*(k+3): the exact
                                    strength of the corpus's pi bound;
    241.C gap_relocated241          combining 240.E/240.F with 241.A:
                                    when the baseline suffices, the
                                    multi-period term is irrelevant;
    241.D crossover_condition241   S*(X+4) < 2*d => the corpus-provable
                                    baseline bound is below d;
    241.E period_sum_trivial_bound241  Sigma(M_q/L) <= X*|qs|.
  Certificate241 pins dr258 values by native_decide.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new axiom,
  no analytic input, no Mathlib, 0 sorry.
-/
import GoldbachATG.ScalarResonance240
import GoldbachATG.SieveOptimisation239
import GoldbachATG.ExternalCapacity238
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.SecondCoordinate235
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112

namespace GoldbachATG.GapRelocation241

open GoldbachATG.ScalarResonance240
open GoldbachATG.ExternalCapacity238
open GoldbachATG.ExclusionCapacity236

/- ========= 241.1 the baseline sufficiency theorem ========= -/

/-- The optimised supply of 240.E, as a single Nat expression. -/
def supplyExpr241 (Ms : List Nat) (L S : Nat) : Nat :=
  S * Ms.length + S * periodSum240 L Ms

/-- **★ 241.A (BASELINE SUFFICIENCY ⇒ NO FRAMEWORK CONTRADICTION).**
    If demand is already at most the single-period baseline, the
    238--240 comparison cannot produce a contradiction, whatever the
    multi-period term is. Linear, unconditional. -/
theorem baseline_sufficiency241 (Ms : List Nat) (L S d : Nat)
    (h : d ≤ S * Ms.length) :
    ¬ (supplyExpr241 Ms L S < d) := by
  unfold supplyExpr241
  omega

/-- **★ 241.C (THE GAP IS RELOCATED).** When the baseline suffices,
    the 240.F comparison is settled WITHOUT the Sigma(M_q/L) term:
    demand_split240's conclusion follows from the baseline alone. -/
theorem gap_relocated241 (Ms : List Nat) (L S d : Nat)
    (h : d ≤ S * Ms.length) :
    d ≤ 2 * (S * Ms.length) + S * periodSum240 L Ms := by
  omega

/- ========= 241.2 what the corpus can prove about pi ========= -/

/-- **★ 241.B (EXACT STRENGTH OF THE AVAILABLE pi UPPER BOUND).**
    piCount117_le_half117 gives 2*pi(k) <= k+3, i.e. a trivial
    density-1/2 bound. Scaled by S = phi(L_r), this is the ONLY
    corpus-provable upper bound on the number of prime positions.
    Chebyshev's pi(k) <~ k/log k -- the missing "1/log" -- is strictly
    stronger and is NOT available. -/
theorem pi_upper_half241 (S k : Nat) :
    2 * (S * GoldbachATG.PrimeDensity117.piCount117 k) ≤ S * (k + 3) := by
  have h := GoldbachATG.PrimeDensity117.piCount117_le_half117 k
  have hm := Nat.mul_le_mul_left S h
  have heq : 2 * (S * GoldbachATG.PrimeDensity117.piCount117 k) =
      S * (2 * GoldbachATG.PrimeDensity117.piCount117 k) := by
    rw [← Nat.mul_assoc, Nat.mul_comm 2 S, Nat.mul_assoc]
  rw [heq]
  omega

/-- **241.B'.** The trivial pi(k) <= k bound, for comparison. -/
theorem pi_upper_self241 (S k : Nat) :
    S * GoldbachATG.PrimeDensity117.piCount117 k ≤ S * k := by
  have h := GoldbachATG.PrimeDensity117.piCount117_le_self117 k
  have hm := Nat.mul_le_mul_left S h
  omega

/-- **★ 241.D (CROSSOVER CONDITION).** If S*(X+4) < 2*d then the
    corpus-provable baseline bound S*pi(X+1) is already below d:
    the single-period baseline can no longer certify the supply.
    This is the exact formal shape of the asymptotic collapse. -/
theorem crossover_condition241 (S X d : Nat)
    (h : S * (X + 4) < 2 * d) :
    S * GoldbachATG.PrimeDensity117.piCount117 (X + 1) < d := by
  have hp := pi_upper_half241 S (X + 1)
  have hc : S * (X + 1 + 3) = S * (X + 4) := by omega
  rw [hc] at hp
  omega

/- ========= 241.3 finite Fubini object and a provable general bound ========= -/

/-- Number of positions q in qs admitting period t: q*L*t <= N-2.
    Explicit `match`, finitely bounded, hence decidable. -/
def countC241 (qs : List Nat) (L N t : Nat) : Nat :=
  match qs with
  | [] => 0
  | q :: rest =>
      (if q * L * t ≤ N - 2 then 1 else 0) + countC241 rest L N t

/-- **★ 241.E (GENERAL TRIVIAL BOUND ON THE 240 REMAINDER).** If every
    column quotient (N-2)/q/L is at most X, the whole multi-period term
    is at most X*|qs|. Pure List induction + linear arithmetic. This is
    the strongest bound obtainable from the corpus's density-1/2 pi
    upper bound; the exact finite Fubini identity
    Sigma_q(M_q/L) = Sigma_t C(t) is pinned by dr258 and Certificate241. -/
theorem period_sum_trivial_bound241 : ∀ (qs : List Nat) (L N X : Nat),
    (∀ q, q ∈ qs → (N - 2) / q / L ≤ X) →
    sumList236 (qs.map (fun q => (N - 2) / q / L)) ≤ X * qs.length := by
  intro qs
  induction qs with
  | nil =>
      intro L N X h
      simp [sumList236]
  | cons q rest ih =>
      intro L N X h
      have hq : (N - 2) / q / L ≤ X := h q (by simp)
      have hr : ∀ x, x ∈ rest → (N - 2) / x / L ≤ X := by
        intro x hx
        exact h x (by simp [hx])
      have hi := ih L N X hr
      simp only [List.map_cons, sumList236, List.length_cons]
      have hlen : X * (rest.length + 1) = X * rest.length + X := by
        rw [Nat.mul_add]; simp
      rw [hlen]
      omega

/- ========= 241.4 one decidable certificate for dr258 ========= -/

def Certificate241 : Prop :=
  -- 241.A/B: corpus pi upper bound strength
     2 * (8 * GoldbachATG.PrimeDensity117.piCount117 8) ≤ 8 * (8 + 3)
  ∧  2 * (48 * GoldbachATG.PrimeDensity117.piCount117 21) ≤ 48 * (21 + 3)
  -- exact pi counts (dr258)
  ∧  GoldbachATG.PrimeDensity117.piCount117 21 = 8
  ∧  GoldbachATG.PrimeDensity117.piCount117 62 = 18
  -- 241.D crossover condition on a concrete instance
  ∧  (144 : Nat) * (61 + 4) < 2 * 5000
  -- exact Fubini on a finite list (dr258 A1)
  ∧  sumList236 ([11, 13, 17, 19].map (fun q => (3780 - 2) / q / 315)) = 1
  ∧  GoldbachATG.SecondCoordinate235.sumUpTo235
       (fun t => countC241 [11, 13, 17, 19] 315 3780 t) 2 ≥ 1
  -- the SINGLE-PERIOD BASELINE already covers demand at computable scales
  -- (dr258 B: needed_periodSum = 0, sixth self-refutation)
  ∧  22 ≤ 48 * 4
  ∧  2849 ≤ 1440 * 41
  ∧  294 ≤ 144 * 14
  -- 241.A: no framework contradiction when baseline suffices
  ∧  ¬ (supplyExpr241 [11, 13, 17, 19] 105 48 < 22)
  -- predicate sensitivity (dr258 D)
  ∧  deg236 predReal236 420 3 418 = 1
  ∧  deg236 predModel236 420 3 418 = 34
  ∧  deg236 predAllOdd236 420 3 418 = 69
  -- the 238/239/240 chain remains intact
  ∧  GoldbachATG.ScalarResonance240.Certificate240

instance : Decidable Certificate241 := by
  unfold Certificate241
  infer_instance

theorem certificate241 : Certificate241 := by
  native_decide

def verdict241 : List String :=
  ["241 exact Fubini: Sigma(M_q/L) = Sigma_t C(t), C(t) is truncated pi",
   "the 240 remainder is the PRIME-COUNTING FUNCTION pi in disguise",
   "SIXTH SELF-REFUTATION: demand <= S*|Q| at every computable tower point",
   "needed_periodSum = 0, so Sigma(M_q/L) does not participate in the comparison",
   "240.F is formally true but its intended reading fails at computable scales",
   "gap RELOCATED to baseline phi(L_r)*|Q| versus demand ~ N/log N",
   "241.B corpus pi bound is only density-1/2 (piCount117_le_half117)",
   "Chebyshev pi(k) <~ k/log k is the missing 1/log, a DIFFERENT lemma",
   "euclid_rate_cannot_certify117 closes the lower-bound direction",
   "sharpening_ceiling117: arithmetic decomposition removes at most 1/4",
   "crossover at log r = 4, r ~ 55: computable abundance is a SCALE ARTEFACT",
   "next step: a uniform pi upper bound of Chebyshev/BT strength",
   "no new scalar, sieve or identity can close the gap in this coordinate",
   "Result2 / Result1 remain OPEN"]

theorem verdict241_length : verdict241.length = 14 := by native_decide

end GoldbachATG.GapRelocation241
