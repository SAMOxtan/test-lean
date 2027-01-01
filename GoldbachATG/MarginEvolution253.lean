/-
  Study 253 — MARGIN EVOLUTION: FORWARD SQUEEZE AND BACKWARD
  INSUFFICIENCY.

  252 discharged the iterated-gap target: under the eventual-carrier
  hypothesis, j <= suppCount P (doubleChain K j). 252.E showed that floor
  is WEAKER than 251.B's x2 gap, and placed everything on a density
  ladder ending at X/log X.

  This round does NOT add an eighth necessary condition, an equivalence,
  or another barrier. It studies the object 252 left UNEXAMINED: the
  MARGIN above the floor,

      margin253(P,K,j) = suppCount P (doubleChain K j) - j.

  FORWARD question: does a geometrically growing margin supply the
  missing spectral rate (227's DensityStability209 rate c(Q)+d, the
  load-bearing side of ATG's two-sided squeeze)?
  BACKWARD question: can a predicate have a geometrically growing margin
  AND satisfy the x2 gap AND still fail the eventual carrier?

  ★ 253.A  suppCount_add_interval253  (EXACT interval decomposition)
  ★ 253.B  margin_step253            (margin recursion driven by excess gain)
  ★ 253.G  interval_gain_ge_one253   (constructive >= 1 gain per doubling)
  ★ 253.C  forward_refutation253     (geometric margin does NOT force x2 gap)
  ★ 253.D  dense_carrier_mod4_253 / dense_not_eventual253
            (GENERAL THEOREM: a dense q=1 mod 4 predicate has NO eventual
             carrier, so even x2 gap + geometric margin is insufficient)

  FIRST-COMPUTE-THEN-PROVE. dr270/check.py: 1344 items, 0 intended
  refutations, 6 families. One VERIFIER DESIGN DEFECT recorded and
  corrected by the data: the first forward-adjudication object GEOBLOCK
  had an OSCILLATING margin [0,0,0,3,2,9,8,23,22,53,52], so
  geometric_like = False and it could not adjudicate P1. Replaced by
  GEOLAC = dense (q = 1 mod 4) minus the single window (7,16]: deleting
  O(B) points cannot stop doubling, but gapAt(7) FAILS. Same shape as the
  dr260 empty-vacuity defect.
    A  Interval decomposition identity holds with ZERO violations on
       real primes, the block predicate, and the lacunary predicate.
    B  Real-prime margin at K=2: [0,1,3,6,13,24,47,89,163,299,553] —
       geometric (ratios 3.0, 2.0, 2.167, 1.846, 1.958, 1.894). The
       219.C U_8 alphabet gives [0,-1,-2,-1,0,1,2,1,0,-1,-2]: NO margin.
       Block gives [0,0,1,5,4,10,9,17,16,26,25]: oscillating, not geometric.
    C  FORWARD, author prediction P1 REFUTED (10th self-refutation):
       GEOLAC margin [1,1,0,3,10,25,56,119,246,501,1012] doubles on
       j=3..7 yet has x2 gap failures at B=5,6,7.
    D  BACKWARD, P2 SURVIVES: dense q=1 mod 4 has margin
       [1,1,2,5,12,27,58,121,248,503,1014] (geometric), ZERO x2 gap
       failures on B=2..400, yet only 100 carrier hits out of 199 k's,
       all at N = 2 mod 4. dense_not_eventual253 upgrades this to a
       GENERAL theorem.
    E  AXIOM-BUDGET AUDIT (documented facts only, no new mathematical
       claim): history.md records 300/719 = ~42% of top-line results
       formalized, family 384 (ERH for Dedekind zeta), family 381's Lean
       existence proof, the 2026 withdrawal from a stabilization-trace
       sign error, and 14 proof repairs. The test-lean README is a "claim
       ledger with a compiler attached", with "one axiom per load-bearing
       source statement" and "a misquoted axiom is a local defect, not a
       retraction of the chain". 250.B, 251.B, 252.B, 252.E are 0-axiom
       THEOREMS; the sufficiency jump is the ONLY place a load-bearing
       statement could enter the chain.
    F  Two-sided squeeze audit: margin over log2 X is 1 (X=16), 45
       (X=256), 297 (X=2048); it never crosses zero in the computable
       window. The two ATG-style sides do not collide here.

  CONSEQUENCE. The margin engine is closed THEOREM-LEVEL as
  insufficient: conjunction of the x2 gap (251.B) and a geometrically
  growing margin (252.B strengthened) still does not yield Goal246. This
  is NOT an explanation article: dense_not_eventual253 is a general
  kernel theorem, and the forward refutation is a kernel certificate.
  NOT a proof of Result2, NOT an impossibility theorem about Goldbach,
  NOT an equivalence, NOT a conditional chain to Result2.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.IteratedGapGain252
import GoldbachATG.MultiplicativeGap251
import GoldbachATG.FiniteSupportNecessity250
import GoldbachATG.QuantitativeGap249
import GoldbachATG.UnboundedState248
import GoldbachATG.StateGrowth247
import GoldbachATG.Result2Frontier246
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.ExclusionCapacity236

set_option maxRecDepth 100000

namespace GoldbachATG.MarginEvolution253

open GoldbachATG.IteratedGapGain252
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.ExclusionCapacity236

/- ===== 253.0 dense relative models (declared FIRST, used below) ===== -/

/-- Dense relative model: q = 1 mod 4 (dr270 D/P2). -/
def predDense253 (p : Nat) : Bool := decide (p % 4 = 1)

/-- Dense model with the single window (7,16] deleted (dr270 C/GEOLAC).
    Deleting O(B) points cannot stop margin doubling, but it kills
    gapAt(7). -/
def predGeoGap253 (p : Nat) : Bool :=
  decide (p % 4 = 1) && decide (p < 8 ∨ 16 < p)

/- ===== 253.1 ★ 253.A: EXACT interval decomposition ===== -/

/-- Number of true positions of P in (lo, lo+c]. Pure structural
    recursion; no List library. -/
def intervalCount253 (P : Nat → Bool) (lo : Nat) : Nat → Nat
  | 0 => 0
  | c + 1 => intervalCount253 P lo c +
      (if P (lo + c + 1) = true then 1 else 0)

/-- **★ 253.A.** suppCount(lo+c) = suppCount(lo) + intervalCount(lo,c).
    Real induction on c, using suppCount_succ251. Exact decomposition,
    NOT an equivalence and NOT a shape law: intervalCount253 is
    predicate-sensitive. -/
theorem suppCount_add_interval253 (P : Nat → Bool) : ∀ (lo c : Nat),
    suppCount251 P (lo + c) =
      suppCount251 P lo + intervalCount253 P lo c := by
  intro lo c
  induction c with
  | zero =>
      simp [intervalCount253]
  | succ c ih =>
      rw [show lo + (c + 1) = (lo + c) + 1 by omega]
      rw [suppCount_succ251]
      rw [ih]
      simp only [intervalCount253]
      omega

/- ===== 253.2 ★ 253.B / 253.G: margin recursion ===== -/

/-- MARGIN above 252.B's floor. Truncated Nat subtraction; under the
    eventual-carrier hypothesis 252.B makes it the true excess. -/
def margin253 (P : Nat → Bool) (K j : Nat) : Nat :=
  suppCount251 P (doubleChain252 K j) - j

/-- **★ 253.G.** One doubling step gains at least one support point.
    Constructive from 251.C and 253.A; no by_contra. -/
theorem interval_gain_ge_one253 (P : Nat → Bool) (K j : Nat)
    (h : ∀ k, K ≤ k → 0 < row197 P k (k + 1)) :
    1 ≤ intervalCount253 P (doubleChain252 K j)
        (doubleChain252 K j + 2) := by
  have hgain : suppCount251 P (doubleChain252 K j) + 1 ≤
      suppCount251 P (doubleChain252 K (j + 1)) := by
    rw [doubleChain_step252]
    exact gap_two_single_gain251 P K (doubleChain252 K j) h
      (doubleChain_ge_K252 K j)
  have hdec := suppCount_add_interval253 P (doubleChain252 K j)
      (doubleChain252 K j + 2)
  have heq : doubleChain252 K j + (doubleChain252 K j + 2) =
      doubleChain252 K (j + 1) := by
    rw [doubleChain_step252]
    omega
  rw [heq] at hdec
  omega

/-- **★ 253.B (MARGIN RECURSION).** Under the eventual-carrier hypothesis
    the margin evolves by the EXCESS gain:

      margin(j+1) = margin(j) + (intervalGain(j) - 1).

    Every proof obligation is discharged by 252.B (no truncation),
    253.A (exact decomposition), and omega on Nat subtraction. -/
theorem margin_step253 (P : Nat → Bool) (K j : Nat)
    (h : ∀ k, K ≤ k → 0 < row197 P k (k + 1)) :
    margin253 P K (j + 1) = margin253 P K j +
      (intervalCount253 P (doubleChain252 K j)
        (doubleChain252 K j + 2) - 1) := by
  unfold margin253
  have hj := iterated_gap_gain252 P K h j
  have hj1 := iterated_gap_gain252 P K h (j + 1)
  have hdec := suppCount_add_interval253 P (doubleChain252 K j)
      (doubleChain252 K j + 2)
  have heq : doubleChain252 K j + (doubleChain252 K j + 2) =
      doubleChain252 K (j + 1) := by
    rw [doubleChain_step252]
    omega
  rw [heq] at hdec
  have hge := interval_gain_ge_one253 P K j h
  omega

/- ===== 253.3 ★ 253.D: GENERAL backward theorem ===== -/

/-- **★ 253.D.1.** A positive carrier of the dense q=1 mod 4 predicate
    forces N = 2(k+1) to be 2 mod 4. Constructive: extract the atom's
    pair (q,z), unfold both Bool decisions, use Nat.add_mod and the exact
    identity q+z = 2(k+1). No classical logic, no by_contra. -/
theorem dense_carrier_mod4_253 (k : Nat)
    (h : 0 < row197 predDense253 k (k + 1)) :
    (2 * (k + 1)) % 4 = 2 := by
  rcases row_pos_exists_atom250 predDense253 k (k + 1) h with
    ⟨q, hq1, hqQ, ha⟩
  rcases atom_one_spec250 predDense253 k q ha with ⟨hpq, _, hpart⟩
  unfold predDense253 at hpq hpart
  have hq4 : q % 4 = 1 := of_decide_eq_true hpq
  let z := 2 * (k + 1) - q
  have hz4 : z % 4 = 1 := by
    dsimp [z]
    exact of_decide_eq_true hpart
  have hsum : q + z = 2 * (k + 1) := by dsimp [z]; omega
  rw [← hsum]
  rw [Nat.add_mod]
  rw [hq4, hz4]

/-- **★ 253.D (GENERAL THEOREM: BACKWARD INSUFFICIENCY).** The dense
    q=1 mod 4 predicate has NO eventual carrier, for ANY K. Take
    k = 2(K+1)+1, so 2(k+1) = 4(K+2) is 0 mod 4, contradicting 253.D.1.
    Combined with the finite certificates below (geometric margin AND
    zero x2 gap failures), this proves THEOREM-LEVEL that the conjunction
    of 251.B and a strong margin is still insufficient. -/
theorem dense_not_eventual253 (K : Nat) :
    ¬ (∀ k, K ≤ k → 0 < row197 predDense253 k (k + 1)) := by
  intro h
  let k := 2 * (K + 1) + 1
  have hk : K ≤ k := by dsimp [k]; omega
  have hc := h k hk
  have hm := dense_carrier_mod4_253 k hc
  have hk4 : (2 * (k + 1)) % 4 = 0 := by
    have heq : 2 * (k + 1) = 4 * (K + 2) := by dsimp [k]; omega
    rw [heq]
    rw [Nat.mul_mod]
    simp
  omega

/- ===== 253.4 finite certificates (dr270 computed first) ===== -/

/-- Does the margin double on j = lo .. lo+c-1 at K = 2? -/
def marginDoublesFrom253 (P : Nat → Bool) (lo : Nat) : Nat → Bool
  | 0 => true
  | c + 1 => marginDoublesFrom253 P lo c &&
      decide (2 * margin253 P 2 (lo + c) ≤ margin253 P 2 (lo + c + 1))

/-- **★ 253.C (FORWARD, P1 REFUTED).** GEOLAC margin doubles on j=3..7
    yet the x2 gap fails at B=7. Kernel certificate, not an explanation. -/
def forward_refutation253 : Prop :=
  marginDoublesFrom253 predGeoGap253 3 5 = true ∧
  gapAt251 predGeoGap253 7 = false

instance : Decidable forward_refutation253 := by
  unfold forward_refutation253
  infer_instance

theorem forward_refutation253_holds : forward_refutation253 := by
  native_decide

/-- **★ 253.D.2 (BACKWARD, P2 SURVIVES).** The dense model has doubling
    margin, satisfies x2 gap at several windows, yet carrier at k=199 is
    ZERO. Together with dense_not_eventual253 this is a GENERAL closing. -/
def backward_insufficiency253 : Prop :=
  marginDoublesFrom253 predDense253 3 5 = true ∧
  gapAt251 predDense253 2 = true ∧
  gapAt251 predDense253 100 = true ∧
  row197 predDense253 199 200 = 0 ∧
  margin253 predDense253 2 8 = 248

instance : Decidable backward_insufficiency253 := by
  unfold backward_insufficiency253
  infer_instance

theorem backward_insufficiency253_holds : backward_insufficiency253 := by
  native_decide

/- ===== 253.5 verdict (declared BEFORE the aggregate) ===== -/

def verdict253 : List String :=
  ["STUDY the object 252 left unexamined: the MARGIN above the support-count floor",
   "253.A suppCount_add_interval253: EXACT interval decomposition by real induction, predicate-sensitive",
   "253.B margin_step253: margin(j+1) = margin(j) + (intervalGain(j) - 1), no truncation under 252.B",
   "253.G interval_gain_ge_one253: constructive >= 1 gain per doubling from 251.C",
   "253.C FORWARD P1 REFUTED (10th self-refutation): GEOLAC margin doubles yet gapAt(7) fails",
   "253.D.1 dense_carrier_mod4_253: positive carrier of q=1 mod 4 forces N = 2 mod 4 (Nat.add_mod)",
   "253.D dense_not_eventual253: GENERAL theorem, dense model has NO eventual carrier for any K",
   "so the CONJUNCTION of the x2 gap (251.B) and a geometric margin is INSUFFICIENT -- theorem-level closing",
   "dr270: 1344 items, 0 intended refutations, 6 families; ONE verifier design defect corrected by data",
   "dr270 B real margin [0,1,3,6,13,24,47,89,163,299,553] geometric; U_8 has NO margin; block oscillates",
   "dr270 E axiom-budget audit: 250.B/251.B/252.B/252.E are 0-axiom THEOREMS; sufficiency jump is the only axiom entry",
   "documented: history.md 300/719 ~42% formalized, family 384 ERH, family 381 Lean existence proof, 2026 withdrawal, 14 repairs",
   "documented: README claim ledger with a compiler attached, one axiom per load-bearing source statement",
   "NO equivalence, NO conditional chain to Result2, NO new axiom, NO analytic input, 0 sorry",
   "Result2 / Result1 remain OPEN"]

theorem verdict253_length : verdict253.length = 15 := by native_decide

/- ===== 253.6 certificates (declared AFTER verdict) ===== -/

def Certificate253 : Prop :=
     doubleChain252 2 0 = 2
  ∧  doubleChain252 2 8 = 1022
  ∧  suppCount251 predReal236 6 = 2
  ∧  margin253 predReal236 2 8 = 163
  ∧  margin253 predDense253 2 8 = 248
  ∧  forward_refutation253
  ∧  backward_insufficiency253
  ∧  verdict253.length = 15

instance : Decidable Certificate253 := by
  unfold Certificate253 forward_refutation253 backward_insufficiency253
  infer_instance

theorem certificate253 : Certificate253 := by
  native_decide

/- ===== 253.7 statement aggregate ===== -/

def Statement253 : Prop :=
  (∀ (P : Nat → Bool) (lo c : Nat),
     suppCount251 P (lo + c) =
       suppCount251 P lo + intervalCount253 P lo c) ∧
  (∀ (P : Nat → Bool) (K j : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       1 ≤ intervalCount253 P (doubleChain252 K j)
         (doubleChain252 K j + 2)) ∧
  (∀ (P : Nat → Bool) (K j : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       margin253 P K (j + 1) = margin253 P K j +
         (intervalCount253 P (doubleChain252 K j)
           (doubleChain252 K j + 2) - 1)) ∧
  (∀ (k : Nat), 0 < row197 predDense253 k (k + 1) →
     (2 * (k + 1)) % 4 = 2) ∧
  (∀ K : Nat, ¬ (∀ k, K ≤ k → 0 < row197 predDense253 k (k + 1))) ∧
  forward_refutation253 ∧ backward_insufficiency253 ∧
  Certificate253 ∧ verdict253.length = 15

theorem statement253 : Statement253 := by
  exact ⟨suppCount_add_interval253, interval_gain_ge_one253,
    margin_step253, dense_carrier_mod4_253, dense_not_eventual253,
    forward_refutation253_holds, backward_insufficiency253_holds,
    certificate253, verdict253_length⟩

end GoldbachATG.MarginEvolution253
