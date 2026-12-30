/-
  Round 235 (English). The second coordinate, really constructed.

  The user required real reasoning AND Lean certification of the theory,
  not a restatement of an idea. This round executes Study 234's declared
  falsifiable step: place (p, N-p, q) in a two-dimensional L1 lattice using
  the pigeonhole degree as the height, compute e = w - s_A, and test e>0,
  growth in N, and predicate sensitivity.

  NEW KERNEL THEOREM `exclude3_pigeonhole235`: a predicate excluding
  multiples of 3 beyond K must put at least half of its candidates (minus
  K+1) into one nonzero residue class; pure combinatorics, no analytic
  input. It holds for the real prime predicate and FAILS for the two
  relative models, so it separates them. dr252: 392 items / 0 failures /
  16 families.

  No theorem whose conclusion is Result2, no equivalence to Result2,
  no conditional typed-hypothesis theorem chained to Result2, no new
  axiom, no analytic input, no Mathlib, 0 sorry. Result2/Result1 OPEN.
-/
import GoldbachATG.SecondCoordinate235
import Rounds.Round234

namespace GoldbachATG.Rounds.Round235

open GoldbachATG.SecondCoordinate235

def chain235 : List String :=
  ["place (p,N-p,q) in L1 lattice with height h=deg(q*)",
   "prove w2=e2+sA2, so e2=2h exactly and grows with N",
   "partition candidates into three residue classes mod 3",
   "prove no-multiple-of-3 bounds the bad class by K+1",
   "prove exclude-3 pigeonhole (pure combinatorics)",
   "verify real predicate satisfies it, both relative models fail",
   "identify excess cand/6 as predicate-sensitive local gain",
   "locate remaining gap: quantifier direction, Omega>=3, missing L_c",
   "Result2 / Result1 remain OPEN"]

theorem chain235_length : chain235.length = 9 := by native_decide

def Z235_SecondCoordinate : Prop :=
  (∀ (P : Nat → Bool) k,
      countR235 P k 0 + countR235 P k 1 + countR235 P k 2 = cand235 P k) ∧
  (∀ (P : Nat → Bool) K k, noMult3_235 P K k = true →
      countR235 P k 0 ≤ K + 1) ∧
  (∀ (P : Nat → Bool) K k, noMult3_235 P K k = true →
      cand235 P k ≤ 2 * countR235 P k 1 + (K + 1) ∨
      cand235 P k ≤ 2 * countR235 P k 2 + (K + 1)) ∧
  (∀ h, w2_235 h = e2_235 h + sA2_235) ∧
  (∀ h, 1 ≤ h → abc_e2_235 h + 1 = e2_235 h) ∧
  Certificate235 ∧
  agenda235.length = 10 ∧
  chain235.length = 9

theorem Z235_holds : Z235_SecondCoordinate := by
  exact ⟨partition235, countBad_le235, exclude3_pigeonhole235,
    margin_identity235, abc_margin_identity235, certificate235,
    agenda235_length, chain235_length⟩

end GoldbachATG.Rounds.Round235
