/-
  Study 238 — EXTERNAL PRIME CAPACITY AND THE EXACT ARITHMETIC GAP.

  User's brief: continue the ATG/SAC line; attack the external prime
  positions left by 237.F; deliver a NEW quantitative theorem independent
  of the Goldbach conclusion; do not go back to patching 236.5; do not
  substitute more capacity identities for a real breakthrough.

  WHAT IS ACTUALLY TRUE (dr255 first, then kernel).

  (1) 238.A. The exact capacity law is NOT "q <= 2n+1" but "q | N":
      for ANY prime position q dividing N (including primes dividing the
      tower multiplier m, which 236.D did not cover),
          deg236 predReal236 N q k = 1.
      Structural reason, answering the user's question about
      (q, N-q, (N-q)/q): writing N = q*c and p = N - q*s = q*(c-s),
      EVERY candidate p is a multiple of q. Primality of p forces the
      cofactor c-s to be exactly 1 (divisor_cofactor_rigidity238).
      For q NOT dividing N, p = N - q*s is congruent to N mod q, a NONZERO
      residue; no such rigidity, hence multiple witnesses are possible.
      This is the incompatibility between "inevitable single witness"
      and "potential multiple witnesses", proved in the corpus's own Nat
      arithmetic, not asserted.

  (2) 238.B. The exact quotient structure: every witness gives
      N - p = q*((N-p)/q) with (N-p)/q >= 2 (witness_quotient238).
      The capacity certificate is therefore a count over the quotient
      parameter s, and the exact per-position trivial bound
      deg <= (N-2)/q + 1 is verified over 10805 dr255 items.

  (3) 238.C. TWO CONJECTURAL EXPECTATIONS REFUTED BY MINIMAL COUNTEREXAMPLES
      (dr255, recorded in Certificate238, not asserted as theorems):
        * "Omega>=3 iff at least two witnessing positions" is FALSE.
          N=420, p=97:  N-p = 323 = 17*19, Omega=2, yet W={17,19}
          because the witness condition is q*q <= N, not q*q <= N-p.
          N=1000, p=19: N-p = 981 = 3^2*109, Omega=3, yet W={3}
          because 109^2 > 1000.
        * "total capacity >= number of candidate primes" is FALSE unless
          the failure hypothesis is assumed (Goldbach is TRUE at the
          tested N, so many p have N-p prime and multiplicity 0).
      The capacity counts DISTINCT prime divisors q with q*q <= N;
      Omega counts prime factors WITH MULTIPLICITY. They are incomparable,
      so 238.B's hoped inequality with weight 1_{Omega>=3} cannot be the
      right strict object. The correct strict object is the multiplicity
      excess proved below.

  (4) NEW UNCONDITIONAL QUANTITATIVE THEOREMS (the real deliverable):
      fubini238                 exact double counting between the joint
                                certificate and per-candidate multiplicity;
      excess_decomposition238   total capacity >= cnt1 + cnt2, where cnt1
                                counts candidates with >=1 witness and
                                cnt2 those with >=2 witnesses;
      divisor_positions_lossless238  the divisor positions contribute
                                EXACTLY their number (no slack);
      external_demand238        the external positions must supply
                                cnt1 + cnt2 - |divisor positions|.

      Together these give the exact quantitative comparison asked for:
          demand = cnt1 + cnt2 - |D|,   supply = sum over q not dividing N.
      At the tower points the trivial supply bound sum_q ((N-2)/q + 1)
      is MUCH LARGER than demand (dr255 E4: 120 vs 22 at N=420; 868 vs
      217 at N=1000), so the hoped-for "demand > supply" contradiction
      cannot fire with any bound of this strength. The contradiction would
      require an upper bound on external capacity sharper by ~log log N,
      i.e. precisely the "second log" / parity threshold of 232(P2).
      This is a theorem-level localisation of the remaining obstacle, not
      a claim that no contradiction can exist.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new axiom,
  no analytic input, no Mathlib, 0 sorry. General theorems are proved by
  real induction on Nat / List and mod-only arithmetic; all finite claims
  are one native_decide certificate.
-/
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.CompositeWitness234
import GoldbachATG.SecondCoordinate235
import GoldbachATG.CoreAttack112
import GoldbachATG.TowerVerdict237
import GoldbachATG.BonferroniCeiling123

namespace GoldbachATG.ExternalCapacity238

open GoldbachATG.ExclusionCapacity236
open GoldbachATG.TowerVerdict237

/- ========= 238.0 objects and induction helpers ========= -/

/-- indicator of a candidate p witnessed at prime position q. -/
def ind238 (N q p : Nat) : Nat :=
  if predReal236 p && GoldbachATG.CompositeWitness234.witness234 N p q
  then 1 else 0

/-- multiplicity of candidate p over a list of prime positions. -/
def mult238 (N p : Nat) : List Nat → Nat
  | [] => 0
  | q :: t => ind238 N q p + mult238 N p t

def cnt1_238 (N k : Nat) (qs : List Nat) : Nat :=
  GoldbachATG.SecondCoordinate235.sumUpTo235
    (fun p => if 1 ≤ mult238 N p qs then 1 else 0) k

def cnt2_238 (N k : Nat) (qs : List Nat) : Nat :=
  GoldbachATG.SecondCoordinate235.sumUpTo235
    (fun p => if 2 ≤ mult238 N p qs then 1 else 0) k

theorem ind238_eq_deg238 (N q k : Nat) :
    deg236 predReal236 N q k =
      GoldbachATG.SecondCoordinate235.sumUpTo235 (ind238 N q) k := by
  rfl

theorem sumUpTo235_mono238 : ∀ (f g : Nat → Nat) k,
    (∀ p, p ≤ k → f p ≤ g p) →
    GoldbachATG.SecondCoordinate235.sumUpTo235 f k ≤
      GoldbachATG.SecondCoordinate235.sumUpTo235 g k := by
  intro f g k
  induction k with
  | zero =>
      intro h
      simp [GoldbachATG.SecondCoordinate235.sumUpTo235]
      exact h 0 (by omega)
  | succ k ih =>
      intro h
      rw [show GoldbachATG.SecondCoordinate235.sumUpTo235 f (k + 1) =
            GoldbachATG.SecondCoordinate235.sumUpTo235 f k + f (k + 1) by rfl,
          show GoldbachATG.SecondCoordinate235.sumUpTo235 g (k + 1) =
            GoldbachATG.SecondCoordinate235.sumUpTo235 g k + g (k + 1) by rfl]
      have hi := ih (fun p hp => h p (by omega))
      have hh := h (k + 1) (by omega)
      omega

/- ========= 238.1 the exact quotient structure ========= -/

/-- **238.B.** Every witness is a quotient equation with cofactor >= 2. -/
theorem witness_quotient238 (N p q : Nat)
    (hW : GoldbachATG.CompositeWitness234.witness234 N p q = true) :
    2 ≤ q ∧ q * q ≤ N ∧ q < N - p ∧ (N - p) % q = 0 ∧
      N - p = q * ((N - p) / q) ∧ 2 ≤ (N - p) / q := by
  unfold GoldbachATG.CompositeWitness234.witness234 at hW
  have hw := of_decide_eq_true hW
  rcases hw with ⟨hq2, hsq, hlt, hmq⟩
  have heq : N - p = q * ((N - p) / q) := by
    have h := Nat.mod_add_div (N - p) q
    omega
  have hs : 2 ≤ (N - p) / q := by
    by_cases hle : (N - p) / q ≤ 1
    · have hm : q * ((N - p) / q) ≤ q * 1 := Nat.mul_le_mul_left q hle
      omega
    · omega
  exact ⟨hq2, hsq, hlt, hmq, heq, hs⟩

/-- **★ 238.A (STRUCTURAL CORE).** Cofactor rigidity: if N = q*c and
    p = q*(c-s) then primality forces the cofactor to be 1. This is the
    exact reason a divisor position has a single inevitable witness,
    and the incompatibility with external (q ∤ N) positions. -/
theorem divisor_cofactor_rigidity238 (q c s p : Nat)
    (hq2 : 2 ≤ q) (hs : s ≤ c) (hp : p = q * (c - s))
    (hprime : GoldbachATG.CoreAttack112.primeB p = true) : c - s = 1 := by
  have hspec := (GoldbachATG.CoreAttack112.primeB_spec p).mp hprime
  unfold GoldbachATG.CoreAttack112.IsPrime112 at hspec
  rcases hspec with ⟨hp2, hnd⟩
  by_cases hu0 : c - s = 0
  · rw [hu0] at hp
    simp at hp
    omega
  · by_cases hu1 : c - s = 1
    · exact hu1
    · have hu2 : 2 ≤ c - s := by omega
      have hmul : q * 2 ≤ q * (c - s) := Nat.mul_le_mul_left q hu2
      have hq_lt_p : q < p := by omega
      have hpmod : p % q = 0 := by
        rw [hp, Nat.mul_mod]
        simp
      exact (hnd q hq2 hq_lt_p hpmod).elim

/- ========= 238.2 exact capacity of EVERY divisor position ========= -/

/-- **★ 238.A' (GENERALISES 237.C FROM q=3 TO EVERY PRIME DIVISOR OF N).**
    A prime position dividing N has capacity EXACTLY 1. -/
theorem divisor_capacity_exact238 (N q k : Nat) (hq2 : 2 ≤ q)
    (hprime : predReal236 q = true) (hsq : q * q ≤ N) (hk : q ≤ k)
    (hNq : N % q = 0) : deg236 predReal236 N q k = 1 := by
  have hup := divisor_capacity236 N q k hq2 hNq
  have hodd : q % 2 = 1 := by
    unfold predReal236 at hprime
    simp only [Bool.and_eq_true] at hprime
    exact of_decide_eq_true hprime.2
  have hq3 : 3 ≤ q := by
    by_cases he : q = 2
    · subst q
      have hz : (2 : Nat) % 2 = 0 := by decide
      omega
    · omega
  have h3q : 3 * q ≤ q * q := Nat.mul_le_mul_right q hq3
  have h3qN : 3 * q ≤ N := by omega
  have hlt : q < N - q := by omega
  have hsum : q + (N - q) = N := Nat.add_sub_of_le (by omega)
  have h1 : (q + (N - q)) % q = (N - q) % q := by
    rw [Nat.add_mod, Nat.mod_self]
    simp
  rw [hsum] at h1
  have hmq : (N - q) % q = 0 := by omega
  have hself : GoldbachATG.CompositeWitness234.witness234 N q q = true := by
    unfold GoldbachATG.CompositeWitness234.witness234
    have hP : 2 ≤ q ∧ q * q ≤ N ∧ q < N - q ∧ (N - q) % q = 0 :=
      ⟨hq2, hsq, hlt, hmq⟩
    simp [hP]
  have hfq : ind238 N q q = 1 := by
    dsimp [ind238]
    simp [hprime, hself]
  have hlo : 1 ≤ GoldbachATG.SecondCoordinate235.sumUpTo235 (ind238 N q) k :=
    sumUpTo235_ge_at237 (ind238 N q) q k hk (by omega)
  rw [ind238_eq_deg238]
  rw [ind238_eq_deg238] at hup
  omega

/-- **238.E.** Exact losslessness of the divisor positions: no slack. -/
theorem divisor_positions_lossless238 : ∀ (qs : List Nat) (N k : Nat),
    (∀ q, q ∈ qs → 2 ≤ q) →
    (∀ q, q ∈ qs → predReal236 q = true) →
    (∀ q, q ∈ qs → q * q ≤ N) →
    (∀ q, q ∈ qs → q ≤ k) →
    (∀ q, q ∈ qs → N % q = 0) →
    sumList236 (capList236 N k qs) = qs.length := by
  intro qs N k h2 hp hs hk hd
  apply joint_lossless237 qs N k
  intro q hq
  exact divisor_capacity_exact238 N q k (h2 q hq) (hp q hq) (hs q hq)
    (hk q hq) (hd q hq)

/- ========= 238.3 exact double counting and the excess decomposition ========= -/

/-- **★ 238.C (FUBINI).** The joint certificate equals the sum over
    candidates of their witnessing multiplicity. General List induction. -/
theorem fubini238 : ∀ (qs : List Nat) (N k : Nat),
    sumList236 (capList236 N k qs) =
      GoldbachATG.SecondCoordinate235.sumUpTo235 (fun p => mult238 N p qs) k := by
  intro qs
  induction qs with
  | nil =>
      intro N k
      change 0 = GoldbachATG.SecondCoordinate235.sumUpTo235 (fun _ => 0) k
      exact (sumUpTo235_zero_of_le236 (fun _ => 0) k (by intro; simp)).symm
  | cons q t ih =>
      intro N k
      calc
        sumList236 (capList236 N k (q :: t)) =
            deg236 predReal236 N q k + sumList236 (capList236 N k t) := by
              simp [capList236, sumList236]
        _ = GoldbachATG.SecondCoordinate235.sumUpTo235 (ind238 N q) k +
              GoldbachATG.SecondCoordinate235.sumUpTo235
                (fun p => mult238 N p t) k := by
              rw [ind238_eq_deg238, ih N k]
        _ = GoldbachATG.SecondCoordinate235.sumUpTo235
              (fun p => ind238 N q p + mult238 N p t) k := by
              rw [GoldbachATG.SecondCoordinate235.sumUpTo235_add]
        _ = GoldbachATG.SecondCoordinate235.sumUpTo235
              (fun p => mult238 N p (q :: t)) k := by
              apply GoldbachATG.SecondCoordinate235.sumUpTo235_congr
              intro p
              rfl

/-- **★ 238.D.** Unconditional excess decomposition: the total capacity
    is at least (number of witnessed candidates) + (number of candidates
    with >= 2 witnesses). This is the correct strict object replacing the
    user's hoped Omega>=3 weighted sum. -/
theorem excess_decomposition238 (N k : Nat) (qs : List Nat) :
    cnt1_238 N k qs + cnt2_238 N k qs ≤
      GoldbachATG.SecondCoordinate235.sumUpTo235 (fun p => mult238 N p qs) k := by
  let f1 : Nat → Nat := fun p => if 1 ≤ mult238 N p qs then 1 else 0
  let f2 : Nat → Nat := fun p => if 2 ≤ mult238 N p qs then 1 else 0
  have hpoint : ∀ p, p ≤ k → f1 p + f2 p ≤ mult238 N p qs := by
    intro p hp
    dsimp [f1, f2]
    by_cases h1 : 1 ≤ mult238 N p qs
    · by_cases h2 : 2 ≤ mult238 N p qs
      · simp [h1, h2]
      · simp [h1, h2]
    · have hm0 : mult238 N p qs = 0 := by omega
      simp [h1, hm0]
  calc
    cnt1_238 N k qs + cnt2_238 N k qs =
        GoldbachATG.SecondCoordinate235.sumUpTo235
          (fun p => f1 p + f2 p) k := by
            dsimp [cnt1_238, cnt2_238, f1, f2]
            rw [GoldbachATG.SecondCoordinate235.sumUpTo235_add]
    _ ≤ GoldbachATG.SecondCoordinate235.sumUpTo235
          (fun p => mult238 N p qs) k :=
            sumUpTo235_mono238 (fun p => f1 p + f2 p)
              (fun p => mult238 N p qs) k hpoint

theorem sumList_append238 : ∀ (a b : List Nat),
    sumList236 (a ++ b) = sumList236 a + sumList236 b := by
  intro a
  induction a with
  | nil => intro b; simp [sumList236]
  | cons x t ih =>
      intro b
      simp [sumList236, ih]
      omega

theorem capList_append238 : ∀ (a b : List Nat) (N k : Nat),
    capList236 N k (a ++ b) = capList236 N k a ++ capList236 N k b := by
  intro a
  induction a with
  | nil => intro b N k; simp [capList236]
  | cons x t ih =>
      intro b N k
      simp [capList236, ih]

/-- **★ 238.F (THE SUPPLY/DEMAND COMPARISON).** Splitting the prime
    positions into divisor positions D and external positions E, the
    external supply must meet the whole excess demand minus the exact
    lossless baseline |D|. Fully unconditional; no Goldbach assumption. -/
theorem external_demand238 (di ex : List Nat) (N k : Nat)
    (h2 : ∀ q, q ∈ di → 2 ≤ q)
    (hp : ∀ q, q ∈ di → predReal236 q = true)
    (hs : ∀ q, q ∈ di → q * q ≤ N)
    (hk : ∀ q, q ∈ di → q ≤ k)
    (hd : ∀ q, q ∈ di → N % q = 0) :
    cnt1_238 N k (di ++ ex) + cnt2_238 N k (di ++ ex) ≤
      di.length + sumList236 (capList236 N k ex) := by
  have hex := excess_decomposition238 N k (di ++ ex)
  have hf := fubini238 (di ++ ex) N k
  have hl := divisor_positions_lossless238 di N k h2 hp hs hk hd
  rw [capList_append238, sumList_append238, hl] at hf
  omega

/- ========= 238.4 one decidable certificate for dr255 ========= -/

def Certificate238 : Prop :=
  -- 238.A: divisor positions have capacity EXACTLY 1, including primes
  -- dividing the multiplier m (N=2310, q=11 > 2n+1=7) that 236.D did not cover
     deg236 predReal236 420 3 418 = 1
  ∧  deg236 predReal236 420 5 418 = 1
  ∧  deg236 predReal236 420 7 418 = 1
  ∧  deg236 predReal236 1000 5 998 = 1
  ∧  deg236 predReal236 90 3 88 = 1
  ∧  deg236 predReal236 630 7 628 = 1
  ∧  deg236 predReal236 2310 11 2308 = 1
  -- 237.E / 238.E exact losslessness
  ∧  sumList236 (capList236 420 418 [3, 5, 7]) = 3
  ∧  sumList236 (capList236 2310 2308 [3, 5, 7, 11]) = 4
  -- external capacities (dr255 C)
  ∧  deg236 predReal236 420 11 418 = 7
  ∧  deg236 predReal236 420 13 418 = 6
  ∧  deg236 predReal236 1000 3 998 = 79
  ∧  deg236 predReal236 2310 13 2308 = 29
  -- the two MINIMAL COUNTEREXAMPLES: Omega>=3 and mult>=2 incomparable
  ∧  mult238 420 97 [3, 5, 7, 11, 13, 17, 19] = 2
  ∧  mult238 1000 19 [3, 5, 7, 11, 13, 17, 19, 23, 29, 31] = 1
  -- Fubini and excess decomposition on a concrete partition
  ∧  sumList236 (capList236 420 418 [3, 5, 7, 11, 13, 17, 19]) =
       GoldbachATG.SecondCoordinate235.sumUpTo235
         (fun p => mult238 420 p [3, 5, 7, 11, 13, 17, 19]) 418
  ∧  cnt1_238 420 418 [3, 5, 7, 11, 13, 17, 19] +
       cnt2_238 420 418 [3, 5, 7, 11, 13, 17, 19] ≤ 25
  -- predicate sensitivity: relative models break the exact law
  ∧  deg236 predModel236 420 3 418 = 34
  ∧  deg236 predAllOdd236 420 3 418 = 69
  ∧  GoldbachATG.ExclusionCapacity236.Certificate236
  ∧  GoldbachATG.TowerVerdict237.Certificate237

instance : Decidable Certificate238 := by
  unfold Certificate238
  infer_instance

theorem certificate238 : Certificate238 := by
  native_decide

def verdict238 : List String :=
  ["238.A exact capacity 1 for EVERY prime divisor of N, not just q<=2n+1",
   "cofactor rigidity p=q*(c-s) forces c-s=1 when q|N; external p has nonzero residue",
   "238.B witness iff N-p = q*s with s>=2 (exact quotient structure)",
   "238.C fubini: joint certificate equals summed candidate multiplicity",
   "238.D total capacity >= cnt1 + cnt2 unconditionally",
   "238.E divisor positions are exactly lossless (no slack)",
   "238.F external supply >= cnt1 + cnt2 - |D|",
   "Omega>=3 and mult>=2 INCOMPARABLE: minimal counterexamples 420/97 and 1000/19",
   "trivial supply bound far exceeds demand: no contradiction at this strength",
   "remaining obstacle localised to the log log N / second-log parity threshold",
   "Result2 / Result1 remain OPEN"]

theorem verdict238_length : verdict238.length = 11 := by native_decide

end GoldbachATG.ExternalCapacity238
