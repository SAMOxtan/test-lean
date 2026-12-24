/-
  CoreAttack112.lean — DIRECT ATTACK ON THE CORE (Study #112).

  PURPOSE. The previous rounds analysed verifiers, catalogues, closures and
  certificates. This file stops doing that. It attacks the two objects that
  actually decide Result2:

    (1) `r : Nat -> Nat` is an UNCONSTRAINED AXIOM in Basic.lean:12.
        Here we give a CONCRETE, COMPUTABLE replacement `rC`, defined from a
        real primality predicate, and prove that the whole corpus `Result2`
        is equivalent to a clean arithmetic statement under ONE explicit
        equality `r = rC`. The vague "r is an axiom" is thereby replaced by
        a single, inspectable definitional equation.

    (2) The ATG analytic contradiction mechanism cannot be formalised in
        this corpus (no Mathlib, no real analysis, no actual export of
        §16's coefficient-recovery inequality). So we do not fake it. We
        state the exact remaining OPEN statement `CoreOpen112` over concrete
        primality, with NO shadow, NO verifier model, NO corpus axiom in its
        type, and PROVE the reduction `Result2 <-> CoreOpen112`.

  ALL proofs are real core Lean (structural induction, omega, simp,
  Bool reflection). No new axioms, no Classical.choice, no sorry, no
  Mathlib, no native_decide. The finite head certificate is a genuine
  kernel computation, and its scope (N <= 64) is stated explicitly.

  HONESTY. `DefinitionalBridge112` (r = rC) is an ASSUMPTION in theorem
  types; it is NOT proved, because an unconstrained axiom cannot be
  proved equal to anything. `CoreOpen112` is NOT proved: it IS the
  conjecture, now stated over computable arithmetic instead of an
  opaque axiom. Result1 and Result2 remain OPEN.
-/
import GoldbachATG.Basic

namespace GoldbachATG.CoreAttack112

/- ===== 112.1 Concrete, computable primality ===== -/

/-- `allNoDivFrom2 p k` checks d = 2, ..., k+1 for `p % d ≠ 0`. -/
def allNoDivFrom2 (p : Nat) : Nat -> Bool
  | 0 => true
  | k + 1 => allNoDivFrom2 p k && decide (p % (k + 2) ≠ 0)

def primeB (p : Nat) : Bool := decide (2 ≤ p) && allNoDivFrom2 p (p - 2)

/-- The real primality predicate, with NO primality axiom. -/
def IsPrime112 (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d, 2 ≤ d → d < p → p % d ≠ 0

/-- **REAL induction**, not a kernel assertion: Bool reflection for the
    divisor scan. -/
theorem allNoDivFrom2_spec (p k : Nat) :
    allNoDivFrom2 p k = true ↔ ∀ d, 2 ≤ d → d < k + 2 → p % d ≠ 0 := by
  induction k with
  | zero =>
      constructor
      · intro _ d hd hlt; omega
      · intro _; rfl
  | succ k ih =>
      simp only [allNoDivFrom2, Bool.and_eq_true]
      constructor
      · intro h d hd hlt
        by_cases hdk : d < k + 2
        · exact (ih.mp h.1) d hd hdk
        · have hde : d = k + 2 := by omega
          subst d
          exact of_decide_eq_true h.2
      · intro h
        constructor
        · exact ih.mpr (by intro d hd hlt; exact h d hd (by omega))
        · have hd := h (k + 2) (by omega) (by omega)
          simp [hd]

/-- **THEOREM 112.1** — `primeB` is exactly real primality. -/
theorem primeB_spec (p : Nat) : primeB p = true ↔ IsPrime112 p := by
  unfold primeB IsPrime112
  simp only [Bool.and_eq_true]
  constructor
  · intro h
    have hp2 : 2 ≤ p := of_decide_eq_true h.1
    constructor
    · exact hp2
    · intro d hd hlt
      exact (allNoDivFrom2_spec p (p - 2)).mp h.2 d hd (by omega)
  · intro h
    rcases h with ⟨hp2, hd⟩
    constructor
    · simp [hp2]
    · exact (allNoDivFrom2_spec p (p - 2)).mpr
        (by intro d h2 hlt; exact hd d h2 (by omega))

/- ===== 112.2 Concrete ordered representation count ===== -/

/-- `countPairs112 N k` counts p = 0, ..., k-1 with p and N-p prime. -/
def countPairs112 (N : Nat) : Nat -> Nat
  | 0 => 0
  | k + 1 =>
      (if (primeB k && primeB (N - k)) = true then 1 else 0) + countPairs112 N k

def rC (N : Nat) : Nat := countPairs112 N (N + 1)

/-- **THEOREM 112.2 (constructive direction).** A concrete prime pair
    forces the concrete count to be positive. REAL induction on the scan
    length. -/
theorem countPairs112_pos_of_index (N p k : Nat) (hkp : p < k)
    (hp : IsPrime112 p) (hq : IsPrime112 (N - p)) (hle : p ≤ N) :
    1 ≤ countPairs112 N k := by
  induction k with
  | zero => omega
  | succ k ih =>
      by_cases hpk : p < k
      · by_cases ht : (primeB k && primeB (N - k)) = true
        · simp [countPairs112, ht]
        · have hz : (if (primeB k && primeB (N - k)) = true then 1 else 0) = 0 := by
            simp [ht]
          simpa [countPairs112, hz] using ih hpk
      · have hpe : p = k := by omega
        have hb1 : primeB k = true :=
          (primeB_spec k).2 (by simpa [hpe] using hp)
        have hb2 : primeB (N - k) = true :=
          (primeB_spec (N - k)).2 (by simpa [hpe] using hq)
        simp [countPairs112, hb1, hb2]

theorem rC_ge_one_of_pair (N p : Nat)
    (hp : IsPrime112 p) (hq : IsPrime112 (N - p)) (hle : p ≤ N) :
    rC N ≥ 1 := by
  unfold rC
  exact countPairs112_pos_of_index N p (N + 1) (by omega) hp hq hle

/-- **THEOREM 112.3 (extraction direction).** A positive concrete count
    yields a concrete prime pair. REAL induction, no choice. -/
theorem countPairs112_pos_gives_pair (N k : Nat)
    (h : 1 ≤ countPairs112 N k) :
    ∃ p, p < k ∧ IsPrime112 p ∧ IsPrime112 (N - p) := by
  induction k with
  | zero => simp [countPairs112] at h
  | succ k ih =>
      by_cases ht : (primeB k && primeB (N - k)) = true
      · have ht' : primeB k = true ∧ primeB (N - k) = true := by
          simpa only [Bool.and_eq_true] using ht
        exact ⟨k, by omega, (primeB_spec k).1 ht'.1,
          (primeB_spec (N - k)).1 ht'.2⟩
      · have h' : 1 ≤ countPairs112 N k := by
          have hz : (if (primeB k && primeB (N - k)) = true then 1 else 0) = 0 := by
            simp [ht]
          simpa [countPairs112, hz] using h
        rcases ih h' with ⟨p, hpk, hp, hq⟩
        exact ⟨p, by omega, hp, hq⟩

/- ===== 112.3 The exact core reduction ===== -/

/-- Concrete "sufficiently large" statement over the REAL count. -/
def ConcreteResult2_112 : Prop :=
  ∃ N0, ∀ N, IsEven N → N > N0 → rC N ≥ 1

/-- The OPEN statement, over concrete primality, with no shadow and no
    corpus axiom in its type. -/
def PairTail112 (N0 : Nat) : Prop :=
  ∀ N, IsEven N → N > N0 →
    ∃ p, p ≤ N ∧ IsPrime112 p ∧ IsPrime112 (N - p)

def CoreOpen112 : Prop := ∃ N0, PairTail112 N0

/-- **THEOREM 112.4 — REAL EQUIVALENCE.** The concrete Goldbach statement
    is equivalent to a clean `forall-exists` statement about concrete
    primes. Both directions are proved, not assumed. -/
theorem concrete_iff_tail : ConcreteResult2_112 ↔ CoreOpen112 := by
  constructor
  · intro h
    rcases h with ⟨N0, hN0⟩
    refine ⟨N0, ?_⟩
    intro N he hgt
    have hr := hN0 N he hgt
    rcases countPairs112_pos_gives_pair N (N + 1) hr with ⟨p, hpk, hp, hq⟩
    exact ⟨p, by omega, hp, hq⟩
  · intro h
    rcases h with ⟨N0, hN0⟩
    refine ⟨N0, ?_⟩
    intro N he hgt
    rcases hN0 N he hgt with ⟨p, hle, hp, hq⟩
    exact rC_ge_one_of_pair N p hp hq hle

/-- **THE ONE remaining definitional equality.** `r` is unconstrained in
    Basic.lean, so this is an ASSUMPTION in theorem types, never a theorem. -/
def DefinitionalBridge112 : Prop := GoldbachATG.r = rC

/-- **THEOREM 112.5** — transfer from the corpus axiom to concrete
    arithmetic under the single explicit equality. -/
theorem result2_iff_concrete (hb : DefinitionalBridge112) :
    Result2 ↔ ConcreteResult2_112 := by
  unfold DefinitionalBridge112 at hb
  constructor
  · intro h
    rcases h with ⟨N0, hN0⟩
    refine ⟨N0, ?_⟩
    intro N he hgt
    simpa [hb] using hN0 N he hgt
  · intro h
    rcases h with ⟨N0, hN0⟩
    refine ⟨N0, ?_⟩
    intro N he hgt
    simpa [hb] using hN0 N he hgt

/-- **THEOREM 112.6 — HEADLINE CORE REDUCTION.** Under the single
    definitional equality, the entire corpus `Result2` is equivalent to
    `CoreOpen112`: an honest, computable number-theoretic statement. -/
theorem core_reduction112 (hb : DefinitionalBridge112) :
    Result2 ↔ CoreOpen112 :=
  (result2_iff_concrete hb).trans concrete_iff_tail

/-- No free lunch: even after concreteisation, Result2 needs exactly the
    open arithmetic statement. -/
theorem no_free_lunch112 (hb : DefinitionalBridge112) (h : CoreOpen112) :
    Result2 := (core_reduction112 hb).2 h

/- ===== 112.4 Finite head certificate, with its scope stated ===== -/

/-- Bool reflection lemma, copied from the corpus's green induction shape. -/
theorem all_spec112 {α : Type} (l : List α) (P : α -> Bool) :
    l.all P = true ↔ ∀ x, x ∈ l → P x = true := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      constructor
      · intro h e hm
        have hp : P x = true ∧ xs.all P = true := by
          simpa only [List.all, Bool.and_eq_true] using h
        rcases (by simpa using hm : e = x ∨ e ∈ xs) with rfl | hx
        · exact hp.1
        · exact (ih.mp hp.2) e hx
      · intro h
        simp only [List.all, Bool.and_eq_true]
        constructor
        · exact h x (by simp)
        · exact ih.mpr (by intro e hm; exact h e (by simp [hm]))

def headB (B : Nat) : Bool :=
  (List.range (B + 1)).all
    (fun N => decide (N % 2 = 0 → N > 2 → rC N ≥ 1))

def concreteHead112 (B : Nat) : Prop :=
  ∀ N, N ≤ B → N % 2 = 0 → N > 2 → rC N ≥ 1

/-- **THEOREM 112.7** — the Bool certificate is exactly its finite scope. -/
theorem headB_spec (B : Nat) : headB B = true ↔ concreteHead112 B := by
  unfold headB
  rw [all_spec112]
  constructor
  · intro h N hle he hgt
    have hlt : N < B + 1 := by omega
    have hh := h N (by simpa [List.mem_range] using hlt)
    exact (of_decide_eq_true hh) he hgt
  · intro h N hm
    have hlt : N < B + 1 := by simpa [List.mem_range] using hm
    have hle : N ≤ B := by omega
    by_cases he : N % 2 = 0
    · by_cases hgt : N > 2
      · have hr := h N hle he hgt
        simp [he, hgt, hr]
      · simp [he, hgt]
    · simp [he]

/-- **THEOREM 112.8 — a GENUINE kernel computation.** Every even N in
    4..64 has a concrete ordered prime-pair count >= 1. This is a finite
    certificate, NOT a tail theorem. -/
set_option maxRecDepth 100000 in
theorem head_certificate_64 : concreteHead112 64 := by
  rw [← headB_spec]
  decide

/-- Honest scope: the certificate says NOTHING beyond B = 64. The tail is
    `CoreOpen112`, which remains OPEN. -/
theorem head_scope_is_finite (B : Nat) (h : concreteHead112 B) :
    ∀ N, N ≤ B → N % 2 = 0 → N > 2 → rC N ≥ 1 := h

end GoldbachATG.CoreAttack112
