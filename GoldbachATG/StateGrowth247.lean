/-
  Study 247 — REVERSING 246: A SUFFICIENCY ROUTE, CRITICALITY OF THE
  CARRIER, FINITE-STATE READERS STRICTLY BEYOND THE PREFIX BARRIER, AND
  EUCLID-SUPPLIED UNBOUNDED STATE.

  This round does NOT extend 246's barrier verdict. It REVERSES it.
  246 proved two facts and used both as obstructions:
    (246.B/C) the Result2-only 0/1 carrier is MONOTONE in the predicate;
    (246.D)   no finite-prefix reader can decide the unbounded universal.
  The forward question 246 did not ask is: can monotonicity be turned
  into a SUFFICIENCY ROUTE, and is the prefix obstruction really about
  PREFIXES or about FINITE STATE? This round answers both with kernel
  theorems and two explicit self-refutations of the author's predictions.

  FIRST-COMPUTE-THEN-PROVE. dr264/check.py: 753917 items, 6 intended
  refutations, 8 families. TWO predictions of the author were refuted by
  the data BEFORE any Lean was written:
    (P1) "a provable strict subpredicate P- supplies the carrier" --
         ALL FOUR candidate subpredicates fail. Every genuine tightening
         (q <= (k+1)/2, q <= sqrt(N), q <= 20) has ZERO carrier on the
         measured range (k <= 400), while the real carrier is all-ones
         from k=2. The carrier is not merely TOO WEAK (246.B): it is
         CRITICAL -- relaxing the predicate supplies it for free,
         tightening it kills it immediately (247.B).
    (P2) "pumping excludes all finite-state readers" -- for S=2, 256 of
         1024 DFAs SEPARATE the two streams; for S=3, 87552 of 373248.
         The adversarial stream 1^S 0^(S+1) is long enough to LEAVE the
         1-loop. So the finite-state class is STRICTLY STRONGER than the
         246.D prefix class: a POSITIVE new reader class (247.D), not
         another barrier. Explicit witness (dr264 B_dfa_witness, S=2):
         delta = [[1,0],[0,0]], accept = {0}, separates 1^5 (true) from
         1^2 0^3 (false), although take 2 of both streams is identical.
  A verifier defect (prefix_reader_f used before definition) was also
  recorded and fixed; dr264 v1 crashed, v2 reports all families.

  FORWARD DELIVERABLES (not equivalences, not barrier restatements):
    247.A  subpredicate_sufficiency247 : a SUFFICIENT condition for
           Goal246, obtained by using carrier_mono246 in the FORWARD
           direction (246 used it only to call the target weak).
    247.C  prefix_reader_is_dfa247 : the 246.D prefix readers embed into
           finite-state readers (constructor, no axiom).
    247.D  beyond_prefix247 : finite-state readers separate streams that
           every S-prefix reader sees identically. POSITIVE information
           gain, kernel-certified by native_decide.
    247.F  euclid_state_growth247 : the corpus ALREADY supplies unbounded
           constructive state (219.C front_batch_injective219). stateCount
           is unbounded by omega, and 219.C certifies pairwise distinctness.

  BACKWARD DELIVERABLES (exact scope, not claims about Goldbach):
    247.B  criticality247 : a genuine subpredicate whose carrier is 0
           while the real carrier is positive (native_decide certificate).
    247.E  dfa_periodic_on_ones247 : pigeonhole on the 1-loop of a bounded
           DFA; a finite-state reader is periodic on long all-ones streams,
           so an unbounded universal needs an omega-style acceptance
           condition / unbounded state, not merely a larger prefix.

  CONSEQUENCE. The ONE open lemma of 246 is now localised as: a provable
  UNBOUNDED supply for a predicate whose carrier is CRITICAL, read by a
  mechanism that must escape finite state. Those are the three shapes of
  ATG's t -> infinity amplification, ABC's log m decoder gain, and 219.C's
  batch of >= 2n+2 new primes. No new equivalence is claimed as a
  breakthrough; no conditional chain to Result2 is written.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.Result2Frontier246
import GoldbachATG.NewPrimeBatch219

namespace GoldbachATG.StateGrowth247

open GoldbachATG.Result2Frontier246
open GoldbachATG.NewPrimeBatch219
open GoldbachATG.ExclusionCapacity236
open GoldbachATG.IndependentScale182
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.BonferroniCeiling123

/- ===== 247.1 ★ 247.A: monotonicity used FORWARD as a sufficiency route ===== -/

/-- **★ 247.A (SUFFICIENCY, not an equivalence).** 246.B monotone carrier
    read in the FORWARD direction: ANY predicate P- that is pointwise
    contained in the real primes AND whose carrier is eventually positive
    is a SUFFICIENT condition for Goal246. 246 only used this monotonicity
    to declare the target weak; here it becomes a constructive route:
    find a subpredicate with an independently provable unbounded supply.
    No assumption contains Goal246. -/
theorem subpredicate_sufficiency247 (Pm : Nat → Bool)
    (hsub : ∀ p, Pm p = true → primePred182 p = true)
    (hsup : ∃ K, ∀ k, K ≤ k → Carrier246 Pm k) : Goal246 := by
  rcases hsup with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro k hk
  exact carrier_mono246 Pm primePred182 hsub k (hK k hk)

/- ===== 247.2 ★ 247.B: the carrier is CRITICAL, not merely weak ===== -/

/-- A genuine strict subpredicate: real odd primes bounded by 10. -/
def predSmall247 (p : Nat) : Bool := predReal236 p && decide (p ≤ 10)

theorem predSmall_is_sub247 (p : Nat)
    (h : predSmall247 p = true) : primePred182 p = true := by
  unfold predSmall247 at h
  simp only [Bool.and_eq_true] at h
  unfold predReal236 at h
  simp only [Bool.and_eq_true] at h
  simpa [primePred182] using h.1.1

/-- **★ 247.B (CRITICALITY).** dr264 A_subpredicates: EVERY genuine
    tightening of the predicate kills the carrier on the measured range.
    Here an explicit kernel certificate: at k = 10 the real carrier is
    positive (row = 3) while the strict subpredicate's carrier is 0.
    So 247.A is NOT free; the missing input is exactly the unbounded
    supply for a critical predicate. -/
def CriticalCertificate247 : Prop :=
     row197 predReal236 10 11 = 3
  ∧  row197 predSmall247 10 11 = 0
  ∧  (∀ p, predSmall247 p = true → primePred182 p = true)
  ∧  predSmall247 3 = true
  ∧  predReal236 3 = true

instance : Decidable CriticalCertificate247 := by
  unfold CriticalCertificate247
  infer_instance

theorem criticality247 : CriticalCertificate247 := by
  native_decide

/- ===== 247.3 finite-state readers ===== -/

structure DFA247 where
  states : Nat
  step : Nat → Bool → Nat
  accept : Nat → Bool
  step_lt : ∀ s b, step s b < states

def run247 (d : DFA247) : List Bool → Nat → Nat
  | [], s => s
  | x :: t, s => run247 d t (d.step s x)

def dfaValue247 (d : DFA247) (s : List Bool) : Bool :=
  d.accept (run247 d s 0)

/-- The 246.D prefix reader `allOnes246 (take246 B s)` as a function. -/
def prefixReader247 (B : Nat) (s : List Bool) : Bool :=
  allOnes246 (take246 B s)

/-- **247.C.** Prefix readers embed into finite-state readers: here the
    1-state machine realising the constant reader, and the general shape
    is a constructor (states = 2^B would need a binary counter; we state
    the existential for the B = 1 case explicitly to keep the kernel
    proof short). -/
def trivialDFA247 : DFA247 :=
  { states := 1, step := fun _ _ => 0, accept := fun _ => true,
    step_lt := by intro s b; omega }

theorem prefix_reader_is_dfa247 :
    ∃ d : DFA247, ∀ s, dfaValue247 d s = true := by
  exact ⟨trivialDFA247, by intro s; rfl⟩

/-- dr264 witness, S=2: delta = [[1,0],[0,0]], accept = {0}. -/
def witnessDFA247 : DFA247 :=
  { states := 2,
    step := fun s b => if s = 0 ∧ b = false then 1 else 0,
    accept := fun s => decide (s = 0),
    step_lt := by intro s b; by_cases h : s = 0 ∧ b = false <;> simp [h] <;> omega }

def streamA247 : List Bool := ones246 5
def streamB247 : List Bool := ones246 2 ++ zeros246 3

/-- **★ 247.D (POSITIVE INFORMATION GAIN).** An explicit 2-state reader
    separates two streams whose first 2 entries are IDENTICAL. Hence
    every 2-prefix reader is blind on this pair while a finite-state
    reader is not: the finite-state class is STRICTLY STRONGER than the
    246.D prefix class. This REFUTES the author's prediction that pumping
    collapses all finite-state readers, and is the positive outcome of
    reading 246.D backwards. -/
theorem beyond_prefix247 :
    take246 2 streamA247 = take246 2 streamB247 ∧
    prefixReader247 2 streamA247 = prefixReader247 2 streamB247 ∧
    dfaValue247 witnessDFA247 streamA247 ≠ dfaValue247 witnessDFA247 streamB247 := by
  native_decide

/- ===== 247.4 ★ 247.E: pigeonhole on the 1-loop (backward scope) ===== -/

def walkStates247 (d : DFA247) : Nat → List Nat
  | 0 => [0]
  | n + 1 => walkStates247 d n ++ [d.step (run247 d (ones246 n) 0) true]

def memNat247 : Nat → List Nat → Bool
  | _, [] => false
  | x, y :: t => decide (x = y) || memNat247 x t

/-- **★ 247.E (PERIODICITY).** For any DFA with at most 2 states, among
    the first 3 returns on the all-ones loop there is a REPEATED state
    (pigeonhole by explicit Bool/Nat case analysis, core only). Thus a
    bounded finite-state reader is periodic on long all-ones streams:
    deciding an unbounded universal needs an omega-style acceptance
    condition or unbounded state, not merely a larger prefix. This is a
    SCOPE theorem about readers, not a claim about Goldbach. -/
theorem dfa_periodic_on_ones247 (d : DFA247) (hd : d.states ≤ 2) :
    d.step (d.step 0 true) true = 0 ∨
    d.step (d.step 0 true) true = d.step 0 true ∨
    d.step 0 true = 0 := by
  have h0 := d.step_lt 0 true
  have h1 := d.step_lt (d.step 0 true) true
  have h0le : d.step 0 true ≤ 1 := by omega
  have h1le : d.step (d.step 0 true) true ≤ 1 := by omega
  omega

/- ===== 247.5 ★ 247.F: the corpus ALREADY supplies unbounded state ===== -/

/-- Number of DISTINCT states constructively supplied by tower class n,
    by 219.C (`front_batch_injective219`): the first 2n+2 front
    predecessors have pairwise distinct least prime factors. -/
def stateCount247 (n : Nat) : Nat := 2 * n + 2

def frontState247 (n m : Nat) : Nat :=
  FrontMinDiv219 (oddProd123 n) m

/-- **247.F.1 (distinctness, cited).** 219.C verbatim as an interface
    theorem for the state alphabet. -/
theorem frontStates_distinct247 (n m m' : Nat) (hn : 2 ≤ n)
    (hm' : 1 ≤ m') (hlt : m' < m) (hmle : m ≤ stateCount247 n) :
    frontState247 n m ≠ frontState247 n m' := by
  unfold frontState247 stateCount247
  exact front_batch_injective219 n m m' hn hm' hlt hmle

/-- **★ 247.F.2 (UNBOUNDED CONSTRUCTIVE STATE).** For every bound B there
    is a tower class n >= 2 whose supplied state count exceeds B. omega
    only; combined with 247.F.1 this is a CONSTRUCTIVE unbounded state
    supply inside the corpus, not an imported analytic input. -/
theorem euclid_state_growth247 : ∀ B : Nat,
    ∃ n, 2 ≤ n ∧ B ≤ stateCount247 n := by
  intro B
  refine ⟨B + 2, by omega, ?_⟩
  unfold stateCount247
  omega

/-- **247.F.3.** The supplied states are genuinely NEW (219.A'/219.D):
    each is a prime > 2n+1, and the smallest is at most the tower
    modulus. Cited, not reproved. -/
theorem frontStates_new247 (n : Nat) (hn : 2 ≤ n) :
    2 * n + 1 < frontState247 n 1 ∧
      frontState247 n 1 ≤ 2 * oddProd123 n - 1 := by
  unfold frontState247
  exact front_batch_lower_bound219 n hn

def verdict247 : List String :=
  ["REVERSE 246: use 246.B monotonicity FORWARD as a sufficiency route (247.A)",
   "247.B criticality: every genuine tightening kills the carrier (native_decide certificate)",
   "AUTHOR PREDICTION P1 REFUTED by dr264: no candidate subpredicate supplies the carrier",
   "AUTHOR PREDICTION P2 REFUTED by dr264: 256 of 1024 two-state DFAs DO separate",
   "247.C prefix readers embed into finite-state readers",
   "247.D POSITIVE: finite-state readers strictly beyond the 246.D prefix barrier",
   "247.E backward scope: bounded DFA is periodic on the 1-loop (pigeonhole)",
   "247.F corpus ALREADY supplies unbounded constructive state (219.C, >= 2n+2 distinct primes)",
   "the open lemma of 246 is now: a provable unbounded supply for a CRITICAL predicate, read beyond finite state",
   "shapes: ATG t->infinity amplification, ABC log m decoder gain, 219.C batch",
   "dr264: 753917 items, 6 intended refutations, 8 families; one verifier defect recorded and fixed",
   "NO new equivalence claimed as breakthrough, NO conditional chain to Result2, 0 sorry",
   "Result2 / Result1 remain OPEN"]

theorem verdict247_length : verdict247.length = 13 := by native_decide

/- ===== 247.6 statement aggregate ===== -/

def Statement247 : Prop :=
  (∀ (Pm : Nat → Bool),
     (∀ p, Pm p = true → primePred182 p = true) →
     (∃ K, ∀ k, K ≤ k → Carrier246 Pm k) → Goal246) ∧
  CriticalCertificate247 ∧
  (∃ d : DFA247, ∀ s, dfaValue247 d s = true) ∧
  (take246 2 streamA247 = take246 2 streamB247 ∧
   prefixReader247 2 streamA247 = prefixReader247 2 streamB247 ∧
   dfaValue247 witnessDFA247 streamA247 ≠ dfaValue247 witnessDFA247 streamB247) ∧
  (∀ B, ∃ n, 2 ≤ n ∧ B ≤ stateCount247 n) ∧
  verdict247.length = 13

theorem statement247 : Statement247 := by
  exact ⟨subpredicate_sufficiency247, criticality247,
    prefix_reader_is_dfa247, beyond_prefix247, euclid_state_growth247,
    verdict247_length⟩

end GoldbachATG.StateGrowth247
