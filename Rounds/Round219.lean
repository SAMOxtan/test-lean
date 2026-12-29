/-
  Round 219 (English). THE m-AXIS NEW-PRIME BATCH AND THE EXTREMAL
  BRIDGE TO minDiv117.

  Continuous body reading this round: PrimeDensity117.lean 435-499
  (minDiv117_props117, newPrime117 -- the minimality-to-primality
  argument reused verbatim in 219.A), MAxisEuclid218.lean
  (FrontForm218, front_master_identity218, front_two_escape218),
  FrontEscape217.lean (FrontPrime217, unique_escape_front217,
  tower_boost217), BonferroniCeiling123.lean 402-430
  (oddProd_factor123, oddProd123_succ123),
  FiniteCoverObstruction214.lean 76-86 (oddProd123_ge_one214,
  oddProd123_odd214), ConstructiveGap216.lean
  (oddProd123_ge_pow3_216, window_necessary_condition216),
  and DistinguishedPositionStructure207.lean (abc's "estimate all
  positions together to avoid the log m term", EMW's strict margin).

  The corpus's OWN Euclid engine minDiv117 applied to the m axis gives
  d_m := minDiv117 (F_A(m)). 219.A: d_m is prime and > 2n+1, i.e.
  every prime factor of a front predecessor is NEW, outside the whole
  tower modulus set. 219.B is the corpus's first mod-only Euclid
  elimination lemma (no gcd/Coprime API). 219.C: the first 2n+2 front
  predecessors on ONE tower class have pairwise distinct least prime
  factors -- a constructive batch of >= 2n+2 new primes, the m-axis
  dual of 192.B / 193.B / newPrime117 and the exact-Nat form of
  ATG's global-object assembly. 219.E: FrontPrime217 n m IFF
  minDiv117 (F_A(m)) = F_A(m), turning the analytic Dirichlet gap
  into a decidable single-value extremal question about a corpus
  function.

  dr234: 90 items / 0 failures / 90 families. One checker defect
  fixed and recorded (minDiv trial division up to isqrt, not m).
  Batch injectivity verified for n=2..8 (6/8/10/12/14/16/18
  distinct new primes); the factorial gap ratio F_A(1)/(2n+2)
  grows 4.8 -> 3.83*10^6 (195.F made quantitative on the m axis).

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.NewPrimeBatch219
import GoldbachATG.MAxisEuclid218
import GoldbachATG.FrontEscape217
import GoldbachATG.ConstructiveGap216
import GoldbachATG.PrimeDensity117
import Rounds.Round218

namespace GoldbachATG.Rounds.Round219

open GoldbachATG.NewPrimeBatch219
open GoldbachATG.MAxisEuclid218
open GoldbachATG.FrontEscape217
open GoldbachATG.ConstructiveGap216
open GoldbachATG.PrimeDensity117
open GoldbachATG.BonferroniCeiling123

def chain219 : List String :=
  ["crt_composite123", "window_necessary_condition216",
   "unique_escape_front217", "FrontPrime217", "FrontForm218",
   "FrontMinDiv219", "front_divisor_new219", "mod_euclid219",
   "front_batch_injective219", "front_prime_iff_minDiv219",
   "Result2"]

theorem chain219_length : chain219.length = 11 := by native_decide

def Z219_NewPrimeBatch : Prop :=
  Statement219 ∧
  (∀ n m, 2 ≤ n → 1 ≤ m →
     (CoreAttack112.primeB (FrontMinDiv219 (oddProd123 n) m) = true ∧
      2 * n + 1 < FrontMinDiv219 (oddProd123 n) m)) ∧
  (∀ d b u m, 2 ≤ d → (b * m) % d = 1 → (b * u) % d = 0 → u % d = 0) ∧
  (∀ n m m', 2 ≤ n → 1 ≤ m' → m' < m → m ≤ 2 * n + 2 →
     FrontMinDiv219 (oddProd123 n) m ≠ FrontMinDiv219 (oddProd123 n) m') ∧
  (∀ n m, 2 ≤ n → 1 ≤ m →
     (FrontPrime217 n m ↔
       FrontMinDiv219 (oddProd123 n) m = FrontForm218 (oddProd123 n) m)) ∧
  BatchCertificates219 ∧
  chain219.length = 11

theorem Z219_holds : Z219_NewPrimeBatch := by
  exact ⟨statement219, front_minDiv_new219, mod_euclid219,
    front_batch_injective219, front_prime_iff_minDiv219,
    batch_certificates219, chain219_length⟩

theorem round219_thm1 : Statement219 := statement219

/-- The batch certificate with the assumption list in the type
    (README hard rule). -/
theorem round219_thm2 (n : Nat) (hn : 2 ≤ n) :
    (CoreAttack112.primeB (FrontMinDiv219 (oddProd123 n) 1) = true) ∧
    (2 * n + 1 < FrontMinDiv219 (oddProd123 n) 1) ∧
    (FrontMinDiv219 (oddProd123 n) 1 ≤ 2 * oddProd123 n - 1) ∧
    (∀ m m', 1 ≤ m' → m' < m → m ≤ 2 * n + 2 →
       FrontMinDiv219 (oddProd123 n) m ≠ FrontMinDiv219 (oddProd123 n) m') := by
  exact ⟨(front_minDiv_new219 n 1 hn (by omega)).1,
    (front_batch_lower_bound219 n hn).1,
    (front_batch_lower_bound219 n hn).2,
    fun m m' hm' hlt hmle =>
      front_batch_injective219 n m m' hn hm' hlt hmle⟩

end GoldbachATG.Rounds.Round219
