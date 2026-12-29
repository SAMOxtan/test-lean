/-
  Study 212 — Dissolve the LAST apparently informative middle layer.

  Continuous reading: ResidueClassRigidity191.lean
  (primeB_mod4_191 : primeB q -> q=2 or q%4=1 or q%4=3;
   classWitness191; halfCount_pos_of_classWitness191; 191.F.3),
  RouteADissection196.lean (196.A result2_iff_two_class_witness196),
  SingleLayerDissolution195.lean (195.C halfCount_iff_gramAtom195,
   result2_iff_single_layer195), ColumnCertificate198.lean
  (UniformColumns198), PrerequisiteClosure199.lean (199.C).

  FIRST-PRINCIPLES QUESTION
  -------------------------
  196.A says Result2 is EXACTLY the eventual supply of a class witness
  in r=1 or r=3, and 196's commentary called this "A HAS A POSITIVE BONE"
  / "not an indivisible kernel" (191.E's two mod-4 half-axes require
  DIFFERENT witness types). But is that SPLIT informative, or is it just
  a free mod-4 arithmetic identity? This file answers by a kernel theorem.

  Since primeB q = true and q odd already force q % 4 ∈ {1,3}
  (primeB_mod4_191 kills the q=2 branch), the disjunction
  `classWitness191 N 1 ∨ classWitness191 N 3` is EQUIVALENT to the
  plain witness `∃ q ≤ N/2, q odd, primeB q, primeB (N-q)` for EVERY N.
  So 196.A's two-class split carries ZERO prime information: it is a
  shape law of the 170/181.B' family. The frontier collapses to the bare
  statement "two primes exist simultaneously", i.e. 195.C / 199.C.

  RESULT2 remains OPEN. 212.B/C are equivalences, not a proof; this is a
  genuine SIMPLIFICATION theorem (removing a layer mistakenly credited
  with content), not an impossibility theorem about Goldbach.
-/
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.RouteADissection196
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.ColumnCertificate198
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.IndependentScale182
import GoldbachATG.CoreAttack112

namespace GoldbachATG.ClassSplitDissolution212

open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.RouteADissection196
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.ColumnCertificate198
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112

/- ===== 212.1 THE PLAIN WITNESS ===== -/

/-- No mod-4 class annotation: just an odd q <= N/2 with q and N-q
    both prime in the real scan. -/
def PlainWitness212 (N : Nat) : Prop :=
  ∃ q, q ≤ N / 2 ∧ q % 2 = 1 ∧
    CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true

/-- ★ 212.A (THE DISSOLUTION). For EVERY N, 196.A's two-class witness
    disjunction is EQUIVALENT to the plain witness. Forward: drop the
    class annotation; q%4=1 or 3 gives q odd. Backward: primeB_mod4_191
    plus q odd kills the q=2 branch, so q%4 is 1 or 3; rebuild the
    corresponding classWitness191. This is a SHAPE LAW: no analytic
    input, no infinitude assumption, no new axiom. -/
theorem class_split_is_free212 (N : Nat) :
    (classWitness191 N 1 ∨ classWitness191 N 3) ↔
      PlainWitness212 N := by
  constructor
  · intro h
    rcases h with h | h
    · rcases h with ⟨q, hqle, hq4, hpq, hpc⟩
      refine ⟨q, hqle, ?_, hpq, hpc⟩
      omega
    · rcases h with ⟨q, hqle, hq4, hpq, hpc⟩
      refine ⟨q, hqle, ?_, hpq, hpc⟩
      omega
  · rintro ⟨q, hqle, hqodd, hpq, hpc⟩
    have hmod := primeB_mod4_191 q hpq
    rcases hmod with hq2 | hq1 | hq3
    · exfalso
      omega
    · exact Or.inl ⟨q, hqle, hq1, hpq, hpc⟩
    · exact Or.inr ⟨q, hqle, hq3, hpq, hpc⟩

/-- ★ 212.B (FRONTIER IN BARE FORM). Combine 196.A with 212.A:
    Result2 is exactly the eventual, k-uniform supply of a plain prime
    pair. The mod-4 split disappears entirely. -/
theorem result2_iff_plain_witness212 :
    Result2 ↔ ∃ K, ∀ k, K ≤ k → PlainWitness212 (2 * (k + 1)) := by
  rw [result2_iff_two_class_witness196]
  constructor
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    exact (class_split_is_free212 (2 * (k + 1))).1 (hK k hk)
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    exact (class_split_is_free212 (2 * (k + 1))).2 (hK k hk)

/-- ★ 212.C. The bare form is the SAME object as 195.C's single layer,
    199.C's uniform columns and 196's BaseHitFor196 on the real scan.
    Aggregates the four certified equivalences so the frontier is
    auditable in one kernel check. -/
theorem frontier_equivalences212 :
    (Result2 ↔ ∃ K, ∀ k, K ≤ k → PlainWitness212 (2 * (k + 1))) ∧
    (Result2 ↔ SingleLayerHit195) ∧
    (UniformColumns198 ↔ Result2) ∧
    (BaseHitFor196 primePred182 ↔ BaseHit179) ∧
    (UniformColumns198 ↔ BaseHit179) := by
  exact ⟨result2_iff_plain_witness212, result2_iff_single_layer195,
    uniformColumns_iff_result2_199, baseHitFor_real_is_frontier196,
    uniformColumns_iff_baseHit199⟩

/- ===== 212.2 THE SHAPE-FREE LAW, STATED EXPLICITLY ===== -/

/-- ★ 212.D. For ANY q with primeB q = true and q odd, q%4 is 1 or 3.
    This is the whole content of 196.A's "two half-axes need different
    witness types", isolated as a predicate-independent consequence of
    the divisor scan's own spec. -/
theorem odd_prime_class212 (q : Nat)
    (hpq : CoreAttack112.primeB q = true) (hodd : q % 2 = 1) :
    q % 4 = 1 ∨ q % 4 = 3 := by
  have h := primeB_mod4_191 q hpq
  rcases h with h2 | h1 | h3
  · omega
  · exact Or.inl h1
  · exact Or.inr h3

/- ===== 212.3 STATEMENT AGGREGATE ===== -/

def Statement212 : Prop :=
  (∀ N, (classWitness191 N 1 ∨ classWitness191 N 3) ↔ PlainWitness212 N) ∧
  (Result2 ↔ ∃ K, ∀ k, K ≤ k → PlainWitness212 (2 * (k + 1))) ∧
  (Result2 ↔ SingleLayerHit195) ∧
  (UniformColumns198 ↔ Result2) ∧
  (∀ q, CoreAttack112.primeB q = true → q % 2 = 1 → q % 4 = 1 ∨ q % 4 = 3)

theorem statement212 : Statement212 := by
  exact ⟨class_split_is_free212, result2_iff_plain_witness212,
    result2_iff_single_layer195, uniformColumns_iff_result2_199,
    odd_prime_class212⟩

end GoldbachATG.ClassSplitDissolution212
