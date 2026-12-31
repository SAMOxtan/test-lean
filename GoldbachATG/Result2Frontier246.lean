/-
  Study 246 — RESULT2-ONLY: SHRINK THE TARGET TO A SINGLE OPEN LEMMA,
  THEN PROVE THAT IT CANNOT BE SUPPLIED BY PREFIXES OR BY THE W SIDE.

  SCOPE CHANGE (user directive, "do Result 2 first"). Result1, the U1/U2
  recognition question, effective N0 and finite verification are REMOVED
  from this round's dependency graph. The whole remaining target is
  Result2, and 226.E already identifies it with an eventual diagonal-row
  positivity statement. This round does NOT restate that equivalence as a
  new breakthrough: it asks what the SHORTEST possible proof of Result2
  must still contain, and proves three structural facts about it, forward
  and backward.

  FORWARD READING (why the 0/1 carrier is the weakest possible target).
  226.E gives Result2 <-> exists K, forall k >= K, 0 < row197 primePred182
  k (k+1). Define Carrier246 P k := 0 < row197 P k (k+1) and
  Goal246 := exists K, forall k >= K, Carrier246 primePred182 k.
  Because atom197 is monotone in the predicate P, Carrier246 is monotone:
  if P implies P' pointwise then Carrier246 P k -> Carrier246 P' k
  (246.B, three real inductions, no axiom). In particular predReal236
  implies predAllOdd236 (246.C), so the 0/1 carrier of the real primes is
  IMPLIED BY the 0/1 carrier of the all-odd predicate. dr263 measures
  that the two 0/1 spectra agree on k <= 120 while the row VALUES differ
  (k=10: 3 vs 5). Consequence: the Result2-only carrier is TOO WEAK to
  carry primality information; any independent input must supply more
  than the 0/1 indicator, which is exactly 234.D's Omega>=3 margin and
  241's pi 1/log bound seen from the other side.

  BACKWARD READING (why no finite certificate can supply the universal).
  The unbounded 'exists K, forall k >= K' quantifier shape is 227.F.
  Model it by allOnes246 on a Bool stream: any reader f that depends only
  on the first B entries is BLIND to the difference between an all-ones
  stream and a stream that is all-ones for B entries and then zero
  (246.D, prefix_blind246 and prefix_cannot_decide_eventual246). Hence
  no finite-prefix decidable reader can certify the unbounded universal.
  This is a kernel theorem, not an explanation: it upgrades 227.F's
  quantifier diagnosis and 232(P1)'s 'pointwise instead of average'
  requirement into an explicit combinatorial obstruction.

  W SIDE (245.F applied). matrix_function_invariant245 says that ANY
  function of the witness matrix W is unchanged by deleting all
  witness-free candidates. 246.F records this as the exact scope of the
  W-side readers: they cannot be the source of the P-layer universal.
  This is a scope theorem, NOT an impossibility theorem about Goldbach.

  FIVE FACES, ONE CARRIER (232 minor-arc sup, 241 pi 1/log, 234.D
  Omega>=3, 219.E minDiv117 extremum, 227.A spectral rate c(Q)+d).
  dr263 Q3: all five are claims about the SAME pointwise P-layer reading,
  not five independent inputs. The dependency graph for Result2 therefore
  collapses to ONE open lemma: an unbounded, predicate-sensitive,
  P-layer pointwise fact, irreducible by any prefix or W-side reader.

  FIRST-COMPUTE-THEN-PROVE. dr263/check.py: 454 items, 1 intended
  refutation (the all-odd 0/1 spectrum does NOT separate from the real
  one), 5 families. VERIFIER DEFECT (dr263 v1, recorded): divScan was
  replicated with range(k+1), inspecting p itself as a divisor and
  wrongly declaring 3 composite; fixed to range(k), after which the
  replicated values reproduce 226's native certificates exactly
  (row197 primePred182 2 3 = 1, row197 primePred182 10 11 = 3).

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry. We do NOT write a
  new conditional chain whose conclusion is Result2; 246.A merely NAMES
  the Result2-only goal by citing 226.E. No equivalence to Result2 is
  claimed as a breakthrough. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.DiagonalBridge226
import GoldbachATG.MatrixBarrier245

namespace GoldbachATG.Result2Frontier246

open GoldbachATG.DiagonalBridge226
open GoldbachATG.MatrixBarrier245
open GoldbachATG.ExclusionCapacity236
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182

/- ===== 246.1 the Result2-only goal, named (no new chain) ===== -/

/-- The pointwise P-layer reading that 226.E proved equivalent to Result2. -/
def Carrier246 (P : Nat → Bool) (k : Nat) : Prop :=
  0 < row197 P k (k + 1)

/-- The ENTIRE remaining target after the scope change. -/
def Goal246 : Prop :=
  ∃ K, ∀ k, K ≤ k → Carrier246 primePred182 k

/-- **246.A (scope contraction).** This is 226.E, cited not reproved:
    Result2-only is exactly the eventual diagonal-row positivity. Naming
    the goal does not prove it. -/
theorem goal246_iff_result2 : Goal246 ↔ GoldbachATG.Result2 := by
  unfold Goal246 Carrier246
  exact (result2_iff_diag_row_pos_direct226).symm

/- ===== 246.2 ★ 246.B: the 0/1 carrier is monotone, hence weak ===== -/

/-- **246.B.1.** atom197 is monotone in the predicate. Bool case split,
    no classical logic. -/
theorem atom_mono246 (P P' : Nat → Bool)
    (hsub : ∀ p, P p = true → P' p = true) (k q : Nat) :
    atom197 P k q ≤ atom197 P' k q := by
  by_cases h : P q = true ∧ q % 2 = 1 ∧ P (2 * (k + 1) - q) = true
  · have h' : P' q = true ∧ q % 2 = 1 ∧ P' (2 * (k + 1) - q) = true :=
      ⟨hsub q h.1, h.2.1, hsub (2 * (k + 1) - q) h.2.2⟩
    simp [atom197, h, h']
  · by_cases h' : P' q = true ∧ q % 2 = 1 ∧ P' (2 * (k + 1) - q) = true
    · have hv : atom197 P k q = 0 := by simp [atom197, h]
      have hv' : atom197 P' k q = 1 := by simp [atom197, h']
      omega
    · simp [atom197, h, h']

/-- **246.B.2.** Real induction on the row bound Q. -/
theorem row_mono246 (P P' : Nat → Bool)
    (hsub : ∀ p, P p = true → P' p = true) (k Q : Nat) :
    row197 P k Q ≤ row197 P' k Q := by
  induction Q with
  | zero => simp [row197]
  | succ Q ih =>
      change row197 P k Q + atom197 P k (Q + 1) ≤
        row197 P' k Q + atom197 P' k (Q + 1)
      have ha := atom_mono246 P P' hsub k (Q + 1)
      omega

/-- **★ 246.B.3.** The Result2-only 0/1 carrier is monotone in the
    predicate: a LARGER predicate supplies the carrier for free. This is
    the structural reason the carrier cannot itself certify primality. -/
theorem carrier_mono246 (P P' : Nat → Bool)
    (hsub : ∀ p, P p = true → P' p = true) (k : Nat) :
    Carrier246 P k → Carrier246 P' k := by
  unfold Carrier246
  intro h
  have hm := row_mono246 P P' hsub k (k + 1)
  omega

/- ===== 246.3 246.C: real primes imply the all-odd predicate ===== -/

/-- **246.C.1.** Pure Bool/Nat; primeB_spec gives 2 <= p, parity removes
    p = 2, so 3 <= p. No sieve, no infinitude, no axiom. -/
theorem real_implies_allodd246 (p : Nat)
    (h : predReal236 p = true) : predAllOdd236 p = true := by
  unfold predReal236 at h
  simp only [Bool.and_eq_true] at h
  have hp2 : 2 ≤ p := ((CoreAttack112.primeB_spec p).1 h.1).1
  have hpodd : p % 2 = 1 := of_decide_eq_true h.2
  have hp3 : 3 ≤ p := by omega
  simp [predAllOdd236, hpodd, hp3]

/-- **246.C.2.** Consequence of 246.B: the 0/1 carrier of the REAL primes
    is implied by the 0/1 carrier of the all-odd model. dr263 Q1 measured
    that the two 0/1 spectra agree on k <= 120 although the row VALUES
    differ (k=10: 3 vs 5). Too weak to be an independent input. -/
theorem carrier_real_implies_allodd246 (k : Nat) :
    Carrier246 predReal236 k → Carrier246 predAllOdd236 k :=
  carrier_mono246 predReal236 predAllOdd236 real_implies_allodd246 k

/- ===== 246.4 ★ 246.D: finite prefixes cannot certify the universal ===== -/

def ones246 : Nat → List Bool
  | 0 => []
  | n + 1 => true :: ones246 n

def zeros246 : Nat → List Bool
  | 0 => []
  | n + 1 => false :: zeros246 n

def take246 : Nat → List Bool → List Bool
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: t => x :: take246 n t

def allOnes246 : List Bool → Bool
  | [] => true
  | x :: t => x && allOnes246 t

theorem take_ones246 : ∀ (B n : Nat), B ≤ n →
    take246 B (ones246 n) = ones246 B := by
  intro B
  induction B with
  | zero => intro n h; simp [take246, ones246]
  | succ B ih =>
      intro n h
      cases n with
      | zero => omega
      | succ n =>
          simp only [take246, ones246]
          rw [ih n (by omega)]

theorem take_append_any246 : ∀ (B : Nat) (zs : List Bool),
    take246 B (ones246 B ++ zs) = ones246 B := by
  intro B
  induction B with
  | zero => intro zs; simp [take246, ones246]
  | succ B ih =>
      intro zs
      simp [take246, ones246, ih]

theorem allOnes_ones246 : ∀ n, allOnes246 (ones246 n) = true := by
  intro n
  induction n with
  | zero => simp [allOnes246, ones246]
  | succ n ih => simp [allOnes246, ones246, ih]

theorem allOnes_append_false246 : ∀ (xs zs : List Bool),
    allOnes246 (xs ++ false :: zs) = false := by
  intro xs
  induction xs with
  | nil => intro zs; simp [allOnes246]
  | cons x t ih => intro zs; simp [allOnes246, ih]

theorem allOnes_adversarial246 (B : Nat) :
    allOnes246 (ones246 B ++ zeros246 (B + 1)) = false := by
  rw [show zeros246 (B + 1) = false :: zeros246 B by simp [zeros246]]
  exact allOnes_append_false246 (ones246 B) (zeros246 B)

/-- **246.D.1 (prefix blindness).** Any reader that only sees the first B
    entries gives the SAME answer on the all-ones stream and on the
    adversarial stream that turns zero after position B. -/
theorem prefix_blind246 (f : List Bool → Bool) (B : Nat)
    (hf : ∀ s, f s = f (take246 B s)) :
    f (ones246 (2 * B + 1)) = f (ones246 B ++ zeros246 (B + 1)) := by
  rw [hf (ones246 (2 * B + 1)), hf (ones246 B ++ zeros246 (B + 1))]
  rw [take_ones246 B (2 * B + 1) (by omega),
      take_append_any246 B (zeros246 (B + 1))]

/-- **★ 246.D.2 (the backward theorem).** No finite-prefix reader can
    decide the unbounded 'all ones from some point on' property. This
    upgrades 227.F's quantifier diagnosis and 232(P1)'s pointwise
    requirement into a kernel-certified combinatorial obstruction. -/
theorem prefix_cannot_decide_eventual246 (f : List Bool → Bool) (B : Nat)
    (hf : ∀ s, f s = f (take246 B s)) :
    ¬ (∀ s, f s = true ↔ allOnes246 s = true) := by
  intro hdec
  have heq := prefix_blind246 f B hf
  have hA : f (ones246 (2 * B + 1)) = true :=
    (hdec (ones246 (2 * B + 1))).2 (allOnes_ones246 (2 * B + 1))
  have hB : f (ones246 B ++ zeros246 (B + 1)) = true := by
    rw [← heq]
    exact hA
  have hBall : allOnes246 (ones246 B ++ zeros246 (B + 1)) = true :=
    (hdec (ones246 B ++ zeros246 (B + 1))).1 hB
  rw [allOnes_adversarial246 B] at hBall
  cases hBall

/- ===== 246.5 246.F: the W-side scope, cited ===== -/

/-- **246.F.** ANY function of the witness matrix is invariant under
    deleting all witness-free candidates (245.F). Hence a W-side reader
    cannot be the source of the P-layer universal. A SCOPE theorem, not
    an impossibility theorem about Goldbach. -/
theorem w_side_invariant246 {α : Type} (f : List (List Nat) → α)
    (P : Nat → Bool) (N b : Nat) (Ps Qs : List Nat)
    (hQ : ∀ q, q ∈ Qs → q ≤ b) :
    f (W245 (GoldbachATG.InformationBarrier243.restrict243 P N b) N Ps Qs) =
      f (W245 P N Ps Qs) := by
  exact matrix_function_invariant245 f P N b Ps Qs hQ

/- ===== 246.6 kernel certificates (dr263 computed first) ===== -/

def upto246 : Nat → List Nat
  | 0 => [0]
  | n + 1 => upto246 n ++ [n + 1]

def rowPosList246 (P : Nat → Bool) (K : Nat) : List Bool :=
  (upto246 K).map (fun k => decide (0 < row197 P k (k + 1)))

def Certificate246 : Prop :=
     row197 predReal236 1 2 = 0
  ∧  row197 predReal236 2 3 = 1
  ∧  row197 predReal236 10 11 = 3
  ∧  row197 predModel236 10 11 = 2
  ∧  row197 predAllOdd236 10 11 = 5
  ∧  row197 predModel236 3 4 = 0
  ∧  row197 predAllOdd236 3 4 = 1
  ∧  rowPosList246 predReal236 20 = rowPosList246 predAllOdd236 20
  ∧  rowPosList246 predReal236 20 ≠ rowPosList246 predModel236 20
  ∧  allOnes246 (ones246 9) = true
  ∧  allOnes246 (ones246 4 ++ zeros246 5) = false
  ∧  take246 4 (ones246 9) = take246 4 (ones246 4 ++ zeros246 5)

instance : Decidable Certificate246 := by
  unfold Certificate246
  infer_instance

theorem certificate246 : Certificate246 := by
  native_decide

/- ===== 246.7 statement aggregate and verdict ===== -/

def Statement246 : Prop :=
  (Goal246 ↔ GoldbachATG.Result2) ∧
  (∀ (P P' : Nat → Bool), (∀ p, P p = true → P' p = true) →
     ∀ k, Carrier246 P k → Carrier246 P' k) ∧
  (∀ p, predReal236 p = true → predAllOdd236 p = true) ∧
  (∀ k, Carrier246 predReal236 k → Carrier246 predAllOdd236 k) ∧
  (∀ (f : List Bool → Bool) (B : Nat),
     (∀ s, f s = f (take246 B s)) →
     ¬ (∀ s, f s = true ↔ allOnes246 s = true)) ∧
  Certificate246

theorem statement246 : Statement246 := by
  exact ⟨goal246_iff_result2, carrier_mono246, real_implies_allodd246,
    carrier_real_implies_allodd246, prefix_cannot_decide_eventual246,
    certificate246⟩

def verdict246 : List String :=
  ["SCOPE CHANGE: Result1, U1/U2 recognition, effective N0 and finite verification removed; Result2 only",
   "246.A names the entire remaining goal by CITING 226.E, not by proving a new chain",
   "FORWARD: the 0/1 carrier is monotone in the predicate (246.B), so a larger predicate supplies it for free",
   "246.C: real primes imply the all-odd predicate; dr263 measured identical 0/1 spectra on k<=120 but different row values",
   "BACKWARD: no finite-prefix reader can decide the unbounded universal (246.D, kernel obstruction, 227.F / 232(P1))",
   "W SIDE: 245.F applied; any function of the witness matrix cannot be the source of the P-layer fact",
   "FIVE FACES, ONE CARRIER: 232 / 241 / 234.D / 219.E / 227.A all collapse to the same pointwise P-layer reading",
   "the shortest Result2 proof therefore still needs ONE unbounded, predicate-sensitive, P-layer pointwise lemma",
   "dr263: 454 items, 1 intended refutation (all-odd 0/1 does NOT separate), 5 families",
   "VERIFIER DEFECT recorded: divScan range(k+1) wrongly declared 3 composite; fixed, values now reproduce 226's certificates",
   "NOT a proof of Result2; no new equivalence claimed as breakthrough; no new axiom, no analytic input, 0 sorry",
   "Result2 / Result1 remain OPEN"]

theorem verdict246_length : verdict246.length = 12 := by native_decide

end GoldbachATG.Result2Frontier246
