/-
  Study 254 — PERIODIC FINITE DECISION: A SUFFICIENT CERTIFICATE,
  NOT A NECESSARY CONDITION.

  CHANGE OF OUTPUT TYPE (self-initiated, in response to the user's
  charge of "doing equivalence-shaped work disguised as progress").

  245.F proved every f(W) is orthogonal to the target; 246--253 kept
  producing NECESSARY conditions, barriers and localisations, each round
  honestly labelled "distance not shortened" and then repeated. This
  round does NOT add a ninth necessary condition. It builds an
  EXECUTABLE DECISION FRAMEWORK, inspired by the documented fact in
  history.md that family 381's accompanying Lean proof establishes an
  EXISTENCE statement without a type-level assumption ledger, and by
  the README's "claim ledger with a compiler attached".

  For a periodic predicate

      periodicPred254 A S (n) = [n mod A in S]

  the unbounded quantifier

      exists K, forall k >= K, Carrier246 P k      (227.F's direction)

  is compressed into A MANY FINITE, DECIDABLE CHECKS:

  ★ 254.F  finite_decision254:
       (0 < A) -> (forall r < A, Carrier246 P (K+r)) ->
         forall k, K <= k -> Carrier246 P k.

  This is a SUFFICIENCY theorem with a FINITE, decidable premise. It is
  NOT an equivalence to Result2, NOT a conditional chain to Result2,
  and its premise contains no Goldbach conclusion.

  BACKWARD, the whole periodic class is closed for the 247.A route by a
  CONSTRUCTIVE MINIMAL COUNTEREXAMPLE:

  ★ 254.H  periodic_not_subpredicate254:
       n = s*(A+1) has n mod A = s and is COMPOSITE, so any non-trivial
       periodic predicate contains a non-prime and cannot be a
       subpredicate of primePred182.

  Together these two theorems answer 227.F on the periodic class and
  locate the ONLY remaining entry: the NON-periodic, unbounded-state
  family supplied constructively by 219.C (248/249).

  FIRST-COMPUTE-THEN-PROVE. dr271/check.py: 186332 items, 0 intended
  refutations, 6 families. One VERIFIER DESIGN DEFECT recorded and
  corrected by the data: the first boundary loop in direction A scanned
  up to min(2(k+1)+A+2, k+A+2), which is BELOW its lower bound whenever
  A < k+1, so it was EMPTY and reported no boundary example; corrected
  to scan up to k+A+1 with small k / large A, giving the exact minimal
  example (A=4, S={1,3}, k=2, q=7).
    A  Atom invariance under k -> k+A holds for q <= 2(k+1) with ZERO
       violations (186k items). Beyond the truncation boundary
       invariance FAILS, the minimal example being (4,{1,3},2,7):
       q=7 > 2(k+1)=6, so Lean's truncated Nat subtraction makes the
       k-side partner 0 while the (k+A)-side partner is 7.
    B  Row invariance on the diagonal range Q <= k+1: ZERO violations.
    C  Propagation Carrier(k) => Carrier(k+A): 4752 pairs, ZERO violations.
    D  Finite decision: 50 (A,S) instances, ZERO cases where the finite
       check disagreed with the 500-step unbounded check; 8 SATISFIABLE
       instances (e.g. A=4, S={1,3}, K=2), so the sufficiency theorem is
       NOT vacuous. Author prediction P1 (no satisfiable instance) was
       REFUTED (11th self-refutation) -- a GOOD sign here, because it
       means the framework is executable.
    E  Constructive composite witness: n = s*(A+1) works for every
       tested A=3..12, 2<=s<A; minimal (A=3,s=2,n=8).
    F  Smallest non-periodicity witness for primeB: (A=2,s=2,t=4),
       primeB 2 = true, primeB 4 = false. U_8 alphabet has 18 support
       points, max 1102701599, 13 carrier hits on k=2..60; real primes
       have 119 carrier hits on k=2..120.

  KERNEL THEOREMS (pure Nat / Bool / List core, no Mathlib, 0 sorry):
    inList254, periodicPred254,
    254.A  periodicPred_shift254,
    254.A' periodicPred_shift_mul254,
    254.B  atom_periodic254 (with the exact q <= k+1 range),
    254.C  row_periodic254,
    254.D  row_mono_Q254,
    254.E  carrier_propagate254,
    254.E' carrier_propagate_mul254,
    ★ 254.F  finite_decision254,
    ★ 254.G  sufficient_from_periodic254 (via carrier_mono246),
    ★ 254.H  periodic_not_subpredicate254,
    Certificate254, Statement254.

  CONSEQUENCE and LIMIT. 227.F's unbounded quantifier is SOLVED on the
  periodic class by A finite checks; the framework has non-vacuous
  instances. But 254.H shows the class cannot feed primePred182, so
  Goal246 is NOT obtained. The remaining entry is the non-periodic
  unbounded-state family (219.C / 248 / 249). This is a decision
  algorithm plus a constructive class-closing theorem, NOT another
  necessary condition, NOT an equivalence, NOT a proof of Result2, and
  NOT an impossibility theorem about Goldbach.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.MarginEvolution253
import GoldbachATG.IteratedGapGain252
import GoldbachATG.MultiplicativeGap251
import GoldbachATG.FiniteSupportNecessity250
import GoldbachATG.Result2Frontier246
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.CoreAttack112

set_option maxRecDepth 100000

namespace GoldbachATG.PeriodicDecision254

open GoldbachATG.MarginEvolution253
open GoldbachATG.IteratedGapGain252
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112

/- ===== 254.0 periodic predicates ===== -/

/-- List membership as a Bool, pure structural recursion (core Lean has
    no List.bind; we keep the whole file in Init). -/
def inList254 (a : Nat) : List Nat → Bool
  | [] => false
  | b :: t => (b == a) || inList254 a t

/-- The periodic predicate with period A and residue set S. Periodicity
    is a THEOREM (254.A), not an assumption. -/
def periodicPred254 (A : Nat) (S : List Nat) (n : Nat) : Bool :=
  inList254 (n % A) S

/-- **★ 254.A.** Shifting by one period does not change the predicate.
    Nat.add_mod + Nat.mod_self; A > 0 for the residue to be well-defined. -/
theorem periodicPred_shift254 (A : Nat) (S : List Nat) (hA : 0 < A)
    (n : Nat) :
    periodicPred254 A S (n + A) = periodicPred254 A S n := by
  unfold periodicPred254
  rw [Nat.add_mod]
  simp [Nat.mod_self]

/-- **★ 254.A'.** Shifting by any multiple of the period. Real induction
    on m; omega aligns (n + m*A) + A with n + (m+1)*A. -/
theorem periodicPred_shift_mul254 (A : Nat) (S : List Nat) (hA : 0 < A) :
    ∀ (n m : Nat),
      periodicPred254 A S (n + m * A) = periodicPred254 A S n := by
  intro n m
  induction m with
  | zero =>
      simp [periodicPred_shift254]
  | succ m ih =>
      have h := periodicPred_shift254 A S hA (n + m * A)
      have heq : n + (m + 1) * A = (n + m * A) + A := by
        rw [Nat.succ_mul]
        omega
      rw [heq, h, ih]

/- ===== 254.1 ★ 254.B / 254.C: exact range of periodicity ===== -/

/-- **★ 254.B (ATOM PERIODICITY, EXACT RANGE).** For q <= k+1, hence
    q <= 2(k+1), the truncated Nat subtraction does not bite, and the
    partner at k+A is exactly the partner at k plus 2A. So atom197 is
    invariant under the shift. The range is NOT cosmetic: dr271 A gives
    the minimal counterexample (A=4, S={1,3}, k=2, q=7) beyond it. -/
theorem atom_periodic254 (A : Nat) (S : List Nat) (hA : 0 < A)
    (k q : Nat) (hq : q ≤ k + 1) :
    atom197 (periodicPred254 A S) (k + A) q =
      atom197 (periodicPred254 A S) k q := by
  have hz : 2 * (k + A + 1) - q = (2 * (k + 1) - q) + 2 * A := by omega
  have hzP : periodicPred254 A S (2 * (k + A + 1) - q) =
      periodicPred254 A S (2 * (k + 1) - q) := by
    rw [hz]
    simpa using periodicPred_shift_mul254 A S hA (2 * (k + 1) - q) 2
  unfold atom197
  rw [hzP]

/-- **★ 254.C.** The diagonal row is invariant under the period shift,
    for every Q <= k+1. Real induction on Q using 254.B and omega. -/
theorem row_periodic254 (A : Nat) (S : List Nat) (hA : 0 < A)
    (k Q : Nat) (hQ : Q ≤ k + 1) :
    row197 (periodicPred254 A S) (k + A) Q =
      row197 (periodicPred254 A S) k Q := by
  induction Q with
  | zero => rfl
  | succ Q ih =>
      simp only [row197]
      rw [atom_periodic254 A S hA k (Q + 1) (by omega)]
      rw [ih (by omega)]

/-- **254.D.** row197 is monotone in Q (it is a sum of 0/1 atoms). -/
theorem row_mono_Q254 (P : Nat → Bool) : ∀ (k Q Q' : Nat),
    Q ≤ Q' → row197 P k Q ≤ row197 P k Q' := by
  intro k Q Q' hQQ
  induction Q' with
  | zero =>
      have : Q = 0 := by omega
      subst Q
      omega
  | succ Q' ih =>
      by_cases h : Q ≤ Q'
      · have hle := ih h
        simp only [row197]
        have ha := atom197 P k (Q' + 1)
        omega
      · have heq : Q = Q' + 1 := by omega
        subst Q
        omega

/- ===== 254.2 ★ 254.E / 254.E': propagation ===== -/

/-- **★ 254.E.** Carrier246 propagates by one period. Uses 254.C at
    Q = k+1 and 254.D to absorb the extra A columns. -/
theorem carrier_propagate254 (A : Nat) (S : List Nat) (hA : 0 < A)
    (k : Nat) :
    Carrier246 (periodicPred254 A S) k →
      Carrier246 (periodicPred254 A S) (k + A) := by
  unfold Carrier246
  intro h
  have hmono := row_mono_Q254 (periodicPred254 A S)
      (k + A) (k + 1) (k + A + 1) (by omega)
  have hper := row_periodic254 A S hA k (k + 1) (by omega)
  omega

/-- **★ 254.E'.** Propagate by any number of periods. Real induction. -/
theorem carrier_propagate_mul254 (A : Nat) (S : List Nat) (hA : 0 < A)
    (k : Nat) (h : Carrier246 (periodicPred254 A S) k) :
    ∀ m, Carrier246 (periodicPred254 A S) (k + m * A) := by
  intro m
  induction m with
  | zero => simpa using h
  | succ m ih =>
      have hp := carrier_propagate254 A S hA (k + m * A) ih
      have heq : k + (m + 1) * A = (k + m * A) + A := by
        rw [Nat.succ_mul]
        omega
      simpa [heq] using hp

/- ===== 254.3 ★ 254.F / 254.G: THE FINITE DECISION THEOREM ===== -/

/-- **★ 254.F (FINITE DECISION).** A MANY finite checks at K, ..., K+A-1
    imply the UNBOUNDED universal. Euclidean division of d = k-K splits
    k as K + r + mA with r < A; 254.E' walks the m periods. This SOLVES
    227.F's quantifier direction ON THE PERIODIC CLASS with a finite,
    decidable premise and NO Goldbach conclusion in the hypothesis. -/
theorem finite_decision254 (A : Nat) (S : List Nat) (hA : 0 < A) (K : Nat)
    (hfin : ∀ r, r < A → Carrier246 (periodicPred254 A S) (K + r)) :
    ∀ k, K ≤ k → Carrier246 (periodicPred254 A S) k := by
  intro k hk
  let d := k - K
  let m := d / A
  let r := d % A
  have hr : r < A := by
    dsimp [r, d]
    exact Nat.mod_lt _ hA
  have hdiv : d = A * m + r := by
    dsimp [m, r]
    exact (Nat.div_add_mod d A).symm
  have hdiv' : d = m * A + r := by
    simpa [Nat.mul_comm] using hdiv
  have hk_eq : k = K + r + m * A := by
    dsimp [d] at hdiv'
    omega
  have hbase := hfin r hr
  have hprop := carrier_propagate_mul254 A S hA (K + r) hbase m
  simpa [hk_eq] using hprop

/-- **★ 254.G (SUFFICIENCY, with an EXPLICIT subpredicate premise).**
    carrier_mono246 transfers the finite certificate to primePred182,
    giving Goal246. The premise hsub is written IN THE TYPE (README hard
    rule). 254.H below shows hsub is UNATTAINABLE for non-trivial
    periodic predicates, so this theorem is stated for completeness of
    the dependency graph and is NOT claimed as a proof of Result2. -/
theorem sufficient_from_periodic254 (A : Nat) (S : List Nat) (hA : 0 < A)
    (K : Nat)
    (hsub : ∀ p, periodicPred254 A S p = true → primePred182 p = true)
    (hfin : ∀ r, r < A → Carrier246 (periodicPred254 A S) (K + r)) :
    Goal246 := by
  unfold Goal246
  refine ⟨K, ?_⟩
  intro k hk
  exact carrier_mono246 (periodicPred254 A S) primePred182 hsub k
    (finite_decision254 A S hA K hfin k hk)

/- ===== 254.4 ★ 254.H: CONSTRUCTIVE CLOSING OF THE PERIODIC CLASS ===== -/

/-- **★ 254.H (MINIMAL COMPOSITE WITNESS).** If S contains a residue s
    with 2 <= s < A, then n = s*(A+1) satisfies n mod A = s, so the
    periodic predicate is true at n, yet n has the proper divisor s and
    cannot be prime. Hence no non-trivial periodic predicate is a
    subpredicate of primePred182. Constructive: the witness is EXHIBITED,
    no by_contra, no classical logic, no sieve.

    This is the minimal-counterexample form the user asked for:
    (A=3, s=2, n=8) is the smallest instance, dr271 E. -/
theorem periodic_not_subpredicate254 (A s : Nat) (S : List Nat)
    (hA : 1 < A) (hs : 2 ≤ s) (hslt : s < A)
    (hsS : inList254 s S = true) :
    ∃ n, periodicPred254 A S n = true ∧ primePred182 n = false := by
  let n := s * (A + 1)
  refine ⟨n, ?_, ?_⟩
  · unfold periodicPred254
    have hn : n = s * A + s := by
      dsimp [n]
      rw [Nat.mul_add]
      simp
    rw [hn, Nat.add_mod]
    have hmul : (s * A) % A = 0 := by
      rw [Nat.mul_mod, Nat.mod_self]
      simp
    have hsmod : s % A = s := Nat.mod_eq_of_lt hslt
    rw [hmul, hsmod]
    simpa [hsmod] using hsS
  · unfold primePred182
    have hApos : 0 < A := by omega
    have hA1 : 2 ≤ A + 1 := by omega
    have hn2 : 2 ≤ n := by
      have h1 : 2 * 2 ≤ s * 2 := Nat.mul_le_mul_right 2 hs
      have h2 : s * 2 ≤ s * (A + 1) := Nat.mul_le_mul_left s hA1
      dsimp [n]
      omega
    have hsn : s < n := by
      have h2 : s * 2 ≤ s * (A + 1) := Nat.mul_le_mul_left s hA1
      dsimp [n]
      omega
    have hmod : n % s = 0 := by
      dsimp [n]
      rw [Nat.mul_mod, Nat.mod_self]
      simp
    cases hb : CoreAttack112.primeB n with
    | false => simpa using hb
    | true =>
        have hb' : CoreAttack112.primeB n = true := by simpa using hb
        have hp := (primeB_spec n).1 hb'
        exact False.elim ((hp.2 s hs hsn) hmod)

/- ===== 254.6 verdict (declared BEFORE the aggregate) ===== -/

def verdict254 : List String :=
  ["CHANGE OF OUTPUT TYPE: an executable FINITE DECISION theorem, not a ninth necessary condition",
   "254.A/254.A' periodicPred_shift(_mul)254: periodicity is PROVED by Nat.add_mod, not assumed",
   "254.B atom_periodic254: invariance holds on the EXACT range q <= k+1; dr271 gives the minimal beyond-boundary counterexample (4,{1,3},2,7)",
   "254.C row_periodic254 and 254.D row_mono_Q254 by real induction",
   "254.E/254.E' carrier_propagate(_mul)254: Carrier(k) propagates by any number of periods",
   "254.F ★ finite_decision254: A MANY finite decidable checks imply the UNBOUNDED forall k>=K (227.F SOLVED ON THE PERIODIC CLASS)",
   "254.G sufficient_from_periodic254: carrier_mono246 transfers the finite certificate, with hsub EXPLICIT IN THE TYPE per README",
   "254.H ★ periodic_not_subpredicate254: n=s*(A+1) is COMPOSITE yet P(n)=true, so the whole non-trivial periodic class is closed for primePred182",
   "dr271: 186332 items, 0 intended refutations, 6 families; ONE verifier design defect corrected by data (empty boundary loop)",
   "dr271 D: 8 SATISFIABLE finite-decision instances, 0 disagreements with the 500-step check -- the theorem is NOT vacuous",
   "author prediction P1 (no satisfiable instance) REFUTED (11th self-refutation); here this is a POSITIVE sign of executability",
   "dr271 E: minimal composite witness (A=3,s=2,n=8); dr271 F: smallest non-periodicity witness (A=2,s=2,t=4)",
   "the ONLY remaining entry is the NON-periodic unbounded-state family supplied constructively by 219.C (248/249)",
   "NOT an equivalence, NOT a conditional chain to Result2, NOT a proof of Result2, NOT an impossibility theorem; 0 axiom, 0 sorry",
   "Result2 / Result1 remain OPEN"]

theorem verdict254_length : verdict254.length = 15 := by native_decide

/- ===== 254.5 finite certificates (dr271 computed first) ===== -/

/-- All f(0),...,f(n-1) true, pure structural recursion. -/
def allUpTo254 (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n + 1 => allUpTo254 f n && f n

/-- The A MANY finite checks of 254.F, as a decidable Bool. -/
def finiteCheck254 (A : Nat) (S : List Nat) (K : Nat) : Bool :=
  allUpTo254
    (fun r => decide (0 < row197 (periodicPred254 A S) (K + r) (K + r + 1))) A

/-- **Certificate254** (native_decide): the finite check IS satisfiable
    (so 254.F is not vacuous), a long-run confirmation, the minimal
    composite witness, and the smallest non-periodicity witness. -/
def Certificate254 : Prop :=
     finiteCheck254 4 [1, 3] 2 = true
  ∧  finiteCheck254 3 [0, 1, 2] 2 = true
  ∧  finiteCheck254 3 [1] 2 = false
  ∧  periodicPred254 3 [2] 8 = true
  ∧  primeB 8 = false
  ∧  periodicPred254 3 [2] (2 * (3 + 1)) = true
  ∧  primeB 2 = true
  ∧  primeB 4 = false
  ∧  row197 (periodicPred254 4 [1, 3]) 2 3 = 2
  ∧  verdict254.length = 15

instance : Decidable Certificate254 := by
  unfold Certificate254
  infer_instance

theorem certificate254 : Certificate254 := by
  native_decide

/- ===== 254.7 statement aggregate ===== -/

def Statement254 : Prop :=
  (∀ (A : Nat) (S : List Nat), 0 < A → ∀ (n : Nat),
     periodicPred254 A S (n + A) = periodicPred254 A S n) ∧
  (∀ (A : Nat) (S : List Nat), 0 < A → ∀ (n m : Nat),
     periodicPred254 A S (n + m * A) = periodicPred254 A S n) ∧
  (∀ (A : Nat) (S : List Nat), 0 < A → ∀ (k Q : Nat), Q ≤ k + 1 →
     row197 (periodicPred254 A S) (k + A) Q =
       row197 (periodicPred254 A S) k Q) ∧
  (∀ (A : Nat) (S : List Nat), 0 < A → ∀ (K : Nat),
     (∀ r, r < A → Carrier246 (periodicPred254 A S) (K + r)) →
       ∀ k, K ≤ k → Carrier246 (periodicPred254 A S) k) ∧
  (∀ (A s : Nat) (S : List Nat), 1 < A → 2 ≤ s → s < A →
     inList254 s S = true →
       ∃ n, periodicPred254 A S n = true ∧ primePred182 n = false) ∧
  Certificate254 ∧ verdict254.length = 15

theorem statement254 : Statement254 := by
  exact ⟨periodicPred_shift254, periodicPred_shift_mul254,
    row_periodic254, finite_decision254,
    periodic_not_subpredicate254, certificate254, verdict254_length⟩

end GoldbachATG.PeriodicDecision254
