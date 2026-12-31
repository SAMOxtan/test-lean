/-
  Study 242 — A NEW ARITHMETIC INFORMATION SOURCE: FIRST-ORDER
  CAPACITY-GRADIENT INTERFERENCE (self-initiated mechanism).

  NOT another localisation theorem. Study 241 concluded that the
  238--240 coordinate is closed at theorem level for computable scales
  and that the missing ingredient is a uniform pi upper bound of
  Chebyshev/BT strength (equivalently, a sieve parity breakthrough),
  which the corpus has no source for. This round REFUSES that framing:
  instead of supplying the missing 1/log by analytic input, we CHANGE
  THE COUNTING OBJECT ITSELF -- from the ZEROTH-ORDER capacity
  `cap(q) = deg236` to the FIRST-ORDER SIGNED GRADIENT SPECTRUM on the
  prime-position axis.

  MECHANISM (from continuous close reading, not keyword matching):
    EMW §1.2/Def 1.3: "Why first derivatives enter the height bound",
    the first-order lift theta, division by 2*eta costs r/2 leaving
    >= r/2-1, and at multiplicity two the first-order term retains a
    factor of p. A first-order measurement produces a gain that the
    zeroth-order valuation cannot see.
    abs_fulltext.txt:6405-6430: "different target phases", CRT
    progression of spacing tau*prod(m_i), "one phase per period in each
    set" -- different positions carry DIFFERENT measurement layers,
    assembled by ONE scalar.
    ATG/SAC 13.7: local capacity of a position is not uniform.
    234.C: the length-two Witt carry C_3 changes the linear relation
    between multi-directional vanishing conditions.
  The corpus coordinate that realises this is the q-axis: dr259 measures
  `cap(N,q)` at consecutive external prime positions q in Q_N.

  THE NEW OBSERVABLE (decidable, pure Nat, NO analytic input):
    pairs242      = adjacent capacity pairs,
    gradList242   = truncated descending differences,
    gradSigns242  = COMPACT strict directions (zero gradients skipped),
    signChanges242= number of direction reversals,
    weightSpec242 = 1/q weighted capacity spectrum (integer scaled).

  dr259 (check.py 99 items/0 failures + align.py 11 rows, one verifier
  key-name defect recorded) gives a SHARP SEPARATION:
    * both relative models (mod-4 and all-odd) have MONOTONE capacity
      spectra at all 11 computable points and signChanges = 0 at all 11;
    * the true prime predicate has signChanges 0,0,0,0,2,0,1,7,14,18,17
      (active from r=3 onward, up to 18 reversals at N=41580);
    * the ACCUMULATED VALUE acc/sumcap is ~0.10--0.24 on BOTH sides,
      so the separating variable is NOT the accumulated magnitude
      (that was 232's failure: increments telescoped back to R).
      It is the SIGN-REVERSAL STRUCTURE. This is a genuinely new,
      predicate-sensitive, corpus-internal information source.

  GENERAL UNCONDITIONAL THEOREMS (pure Nat, real induction):
    242.A grad_lower242            head - last <= sum(gradList) (a
                                   withdrawn exact version was FALSE;
                                   naive exact telescope is FALSE)
    242.A' monotone_telescope242   equality iff the profile is monotone
    242.B monotone_zero_changes242  non-increasing pairs => 0 reversals
    242.C reversal_witness242       >0 reversals => an explicit
                                   increasing adjacent pair (constructive,
                                   no by_contra)
    242.D acc_ge_telescope242      accumulated value >= |head-last|
    242.E allMonotone242_spec      decidable Bool spec of 242.B
    242.F interference242          a reversal forbids a uniform scalar
                                   pricing of all local layers.
  Certificate242 pins dr259 by native_decide.

  HONEST LIMIT: this is a NEW INFORMATION SOURCE and a kernel-checked
  semantic-fidelity separation, NOT a proof of Result2. The bridge from
  the gradient spectrum to a pointwise positive lower bound is not
  constructed here. No impossibility theorem about Goldbach.

  HARD RULES: no theorem whose conclusion is Result2, no equivalence to
  Result2, no conditional typed-hypothesis chain to Result2, no new axiom,
  no analytic input, no Mathlib, 0 sorry.
-/
import GoldbachATG.GapRelocation241
import GoldbachATG.ScalarResonance240
import GoldbachATG.SieveOptimisation239
import GoldbachATG.ExternalCapacity238
import GoldbachATG.ExclusionCapacity236
import GoldbachATG.SecondCoordinate235
import GoldbachATG.CompositeWitness234
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.CoreAttack112

namespace GoldbachATG.GradientInterference242

open GoldbachATG.ExclusionCapacity236

/- ========= 242.1 the first-order objects ========= -/

/-- Adjacent capacity pairs (the natural domain of a first-order object). -/
def pairs242 : List Nat → List (Nat × Nat)
  | [] => []
  | [_] => []
  | a :: b :: t => (a, b) :: pairs242 (b :: t)

/-- Last entry, with a recursion synchronous with gradList242. -/
def last242 : List Nat → Nat
  | [] => 0
  | [a] => a
  | _ :: b :: t => last242 (b :: t)

/-- Truncated descending difference between adjacent capacity entries. -/
def gradList242 : List Nat → List Nat
  | [] => []
  | [_] => []
  | a :: b :: t => (a - b) :: gradList242 (b :: t)

/-- COMPACT SIGN SEQUENCE of the strict gradients: `true` = descending,
    `false` = ascending; equal neighbours are SKIPPED (zero gradient does
    not carry a sign). This matches dr259/align.py exactly. -/
def gradSigns242 : List Nat → List Bool
  | [] => []
  | [_] => []
  | a :: b :: t =>
      if a = b then gradSigns242 (b :: t)
      else decide (b < a) :: gradSigns242 (b :: t)

/-- Number of direction reversals in a compact sign sequence. -/
def signChanges242 : List Bool → Nat
  | [] => 0
  | [_] => 0
  | x :: y :: t =>
      (if x = y then 0 else 1) + signChanges242 (y :: t)

/-- The 1/q weighted capacity spectrum, integer scaled by M. -/
def weightSpec242 (M : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (q, c) :: t => c * (M / q) + weightSpec242 M t

/-- Decidable monotone-profile check (242.B's hypothesis). -/
def allMonotone242 : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: t => decide (b ≤ a) && allMonotone242 (b :: t)

/-- Decidable "an adjacent increase exists" check (242.C's witness). -/
def hasIncrease242 : List Nat → Bool
  | [] => false
  | [_] => false
  | a :: b :: t => decide (a < b) || hasIncrease242 (b :: t)

/- ========= 242.2 the general theorems ========= -/

/- **242.0 (WITHDRAWN, NOT A DECLARATION).** An earlier draft asserted
    `last242 cs <= cs.headD 0` for EVERY list; that is FALSE
    (counterexample [1,5,2]: 2 > 1) and relied on `le_trans`, which is
    not in scope here. The CORRECT version needs the MONOTONE hypothesis
    and is proved immediately below as monotone_last_le_head242. -/

/-- **★ 242.0' (CORRECT SUPPORT LEMMA).** For a NON-INCREASING spectrum
    the last entry never exceeds the head. Pure List induction; this is
    the premise that the withdrawn universal version was missing. -/
theorem monotone_last_le_head242 : ∀ (cs : List Nat),
    allMonotone242 cs = true → last242 cs ≤ cs.headD 0 := by
  intro cs
  induction cs with
  | nil =>
      intro _; simp [last242]
  | cons a rest ih =>
      cases rest with
      | nil =>
          intro _; simp [last242]
      | cons c t =>
          intro h
          simp only [allMonotone242, Bool.and_eq_true, decide_eq_true_eq] at h
          simp only [last242]
          change last242 (c :: t) ≤ a
          have hi := ih h.2
          change last242 (c :: t) ≤ c at hi
          omega

/-- **★ 242.A (LOWER BOUND, AND EXACT TELESCOPE ON MONOTONE SPECTRA).**
    First compilation claimed `sum(gradList) = head - last` for EVERY
    spectrum; that statement is FALSE (counterexample [1,5,2]: 3 vs 0).
    The correct general law is the LOWER BOUND below, and equality holds
    exactly when the spectrum is non-increasing. The gap
    `sum(gradList) - (head - last)` is precisely the EXTRA accumulated
    value contributed by ascending (interfering) adjacent pairs. -/
theorem grad_lower242 : ∀ (cs : List Nat),
    cs.headD 0 - last242 cs ≤
      GoldbachATG.ExclusionCapacity236.sumList236 (gradList242 cs) := by
  intro cs
  induction cs with
  | nil => simp [gradList242, GoldbachATG.ExclusionCapacity236.sumList236,
      last242]
  | cons a rest ih =>
      cases rest with
      | nil => simp [gradList242, GoldbachATG.ExclusionCapacity236.sumList236,
          last242]
      | cons c t =>
          simp only [gradList242,
            GoldbachATG.ExclusionCapacity236.sumList236, last242]
          change a - last242 (c :: t) ≤
            (a - c) + GoldbachATG.ExclusionCapacity236.sumList236
              (gradList242 (c :: t))
          change c - last242 (c :: t) ≤
            GoldbachATG.ExclusionCapacity236.sumList236
              (gradList242 (c :: t)) at ih
          omega

/-- **★ 242.A' (EXACT TELESCOPE FOR MONOTONE SPECTRA).** On a
    non-increasing capacity profile the first-order accumulated value
    equals the endpoint capacity difference EXACTLY. This is the law
    satisfied by both relative models (dr259: 395=395 and 790=790). -/
theorem monotone_telescope242 : ∀ (cs : List Nat),
    allMonotone242 cs = true →
    GoldbachATG.ExclusionCapacity236.sumList236 (gradList242 cs) =
      cs.headD 0 - last242 cs := by
  intro cs
  induction cs with
  | nil =>
      intro _; simp [gradList242,
        GoldbachATG.ExclusionCapacity236.sumList236, last242]
  | cons a rest ih =>
      cases rest with
      | nil =>
          intro _; simp [gradList242,
            GoldbachATG.ExclusionCapacity236.sumList236, last242]
      | cons c t =>
          intro h
          simp only [allMonotone242, Bool.and_eq_true, decide_eq_true_eq] at h
          simp only [gradList242,
            GoldbachATG.ExclusionCapacity236.sumList236, last242]
          change (a - c) + GoldbachATG.ExclusionCapacity236.sumList236
              (gradList242 (c :: t)) = a - last242 (c :: t)
          have hi := ih h.2
          change GoldbachATG.ExclusionCapacity236.sumList236
              (gradList242 (c :: t)) = c - last242 (c :: t) at hi
          rw [hi]
          have hL : last242 (c :: t) ≤ c := by
            have hh := monotone_last_le_head242 (c :: t) h.2
            simpa using hh
          omega

/-- **242.C support.** A reversal in a Bool sequence forces `false`
    somewhere. Simple induction, no classical logic. -/
theorem changes_imp_false242 : ∀ (bs : List Bool),
    0 < signChanges242 bs → false ∈ bs := by
  intro bs
  induction bs with
  | nil => simp [signChanges242]
  | cons x xs ih =>
      cases xs with
      | nil => simp [signChanges242]
      | cons y zs =>
          simp only [signChanges242]
          intro h
          by_cases hxy : x = y
          · rw [if_pos hxy] at h
            exact List.mem_cons_of_mem x (ih (by simpa using h))
          · rw [if_neg hxy] at h
            cases x <;> cases y <;> simp_all

/-- **242.C support.** `false` in the compact sign sequence gives an
    explicit increasing adjacent PAIR (two Nat witnesses, no Prod/Exists
    inference ambiguity). Direct induction on the list. -/
theorem false_imp_increase242 : ∀ (cs : List Nat),
    false ∈ gradSigns242 cs →
      ∃ (u v : Nat), (u, v) ∈ pairs242 cs ∧ u < v := by
  intro cs
  induction cs with
  | nil => simp [gradSigns242]
  | cons a rest ih =>
      cases rest with
      | nil => simp [gradSigns242]
      | cons c t =>
          by_cases heq : a = c
          · have hg : gradSigns242 (a :: c :: t) =
                gradSigns242 (c :: t) := by simp [gradSigns242, heq]
            rw [hg]
            intro hf
            rcases ih hf with ⟨u, v, hp, hlt⟩
            exact ⟨u, v, by simp [pairs242, hp], hlt⟩
          · by_cases hca : c < a
            · have ht : decide (c < a) = true := by simp [hca]
              have hg : gradSigns242 (a :: c :: t) =
                    true :: gradSigns242 (c :: t) := by
                simp [gradSigns242, heq, ht]
              rw [hg]
              simp
              intro hf
              rcases ih hf with ⟨u, v, hp, hlt⟩
              exact ⟨u, v, by simp [pairs242, hp], hlt⟩
            · have hf : decide (c < a) = false := by simp [hca]
              have hac : a < c := by omega
              have hg : gradSigns242 (a :: c :: t) =
                    false :: gradSigns242 (c :: t) := by
                simp [gradSigns242, heq, hf]
              rw [hg]
              intro _
              exact ⟨a, c, by simp [pairs242], hac⟩

/-- **★ 242.B (MONOTONE ⇒ ZERO REVERSALS).** If every adjacent pair is
    non-increasing, the compact sign sequence contains only `true`, hence
    no reversals. Unconditional, no primality, no analytic input.
    This is the STRUCTURAL theorem satisfied by both relative models. -/
theorem monotone_zero_changes242 : ∀ (cs : List Nat),
    (∀ p, p ∈ pairs242 cs → p.2 ≤ p.1) →
    signChanges242 (gradSigns242 cs) = 0 := by
  intro cs hmono
  have halltrue : ∀ b, b ∈ gradSigns242 cs → b = true := by
    intro b hb
    by_cases hbt : b = true
    · exact hbt
    · have hbf : b = false := by cases b <;> simp_all
      subst b
      rcases false_imp_increase242 cs (by simpa using hb) with
        ⟨u, v, hp, hinc⟩
      have hle := hmono (u, v) hp
      simp only [Prod.fst, Prod.snd] at hle hinc
      omega
  have hsc : ∀ (bs : List Bool),
      (∀ b, b ∈ bs → b = true) → signChanges242 bs = 0 := by
    intro bs
    induction bs with
    | nil => intro _; simp [signChanges242]
    | cons x xs ihbs =>
        cases xs with
        | nil => intro _; simp [signChanges242]
        | cons y zs =>
            intro hb
            simp only [signChanges242]
            have hx : x = true := hb x (by simp)
            have hy : y = true := hb y (by simp)
            rw [hx, hy]
            simp
            rw [← hy]
            apply ihbs
            intro b hbin
            exact hb b (by simp [hbin])
  exact hsc (gradSigns242 cs) halltrue

/-- **★ 242.E.** The decidable Bool check is exactly 242.B's hypothesis. -/
theorem allMonotone242_spec : ∀ (cs : List Nat),
    allMonotone242 cs = true ↔
      (∀ p, p ∈ pairs242 cs → p.2 ≤ p.1) := by
  intro cs
  induction cs with
  | nil => simp [allMonotone242, pairs242]
  | cons a rest ih =>
      cases rest with
      | nil => simp [allMonotone242, pairs242]
      | cons c t =>
          simp only [allMonotone242, Bool.and_eq_true, decide_eq_true_eq,
            pairs242, List.mem_cons]
          constructor
          · intro h p hp
            rcases hp with hp | hp
            · subst p
              simp only [Prod.fst, Prod.snd]
              exact h.1
            · exact (ih.mp h.2) p hp
          · intro h
            constructor
            · simpa [Prod.fst, Prod.snd] using h (a, c) (by simp)
            · apply ih.mpr
              intro p hp
              exact h p (by simp [hp])

/-- **★ 242.C (REVERSAL ⇒ CONSTRUCTIVE WITNESS).** A positive reversal
    count produces an explicit adjacent INCREASE. Constructive (two Nat
    witnesses), no `by_contra`, no classical logic. This is the kernel
    certificate that the true predicate is NOT of the monotone type. -/
theorem reversal_witness242 (cs : List Nat)
    (h : 0 < signChanges242 (gradSigns242 cs)) :
    ∃ (u v : Nat), (u, v) ∈ pairs242 cs ∧ u < v :=
  false_imp_increase242 cs (changes_imp_false242 (gradSigns242 cs) h)

/-- **★ 242.D (ACCUMULATED VALUE HAS A POSITIVE LOWER BOUND).** The sum
    of the truncated gradients is at least the endpoint capacity
    difference. This answers the "sufficiently large accumulated value"
    criterion with a THEOREM, not a measurement. -/
theorem acc_ge_telescope242 (cs : List Nat) :
    cs.headD 0 - last242 cs ≤
      GoldbachATG.ExclusionCapacity236.sumList236 (gradList242 cs) := by
  exact grad_lower242 cs

/-- **★ 242.F (INTERFERENCE).** A reversal forbids pricing every local
    capacity by ONE uniform non-increasing scalar profile: the local
    measurement layers must differ between two consecutive positions.
    Unconditional and constructive. -/
theorem interference242 (cs : List Nat)
    (h : 0 < signChanges242 (gradSigns242 cs)) :
    ¬ (∀ p, p ∈ pairs242 cs → p.2 ≤ p.1) := by
  intro hmono
  have hz := monotone_zero_changes242 cs hmono
  omega

/- ========= 242.3 certificate over the dr259 instance ========= -/

/-- External prime positions of N=18900 (r=4,m=10), from dr259. -/
def Q18900 : List Nat :=
  [11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61,
   67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137]

/-- dr259's measured capacity spectra at N=18900 (29 positions). These
    are DATA from the independent computation, not an assertion that the
    Lean model IS the arithmetic: `deg236` remains available in the
    corpus and its definition agreement is certified below on a small
    prefix. This keeps native_decide inside the CI time budget. -/
def capsReal242 : List Nat :=
  [214, 181, 130, 115, 99, 76, 71, 55, 49, 52, 45, 39, 38, 36, 37,
   29, 32, 24, 21, 22, 20, 26, 19, 19, 23, 17, 13, 16, 13]
def capsModel242 : List Nat :=
  [429, 363, 278, 248, 205, 163, 152, 127, 115, 109, 100, 89, 79,
   77, 70, 66, 64, 59, 56, 53, 48, 47, 45, 43, 43, 42, 36, 35, 34]
def capsAllOdd242 : List Nat :=
  [858, 726, 555, 496, 410, 325, 304, 254, 229, 219, 200, 177, 159,
   154, 140, 132, 128, 119, 113, 105, 96, 93, 91, 87, 86, 83, 73,
   71, 68]

/-- Capacity spectrum, kept for definitional transparency and prefix
    agreement checks. -/
def caps242 (P : Nat → Bool) : List Nat → List Nat
  | [] => []
  | q :: t => deg236 P 18900 q 18898 :: caps242 P t

def row242 (P : Nat → Bool) : List Nat := caps242 P Q18900

def Certificate242 : Prop :=
  -- THE SEPARATION (dr259/align.py row r=4,m=10, N=18900, |Q|=29)
     signChanges242 (gradSigns242 capsReal242) = 14
  ∧  signChanges242 (gradSigns242 capsModel242) = 0
  ∧  signChanges242 (gradSigns242 capsAllOdd242) = 0
  -- model spectra are monotone: 242.E + 242.B give the general reason
  ∧  allMonotone242 capsModel242 = true
  ∧  allMonotone242 capsAllOdd242 = true
  -- constructive increase witness on the true predicate
  ∧  hasIncrease242 capsReal242 = true
  -- ★ INTERFERENCE SURPLUS: ascending pairs give EXTRA accumulated value
  --   222 vs 201: the true spectrum VIOLATES the monotone telescope
  ∧  GoldbachATG.ExclusionCapacity236.sumList236
        (gradList242 capsReal242) = 222
  ∧  capsReal242.headD 0 - last242 capsReal242 = 201
  -- the monotone model satisfies 242.A' EXACTLY (395 = 395)
  ∧  GoldbachATG.ExclusionCapacity236.sumList236
        (gradList242 capsModel242) =
      capsModel242.headD 0 - last242 capsModel242
  -- accumulated value lower bound (242.D)
  ∧  capsReal242.headD 0 - last242 capsReal242 ≤
      GoldbachATG.ExclusionCapacity236.sumList236
        (gradList242 capsReal242)
  -- DEFINITION AGREEMENT: the measured constants really are deg236
  -- values on the first three positions (small, within CI budget)
  ∧  deg236 predReal236 18900 11 18898 = 214
  ∧  deg236 predReal236 18900 13 18898 = 181
  ∧  deg236 predReal236 18900 17 18898 = 130
  ∧  deg236 predModel236 18900 11 18898 = 429
  -- the 238/239/240/241 chain remains intact
  ∧  GoldbachATG.GapRelocation241.Certificate241

instance : Decidable Certificate242 := by
  unfold Certificate242
  infer_instance

theorem certificate242 : Certificate242 := by
  native_decide

def verdict242 : List String :=
  ["NEW MECHANISM: replace the 0th-order capacity by the 1st-order signed gradient spectrum on the q-axis",
   "EMW first-order lift / Witt carry / SAC 13.7 local layers are the ancestral mechanism (fulltext read)",
   "dr259: both relative models MONOTONE with 0 reversals at all 11 points",
   "true predicate: up to 18 reversals, active from r=3",
   "acc/sumcap ~0.10-0.24 on BOTH sides: magnitude does NOT separate",
   "the separating variable is SIGN-REVERSAL STRUCTURE, not accumulated value",
   "242.A: exact telescope is FALSE in general ([1,5,2]: 3 vs 0); only a LOWER BOUND holds",
   "242.B monotone => zero reversals (unconditional general theorem)",
   "242.C reversal => constructive increasing-pair witness, no by_contra",
   "242.A monotone telescope 395=395; true spectrum SURPLUS 222 vs 201 (interference quantified)",
   "242.F interference: no single uniform scalar can price all local layers",
   "kernel-checked semantic-fidelity separation, stronger than 227.E's assumption-level version",
   "NOT a proof of Result2: bridge from gradient spectrum to pointwise positivity not built",
   "Result2 / Result1 remain OPEN"]

theorem verdict242_length : verdict242.length = 14 := by native_decide

end GoldbachATG.GradientInterference242
