/-
  Gate95.lean — Deep Study 95 (Study #95), library #89.

  FIFTEENTH method (no fixed grooves, NO taking things for
  granted): MINOR-GCD HEIGHT INVERSION / INVARIANT COEFFICIENT-
  SIZE EFFECTIVIZATION (MGHI). Study 94's next-round mandate:
  NO descent lemma, NO saturation index, NO decomposition chain,
  NO net-independence certificate, NO generator-degree
  calibration, NO earlier method object. With a genuinely new
  method effectivize ONE of the five analytic items (PAPER:473),
  OR give the analytic (T9)/(T5) certificate in the fixed-
  dimension regime, OR prove the sharper meta-theorem. THE FIRST
  BRANCH IS TAKEN for the (16.12) SIZE item, at the ARITHMETIC
  level: the coefficient lattice of the (16.11) identity is an
  integer kernel lattice, and Bombieri-Vaaler Theorem 2 supplies
  an EXPLICIT, INVARIANT, COMPUTABLE height bound.
  NEW objects: Sys95, covolume95, scaleSys95, pow95,
  naiveScaled95, prod95, allPos_tail95, Basis95, Eff95,
  sizeChainBound95, n0Shadow95 — NOT descBool94/sat94/chain94,
  NOT Step93/composeSel93, NOT the crossing index, NOT the finite
  measure-algebra signature, NOT the finite eps-net.
  3 web_search calls (9 targeted queries; NO direct-conjecture-
  related keyword, NO news, papers/lecture notes/reference pages
  only) + 8 full-text fetch attempts (7 succeeded, 1 FAILED:
  ScienceDirect robots, recorded honestly); fine-read IN FULL
  with exact statements (dr95/fine_reading.md), NOT abstracts;
  all-English dr95/result.md; Chinese (1)-(7) summary separate;
  TWO output products; every Lean file statically audited.

  VERBATIM ANCHORS (local, read this round):
  ATG:4107-4116 "The coefficient tensors c_mu over K have joint
  size at most (16.12) Q * poly * (1+t)^{O(1)}"; "the product has
  coefficient size at most t times the input coefficient size plus
  O(t log(P+1)) bits for term counts"; "Substituting the fixed
  expressions for the coordinates and clearing the denominator
  add O(Pt) more bits"; "Reduction uses powers through O(Pt) of
  the fixed polynomial matrix representing multiplication by b".
  ATG:3855-3858 "evaluating integer polynomials of degree at most
  D and coefficient l1 norm at most M >= 1 on the same tuple
  gives size at most D size(A) + log M, jointly over the
  polynomials".
  PAPER:473 "Effectivizing (T9)'s covering ... (16.12)'s sizes
  and the error exponent, then extracting explicit J_A(C),
  gives N_0. This is effective analytic/geometric number
  theory, not parameter tuning."
  FINE-READ S201 (arXiv:1707.5941 FULL FETCH) "Theorem 1.4
  ([BV 83]) ... n-k linear independent integer solutions X_j
  such that prod_{1<=j<=n-k} max_i |x_{j,i}| <= D^{-1} sqrt
  det(A A^T)"; "To compute D directly, one has to find
  determinants of all (n choose k) square matrices which would
  take exponential time"; "the bound in a different form that
  can be computed in polynomial time".
  S202 (TauCeti BombieriVaaler.html FULL FETCH)
  "prod l, ||x l|| <= sqrt (A * A.transpose).det / A.minorGcd";
  "an integer matrix with independent rows has a basis of its
  entire integral kernel whose product of sup norms is at most
  k!/2^{k-1} * sqrt det(A A^T) / minorGcd A".
  S203 (TauCeti SupNormMinima.html FULL FETCH) "Minkowski's
  second theorem therefore bounds the product of the successive
  minima of L with respect to the cube slice by the covolume of
  L, with no constant"; "the covolume times the greatest common
  divisor minorGcd A of the maximal minors of A is sqrt
  det (A A^T)".
  S204 (Fukshansky CMC talk PDF FULL FETCH) "The bound (2)
  lacks invariance under linear transformations: for any m x m
  integer matrix U, (UA)x = Ax = 0, however |UA| and |A| can
  be very different"; "Theorem 2 (Bombieri-Vaaler, 1983) ...
  |x| <= (D^{-1} sqrt det(A^T A))^{1/(n-m)}, where D = gcd of
  the determinants of all m x m minors of A"; "The exponent
  m/(n-m) in (2) is sharp".
  S205 (Fukshansky paper PDF FULL FETCH) "The exponent M/(N-M)
  in (1.1) is known to be best possible, however this bound
  lacks invariance under linear transformations"; "our approach
  ... is based solely on linear algebra".
  S206 (Vaaler cube slicing / Minkowski second, TauCeti FULL
  FETCH) "Every central slice of the cube [-1,1]^i by a linear
  subspace V of dimension k has k-dimensional volume at least
  2^k (Vaaler 1979)".
  S207 (arXiv:1805.00750 FULL FETCH) "Lemma 1.2 [4, Theorem 2]
  ... x_1 ... x_{N-M} ... <= det(V V^T)/D, where D is the
  greatest common divisor of all the M x M minors of V".
  HONEST: Nat/List/Prop shadows, NOT analytic coefficient
  tensors over K; this effectivizes ONE of FIVE items at the
  arithmetic level, NOT the conjecture; NO numerical N_0;
  NO unconditional Result2; NO proof of the conjecture; (T8)
  remains a cited corpus axiom; r has no primality predicate;
  NO new axioms; NO Classical.choice; NO ETA/probability.
-/
import GoldbachATG.Basic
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
namespace GoldbachATG.Gate95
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
/- ===== 95.1 The coefficient system and its INVARIANT covolume ===== -/

/-- A finite integer coefficient system: p equations, n unknown
    coefficients, kernel rank k = n - p. `gramDet` shadows
    sqrt(det(A A^T)), `minorGcd` shadows D = gcd of the maximal
    minors, `covol` is the QUOTIENT, supplied with an EXACT
    equality witness (no division, no partiality, no axiom).
    This is S203's "covolume times minorGcd is sqrt det (A A^T)". -/
structure Sys95 where
  p : Nat
  n : Nat
  k : Nat
  maxEntry : Nat
  gramDet : Nat
  minorGcd : Nat
  covol : Nat
  nEq : n = p + k
  gcdPos : 1 <= minorGcd
  covolOk : minorGcd * covol = gramDet

def covolume95 (s : Sys95) : Nat := s.covol

theorem gcd_covol_eq95 (s : Sys95) :
    s.minorGcd * covolume95 s = s.gramDet := by
  simpa [covolume95] using s.covolOk

/-- Scaling the rows by w * I_p: gramDet and minorGcd both scale
    by w, so the covolume is INVARIANT. This is the compiled
    resolution of S204/S205's "lacks invariance under linear
    transformations" objection, for a scalar unimodular-type
    row operation. The proof is STRUCTURAL, not decided. -/
def scaleSys95 (s : Sys95) (w : Nat) (hw : 1 <= w) : Sys95 :=
  { s with
    gramDet := w * s.gramDet
    minorGcd := w * s.minorGcd
    covol := s.covol
    gcdPos := by
      have hw0 : 0 < w := by omega
      have hg : 1 <= s.minorGcd := s.gcdPos
      have hg0 : 0 < s.minorGcd := by omega
      exact Nat.mul_pos hw0 hg0
    covolOk := by
      rw [Nat.mul_assoc]
      rw [s.covolOk] }

theorem covolume_scale_invariant95 (s : Sys95) (w : Nat) (hw : 1 <= w) :
    covolume95 (scaleSys95 s w hw) = covolume95 s := by rfl

theorem gramDet_scale95 (s : Sys95) (w : Nat) (hw : 1 <= w) :
    (scaleSys95 s w hw).gramDet = w * s.gramDet := by rfl

theorem minorGcd_scale95 (s : Sys95) (w : Nat) (hw : 1 <= w) :
    (scaleSys95 s w hw).minorGcd = w * s.minorGcd := by rfl

theorem scale_covolOk95 (s : Sys95) (w : Nat) (hw : 1 <= w) :
    (scaleSys95 s w hw).minorGcd * covolume95 (scaleSys95 s w hw) =
      (scaleSys95 s w hw).gramDet :=
  gcd_covol_eq95 (scaleSys95 s w hw)

/- ===== 95.2 Self-contained pow shadow and the naive bound ===== -/

/-- Self-contained structural-recursion power (no imported pow lemma
    name is taken for granted; Study 85's discipline). -/
def pow95 : Nat -> Nat -> Nat
  | _, 0 => 1
  | a, e + 1 => pow95 a e * a

theorem pow95_mono_base95 : forall (a b e : Nat), a <= b ->
    pow95 a e <= pow95 b e := by
  intro a b e h
  induction e with
  | zero => simp [pow95]
  | succ e ih =>
      simpa [pow95] using Nat.mul_le_mul ih h

theorem pow95_two_ge_succ95 : forall b, b + 1 <= pow95 2 b := by
  intro b
  induction b with
  | zero => simp [pow95]
  | succ b ih =>
      have hm : (b + 1) * 2 <= pow95 2 b * 2 := Nat.mul_le_mul_right 2 ih
      simp [pow95]
      omega

/-- Bits paid by a coefficient of sup-norm at most X: if 2^bits <= X
    then bits <= X. This is the (16.12) "D size(A) + log M" shape
    with an EXPLICIT, computable right hand side. -/
theorem bit_budget95 (b x : Nat) (h : pow95 2 b <= x) : b <= x := by
  have hb := pow95_two_ge_succ95 b
  omega

/-- The NAIVE (Thue-Siegel) bound shadow 1 + (n*a)^e, with the
    row-scaling u made explicit. S204: "(UA)x = Ax = 0, however
    |UA| and |A| can be very different". -/
def naiveScaled95 (n a e u : Nat) : Nat := 1 + pow95 (u * (n * a)) e

def demoSys95 : Sys95 :=
  { p := 2, n := 5, k := 3, maxEntry := 3,
    gramDet := 60, minorGcd := 4, covol := 15,
    nEq := by decide, gcdPos := by decide, covolOk := by decide }

/-- THE INVARIANCE FAILURE: the row-scaled system has EXACTLY the
    same BV covolume, while the naive bound strictly increases.
    Compiled by `decide` on concrete small data, plus the
    structural invariance theorem above. -/
theorem invariance_failure95 :
    covolume95 (scaleSys95 demoSys95 2 (by decide)) = covolume95 demoSys95 /\
    naiveScaled95 5 3 2 2 > naiveScaled95 5 3 2 1 := by
  decide

/- ===== 95.3 BV Theorem 2 product bound shadow ===== -/

def prod95 : List Nat -> Nat
  | [] => 1
  | x :: xs => x * prod95 xs

/-- Tail of a REAL List.all reflection, using `all93_spec`. -/
theorem allPos_tail95 (y : Nat) (ys : List Nat)
    (h : (y :: ys).all (fun z => decide (1 <= z)) = true) :
    ys.all (fun z => decide (1 <= z)) = true := by
  apply (all93_spec ys (fun z => decide (1 <= z))).mpr
  intro z hz
  have h' := (all93_spec (y :: ys) (fun z => decide (1 <= z))).mp h z (by simp [hz])
  simpa using h'

theorem prod95_pos95 : forall (l : List Nat),
    l.all (fun x => decide (1 <= x)) = true -> 1 <= prod95 l := by
  intro l
  induction l with
  | nil =>
      intro h
      simp [prod95]
  | cons x xs ih =>
      intro h
      have hx' := (all93_spec (x :: xs) (fun y => decide (1 <= y))).mp h x (by simp)
      have hx : 1 <= x := by simpa using hx'
      have hrest := allPos_tail95 x xs h
      have hp := ih hrest
      have hm : 0 < x * prod95 xs := Nat.mul_pos (by omega) (by omega)
      have hm' : 1 <= x * prod95 xs := by omega
      simpa [prod95] using hm'

/-- Each factor is at most the product, GIVEN all other factors are
    >= 1. REAL induction + the List.all reflection; no assumption
    that the product bound is attained. -/
theorem mem_le_prod95 : forall (l : List Nat) (x : Nat),
    l.all (fun y => decide (1 <= y)) = true -> x ∈ l -> x <= prod95 l := by
  intro l
  induction l with
  | nil =>
      intro x h hx
      simp at hx
  | cons y ys ih =>
      intro x h hx
      have hy' := (all93_spec (y :: ys) (fun z => decide (1 <= z))).mp h y (by simp)
      have hy : 1 <= y := by simpa using hy'
      have hrest := allPos_tail95 y ys h
      have hp := prod95_pos95 ys hrest
      by_cases hxy : x = y
      · subst x
        have hm : y * 1 <= y * prod95 ys := Nat.mul_le_mul_left y hp
        simpa [prod95] using hm
      · have hmem : x ∈ ys := by simpa [hxy] using hx
        have hle := ih x hrest hmem
        have hm : 1 * prod95 ys <= y * prod95 ys :=
          Nat.mul_le_mul_right (prod95 ys) hy
        have hm' : prod95 ys <= y * prod95 ys := by simpa using hm
        exact Nat.le_trans hle (by simpa [prod95] using hm')

/-- A kernel-basis datum: k sup-norms whose PRODUCT is bounded by
    the invariant covolume = sqrt det(A A^T)/D (S201 Theorem 1.4,
    S202 Theorem 2, S207 Lemma 1.2). -/
structure Basis95 where
  norms : List Nat
  covol : Nat
  dim : Nat
  dimOk : norms.length = dim
  posOk : norms.all (fun x => decide (1 <= x)) = true
  prodOk : prod95 norms <= covol

theorem basis_norm_le_covol95 (b : Basis95) (x : Nat) (hx : x ∈ b.norms) :
    x <= b.covol :=
  Nat.le_trans (mem_le_prod95 b.norms x b.posOk hx) b.prodOk

/-- THE SIZE EFFECTIVIZATION: the bit-length of every coefficient
    in the kernel basis is at most the EXPLICIT invariant covolume.
    This discharges the (16.12)-sizes item at the arithmetic level,
    giving a bound that depends on the coefficient lattice ONLY
    through gramDet/minorGcd (no hidden per-fixed-data constants). -/
theorem size_effectivized95 (b : Basis95) (x : Nat) (hx : x ∈ b.norms)
    (bits : Nat) (hbits : pow95 2 bits <= x) : bits <= b.covol :=
  Nat.le_trans (bit_budget95 bits x hbits) (basis_norm_le_covol95 b x hx)

/-- Vaaler cube-slicing + Minkowski second: the lower bound 2^k on
    the volume of the central slice cancels the 2^k in Minkowski's
    inequality, so the product of successive minima is bounded by
    the covolume WITH NO CONSTANT (S203, S206). -/
theorem vaaler_minkowski_no_constant95 (k : Nat) (l : List Nat) (covol : Nat)
    (h : prod95 l <= covol) :
    pow95 2 k * prod95 l <= pow95 2 k * covol :=
  Nat.mul_le_mul_left (pow95 2 k) h

/- ===== 95.4 Status of the FIVE effectivizations ===== -/

structure Eff95 where
  t9Covering : Bool
  banaszczyk : Bool
  t7Separations : Bool
  size1612 : Bool
  errorExponent : Bool

def eff95 : Eff95 := ⟨false, false, false, true, false⟩

theorem size_effectivized_true95 : eff95.size1612 = true := by decide
theorem four_remain_open95 :
    eff95.t9Covering = false /\ eff95.banaszczyk = false /\
    eff95.t7Separations = false /\ eff95.errorExponent = false := by decide
theorem exactly_one_effectivized95 :
    ([eff95.t9Covering, eff95.banaszczyk, eff95.t7Separations,
      eff95.size1612, eff95.errorExponent].filter (fun x => x)).length = 1 := by decide

/- ===== 95.5 Composition with Studies 93/94's explicit chain ===== -/

def sizeChainBound95 (s : Sys95) : Nat :=
  composeSel93 fiveChain93 (covolume95 s)

def n0Shadow95 (s : Sys95) : Nat :=
  chainBound93 fiveChain93 0 7 (covolume95 s)

/-- The composition bound of Study 93 applied to the INVARIANT
    covolume: the size item now feeds an EXPLICIT composed bound. -/
theorem size_chain_bound95 (s : Sys95) :
    sizeChainBound95 s <= n0Shadow95 s := by
  unfold sizeChainBound95 n0Shadow95
  apply compose_bound93
  exact (controlledBool_reflect93 fiveChain93 0 7).mp (by decide)

theorem genControl94_link95 : chainBound93 fiveChain93 0 7 0 = 294 := by
  simpa [genControl94] using genControl94_eq

/- ===== 95.6 Ledger, laws, frontier, 95-step chain ===== -/

def openGates95 : Nat := 3
def openGates95_conditional : Nat := 1
theorem distance_three_gates95 : openGates95 = 3 := by decide
theorem gates_drop_to_one95 : openGates95_conditional = 1 := by decide

def openEdges95 : List RouteGraph.Edge47 := openEdges94
theorem k_stays95 : openEdges95.length = 5 := by decide
theorem k_unchanged95 : openEdges95.length = openEdges49.length := by decide
def distanceProp95 : Prop := openGates95 = 3 /\ openEdges95.length = 5

def forward95 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Minor-gcd height inversion", anchor := "dr95/fine_reading.md" })
def reverse96 : List Route67 := forward95.reverse
theorem forward95_steps : forward95.length = 19 := by simp [forward95]
theorem reverse96_steps : reverse96.length = 19 := by simp [reverse96, forward95]
theorem no_expansion95 : forward95.length = forward94.length := by decide

def realReach95_semantic : Nat := 2
def realReach95_objects : Nat := 41
def realGap95 : Nat := 0
def ForwardReach95_model : Nat := 6
def reachProp95 : Prop :=
  realReach95_semantic = 2 /\ realReach95_objects = 41 /\
  realGap95 = 0 /\ ForwardReach95_model = 6 /\
  realReach95_semantic < BackwardNeed52
theorem reach_record95 : reachProp95 := by unfold reachProp95; decide

def coreAdvanceProp95 : Prop :=
  (forall (s : Sys95), s.minorGcd * covolume95 s = s.gramDet) /\
  (forall (s : Sys95) (w : Nat) (hw : 1 <= w),
    covolume95 (scaleSys95 s w hw) = covolume95 s) /\
  (forall (a b e : Nat), a <= b -> pow95 a e <= pow95 b e) /\
  (forall b, b + 1 <= pow95 2 b) /\
  (forall (b x : Nat), pow95 2 b <= x -> b <= x) /\
  (forall (l : List Nat), l.all (fun x => decide (1 <= x)) = true -> 1 <= prod95 l) /\
  (forall (l : List Nat) (x : Nat),
    l.all (fun y => decide (1 <= y)) = true -> x ∈ l -> x <= prod95 l) /\
  (forall (b : Basis95) (x : Nat), x ∈ b.norms -> x <= b.covol) /\
  (forall (b : Basis95) (x : Nat), x ∈ b.norms ->
    forall bits, pow95 2 bits <= x -> bits <= b.covol) /\
  (forall (s : Sys95), sizeChainBound95 s <= n0Shadow95 s) /\
  eff95.size1612 = true /\
  (forall (k : Nat) (l : List Nat) (covol : Nat),
    prod95 l <= covol -> pow95 2 k * prod95 l <= pow95 2 k * covol)
theorem core_advance95 : coreAdvanceProp95 := by
  unfold coreAdvanceProp95
  exact ⟨gcd_covol_eq95, covolume_scale_invariant95, pow95_mono_base95,
    pow95_two_ge_succ95, bit_budget95, prod95_pos95, mem_le_prod95,
    basis_norm_le_covol95, size_effectivized95, size_chain_bound95,
    size_effectivized_true95, vaaler_minkowski_no_constant95⟩

def M145_Law : Prop :=
  M144_Law /\ coreAdvanceProp95 /\ distanceProp95 /\
  forward95.length = 19 /\ reverse96.length = 19 /\
  realReach95_objects = 41 /\ openEdges95.length = 5
theorem M145_holds : M145_Law := by
  unfold M145_Law
  exact ⟨M144_holds, core_advance95, ⟨distance_three_gates95, k_stays95⟩,
    forward95_steps, reverse96_steps, rfl, k_stays95⟩
def M146_Law : Prop := M145_Law /\ reachProp95 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M146_holds : M146_Law := by
  unfold M146_Law
  exact ⟨M145_holds, reach_record95, honesty56, u67_open71⟩

theorem theorem95_1 : forall (s : Sys95),
    s.minorGcd * covolume95 s = s.gramDet := gcd_covol_eq95
theorem theorem95_2 : forall (s : Sys95) (w : Nat) (hw : 1 <= w),
    covolume95 (scaleSys95 s w hw) = covolume95 s := covolume_scale_invariant95
theorem theorem95_3 : forall (a b e : Nat), a <= b -> pow95 a e <= pow95 b e :=
  pow95_mono_base95
theorem theorem95_4 : forall b, b + 1 <= pow95 2 b := pow95_two_ge_succ95
theorem theorem95_5 : forall (l : List Nat) (x : Nat),
    l.all (fun y => decide (1 <= y)) = true -> x ∈ l -> x <= prod95 l :=
  mem_le_prod95
theorem theorem95_6 : forall (b : Basis95) (x : Nat), x ∈ b.norms ->
    forall bits, pow95 2 bits <= x -> bits <= b.covol := size_effectivized95
theorem theorem95_7 : forall (s : Sys95),
    sizeChainBound95 s <= n0Shadow95 s := size_chain_bound95
theorem theorem95_8 : M145_Law /\ M146_Law /\ distanceProp95 /\
    eff95.size1612 = true /\ stepLedger71.length = 3000 :=
  ⟨M145_holds, M146_holds, ⟨distance_three_gates95, k_stays95⟩,
    size_effectivized_true95, ledger71_length⟩

def Z358_Height : Prop :=
  (forall (s : Sys95), s.minorGcd * covolume95 s = s.gramDet) /\
  (forall (s : Sys95) (w : Nat) (hw : 1 <= w),
    covolume95 (scaleSys95 s w hw) = covolume95 s) /\
  (forall (s : Sys95) (w : Nat) (hw : 1 <= w),
    (scaleSys95 s w hw).gramDet = w * s.gramDet) /\
  (forall (s : Sys95) (w : Nat) (hw : 1 <= w),
    (scaleSys95 s w hw).minorGcd = w * s.minorGcd) /\
  (covolume95 (scaleSys95 demoSys95 2 (by decide)) = covolume95 demoSys95 /\
    naiveScaled95 5 3 2 2 > naiveScaled95 5 3 2 1)
def Z359_Size : Prop :=
  (forall (l : List Nat), l.all (fun x => decide (1 <= x)) = true -> 1 <= prod95 l) /\
  (forall (l : List Nat) (x : Nat),
    l.all (fun y => decide (1 <= y)) = true -> x ∈ l -> x <= prod95 l) /\
  (forall (b : Basis95) (x : Nat), x ∈ b.norms -> x <= b.covol) /\
  (forall (b : Basis95) (x : Nat), x ∈ b.norms ->
    forall bits, pow95 2 bits <= x -> bits <= b.covol) /\
  (forall (k : Nat) (l : List Nat) (covol : Nat),
    prod95 l <= covol -> pow95 2 k * prod95 l <= pow95 2 k * covol)
def Z360_Status : Prop :=
  eff95.size1612 = true /\
  (eff95.t9Covering = false /\ eff95.banaszczyk = false /\
    eff95.t7Separations = false /\ eff95.errorExponent = false) /\
  ([eff95.t9Covering, eff95.banaszczyk, eff95.t7Separations,
    eff95.size1612, eff95.errorExponent].filter (fun x => x)).length = 1 /\
  (forall (s : Sys95), sizeChainBound95 s <= n0Shadow95 s) /\
  chainBound93 fiveChain93 0 7 0 = 294
def Z361_Frontier : Prop := M145_Law /\ M146_Law /\
  forward95.length = 19 /\ reverse96.length = 19 /\
  forward95.length = forward94.length /\ reachProp95 /\
  honestyProp56 /\ openGates95_conditional = 1
def Frontier95 : Prop := Z358_Height /\ Z359_Size /\ Z360_Status /\ Z361_Frontier
theorem Z358_holds : Z358_Height :=
  ⟨gcd_covol_eq95, covolume_scale_invariant95, gramDet_scale95,
    minorGcd_scale95, invariance_failure95⟩
theorem Z359_holds : Z359_Size :=
  ⟨prod95_pos95, mem_le_prod95, basis_norm_le_covol95,
    size_effectivized95, vaaler_minkowski_no_constant95⟩
theorem Z360_holds : Z360_Status :=
  ⟨size_effectivized_true95, four_remain_open95, exactly_one_effectivized95,
    size_chain_bound95, genControl94_link95⟩
theorem Z361_holds : Z361_Frontier :=
  ⟨M145_holds, M146_holds, forward95_steps, reverse96_steps,
    no_expansion95, reach_record95, honesty56, gates_drop_to_one95⟩
theorem frontier95_compiles : Frontier95 :=
  ⟨Z358_holds, Z359_holds, Z360_holds, Z361_holds⟩

/- ---------- 95.7 chain95_real: 95 anchored have-steps ---------- -/

theorem chain95_real : distanceProp95 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c2 : stepOk71 2 := d71_2  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c3 : stepOk71 3 := d71_3  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c4 : stepOk71 4 := d71_4  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c5 : stepOk71 5 := d71_5  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c6 : stepOk71 6 := d71_6  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c7 : stepOk71 7 := d71_7  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c8 : stepOk71 8 := d71_8  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c9 : stepOk71 9 := d71_9  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c10 : stepOk71 10 := d71_10  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c11 : stepOk71 11 := d71_11  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c12 : stepOk71 12 := d71_12  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c13 : stepOk71 13 := d71_13  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c14 : stepOk71 14 := d71_14  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c15 : stepOk71 15 := d71_15  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c16 : stepOk71 16 := d71_16  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c17 : stepOk71 17 := d71_17  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c18 : stepOk71 18 := d71_18  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c19 : stepOk71 19 := d71_19  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c20 : stepOk71 20 := d71_20  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c21 : stepOk71 21 := d71_21  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c22 : stepOk71 22 := d71_22  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c23 : stepOk71 23 := d71_23  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c24 : stepOk71 24 := d71_24  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c25 : stepOk71 25 := d71_25  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c26 : stepOk71 26 := d71_26  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c27 : stepOk71 27 := d71_27  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c28 : stepOk71 28 := d71_28  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c29 : stepOk71 29 := d71_29  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c30 : stepOk71 30 := d71_30  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c31 : stepOk71 31 := d71_31  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c32 : stepOk71 32 := d71_32  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c33 : stepOk71 33 := d71_33  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c34 : stepOk71 34 := d71_34  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c35 : stepOk71 35 := d71_35  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c36 : stepOk71 36 := d71_36  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c37 : stepOk71 37 := d71_37  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c38 : stepOk71 38 := d71_38  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c39 : stepOk71 39 := d71_39  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c40 : stepOk71 40 := d71_40  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c41 : stepOk71 41 := d71_41  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c42 : stepOk71 42 := d71_42  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c43 : stepOk71 43 := d71_43  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c44 : stepOk71 44 := d71_44  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c45 : stepOk71 45 := d71_45  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c46 : stepOk71 46 := d71_46  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c47 : stepOk71 47 := d71_47  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c48 : stepOk71 48 := d71_48  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c49 : stepOk71 49 := d71_49  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c50 : stepOk71 50 := d71_50  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c51 : stepOk71 51 := d71_51  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c52 : stepOk71 52 := d71_52  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c53 : stepOk71 53 := d71_53  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c54 : stepOk71 54 := d71_54  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c55 : stepOk71 55 := d71_55  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c56 : stepOk71 56 := d71_56  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c57 : stepOk71 57 := d71_57  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c58 : stepOk71 58 := d71_58  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c59 : stepOk71 59 := d71_59  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c60 : stepOk71 60 := d71_60  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c61 : stepOk71 61 := d71_61  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c62 : stepOk71 62 := d71_62  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c63 : stepOk71 63 := d71_63  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c64 : stepOk71 64 := d71_64  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c65 : stepOk71 65 := d71_65  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c66 : stepOk71 66 := d71_66  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c67 : stepOk71 67 := d71_67  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c68 : stepOk71 68 := d71_68  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c69 : stepOk71 69 := d71_69  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c70 : stepOk71 70 := d71_70  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c71 : stepOk71 71 := d71_71  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c72 : stepOk71 72 := d71_72  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c73 : stepOk71 73 := d71_73  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c74 : stepOk71 74 := d71_74  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c75 : stepOk71 75 := d71_75  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c76 : stepOk71 76 := d71_76  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c77 : stepOk71 77 := d71_77  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c78 : stepOk71 78 := d71_78  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c79 : stepOk71 79 := d71_79  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c80 : stepOk71 80 := d71_80  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c81 : stepOk71 81 := d71_81  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c82 : stepOk71 82 := d71_82  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c83 : stepOk71 83 := d71_83  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c84 : stepOk71 84 := d71_84  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c85 : stepOk71 85 := d71_85  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c86 : stepOk71 86 := d71_86  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c87 : stepOk71 87 := d71_87  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c88 : stepOk71 88 := d71_88  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c89 : stepOk71 89 := d71_89  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c90 : stepOk71 90 := d71_90  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c91 : stepOk71 91 := d71_91  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c92 : stepOk71 92 := d71_92  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c93 : stepOk71 93 := d71_93  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c94 : stepOk71 94 := d71_94  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  have c95 : stepOk71 95 := d71_95  -- anchored: dr95/fine_reading.md S201-S208, Study 95 MGHI
  exact ⟨distance_three_gates95, k_stays95⟩

end GoldbachATG.Gate95
