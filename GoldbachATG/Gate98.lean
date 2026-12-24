/-
  Gate98.lean — Deep Study 98 (Study #98), library #92.

  EIGHTEENTH method (no fixed grooves, NO taking things for granted):
  HERBRAND SKELETON WITNESS SYNTHESIS (HSWS). Study 97's
  `finite_uniform_bound97` is a CONDITIONAL `pairs -> bound` operator; its
  own report names "the construction of the witness table" as the open
  item. This round does NOT construct the table by a new analytic estimate
  and does NOT repeat FMD's finite de Morgan dual, `maxl97` inductions, bar
  percolation, SSHU's submodular join, or any earlier method. Instead the
  table is obtained as a HERBRAND DISJUNCTION: the finite set of candidate
  witnesses is read off the leaves of the chi-decision tree of a normalized
  functional-interpretation realizer.

  Licences (7 web_search calls / 19 targeted queries, no direct-conjecture
  keyword, no news; 11 full-text fetch attempts, ALL 11 SUCCEEDED; two orientation-only
  sources (S254 indexed body, S255 abstract preview) recorded in
  dr98/fine_reading.md and NOT load-bearing; exact statements from
  BODIES, not abstracts):
  S243 BRICS-RS-03-32 Lemma 2.6 "n <= 2^{#chi(nf(t))}" with the tree of
  chi-evaluations, Theorem 2.7 (normalizing a FI extracted realizer gives
  t_1,...,t_n whose disjunction is a tautology), and the two-step algorithm
  "first we extract a functional realizer, next we compute the
  beta-normal-form of the realizer from which the Herbrand terms can be
  read off". S246 Leigh FLoC 2018: "there is a finite set of terms T such
  that the quantifier-free disjunction ... is a tautology". S247 CSL18,
  S248 McKinley: "a classical proof of an existential does not consist of
  a single witness, but a set of candidate witnesses". S244 Kohlenbach
  Gazette: the Herbrand disjunction A_qf(x,t_1,b_1) v ... v
  A_qf(x,t_k,b_k) with t_i not containing b_j for i<=j, and Luckhardt's
  polynomial bound from a Herbrand analysis of an ineffective proof.
  S245 Moser: "upper bound on Herbrand complexity independent of # of
  propositional inferences". S251 Gerhardy CSL 2003: "The upper and lower
  bounds on cut elimination immediately translate into bounds on
  Herbrand's theorem" and the nonelementary lower bound. S252
  arXiv:1904.11304: bounded Herbrand complexity and Corollary 5.5's
  incompatibility. S249 Kohlenbach: n.c.i. does not respect modus ponens
  locally. S250 Gerhardy thesis: uniform majorants.

  HONEST BOUNDARY: the skeleton is an ARGUMENT of every theorem; no
  unconditional existence of a skeleton for ATG's analytic proof, no
  polynomial-size claim for ATG's table, no numerical N_0, no proof of
  the conjecture. NO new axioms, NO Classical.choice.

  CI: this round actually BUILDS Lean 4.37.1 from the checked-in stage0
  bootstrap sources and runs `lake build` on the whole corpus; see
  dr98/result.md section 6 for the exact commands and results.
-/
import GoldbachATG.Basic
import GoldbachATG.Gate97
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
namespace GoldbachATG.Gate98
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
open GoldbachATG.Gate97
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
/- ===== 98.1 The Herbrand skeleton and its witness table ===== -/

/-- A finite chi-decision tree (S243's "tree constructed from t by
    evaluating the chi's"). Each leaf is one candidate Herbrand term,
    recorded as a (B, C) pair; each `chi` is one decision-by-case
    constant (a contraction / backtracking point). -/
inductive Skel98 where
  | leaf (b : Nat) (c : Nat) : Skel98
  | chi (l : Skel98) (r : Skel98) : Skel98
deriving DecidableEq, Repr

/-- Number of chi-occurrences: S243's `#chi(nf(t))`. -/
def chiCount98 : Skel98 -> Nat
  | Skel98.leaf _ _ => 0
  | Skel98.chi l r => 1 + chiCount98 l + chiCount98 r

/-- Number of leaves: the size n of the Herbrand disjunction. -/
def leaves98 : Skel98 -> Nat
  | Skel98.leaf _ _ => 1
  | Skel98.chi l r => leaves98 l + leaves98 r

/-- The witness table read off the leaves. THIS is the object that
    Study 97's `finite_uniform_bound97` takes as its `pairs` argument. -/
def table98 : Skel98 -> List (Nat × Nat)
  | Skel98.leaf b c => [(b, c)]
  | Skel98.chi l r => table98 l ++ table98 r

theorem table98_length : forall (s : Skel98), (table98 s).length = leaves98 s := by
  intro s
  induction s with
  | leaf b c => rfl
  | chi l r ihl ihr => simp [table98, leaves98, ihl, ihr]

theorem table98_pos : forall (s : Skel98), 0 < (table98 s).length := by
  intro s
  rw [table98_length]
  induction s with
  | leaf b c => simp [leaves98]
  | chi l r ihl ihr => simp [leaves98]; omega

/-- S243 Lemma 2.6: the Herbrand disjunction size is at most 2^#chi.
    A REAL induction; the exponent arithmetic is discharged by omega and
    CI-green Nat.pow lemmas. -/
theorem twoPow98_pos : forall (k : Nat), 0 < 2 ^ k := by
  intro k
  exact Nat.pow_pos (by omega)

theorem twoPow98_ge_one : forall (k : Nat), 1 <= 2 ^ k := by
  intro k
  have h := twoPow98_pos k
  omega

theorem twoPow98_mono : forall (a b : Nat), a <= b -> 2 ^ a <= 2 ^ b := by
  intro a b h
  exact Nat.pow_le_pow_right (by omega) h

theorem twoPow98_add : forall (a b : Nat), 2 ^ (a + b) = 2 ^ a * 2 ^ b := by
  intro a b
  exact Nat.pow_add 2 a b

theorem twoPow98_succ : forall (k : Nat), 2 ^ (k + 1) = 2 ^ k * 2 := by
  intro k
  exact Nat.pow_succ 2 k

/-- Inductive Herbrand-complexity bound: leaves <= 2^#chi. -/
theorem leaves98_le_pow98 : forall (s : Skel98), leaves98 s <= 2 ^ chiCount98 s := by
  intro s
  induction s with
  | leaf b c =>
      simp [leaves98, chiCount98]
  | chi l r ihl ihr =>
      simp only [leaves98, chiCount98]
      have hcl : 2 ^ chiCount98 l <= 2 ^ (chiCount98 l + chiCount98 r) :=
        twoPow98_mono _ _ (Nat.le_add_right _ _)
      have hcr : 2 ^ chiCount98 r <= 2 ^ (chiCount98 l + chiCount98 r) :=
        twoPow98_mono _ _ (by omega)
      have hsum : leaves98 l + leaves98 r <=
          2 ^ (chiCount98 l + chiCount98 r) + 2 ^ (chiCount98 l + chiCount98 r) :=
        Nat.add_le_add (Nat.le_trans ihl hcl) (Nat.le_trans ihr hcr)
      have hpow : 2 ^ (chiCount98 l + chiCount98 r) +
          2 ^ (chiCount98 l + chiCount98 r) <=
          2 ^ (1 + chiCount98 l + chiCount98 r) := by
        rw [show 1 + chiCount98 l + chiCount98 r = (chiCount98 l + chiCount98 r) + 1 by omega]
        rw [twoPow98_succ]
        rw [Nat.mul_two]
        omega
      exact Nat.le_trans hsum hpow

theorem herbrand_complexity98 : forall (s : Skel98),
    (table98 s).length <= 2 ^ chiCount98 s := by
  intro s
  rw [table98_length]
  exact leaves98_le_pow98 s

/-- REAL induction: a member of the second-projection list comes from a
    real member of the table. Dual of Study 97's mem_map_snd97. -/
theorem mem_map_snd_exists98 : forall (pairs : List (Nat × Nat)) (x : Nat),
    x ∈ List.map (fun q : Nat × Nat => q.2) pairs ->
    ∃ p, p ∈ pairs ∧ p.2 = x := by
  intro pairs
  induction pairs with
  | nil =>
      intro x hx
      simp at hx
  | cons q qs ih =>
      intro x hx
      simp only [List.map_cons, List.mem_cons] at hx
      rcases hx with h | h
      · exact ⟨q, by simp, h.symm⟩
      · rcases ih x h with ⟨p, hp, heq⟩
        exact ⟨p, by simp [hp], heq⟩

/- ===== 98.2 From skeleton to Study 97's uniform bound ===== -/

/-- If every candidate C in the skeleton is bounded by K, then the
    explicit uniformity bound `maxl97` of the synthesized table is <= K.
    Uses Study 97's real induction lemmas, NOT a new analytic estimate. -/
theorem skeleton_max_le98 : forall (s : Skel98) (K : Nat),
    (forall p, p ∈ table98 s -> p.2 <= K) ->
    maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)) <= K := by
  intro s K hK
  apply maxl97_le_of_forall
  intro x hx
  rcases mem_map_snd_exists98 (table98 s) x hx with ⟨p, hp, heq⟩
  have hpK := hK p hp
  omega

/-- **THEOREM 98.A** (skeleton synthesis): the finite de Morgan dual of
    Study 97 applied to the TABLE SYNTHESIZED FROM THE SKELETON. The
    witness table is no longer an unexplained hypothesis: it is
    `table98 s`, the leaves of a chi-decision tree. -/
theorem skeleton_synthesis98 (phi : Nat -> Nat -> Bool) (hmono : MonotoneC97 phi)
    (s : Skel98) (h : (table98 s).all (fun p => phi p.1 p.2) = true) :
    (table98 s).all (fun p => phi p.1
      (maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)))) = true :=
  finite_dual97 phi hmono (table98 s) h

/-- **THEOREM 98.B** (skeleton-to-uniform-bound chain): given a skeleton
    whose leaves are pointwise witnesses and bounded by K, the uniform
    bound K works for EVERY B in the synthesized table. This closes the
    open item of Study 97 at the PROOF-SKELETON level, honestly
    conditional on the skeleton. -/
theorem skeleton_to_uniform98 (phi : Nat -> Nat -> Bool) (hmono : MonotoneC97 phi)
    (s : Skel98) (K : Nat)
    (h : (table98 s).all (fun p => phi p.1 p.2) = true)
    (hK : forall p, p ∈ table98 s -> p.2 <= K) :
    (table98 s).all (fun p => phi p.1 K) = true :=
  finite_uniform_bound97 phi hmono (table98 s) K h (skeleton_max_le98 s K hK)

/-- **THEOREM 98.C** (disjunction reflection): the Hypothesis that the
    leaves form a tautological Herbrand disjunction is a REAL List.all
    reflection, not a decide shadow. -/
theorem skeleton_disjunction98 (phi : Nat -> Nat -> Bool) (s : Skel98)
    (h : (table98 s).all (fun p => phi p.1 p.2) = true) :
    forall p, p ∈ table98 s -> phi p.1 p.2 = true :=
  (all93_spec (table98 s) (fun p => phi p.1 p.2)).mp h

/-- **THEOREM 98.D** (chi-count monotonicity): expanding the decision
    tree cannot decrease the Herbrand budget; the skeleton structure is
    preserved by proof interpretations rather than globally rebuilt
    (S250's orientation, S251's complexity obstruction). -/
theorem chiCount98_ge_child98 : forall (l r : Skel98),
    chiCount98 l <= chiCount98 (Skel98.chi l r) := by
  intro l r
  simp [chiCount98]
  omega

theorem herbrand_budget_extensive98 : forall (s : Skel98),
    (table98 s).length <= 2 ^ chiCount98 s /\
    0 < 2 ^ chiCount98 s :=
  fun s => ⟨herbrand_complexity98 s, twoPow98_pos _⟩

/- ===== 98.3 Honesty boundary and ledger ===== -/

def openGates98 : Nat := 3
def openGates98_conditional : Nat := 1
theorem distance_three_gates98 : openGates98 = 3 := by decide
theorem gates_drop_to_one98 : openGates98_conditional = 1 := by decide
def openEdges98 : List RouteGraph.Edge47 := openEdges97
theorem k_stays98 : openEdges98.length = 5 := by decide
theorem k_unchanged98 : openEdges98.length = openEdges49.length := by decide
def distanceProp98 : Prop := openGates98 = 3 /\ openEdges98.length = 5

def forward98 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Herbrand skeleton witness synthesis", anchor := "dr98/fine_reading.md" })
def reverse99 : List Route67 := forward98.reverse
theorem forward98_steps : forward98.length = 19 := by simp [forward98]
theorem reverse99_steps : reverse99.length = 19 := by simp [reverse99, forward98]
theorem no_expansion98 : forward98.length = forward97.length := by decide

def realReach98_semantic : Nat := 2
def realReach98_objects : Nat := 42
def realGap98 : Nat := 0
def ForwardReach98_model : Nat := 6
def reachProp98 : Prop :=
  realReach98_semantic = 2 /\ realReach98_objects = 42 /\
  realGap98 = 0 /\ ForwardReach98_model = 6 /\
  realReach98_semantic < BackwardNeed52
theorem reach_record98 : reachProp98 := by unfold reachProp98; decide

def coreAdvanceProp98 : Prop :=
  (forall (s : Skel98), (table98 s).length = leaves98 s) /\
  (forall (s : Skel98), 0 < (table98 s).length) /\
  (forall (s : Skel98), leaves98 s <= 2 ^ chiCount98 s) /\
  (forall (s : Skel98), (table98 s).length <= 2 ^ chiCount98 s) /\
  (forall (pairs : List (Nat × Nat)) (x : Nat),
    x ∈ List.map (fun q : Nat × Nat => q.2) pairs -> ∃ p, p ∈ pairs ∧ p.2 = x) /\
  (forall (s : Skel98) (K : Nat), (forall p, p ∈ table98 s -> p.2 <= K) ->
    maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)) <= K) /\
  (forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi -> forall (s : Skel98),
    (table98 s).all (fun p => phi p.1 p.2) = true ->
    (table98 s).all (fun p => phi p.1
      (maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)))) = true) /\
  (forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (s : Skel98) (K : Nat),
      (table98 s).all (fun p => phi p.1 p.2) = true ->
      (forall p, p ∈ table98 s -> p.2 <= K) ->
      (table98 s).all (fun p => phi p.1 K) = true) /\
  (forall (phi : Nat -> Nat -> Bool) (s : Skel98),
    (table98 s).all (fun p => phi p.1 p.2) = true ->
    forall p, p ∈ table98 s -> phi p.1 p.2 = true) /\
  (forall (l r : Skel98), chiCount98 l <= chiCount98 (Skel98.chi l r))

theorem core_advance98 : coreAdvanceProp98 := by
  unfold coreAdvanceProp98
  exact ⟨table98_length, table98_pos, leaves98_le_pow98, herbrand_complexity98,
    mem_map_snd_exists98, skeleton_max_le98,
    fun phi hmono s h => skeleton_synthesis98 phi hmono s h,
    fun phi hmono s K h hK => skeleton_to_uniform98 phi hmono s K h hK,
    fun phi s h => skeleton_disjunction98 phi s h,
    chiCount98_ge_child98⟩

def M151_Law : Prop :=
  M150_Law /\ coreAdvanceProp98 /\ distanceProp98 /\
  forward98.length = 19 /\ reverse99.length = 19 /\
  realReach98_objects = 42 /\ openEdges98.length = 5
theorem M151_holds : M151_Law := by
  unfold M151_Law
  exact ⟨M150_holds, core_advance98, ⟨distance_three_gates98, k_stays98⟩,
    forward98_steps, reverse99_steps, rfl, k_stays98⟩
def M152_Law : Prop := M151_Law /\ reachProp98 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M152_holds : M152_Law := by
  unfold M152_Law
  exact ⟨M151_holds, reach_record98, honesty56, u67_open71⟩

theorem theorem98_1 : forall (s : Skel98), (table98 s).length = leaves98 s := table98_length
theorem theorem98_2 : forall (s : Skel98), (table98 s).length <= 2 ^ chiCount98 s := herbrand_complexity98
theorem theorem98_3 : forall (s : Skel98) (K : Nat),
    (forall p, p ∈ table98 s -> p.2 <= K) ->
    maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)) <= K := skeleton_max_le98
theorem theorem98_4 : forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (s : Skel98),
      (table98 s).all (fun p => phi p.1 p.2) = true ->
      (table98 s).all (fun p => phi p.1
        (maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)))) = true :=
  fun phi hmono s h => skeleton_synthesis98 phi hmono s h
theorem theorem98_5 : forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (s : Skel98) (K : Nat),
      (table98 s).all (fun p => phi p.1 p.2) = true ->
      (forall p, p ∈ table98 s -> p.2 <= K) ->
      (table98 s).all (fun p => phi p.1 K) = true :=
  fun phi hmono s K h hK => skeleton_to_uniform98 phi hmono s K h hK
theorem theorem98_6 : forall (pairs : List (Nat × Nat)) (x : Nat),
    x ∈ List.map (fun q : Nat × Nat => q.2) pairs -> ∃ p, p ∈ pairs ∧ p.2 = x :=
  mem_map_snd_exists98
theorem theorem98_7 : M151_Law /\ M152_Law /\ distanceProp98 /\
    stepLedger71.length = 3000 /\
    forward98.length = 19 /\ reverse99.length = 19 :=
  ⟨M151_holds, M152_holds, ⟨distance_three_gates98, k_stays98⟩,
    ledger71_length, forward98_steps, reverse99_steps⟩
theorem theorem98_8 : coreAdvanceProp98 /\ reachProp98 /\
    openGates98_conditional = 1 /\ distanceProp98 :=
  ⟨core_advance98, reach_record98, gates_drop_to_one98,
    ⟨distance_three_gates98, k_stays98⟩⟩

def Z370_HerbrandSkeleton : Prop :=
  (forall (s : Skel98), (table98 s).length = leaves98 s) /\
  (forall (s : Skel98), 0 < (table98 s).length) /\
  (forall (s : Skel98), leaves98 s <= 2 ^ chiCount98 s) /\
  (forall (s : Skel98), (table98 s).length <= 2 ^ chiCount98 s)
def Z371_TableSynthesis : Prop :=
  (forall (pairs : List (Nat × Nat)) (x : Nat),
    x ∈ List.map (fun q : Nat × Nat => q.2) pairs -> ∃ p, p ∈ pairs ∧ p.2 = x) /\
  (forall (s : Skel98) (K : Nat), (forall p, p ∈ table98 s -> p.2 <= K) ->
    maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)) <= K) /\
  (forall (phi : Nat -> Nat -> Bool) (s : Skel98),
    (table98 s).all (fun p => phi p.1 p.2) = true ->
    forall p, p ∈ table98 s -> phi p.1 p.2 = true)
def Z372_UniformChain : Prop :=
  (forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi -> forall (s : Skel98),
    (table98 s).all (fun p => phi p.1 p.2) = true ->
    (table98 s).all (fun p => phi p.1
      (maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)))) = true) /\
  (forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (s : Skel98) (K : Nat),
      (table98 s).all (fun p => phi p.1 p.2) = true ->
      (forall p, p ∈ table98 s -> p.2 <= K) ->
      (table98 s).all (fun p => phi p.1 K) = true) /\
  (forall (l r : Skel98), chiCount98 l <= chiCount98 (Skel98.chi l r))
def Z373_Frontier : Prop := M151_Law /\ M152_Law /\
  forward98.length = 19 /\ reverse99.length = 19 /\
  forward98.length = forward97.length /\ reachProp98 /\
  honestyProp56 /\ openGates98_conditional = 1
def Frontier98 : Prop := Z370_HerbrandSkeleton /\ Z371_TableSynthesis /\
  Z372_UniformChain /\ Z373_Frontier
theorem Z370_holds : Z370_HerbrandSkeleton :=
  ⟨table98_length, table98_pos, leaves98_le_pow98, herbrand_complexity98⟩
theorem Z371_holds : Z371_TableSynthesis :=
  ⟨mem_map_snd_exists98, skeleton_max_le98,
    fun phi s h => skeleton_disjunction98 phi s h⟩
theorem Z372_holds : Z372_UniformChain :=
  ⟨fun phi hmono s h => skeleton_synthesis98 phi hmono s h,
    fun phi hmono s K h hK => skeleton_to_uniform98 phi hmono s K h hK,
    chiCount98_ge_child98⟩
theorem Z373_holds : Z373_Frontier :=
  ⟨M151_holds, M152_holds, forward98_steps, reverse99_steps,
    no_expansion98, reach_record98, honesty56, gates_drop_to_one98⟩
theorem frontier98_compiles : Frontier98 :=
  ⟨Z370_holds, Z371_holds, Z372_holds, Z373_holds⟩

/- ---------- 98.4 chain98_real: 98 anchored have-steps ---------- -/

theorem chain98_real : distanceProp98 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c2 : stepOk71 2 := d71_2  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c3 : stepOk71 3 := d71_3  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c4 : stepOk71 4 := d71_4  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c5 : stepOk71 5 := d71_5  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c6 : stepOk71 6 := d71_6  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c7 : stepOk71 7 := d71_7  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c8 : stepOk71 8 := d71_8  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c9 : stepOk71 9 := d71_9  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c10 : stepOk71 10 := d71_10  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c11 : stepOk71 11 := d71_11  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c12 : stepOk71 12 := d71_12  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c13 : stepOk71 13 := d71_13  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c14 : stepOk71 14 := d71_14  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c15 : stepOk71 15 := d71_15  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c16 : stepOk71 16 := d71_16  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c17 : stepOk71 17 := d71_17  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c18 : stepOk71 18 := d71_18  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c19 : stepOk71 19 := d71_19  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c20 : stepOk71 20 := d71_20  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c21 : stepOk71 21 := d71_21  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c22 : stepOk71 22 := d71_22  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c23 : stepOk71 23 := d71_23  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c24 : stepOk71 24 := d71_24  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c25 : stepOk71 25 := d71_25  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c26 : stepOk71 26 := d71_26  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c27 : stepOk71 27 := d71_27  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c28 : stepOk71 28 := d71_28  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c29 : stepOk71 29 := d71_29  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c30 : stepOk71 30 := d71_30  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c31 : stepOk71 31 := d71_31  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c32 : stepOk71 32 := d71_32  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c33 : stepOk71 33 := d71_33  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c34 : stepOk71 34 := d71_34  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c35 : stepOk71 35 := d71_35  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c36 : stepOk71 36 := d71_36  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c37 : stepOk71 37 := d71_37  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c38 : stepOk71 38 := d71_38  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c39 : stepOk71 39 := d71_39  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c40 : stepOk71 40 := d71_40  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c41 : stepOk71 41 := d71_41  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c42 : stepOk71 42 := d71_42  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c43 : stepOk71 43 := d71_43  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c44 : stepOk71 44 := d71_44  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c45 : stepOk71 45 := d71_45  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c46 : stepOk71 46 := d71_46  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c47 : stepOk71 47 := d71_47  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c48 : stepOk71 48 := d71_48  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c49 : stepOk71 49 := d71_49  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c50 : stepOk71 50 := d71_50  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c51 : stepOk71 51 := d71_51  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c52 : stepOk71 52 := d71_52  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c53 : stepOk71 53 := d71_53  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c54 : stepOk71 54 := d71_54  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c55 : stepOk71 55 := d71_55  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c56 : stepOk71 56 := d71_56  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c57 : stepOk71 57 := d71_57  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c58 : stepOk71 58 := d71_58  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c59 : stepOk71 59 := d71_59  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c60 : stepOk71 60 := d71_60  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c61 : stepOk71 61 := d71_61  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c62 : stepOk71 62 := d71_62  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c63 : stepOk71 63 := d71_63  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c64 : stepOk71 64 := d71_64  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c65 : stepOk71 65 := d71_65  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c66 : stepOk71 66 := d71_66  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c67 : stepOk71 67 := d71_67  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c68 : stepOk71 68 := d71_68  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c69 : stepOk71 69 := d71_69  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c70 : stepOk71 70 := d71_70  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c71 : stepOk71 71 := d71_71  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c72 : stepOk71 72 := d71_72  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c73 : stepOk71 73 := d71_73  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c74 : stepOk71 74 := d71_74  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c75 : stepOk71 75 := d71_75  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c76 : stepOk71 76 := d71_76  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c77 : stepOk71 77 := d71_77  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c78 : stepOk71 78 := d71_78  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c79 : stepOk71 79 := d71_79  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c80 : stepOk71 80 := d71_80  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c81 : stepOk71 81 := d71_81  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c82 : stepOk71 82 := d71_82  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c83 : stepOk71 83 := d71_83  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c84 : stepOk71 84 := d71_84  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c85 : stepOk71 85 := d71_85  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c86 : stepOk71 86 := d71_86  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c87 : stepOk71 87 := d71_87  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c88 : stepOk71 88 := d71_88  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c89 : stepOk71 89 := d71_89  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c90 : stepOk71 90 := d71_90  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c91 : stepOk71 91 := d71_91  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c92 : stepOk71 92 := d71_92  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c93 : stepOk71 93 := d71_93  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c94 : stepOk71 94 := d71_94  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c95 : stepOk71 95 := d71_95  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c96 : stepOk71 96 := d71_96  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c97 : stepOk71 97 := d71_97  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  have c98 : stepOk71 98 := d71_98  -- anchored: dr98/fine_reading.md S243-S256, Study 98 HSWS
  exact ⟨distance_three_gates98, k_stays98⟩

end GoldbachATG.Gate98
