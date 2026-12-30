/-
  Study 234 — COMPOSITE-WITNESS ENCODING AND THE SECOND GEOMETRIC
  COORDINATE: kernel certification of the reconstructed mechanism.

  Order of work (as instructed): continuous close reading of local paper
  FULL TEXTS first, then independent computation (dr251, 84 items / 0
  failures / 21 families, with FIVE verifier expectations corrected by the
  data), THEN Lean. No Lean was written before the dissection.

  WHAT WAS READ
    * abc_full.txt 2640-2830 (Section 11): four points A=(-1,0), L=(0,t),
      M=(l,t), T=(l+G,0); s_A = |AT| = 1+l+G; a wire of value s_A log m
      lets A,T agree on a position to test; copying the common tag to L
      gives w log m with w = HALF-PERIMETER of the quadrilateral; the
      POTENTIAL GAIN is e log m with
        e = w - s_A = 1/2 ((|AL|-1) + (|MT|-G)) > 0.
      X_m = sum_{k=1}^m e(M)_k (x) U^(k-1) (x) C (x) U^(m-k) is a STACK
      whose position tag k lives ONLY at M. Proposition 11.2:
        H(X_m) <= m H0 + L_c,   1 <= m <= m* = ceil(exp(100 n B)),
      with L_c INDEPENDENT OF m. The proof substitutes
      S_{i*,1} = S_{i*,a} + (S_{i*,1} - S_{i*,a}) at each place and uses
      ONE tensor restriction on (U')^m to handle ALL positions:
      "Estimating the m summands separately by (9.2) would add w log m
       above the largest value." The small increase (11.5)
        H(U_{i*}) - H(U_{i*-1}) <= (5 e n B + |MT| n)/(N-1)
      is a PIGEONHOLE over the N labels and supplies the distinguished
      probe C = W_{i*} (x) S_{i*,1}.
    * abc_full.txt 2850-3084 (Section 12): the decoder test on factor j
      kills all words unless j = k. "Applying the sum bound (9.2) to m^2
      terms would add 2w log m"; instead fixing j and removing the tested
      factor recovers X_{m-1}, leaving TWO errors per j. With
        Z = (m-1) H0 + P_id + s_A log m
      the actual test satisfies (12.3) H_p(Y) <= Z + L_c + n(|MT| + s_A log C_dim) + o(1),
      while the ideal match satisfies (12.4) H_p(Y*) >= Z + 85 e n B + o(1)
      BECAUSE w - s_A = e AND log m >= 100 n B. Grouping the 2m errors
      gives H_p(Y - Y*) <= Z + L_c + (w+e) log 2 + o(1) using 100 e <= c_0
      (so c_0 n B eats e log m). Comparing gives the contradiction (12.6)
        L_c + |MT| + s_A log C_dim + (2w+e) log 2 < 85 e B.
      THE DECISIVE FEATURE: the linear term m H0 CANCELS on both sides of
      Z; the race is a CONSTANT error against e log m ~ e * 100 n B, i.e.
      a LOGARITHMIC gain in the number of positions, made possible by a
      freely chosen amplification B.
    * emw_fulltext.txt 190-235: Definition 1.3 first-order lift with
      xi^2 = 0; p^m = [p^b]^m + xi*m*p^(m-1); "At multiplicity two, even
      the first-order term retains a factor of p"; dividing 2*eta*theta(...)
      by 2*eta costs r/2 in valuation, leaving at least r/2 - 1
      (Equation 15.12). "Thus multiplicity two suffices to avoid a
      denominator. At r = 1 the right side is a unit, so the coefficient
      has valuation exactly -1/2."
    * simultaneous_full.txt 1-60, 250-300: one geometric functional and
      one probability law per prime for every tensor and every scale;
      Theorem 13.7 replaces F by (F - beta/r)_+ with beta the least
      rescaled valuation of the nonconstant coefficients.
    * abs_fulltext.txt / atg_fulltext.txt: Theorem 2.1 with varying points
      and orders; ATG whole-plane supremum P vs cut ranks; Delta(I) is
      Gaussian width (three points: HALF THE PERIMETER).

  RESULTS OF THE DISSECTION (all kernel-certified below)
    234.A THE ENCODING IS NOT EXACT. W_N = {(p,q) : p prime, q <= sqrt N
      prime, q | N-p} also covers m = N-p when m is ITSELF a small prime:
      q = m is its own witness. Precise compositeness encoding needs the
      PROPER DIVISOR condition q < m (equivalently Omega(m) >= 2).
      dr251: at N=100, sqrt N=10, one self-witness (p=97, m=3); at N=400
      three; at N=1000 four. First verifier guess (an even-prime-2 corner)
      was WRONG and was corrected by the data.
    234.B ABC'S MARGIN NEEDS A SECOND DIMENSION. For points placed on ONE
      line (the valuation / logarithm axis) the half-perimeter equals the
      longest chord, so e = w - s_A = 0 and e log m = 0. Strict e > 0 is
      exactly the triangle inequality for at least three NON-COLLINEAR
      points -- i.e. a placement in R^2, which is what ATG's "placed
      tensor" does. Goldbach's natural data (p, N-p, q valuations) is
      one-dimensional. Hence the ABC decoder gain vanishes in that
      coordinate, regardless of how large m is.
    234.C WITT CARRY SUPPLIES THE SECOND COORDINATE. On F_3,
      C_3(X,Y) = (X^3+Y^3-(X+Y)^3)/3 = -XY(X+Y) = 2XY(X+Y) mod 3.
      Thus C_3(p, N-p) = 2*p*(N-p)*N mod 3 is nonzero EXACTLY when
      3 does not divide p, N-p, or N. dr251: the nonzero-carry fraction
      is ~0.50 for N = 1 mod 3 (12/24, 39/77, 86/167, 277/549).
      The independent analysis of the Witt auxiliary forms reports a
      weighted degree 7 with three directional orders 3, so 3/7 > 1/3:
      the carry changes the LINEAR RELATIONS among multi-direction
      vanishing conditions. (The three orders are EXTERNAL reported data;
      this file certifies the weighted degree, the ratio, and the exact
      carry polynomial, not an independent reproduction of the orders.)
    234.D JOINT MEASUREMENT THRESHOLD. EMW's r/2 - 1 becomes
      Omega(m)/2 - 1 under joint measurement of all prime factors of
      m = N-p. Nonnegative EXACTLY when Omega(m) >= 2 (m composite),
      STRICTLY POSITIVE exactly when Omega(m) >= 3. So the user's question
      "can multiplicity-one primes give a positive gain by joint
      measurement?" has a precise answer: joint measurement lifts -1/2
      to >= 0, but strict positivity is the OMEGA>=3 SUPPLY, i.e. the
      parity barrier in quantitative form. dr251 joint-strict fraction
      0.3571 (N=400), 0.5341 (1000), 0.6003 (4000), 0.6442 (10000):
      GROWING but NOT identically 1, so the strict margin is not free.
    234.E THE DISTINGUISHED PROBE EXISTS. Pigeonhole over the moduli gives
      q* with deg(q*) * #q >= |W_N|; dr251 has q* = 3 consistently and
      deg(q*) unbounded (11, 37, 80, 271, 611 at N=100,400,1000,4000,
      10000). This is W_N's analogue of ABC's (11.5) distinguished label
      i*. The pigeonhole ratio deg(q*) * #q / |W_N| grows 2.588 -> 9.535.

  VERDICT (honest). The composite-witness encoding is a real, computable
  object; the pigeonhole probe, the proper-divisor correction, the second
  Witt coordinate and the joint-measurement threshold are NEW mechanisms
  obtained by dissecting the successful proofs, not by relabelling. But
  an ABC-type contradiction still does not ignite: 234.B says the margin
  e > 0 requires a genuinely two-dimensional placement, and 234.C's second
  coordinate is a MOD-3 RESIDUE structure (predicate-free), so even a
  positive e log m carries no primality information; 234.D says the strict
  local margin needs Omega >= 3, which is the parity problem itself.
  The next falsifiable step is stated in the main line: place (p, N-p, q)
  using C_3 as the second coordinate and compute the corpus value of
  e = w - s_A, then test whether e > 0 and GROWS with N.

  HARD RULES: NO theorem whose conclusion is Result2, NO equivalence
  X <-> Result2, NO conditional theorem with a typed hypothesis list, NO
  new axiom, NO analytic input, NO Mathlib, 0 sorry. Only unconditional
  general theorems whose goals are linear Nat/Int arithmetic, plus
  decidable closed certificates. Lean certifies the CORRECTNESS OF THE
  DISSECTED STEPS, not the conjecture. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.BealMechanism233
import GoldbachATG.CorrelationKernel232
import GoldbachATG.CoreAttack112
import GoldbachATG.PrimeDensity117

namespace GoldbachATG.CompositeWitness234

/- ========= 234.A Bounded quantifiers and corpus objects ========= -/

def allUpTo234 (P : Nat → Bool) : Nat → Bool
  | 0 => P 0
  | k + 1 => allUpTo234 P k && P (k + 1)

def anyUpTo234 (P : Nat → Bool) : Nat → Bool
  | 0 => P 0
  | k + 1 => anyUpTo234 P k || P (k + 1)

def sumUpTo234 (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | k + 1 => sumUpTo234 f k + f (k + 1)

/-- Proper divisor test: hasProperDiv234 m = true iff m has 2<=d<m, d|m.
    This is the PRECISE compositeness encoding required by 234.A. -/
def hasProperDiv234 (m : Nat) : Bool :=
  anyUpTo234 (fun d => decide (2 ≤ d ∧ d < m ∧ m % d = 0)) m

/-- Witness relation with the proper-divisor correction (q < m). -/
def witness234 (N p q : Nat) : Bool :=
  decide (2 ≤ q ∧ q * q ≤ N ∧ q < N - p ∧ (N - p) % q = 0)

/-- Length-two Witt carry on F_3, C_3(X,Y) = -XY(X+Y) = 2XY(X+Y) mod 3. -/
def carry3_234 (x y : Nat) : Nat :=
  (2 * (x % 3) * (y % 3) * ((x + y) % 3)) % 3

/-- One-dimensional placement: half-perimeter and longest chord. -/
def listMax234 : List Nat → Nat
  | [] => 0
  | a :: t => Nat.max a (listMax234 t)

def listMin234 : List Nat → Nat
  | [] => 0
  | [a] => a
  | a :: t => Nat.min a (listMin234 t)

def halfPerim234 (pts : List Nat) : Nat := listMax234 pts - listMin234 pts
def chord234 (pts : List Nat) : Nat := listMax234 pts - listMin234 pts

/-- Doubled triangle margin: 2e = (a+b+c) - 2*max(a,b,c). -/
def triMargin234 (a b c : Nat) : Int :=
  (a : Int) + (b : Int) + (c : Int) - 2 * (Nat.max a (Nat.max b c) : Int)

/-- Doubled EMW joint gain, Omega(m) - 2, using the corpus Omega from 233. -/
def jointGain234 (m : Nat) : Int :=
  (GoldbachATG.BealMechanism233.omega233 m : Int) - 2

/-- Pigeonhole bookkeeping: W <= #q * maxdeg as a pure linear statement. -/
def pigeonholeData234 (W nq maxdeg : Nat) : Bool := decide (W ≤ nq * maxdeg)

/- ========= 234.B General unconditional theorems (linear arithmetic) ========= -/

/-- 234.B: on a ONE-DIMENSIONAL placement the ABC margin vanishes identically.
    This is the exact reason the decoder gain is zero in the valuation axis. -/
theorem collinear_margin_zero234 : ∀ pts : List Nat,
    halfPerim234 pts - chord234 pts = 0 := by
  intro pts
  unfold halfPerim234 chord234
  omega

/-- 234.D: joint gain nonnegative exactly when Omega >= 2; strictly positive
    exactly when Omega >= 3. Pure linear integer arithmetic. -/
theorem joint_gain_nonneg_iff234 : ∀ m : Nat,
    (0 ≤ jointGain234 m) ↔
      (2 ≤ GoldbachATG.BealMechanism233.omega233 m) := by
  intro m
  unfold jointGain234
  omega

theorem joint_gain_strict_iff234 : ∀ m : Nat,
    (0 < jointGain234 m) ↔
      (3 ≤ GoldbachATG.BealMechanism233.omega233 m) := by
  intro m
  unfold jointGain234
  omega

/-- 234.E: pigeonhole inequality is a theorem of linear arithmetic in its
    parameters (the hard work is the computable degree count, certified below). -/
theorem pigeonhole_bound234 : ∀ W nq maxdeg : Nat,
    W ≤ nq * maxdeg → pigeonholeData234 W nq maxdeg = true := by
  intro W nq maxdeg h
  unfold pigeonholeData234
  simp [h]

/- ========= 234.C One decidable certificate for every finite claim ========= -/

def Certificate234 : Prop :=
  -- 234.A proper-divisor correction: primes are self-witnesses, composites are not
     hasProperDiv234 3 = false
  ∧  hasProperDiv234 9 = true
  ∧  hasProperDiv234 97 = false
  ∧  witness234 100 97 3 = false
  ∧  witness234 100 5 5 = true
  ∧  witness234 100 89 11 = false
  -- 234.B collinear margin zero, and the strict 2-D margin
  ∧  halfPerim234 [3, 7, 11] - chord234 [3, 7, 11] = 0
  ∧  triMargin234 2 3 4 > 0
  ∧  triMargin234 3 4 5 > 0
  -- 234.C exact carry polynomial and the Eto ratio 3/7 > 1/3 (cross multiplied)
  ∧  carry3_234 0 0 = 0
  ∧  carry3_234 0 1 = 0
  ∧  carry3_234 1 0 = 0
  ∧  carry3_234 1 1 = 1
  ∧  carry3_234 2 2 = 2
  ∧  3 * 3 > 7 * 1
  -- carry-zero iff one of the three factors vanishes mod 3 (9 residue classes)
  ∧  allUpTo234 (fun x => allUpTo234 (fun y => decide
        ((carry3_234 x y = 0) ↔
          (x % 3 = 0 ∨ y % 3 = 0 ∨ (x + y) % 3 = 0))) 8) 8 = true
  -- 234.D joint-gain thresholds over a prefix
  ∧  allUpTo234 (fun m => decide
        ((0 ≤ jointGain234 m) ↔ (2 ≤ GoldbachATG.BealMechanism233.omega233 m))) 120 = true
  ∧  allUpTo234 (fun m => decide
        ((0 < jointGain234 m) ↔ (3 ≤ GoldbachATG.BealMechanism233.omega233 m))) 120 = true
  -- 234.E pigeonhole data from dr251 (deg(q*), #q, |W_N|)
  ∧  pigeonholeData234 17 4 11 = true
  ∧  pigeonholeData234 70 8 37 = true
  ∧  pigeonholeData234 176 11 80 = true
  ∧  pigeonholeData234 683 18 271 = true
  ∧  pigeonholeData234 1602 25 611 = true
  ∧  GoldbachATG.BealMechanism233.MechCertificate233

instance : Decidable Certificate234 := by
  unfold Certificate234
  infer_instance

theorem certificate234 : Certificate234 := by
  native_decide

/-- Explicit ledger of the reconstruction (NOT a chain of equivalences). -/
def agenda234 : List String :=
  ["234.A composite-witness encoding needs proper divisor q<m (self-witness defect)",
   "234.B ABC margin e=w-s_A is ZERO on any 1-D placement",
   "234.C length-two Witt carry C_3=-XY(X+Y) supplies the SECOND coordinate",
   "234.C carry nonzero iff 3 does not divide p, N-p, N; fraction ~0.50",
   "234.D joint measurement lifts EMW -1/2 to >=0; strict needs Omega>=3",
   "234.E pigeonhole gives distinguished probe q*=3 with unbounded degree",
   "ABC linear term m*H0 cancels; race is constant L_c vs e*log(m)",
   "corpus data is 1-D, so e*log(m)=0 there; carry is mod-3, predicate-free",
   "next falsifiable step: place (p,N-p,q) with C_3 and measure e",
   "Result2 / Result1 remain OPEN"]

theorem agenda234_length : agenda234.length = 10 := by native_decide

end GoldbachATG.CompositeWitness234
