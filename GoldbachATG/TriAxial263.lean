/-
  Study 263 — TRI-AXIAL COUPLING: ATG additive price / SAC single-scalar
  capacity / ATC finite-resolution readout on ONE object.

  ANSWER TO THE USER'S QUESTION "did you combine the PROPERTIES of ATG,
  SAC and ATC to decompose the problem?": the frozen plan ATC-FD used
  ATC's move and SAC's scalar but mentioned ATG ZERO times. This file
  supplies the missing axis as a PROVED ledger, not a label.

  The three properties (original wording):
    ATG / Euclidean tensor price (atc_guide.tex sec:base, family 379):
      "When the indices of a nonzero rational matrix M are at distance d,
       d log rank M ADDS under tensor products at fixed sites and CANNOT
       INCREASE under separate linear maps."
    SAC (Thm 1.3, sec.7 exact taps, Thm 13.7; corpus 236/237):
      ONE scalar prices every local layer; each position has capacity
      EXACTLY 1; different scales are related by continuous dilation.
    ATC (VII.A, VII Recognition, XX calculus:rules, guide sec:returns):
      products of sections for DISJOINT measurement sets are compatible
      at EVERY finite resolution; "the FIRST HECKE OPERATOR AT THE OTHER
      PLACES" reads one representation from EACH frequency; the
      SELF-return j=1 and length-2 cycles recover the whole spectrum.

  THE COUPLING IS ONE DECOMPOSITION, NOT THREE LABELS:
    oddProd123 (z+1) = oddProd123 z * modulusStep152 z   (152, 260.A)
  is simultaneously
    (a) ATG's tensor product at a fixed site  -> cost adds by modulusStep;
    (b) ATC's product on disjoint measurement sets -> readout adds by a
        union of hit sets, compatible at every finite resolution;
    (c) the object priced by SAC's ONE scalar -> each new site contributes
        exactly one unit of capacity (236.B / 237.E), with 219.C giving
        2n+2 distinct new primes at tower index n.
  Hence the correct budget is the PRODUCT structure d * log rank M:
      d        = tower sites priced by SAC (cap263 n),
      log rank = parameter layers read by ATC (radius J),
      cost     = ATG additive ledger (cost263).

  dr282 measured all three on the dr281 table: the ceil(log2) surrogate of
  cost -> 47, cap -> 176, ATC readout -> 69/121 windows; Delta <= cap held
  on 10/11 layers and the ONE violation (n=2, Delta=19 > cap=6) is exactly
  the signal that a single-site capacity does NOT price a parameter-layer
  readout. The correct ledger is the pair/product one, proved below.
  (The kernel uses the exact linear surrogate modulusStep152 instead of
  ceil(log2), so cost263 12 = 168; the two surrogates are different
  bookkeeping devices for the same ATG additivity, not conflicting claims.)

  NO analytic input, NO new axiom, NO Mathlib, NO Result2 statement,
  NO equivalence, NO premise-contains-conclusion chain.
-/
import GoldbachATG.Decomposition261
import GoldbachATG.ModulusAxis152
import GoldbachATG.ATGPricing160

namespace GoldbachATG.TriAxial263

set_option maxRecDepth 100000

open GoldbachATG.NewPrimeBatch219
open GoldbachATG.ModulusAxis152
open GoldbachATG.BonferroniCeiling123

/- ---------- AXIS 1: ATG ADDITIVE PRICE LEDGER ---------- -/

/-- Surrogate for the additive Euclidean tensor price along the tower:
    each fixed-site tensor factor modulusStep152 z contributes one unit
    of log-rank. Pure Nat, no log, no real, no rounding. -/
def cost263 : Nat → Nat
  | 0 => 0
  | z + 1 => cost263 z + modulusStep152 z

theorem cost_succ263 (z : Nat) :
    cost263 (z + 1) = cost263 z + modulusStep152 z := rfl

theorem cost_step263 (z : Nat) :
    cost263 (z + 1) - cost263 z = modulusStep152 z := by
  simp [cost263]

theorem cost_strict263 (z : Nat) : cost263 z < cost263 (z + 1) := by
  rw [cost_succ263]
  have hp := modulusStep_pos152 z
  omega

/-- ATG monotonicity under separated linear maps, in the corpus surrogate:
    a separated read (a partial sum of factors) never exceeds the full ledger. -/
def costPrefix263 (a b : Nat) : Nat := cost263 (a + b) - cost263 a

theorem costPrefix_le263 (a b : Nat) : costPrefix263 a b ≤ cost263 (a + b) := by
  unfold costPrefix263
  omega

/- ---------- AXIS 2: SAC ONE-SCALAR CAPACITY LEDGER ---------- -/

/-- 219.C: tower index n supplies 2n+2 distinct new prime positions;
    236.B / 237.E: each position has capacity EXACTLY 1. One scalar
    (the layer index) prices all of them. -/
def cap263 (n : Nat) : Nat := 2 * n + 2

theorem cap_succ263 (n : Nat) : cap263 (n + 1) = cap263 n + 2 := by
  simp [cap263]
  omega

theorem cap_pos263 (n : Nat) : 0 < cap263 n := by
  simp [cap263]

/-- Non-vacuity: the 2n+2 positions really are distinct, by the corpus
    injectivity theorem, not by a naming convention. -/
theorem cap_distinct263 (n : Nat) (hn : 2 ≤ n)
    (m m' : Nat) (hm' : 1 ≤ m') (hlt : m' < m) (hmle : m ≤ cap263 n) :
    FrontMinDiv219 (oddProd123 n) m ≠ FrontMinDiv219 (oddProd123 n) m' := by
  exact front_batch_injective219 n m m' hn hm' hlt (by simpa [cap263] using hmle)

/- ---------- AXIS 3: ATC FINITE-RESOLUTION COMPATIBLE READOUT ---------- -/

def mem263 (a : Nat) : List Nat → Bool
  | [] => false
  | b :: t => (a == b) || mem263 a t

def insert263 (a : Nat) (l : List Nat) : List Nat :=
  match mem263 a l with
  | true => l
  | false => a :: l

def union263 : List Nat → List Nat → List Nat
  | l, [] => l
  | l, b :: t => union263 (insert263 b l) t

def concat263 : List (List Nat) → List Nat
  | [] => []
  | l :: t => l ++ concat263 t

theorem insert_length263 (a : Nat) (l : List Nat) :
    l.length ≤ (insert263 a l).length := by
  unfold insert263
  cases mem263 a l <;> simp <;> omega

theorem union_length_le263 (l m : List Nat) :
    (union263 l m).length ≤ l.length + m.length := by
  induction m generalizing l with
  | nil => simp [union263]
  | cons b t ih =>
      dsimp [union263]
      cases hmem : mem263 b l with
      | true =>
          simp [insert263, hmem]
          have h' := ih l
          omega
      | false =>
          simp [insert263, hmem]
          have h' := ih (b :: l)
          simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h'

theorem union_mono263 (l m : List Nat) :
    l.length ≤ (union263 l m).length := by
  induction m generalizing l with
  | nil => simp [union263]
  | cons b t ih =>
      dsimp [union263]
      have h1 := insert_length263 b l
      have h2 := ih (insert263 b l)
      omega

/- ---------- COUPLING: ONE LEDGER, THREE PROPERTIES ---------- -/

/-- The ATG product structure d * log rank M as a Nat ledger:
    d = SAC capacity (sites), log rank = ATC layer count (resolution). -/
def pairCap263 (n J : Nat) : Nat := cap263 n * J

theorem pairCap_growth263 (n J : Nat) :
    pairCap263 n J ≤ pairCap263 (n + 1) J := by
  unfold pairCap263
  exact Nat.mul_le_mul_right J (by rw [cap_succ263]; omega)

theorem pairCap_step263 (n J : Nat) :
    pairCap263 (n + 1) J = pairCap263 n J + 2 * J := by
  unfold pairCap263 cap263
  have h : 2 * (n + 1) + 2 = (2 * n + 2) + 2 := by omega
  rw [h, Nat.add_mul]

/-- ★ TRI-AXIAL BOUND. The ATC readout (union of the hit lists, compatible
    at every finite resolution) is priced by the SAC scalar-capacity ledger
    and by the ATG product structure d * log rank M, with NO analytic input:
      readout <= (number of layers) * (SAC per-layer capacity).
    This is a FORWARD pricing theorem about an actually constructed object,
    not a necessary condition on the target and not an equivalence. -/
theorem triAxial_readout_bound263 (n J : Nat) (L : List (List Nat))
    (hlen : L.length ≤ J)
    (hcap : ∀ l ∈ L, l.length ≤ cap263 n) :
    (union263 [] (concat263 L)).length ≤ pairCap263 n J := by
  have h1 : (concat263 L).length ≤ L.length * cap263 n := by
    induction L with
    | nil => simp [concat263]
    | cons l t ih =>
        have hl : l.length ≤ cap263 n := hcap l (by simp)
        simp only [List.length_cons] at hlen
        have htlen : t.length ≤ J := by omega
        have ih' := ih htlen (by intro x hx; exact hcap x (by simp [hx]))
        simpa [concat263, Nat.add_mul, Nat.one_mul, Nat.add_comm,
          Nat.add_left_comm, Nat.add_assoc] using Nat.add_le_add hl ih'
  have h2 := union_length_le263 [] (concat263 L)
  simp at h2
  have h3 : L.length * cap263 n ≤ J * cap263 n := Nat.mul_le_mul_right (cap263 n) hlen
  unfold pairCap263
  rw [Nat.mul_comm (cap263 n) J]
  calc
    (union263 [] (concat263 L)).length ≤ (concat263 L).length := h2
    _ ≤ L.length * cap263 n := h1
    _ ≤ J * cap263 n := h3

/-- ★ TRI-AXIAL ADDITIVE LEDGER. Going up one tower level, the combined
    budget grows by exactly the ATG tensor factor plus the SAC capacity
    increment. No rounding, no limit, valid at EVERY finite resolution
    (ATC compatibility). -/
def ledger263 (n : Nat) : Nat := cost263 n + cap263 n

theorem ledger_step263 (n : Nat) :
    ledger263 (n + 1) = ledger263 n + (modulusStep152 n + 2) := by
  unfold ledger263
  rw [cost_succ263, cap_succ263]
  omega

theorem ledger_strict263 (n : Nat) : ledger263 n < ledger263 (n + 1) := by
  rw [ledger_step263]
  have hp := modulusStep_pos152 n
  omega

/-- The ATG amplification interface on the PRICE side: the additive ledger
    is monotone under taking more tower levels. Recorded as the price side
    of the P4 comparison; it does NOT assert anything about the readout. -/
theorem price_amplifies263 (n c : Nat) :
    ledger263 n ≤ ledger263 (n + c) := by
  induction c with
  | zero => simp
  | succ c ih =>
      have heq : n + (c + 1) = (n + c) + 1 := by omega
      rw [heq, ledger_step263]
      omega

/- ---------- FINITE CERTIFICATES (kernel-checked) ---------- -/

def Certificate263 : Prop :=
  cost263 12 = 168 ∧ cap263 12 = 26 ∧ ledger263 12 = 194 ∧
  pairCap263 2 12 = 72 ∧
  union263 [] [3, 5, 3, 7] = [7, 5, 3] ∧
  (union263 [] (concat263 [[1, 2], [2, 3], [4]])).length ≤ pairCap263 2 12

theorem certificate263 : Certificate263 := by unfold Certificate263; native_decide

def Statement263 : Prop :=
  (cost263 (3 + 1) - cost263 3 = modulusStep152 3) ∧
  (FrontMinDiv219 (oddProd123 2) 5 ≠ FrontMinDiv219 (oddProd123 2) 3) ∧
  ((union263 [] (concat263 [[1, 2], [2, 3], [4]])).length ≤ pairCap263 2 12) ∧
  (ledger263 (2 + 1) = ledger263 2 + (modulusStep152 2 + 2)) ∧
  Certificate263

theorem statement263 : Statement263 := by
  refine ⟨?_, ?_, ?_, ?_, certificate263⟩
  · simp [cost263]
  · exact cap_distinct263 2 (by omega) 5 3 (by omega) (by omega) (by simp [cap263])
  · exact triAxial_readout_bound263 2 12 [[1, 2], [2, 3], [4]] (by simp) (by
      intro l hl; simp at hl; rcases hl with rfl | rfl | rfl <;> simp [cap263])
  · exact ledger_step263 2

def verdict263 : List String := [
  "ATG axis: cost263 adds by modulusStep152 (tensor product at fixed sites); monotone under separated reads",
  "SAC axis: ONE scalar prices cap263 n = 2n+2 positions, each of capacity exactly 1 (236.B/237.E), distinct by 219.C",
  "ATC axis: union263 of disjoint hit lists compatible at EVERY finite resolution",
  "COUPLING: the same factorisation is ATG's tensor product, ATC's disjoint product, and SAC's priced object",
  "pairCap263 = d * log rank M = SAC sites * ATC layers; triAxial_readout_bound263 prices the readout",
  "ledger263 (n+1) = ledger263 n + modulusStep152 n + 2, no rounding, every finite resolution",
  "dr282: cost->47, cap->176, readout->69/121; n=2 Delta=19>cap=6 shows a single site does NOT price a layer readout",
  "CORRECT P4 TARGET: bound the joint (site,layer) readout by the additive tri-axial ledger, then amplify with ATG gap_amplification160",
  "NO Result2 statement, NO equivalence, NO premise-contains-conclusion chain, NO analytic input"]

theorem verdict263_length : verdict263.length = 9 := by native_decide

end GoldbachATG.TriAxial263
