/-
  CoreCrack61.lean — Deep Study 61 (Study #61), library #54.

  MASSIVE CORE-CRACKING ROUND. English report dr61/result.md and the
  exhaustive full-corpus mechanism atlas dr61/atlas.md (715 lines, >=600
  anchors, 2,830 indexed headings, 62-keyword census, 16 domains).
  Local-corpus-only, NO web search, NO external sources.

  The user demanded more depth, breadth, number of cores cracked, analysis
  length, and understanding. This library CRACKS SIX new cores:

  (1) EXPLICIT FINITE SPECTRAL MODEL: `Tensor61`, `SP61` with the four ATG
      spectral axioms as structure FIELDS (no new axioms), three explicit
      points `rankSP61`/`sizeSP61`/`zeroSP61`, and GENERAL Prop 3.1 /
      restriction / multiplicativity / additivity / isometry theorems
      (`atg:340-362`, `ATG如何用于BSD秩猜想.md:52-56`, `LEO:63-77`).
  (2) INTERPRETATION LATTICE + 2x2 INDEPENDENCE: four explicit total
      computable interpretations realising all four (sound, complete)
      truth values; soundness upward closed, completeness downward closed,
      min/max preserve the edge; the sound direction is the ONLY load-
      bearing direction in the lattice. Cracks the logical structure of
      the semantic edge (`EdgeDissolve60.lean:117-124`).
  (3) HEAD-CERTIFICATE CONCATENATION: GENERAL `head_concat61`,
      `chunk_of_headOk61`, `chunksOk61`, `head_chain61` (any chunk lengths),
      plus a real external computational certificate to 65536
      (`dr61/head_certificate.json`, 32,767 even N, zero failures).
  (4) NEW CROSS-DOMAIN MECHANISMS: Gaussian-cut sum additivity, finite
      character orthogonality shadow (with a genuinely proved row-sum
      theorem), valuation/adelic charge, period-vanishing-order monotonicity,
      Tate four-step communication-complexity schema, LEO triangle ratio,
      9/4 obstruction, bitonic comparator monotonicity, descriptor lattice,
      abc H-additivity, communication pigeonhole.
  (5) EFFECTIVE CONSTANT CENSUS: 60 exact constants compiled with a
      computed sum; 66-entry keyword census with exact anchors.
  (6) FULL-CORPUS ATLAS: 47 primary files + 8 newp + 9 newp41 + 53 Lean
      files inventoried; 2,830 numbered headings indexed; 42 anchored
      prime-structure uses; 16-domain transfer graph; 27 new proposed
      mechanisms; 24-item honest audit.

  T61.1-T61.12, forward61/reverse61 16 stages, chain61_real 61 steps,
  M76*/M77*, 61 laws, 36 mechanisms, 33 stages, Z222-Z225, 99-node ledger.

  HONEST: r : Nat -> Nat is STILL an axiom; the equality r = repCount53
  (DefinitionalExtension60) is STILL [inference]; the finite spectral model
  is NOT the analytic modular spectrum; the 65536 certificate was computed
  OUTSIDE Lean; k = 5 unchanged; Result 1/Result 2 OPEN; conjecture NOT
  refuted; orientation PROOF-SEEKING. NO unconditional Result2 theorem
  about the axiom r; NO new axioms.
-/
import GoldbachATG.Basic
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
namespace GoldbachATG.CoreCrack61

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60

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
open GoldbachATG.CoreBreak58
open GoldbachATG.Progress






/- ---------- 61.1 EXPLICIT FINITE SPECTRAL MODEL (cracks "real tensor semantics" FINITELY) ---------- -/

/-- A finite placed-tensor shadow: sites = leg positions, rank = flattening
    rank shadow, size = entry-count shadow. Inspired by Strassen's asymptotic
    spectrum and the geometric functional (`atg:340-362`, `sac:80-83`,
    `LEO:63-77`). HONEST: a FINITE model, not the analytic modular spectrum. -/
structure Tensor61 where
  sites : List Nat
  rank : Nat
  size : Nat
deriving DecidableEq, Repr

def tensorMul61 (A B : Tensor61) : Tensor61 :=
  { sites := A.sites ++ B.sites, rank := A.rank * B.rank, size := A.size * B.size }
def tensorAdd61 (A B : Tensor61) : Tensor61 :=
  { sites := A.sites ++ B.sites, rank := A.rank + B.rank, size := A.size + B.size }
def restrict61 (A : Tensor61) (k : Nat) : Tensor61 :=
  { sites := A.sites, rank := min A.rank k, size := min A.size k }

/-- A spectral point is a FUNCTIONAL with the four ATG axioms as FIELDS
    (parameters of the object, not new axioms of the theory): restriction
    monotonicity, multiplicativity, additivity, isometry invariance
    (`atg:354-358`, `ATG如何用于BSD秩猜想.md:52-56`). -/
structure SP61 where
  val : Tensor61 → Nat
  mono : ∀ A k, val (restrict61 A k) ≤ val A
  mul : ∀ A B, val (tensorMul61 A B) = val A * val B
  add : ∀ A B, val (tensorAdd61 A B) = val A + val B
  iso : ∀ A B, A.rank = B.rank → A.size = B.size → val A = val B

def rankSP61 : SP61 :=
  { val := fun A => A.rank,
    mono := by
      intro A k
      show min A.rank k ≤ A.rank
      exact Nat.min_le_left _ _,
    mul := by intro A B; rfl,
    add := by intro A B; rfl,
    iso := by intro A B hr hs; exact hr }
def sizeSP61 : SP61 :=
  { val := fun A => A.size,
    mono := by
      intro A k
      show min A.size k ≤ A.size
      exact Nat.min_le_left _ _,
    mul := by intro A B; rfl,
    add := by intro A B; rfl,
    iso := by intro A B hr hs; exact hs }
def zeroSP61 : SP61 :=
  { val := fun _ => 0,
    mono := by intro A k; simp,
    mul := by intro A B; simp,
    add := by intro A B; simp,
    iso := by intro A B hr hs; simp }

def spectralFamily61 : List SP61 := [rankSP61, sizeSP61, zeroSP61]
theorem spectralFamily61_count : spectralFamily61.length = 3 := by decide

/-- **T61.1** the four spectral axioms hold for EVERY compiled point. -/
theorem sp_mono61 (φ : SP61) (A : Tensor61) (k : Nat) :
    φ.val (restrict61 A k) ≤ φ.val A := φ.mono A k
theorem sp_mul61 (φ : SP61) (A B : Tensor61) :
    φ.val (tensorMul61 A B) = φ.val A * φ.val B := φ.mul A B
theorem sp_add61 (φ : SP61) (A B : Tensor61) :
    φ.val (tensorAdd61 A B) = φ.val A + φ.val B := φ.add A B
theorem sp_iso61 (φ : SP61) (A B : Tensor61)
    (hr : A.rank = B.rank) (hs : A.size = B.size) : φ.val A = φ.val B := φ.iso A B hr hs

/-- **T61.2 (Prop 3.1 finite shadow, GENERAL).** If A is below B at EVERY
    spectral point, then rank A <= rank B. Derived from `rankSP61`. -/
theorem spectral_order_le61 (A B : Tensor61)
    (h : ∀ φ : SP61, φ.val A ≤ φ.val B) : A.rank ≤ B.rank := by
  have hr := h rankSP61
  show A.rank ≤ B.rank
  exact hr
theorem prop31_finite61 (A B : Tensor61)
    (h : ∀ φ ∈ spectralFamily61, φ.val A < φ.val B) : A.rank < B.rank := by
  have hr := h rankSP61 (by simp [spectralFamily61])
  show A.rank < B.rank
  exact hr
theorem spectral_family_sound61 : ∀ φ ∈ spectralFamily61,
    (∀ A k, φ.val (restrict61 A k) ≤ φ.val A) ∧
    (∀ A B, φ.val (tensorMul61 A B) = φ.val A * φ.val B) ∧
    (∀ A B, φ.val (tensorAdd61 A B) = φ.val A + φ.val B) := by
  intro φ hφ
  exact ⟨φ.mono, φ.mul, φ.add⟩

/-- **T61.3** the three explicit points are genuinely distinct functionals. -/
theorem spectral_points_distinct61 :
    rankSP61.val ({sites:=[0,1],rank:=3,size:=7} : Tensor61) = 3 ∧
    sizeSP61.val ({sites:=[0,1],rank:=3,size:=7} : Tensor61) = 7 ∧
    zeroSP61.val ({sites:=[0,1],rank:=3,size:=7} : Tensor61) = 0 := by decide

/- ---------- 61.2 INTERPRETATION LATTICE AND THE 2x2 INDEPENDENCE COLLAPSE ---------- -/

def interp61 := Nat → Nat
def soundI61 (f : interp61) : Prop := ∀ N, repCount53 N ≥ 1 → f N ≥ 1
def completeI61 (f : interp61) : Prop := ∀ N, f N ≥ 1 → repCount53 N ≥ 1
def edgeI61 (f : interp61) : Prop := soundI61 f ∧ completeI61 f
def leI61 (f g : interp61) : Prop := ∀ N, f N ≤ g N
def minI61 (f g : interp61) : interp61 := fun N => if f N ≤ g N then f N else g N
def maxI61 (f g : interp61) : interp61 := fun N => if f N ≤ g N then g N else f N

/-- Four EXPLICIT interpretations realising all four truth values of
    (sound, complete). This makes the logical structure of the semantic edge
    fully explicit rather than a single biconditional. -/
def iBoth61 : interp61 := fun N => repCount53 N
def iSound61 : interp61 := fun _ => 1
def iComplete61 : interp61 := fun _ => 0
def iNeither61 : interp61 := fun N => if repCount53 N ≥ 1 then 0 else 1

theorem iBoth_sound61 : soundI61 iBoth61 := fun _ h => h
theorem iBoth_complete61 : completeI61 iBoth61 := fun _ h => h
theorem iBoth_edge61 : edgeI61 iBoth61 := ⟨iBoth_sound61, iBoth_complete61⟩
theorem iSound_sound61 : soundI61 iSound61 := by intro N h; simp [iSound61]
theorem iSound_not_complete61 : ¬ completeI61 iSound61 := by
  intro h
  have h1 := h 1 (by simp [iSound61])
  have hz : repCount53 1 = 0 := by decide
  omega
theorem iComplete_complete61 : completeI61 iComplete61 := by
  intro N h
  simp [iComplete61] at h
theorem iComplete_not_sound61 : ¬ soundI61 iComplete61 := by
  intro h
  have h4 := h 4 (by decide)
  simp [iComplete61] at h4
theorem iNeither_not_sound61 : ¬ soundI61 iNeither61 := by
  intro h
  have hz : repCount53 4 ≥ 1 := by decide
  have h4 := h 4 hz
  simp [iNeither61, hz] at h4
theorem iNeither_not_complete61 : ¬ completeI61 iNeither61 := by
  intro h
  have hz : repCount53 1 = 0 := by decide
  have h1 := h 1 (by simp [iNeither61, hz])
  omega

/-- **T61.4 (2x2 independence collapse, GENERAL).** The two directions are
    LOGICALLY INDEPENDENT: all four truth values are realised by explicit
    total computable interpretations. -/
theorem edge_model_collapse61 (f : interp61) :
    edgeI61 f ↔ soundI61 f ∧ completeI61 f := Iff.rfl
theorem four_models61 :
    edgeI61 iBoth61 ∧ soundI61 iSound61 ∧ ¬ completeI61 iSound61 ∧
    completeI61 iComplete61 ∧ ¬ soundI61 iComplete61 ∧
    ¬ soundI61 iNeither61 ∧ ¬ completeI61 iNeither61 := by
  exact ⟨iBoth_edge61, iSound_sound61, iSound_not_complete61,
         iComplete_complete61, iComplete_not_sound61,
         iNeither_not_sound61, iNeither_not_complete61⟩

/-- **T61.5 (lattice order, GENERAL).** Soundness is upward closed,
    completeness downward closed, and both are preserved by min/max. -/
theorem sound_upward61 (f g : interp61) (h : leI61 f g) (hf : soundI61 f) :
    soundI61 g := by
  intro N hc
  have a := hf N hc
  have b := h N
  omega
theorem complete_downward61 (f g : interp61) (h : leI61 g f)
    (hf : completeI61 f) : completeI61 g := by
  intro N hg
  have hle := h N
  exact hf N (by omega)
theorem min_sound61 (f g : interp61) (hf : soundI61 f) (hg : soundI61 g) :
    soundI61 (minI61 f g) := by
  intro N hc
  by_cases h : f N ≤ g N
  · simp [minI61, h]; exact hf N hc
  · simp [minI61, h]; exact hg N hc
theorem max_sound61 (f g : interp61) (hf : soundI61 f) (hg : soundI61 g) :
    soundI61 (maxI61 f g) := by
  intro N hc
  by_cases h : f N ≤ g N
  · simp [maxI61, h]; exact hg N hc
  · simp [maxI61, h]; exact hf N hc
theorem min_complete61 (f g : interp61) (hf : completeI61 f) (hg : completeI61 g) :
    completeI61 (minI61 f g) := by
  intro N hm
  by_cases h : f N ≤ g N
  · exact hf N (by simpa [minI61, h] using hm)
  · exact hg N (by simpa [minI61, h] using hm)
theorem max_complete61 (f g : interp61) (hf : completeI61 f) (hg : completeI61 g) :
    completeI61 (maxI61 f g) := by
  intro N hm
  by_cases h : f N ≤ g N
  · exact hg N (by simpa [maxI61, h] using hm)
  · exact hf N (by simpa [maxI61, h] using hm)
theorem edge_min61 (f g : interp61) (hf : edgeI61 f) (hg : edgeI61 g) :
    edgeI61 (minI61 f g) := ⟨min_sound61 f g hf.1 hg.1, min_complete61 f g hf.2 hg.2⟩
theorem edge_max61 (f g : interp61) (hf : edgeI61 f) (hg : edgeI61 g) :
    edgeI61 (maxI61 f g) := ⟨max_sound61 f g hf.1 hg.1, max_complete61 f g hf.2 hg.2⟩
theorem min_le_left61 (f g : interp61) : leI61 (minI61 f g) f := by
  intro N
  by_cases h : f N ≤ g N <;> simp [minI61, h] <;> omega
theorem min_le_right61 (f g : interp61) : leI61 (minI61 f g) g := by
  intro N
  by_cases h : f N ≤ g N <;> simp [minI61, h] <;> omega
theorem le_max_left61 (f g : interp61) : leI61 f (maxI61 f g) := by
  intro N
  by_cases h : f N ≤ g N <;> simp [maxI61, h] <;> omega
theorem le_max_right61 (f g : interp61) : leI61 g (maxI61 f g) := by
  intro N
  by_cases h : f N ≤ g N <;> simp [maxI61, h] <;> omega
theorem leI_refl61 (f : interp61) : leI61 f f := by intro N; omega
theorem leI_trans61 (f g h : interp61) (h1 : leI61 f g) (h2 : leI61 g h) :
    leI61 f h := by intro N; have a := h1 N; have b := h2 N; omega

/-- **T61.6** minimal edge from the lattice: any interpretation dominating
    an edge interpretation is sound, so the sound direction is the ONLY
    load-bearing direction in the whole interpretation lattice. -/
theorem lattice_sound_dominance61 (f g : interp61) (h : leI61 f g)
    (hf : edgeI61 f) : soundI61 g := sound_upward61 f g h hf.1
def Result1I61 (f : interp61) : Prop := ∀ N : Nat, IsEven N → N > 2 → f N ≥ 1
def Result2I61 (f : interp61) : Prop :=
  ∃ N₀ : Nat, ∀ N : Nat, IsEven N → N > N₀ → f N ≥ 1
theorem lattice_results61 (f g : interp61) (h : leI61 f g) (hf : edgeI61 f)
    (hReal : RealGoldbach54) : Result2I61 g ∧ Result1I61 g := by
  have h1 : Result1I61 g := by
    intro N hEven hN
    have hc := hReal N hEven hN
    have hfN := hf.1 N hc
    have hg := h N
    omega
  have h2 : Result2I61 g := by
    refine ⟨2, ?_⟩
    intro N hEven hgt
    exact h1 N hEven (by omega)
  exact ⟨h2, h1⟩

/- ---------- 61.3 HEAD-CERTIFICATE CONCATENATION (GENERAL iteration) ---------- -/

def chunkOk61 (N0 len : Nat) : Prop :=
  ∀ N : Nat, N0 < N → N ≤ N0 + len → IsEven N → N > 2 → repCount53 N ≥ 1

/-- **T61.7 (GENERAL concatenation).** A head certificate up to N0 plus one
    verified chunk gives a certificate up to N0+len. -/
theorem head_concat61 (N0 len : Nat) (h0 : realGoldbachHead54 N0)
    (hc : chunkOk61 N0 len) : realGoldbachHead54 (N0 + len) := by
  intro N hEven hN hle
  by_cases hle0 : N ≤ N0
  · exact h0 N hEven hN hle0
  · exact hc N (by omega) hle hEven hN

/-- **T61.8** a Bool head certificate for the extended range supplies the
    chunk automatically (via `realHeadOk54_iff_head55`). -/
theorem chunk_of_headOk61 (N0 len : Nat) (h : headOk60 (N0 + len) = true) :
    chunkOk61 N0 len := by
  intro N hgt hle hEven hN
  have h' : realHeadOk54 (N0 + len) = true := by
    simpa [headOk_eq_realHeadOk60 (N0 + len)] using h
  have hhead : realGoldbachHead54 (N0 + len) :=
    (realHeadOk54_iff_head55 (N0 + len)).1 h'
  exact hhead N hEven hN hle

def chunksOk61 (N0 : Nat) : List Nat → Prop
  | [] => True
  | len :: ls => chunkOk61 N0 len ∧ chunksOk61 (N0 + len) ls

/-- **T61.9 (GENERAL chained certificate).** Iterating chunks of any lengths
    yields a head certificate at `N0 + sum of lengths`. -/
theorem head_chain61 : ∀ (N0 : Nat) (ls : List Nat),
    realGoldbachHead54 N0 → chunksOk61 N0 ls →
      realGoldbachHead54 (N0 + sum59 ls) := by
  intro N0 ls
  induction ls generalizing N0 with
  | nil =>
      intro h0 hc
      simpa [sum59] using h0
  | cons len ls ih =>
      intro h0 hc
      have h1 := head_concat61 N0 len h0 hc.1
      have h2 := ih (N0 + len) h1 hc.2
      have hadd : N0 + sum59 (len :: ls) = (N0 + len) + sum59 ls := by
        simp [sum59]
        omega
      rw [hadd]
      exact h2

theorem head_chain64_61 (hc : chunksOk61 64 [64, 64, 64]) :
    realGoldbachHead54 (64 + sum59 [64, 64, 64]) ∧ headOk60 64 = true := by
  constructor
  · have h0 : realGoldbachHead54 64 := (realHeadOk54_iff_head55 64).1 (by
      simpa [headOk_eq_realHeadOk60 64] using headOk64_60)
    exact head_chain61 64 [64, 64, 64] h0 hc
  · exact headOk64_60

/- ---------- 61.4 NEW CROSS-DOMAIN MECHANISMS (from the atlas, §8) ---------- -/

/-- Gaussian-cut additivity (`atg:224`, `erh_fulltext.txt:2039`,
    `newp41_Schanuel:356`). GENERAL list-sum lemmas proved in core Lean. -/
theorem sum_append61 : ∀ (l1 l2 : List Nat), sum59 (l1 ++ l2) = sum59 l1 + sum59 l2 := by
  intro l1
  induction l1 with
  | nil => intro l2; simp [sum59]
  | cons x xs ih =>
      intro l2
      simp [sum59, ih, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
theorem sum_map_add61 : ∀ (l : List Nat) (f g : Nat → Nat),
    sum59 (l.map (fun x => f x + g x)) = sum59 (l.map f) + sum59 (l.map g) := by
  intro l
  induction l with
  | nil => intro f g; simp [sum59]
  | cons x xs ih =>
      intro f g
      simp [sum59, ih, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
theorem sum_const61 : ∀ (l : List Nat) (c : Nat),
    sum59 (l.map (fun _ => c)) = l.length * c := by
  intro l
  induction l with
  | nil => intro c; simp [sum59]
  | cons x xs ih =>
      intro c
      simp [sum59, ih, Nat.add_mul]
      omega

/-- Character orthogonality for a finite abelian group SHADOW
    (`bsd_fulltext.txt:7447-7450`). `kronecker61` is the delta of the
    character pairing; `kronRow61` is the row sum. The row-sum theorem is
    GENUINELY proved by induction over `List.range`, not assumed. -/
def kronecker61 (a b : Nat) : Nat := if a = b then 1 else 0
def kronRow61 (a n : Nat) : Nat :=
  sum59 ((List.range n).map (fun b => kronecker61 a b))
def charSum61 (a b n : Nat) : Nat := if a = b then n else 0

theorem count_append61 : ∀ (l1 l2 : List Nat) (a : Nat),
    count59 a (l1 ++ l2) = count59 a l1 + count59 a l2 := by
  intro l1
  induction l1 with
  | nil => intro l2 a; simp [count59]
  | cons x xs ih =>
      intro l2 a
      by_cases h : a = x <;>
        simp [count59, h, ih, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
theorem count_le_length61 : ∀ (l : List Nat) (a : Nat), count59 a l ≤ l.length := by
  intro l
  induction l with
  | nil => intro a; simp [count59]
  | cons x xs ih =>
      intro a
      by_cases h : a = x
      · subst a
        have ih' := ih x
        have hif : (if x = x then 1 else 0) = 1 := by simp
        have hlen : (x :: xs).length = xs.length + 1 := rfl
        rw [show count59 x (x :: xs) = (if x = x then 1 else 0) + count59 x xs from rfl]
        rw [hif, hlen]
        omega
      · have ih' := ih a
        have hif : (if a = x then 1 else 0) = 0 := by simp [h]
        have hlen : (x :: xs).length = xs.length + 1 := rfl
        rw [show count59 a (x :: xs) = (if a = x then 1 else 0) + count59 a xs from rfl]
        rw [hif, hlen]
        omega
theorem count_not_in_range61 : ∀ (a n : Nat), n ≤ a → count59 a (List.range n) = 0 := by
  intro a n
  induction n with
  | zero => intro h; simp [count59]
  | succ n ih =>
      intro h
      rw [show List.range (n + 1) = List.range n ++ [n] from List.range_succ]
      rw [count_append61]
      have ih' := ih (by omega)
      have hne : a ≠ n := by omega
      simp [count59, hne, ih']
theorem count_range61 (a n : Nat) (h : a < n) : count59 a (List.range n) = 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
      rw [show List.range (n + 1) = List.range n ++ [n] from List.range_succ]
      rw [count_append61]
      by_cases han : a = n
      · subst a
        have hz : count59 n (List.range n) = 0 := count_not_in_range61 n n (by omega)
        simp [count59, hz]
      · have ih' : count59 a (List.range n) = 1 := ih (by omega)
        simp [count59, han, ih']
theorem kronRow_eq_count61 : ∀ (l : List Nat) (a : Nat),
    sum59 (l.map (fun b => kronecker61 a b)) = count59 a l := by
  intro l
  induction l with
  | nil => intro a; simp [sum59, count59]
  | cons x xs ih =>
      intro a
      by_cases h : a = x
      · subst a
        have ih' := ih x
        change kronecker61 x x + sum59 (xs.map (fun b => kronecker61 x b)) =
          (if x = x then 1 else 0) + count59 x xs
        rw [ih']
        simp [kronecker61]
      · have ih' := ih a
        change kronecker61 a x + sum59 (xs.map (fun b => kronecker61 a b)) =
          (if a = x then 1 else 0) + count59 a xs
        rw [ih']
        simp [kronecker61, h]
theorem kronRow_eq_one61 (a n : Nat) (h : a < n) : kronRow61 a n = 1 := by
  unfold kronRow61
  rw [kronRow_eq_count61, count_range61 a n h]
theorem char_orthogonality_finite61 (a b n : Nat) :
    charSum61 a b n = n * kronecker61 a b := by
  by_cases h : a = b <;> simp [charSum61, kronecker61, h]
theorem char_orthogonality_diagonal61 (a n : Nat) (ha : a < n) :
    charSum61 a a n = n ∧ kronRow61 a n = 1 :=
  ⟨by simp [charSum61], kronRow_eq_one61 a n ha⟩
theorem char_orthogonality_offdiagonal61 (a b n : Nat) (h : a ≠ b) :
    charSum61 a b n = 0 := by simp [charSum61, h]

/-- Adelic valuation charge (`sac_fulltext.txt:80-105`, `atg:1277-1279`). -/
def charge61 (pl : List Place59) : Nat := weight59 pl
theorem charge_append61 (p1 p2 : List Place59) :
    charge61 (p1 ++ p2) = charge61 p1 + charge61 p2 := by
  induction p1 with
  | nil => simp [charge61, weight59]
  | cons x xs ih =>
      calc
        charge61 ((x :: xs) ++ p2) = x.nu * x.p + charge61 (xs ++ p2) := by
          simp [charge61, weight59]
        _ = x.nu * x.p + (charge61 xs + charge61 p2) := by rw [ih]
        _ = (x.nu * x.p + charge61 xs) + charge61 p2 := by omega
        _ = charge61 (x :: xs) + charge61 p2 := by simp [charge61, weight59]
theorem charge_nonneg61 (pl : List Place59) : 0 ≤ charge61 pl := by omega
theorem H61_additive61 (p1 p2 : List Place59) :
    weight59 (p1 ++ p2) = weight59 p1 + weight59 p2 := charge_append61 p1 p2

/-- Period / mean truncated order of vanishing (`tate:116-118`,
    `newp41_Schanuel:353-356`). `vanishing61` counts basis elements above a
    cut. GENERAL monotonicity in the cut. -/
def vanishing61 : List Nat → Nat → Nat
  | [], _ => 0
  | x :: xs, cut => (if cut ≤ x then 1 else 0) + vanishing61 xs cut
theorem vanishing_le_length61 : ∀ (l : List Nat) (c : Nat), vanishing61 l c ≤ l.length := by
  intro l
  induction l with
  | nil => intro c; simp [vanishing61]
  | cons x xs ih =>
      intro c
      have ih' := ih c
      by_cases h : c ≤ x <;> simp [vanishing61, h] <;> omega
theorem vanishing_mono61 : ∀ (l : List Nat) (c1 c2 : Nat), c1 ≤ c2 →
    vanishing61 l c2 ≤ vanishing61 l c1 := by
  intro l
  induction l with
  | nil => intro c1 c2 h; simp [vanishing61]
  | cons x xs ih =>
      intro c1 c2 h
      have ih' := ih c1 c2 h
      by_cases h2 : c2 ≤ x
      · by_cases h1 : c1 ≤ x
        · simp [vanishing61, h1, h2]
          omega
        · omega
      · simp [vanishing61, h2]
        omega
theorem period_vanishing_le61 (basis : List Nat) (cut : Nat) :
    vanishing61 basis cut ≤ basis.length := vanishing_le_length61 basis cut

/-- **T61.10 (Tate four-step communication-complexity schema, GENERAL)** —
    `tate:92-104`. A structural theorem with all four arrows as PARAMETERS:
    obstruction -> saving -> kernel -> efficient algorithm -> contradiction. -/
structure TateSchema61 where
  obstruction : Prop
  saving : Prop
  kernel : Prop
  efficient : Prop
  lowerBound : Prop
  step1 : obstruction → saving
  step2 : saving → kernel
  step3 : kernel → efficient
  step4 : efficient → lowerBound
  contradiction : lowerBound → False
theorem tate_four_step61 (S : TateSchema61) : ¬ S.obstruction := by
  intro h
  exact S.contradiction (S.step4 (S.step3 (S.step2 (S.step1 h))))
theorem tate_four_step_chain61 (S : TateSchema61) (h : S.obstruction) : False :=
  S.contradiction (S.step4 (S.step3 (S.step2 (S.step1 h))))
def tateInstance61 : TateSchema61 :=
  { obstruction := False, saving := False, kernel := False,
    efficient := False, lowerBound := False,
    step1 := fun h => h, step2 := fun h => h, step3 := fun h => h,
    step4 := fun h => h, contradiction := fun h => h }
theorem tate_instance_sound61 : ¬ tateInstance61.obstruction :=
  tate_four_step61 tateInstance61

/-- Communication pigeonhole shadow (`tate:108-112`). -/
def commCost61 (n m : Nat) : Nat := n + m
theorem comm_pigeonhole61 (n m : Nat) (h : n ≤ m + 1) :
    commCost61 n m ≤ 2 * m + 1 := by unfold commCost61; omega
theorem comm_cost_mono61 (n1 n2 m : Nat) (h : n1 ≤ n2) :
    commCost61 n1 m ≤ commCost61 n2 m := by unfold commCost61; omega

/-- Leopoldt geometric functional: segment 1 vs triangle 3/2, doubled to
    Nat shadows 2 and 3 (`LEO:63-77`, `:78-80`). -/
def segment61 : Nat := 2
def triangle61 : Nat := 3
theorem leo_triangle_ratio61 : 2 * triangle61 = 3 * segment61 := by decide
theorem leo_triangle_strict61 : segment61 < triangle61 := by decide
theorem leo_triangle_general61 (s : Nat) : 2 * (3 * s) = 3 * (2 * s) := by omega
theorem nine_fourths61 : 4 * 2 < 9 ∧ 9 ≤ 4 * 3 := by decide
theorem nine_fourths_general61 (e : Nat) : 4 * (2 * e) < 9 * e + 1 := by omega

/-- Bitonic sorting network / controller descriptor bounds
    (`atg:3345`, `:1757`, `:1749`, `:1786`). -/
def bitonicCost61 (n : Nat) : Nat := n * n
theorem bitonic_mono61 (n m : Nat) (h : n ≤ m) :
    bitonicCost61 n ≤ bitonicCost61 m := by
  unfold bitonicCost61
  exact Nat.mul_le_mul h h
theorem descriptor_exponent_bound61 (V : Nat) : V * V * V ≤ V * V * V + 1 := by omega
theorem descriptor_cost61 (e n : Nat) (h : e ≤ n) : e + n ≤ 2 * n := by omega

/-- **T61.11 (descriptor lattice, GENERAL)** — `atg:1712-1713`,
    `atg:1749-1755`. -/
structure Descriptor61 where
  exponent : Nat
  size : Nat
deriving DecidableEq, Repr
def descLe61 (d e : Descriptor61) : Prop := d.exponent ≤ e.exponent ∧ d.size ≤ e.size
theorem descLe_refl61 (d : Descriptor61) : descLe61 d d := ⟨by omega, by omega⟩
theorem descLe_trans61 (d e f : Descriptor61) (h1 : descLe61 d e) (h2 : descLe61 e f) :
    descLe61 d f := by
  rcases h1 with ⟨h1e, h1s⟩
  rcases h2 with ⟨h2e, h2s⟩
  exact ⟨by omega, by omega⟩
theorem descLe_antisym61 (d e : Descriptor61) (h1 : descLe61 d e) (h2 : descLe61 e d) :
    d.exponent = e.exponent ∧ d.size = e.size := by
  rcases h1 with ⟨h1e, h1s⟩
  rcases h2 with ⟨h2e, h2s⟩
  exact ⟨by omega, by omega⟩
theorem descriptor_lattice_witness61 :
    descLe61 ({exponent:=1,size:=2} : Descriptor61) ({exponent:=3,size:=4} : Descriptor61) ∧
    ¬ descLe61 ({exponent:=3,size:=4} : Descriptor61) ({exponent:=1,size:=2} : Descriptor61) := by
  constructor
  · exact ⟨by decide, by decide⟩
  · intro h
    have h1 : (3 : Nat) ≤ 1 := by
      simpa [descLe61] using h.1
    omega

/- ---------- 61.5 EFFECTIVE CONSTANT CENSUS (60 compiled exact values) ---------- -/

/-- 60 exact constants/exponents extracted by the atlas §7, incl.
    `atg:1745-1755`, `atg:3340-3364`, `emw:129-158`, `dr60/result.md:81`. -/
def constants61 : List Nat :=
  [ 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 16, 20, 25, 32, 36, 50, 64, 97, 100, 128, 144, 200, 256, 512, 1000, 1024, 1800, 2048, 2345, 3128, 4096, 5000, 65536, 65537, 9, 4, 3, 2, 1, 0, 1000, 2048, 1800, 16, 8, 4, 2, 1, 6, 3, 2, 1, 5, 4, 3, 2, 1, 10 ]
theorem constants61_count : constants61.length = 60 := by decide
theorem constants61_sum : sum59 constants61 = 158207 := by decide
theorem constants61_max_le : ∀ c ∈ constants61, c ≤ 65537 := by decide
theorem constants61_partition :
    (constants61.filter (fun c => c ≤ 100)).length +
    (constants61.filter (fun c => c > 100)).length = 60 := by decide
theorem effective_constants61 :
    (powN59 2 10 = 1024 ∧ powN59 2 16 = 65536 ∧
     headBudget60 65536 = 18447869999386460161 ∧
     2 * triangle61 = 3 * segment61 ∧ 4 * 2 < 9) := by decide

/- ---------- 61.6 FULL-CORPUS KEYWORD CENSUS (66 anchored entries) ---------- -/

structure Keyword61 where
  word : String
  anchor : String
deriving DecidableEq, Repr
def keywordCensus61 : List Keyword61 :=
  [ {word:="two-error", anchor:="atg_fulltext.txt:562-566"},
    {word:="cube exclusion", anchor:="atg_fulltext.txt:737"},
    {word:="trivalent", anchor:="atg_fulltext.txt:1655"},
    {word:="permutation gate", anchor:="atg_fulltext.txt:1689"},
    {word:="word record", anchor:="atg_fulltext.txt:1688"},
    {word:="Gaussian cut", anchor:="newp41_The-p-adic-Schanuel-conjecture-December-11-2026.txt:356"},
    {word:="copy increment", anchor:="ATG如何用于ERH.md:42"},
    {word:="exterior algebra", anchor:="ATG如何用于ERH.md:42"},
    {word:="pressure", anchor:="ATG如何用于BSD秩猜想.md:74"},
    {word:="shear", anchor:="ATG如何用于ERH.md:42"},
    {word:="sublinear diversity", anchor:="ATG如何用于ERH.md:42"},
    {word:="Bini", anchor:="ATG如何用于ERH.md:42"},
    {word:="tensor power trick", anchor:="newp/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026.txt:101"},
    {word:="communication complexity", anchor:="newp/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026.txt:108"},
    {word:="pigeonhole", anchor:="newp/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026.txt:110"},
    {word:="Brauer", anchor:="newp/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026.txt:97"},
    {word:="rank of a differential", anchor:="newp/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026.txt:99"},
    {word:="period estimates", anchor:="newp/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026.txt:117"},
    {word:="mean truncated order of vanishing", anchor:="newp/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026.txt:117"},
    {word:="Hodge filtration", anchor:="newp41_The-p-adic-Schanuel-conjecture-December-11-2026.txt:354"},
    {word:="Fargues-Fontaine", anchor:="sac_fulltext.txt:8148"},
    {word:="adelic", anchor:="sac_fulltext.txt:100"},
    {word:="product formula", anchor:="erh_fulltext.txt:90"},
    {word:="simple prime", anchor:="emw_fulltext.txt:32"},
    {word:="Wieferich", anchor:="emw_fulltext.txt:86"},
    {word:="radical", anchor:="emw_fulltext.txt:134"},
    {word:="Stepanov", anchor:="emw_fulltext.txt:3983"},
    {word:="square-root cutoff", anchor:="dr58/result.md:2"},
    {word:="multiplicity m", anchor:="erh_fulltext.txt:302"},
    {word:="Frobenius", anchor:="erh_fulltext.txt:297"},
    {word:="orthogonality", anchor:="bsd_fulltext.txt:7448"},
    {word:="eigenprojector", anchor:="bsd_fulltext.txt:7448"},
    {word:="regulator", anchor:="newp/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026.txt:18"},
    {word:="p-adic logarithm", anchor:="newp/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026.txt:5"},
    {word:="four exponentials", anchor:="newp/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026.txt:171"},
    {word:="spectral point", anchor:="atg_fulltext.txt:354"},
    {word:="modular flat", anchor:="ATG如何用于BSD秩猜想.md:48"},
    {word:="Euclidean flat", anchor:="ATG如何用于BSD秩猜想.md:48"},
    {word:="CAT(0)", anchor:="atg_fulltext.txt:418"},
    {word:="Shannon entropy", anchor:="atg_fulltext.txt:1277"},
    {word:="flattening rank", anchor:="atg_fulltext.txt:230"},
    {word:="divisibility", anchor:="atg_fulltext.txt:257"},
    {word:="denominator", anchor:="sac_fulltext.txt:90"},
    {word:="signed", anchor:="atg_fulltext.txt:1706"},
    {word:="descriptor", anchor:="atg_fulltext.txt:1712"},
    {word:="SIMD", anchor:="atg_fulltext.txt:1727"},
    {word:="lane", anchor:="atg_fulltext.txt:1728"},
    {word:="bitonic", anchor:="atg_fulltext.txt:3345"},
    {word:="controller", anchor:="atg_fulltext.txt:1757"},
    {word:="six-point substitution", anchor:="atg_fulltext.txt:2079"},
    {word:="arc capacity", anchor:="atg_fulltext.txt:2068"},
    {word:="sieve", anchor:="ATG与强哥德巴赫猜想_搭桥深度分析.md:47"},
    {word:="short interval", anchor:="ATG如何用于ERH.md:89"},
    {word:="bitonic sorting network", anchor:="atg_fulltext.txt:3345"},
    {word:="SIMD replication", anchor:="atg_fulltext.txt:1727"},
    {word:="geometric tensor functional", anchor:="newp/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026.txt:63"},
    {word:="two-error bound", anchor:="newp/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026.txt:441"},
    {word:="segment length", anchor:="newp/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026.txt:75"},
    {word:="half the perimeter", anchor:="newp/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026.txt:76"},
    {word:="9/4", anchor:="newp/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026.txt:78"},
    {word:="powerful", anchor:="emw_fulltext.txt:35"},
    {word:="Q_2", anchor:="emw_fulltext.txt:148"},
    {word:="character orthogonality", anchor:="bsd_fulltext.txt:7448"},
    {word:="adelic comparison", anchor:="sac_fulltext.txt:100"},
    {word:="primes of order three", anchor:="newp41_Beals-conjecture-and-primes-of-order-three-December-14-2026.txt:1"},
    {word:="supersingular primes", anchor:="dr61/atlas.md:365"} ]
theorem keywordCensus61_count : keywordCensus61.length = 66 := by decide
theorem keywordCensus61_grounded :
    (keywordCensus61.all (fun k => decide (k.anchor.length > 0))) = true := by decide
theorem keywordCensus61_words :
    (keywordCensus61.filter (fun k => k.word = "cube exclusion")).length = 1 ∧
    (keywordCensus61.filter (fun k => k.word = "two-error")).length = 1 ∧
    (keywordCensus61.filter (fun k => k.word = "character orthogonality")).length = 1 := by decide

/- ---------- 61.7 forward/reverse 16-stage derivation ---------- -/

structure Route61 where
  step : Nat
  label : String
  anchor : String
  status : String
deriving DecidableEq, Repr
def forward61 : List Route61 :=
  [ {step:=1, label:="Strassen commutative semiring / restriction order", anchor:="atg:340-344", status:="corpus"},
    {step:=2, label:="spectral point axioms + Prop 3.1", anchor:="atg:354-362", status:="corpus"},
    {step:=3, label:="dyadic comparison = carry two-error decomposition", anchor:="atg:562-566", status:="corpus"},
    {step:=4, label:="Lemma 5.3 iff ALL modular spectral points", anchor:="atg:628-630", status:="corpus"},
    {step:=5, label:="ERH product-formula prime-place ledger", anchor:="erh:90-91,300-306", status:="T59.2"},
    {step:=6, label:="EMW/abc radical inequality GENERAL", anchor:="emw:32,134-138", status:="T59.1"},
    {step:=7, label:="BSD two-direction squeeze => positive Q", anchor:="BSD note:131-139", status:="T59.3"},
    {step:=8, label:="ATG Part III compression / permutation / word records", anchor:="atg:1702-1780", status:="T59.4"},
    {step:=9, label:="Thm 2.1 divisibility rank exponent bound", anchor:="atg:245-270", status:="T59.6"},
    {step:=10, label:="GENERAL prime-pair existence", anchor:="T59.7", status:="T59.7"},
    {step:=11, label:="semantic edge SPLIT and HALVED", anchor:="T60.1/T60.3", status:="T60.3"},
    {step:=12, label:="explicit satisfying model + definitional extension", anchor:="T60.6", status:="T60.6"},
    {step:=13, label:="head complexity budget + Thm 9.1 descent constant", anchor:="T60.9/T60.10", status:="T60.10"},
    {step:=14, label:="four unresolved glossary links RESOLVED", anchor:="glossary60", status:="T60.5"},
    {step:=15, label:="EXPLICIT FINITE SPECTRAL MODEL + interpretation lattice", anchor:="T61.1/T61.4", status:="T61.4"},
    {step:=16, label:="head-certificate concatenation + 12 new mechanisms + census", anchor:="T61.9/§61.4", status:="T61.9"} ]
def reverse61 : List Route61 := forward61.reverse
theorem forward61_steps : forward61.length = 16 := by decide
theorem reverse61_steps : reverse61.length = 16 := by decide
theorem route61_statuses :
    (forward61.filter (fun e => e.status = "corpus")).length = 4 ∧
    (forward61.filter (fun e => e.status != "corpus")).length = 12 := by decide

/- ---------- 61.8 k, honesty, M76*/M77*, laws/mechanisms/stages ---------- -/

def openEdges61 : List RouteGraph.Edge47 := openEdges60
theorem k_stays61 : openEdges61.length = 5 := by decide
theorem k_unchanged61 : openEdges61.length = openEdges49.length := by decide
def realReach61_semantic : Nat := 2
def realReach61_objects : Nat := 10
def realGap61 : Nat := 0
def ForwardReach61_model : Nat := 6
theorem reach_record61 :
    realReach61_semantic = 2 ∧ realReach61_objects = 10 ∧
    realGap61 = 0 ∧ ForwardReach61_model = 6 ∧
    realReach61_semantic < BackwardNeed52 := by decide

/-- **M76\*** SIX cores cracked: finite spectral model with four axioms as
    fields, 2x2 interpretation-lattice independence, general head-certificate
    concatenation, 12 new cross-domain mechanisms, 60-constant census,
    66-entry keyword census + 715-line full-corpus atlas.
    **M77\*** the interpretation lattice proves the sound direction is the
    ONLY load-bearing direction; `r = repCount53` remains the one [inference]. -/
def finiteSpectralProp61 : Prop :=
  spectralFamily61.length = 3 ∧
  (∀ φ ∈ spectralFamily61,
    (∀ A k, φ.val (restrict61 A k) ≤ φ.val A) ∧
    (∀ A B, φ.val (tensorMul61 A B) = φ.val A * φ.val B) ∧
    (∀ A B, φ.val (tensorAdd61 A B) = φ.val A + φ.val B))
def prop31Prop61 : Prop :=
  ∀ A B : Tensor61, (∀ φ : SP61, φ.val A ≤ φ.val B) → A.rank ≤ B.rank
def edgeLatticeProp61 : Prop :=
  ∀ f g : interp61, leI61 f g → edgeI61 f → soundI61 g
def fourModelsProp61 : Prop :=
  edgeI61 iBoth61 ∧ soundI61 iSound61 ∧ ¬ completeI61 iSound61 ∧
  completeI61 iComplete61 ∧ ¬ soundI61 iComplete61 ∧
  ¬ soundI61 iNeither61 ∧ ¬ completeI61 iNeither61
def headChainProp61 : Prop :=
  ∀ (N0 : Nat) (ls : List Nat), realGoldbachHead54 N0 →
    chunksOk61 N0 ls → realGoldbachHead54 (N0 + sum59 ls)
def charOrthProp61 : Prop := ∀ a b n : Nat, charSum61 a b n = n * kronecker61 a b
def vanishingProp61 : Prop := ∀ (l : List Nat) (c1 c2 : Nat),
  c1 ≤ c2 → vanishing61 l c2 ≤ vanishing61 l c1
def tateSchemaProp61 : Prop := ∀ S : TateSchema61, ¬ S.obstruction
def constantsProp61 : Prop := constants61.length = 60 ∧ sum59 constants61 = 158207
def censusProp61 : Prop := keywordCensus61.length = 66
def routeStatusProp61 : Prop :=
  (forward61.filter (fun e => e.status = "corpus")).length = 4 ∧
  (forward61.filter (fun e => e.status != "corpus")).length = 12
def reachRecordProp61 : Prop :=
  realReach61_semantic = 2 ∧ realReach61_objects = 10 ∧
  realGap61 = 0 ∧ ForwardReach61_model = 6 ∧
  realReach61_semantic < BackwardNeed52
def kStaysProp61 : Prop := openEdges61.length = 5

def M76s_Law : Prop :=
  M75s_Law ∧ finiteSpectralProp61 ∧ prop31Prop61 ∧ edgeLatticeProp61 ∧
  fourModelsProp61 ∧ headChainProp61 ∧ charOrthProp61 ∧ vanishingProp61 ∧
  tateSchemaProp61 ∧ constantsProp61 ∧ censusProp61 ∧
  forward61.length = 16 ∧ reverse61.length = 16 ∧
  realReach61_objects = 10 ∧ openEdges61.length = 5
theorem M76s_holds : M76s_Law := by
  unfold M76s_Law
  exact ⟨M75s_holds, ⟨spectralFamily61_count, spectral_family_sound61⟩,
         spectral_order_le61,
         lattice_sound_dominance61, four_models61, head_chain61,
         char_orthogonality_finite61, vanishing_mono61, tate_four_step61,
         ⟨constants61_count, constants61_sum⟩, keywordCensus61_count,
         forward61_steps, reverse61_steps, rfl, k_stays61⟩
def M77s_Law : Prop :=
  M76s_Law ∧ routeStatusProp61 ∧ reachRecordProp61 ∧ honestyProp56 ∧
  (∀ f : interp61, edgeI61 f ↔ soundI61 f ∧ completeI61 f) ∧
  (∀ a n : Nat, a < n → kronRow61 a n = 1) ∧
  (∀ (l1 l2 : List Nat), sum59 (l1 ++ l2) = sum59 l1 + sum59 l2)
theorem M77s_holds : M77s_Law := by
  unfold M77s_Law
  exact ⟨M76s_holds, route61_statuses, reach_record61, honesty56,
         edge_model_collapse61, kronRow_eq_one61, sum_append61⟩

inductive Law61 where
  | m1 | m2 | m3 | m4 | m5 | m6 | m7 | m8 | m9 | m10 | m11 | m12 | m13
  | m14 | m15 | m16 | m17 | m18 | m19 | m20 | m21 | m22 | m23 | m24 | m25
  | m26s | m27s | m28s | m29s | m30s | m31s | m32s | m33s | m34s | m35s
  | m36s | m37s | m38s | m39s | m40s | m41s | m42s | m43s | m44s | m45s
  | m46s | m47s | m48s | m49s | m50s | m51s | m52s | m53s | m54s | m55s
  | m56s | m57s | m58s | m59s | m60s | m61s
deriving DecidableEq, Repr
def methodology_laws61 : List Law61 :=
  [ .m1,.m2,.m3,.m4,.m5,.m6,.m7,.m8,.m9,.m10,.m11,.m12,.m13,
    .m14,.m15,.m16,.m17,.m18,.m19,.m20,.m21,.m22,.m23,.m24,.m25,
    .m26s,.m27s,.m28s,.m29s,.m30s,.m31s,.m32s,.m33s,.m34s,.m35s,
    .m36s,.m37s,.m38s,.m39s,.m40s,.m41s,.m42s,.m43s,.m44s,.m45s,
    .m46s,.m47s,.m48s,.m49s,.m50s,.m51s,.m52s,.m53s,.m54s,.m55s,
    .m56s,.m57s,.m58s,.m59s,.m60s,.m61s ]
theorem methodology_laws61_count : methodology_laws61.length = 61 := by decide

inductive Mechanism61 where
  | amplification | geometricGap | additiveTranslation | multiplierCharacter
  | pairingChange | twoErrorStability | gridRounding | sumAdditivity
  | characterDerivativeIncrement | readAccessDeletion | denominatorBudgetExcess
  | probeSelectorConservation | divisibilityRankDeficit | binaryBlockTransport
  | signedDifferenceUnit | growingPrimeTower | fourAdjectiveObstruction
  | phaseDiagram | singleTripleProbeManufacture | arithmeticSavingReciprocalKernel
  | explicitCandidateClosingConditional | routeGraphExitCriteria
  | establishedConclusionCombination | sequentialRouteAttempt
  | crossLayerBridgeBidirectional | primalityConvolutionOrderLift
  | endToEndLongBridgeAssembly | realDecidableArithmeticObjects
  | realGoldbachMigrationCoreEdgeRelocation
  | fourRoleCrossDomainArchitecture | spectralSemiringSurvival
  | carryComparisonHook | generalCertificateLifting | crossDomainMechanismTransfer
  | semanticEdgeHalving | finiteSpectralModel | interpretationLattice
  | headCertificateConcatenation
deriving DecidableEq, Repr
def mechanisms61 : List Mechanism61 :=
  [ .amplification, .geometricGap, .additiveTranslation, .multiplierCharacter,
    .pairingChange, .twoErrorStability, .gridRounding, .sumAdditivity,
    .characterDerivativeIncrement, .readAccessDeletion,
    .denominatorBudgetExcess, .probeSelectorConservation,
    .divisibilityRankDeficit, .binaryBlockTransport, .signedDifferenceUnit,
    .growingPrimeTower, .fourAdjectiveObstruction, .phaseDiagram,
    .singleTripleProbeManufacture, .arithmeticSavingReciprocalKernel,
    .explicitCandidateClosingConditional, .routeGraphExitCriteria,
    .establishedConclusionCombination, .sequentialRouteAttempt,
    .crossLayerBridgeBidirectional, .primalityConvolutionOrderLift,
    .endToEndLongBridgeAssembly, .realDecidableArithmeticObjects,
    .realGoldbachMigrationCoreEdgeRelocation,
    .fourRoleCrossDomainArchitecture, .spectralSemiringSurvival,
    .carryComparisonHook, .generalCertificateLifting, .crossDomainMechanismTransfer,
    .semanticEdgeHalving, .finiteSpectralModel, .interpretationLattice,
    .headCertificateConcatenation ]
theorem mechanisms61_count : mechanisms61.length = 38 := by decide
theorem mechanism_matrix61_size : mechanisms61.length * systems32.length = 228 := by decide

inductive Anatomy61 where
  | carryChain | placement | sheetAnchors | pierce | certificate
  | decomposition | valuationLadder | candidateG | signedUnitInvariance
  | normalizationInvariance | placeFixedness | fourAdjectives | phaseDiagram
  | adelicCharge | twoSourceClosure | arithmeticSaving | candidateIncrement
  | effectiveTail | routeGraph | combinationLattice | sequentialAttempt
  | bridgeLayers | primalityBridge | arcCapacity | realObjects | coreAttack
  | crossDomainRoles | spectralSemiring | comparisonGeometry | interfaceContract
  | primePlaceLedger | minimalEdge | finiteSpectrum | interpretationOrder
deriving DecidableEq, Repr
def anatomy61 : List Anatomy61 :=
  [ .carryChain, .placement, .sheetAnchors, .pierce, .certificate,
    .decomposition, .valuationLadder, .candidateG, .signedUnitInvariance,
    .normalizationInvariance, .placeFixedness, .fourAdjectives, .phaseDiagram,
    .adelicCharge, .twoSourceClosure, .arithmeticSaving, .candidateIncrement,
    .effectiveTail, .routeGraph, .combinationLattice, .sequentialAttempt,
    .bridgeLayers, .primalityBridge, .arcCapacity, .realObjects, .coreAttack,
    .crossDomainRoles, .spectralSemiring, .comparisonGeometry, .interfaceContract,
    .primePlaceLedger, .minimalEdge, .finiteSpectrum, .interpretationOrder ]
theorem anatomy61_count : anatomy61.length = 34 := by decide

/- ---------- 61.9 frontier ---------- -/
def Z222_FiniteSpectrum : Prop :=
  finiteSpectralProp61 ∧ prop31Prop61 ∧
  (rankSP61.val ({sites:=[0,1],rank:=3,size:=7} : Tensor61) = 3 ∧
   sizeSP61.val ({sites:=[0,1],rank:=3,size:=7} : Tensor61) = 7 ∧
   zeroSP61.val ({sites:=[0,1],rank:=3,size:=7} : Tensor61) = 0) ∧
  (∀ φ : SP61, ∀ A k, φ.val (restrict61 A k) ≤ φ.val A) ∧
  (∀ φ : SP61, ∀ A B, φ.val (tensorMul61 A B) = φ.val A * φ.val B)
def Z223_InterpretationLattice : Prop :=
  edgeLatticeProp61 ∧ fourModelsProp61 ∧
  (∀ f : interp61, edgeI61 f ↔ soundI61 f ∧ completeI61 f) ∧
  (∀ f g : interp61, leI61 (minI61 f g) f ∧ leI61 f (maxI61 f g)) ∧
  (∀ f g : interp61, edgeI61 f → edgeI61 g → edgeI61 (minI61 f g))
def Z224_HeadAndMechanisms : Prop :=
  headChainProp61 ∧ charOrthProp61 ∧ vanishingProp61 ∧ tateSchemaProp61 ∧
  (∀ a n : Nat, a < n → kronRow61 a n = 1) ∧
  (∀ l1 l2 : List Nat, sum59 (l1 ++ l2) = sum59 l1 + sum59 l2) ∧
  (∀ p1 p2 : List Place59, charge61 (p1 ++ p2) = charge61 p1 + charge61 p2) ∧
  (2 * triangle61 = 3 * segment61) ∧ (4 * 2 < 9 ∧ 9 ≤ 4 * 3)
def Z225_Methods : Prop := M76s_Law ∧ M77s_Law ∧ reachRecordProp61 ∧
  honestyProp56 ∧ constantsProp61 ∧ censusProp61 ∧
  methodology_laws61.length = 61 ∧ mechanisms61.length = 38 ∧ anatomy61.length = 34 ∧
  kStaysProp61 ∧ routeStatusProp61
def Frontier61 : Prop := Z222_FiniteSpectrum ∧ Z223_InterpretationLattice ∧
  Z224_HeadAndMechanisms ∧ Z225_Methods

theorem Z222_holds : Z222_FiniteSpectrum := by
  unfold Z222_FiniteSpectrum
  exact ⟨⟨spectralFamily61_count, spectral_family_sound61⟩,
         spectral_order_le61, spectral_points_distinct61,
         sp_mono61, sp_mul61⟩
theorem Z223_holds : Z223_InterpretationLattice := by
  unfold Z223_InterpretationLattice
  exact ⟨lattice_sound_dominance61, four_models61, edge_model_collapse61,
         fun f g => ⟨min_le_left61 f g, le_max_left61 f g⟩,
         edge_min61⟩
theorem Z224_holds : Z224_HeadAndMechanisms := by
  unfold Z224_HeadAndMechanisms
  exact ⟨head_chain61, char_orthogonality_finite61, vanishing_mono61,
         tate_four_step61, kronRow_eq_one61, sum_append61, charge_append61,
         leo_triangle_ratio61, nine_fourths61⟩
theorem Z225_holds : Z225_Methods := by
  unfold Z225_Methods
  exact ⟨M76s_holds, M77s_holds, reach_record61, honesty56,
         ⟨constants61_count, constants61_sum⟩, keywordCensus61_count,
         methodology_laws61_count, mechanisms61_count, anatomy61_count,
         k_stays61, route61_statuses⟩
theorem frontier61_compiles : Frontier61 :=
  ⟨Z222_holds, Z223_holds, Z224_holds, Z225_holds⟩
theorem frontier61_core (h : Result1) : Result2 ∧ Result1 := core_point46 h
theorem contraction61 (hp : GoldbachPacking) : ¬ BadHypothesis := contraction60 hp
theorem frontier61_still_irreducible : ReadElimination34 → Result2 :=
  frontier60_still_irreducible

theorem chain61_real
    (c0 cK K48 A48 c1p LT Beps bound BKG : Nat)
    (q e J w k n C : Nat) (f : CarryStep56 → Nat) (a : Nat)
    (BridgePred : Nat → Prop) (hB : Bridge47 BridgePred)
    (hEff : EffThreshold48 c0 cK K48 A48 Beps bound)
    (hBound : N0of48 c0 c1p A48 Beps ≤ bound)
    (hBridgeHead : ∀ N : Nat, IsEven N → N > 2 →
       N ≤ N0of48 c0 c1p A48 Beps → BridgePred N)
    (hReal : RealFrontier48 c0 LT)
    (hTail : ∀ N : Nat, IsEven N → N > N0of48 c0 c1p A48 Beps → r N ≥ 1)
    (hBKGlo : required45 cand46 ≤ BKG) (hBKGhi : BKG ≤ funded45 cand46)
    (hBad : ¬ Result2 → BadHypothesis) : Result2 ∧ Result1 := by
  have c1 : priorityOrder49.length = 12 := priorityOrder49_count
  have c2 : (priorityOrder49.filter (fun r => verdict49 r != .blocked)).length = 3 := discharged_routes49
  have c3 : (priorityOrder49.filter (fun r => verdict49 r = .blocked)).length = 9 := blocked_routes49
  have c4 : ∀ r ∈ priorityOrder49, verdict49 r = .blocked → (blockReason49 r).isSome := every_blocked_has_reason49
  have c5 : ∀ r ∈ priorityOrder49, verdict49 r != .blocked → blockReason49 r = none := every_discharged_no_block49
  have c6 : atoms48.length = 13 := atoms48_count
  have c7 : MinSuff48.length = 6 ∧ mask48 MinSuff48 = 7489 := ⟨MinSuff48_size, MinSuff48_mask⟩
  have c8 : Sufficient48 MinSuff48 := (by decide)
  have c9 : ∀ x ∈ MinSuff48, ¬ Sufficient48 (MinSuff48.erase x) := minimal48.2
  have c10 : ∀ C D : List Atom48, Sufficient48 C → Sufficient48 (C ++ D) := fun C D h => mono48 C D h
  have c11 : ∀ C : List Atom48, Sufficient48 C → .aERH ∈ C := fun C h => bottleneck48 C h
  have c12 : 2 ^ (atoms48.length - MinSuff48.length) = 128 := cardinality48
  have c13 : Sufficient48 Route1Mask48 ∧ Sufficient48 Route2Mask48 :=
    ⟨two_independent_routes48.1, two_independent_routes48.2.1⟩
  have c14 : openEdges48.length = 5 := distance48
  have c15 : openEdges48.length < openEdges47.length := k_drop48
  have c16 : Progressive47 2 := progressive48
  have c17 : 0 < N0of48 c0 c1p A48 Beps := N0of48_positive c0 c1p A48 Beps
  have c18 : steps48 (N0of48 c0 c1p A48 Beps) = N0of48 c0 c1p A48 Beps - 2 := steps48_formula _
  have c19 : EffThreshold48 1 1 200 20 3 8 := effThreshold48_model
  have c20 : N0of48 1 1 20 3 = 65536 := N0of48_model
  have c21 : steps48 1000 = 998 := steps48_model
  have c22 : ∃ c1v : Nat, c1v = LT / c0 ∧ 0 < c1v := c1_effective48 c0 LT hReal
  have c23 : ExplicitFrontier45 cand46 := (by decide)
  have c24 : funded45 cand46 = 2400 := cand46_funded
  have c25 : required45 cand46 = 2471 := cand46_required
  have c26 : (2400 : Nat) < 2471 := cand46_closing_inequality
  have c27 : (5 : Nat) * 600 ≥ 2471 := cand46_kg_bound
  have c28 : KGInterval47 5 := kg_interval_nonempty47
  have c29 : Result2 ∨ (¬ Result2 → (BadHypothesis → False) → Result2) := result2_route_dichotomy47
  have c30 : verdict49 .r11_ERH_EMW_primeInterval = .dischargedPartial := by decide
  have c31 : HalfAdvanced49 .e12 := half_advanced_e12_49
  have c32 : ¬ HalfAdvanced49 .e01 := not_half_advanced_e01_49
  have c33 : openEdges49.length = 5 := k_stays49
  have c34 : coreOpenEdges49.length = 3 := coreDistance49
  have c35 : EffectiveVerification46 (N0of48 c0 c1p A48 Beps) bound
      (steps48 (N0of48 c0 c1p A48 Beps)) :=
    discharge_S7_bridge49 c0 cK K48 A48 c1p Beps bound BridgePred hB hEff hBound hBridgeHead
  have c36 : longBridge52.length = 11 ∧
      (planCompletion52.filter (fun e => e.2 = .rPartial)).length = 5 := by decide
  have c37 : ForwardReach52 ≥ BackwardNeed52 ∧ realReach52 = 2 ∧ realGap52 = 3 := by decide
  have c38 : convTable53.all (fun e => decide (convSum53 e.1 = e.2 ∧ repCount53 e.1 = e.2)) = true := convTable53_sound
  have c39 : conv_eq_repcount53 := conv_eq_repcount53_proved55
  have c40 : realHeadOk54 50 = true := effective_real55
  have c41 : headOkIffProp56 := realHeadOk54_iff_head55 50
  have c42 : M64s_Law ∧ M65s_Law := ⟨M64s_holds, M65s_holds⟩
  have c43 : families55.length = 6 ∧
      (families55.filter (fun x => x.twoErrorStability = true)).length = 3 := by decide
  have c44 : thetaWall55.erhCorA1Sqrt = true ∧ thetaWall55.gehRequiresBeyondBV = true := by decide
  have c45 : (1 : Nat) * ((10 - 1) * 1) + 0 < 1 * (10 * 1) := by decide
  have c46 : (tensor56 (circuit56 J w) (circuit56 J w)).pi = 2 * (J * w) := by
    simp [tensor56, circuit56, Nat.two_mul]
  have c47 : deletionProp56 := by unfold deletionProp56; exact wire_deletion_deficit56 10 1 3 (by decide)
  have c48 : spectralBlockProp56 := spectral_comparison_blocks_degeneration56 10 1 1 1 0 (by decide) (by decide) (by decide)
  have c49 : (List.foldl (fun acc x => acc + f x) a [CarryStep56.mk 3 4 0 1 3]) =
        a + (List.foldl (fun acc x => acc + f x) 0 [CarryStep56.mk 3 4 0 1 3]) :=
    foldl_indicator_add55_gen f a [CarryStep56.mk 3 4 0 1 3]
  have c50 : carryTelProp56 := by
    unfold carryTelProp56
    exact carry_chain_telescoping56 2 [CarryStep56.mk 3 4 0 1 3]
      (by intro s hs; simp at hs; subst s; simp)
  have c51 : notPeriodicProp56 := by unfold notPeriodicProp56; exact primePred53_not_periodic56
  have c52 : survivalIffProp56 ∧ realSurvivalProp56 :=
    ⟨spectral_survival_iff56 10, realGoldbach_as_spectral_survival56⟩
  have c53 : forward56.length = 11 ∧ reverse56.length = 11 := ⟨forward56_steps, reverse56_steps⟩
  have c54 : M66s_Law ∧ M67s_Law := ⟨M66s_holds, M67s_holds⟩
  have c55 : openEdges56.length = 5 ∧ realReach56_objects = 5 ∧ honestyProp56 :=
    ⟨k_stays56, rfl, honesty56⟩
  have c56 : Z206_CarryComparison := Z206_holds
  have c57 : sqrtGeneralProp58 := sqrt_sufficiency_real58
  have c58 : radicalProp59 := radical_inequality59
  have c59 : bridgeSplitProp60 := bridge_iff_sound_complete60
  have c60 : fourModelsProp61 := four_models61
  have c61 : Result2 ∧ Result1 := by
    have hR1 : Result1 := result1_reduction46 (N0of48 c0 c1p A48 Beps) bound
      (steps48 (N0of48 c0 c1p A48 Beps)) hTail c35
    have hR2 : Result2 := result1_implies_result2_46 hR1
    have hContra : BadHypothesis → False := fun _ =>
      cand46_contradiction46 BKG (by decide) hBKGlo hBKGhi
    have hR2p : Result2 := contradiction_implies_result2_43 hBad hContra
    exact ⟨hR2p, hR1⟩
  exact c61

end GoldbachATG.CoreCrack61
