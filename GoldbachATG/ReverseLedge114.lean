/-
  ReverseLedge114.lean — Deep Study 114.

  NOT a new method name and NOT an execution of Study 113 section 7's
  suggestion. Study 113 named `AnalyticSupply113` as "the only remaining
  analytic input". Before trying to formalise that input, this round
  CHECKS the interface itself, and finds that the interface is EMPTY.
  This is a self-correction forced by proof, not by changing viewpoint.

  Reading the user's own papers as proof objects (verbatim anchors in
  dr114/fine_reading.md):

   * ATG如何用于ERH.md, section 4: "(Delta log q/100)A - o(A) <= e(T)
     <= o(1)" — a GEOMETRIC LOWER bound (Thm 5.6) against an ARITHMETIC
     UPPER bound (Thm 5.5). The contradiction has content because the
     two bounds are independent AND the interval is NONEMPTY.
   * ATG如何用于BSD秩猜想.md, section 4.2: "2m <= W <= m + Q" — again
     two independently proved estimates on one object.
   * ATG与强哥德巴赫猜想_搭桥深度分析.md, section 2.1: the
     "directionality gap" — "ATG 系擅长 `P_lambda(T) <= H(T)`：几何泛函
     压住局部值" (upper-bound tools) versus "R(N) > 0：一个正的下界".
   * 哥德巴赫结果2_完整论文.md, Theorem 6.1 / Theorem A: (T8)'s
     non-existence is an ANALYTIC assertion, not a propositional
     restatement. Section 8: re-readings dissolve ill-chosen framings.

  THE FINDING (Theorem 114.1). Under `projZero113` the RIL's Pierce split
  gives `loss113 = 0`, so `AnalyticSupply113 t gamma N L` becomes
      t*gamma <= diag113 N   AND   4*diag113 N <= t*gamma
  with `diag113 N <= 1` (proved in Ledge113). This is a LOGICAL
  IMPOSSIBILITY for any `0 < t`, `0 < gamma`: if diag = 0 then t*gamma
  <= 0 contradicting positivity; if diag = 1 then 4 <= t*gamma <= 1.
  Hence `analytic_supply_closes113` (Study 113's "what the analytic
  supply buys") is VACUOUS. Study 113's bridge was an EMPTY BRIDGE.
  The missing analytic input is not merely "hard"; the shape that was
  named is FALSE. We state this openly and correct it.

  THE CAUSE (Theorem 114.2, directional incompatibility). The corpus's
  own amplifier is `t30` unbounded with `gamma30 = 1` absolute
  (SharedLink). `MotherBound t gamma L D := t*gamma <= L + D` is an
  ARITHMETIC UPPER bound on the very quantity the amplifier makes
  large. For any `t >= 2`, `gamma >= 1`, `d <= 1`, the conjunction
  `t*gamma <= d ∧ 4*d <= t*gamma` is impossible. So ERH's two-bound
  direction is REVERSED in the corpus: what is needed is a geometric
  LOWER bound on the increment, not an upper bound on t*gamma.

  THE NEW STRUCTURE (deformation, not repetition). We REVERSE the
  inequality direction and define `ReverseMother114` and
  `GeometricSupply114`, together with `Gap114` (the finite e(T) shape).
  Theorem 114.5 gives an EXPLICIT SATISFYING WITNESS
  (t=8, gamma=1, N=4, trivialLedge113, delta=1), kernel-verified:
  the interface is NONEMPTY. Theorem 114.6 proves a genuine positive
  gap lower bound `delta <= Gap114`, and Theorem 114.7 reconstructs the
  ERH two-bound squeeze as a NONVACUOUS contradiction
  (`lower <= gap <= upper`, `upper < delta`). Theorem 114.8 shows the
  reversed bound is NOT the old mother bound by a kernel counterexample.
  `frontier114_compiles` packs the self-correction, the compatibility,
  and the still-unconditional reduction from Study 113.

  HONESTY. `ReverseMother114` is a finite Nat shadow of the ERH
  geometric-lower-bound side; it is NOT ATG Theorem 16.7, NOT (T8),
  NOT holomorphic rigidity, and NOT a proof of `CoreOpen112`.
  `Result2` and `Result1` remain OPEN; the conjecture is NOT refuted.
  All proofs are core Lean (omega, induction, Bool/List reflection,
  decide on concrete data). No new axioms, no sorry, no
  Classical.choice, no Mathlib, no by_contra, no native_decide.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.MotherInequality
import GoldbachATG.SharedLink
import GoldbachATG.TwoReductions

namespace GoldbachATG.ReverseLedge114

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.MotherInequality
open GoldbachATG.SharedLink
open GoldbachATG.TwoReductions

/- ===== 114.1 The interface from Study 113 is EMPTY ===== -/

/-- **THEOREM 114.1 (self-correction / PENETRATION).** Under the
    projector-zero hypothesis, `AnalyticSupply113` is impossible. Real
    proof: rigidity_amplification113 gives the loss, diag_le_one113
    gives the discount bound, omega closes the two-sided squeeze. -/
theorem analytic_supply_vacuous114 (N t gamma : Nat) (L : RIL113 N)
    (hg : 0 < gamma) (ht : 0 < t)
    (hz : projZero113 N L)
    (htag : ∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N) :
    ¬ AnalyticSupply113 t gamma N L := by
  intro hsup
  have hleft : eF113 N L = [] := (rigidity_amplification113 N L hz htag).1
  have hloss : loss113 N L = 0 := by
    unfold loss113
    simp [hleft]
  have hdisc : ledgeDiscount113 N L = diag113 N := rfl
  have hdiag : diag113 N ≤ 1 := diag_le_one113 N
  have hpos : 0 < t * gamma := Nat.mul_pos ht hg
  rcases hsup with ⟨hM, hDrop⟩
  unfold MotherBound at hM
  rw [hloss, hdisc] at hM
  simp at hM
  rw [hdisc] at hDrop
  omega

/-- **THEOREM 114.2 (Study 113's bridge was empty).** The theorem
    `analytic_supply_closes113` had a premise that cannot be satisfied;
    we record this as an explicit consequence rather than hiding it. -/
theorem study113_bridge_is_vacuous114 (N t gamma : Nat) (L : RIL113 N)
    (hg : 0 < gamma) (ht : 0 < t)
    (hz : projZero113 N L)
    (htag : ∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N) :
    (AnalyticSupply113 t gamma N L → False) ∧
    (¬ AnalyticSupply113 t gamma N L) := by
  have hno := analytic_supply_vacuous114 N t gamma L hg ht hz htag
  constructor
  · intro h
    exact analytic_supply_closes113 N t gamma L hg ht hz htag h
  · exact hno

/-- The exact shape the (impossible) interface demanded. -/
theorem analytic_supply_shape114 (N t gamma : Nat) (L : RIL113 N)
    (hz : projZero113 N L)
    (htag : ∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N)
    (hsup : AnalyticSupply113 t gamma N L) :
    t * gamma ≤ diag113 N ∧ 4 * diag113 N ≤ t * gamma := by
  have hleft : eF113 N L = [] := (rigidity_amplification113 N L hz htag).1
  have hloss : loss113 N L = 0 := by
    unfold loss113
    simp [hleft]
  have hdisc : ledgeDiscount113 N L = diag113 N := rfl
  rcases hsup with ⟨hM, hDrop⟩
  unfold MotherBound at hM
  rw [hloss, hdisc] at hM
  simp at hM
  rw [hdisc] at hDrop
  exact ⟨hM, hDrop⟩

/- ===== 114.2 Directional incompatibility with the corpus amplifier ===== -/

/-- **THEOREM 114.3 (direction reversed).** `MotherBound` is an upper
    bound on `t*gamma`; the corpus amplifier `t30` is unbounded with
    absolute `gamma30 = 1`. For every amplified instance the required
    two-sided condition is impossible. Real omega proof. -/
theorem directional_incompatibility114 (t gamma d : Nat)
    (hg : 1 ≤ gamma) (ht : 2 ≤ t) (hd : d ≤ 1) :
    ¬ (t * gamma ≤ d ∧ 4 * d ≤ t * gamma) := by
  intro h
  have hp : 2 ≤ t * gamma := by
    simpa using Nat.mul_le_mul ht hg
  omega

theorem amplifier_excludes_supply114 (N t gamma : Nat) (L : RIL113 N)
    (hg : 1 ≤ gamma) (ht : 2 ≤ t)
    (hz : projZero113 N L)
    (htag : ∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N)
    (hsup : AnalyticSupply113 t gamma N L) : False := by
  have hshape := analytic_supply_shape114 N t gamma L hz htag hsup
  exact directional_incompatibility114 t gamma (diag113 N)
    hg ht (diag_le_one113 N) hshape

/-- The corpus's own absolute gap constant is a genuine witness of the
    amplifier side: gamma30 = 1 and 0 < gamma30. -/
theorem gamma_absolute_amp114 : gamma30 = 1 ∧ 0 < gamma30 ∧ gamma30 ≤ 4 := by
  exact ⟨rfl, gamma_absolute_positive, gamma_absolute_bounded⟩

/- ===== 114.3 REVERSED STRUCTURE: geometric lower bound ===== -/

/-- The direction-reversed bound: the geometric increment is at LEAST
    the local loss plus discount (ERH Thm 5.6 shape), not at most it. -/
def ReverseMother114 (t gamma L D : Nat) : Prop := t * gamma ≥ L + D

/-- The finite `e(T)` shape: increment minus local loss and discount. -/
def Gap114 (t gamma : Nat) (N : Nat) (L : RIL113 N) : Nat :=
  t * gamma - (loss113 N L + ledgeDiscount113 N L)

/-- The REPAIRED interface. `delta > 0` is the geometric gain; the
    third conjunct is the arithmetic upper bound on the small side. -/
def GeometricSupply114 (t gamma : Nat) (N : Nat) (L : RIL113 N)
    (delta : Nat) : Prop :=
  ReverseMother114 t gamma (loss113 N L) (ledgeDiscount113 N L + delta) ∧
  0 < delta ∧
  4 * (ledgeDiscount113 N L + delta) ≤ t * gamma

/-- **THEOREM 114.4 (the repaired interface is NONEMPTY).** An explicit,
    kernel-verified witness. This is the deformation that Study 113's
    section 7 asked for, obtained by REVERSING the direction rather than
    by formalising an impossible input. -/
theorem geometric_supply_nonempty114 :
    GeometricSupply114 8 1 4 trivialLedge113 1 := by
  unfold GeometricSupply114 ReverseMother114
  decide

/-- **THEOREM 114.5 (reversed is not the old bound).** A kernel
    counterexample showing `ReverseMother114` and `MotherBound` are
    different logical shapes; neither is a restatement of the other. -/
theorem reverse_is_not_mother114 :
    ReverseMother114 8 1 0 2 ∧ ¬ MotherBound 8 1 0 2 := by
  unfold ReverseMother114 MotherBound
  decide

/-- **THEOREM 114.6 (positive gap lower bound).** The geometric supply
    produces a GENUINE positive lower bound on `Gap114`. Real omega. -/
theorem geometric_supply_gives_gap114 (t gamma N : Nat) (L : RIL113 N)
    (delta : Nat) (h : GeometricSupply114 t gamma N L delta) :
    delta ≤ Gap114 t gamma N L := by
  unfold GeometricSupply114 ReverseMother114 at h
  unfold Gap114
  omega

/-- **THEOREM 114.7 (NONVACUOUS two-bound squeeze).** The ERH shape
    `lower <= e(T) <= upper` reconstructed on the repaired interface:
    geometric lower bound vs arithmetic upper bound, with an explicit
    incompatibility condition in the theorem type. Real proof; the
    premises are satisfiable (Theorem 114.4). -/
theorem two_bound_squeeze114 (t gamma N : Nat) (L : RIL113 N)
    (delta upper : Nat)
    (hG : GeometricSupply114 t gamma N L delta)
    (hA : Gap114 t gamma N L ≤ upper)
    (hsmall : upper < delta) : False := by
  have hgap := geometric_supply_gives_gap114 t gamma N L delta hG
  omega

/-- **THEOREM 114.8 (the squeeze is genuinely nonvacuous).** There exist
    concrete parameters satisfying BOTH the geometric supply and the
    arithmetic upper bound; only the `upper < delta` incompatibility
    turns them into a contradiction. This is what ERH's Thm 5.5/5.6
    independence looks like in the finite shadow. -/
theorem squeeze_premises_satisfiable114 :
    GeometricSupply114 8 1 4 trivialLedge113 1 ∧
    Gap114 8 1 4 trivialLedge113 ≤ 7 := by
  unfold GeometricSupply114 ReverseMother114
  decide

/- ===== 114.4 Frontier: self-correction joined to the real reduction ===== -/

/-- **THEOREM 114.9.** The unconditional reduction survives; the empty
    bridge is retracted; the repaired interface is nonempty; the two
    bounds are different shapes. One inspectable Prop. -/
def Frontier114 : Prop :=
  (Result2 ↔ CoreAttack112.CoreOpen112) ∧
  (∀ (N t gamma : Nat) (L : RIL113 N),
    0 < gamma → 0 < t → projZero113 N L →
    (∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N) →
    ¬ AnalyticSupply113 t gamma N L) ∧
  GeometricSupply114 8 1 4 trivialLedge113 1 ∧
  (ReverseMother114 8 1 0 2 ∧ ¬ MotherBound 8 1 0 2) ∧
  (∀ t gamma d : Nat, 1 ≤ gamma → 2 ≤ t → d ≤ 1 →
    ¬ (t * gamma ≤ d ∧ 4 * d ≤ t * gamma))

theorem frontier114_compiles : Frontier114 := by
  refine ⟨unconditional_core_reduction113, ?_, geometric_supply_nonempty114,
          reverse_is_not_mother114, ?_⟩
  · intro N t gamma L hg ht hz htag
    exact analytic_supply_vacuous114 N t gamma L hg ht hz htag
  · intro t gamma d hg ht hd
    exact directional_incompatibility114 t gamma d hg ht hd

/- 114.5 Kernel probes: computed, not guessed. -/
def probe114 : List Nat :=
  [ Gap114 8 1 4 trivialLedge113,
    ledgeDiscount113 4 trivialLedge113,
    loss113 4 trivialLedge113,
    diag113 4, diag113 6, gamma30,
    (oneMinusEF113 4 trivialLedge113).length ]

theorem probe114_value : probe114 = [7, 1, 0, 1, 1, 1, 5] := by decide

end GoldbachATG.ReverseLedge114
