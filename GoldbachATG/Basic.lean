/-
  Basic.lean — notation dictionary and the two admissible results.

  The four meanings of `L` are deliberately placed in different namespaces and,
  where possible, given different types. This is a compiler-enforced antidote to
  RETRACTION 4 (Deep Study L).
-/
namespace GoldbachATG

/-- **L0 SURGERY (Study #113).** The user's own paper, Theorem 3.1 and §3.3,
    states: "`r_N` enters only through a specialization in a finite product
    of fields" and "`r_N ≥ 1 ⟺ e ≠ 0 ∈ R/J_N`" with `R/J_N ≅ ∏_{a∈A_N} Q`.
    An opaque `axiom r` cannot be specialised into such a projector; hence
    the fourth re-reading DISSOLVES the ill-chosen framing "`r` is an axiom"
    (cf. section 8 "Methodological genesis" of the project's Result-2 paper:
    each re-reading dissolved an ill-chosen framing). `r` becomes a CONCRETE,
    COMPUTABLE ordered-pair count with a real primality predicate.
    No new axioms are introduced; one opaque axiom is REMOVED. -/
def divScan (p : Nat) : Nat -> Bool
  | 0 => true
  | k + 1 => divScan p k && decide (p % (k + 2) ≠ 0)

def primeB (p : Nat) : Bool := decide (2 ≤ p) && divScan p (p - 2)

/-- `countPairs N k` counts p = 0..k-1 with both p and N-p prime. -/
def countPairs (N : Nat) : Nat -> Nat
  | 0 => 0
  | k + 1 =>
      (if primeB k = true ∧ primeB (N - k) = true then 1 else 0) + countPairs N k

/-- `r N` is NOW DEFINED: the number of ordered Goldbach representations. -/
def r (N : Nat) : Nat := countPairs N (N + 1)

/-- The full strong Goldbach conjecture (Result 1 in the program's ledger). -/
def IsEven (n : Nat) : Prop := ∃ k : Nat, n = 2 * k

def Result1 : Prop := ∀ N : Nat, IsEven N → N > 2 → r N ≥ 1

/-- The "sufficiently large" form (Result 2). -/
def Result2 : Prop := ∃ N₀ : Nat, ∀ N : Nat, IsEven N → N > N₀ → r N ≥ 1

/-- The corpus is an explicit assumption. It can never disappear from a theorem's
    type by sloppy English phrasing. -/
axiom CorpusAxioms : Prop

namespace SHA
/-- `[SHA]` scale: `P = log p`, `L = log P`. Kept as an abstract Nat-valued
    scale: Lean core has no `Nat.log`, and the exact logarithm is immaterial to
    the statement-level checks. -/
axiom P : Nat
axiom L : Nat
/-- `[SHA §2.9 / Thm 22.2]`: `m = m₀ = ⌊P^100⌋`, the number of coordinates of
    `q_v : ℤ^m → Γ`. NOT the ERH band `L`, NOT our digit count. -/
axiom m : Nat
/-- `[SHA §1.4]`: tape of sections of width `w` (Ass 5.30), deg 0, length `w`. -/
axiom V : Nat → Type
end SHA

namespace ERH
/-- `[ERH Def 3.2]`: `L` is a **band**, a fundamental domain for multiplication
    by `q^ℤ`, with `|L|_log = log q`. A structure, not a number and not a length. -/
structure Band where
  logLength : Nat
  trimmedCore : Bool
/-- The (large, fixed, completely split, principal-prime) digit prime `q`,
    distinct from `[SHA]`'s `p` and from the 2-primary label group `Λ`. -/
axiom q : Nat
axiom q_ne_two : q ≠ 2
axiom q_split : Prop
/-- `L` as a band, with logarithmic length `log q`. -/
axiom L : Band
/-- Abstract stand-in for `log q`: `|L|_log = log q`. -/
axiom logLengthOf : Nat → Nat
axiom L_logLength : L.logLength = logLengthOf q
end ERH

namespace SYM
/-- `[SYM §9.5 (9.22)]`: `L(X)` is the **evaluated length** of a local object;
    `L_p = log p` in §9.11. -/
axiom LocalObj : Type
axiom L : LocalObj → Nat
/-- `[SYM §9.1]`: `Λ = E[2^∞]`, infinite, divisible by two, four elements killed
    by two. A **label group**, unrelated to `q`. -/
axiom Λ : Type
axiom labelGroupIsTwoPrimary : Prop
/-- `[SYM §9.11 Ex 9.45]`: ordered bands `I = (0,l)`, `J = I + L_p`. -/
axiom l : Nat
axiom Lp : Nat
end SYM

/-- Our digit/carry positions, `ℓ_N ≍ log N / log q ≍ P^102 / log q` in the
    corrected dictionary `(L.1.4)`. Deliberately NOT named `L`. -/
axiom ℓ : Nat → Nat

/-- `[SHA Ass 26.1]`: `Γ = X[D]`, `D = r^{100Bg}`, `G_y = log |Γ|`, `G_y/h → k_*`.
    Kept distinct from `SYM.Λ` and from our carry alphabet `𝒞`. -/
axiom Γ : Type
axiom Gy : Nat
axiom kStar : Nat
axiom CarryAlphabet : Type

end GoldbachATG
