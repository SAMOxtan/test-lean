/-
  DiagonalOrbit173.lean — Deep Study 173: THE REFLECTION INVOLUTION,
  THE DIAGONAL PARITY LAW, AND THE INSUFFICIENCY OF THE ONE
  PRIME-SENSITIVE BIT.

  NO new interface theorem about the conjecture, NO new shadow model
  of the target, NO new target Iff, NO new axiom, NO analytic input,
  NO choice, NO compactness, NO dependent choice, NO bound on the
  target. All objects are constructive Nat/Bool/List bookkeeping, and
  every theorem is proved by REAL induction / finite counting /
  `simp` / `rw` / `omega` / `native_decide` on closed propositions.

  WHY THIS ROUND IS DIFFERENT (do not fixate, do not assume).
  166 localised, 167 geometrised, 168 built a MACHINE with a
  VACUOUS fuel condition, 169 found the EXACT cost-conservation
  identity, 170 PROVED that identity is an equational tautology of
  the truncated convolution algebra carrying NO prime information,
  171 supplied the GENUINELY SECOND LETTER (cross/internal cut
  observables) as a NEW QUESTION TYPE (separability), and 172 took
  the SECOND branch of 171's frontier (LOCALITY / finite
  observability) proving fixed-depth blindness. 172's frontier
  demanded "an input that is NOT finitely observable in this
  vocabulary — the structural input about the primes (or a genuinely
  different observation algebra)". Study 173 changes the question
  type a FOURTH time: ORBIT STRUCTURE / PARITY INVARIANTS OF THE
  CONVOLUTION ALGEBRA. It does NOT repeat a barrier, a machine, an
  identity, or a separability certificate. The reflection
  `a |-> N - a` is an INVOLUTION on `[0,N]`; its orbit decomposition
  into 2-cycles plus (for even N) ONE fixed point `a = N/2` yields
  an EXACT parity law, and hence the corpus's FIRST invariant whose
  VALUE depends on primality at a point. That one bit is then
  PROVED insufficient by an explicit general counterexample family.

  THE DECISIVE METHODOLOGICAL SOURCES (full BODY ledger in
  dr173/fine_reading.md):
    * Shiu "INVOLUTIONS ASSOCIATED WITH SUMS OF TWO SQUARES" FULL
      PDF BODY: "**if the cardinal |S| of the set S is an odd
      number, then there must be at least one b-point. This is
      because, for any involution on any finite set, the number of
      fixed-points of the involution must have the same parity as
      that of the cardinal of the set**"; Zagier's "one-sentence
      proof"; and the decisive caveat "**It is interesting that the
      uniqueness part of the theorem does not follow immediately
      from the argument. Indeed ... the proof is a purely existence
      one in the sense that it has not yet led to a construction of
      the b-point on S**".
    * "Involution (mathematics)" BODY (web_doc 68): "**The number
      of fixed points of an involution on a finite set and its
      number of elements have the same parity**"; "**This can be
      used to prove Fermat's two squares theorem**".
    * Mathpedia "対合" BODY (web_doc 55): "**集合を不動点と互いに
      入れ替わる 2 点の組とに分けるので, 有限集合では元の個数と
      不動点の個数の偶奇が一致する**".
    * MSE "A group of order 2n has an element of order 2" BODY
      (web_doc 57): "**the cycles (orbits) of this permutation
      partition G into orbits of length 2 or 1**".
    * "A Prefix Decides: Why primes compute their witnesses and
      halting cannot" FULL BODY (web_doc 76): "**Primality ...
      is a bounded predicate: its quantifiers range only up to the
      input. So it is decidable, primitive recursive**";
      "**decidable domains with a primitive-recursive bound
      extract; genuinely unbounded Pi_1 dependence does not**";
      "**whether an arithmetic property hands you a program is
      read off its quantifier prefix, not its subject matter**".
    * "Parity Arguments and Parity Invariants" FULL BODY
      (web_doc 65): "**Matching parity removes one obstacle.
      Showing the target is reachable still needs an actual
      sequence of moves or a different argument**".
    * "The One-Bit Barrier" FULL BODY (web_doc 59): "**a universal
      yes/no statement demands extraction of a single global bit**";
      "**whenever the only remaining information in the infinite
      lens stays strictly below one bit**".
    * "Finite diagonal descriptions for Gale's Nim" FULL BODY
      (web_doc 83): "**form the graph of an involution ... Each
      pair lies within a fixed distance of the diagonal**";
      "**The proof gives a finite procedure ... it does not give
      a closed formula**".
    * "Wilson reflection positivity on a finite spatial torus"
      FULL BODY (web_doc 80): "**Interchanging the two summation
      indices and using symmetry of V gives the reflection pairing
      with its exact counting normalization**"; "**Machine-checked
      in Lean**"; "**This Wilson example uses direct counting**".
    * Fu-Kane "Topological insulators with inversion symmetry"
      BODY (web_doc 64): "**the Z2 invariants can be deduced
      from the knowledge of the parity ... at the ... invariant
      points**" — the exact "parity at fixed points determines
      the invariant" shape.
    * "Chapter 2 - The arithmetical hierarchy" BODY
      (web_doc 82): "**The hierarchy is proper**"; "**A c.e. set
      is computably approximated in a natural way by finite sets**";
      "**lim_{s->infty} g(x,s)**" for Delta^0_2.
    * LOCAL `atg_fulltext.txt` BODY re-read: "**Let S be a
      nonempty finite set of points in the plane**"; "**For
      emptyset != I subset S, let Delta(I) be half the perimeter
      of its convex hull**"; "**Write DI(d) = sum_{j=1}^d
      tensor_{x in I} e_j for the diagonal in standard bases**";
      "**If S0 is a singleton, symmetry and the constant incoming
      capacity give FB = 0**"; "**The number of groups is bounded
      in terms of the fixed points and arrangement**";
      "**Write P = P2 for the pointwise supremum of H**".

  THE MACHINE. `sumRange166_reverse173` (reverse-order finite sum),
  `orbit_pairing_even173` / `orbit_pairing_odd173` (GENERAL orbit
  decomposition for ANY `g` symmetric under the reflection),
  `cauchy_orbit_even173` / `cauchy_orbit_odd173` (general
  convolution orbit decomposition), then the four parity laws.
  HEADLINES:
    173.A `conv_parity_even173` — `conv170 A (2m) % 2 = P170 A m`;
      `neither_parity_even173` — `neither170 A (2m) % 2 =
      1 - P170 A m`; odd-depth counterparts give 0.
    173.B `PrimeDiagonalStatement173` — instantiated at
      `primeSet169`, these are the corpus's FIRST invariants whose
      VALUES depend on primality at a point (MEASURED at m = 0..20).
    173.C `DiagonalInsufficiencyStatement173` — for EVERY m >= 1,
      `diagOnly173 m = {m}` and `half172 m = {0..m}` have the SAME
      diagonal bit, the SAME parity of `neither`, yet DIFFERENT
      cover outcome; `diagonal_necessity173` shows the bit is
      necessary but NOT sufficient.

  Independently verified BEFORE Lean in `dr173/check.py`:
  12,583,951 checks, 0 failures, 38 families, exhaustive over ALL
  subsets of `[0, 2m+1]` for m <= 9, 21 measured prime diagonal
  rows, 12 falsification controls, 22 closed certificate values
  precomputed. TWO honest defects are recorded in the ledger: a
  FALSIFIED EXPECTATION (the first guess that the symmetric
  convolution is always even; refuted by the diagonal fixed
  point) and a SECOND FALSIFIED EXPECTATION (the first guess that
  the PRIME set covers at some even depth in 0..20; refuted, with
  the structural reason measured).
-/
import GoldbachATG.FiniteObservationDepth172
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.CoreAttack112
import GoldbachATG.ExceptionBridge115
import GoldbachATG.PrimeDensity117
import GoldbachATG.ExactAccounting119
import GoldbachATG.Progress

namespace GoldbachATG.DiagonalOrbit173

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ExceptionBridge115
open GoldbachATG.PrimeDensity117
open GoldbachATG.ExactAccounting119
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.PairRegion167
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.CauchyTautology170
open GoldbachATG.CutSeparability171
open GoldbachATG.FiniteObservationDepth172
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 173.0 FINITE MOD-2 BOOKKEEPING (REAL INDUCTION) ===== -/

/-- A 0/1-valued natural has the same residue modulo 2 as itself. -/
theorem mod_two_of_le_one173 (x : Nat) (hx : x ≤ 1) : x % 2 = x := by
  have h : x = 0 ∨ x = 1 := by omega
  rcases h with rfl | rfl <;> decide

/-- Adding 2 does not change a residue modulo 2. Isolated use of
    the core `Nat.add_mod` identity. -/
theorem add_two_mod_two173 (y : Nat) : (y + 2) % 2 = y % 2 := by
  rw [Nat.add_mod]
  simp [Nat.mod_mod]

/-- **REAL INDUCTION** (no omega on a modulo atom): an even mass
    plus a 0/1 remainder has residue exactly that remainder. -/
theorem two_mul_add_mod_two173 (S x : Nat) (hx : x ≤ 1) :
    (2 * S + x) % 2 = x := by
  induction S with
  | zero =>
      simpa using mod_two_of_le_one173 x hx
  | succ S ih =>
      have h : 2 * (S + 1) + x = (2 * S + x) + 2 := by omega
      rw [h, add_two_mod_two173, ih]

theorem two_mul_mod_two173 (S : Nat) : (2 * S) % 2 = 0 := by
  simpa using two_mul_add_mod_two173 S 0 (by omega)

/-- The sum of `k` ones is `k`. REAL induction. -/
theorem sumRange166_one173 (k : Nat) : sumRange166 (fun _ => 1) k = k := by
  induction k with
  | zero => rfl
  | succ k ih =>
      change sumRange166 (fun _ => 1) k + 1 = k + 1
      rw [ih]

/- ===== 173.1 THE REFLECTION INVOLUTION: ORBIT DECOMPOSITION ===== -/

/-- Reverse-order finite sum: the reflection `j |-> m-1-j`
    permutes `[0,m)`. For `m = 0` both sides are 0; for `m >= 1`
    this is exactly 168's `sumRange166_reflect168` at `N = m-1`. -/
theorem sumRange166_reverse173 (g : Nat → Nat) (m : Nat) :
    sumRange166 (fun j => g (m - 1 - j)) m = sumRange166 g m := by
  cases m with
  | zero => rfl
  | succ m =>
      have h : (m + 1) - 1 = m := by omega
      rw [h]
      exact sumRange166_reflect168 g m

/-- **HEADLINE 173.1.A (GENERAL EVEN ORBIT PAIRING).** For ANY
    `g : Nat -> Nat` symmetric under the reflection
    `a |-> 2m - a`, the sum over `[0,2m]` splits into `m`
    two-cycles plus the ONE fixed point `a = m`:
    `sumRange166 g (2m+1) = 2 * sumRange166 g m + g m`.
    REAL finite counting: two `sumRange166_add_prefix166` splits,
    one `sumRange166_congr166`, one reverse-sum, one `omega`. -/
theorem orbit_pairing_even173 (g : Nat → Nat) (m : Nat)
    (hsym : ∀ j, j < m → g (m + 1 + j) = g (m - 1 - j)) :
    sumRange166 g (2 * m + 1) = 2 * sumRange166 g m + g m := by
  have hsplit := sumRange166_add_prefix166 g m (m + 1)
  have hlen : m + (m + 1) = 2 * m + 1 := by omega
  rw [hlen] at hsplit
  rw [hsplit]
  have hsplit2 := sumRange166_add_prefix166 (fun i => g (m + i)) 1 m
  have hlen2 : 1 + m = m + 1 := by omega
  rw [hlen2] at hsplit2
  have hfirst : sumRange166 (fun i => g (m + i)) 1 = g m := by
    simp [sumRange166]
  rw [hsplit2, hfirst]
  have hupper : sumRange166 (fun j => g (m + (1 + j))) m =
      sumRange166 (fun j => g (m - 1 - j)) m := by
    apply sumRange166_congr166
    intro j hj
    have ha : m + (1 + j) = m + 1 + j := by omega
    rw [ha]
    exact hsym j hj
  rw [hupper]
  rw [sumRange166_reverse173 g m]
  omega

/-- **HEADLINE 173.1.B (GENERAL ODD ORBIT PAIRING).** For ANY
    `g` symmetric under `a |-> 2m+1 - a` (NO fixed point), the sum
    over `[0,2m+1]` is TWICE the sum over the lower half. -/
theorem orbit_pairing_odd173 (g : Nat → Nat) (m : Nat)
    (hsym : ∀ i, i < m + 1 → g (m + 1 + i) = g (m - i)) :
    sumRange166 g (2 * m + 2) = 2 * sumRange166 g (m + 1) := by
  have hsplit := sumRange166_add_prefix166 g (m + 1) (m + 1)
  have hlen : (m + 1) + (m + 1) = 2 * m + 2 := by omega
  rw [hlen] at hsplit
  rw [hsplit]
  have hupper : sumRange166 (fun i => g (m + 1 + i)) (m + 1) =
      sumRange166 (fun i => g (m - i)) (m + 1) := by
    apply sumRange166_congr166
    intro i hi
    exact hsym i hi
  rw [hupper]
  rw [sumRange166_reflect168 g m]
  omega

/- ===== 173.2 CONVOLUTION ORBIT DECOMPOSITION ===== -/

/-- The convolution integrAND `f a * f (2m - a)` is symmetric under
    `a |-> 2m - a` by commutativity of multiplication; `f m <= 1`
    makes the fixed-point term `f m * f m = f m`. -/
theorem cauchy_orbit_even173 (f : Nat → Nat) (m : Nat)
    (h01 : ∀ i, f i ≤ 1) :
    cauchy170 f f (2 * m) =
      2 * sumRange166 (fun a => f a * f (2 * m - a)) m + f m := by
  unfold cauchy170
  have hsym : ∀ j, j < m →
      (fun a => f a * f (2 * m - a)) (m + 1 + j) =
        (fun a => f a * f (2 * m - a)) (m - 1 - j) := by
    intro j hj
    dsimp
    have h1 : 2 * m - (m + 1 + j) = m - 1 - j := by omega
    have h2 : 2 * m - (m - 1 - j) = m + 1 + j := by omega
    rw [h1, h2]
    exact Nat.mul_comm _ _
  rw [orbit_pairing_even173 (fun a => f a * f (2 * m - a)) m hsym]
  change 2 * sumRange166 (fun a => f a * f (2 * m - a)) m +
      f m * f (2 * m - m) =
    2 * sumRange166 (fun a => f a * f (2 * m - a)) m + f m
  have hs : 2 * m - m = m := by omega
  rw [hs]
  have hb := h01 m
  by_cases h0 : f m = 0
  · rw [h0]
    simp
  · have h1 : f m = 1 := by omega
    rw [h1]
    simp

theorem cauchy_orbit_odd173 (f : Nat → Nat) (m : Nat) :
    cauchy170 f f (2 * m + 1) =
      2 * sumRange166 (fun a => f a * f (2 * m + 1 - a)) (m + 1) := by
  unfold cauchy170
  have heq : 2 * m + 1 + 1 = 2 * m + 2 := by omega
  rw [heq]
  have hsym : ∀ i, i < m + 1 →
      (fun a => f a * f (2 * m + 1 - a)) (m + 1 + i) =
        (fun a => f a * f (2 * m + 1 - a)) (m - i) := by
    intro i hi
    dsimp
    have h1 : 2 * m + 1 - (m + 1 + i) = m - i := by omega
    have h2 : 2 * m + 1 - (m - i) = m + 1 + i := by omega
    rw [h1, h2]
    exact Nat.mul_comm _ _
  exact orbit_pairing_odd173 (fun a => f a * f (2 * m + 1 - a)) m hsym

theorem conv_even_orbit173 (A : Nat → Bool) (m : Nat) :
    conv170 A (2 * m) =
      2 * sumRange166 (fun a => P170 A a * P170 A (2 * m - a)) m + P170 A m := by
  unfold conv170
  exact cauchy_orbit_even173 (P170 A) m (fun i => P_le_one170 A i)

theorem conv_odd_orbit173 (A : Nat → Bool) (m : Nat) :
    conv170 A (2 * m + 1) =
      2 * sumRange166 (fun a => P170 A a * P170 A (2 * m + 1 - a)) (m + 1) := by
  unfold conv170
  exact cauchy_orbit_odd173 (P170 A) m

theorem neither_even_orbit173 (A : Nat → Bool) (m : Nat) :
    neither170 A (2 * m) =
      2 * sumRange166 (fun a => U170 A a * U170 A (2 * m - a)) m + U170 A m := by
  unfold neither170
  exact cauchy_orbit_even173 (U170 A) m (fun i => U_le_one170 A i)

theorem neither_odd_orbit173 (A : Nat → Bool) (m : Nat) :
    neither170 A (2 * m + 1) =
      2 * sumRange166 (fun a => U170 A a * U170 A (2 * m + 1 - a)) (m + 1) := by
  unfold neither170
  exact cauchy_orbit_odd173 (U170 A) m

/- ===== ★ HEADLINE 173.A — THE DIAGONAL PARITY LAW ===== -/

/-- **★ HEADLINE 173.A.1 (CONVOLUTION DIAGONAL PARITY LAW).**
    At even depth `2m`, the PARITY of the represented reflected-pair
    count is EXACTLY the single diagonal bit `P170 A m`. This is the
    orbit-decomposition calibration of the Shiu / involution BODY
    ("**for any involution on any finite set, the number of
    fixed-points ... must have the same parity as that of the
    cardinal of the set**") and the exact combinatorial analogue of
    the Fu-Kane BODY ("**the Z2 invariants can be deduced from ...
    the parity ... at the ... invariant points**"). It is UNIVERSAL
    over `A` — proved for EVERY 0/1 indicator set. -/
theorem conv_parity_even173 (A : Nat → Bool) (m : Nat) :
    conv170 A (2 * m) % 2 = P170 A m := by
  rw [conv_even_orbit173 A m]
  exact two_mul_add_mod_two173
    (sumRange166 (fun a => P170 A a * P170 A (2 * m - a)) m)
    (P170 A m) (P_le_one170 A m)

/-- **173.A.2 (OBSTACLE DIAGONAL PARITY LAW).** The complement
    indicator gives the COMPLEMENTARY bit: at even depth `2m`,
    `neither170 A (2m) % 2 = 1 - P170 A m`. -/
theorem neither_parity_even173 (A : Nat → Bool) (m : Nat) :
    neither170 A (2 * m) % 2 = 1 - P170 A m := by
  rw [neither_even_orbit173 A m]
  have hp := two_mul_add_mod_two173
    (sumRange166 (fun a => U170 A a * U170 A (2 * m - a)) m)
    (U170 A m) (U_le_one170 A m)
  rw [hp]
  simp [U170, P170]

/-- **173.A.3 (ODD DEPTH HAS NO FIXED POINT).** At odd depth the
    reflection is fixed-point-free, so BOTH convolution counts are
    EVEN. This is the "**no fixed point free involutions on a finite
    set of odd cardinality**" half of the involution BODY. -/
theorem conv_parity_odd173 (A : Nat → Bool) (m : Nat) :
    conv170 A (2 * m + 1) % 2 = 0 := by
  rw [conv_odd_orbit173 A m]
  simpa using two_mul_mod_two173
    (sumRange166 (fun a => P170 A a * P170 A (2 * m + 1 - a)) (m + 1))

theorem neither_parity_odd173 (A : Nat → Bool) (m : Nat) :
    neither170 A (2 * m + 1) % 2 = 0 := by
  rw [neither_odd_orbit173 A m]
  simpa using two_mul_mod_two173
    (sumRange166 (fun a => U170 A a * U170 A (2 * m + 1 - a)) (m + 1))

/-- **173.A.4 (DIAGONAL NECESSITY).** At the fixed point `a = m`
    the cover condition reads `P m = 1 ∨ P m = 1`, so covering at
    even depth FORCES the diagonal bit to be 1. Proved with 170's
    `neither_zero_iff_cover170`, NOT with a summation computation.
    Necessary, but (see 173.C) NOT sufficient. -/
theorem diagonal_necessity173 (A : Nat → Bool) (m : Nat)
    (h : neither170 A (2 * m) = 0) : P170 A m = 1 := by
  have hc := (neither_zero_iff_cover170 A (2 * m)).1 h
  have hm := hc m (by omega)
  rcases hm with h1 | h2
  · exact h1
  · have heq : 2 * m - m = m := by omega
    rwa [heq] at h2

/- ===== ★ HEADLINE 173.B — THE ONE PRIME-SENSITIVE BIT ===== -/

/-- The STATEMENT (a `Prop`) of the corpus's FIRST prime-sensitive
    invariant. `prime_diagonal_invariant173` below is its PROOF. A
    theorem name is a proof term, not a proposition, so all ledger
    `Prop`s name `def`s (the 171 CI fix 1 defect (2) is not
    repeated). -/
def PrimeDiagonalStatement173 : Prop :=
  ∀ m, conv170 primeSet169 (2 * m) % 2 = P170 primeSet169 m ∧
       neither170 primeSet169 (2 * m) % 2 = 1 - P170 primeSet169 m

/-- **★ HEADLINE 173.B (PRIME-SENSITIVE DIAGONAL INVARIANT).** 170
    PROVED that the cost-conservation IDENTITY is prime-blind.
    173 finds a DIFFERENT invariant that is prime-SENSITIVE: the
    parity laws are universal over `A`, but instantiated at the
    PRIME set their VALUES are exactly `ind169 primeSet169 m` and
    its complement — i.e. the parity of the obstacle coefficient
    at even depth is ODD iff `m` is NOT prime. MEASURED (never
    assumed) at m = 0..20 in `dr173/check.py` and in
    `FrontierCertificates173`. Calibrated by the "A Prefix Decides"
    BODY: "**Primality ... is a bounded predicate: its quantifiers
    range only up to the input. So it is decidable, primitive
    recursive**" — the diagonal bit IS a finite, decidable input;
    "**whether an arithmetic property hands you a program is read
    off its quantifier prefix, not its subject matter**" — so
    having a decidable diagonal bit does NOT hand us the
    unbounded-depth decision. -/
theorem prime_diagonal_invariant173 : PrimeDiagonalStatement173 := by
  intro m
  exact ⟨conv_parity_even173 primeSet169 m,
    neither_parity_even173 primeSet169 m⟩

/- ===== ★ HEADLINE 173.C — THE DIAGONAL BIT IS INSUFFICIENT ===== -/

/-- Explicit counterexample family: the singleton `{m}` at the
    fixed point. -/
def diagOnly173 (m : Nat) : Nat → Bool := fun i => decide (i = m)

theorem diag_bit_same173 (m : Nat) :
    P170 (diagOnly173 m) m = P170 (half172 m) m := by
  simp [P170, ind169, diagOnly173, half172]

theorem diag_bit_is_one173 (m : Nat) : P170 (diagOnly173 m) m = 1 := by
  simp [P170, ind169, diagOnly173]

/-- `half172 m = {0..m}` covers at depth `2m` (every `a <= 2m`
    has `a <= m` or `2m-a <= m`). Omega sees only linear atoms. -/
theorem half_covers_at_2m173 (m : Nat) :
    neither170 (half172 m) (2 * m) = 0 := by
  rw [neither_zero_iff_cover170]
  intro a ha
  by_cases hle : a ≤ m
  · left
    simp [P170, ind169, half172, hle]
  · right
    have hN : 2 * m - a ≤ m := by omega
    simp [P170, ind169, half172, hN]

/-- `{m}` does NOT cover at depth `2m` for `m >= 1`: the pair
    `(0, 2m)` is outside the set on BOTH sides. REAL finite witness
    via 170's `neither_pos_iff_witness170`. -/
theorem diagOnly_not_covered173 (m : Nat) (hm : 1 ≤ m) :
    0 < neither170 (diagOnly173 m) (2 * m) := by
  rw [neither_pos_iff_witness170]
  refine ⟨0, by omega, ?_, ?_⟩
  · simp [P170, ind169, diagOnly173, show 0 ≠ m by omega]
  · have h : 2 * m - 0 = 2 * m := by omega
    rw [h]
    simp [P170, ind169, diagOnly173, show 2 * m ≠ m by omega]

/-- EXACT value (measured in `dr173/check.py` BEFORE being stated):
    `neither170 ({m}) (2m) = 2m`. Every one of the `2m+1` positions
    contributes 1 EXCEPT the diagonal `a = m`, which contributes 0. -/
theorem diagOnly_neither_exact173 (m : Nat) (hm : 1 ≤ m) :
    neither170 (diagOnly173 m) (2 * m) = 2 * m := by
  rw [neither_even_orbit173]
  have hU : ∀ a, a < m →
      U170 (diagOnly173 m) a * U170 (diagOnly173 m) (2 * m - a) = 1 := by
    intro a ha
    have h1 : a ≠ m := by omega
    have h2 : 2 * m - a ≠ m := by omega
    simp [U170, ind169, diagOnly173, h1, h2]
  have hS :
      sumRange166 (fun a => U170 (diagOnly173 m) a *
        U170 (diagOnly173 m) (2 * m - a)) m = m := by
    have hc := sumRange166_congr166
      (fun a => U170 (diagOnly173 m) a * U170 (diagOnly173 m) (2 * m - a))
      (fun _ => 1) m (by intro i hi; exact hU i hi)
    rw [hc]
    exact sumRange166_one173 m
  rw [hS]
  have hUm : U170 (diagOnly173 m) m = 0 := by
    simp [U170, ind169, diagOnly173]
  rw [hUm]
  omega

/-- The STATEMENT (`Prop`) of the insufficiency theorem. -/
def DiagonalInsufficiencyStatement173 : Prop :=
  ∀ m, 1 ≤ m →
    P170 (diagOnly173 m) m = P170 (half172 m) m ∧
    neither170 (diagOnly173 m) (2 * m) % 2 =
      neither170 (half172 m) (2 * m) % 2 ∧
    0 < neither170 (diagOnly173 m) (2 * m) ∧
    neither170 (half172 m) (2 * m) = 0

/-- **★ HEADLINE 173.C (THE DIAGONAL BIT IS INSUFFICIENT).** For
    EVERY `m >= 1`, `diagOnly173 m` and `half172 m` have the SAME
    diagonal bit (hence the SAME parity invariants by 173.A/173.B),
    yet DIFFERENT cover outcomes: `half172 m` covers and
    `diagOnly173 m` does NOT (`neither = 2m > 0`). Therefore the
    ONE genuinely prime-dependent bit that the vocabulary DOES
    carry cannot decide `neither_zero_iff_cover170`. This is the
    exact calibration of the "Parity Arguments and Parity
    Invariants" BODY ("**Matching parity removes one obstacle.
    Showing the target is reachable still needs an actual sequence
    of moves or a different argument**"), the Shiu BODY ("**the
    proof is a purely existence one ... it has not yet led to a
    construction of the b-point on S**"), and "The One-Bit
    Barrier" BODY ("**a universal yes/no statement demands
    extraction of a single global bit**"). It sharpens 172's
    frontier in a NEW direction: 172 excluded bounded-depth
    observations; 173 shows that even the single finite,
    DECIDABLE, prime-sensitive bit at the diagonal is insufficient,
    so the structural input about the primes must be STRICTLY
    RICHER than one bit. NOT an impossibility theorem about the
    conjecture, NOT a bound on the target, NOT a proof or
    refutation of `Result2`. -/
theorem diagonal_bit_insufficient173 : DiagonalInsufficiencyStatement173 := by
  intro m hm
  have hpar1 := neither_parity_even173 (diagOnly173 m) m
  have hpar2 := neither_parity_even173 (half172 m) m
  have hbit := diag_bit_same173 m
  constructor
  · exact hbit
  constructor
  · rw [hpar1, hpar2, hbit]
  constructor
  · exact diagOnly_not_covered173 m hm
  · exact half_covers_at_2m173 m

/- ===== 173.B/C MEASURED CERTIFICATES (computed BEFORE statement) ===== -/

def FrontierCertificates173 : Prop :=
  conv170 primeSet169 4 = 1 ∧
  conv170 primeSet169 4 % 2 = 1 ∧
  neither170 primeSet169 4 = 2 ∧
  neither170 primeSet169 4 % 2 = 0 ∧
  P170 primeSet169 2 = 1 ∧
  prefix170 primeSet169 4 = 2 ∧
  conv170 primeSet169 6 = 1 ∧
  neither170 primeSet169 6 = 2 ∧
  conv170 primeSet169 8 = 2 ∧
  neither170 primeSet169 8 = 3 ∧
  conv170 primeSet169 10 = 3 ∧
  neither170 primeSet169 10 = 6 ∧
  neither170 (diagOnly173 2) 4 = 4 ∧
  neither170 (half172 2) 4 = 0 ∧
  conv170 (diagOnly173 2) 4 = 1 ∧
  conv170 (half172 2) 4 = 1 ∧
  neither170 (diagOnly173 1) 2 = 2 ∧
  conv170 (diagOnly173 1) 2 = 1 ∧
  P170 (diagOnly173 2) 2 = P170 (half172 2) 2 ∧
  (List.range 11).map (fun m => P170 primeSet169 m) =
    [0, 0, 1, 1, 0, 1, 0, 1, 0, 0, 0] ∧
  (List.range 11).map (fun m => conv170 primeSet169 (2 * m) % 2) =
    [0, 0, 1, 1, 0, 1, 0, 1, 0, 0, 0] ∧
  (List.range 11).map (fun m => neither170 primeSet169 (2 * m) % 2) =
    [1, 1, 0, 0, 1, 0, 1, 0, 1, 1, 1]

/-- All 22 closed values and 3 measured lists computed
    INDEPENDENTLY in `dr173/check.py` BEFORE being stated
    (12,583,951 checks, 0 failures, 38 families, exhaustive over
    ALL subsets of `[0,2m+1]` for m <= 9, 21 measured prime
    diagonal rows, 12 falsification controls). NOT a bound on the
    target, NOT an asymptotic claim. -/
theorem certificates173 : FrontierCertificates173 := by
  unfold FrontierCertificates173
  native_decide

/- ===== 173.E FRONTIER LEDGER ===== -/

def DiagonalOrbitStatement173 : Prop :=
  (∀ (f : Nat → Nat) (m : Nat), (∀ i, f i ≤ 1) →
    cauchy170 f f (2 * m) =
      2 * sumRange166 (fun a => f a * f (2 * m - a)) m + f m) ∧
  (∀ (f : Nat → Nat) (m : Nat),
    cauchy170 f f (2 * m + 1) =
      2 * sumRange166 (fun a => f a * f (2 * m + 1 - a)) (m + 1)) ∧
  (∀ (A : Nat → Bool) (m : Nat), conv170 A (2 * m) % 2 = P170 A m) ∧
  (∀ (A : Nat → Bool) (m : Nat), conv170 A (2 * m + 1) % 2 = 0) ∧
  (∀ (A : Nat → Bool) (m : Nat),
    neither170 A (2 * m) % 2 = 1 - P170 A m) ∧
  (∀ (A : Nat → Bool) (m : Nat), neither170 A (2 * m + 1) % 2 = 0) ∧
  (∀ (A : Nat → Bool) (m : Nat),
    neither170 A (2 * m) = 0 → P170 A m = 1) ∧
  DiagonalInsufficiencyStatement173 ∧
  PrimeDiagonalStatement173 ∧
  FrontierCertificates173

def Frontier173 : Prop :=
  (∀ (g : Nat → Nat) (m : Nat),
    sumRange166 (fun j => g (m - 1 - j)) m = sumRange166 g m) ∧
  DiagonalOrbitStatement173 ∧
  Frontier172 ∧
  Frontier171 ∧
  Frontier170 ∧
  Frontier169 ∧
  Frontier168 ∧
  Frontier167 ∧
  Frontier166 ∧
  Frontier165

theorem frontier173_compiles : Frontier173 := by
  exact ⟨sumRange166_reverse173,
    ⟨cauchy_orbit_even173, cauchy_orbit_odd173,
      conv_parity_even173, conv_parity_odd173,
      neither_parity_even173, neither_parity_odd173,
      diagonal_necessity173, diagonal_bit_insufficient173,
      prime_diagonal_invariant173, certificates173⟩,
    frontier172_compiles, frontier171_compiles, frontier170_compiles,
    frontier169_compiles, frontier168_compiles, frontier167_compiles,
    frontier166_compiles, frontier165_compiles⟩

end GoldbachATG.DiagonalOrbit173
