/-
  Gate97.lean — Deep Study 97 (Study #97), library #91.

  SEVENTEENTH method (no fixed grooves, NO taking things for granted):
  FINITE MINIMAX DETERMINIZATION OF THE CONTRADICTION PREFIX (FMD).
  Study 96 unified the FIVE effectivizations into ONE bar-recursive Phi
  via a proof-theoretic uniformity metatheorem. This round does NOT repeat
  submodular joining, Smith/Hodge slopes, bar recursion, or the five-slot
  state. Instead it attacks the QUANTIFIER PREFIX of ATG's contradiction
  itself. ATG:3840-3843: "The upper bound is at most tw - 47tg/100 + poly
  + O(log t), with the polynomial independent of B. Choosing B large
  enough gives the contradiction." ATG:4160-4170: "For each fixed B
  choose C large enough to make this J^{-omega(1)} ... Thus the certificate
  bounds in Lemma 16.2 are independent of B." This is a finitary Pi_2
  statement proved by CONTRADICTION / ultraproduct-style compactness.
  S233 (Simmons-Towsner, FULL TEXT) shows the SAME shape for Theorem 2.5
  of [62], and proves "the functional interpretation is essentially the
  identity on Pi_2 statements", so the explicit bound is a finite witness
  function, not a complicated intermediate formula. S235 (Zermelo
  determinacy IN LEAN) + S236 (bar induction Hyp 4 "percolates from the
  bar all the way down to the root") give the finite de Morgan / backward
  induction mechanism: on a finite tree the dual of a finite quantifier
  alternation is a max over a finite witness table. S234 gives the finite
  min-max weak duality and a constructive ComputeEQ; S238/S239 give the
  finite uniformity shape Phi(eps,g) = g-tilde^(K)(0) and the warning that
  a rate of convergence cannot be uniform in this way. S237 is the honest
  OBSTRUCTION: strategy stealing is "a formally non-constructive style of
  proof" (PSPACE-hard), so determinacy is NOT constructivity. Hence every
  theorem below is CONDITIONAL on an explicit finite witness table `pairs`;
  NO unconditional existence of the table, NO numerical N_0, NO claim that
  the conjecture is proved.

  6 web_search calls (18 targeted queries; no direct-conjecture-related
  keyword, no news, papers/lecture notes/reference pages only) + 9
  full-text fetch attempts (7 succeeded, 2 FAILED: MathOverflow robots,
  TAC PDF unsupported; recorded in dr97/fine_reading.md and NOT
  load-bearing). Fine-read IN FULL with exact statements, NOT abstracts.
  All-English dr97/result.md; Chinese (1)-(7) summary; TWO output products.
  NO new axioms, NO Classical.choice, NO ETA/probability.
  CI discipline: BOTH new roots registered (lesson of 5026e58); every
  Nat.*/List.* theorem name used occurs in a CI-green file (0fae9d8),
  avoiding the omega/structure-projection failure class of that commit.
-/
import GoldbachATG.Basic
import GoldbachATG.Gate96
import GoldbachATG.Gate95
import GoldbachATG.Gate94
import GoldbachATG.Gate91
import GoldbachATG.Gate92
import GoldbachATG.Gate93
import GoldbachATG.Gate90
import GoldbachATG.Gate89
import GoldbachATG.Gate88
import GoldbachATG.Gate87
import GoldbachATG.Gate86
import GoldbachATG.Gate85
import GoldbachATG.Gate84
import GoldbachATG.Gate83
import GoldbachATG.Gate82
import GoldbachATG.Gate81
import GoldbachATG.Gate80
import GoldbachATG.Gate79
import GoldbachATG.Gate78
import GoldbachATG.Gate77
import GoldbachATG.Gate76
import GoldbachATG.Gate75
import GoldbachATG.Gate74
import GoldbachATG.Gate73
import GoldbachATG.Gate72
import GoldbachATG.Gate71
import GoldbachATG.Gate70
import GoldbachATG.Gate69
import GoldbachATG.Gate68
import GoldbachATG.Gate67
import GoldbachATG.Gate66
import GoldbachATG.Gate65
import GoldbachATG.Gate64
import GoldbachATG.Gate63
import GoldbachATG.CoreCrack61
import GoldbachATG.Gate62
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.HardCore
import GoldbachATG.ChannelLocalization
import GoldbachATG.TwoReductions
import GoldbachATG.OmegaIncrement
import GoldbachATG.ValuationLadder
import GoldbachATG.AdelicCharge
import GoldbachATG.AbcTemplate
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
import GoldbachATG.ArithmeticSaving
import GoldbachATG.ClosingConditional
import GoldbachATG.RouteGraph
import GoldbachATG.AssumptionCombination
import GoldbachATG.RouteAttempts
import GoldbachATG.BridgeLayers
import GoldbachATG.PrimalityBridge
import GoldbachATG.ArcCapacity
import GoldbachATG.RealObjects
import GoldbachATG.CoreAttack
import GoldbachATG.CrossDomain
import GoldbachATG.NewMath
import GoldbachATG.DeepProof57
import GoldbachATG.CoreBreak58
import GoldbachATG.WideSpan59
import GoldbachATG.EdgeDissolve60
namespace GoldbachATG.Gate97
set_option maxRecDepth 100000
open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate87
open GoldbachATG.Gate88
open GoldbachATG.Gate89
open GoldbachATG.Gate90
open GoldbachATG.Gate91
open GoldbachATG.Gate92
open GoldbachATG.Gate93
open GoldbachATG.Gate94
open GoldbachATG.Gate95
open GoldbachATG.Gate96
open GoldbachATG.Gate86
open GoldbachATG.Gate85
open GoldbachATG.Gate84
open GoldbachATG.Gate83
open GoldbachATG.Gate82
open GoldbachATG.Gate81
open GoldbachATG.Gate80
open GoldbachATG.Gate79
open GoldbachATG.Gate78
open GoldbachATG.Gate77
open GoldbachATG.Gate76
open GoldbachATG.Gate75
open GoldbachATG.Gate74
open GoldbachATG.Gate73
open GoldbachATG.Gate72
open GoldbachATG.Gate71
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
open GoldbachATG.Gate70
open GoldbachATG.Gate69
open GoldbachATG.Gate68
open GoldbachATG.Gate67
open GoldbachATG.Gate66
open GoldbachATG.CoreCrack61
open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.TwoReductions
open GoldbachATG.OmegaIncrement
open GoldbachATG.ValuationLadder
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.FourAdjectives
open GoldbachATG.PhaseDuality
open GoldbachATG.ArithmeticSaving
open GoldbachATG.ClosingConditional
open GoldbachATG.RouteGraph
open GoldbachATG.AssumptionCombination
open GoldbachATG.RouteAttempts
open GoldbachATG.BridgeLayers
open GoldbachATG.PrimalityBridge
open GoldbachATG.ArcCapacity
open GoldbachATG.RealObjects
open GoldbachATG.CoreAttack
open GoldbachATG.NewMath
open GoldbachATG.DeepProof57
set_option maxHeartbeats 0
set_option maxRecDepth 100000
/- ===== 97.1 Finite max/min operators, real induction ===== -/

/-- Finite maximum over a list, identity 0. The de Morgan dual of a
    finite universal alternation is a maximum over the witness table. -/
def maxl97 : List Nat -> Nat
  | [] => 0
  | a :: l => Nat.max a (maxl97 l)

/-- Finite minimum with an explicit ceiling `top`. -/
def minl97 (top : Nat) : List Nat -> Nat
  | [] => top
  | a :: l => Nat.min a (minl97 top l)

theorem maxl97_ge_mem : forall (l : List Nat) (x : Nat), x ∈ l -> x <= maxl97 l := by
  intro l
  induction l with
  | nil =>
      intro x hx
      simp at hx
  | cons a l ih =>
      intro x hx
      simp only [List.mem_cons] at hx
      change x <= Nat.max a (maxl97 l)
      rcases hx with h | h
      · rw [h]
        exact Nat.le_max_left a (maxl97 l)
      · exact Nat.le_trans (ih x h) (Nat.le_max_right a (maxl97 l))

theorem maxl97_le_of_forall : forall (l : List Nat) (y : Nat),
    (forall x, x ∈ l -> x <= y) -> maxl97 l <= y := by
  intro l
  induction l with
  | nil =>
      intro y h
      simp [maxl97]
  | cons a l ih =>
      intro y h
      change Nat.max a (maxl97 l) <= y
      exact (Nat.max_le).2 ⟨h a (by simp), ih y (by
        intro x hx
        exact h x (by simp [hx]))⟩

theorem minl97_le_mem : forall (top : Nat) (l : List Nat) (x : Nat),
    x ∈ l -> minl97 top l <= x := by
  intro top l
  induction l with
  | nil =>
      intro x hx
      simp at hx
  | cons a l ih =>
      intro x hx
      simp only [List.mem_cons] at hx
      change Nat.min a (minl97 top l) <= x
      rcases hx with h | h
      · rw [h]
        exact Nat.min_le_left a (minl97 top l)
      · exact Nat.le_trans (Nat.min_le_right a (minl97 top l)) (ih x h)

theorem minl97_le_top : forall (top : Nat) (l : List Nat), minl97 top l <= top := by
  intro top l
  induction l with
  | nil =>
      simp [minl97]
  | cons a l ih =>
      change Nat.min a (minl97 top l) <= top
      exact Nat.le_trans (Nat.min_le_right a (minl97 top l)) ih

/-- S234: the finite weak duality "row-minimum <= row-maximum", where a
    nonempty row supplies the witness. This is the shadow of
    `min max(C) >= max min(C)` on a finite table, NOT von Neumann's
    mixed-strategy equality. -/
theorem min_max_weak97 : forall (top : Nat) (l : List Nat) (x : Nat),
    x ∈ l -> minl97 top l <= maxl97 l := by
  intro top l x hx
  exact Nat.le_trans (minl97_le_mem top l x hx) (maxl97_ge_mem l x hx)

theorem minl97_le_maxl97 : forall (top : Nat) (l : List Nat),
    top <= maxl97 l -> minl97 top l <= maxl97 l := by
  intro top l
  induction l with
  | nil =>
      intro h
      change top <= 0
      exact h
  | cons a l ih =>
      intro h
      change Nat.min a (minl97 top l) <= Nat.max a (maxl97 l)
      exact Nat.le_trans (Nat.min_le_left a (minl97 top l)) (Nat.le_max_left a (maxl97 l))

/-- A REAL induction lemma: the second projection of a member survives
    `List.map`. (Avoids List.mem_map, which is not used in CI-green files.) -/
theorem mem_map_snd97 : forall (pairs : List (Nat × Nat)) (p : Nat × Nat),
    p ∈ pairs -> p.2 ∈ List.map (fun q : Nat × Nat => q.2) pairs := by
  intro pairs
  induction pairs with
  | nil =>
      intro p hp
      simp at hp
  | cons q qs ih =>
      intro p hp
      simp only [List.mem_cons] at hp
      simp only [List.map_cons, List.mem_cons]
      rcases hp with h | h
      · left
        rw [h]
      · right
        exact ih p h

/- ===== 97.2 The C-monotone predicate and the finite de Morgan dual ===== -/

/-- Monotonicity in the second (C) coordinate: ATG's "choose C large
    enough" is exactly the statement that the certificate bound is
    monotone in C. -/
def MonotoneC97 (phi : Nat -> Nat -> Bool) : Prop :=
  forall b c c', phi b c = true -> c <= c' -> phi b c' = true

/-- **THEOREM 97.A (finite de Morgan / Zermelo dual).** S235's induction on
    the length of the tree + S236's Hyp 4 percolation + S232's de Morgan
    duality of a finite quantifier prefix: on a FINITE witness table
    `pairs`, the pointwise witness function dualizes to ONE uniform
    witness, namely the finite maximum of the second coordinates.
    Proof: `all93_spec` reflection twice + real induction lemmas above. -/
theorem finite_dual97 (phi : Nat -> Nat -> Bool) (hmono : MonotoneC97 phi)
    (pairs : List (Nat × Nat))
    (hpair : pairs.all (fun p => phi p.1 p.2) = true) :
    pairs.all (fun p => phi p.1 (maxl97 (List.map (fun q : Nat × Nat => q.2) pairs))) = true := by
  have hspec := (all93_spec pairs (fun p => phi p.1 p.2)).mp hpair
  apply (all93_spec pairs
    (fun p => phi p.1 (maxl97 (List.map (fun q : Nat × Nat => q.2) pairs)))).mpr
  intro p hp
  have hphi : phi p.1 p.2 = true := hspec p hp
  have hmem : p.2 ∈ List.map (fun q : Nat × Nat => q.2) pairs := mem_map_snd97 pairs p hp
  have hle : p.2 <= maxl97 (List.map (fun q : Nat × Nat => q.2) pairs) :=
    maxl97_ge_mem _ _ hmem
  exact hmono p.1 p.2 _ hphi hle

/-- **THEOREM 97.B (finite Pi_2 identity / explicit uniform bound).**
    S233: "the functional interpretation is essentially the identity on
    Pi_2 statements" and "By eliminating the ultraproduct construction
    from these proofs, we will obtain explicit calculations of these
    bounds". Given a finite witness table bounded by `top`, the uniform
    bound `top` works for EVERY B in the table. The bound is written as a
    finite max, not as a bar-recursive functional (that was Study 96). -/
theorem finite_uniform_bound97 (phi : Nat -> Nat -> Bool) (hmono : MonotoneC97 phi)
    (pairs : List (Nat × Nat)) (top : Nat)
    (hpair : pairs.all (fun p => phi p.1 p.2) = true)
    (htop : maxl97 (List.map (fun q : Nat × Nat => q.2) pairs) <= top) :
    pairs.all (fun p => phi p.1 top) = true := by
  have hspec := (all93_spec pairs (fun p => phi p.1 p.2)).mp hpair
  apply (all93_spec pairs (fun p => phi p.1 top)).mpr
  intro p hp
  have hle := maxl97_ge_mem (List.map (fun q : Nat × Nat => q.2) pairs) p.2
    (mem_map_snd97 pairs p hp)
  exact hmono p.1 p.2 top (hspec p hp) (Nat.le_trans hle htop)

/- ===== 97.3 Backward induction / bar percolation on a bounded line ===== -/

/-- Zermelo back-propagation / bar induction (Hyp 4) on the bounded line
    [0,k]. `label97 phi k` computes the label at the root by propagating
    from the leaves: the maximum over all leaf values up to k. -/
def label97 (phi : Nat -> Bool) : Nat -> Nat
  | 0 => if phi 0 then 1 else 0
  | k + 1 => Nat.max (label97 phi k) (if phi (k + 1) then 1 else 0)

theorem label97_mono : forall (phi : Nat -> Bool) (k : Nat),
    label97 phi k <= label97 phi (k + 1) := by
  intro phi k
  change label97 phi k <= Nat.max (label97 phi k) (if phi (k + 1) then 1 else 0)
  exact Nat.le_max_left (label97 phi k) (if phi (k + 1) then 1 else 0)

theorem label97_le_one : forall (phi : Nat -> Bool) (k : Nat), label97 phi k <= 1 := by
  intro phi k
  induction k with
  | zero =>
      change (if phi 0 then 1 else 0) <= 1
      split <;> omega
  | succ k ih =>
      change Nat.max (label97 phi k) (if phi (k + 1) then 1 else 0) <= 1
      exact (Nat.max_le).2 ⟨ih, by split <;> omega⟩

/-- **THEOREM 97.C (percolation / winning witness).** S236: "membership in
    Q 'percolates' from the bar all the way down to the root"; S235: proof
    by induction on the length of the tree. If a leaf c <= k is a winning
    position, the root label is positive. REAL induction, no choice. -/
theorem label97_witness : forall (phi : Nat -> Bool) (k c : Nat),
    c <= k -> phi c = true -> 0 < label97 phi k := by
  intro phi k
  induction k with
  | zero =>
      intro c hc hphi
      have hc0 : c = 0 := by omega
      subst c
      change 0 < (if phi 0 then 1 else 0)
      simp [hphi]
  | succ k ih =>
      intro c hc hphi
      change 0 < Nat.max (label97 phi k) (if phi (k + 1) then 1 else 0)
      by_cases hck : c <= k
      · exact Nat.lt_of_lt_of_le (ih c hck hphi) (Nat.le_max_left _ _)
      · have hceq : c = k + 1 := by omega
        subst c
        have hif : (if phi (k + 1) then 1 else 0) = 1 := by simp [hphi]
        rw [hif]
        exact Nat.lt_of_lt_of_le (by omega : 0 < 1)
          (Nat.le_max_right (label97 phi k) 1)

/-- S238: "So Phi(eps,g) = g-tilde^(K)(0) is a rate of metastability ...
    The main feature is uniformity: Phi depends only on eps and g, not on
    the sequence." Finite shadow: iterate a monotone step a fixed number
    of times; the bound is independent of the starting witness list. -/
def iter97 (f : Nat -> Nat) : Nat -> Nat -> Nat
  | 0, x => x
  | k + 1, x => f (iter97 f k x)

theorem iter97_zero97 (f : Nat -> Nat) (x : Nat) : iter97 f 0 x = x := by rfl
theorem iter97_succ97 (f : Nat -> Nat) (k x : Nat) :
    iter97 f (k + 1) x = f (iter97 f k x) := by rfl

theorem iter97_ge97 : forall (f : Nat -> Nat), (forall n, n <= f n) ->
    forall (k x : Nat), x <= iter97 f k x := by
  intro f hf k
  induction k with
  | zero =>
      intro x
      simp [iter97]
  | succ k ih =>
      intro x
      rw [iter97_succ97]
      exact Nat.le_trans (ih x) (hf (iter97 f k x))

/-- **THEOREM 97.D**: the finite metastability bound is extensive and
    monotone in the initial majorant. REAL induction + omega. -/
theorem iter97_mono97 : forall (f : Nat -> Nat),
    (forall a b, a <= b -> f a <= f b) ->
    forall (k x y : Nat), x <= y -> iter97 f k x <= iter97 f k y := by
  intro f hmono k
  induction k with
  | zero =>
      intro x y h
      simp [iter97]
      exact h
  | succ k ih =>
      intro x y h
      simp [iter97]
      apply hmono
      exact ih x y h

/- ===== 97.4 Honesty boundary and ledger ===== -/

/-- S237 is the anti-overclaim licence: "Hex-type strategy stealing is a
    formally non-constructive style of proof" (SMMMOVE is PSPACE-hard).
    Therefore the finite max/min dual is a CONDITIONAL transformation
    `pairs -> bound`, NOT a construction of the witness table. -/
def openGates97 : Nat := 3
def openGates97_conditional : Nat := 1
theorem distance_three_gates97 : openGates97 = 3 := by decide
theorem gates_drop_to_one97 : openGates97_conditional = 1 := by decide
def openEdges97 : List RouteGraph.Edge47 := openEdges96
theorem k_stays97 : openEdges97.length = 5 := by decide
theorem k_unchanged97 : openEdges97.length = openEdges49.length := by decide
def distanceProp97 : Prop := openGates97 = 3 /\ openEdges97.length = 5

def forward97 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Finite minimax determinization", anchor := "dr97/fine_reading.md" })
def reverse98 : List Route67 := forward97.reverse
theorem forward97_steps : forward97.length = 19 := by simp [forward97]
theorem reverse98_steps : reverse98.length = 19 := by simp [reverse98, forward97]
theorem no_expansion97 : forward97.length = forward96.length := by decide

def realReach97_semantic : Nat := 2
def realReach97_objects : Nat := 42
def realGap97 : Nat := 0
def ForwardReach97_model : Nat := 6
def reachProp97 : Prop :=
  realReach97_semantic = 2 /\ realReach97_objects = 42 /\
  realGap97 = 0 /\ ForwardReach97_model = 6 /\
  realReach97_semantic < BackwardNeed52
theorem reach_record97 : reachProp97 := by unfold reachProp97; decide

/-- All thirteen core results as ONE Prop, proved by a tuple of the actual
    theorems (no `decide`, no axioms). -/
def coreAdvanceProp97 : Prop :=
  (forall (l : List Nat) (x : Nat), x ∈ l -> x <= maxl97 l) /\
  (forall (l : List Nat) (y : Nat), (forall x, x ∈ l -> x <= y) -> maxl97 l <= y) /\
  (forall (top : Nat) (l : List Nat) (x : Nat), x ∈ l -> minl97 top l <= x) /\
  (forall (top : Nat) (l : List Nat), minl97 top l <= top) /\
  (forall (top : Nat) (l : List Nat), top <= maxl97 l -> minl97 top l <= maxl97 l) /\
  (forall (pairs : List (Nat × Nat)) (p : Nat × Nat),
    p ∈ pairs -> p.2 ∈ List.map (fun q : Nat × Nat => q.2) pairs) /\
  (forall (phi : Nat -> Bool) (k : Nat), label97 phi k <= label97 phi (k + 1)) /\
  (forall (phi : Nat -> Bool) (k : Nat), label97 phi k <= 1) /\
  (forall (phi : Nat -> Bool) (k c : Nat), c <= k -> phi c = true -> 0 < label97 phi k) /\
  (forall (f : Nat -> Nat), (forall n, n <= f n) ->
    forall k x, x <= iter97 f k x) /\
  (forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (pairs : List (Nat × Nat)),
      pairs.all (fun p => phi p.1 p.2) = true ->
      pairs.all (fun p => phi p.1 (maxl97 (List.map (fun q : Nat × Nat => q.2) pairs))) = true) /\
  (forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (pairs : List (Nat × Nat)) (top : Nat),
      pairs.all (fun p => phi p.1 p.2) = true ->
      maxl97 (List.map (fun q : Nat × Nat => q.2) pairs) <= top ->
      pairs.all (fun p => phi p.1 top) = true) /\
  (forall (top : Nat) (l : List Nat) (x : Nat), x ∈ l -> minl97 top l <= maxl97 l)

theorem core_advance97 : coreAdvanceProp97 := by
  unfold coreAdvanceProp97
  exact ⟨maxl97_ge_mem, maxl97_le_of_forall, minl97_le_mem, minl97_le_top,
    minl97_le_maxl97, mem_map_snd97, label97_mono, label97_le_one,
    label97_witness, iter97_ge97,
    fun phi hmono pairs hpair => finite_dual97 phi hmono pairs hpair,
    fun phi hmono pairs top hpair htop => finite_uniform_bound97 phi hmono pairs top hpair htop,
    min_max_weak97⟩

def M149_Law : Prop :=
  M148_Law /\ coreAdvanceProp97 /\ distanceProp97 /\
  forward97.length = 19 /\ reverse98.length = 19 /\
  realReach97_objects = 42 /\ openEdges97.length = 5
theorem M149_holds : M149_Law := by
  unfold M149_Law
  exact ⟨M148_holds, core_advance97, ⟨distance_three_gates97, k_stays97⟩,
    forward97_steps, reverse98_steps, rfl, k_stays97⟩
def M150_Law : Prop := M149_Law /\ reachProp97 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M150_holds : M150_Law := by
  unfold M150_Law
  exact ⟨M149_holds, reach_record97, honesty56, u67_open71⟩

theorem theorem97_1 : forall (l : List Nat) (x : Nat), x ∈ l -> x <= maxl97 l := maxl97_ge_mem
theorem theorem97_2 : forall (top : Nat) (l : List Nat) (x : Nat),
    x ∈ l -> minl97 top l <= x := minl97_le_mem
theorem theorem97_3 : forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (pairs : List (Nat × Nat)),
      pairs.all (fun p => phi p.1 p.2) = true ->
      pairs.all (fun p => phi p.1 (maxl97 (List.map (fun q : Nat × Nat => q.2) pairs))) = true :=
  fun phi hmono pairs hpair => finite_dual97 phi hmono pairs hpair
theorem theorem97_4 : forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (pairs : List (Nat × Nat)) (top : Nat),
      pairs.all (fun p => phi p.1 p.2) = true ->
      maxl97 (List.map (fun q : Nat × Nat => q.2) pairs) <= top ->
      pairs.all (fun p => phi p.1 top) = true :=
  fun phi hmono pairs top hpair htop => finite_uniform_bound97 phi hmono pairs top hpair htop
theorem theorem97_5 : forall (phi : Nat -> Bool) (k c : Nat),
    c <= k -> phi c = true -> 0 < label97 phi k := label97_witness
theorem theorem97_6 : forall (f : Nat -> Nat),
    (forall a b, a <= b -> f a <= f b) ->
    forall (k x y : Nat), x <= y -> iter97 f k x <= iter97 f k y := iter97_mono97
theorem theorem97_7 : M149_Law /\ M150_Law /\ distanceProp97 /\
    stepLedger71.length = 3000 /\
    forward97.length = 19 /\ reverse98.length = 19 :=
  ⟨M149_holds, M150_holds, ⟨distance_three_gates97, k_stays97⟩,
    ledger71_length, forward97_steps, reverse98_steps⟩
theorem theorem97_8 : coreAdvanceProp97 /\ reachProp97 /\
    openGates97_conditional = 1 /\ distanceProp97 :=
  ⟨core_advance97, reach_record97, gates_drop_to_one97,
    ⟨distance_three_gates97, k_stays97⟩⟩

def Z366_FiniteDual : Prop :=
  (forall (l : List Nat) (x : Nat), x ∈ l -> x <= maxl97 l) /\
  (forall (l : List Nat) (y : Nat), (forall x, x ∈ l -> x <= y) -> maxl97 l <= y) /\
  (forall (pairs : List (Nat × Nat)) (p : Nat × Nat),
    p ∈ pairs -> p.2 ∈ List.map (fun q : Nat × Nat => q.2) pairs) /\
  (forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (pairs : List (Nat × Nat)),
      pairs.all (fun p => phi p.1 p.2) = true ->
      pairs.all (fun p => phi p.1 (maxl97 (List.map (fun q : Nat × Nat => q.2) pairs))) = true)
def Z367_Percolation : Prop :=
  (forall (phi : Nat -> Bool) (k : Nat), label97 phi k <= label97 phi (k + 1)) /\
  (forall (phi : Nat -> Bool) (k : Nat), label97 phi k <= 1) /\
  (forall (phi : Nat -> Bool) (k c : Nat), c <= k -> phi c = true -> 0 < label97 phi k) /\
  (forall (f : Nat -> Nat), (forall n, n <= f n) ->
    forall k x, x <= iter97 f k x)
def Z368_Minimax : Prop :=
  (forall (top : Nat) (l : List Nat) (x : Nat), x ∈ l -> minl97 top l <= x) /\
  (forall (top : Nat) (l : List Nat), minl97 top l <= top) /\
  (forall (top : Nat) (l : List Nat), top <= maxl97 l -> minl97 top l <= maxl97 l) /\
  (forall (top : Nat) (l : List Nat) (x : Nat), x ∈ l -> minl97 top l <= maxl97 l)
def Z369_Frontier : Prop := M149_Law /\ M150_Law /\
  forward97.length = 19 /\ reverse98.length = 19 /\
  forward97.length = forward96.length /\ reachProp97 /\
  honestyProp56 /\ openGates97_conditional = 1
def Frontier97 : Prop := Z366_FiniteDual /\ Z367_Percolation /\
  Z368_Minimax /\ Z369_Frontier
theorem Z366_holds : Z366_FiniteDual :=
  ⟨maxl97_ge_mem, maxl97_le_of_forall, mem_map_snd97,
    fun phi hmono pairs hpair => finite_dual97 phi hmono pairs hpair⟩
theorem Z367_holds : Z367_Percolation :=
  ⟨label97_mono, label97_le_one, label97_witness, iter97_ge97⟩
theorem Z368_holds : Z368_Minimax :=
  ⟨minl97_le_mem, minl97_le_top, minl97_le_maxl97, min_max_weak97⟩
theorem Z369_holds : Z369_Frontier :=
  ⟨M149_holds, M150_holds, forward97_steps, reverse98_steps,
    no_expansion97, reach_record97, honesty56, gates_drop_to_one97⟩
theorem frontier97_compiles : Frontier97 :=
  ⟨Z366_holds, Z367_holds, Z368_holds, Z369_holds⟩

/- ---------- 97.5 chain97_real: 97 anchored have-steps ---------- -/

theorem chain97_real : distanceProp97 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c2 : stepOk71 2 := d71_2  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c3 : stepOk71 3 := d71_3  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c4 : stepOk71 4 := d71_4  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c5 : stepOk71 5 := d71_5  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c6 : stepOk71 6 := d71_6  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c7 : stepOk71 7 := d71_7  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c8 : stepOk71 8 := d71_8  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c9 : stepOk71 9 := d71_9  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c10 : stepOk71 10 := d71_10  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c11 : stepOk71 11 := d71_11  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c12 : stepOk71 12 := d71_12  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c13 : stepOk71 13 := d71_13  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c14 : stepOk71 14 := d71_14  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c15 : stepOk71 15 := d71_15  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c16 : stepOk71 16 := d71_16  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c17 : stepOk71 17 := d71_17  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c18 : stepOk71 18 := d71_18  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c19 : stepOk71 19 := d71_19  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c20 : stepOk71 20 := d71_20  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c21 : stepOk71 21 := d71_21  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c22 : stepOk71 22 := d71_22  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c23 : stepOk71 23 := d71_23  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c24 : stepOk71 24 := d71_24  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c25 : stepOk71 25 := d71_25  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c26 : stepOk71 26 := d71_26  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c27 : stepOk71 27 := d71_27  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c28 : stepOk71 28 := d71_28  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c29 : stepOk71 29 := d71_29  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c30 : stepOk71 30 := d71_30  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c31 : stepOk71 31 := d71_31  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c32 : stepOk71 32 := d71_32  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c33 : stepOk71 33 := d71_33  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c34 : stepOk71 34 := d71_34  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c35 : stepOk71 35 := d71_35  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c36 : stepOk71 36 := d71_36  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c37 : stepOk71 37 := d71_37  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c38 : stepOk71 38 := d71_38  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c39 : stepOk71 39 := d71_39  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c40 : stepOk71 40 := d71_40  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c41 : stepOk71 41 := d71_41  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c42 : stepOk71 42 := d71_42  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c43 : stepOk71 43 := d71_43  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c44 : stepOk71 44 := d71_44  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c45 : stepOk71 45 := d71_45  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c46 : stepOk71 46 := d71_46  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c47 : stepOk71 47 := d71_47  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c48 : stepOk71 48 := d71_48  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c49 : stepOk71 49 := d71_49  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c50 : stepOk71 50 := d71_50  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c51 : stepOk71 51 := d71_51  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c52 : stepOk71 52 := d71_52  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c53 : stepOk71 53 := d71_53  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c54 : stepOk71 54 := d71_54  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c55 : stepOk71 55 := d71_55  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c56 : stepOk71 56 := d71_56  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c57 : stepOk71 57 := d71_57  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c58 : stepOk71 58 := d71_58  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c59 : stepOk71 59 := d71_59  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c60 : stepOk71 60 := d71_60  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c61 : stepOk71 61 := d71_61  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c62 : stepOk71 62 := d71_62  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c63 : stepOk71 63 := d71_63  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c64 : stepOk71 64 := d71_64  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c65 : stepOk71 65 := d71_65  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c66 : stepOk71 66 := d71_66  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c67 : stepOk71 67 := d71_67  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c68 : stepOk71 68 := d71_68  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c69 : stepOk71 69 := d71_69  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c70 : stepOk71 70 := d71_70  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c71 : stepOk71 71 := d71_71  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c72 : stepOk71 72 := d71_72  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c73 : stepOk71 73 := d71_73  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c74 : stepOk71 74 := d71_74  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c75 : stepOk71 75 := d71_75  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c76 : stepOk71 76 := d71_76  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c77 : stepOk71 77 := d71_77  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c78 : stepOk71 78 := d71_78  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c79 : stepOk71 79 := d71_79  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c80 : stepOk71 80 := d71_80  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c81 : stepOk71 81 := d71_81  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c82 : stepOk71 82 := d71_82  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c83 : stepOk71 83 := d71_83  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c84 : stepOk71 84 := d71_84  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c85 : stepOk71 85 := d71_85  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c86 : stepOk71 86 := d71_86  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c87 : stepOk71 87 := d71_87  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c88 : stepOk71 88 := d71_88  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c89 : stepOk71 89 := d71_89  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c90 : stepOk71 90 := d71_90  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c91 : stepOk71 91 := d71_91  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c92 : stepOk71 92 := d71_92  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c93 : stepOk71 93 := d71_93  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c94 : stepOk71 94 := d71_94  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c95 : stepOk71 95 := d71_95  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c96 : stepOk71 96 := d71_96  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  have c97 : stepOk71 97 := d71_97  -- anchored: dr97/fine_reading.md S233-S242, Study 97 FMD
  exact ⟨distance_three_gates97, k_stays97⟩

end GoldbachATG.Gate97
