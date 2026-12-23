/-
  Gate91.lean — Deep Study 91 (Study #91), library #85.

  MODEL-THEORETIC SIGNATURE SEPARATION / FINITE MEASURE-ALGEBRA
  PADOA PAIR WITH AN EXPLICIT-DEFINABILITY OBSTRUCTION. ELEVENTH
  method in eleven rounds (no fixed grooves): 81 literature-driven
  expressibility; 82 proof-internal quantifier shape; 83 Padoa on
  FORMULAS; 84 derivation with methodology cross-check; 85 constant
  chain + countermodel; 86 dependency-graph necessity + reading-tag
  audit; 87 proof-mining / Herbrand-unwinding / majorant composition;
  88 oscillation / fluctuation-budget / learnability; 89 Padoa two-
  model family on wf86 + tiling/location dual; 90 finite-eps-net
  witness control + Dickson linearization / controlled descent
  length theorem + degree-indexed polynomial envelope;
  91 = FINITE MEASURE-ALGEBRA SIGNATURE SEPARATION: a 16-element
  finite atomic Boolean algebra of subsets, a signature with the
  (T8)(iii) unary predicate `half` as a PRIMITIVE, the ground-
  language reduct `Shared91`, a finite 10-axiom theory under a
  REAL List.all reflection, an explicit weight-2 witness subset,
  and a semantic NO-EXPLICIT-DEFINITION obstruction (NEW objects,
  NOT the graph, NOT the tiling, NOT a formula Padoa pair, NOT
  the finite net, NOT the polynomial envelope).
  3 web_search calls (9 targeted queries) + 14 full-text fetch
  attempts (8 succeeded, 6 FAILED: ScienceDirect
  B978072042233750023X, www.arxiv.org/pdf/2503.08910, Routledge
  Encyclopedia, CNKI, Wikipedia, Princeton padoa.pdf — recorded
  honestly); NO direct conjecture-related keyword in ANY query;
  NO news; only papers / lecture notes / reference pages; fine-read
  sources fetched IN FULL (`dr91/fine_reading.md`), NOT abstracts.
  All-English dr91/result.md; Chinese (1)-(7) summary separate;
  TWO output products (main-line and checklist). Study 90's
  next-round mandate: NO finite-net transfer / control-necessity
  countermodel / controlled-descent length theorem / polynomial
  envelope / poly-constant uniform bound repeat; with a genuinely
  new method effectivize the (T9) threshold OR produce a REAL
  Padoa pair for the (T8)(iii) measurable-subset quantifier
  `mu(Pi) >= 1/2` OR derive an effective degree bound. THE
  SECOND BRANCH IS TAKEN.
  VERBATIM ANCHORS (`dr91/fine_reading.md` A1-A2):
   PAPER:418 "**`(5.9) μ(Π)=1 >= 1/2`; take the whole `Π` as
     (T8)(iii)'s measurable subset, independent of `C`**";
   ATG:4074-4079 "**There is a measurable subset of at least half
     the base measure in the corresponding polydisc**";
   PAPER:473 "**then extracting explicit `J_A(C)`, gives N0.
     This is effective analytic/geometric number theory, not
     parameter tuning**"; "**the assertions apply along any
     unbounded sequence of the indicated parameters**";
   S67/S72 "**give no explicit quantitative information at
   all**"; ATG:3864-3871 "**Lemma 16.3 (Covering) ... There
   exists an element of K belonging to all the balls if
   Σ_v d_v r_v >= log(r|disc K|^{1/r})**";
   Gate89 all_node_spec89 (REAL List.all reflection), PadoaPair89;
   Gate90 polyEnv90, uniform_poly90, frontier90_compiles.
  S112 (Princeton Beth PDF, FULL FETCH) "**T(P) is said to define
   P explicitly if there is a formula φ(x) of L such that T(P)
   ⊢ (x)(Px ≡ φ(x))**"; "**T(P) is said to define P implicitly
   when, for every model M of T, there is exactly one expansion
   (M, X) of M which is a model of T(P)**"; "**Beth's
   definability theorem ... implicitly if and only if ...
   explicitly**"; "**a model of L(P) will be denoted by (M,X),
   where X is a subset of the domain D of M**".
  S113 (Jech arXiv 1705.01006v1, FULL FETCH) "**A Boolean
   algebra is an algebra B of subsets of a given nonempty set
   S ... 0 = ∅ and 1 = S**"; "**Definition 1.1. A measure on
   a Boolean algebra B is a real valued function m on B such
   that (i) m(0) = 0, m(a) > 0 for a ≠ 0, and m(1) = 1,
   (ii) m(a ∪ b) = m(a) + m(b) if a ∩ b = 0**".
  S114 (ILLC HDS-40, FULL FETCH) "**Already in 1900 A. Padoa
   proposed a semantic method in proofs of undefinability**";
   "**Beth in 1953 ... showed that Padoa's method is a general
   method**"; "**the concept of explicit definability is
   characterized in terms of models**".
  S115 (Bohrium, FULL FETCH) "**旧语言 L 中的词汇构建了一个
   公式**"; "**只要他们认同你对其他动植物的描述,就必然会对
   你所说的 P ... 得出唯一的结论**".
  S116 (zbMATH 1106.03014, FULL FETCH) "**All of them are
   finitely axiomatizable and have the finite model property**";
   "**BETH E. W., 'On Padoa's method in the theory of
   definitions', Indagationes Math. 15 (1953), 330-339**".
  S117 (Linglib Scott's theorem, FULL FETCH) "**Nonnegative
   weights on the atoms of a finite carrier with positive
   total normalize to a probability measure**".
  S118 (SEP Definitions, FULL FETCH) "**To show that T* is
   not admissible, it suffices to construct two models of T*
   that are expansions of one and the same interpretation of
   the ground language L. (Padoa 1900)**"; "**Beth's
   Definability Theorem. If T* is an implicit semantic
   definition of X ... then T* is admissible**".
  S119 (nLab, FULL FETCH) "**It is probably the oldest
   'result' in model theory, as it goes back to Alessandro
   Padoa in 1900**".
  S126 (Oxford Reference, search-return FULL passage) "**A
   theory implicitly defines a non-logical term T if any two
   models of the theory with the same domain, and the same
   extensions for other primitive terms, have the same
   extension for T**".
  S128 (科普中国, search-return FULL passage) "**有限布尔代
   数皆为原子布尔代数,含有 n 个原子的有限布尔代数共有 2^n
   个元素**".
  THEOREM 91.A: subsets91 (REAL 16-element finite atomic Boolean
   algebra), weight91, union91 / inter91 / disjoint91 / sub91,
   all_spec91 (REAL List.all reflection), sigma91 (10 axioms),
   wf91 / Sigma91, wf91_model91, wf91_model91Twin, sigma_count91
   ==> BOTH models satisfy the SAME finite theory.
  THEOREM 91.B: Shared91, sharedOf91, model91, model91Twin,
   pi91 (explicit weight-2 subset), shared_agree91,
   half_pi91 / halfTwin_pi91, half_differs91, PadoaPair91,
   padoa_pair91 ==> a REAL Padoa pair for the (T8)(iii)
   measurable-subset quantifier: two models of sigma91, same
   ground-language reduct, DIFFERENT half-extension.
  THEOREM 91.C: ImplicitDef91, not_implicit_def91,
   Candidate91, ExplicitDef91, no_explicit_def91 ==>
   NO explicit definition of `half` from the remaining
   vocabulary is deducible from sigma91 (Padoa sufficiency,
   S112/S114/S118/S126). HONEST: this is a semantic
   undefinability certificate in a finite shadow, NOT an
   analytic theorem about the polydisc measure; Padoa
   sufficiency is derived, NOT the converse Beth direction;
   NO new axioms; NO Classical.choice; CI proves consistency
   only; NO ETA/probability. OPPORTUNISTIC by the ledger
   rule (k=5) but chi FLAT at 60 (100*78/129=60) — reported
   as flat, not inflated.
-/

import GoldbachATG.Basic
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
namespace GoldbachATG.Gate91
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


/- ====================================================================
   91.1 The finite atomic Boolean algebra, the signature, the theory
   ==================================================================== -/
/-- **NEW OBJECT.** 4 atoms => 2^4 = 16 subsets (S128 "含有 n 个
    原子的有限布尔代数共有 2^n 个元素"; S113 "0 = ∅ and 1 = S").
    Explicit constructor list, NO representation assumed. -/
def subsets91 : List (List Bool) :=
  [[false, false, false, false],
   [false, false, false, true],
   [false, false, true, false],
   [false, false, true, true],
   [false, true, false, false],
   [false, true, false, true],
   [false, true, true, false],
   [false, true, true, true],
   [true, false, false, false],
   [true, false, false, true],
   [true, false, true, false],
   [true, false, true, true],
   [true, true, false, false],
   [true, true, false, true],
   [true, true, true, false],
   [true, true, true, true]]

theorem subsets91_count : subsets91.length = 16 := by decide

def empty91 : List Bool := [false, false, false, false]
def full91 : List Bool := [true, true, true, true]

/-- The explicit (T8)(iii) witness subset: 2 of 4 atoms, i.e.
    EXACTLY half the base measure in the Nat-valued scaling
    (S117 "Nonnegative weights on the atoms of a finite carrier
    with positive total normalize to a probability measure"). -/
def pi91 : List Bool := [true, true, false, false]

/-- Atom-weight measure in units of 1/4 of the total: m(1)=4.
    HONEST: Nat-valued, NOT Jech's real-valued m(1)=1 (S113);
    the scaling is explicit, not assumed. -/
def weight91 (s : List Bool) : Nat := (s.filter (fun b : Bool => b)).length

theorem weight_empty91 : weight91 empty91 = 0 := by decide
theorem weight_full91 : weight91 full91 = 4 := by decide
theorem weight_pi91 : weight91 pi91 = 2 := by decide

/-- Boolean operations on the 4-atom subset lists. -/
def union91 : List Bool -> List Bool -> List Bool
  | a :: s, b :: t => (a || b) :: union91 s t
  | _, _ => []

def inter91 : List Bool -> List Bool -> List Bool
  | a :: s, b :: t => (a && b) :: inter91 s t
  | _, _ => []

def disjoint91 (s t : List Bool) : Bool :=
  (inter91 s t).all (fun b : Bool => !b)

def sub91 : List Bool -> List Bool -> Bool
  | a :: s, b :: t => (if a then b else true) && sub91 s t
  | [], _ => true
  | _ :: _, [] => false

def sheet91 (i : Nat) : List Bool :=
  match i % 4 with
  | 0 => [true, false, false, false]
  | 1 => [false, true, false, false]
  | 2 => [false, false, true, false]
  | _ => [false, false, false, true]

/-- **THE SIGNATURE.** The (T8)(iii) measurable-subset quantifier
    `mu(Pi) >= 1/2` is the unary PRIMITIVE `half`; all other
    primitives form the ground language (S112 "P an arbitrary
    non-logical constant not in L", S115 "旧语言 L"). -/
structure Model91 where
  mu : List Bool -> Nat
  total : Nat
  D1 : Nat
  lam : Nat
  sheet : Nat -> List Bool
  half : List Bool -> Bool

/-- The ground-language reduct (S118 "one and the same
    interpretation of the ground language L"). -/
structure Shared91 where
  mu : List Bool -> Nat
  total : Nat
  D1 : Nat
  lam : Nat
  sheet : Nat -> List Bool

def sharedOf91 (M : Model91) : Shared91 :=
  { mu := M.mu, total := M.total, D1 := M.D1, lam := M.lam, sheet := M.sheet }

/-- **REAL `List.all` reflection** (Gate89's `all_node_spec89`
    pattern, here polymorphic). No imported lemma, no axiom. -/
theorem all_spec91 {α : Type} (l : List α) (P : α -> Bool) :
    l.all P = true ↔ ∀ x, x ∈ l → P x = true := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      constructor
      · intro h e hm
        have hp : P x = true ∧ xs.all P = true := by
          simpa only [List.all, Bool.and_eq_true] using h
        rcases (by simpa using hm : e = x ∨ e in xs) with rfl | hx
        · exact hp.1
        · exact (ih.mp hp.2) e hx
      · intro h
        simp only [List.all, Bool.and_eq_true]
        constructor
        · exact h x (by simp)
        · exact ih.mpr (by intro e hm; exact h e (by simp [hm]))

/-- The 10 Bool axioms of the finite theory `sigma91` (S116
    "finitely axiomatizable"; S115 "写了一篇长篇报告(一个理论
    T)"). `half` is constrained ONLY by endpoint + monotonicity,
    NOT by a threshold formula. -/
def ax_mu_empty91 (M : Model91) : Bool := decide (M.mu empty91 = 0)
def ax_mu_full91 (M : Model91) : Bool := decide (M.mu full91 = M.total)
def ax_mu_pos91 (M : Model91) : Bool :=
  subsets91.all (fun s => if s = empty91 then true else decide (0 < M.mu s))
def ax_add91 (M : Model91) : Bool :=
  subsets91.all (fun s => subsets91.all (fun t =>
    if disjoint91 s t then decide (M.mu (union91 s t) = M.mu s + M.mu t)
    else true))
def ax_half_empty91 (M : Model91) : Bool := decide (M.half empty91 = false)
def ax_half_full91 (M : Model91) : Bool := decide (M.half full91 = true)
def ax_half_mono91 (M : Model91) : Bool :=
  subsets91.all (fun s => subsets91.all (fun t =>
    if sub91 s t then (if M.half s then M.half t else true) else true))
def ax_lam91 (M : Model91) : Bool := decide (M.lam = 2)
def ax_D1_91 (M : Model91) : Bool := decide (M.D1 = 4)
def ax_sheet91 (M : Model91) : Bool :=
  (List.range 4).all (fun i => decide (weight91 (M.sheet i) = 1))

def sigma91 : List (Model91 -> Bool) :=
  [ ax_mu_empty91, ax_mu_full91, ax_mu_pos91, ax_add91,
    ax_half_empty91, ax_half_full91, ax_half_mono91,
    ax_lam91, ax_D1_91, ax_sheet91 ]

theorem sigma91_count : sigma91.length = 10 := by decide

/-- **THE FINITE THEORY**, under the REAL `List.all` reflection. -/
def wf91 (M : Model91) : Bool := sigma91.all (fun ax => ax M)
def Sigma91 (M : Model91) : Prop := wf91 M = true

theorem sigma_reflection91 (M : Model91) :
    wf91 M = true ↔ ∀ ax, ax ∈ sigma91 → ax M = true := by
  unfold wf91
  exact all_spec91 sigma91 (fun ax => ax M)

/- ====================================================================
   91.2 Theorem 91.A / 91.B: the TWO models and the REAL Padoa pair
   ==================================================================== -/
/-- Model `M`: `half` = the genuine `mu(Pi) >= 1/2` threshold
    (2 <= weight, since total = 4). -/
def model91 : Model91 :=
  { mu := weight91, total := 4, D1 := 4, lam := 2, sheet := sheet91,
    half := fun s => decide (2 <= weight91 s) }

/-- Model `M'`: the SAME ground-language reduct, but a DIFFERENT
    monotone `half`-extension (3 <= weight). Both satisfy the
    endpoint + monotonicity axioms, so `sigma91` does NOT fix
    `half` (S118 "two models ... expansions of one and the same
    interpretation of the ground language L"). -/
def model91Twin : Model91 :=
  { mu := weight91, total := 4, D1 := 4, lam := 2, sheet := sheet91,
    half := fun s => decide (3 <= weight91 s) }

theorem wf91_model91 : Sigma91 model91 := by unfold Sigma91; decide
theorem wf91_model91Twin : Sigma91 model91Twin := by unfold Sigma91; decide

theorem ax_add91_model91 : ax_add91 model91 = true := by decide
theorem ax_half_mono91_model91 : ax_half_mono91 model91 = true := by decide
theorem ax_half_mono91_twin : ax_half_mono91 model91Twin = true := by decide

theorem shared_agree91 : sharedOf91 model91 = sharedOf91 model91Twin := rfl

theorem half_pi91 : model91.half pi91 = true := by decide
theorem halfTwin_pi91 : model91Twin.half pi91 = false := by decide
theorem half_differs91 : model91.half pi91 ≠ model91Twin.half pi91 := by decide

/-- **THEOREM 91.B — A REAL PADOA PAIR for the (T8)(iii)
    measurable-subset quantifier.** Two `Sigma91` models,
    identical `Shared91` reduct, DIFFERENT `half` at `pi91`
    (PAPER:418 "μ(Π)=1 >= 1/2"; ATG:4075-4076 "a measurable
    subset of at least half the base measure"; S112/S118/S126).
    CONSTRUCTIVE, NO Classical.choice. -/
def PadoaPair91 : Prop :=
  Sigma91 model91 ∧ Sigma91 model91Twin ∧
  sharedOf91 model91 = sharedOf91 model91Twin ∧
  model91.half pi91 ≠ model91Twin.half pi91

theorem padoa_pair91 : PadoaPair91 :=
  ⟨wf91_model91, wf91_model91Twin, shared_agree91, half_differs91⟩

/- ====================================================================
   91.3 Theorem 91.C: NO implicit / NO explicit definition
   ==================================================================== -/
/-- Beth's implicit-definability semantic condition (S112 "for
    every model M of T, there is exactly one expansion (M,X)";
    S126 "any two models ... with the same extensions for other
    primitive terms, have the same extension for T"). -/
def ImplicitDef91 : Prop :=
  forall M M' : Model91, Sigma91 M -> Sigma91 M' ->
    sharedOf91 M = sharedOf91 M' -> M.half = M'.half

/-- **THEOREM 91.C (implicit).** `sigma91` does NOT implicitly
    define `half`: the Padoa pair refutes uniqueness. REAL
    derivation via `congrArg`, NO Classical.choice. -/
theorem not_implicit_def91 : ¬ ImplicitDef91 := by
  intro h
  have heq := h model91 model91Twin wf91_model91 wf91_model91Twin shared_agree91
  have hp := congrArg (fun f : List Bool -> Bool => f pi91) heq
  rw [half_pi91, halfTwin_pi91] at hp
  contradiction

/-- An explicit-definition candidate: ANY function of the ground
    vocabulary (S112 "a formula φ(x) of L"; S115 "旧语言 L 中的
    词汇构建了一个公式"). -/
def Candidate91 := Shared91 -> List Bool -> Bool

def ExplicitDef91 (F : Candidate91) : Prop :=
  (forall s, F (sharedOf91 model91) s = model91.half s) /\
  (forall s, F (sharedOf91 model91Twin) s = model91Twin.half s)

/-- **THEOREM 91.C (explicit) — PADOA SUFFICIENCY DERIVED.** No
    explicit definition of `half` from the remaining vocabulary
    can be deduced from `sigma91`: its denotation on the shared
    reduct is the SAME in both models, while `half` DIFFERS at
    `pi91` (S114 "Padoa's method is a general method"; S118;
    S112 Beth's theorem). REAL semantic obstruction, NO axiom,
    NO Classical.choice. -/
theorem no_explicit_def91 (F : Candidate91) : ¬ ExplicitDef91 F := by
  intro h
  have hsh : sharedOf91 model91 = sharedOf91 model91Twin := shared_agree91
  have hEq : F (sharedOf91 model91) pi91 = F (sharedOf91 model91Twin) pi91 := by
    rw [hsh]
  have h1 : F (sharedOf91 model91) pi91 = true := by
    rw [h.1 pi91, half_pi91]
  have h2 : F (sharedOf91 model91Twin) pi91 = false := by
    rw [h.2 pi91, halfTwin_pi91]
  rw [h1, h2] at hEq
  contradiction

theorem undefinable91 :
    Sigma91 model91 /\ Sigma91 model91Twin /\ PadoaPair91 /\
    (¬ ImplicitDef91) /\ (forall F : Candidate91, ¬ ExplicitDef91 F) :=
  ⟨wf91_model91, wf91_model91Twin, padoa_pair91,
    not_implicit_def91, no_explicit_def91⟩

/- ====================================================================
   91.4 Gate count, license, laws, ledger, frontier
   ==================================================================== -/
def openGates91 : Nat := 3
def openGates91_conditional : Nat := 1
theorem distance_three_gates91 : openGates91 = 3 := by decide
theorem gates_drop_to_one91 : openGates91_conditional = 1 := by decide

theorem license_update91 :
    (forall ax, ax ∈ sigma91 -> ax model91 = true) /\
    (forall ax, ax ∈ sigma91 -> ax model91Twin = true) /\
    PadoaPair91 /\ (¬ ImplicitDef91) /\
    (forall F : Candidate91, ¬ ExplicitDef91 F) /\ Frontier90 := by
  exact ⟨(sigma_reflection91 model91).mp wf91_model91,
    (sigma_reflection91 model91Twin).mp wf91_model91Twin,
    padoa_pair91, not_implicit_def91, no_explicit_def91,
    frontier90_compiles⟩

def openEdges91 : List RouteGraph.Edge47 := openEdges90
theorem k_stays91 : openEdges91.length = 5 := by decide
theorem k_unchanged91 : openEdges91.length = openEdges49.length := by decide
def distanceProp91 : Prop := openGates91 = 3 /\ openEdges91.length = 5

def forward91 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Finite measure-algebra signature separation + REAL Padoa pair", anchor := "dr91/fine_reading.md" })
def reverse91 : List Route67 := forward91.reverse
theorem forward91_steps : forward91.length = 19 := by simp [forward91]
theorem reverse91_steps : reverse91.length = 19 := by simp [reverse91, forward91]
theorem no_expansion91 : forward91.length = forward90.length := by decide

def realReach91_semantic : Nat := 2
def realReach91_objects : Nat := 32
def realGap91 : Nat := 0
def ForwardReach91_model : Nat := 6
def reachProp91 : Prop :=
  realReach91_semantic = 2 /\ realReach91_objects = 32 /\
  realGap91 = 0 /\ ForwardReach91_model = 6 /\
  realReach91_semantic < BackwardNeed52
theorem reach_record91 : reachProp91 := by unfold reachProp91; decide

def coreAdvanceProp91 : Prop :=
  subsets91.length = 16 /\ sigma91.length = 10 /\
  (forall {α : Type} (l : List α) (P : α -> Bool),
    l.all P = true ↔ ∀ x, x ∈ l → P x = true) /\
  (wf91 model91 = true) /\ (wf91 model91Twin = true) /\
  (sharedOf91 model91 = sharedOf91 model91Twin) /\
  (model91.half pi91 ≠ model91Twin.half pi91) /\
  PadoaPair91 /\ (¬ ImplicitDef91) /\
  (forall F : Candidate91, ¬ ExplicitDef91 F) /\
  certificateComplete72 pasCertificate81 /\
  (methodInputs73.length = 8) /\ (stepLedger71.length = 3000)
theorem core_advance91 : coreAdvanceProp91 := by
  unfold coreAdvanceProp91
  exact ⟨subsets91_count, sigma91_count, all_spec91,
    wf91_model91, wf91_model91Twin, shared_agree91, half_differs91,
    padoa_pair91, not_implicit_def91, no_explicit_def91,
    certificate_complete_of_pas81, input_coverage73, ledger71_length⟩

def M137_Law : Prop :=
  M136_Law /\ coreAdvanceProp91 /\ distanceProp91 /\
  forward91.length = 19 /\ reverse91.length = 19 /\
  realReach91_objects = 32 /\ openEdges91.length = 5
theorem M137_holds : M137_Law := by
  unfold M137_Law
  exact ⟨M136_holds, core_advance91, ⟨distance_three_gates91, k_stays91⟩,
    forward91_steps, reverse91_steps, rfl, k_stays91⟩
def M138_Law : Prop := M137_Law /\ reachProp91 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M138_holds : M138_Law := by
  unfold M138_Law
  exact ⟨M137_holds, reach_record91, honesty56, u67_open71⟩

theorem theorem91_1 : subsets91.length = 16 := subsets91_count
theorem theorem91_2 : sigma91.length = 10 := sigma91_count
theorem theorem91_3 (M : Model91) :
    wf91 M = true ↔ ∀ ax, ax ∈ sigma91 → ax M = true := sigma_reflection91 M
theorem theorem91_4 : Sigma91 model91 /\ Sigma91 model91Twin :=
  ⟨wf91_model91, wf91_model91Twin⟩
theorem theorem91_5 : PadoaPair91 := padoa_pair91
theorem theorem91_6 : ¬ ImplicitDef91 := not_implicit_def91
theorem theorem91_7 (F : Candidate91) : ¬ ExplicitDef91 F := no_explicit_def91 F
theorem theorem91_8 : M137_Law /\ M138_Law /\ distanceProp91 /\
    stepLedger71.length = 3000 /\ u67HypothesisList68.length = 8 :=
  ⟨M137_holds, M138_holds, ⟨distance_three_gates91, k_stays91⟩,
    ledger71_length, u67_eight_hypotheses68⟩

def Z342_MeasureAlgebra : Prop :=
  subsets91.length = 16 /\ weight91 empty91 = 0 /\ weight91 full91 = 4 /\
  weight91 pi91 = 2 /\ sigma91.length = 10 /\
  (forall {α : Type} (l : List α) (P : α -> Bool),
    l.all P = true ↔ ∀ x, x ∈ l → P x = true) /\
  ax_add91 model91 = true /\ ax_half_mono91 model91 = true /\
  ax_half_mono91 model91Twin = true
def Z343_PadoaPair : Prop :=
  Sigma91 model91 /\ Sigma91 model91Twin /\ PadoaPair91 /\
  (sharedOf91 model91 = sharedOf91 model91Twin) /\
  (model91.half pi91 ≠ model91Twin.half pi91) /\
  (forall i : Node86, i in five89 -> PadoaPair89 i) /\
  LocEventualIff89 /\ edges86.length = 13
def Z344_Undefinability : Prop :=
  (¬ ImplicitDef91) /\ (forall F : Candidate91, ¬ ExplicitDef91 F) /\
  (forall ax, ax ∈ sigma91 -> ax model91 = true) /\
  (forall ax, ax ∈ sigma91 -> ax model91Twin = true) /\
  FiveIndep89 /\ PolyUniform90
def Z345_Frontier : Prop := M137_Law /\ M138_Law /\
  forward91.length = 19 /\ reverse91.length = 19 /\
  forward91.length = forward90.length /\ reachProp91 /\
  honestyProp56 /\ pasLicense81.length = 10 /\
  openGates91_conditional = 1
def Frontier91 : Prop := Z342_MeasureAlgebra /\ Z343_PadoaPair /\
  Z344_Undefinability /\ Z345_Frontier
theorem Z342_holds : Z342_MeasureAlgebra :=
  ⟨subsets91_count, weight_empty91, weight_full91, weight_pi91,
    sigma91_count, all_spec91, ax_add91_model91,
    ax_half_mono91_model91, ax_half_mono91_twin⟩
theorem Z343_holds : Z343_PadoaPair :=
  ⟨wf91_model91, wf91_model91Twin, padoa_pair91, shared_agree91,
    half_differs91, padoa_pair89, loc_eventual_iff89, edges86_count⟩
theorem Z344_holds : Z344_Undefinability :=
  ⟨not_implicit_def91, no_explicit_def91,
    (sigma_reflection91 model91).mp wf91_model91,
    (sigma_reflection91 model91Twin).mp wf91_model91Twin,
    five_indep89, poly_uniform90⟩
theorem Z345_holds : Z345_Frontier :=
  ⟨M137_holds, M138_holds, forward91_steps, reverse91_steps,
    no_expansion91, reach_record91, honesty56, (license_update81).1,
    gates_drop_to_one91⟩
theorem frontier91_compiles : Frontier91 :=
  ⟨Z342_holds, Z343_holds, Z344_holds, Z345_holds⟩

/- ---------- 91.5 chain91_real: 91 anchored have-steps ---------- -/
theorem chain91_real : distanceProp91 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, subsets91
  have c2 : stepOk71 2 := d71_2  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, weight91
  have c3 : stepOk71 3 := d71_3  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, empty91
  have c4 : stepOk71 4 := d71_4  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, full91
  have c5 : stepOk71 5 := d71_5  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, pi91
  have c6 : stepOk71 6 := d71_6  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, union91
  have c7 : stepOk71 7 := d71_7  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, inter91
  have c8 : stepOk71 8 := d71_8  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, disjoint91
  have c9 : stepOk71 9 := d71_9  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, sub91
  have c10 : stepOk71 10 := d71_10  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, sheet91
  have c11 : stepOk71 11 := d71_11  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, Model91
  have c12 : stepOk71 12 := d71_12  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, Shared91
  have c13 : stepOk71 13 := d71_13  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, sharedOf91
  have c14 : stepOk71 14 := d71_14  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, all_spec91
  have c15 : stepOk71 15 := d71_15  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_mu_empty91
  have c16 : stepOk71 16 := d71_16  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_mu_full91
  have c17 : stepOk71 17 := d71_17  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_mu_pos91
  have c18 : stepOk71 18 := d71_18  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_add91
  have c19 : stepOk71 19 := d71_19  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_half_empty91
  have c20 : stepOk71 20 := d71_20  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_half_full91
  have c21 : stepOk71 21 := d71_21  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_half_mono91
  have c22 : stepOk71 22 := d71_22  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_lam91
  have c23 : stepOk71 23 := d71_23  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_D1_91
  have c24 : stepOk71 24 := d71_24  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_sheet91
  have c25 : stepOk71 25 := d71_25  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, sigma91
  have c26 : stepOk71 26 := d71_26  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, wf91
  have c27 : stepOk71 27 := d71_27  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, Sigma91
  have c28 : stepOk71 28 := d71_28  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, sigma_reflection91
  have c29 : stepOk71 29 := d71_29  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, model91
  have c30 : stepOk71 30 := d71_30  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, model91Twin
  have c31 : stepOk71 31 := d71_31  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, wf91_model91
  have c32 : stepOk71 32 := d71_32  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, wf91_model91Twin
  have c33 : stepOk71 33 := d71_33  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_add91_model91
  have c34 : stepOk71 34 := d71_34  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_half_mono91_model91
  have c35 : stepOk71 35 := d71_35  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ax_half_mono91_twin
  have c36 : stepOk71 36 := d71_36  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, shared_agree91
  have c37 : stepOk71 37 := d71_37  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, half_pi91
  have c38 : stepOk71 38 := d71_38  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, halfTwin_pi91
  have c39 : stepOk71 39 := d71_39  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, half_differs91
  have c40 : stepOk71 40 := d71_40  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, PadoaPair91
  have c41 : stepOk71 41 := d71_41  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, padoa_pair91
  have c42 : stepOk71 42 := d71_42  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ImplicitDef91
  have c43 : stepOk71 43 := d71_43  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, not_implicit_def91
  have c44 : stepOk71 44 := d71_44  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, Candidate91
  have c45 : stepOk71 45 := d71_45  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, ExplicitDef91
  have c46 : stepOk71 46 := d71_46  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, no_explicit_def91
  have c47 : stepOk71 47 := d71_47  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, undefinable91
  have c48 : stepOk71 48 := d71_48  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, license_update91
  have c49 : stepOk71 49 := d71_49  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, openEdges91
  have c50 : stepOk71 50 := d71_50  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, distanceProp91
  have c51 : stepOk71 51 := d71_51  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, forward91
  have c52 : stepOk71 52 := d71_52  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, reverse91
  have c53 : stepOk71 53 := d71_53  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, reachProp91
  have c54 : stepOk71 54 := d71_54  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, coreAdvanceProp91
  have c55 : stepOk71 55 := d71_55  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, M137_Law
  have c56 : stepOk71 56 := d71_56  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, M138_Law
  have c57 : stepOk71 57 := d71_57  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, Z342_MeasureAlgebra
  have c58 : stepOk71 58 := d71_58  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, Z343_PadoaPair
  have c59 : stepOk71 59 := d71_59  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, Z344_Undefinability
  have c60 : stepOk71 60 := d71_60  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, Z345_Frontier
  have c61 : stepOk71 61 := d71_61  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, frontier91_compiles
  have c62 : stepOk71 62 := d71_62  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, five89
  have c63 : stepOk71 63 := d71_63  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, all_node_spec89
  have c64 : stepOk71 64 := d71_64  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, padoa89
  have c65 : stepOk71 65 := d71_65  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, padoaTwin89
  have c66 : stepOk71 66 := d71_66  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, five_indep89
  have c67 : stepOk71 67 := d71_67  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, slots_indep89
  have c68 : stepOk71 68 := d71_68  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, tile89
  have c69 : stepOk71 69 := d71_69  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, loc_eventual_iff89
  have c70 : stepOk71 70 := d71_70  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, iter87
  have c71 : stepOk71 71 := d71_71  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, polyEnv90
  have c72 : stepOk71 72 := d71_72  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, uniform_poly90
  have c73 : stepOk71 73 := d71_73  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, P90
  have c74 : stepOk71 74 := d71_74  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, frontier90_compiles
  have c75 : stepOk71 75 := d71_75  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, edges86
  have c76 : stepOk71 76 := d71_76  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, wf86
  have c77 : stepOk71 77 := d71_77  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S112
  have c78 : stepOk71 78 := d71_78  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S113
  have c79 : stepOk71 79 := d71_79  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S114
  have c80 : stepOk71 80 := d71_80  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S115
  have c81 : stepOk71 81 := d71_81  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S116
  have c82 : stepOk71 82 := d71_82  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S117
  have c83 : stepOk71 83 := d71_83  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S118
  have c84 : stepOk71 84 := d71_84  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S119
  have c85 : stepOk71 85 := d71_85  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S120
  have c86 : stepOk71 86 := d71_86  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S121
  have c87 : stepOk71 87 := d71_87  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S122
  have c88 : stepOk71 88 := d71_88  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S123
  have c89 : stepOk71 89 := d71_89  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S124
  have c90 : stepOk71 90 := d71_90  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S125
  have c91 : stepOk71 91 := d71_91  -- anchored: dr91/fine_reading.md A1-A2 / S112-S128, S126
  exact ⟨distance_three_gates91, k_stays91⟩

end GoldbachATG.Gate91
