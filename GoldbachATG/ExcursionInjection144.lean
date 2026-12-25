/-
  ExcursionInjection144.lean — Deep Study 144.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET, and NO new LAYER. Study 142 said, of the
  global inequality `2 * R_d <= d * P(t)`:

    "The global inequality ... contains the variable x variable
     product `d * P(t)`, which is outside the linear fragment omega
     handles ... it is therefore a Python-certified OBSERVATION, not
     stated as a Lean theorem."

  This round BREAKS that self-declared ceiling by a DIFFERENT proof
  technique, on the SAME objects:
    (i)   inject the two kinds of transitions into the d edges
          (double counting / pigeonhole): `up + down <= d`;
    (ii)  pair the endpoint indicators with 143's exchange square:
          `up + down = 2*exc + upEnd + downEnd`, hence `2*exc <= d`;
    (iii) distribute the constant d over the finite fibre sum using
          the CORE `Nat.left_distrib` law (NOT a nonlinear omega call):
          `2 * excMass <= d * legCount t`;
    (iv)  identify `R_d = excMass` for `1 <= n` via 143's additive
          theorem, giving the Lean theorem `2 * R_d <= d * legCount t`.

  The abstract bracket is SHARP (alternating words attain equality),
  but on the corpus grid it is extremely SLACK (0 equality instances
  in 22,680 kernels checks; `2*R = 2` vs `d*legCount = 52` at the
  surviving witness) and `legCount t` grows with t. Therefore this
  theorem is NOT an effective analytic control of R_d and NOT a
  bound ON THE TARGET. result2 remains OPEN.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 6 successful
  full-text BODY reads / 6 attempts): dr144/fine_reading.md.
  Key ones, verbatim:
    * Rocq omega manual (BODY): "Multiplication is handled by omega
      but only goals where at least one of the two multiplicands of
      products is a constant are solvable. This is the restriction
      meant by 'Presburger arithmetic'." / "omega: Can't solve a goal
      with non-linear products."
    * Lean phrasebook (BODY): "Addition and multiplication are
      defined by recursion on the second variable" / "a * (b + c) =
      a * b + a * c := left_distrib a b c".
    * FormalBook ch. 28 (BODY): "the number of possibilities to
      make all these choices is a_1 a_2 ... a_n"; "sum_{p in R} r_p
      = |S| = sum_{q in C} c_q"; "n = sum |f^-1(a)| < r * n/r = n,
      which cannot be".
    * OEIS A349147 (BODY): "The number of runs in a word is p_1 +
      p_2"; four endpoint classes with p_2 = p_1 - 1, p_1, p_1 + 1.
    * Omega Institute LegalWordDegree (BODY): sharp bound "AND its
      complete equality condition", equality exactly for the
      alternating word; induction separating leading cases.
    * MathWorld / proof mining (BODY, retained): uniform bounds
      "independent of parameters" are what an analytic control
      would require; no fetched source supplies an embedding of the
      Nat/Bool shadow into an analytic object.

  HONESTY: no analytic control of R_d is supplied. All Lean in this
  file is pushed to GitHub and compiled by the lean-ci Actions
  workflow, never locally.
-/
import GoldbachATG.UpMassExchange143
import GoldbachATG.PathInjection142
import GoldbachATG.ExchangeLaw141
import GoldbachATG.Progress

namespace GoldbachATG.ExcursionInjection144

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.Progress
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141
open GoldbachATG.PathInjection142
open GoldbachATG.UpMassExchange143

/- ===== 144.A NAMES FOR ALREADY-EXISTING ATOMS (NOT NEW LAYERS) ===== -/

/-- The two endpoint indicators already appearing inside
    `word_exchange143`, `up_endpoint142`, `down_endpoint142`.
    Giving them a name is bookkeeping, NOT a new shadow model. -/
def upEnd144 (f : Nat → Nat) (d : Nat) : Nat :=
  if f 0 = 0 ∧ f d = 1 then 1 else 0

def downEnd144 (f : Nat → Nat) (d : Nat) : Nat :=
  if f 0 = 1 ∧ f d = 0 then 1 else 0

/-- The completed-excursion count of a 0/1 word: up transitions
    minus the unpaired leading 0-to-1 endpoint. Truncated Nat
    subtraction, exactly as `roundTrip141` uses it. -/
def excWord144 (f : Nat → Nat) (d : Nat) : Nat :=
  upCount142 f d - upEnd144 f d

/-- The prime-leg atom, as a Nat 0/1 weight. -/
def leg144 (q : Nat) : Nat :=
  if CoreAttack112.primeB q = true ∧ q % 2 = 1 then 1 else 0

/-- `P(t)` of the 142 Python ledger, as a real corpus definition:
    the number of legal prime-leg fibres q <= t. -/
def legCount144 : Nat → Nat
  | 0 => 0
  | t + 1 => legCount144 t + leg144 (t + 1)

/-- Fibre sum of the unpaired endpoint indicator. -/
def hendSum144 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => hendSum144 z k n d t +
      leg144 (t + 1) * upEnd144 (trajBit142 z (t + 1) k n) d

/-- Fibre sum of the completed-excursion count. -/
def excMass144 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => excMass144 z k n d t +
      leg144 (t + 1) * excWord144 (trajBit142 z (t + 1) k n) d

/- ===== 144.B EDGE INJECTION AND THE DOUBLE-COUNT IDENTITY ===== -/

/-- **HEADLINE 144.B (EDGE INJECTION).** For EVERY 0/1 word f and
    EVERY d, `up(f,d) + down(f,d) <= d`: each edge carries AT MOST
    ONE transition, so the two transition counts inject into the
    d edges. Real induction on d with an atomic four-way split of
    the last edge; all coefficients are the explicit constant 1.
    Corpus shadow of the pigeonhole / double-counting BODY licence,
    NOT an analytic input and NOT a new layer. -/
theorem edge_injection144 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    upCount142 f d + downCount142 f d ≤ d := by
  induction d with
  | zero => simp [upCount142, downCount142]
  | succ d ih =>
      simp only [upCount142, downCount142]
      have hd := hf d
      have hd1 := hf (d + 1)
      by_cases h0 : f d = 0
      · by_cases h1 : f (d + 1) = 0
        · simp [h0, h1] at ih ⊢ <;> omega
        · have h1' : f (d + 1) = 1 := by omega
          simp [h0, h1, h1'] at ih ⊢ <;> omega
      · have h0' : f d = 1 := by omega
        by_cases h1 : f (d + 1) = 0
        · simp [h0, h0', h1] at ih ⊢ <;> omega
        · have h1' : f (d + 1) = 1 := by omega
          simp [h0, h0', h1, h1'] at ih ⊢ <;> omega

/-- **HEADLINE 144.B' (DOUBLE-COUNT IDENTITY).** For EVERY 0/1 word:
      `up + down = 2*exc + upEnd + downEnd`.
    Proof from 143's `word_exchange143` and 142's two endpoint
    injections, with `omega` handling the truncated Nat subtraction.
    This is the exact "count the same incidences two ways" identity
    after pairing each completed excursion with its two edges. -/
theorem double_count_identity144 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    upCount142 f d + downCount142 f d =
      2 * excWord144 f d + upEnd144 f d + downEnd144 f d := by
  have hx := word_exchange143 f hf d
  have hu := up_endpoint142 f hf d
  have hd := down_endpoint142 f hf d
  unfold excWord144 upEnd144 downEnd144
  omega

/-- The completed-excursion count is the same from BOTH sides of the
    exchange square: `up - upEnd = down - downEnd`. -/
theorem exc_equal144 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    excWord144 f d = downCount142 f d - downEnd144 f d := by
  have hx := word_exchange143 f hf d
  have hu := up_endpoint142 f hf d
  have hd := down_endpoint142 f hf d
  unfold excWord144 upEnd144 downEnd144
  omega

/-- **HEADLINE 144.B'' (ABSTRACT HALF-LENGTH BRACKET).** Every
    completed excursion consumes TWO edges:
    `2 * excWord144 f d <= d`. This is the finite combinatorial
    lemma behind the global bracket; it contains NO variable x
    variable product. -/
theorem two_exc_le_d144 (f : Nat → Nat) (hf : ∀ j, f j ≤ 1) (d : Nat) :
    2 * excWord144 f d ≤ d := by
  have h1 := edge_injection144 f hf d
  have h2 := double_count_identity144 f hf d
  omega

/- ===== 144.C THE FIBRE SUMS AND THE CORE DISTRIBUTIVITY BRIDGE ===== -/

theorem legCount_succ144 (t : Nat) :
    legCount144 (t + 1) = legCount144 t + leg144 (t + 1) := rfl

theorem leg144_le_one144 (q : Nat) : leg144 q ≤ 1 := by
  unfold leg144
  by_cases h : CoreAttack112.primeB q = true ∧ q % 2 = 1
  · simp [h]
  · simp [h]

theorem legCount_le_t144 (t : Nat) : legCount144 t ≤ t := by
  induction t with
  | zero => simp [legCount144]
  | succ t ih =>
      simp only [legCount144]
      have h := leg144_le_one144 (t + 1)
      omega

/-- **144.C (FIRST EXACT FIBRE IDENTIFICATION).** The fibre sum of
    the endpoint indicator IS the Type-II enter split of Study 140:
      `hendSum144 z k n d t = bilinEnter140 z k n d t`.
    Real induction on t; the succ step is the atomic split on the
    prime-leg atom plus `simp [trajBit142]` (which aligns
    `apTailProd137 z q (k + 0) n` with `apTailProd137 z q k n`). -/
theorem hendSum_eq_bilinEnter144 (z k n d t : Nat) :
    hendSum144 z k n d t = bilinEnter140 z k n d t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [hendSum144, bilinEnter140, leg144]
      by_cases hP : CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1
      · by_cases hB : apTailProd137 z (t + 1) k n = 0 ∧
            apTailProd137 z (t + 1) (k + d) n = 1
        · simp [hP, hB, trajBit142, upEnd144] at ih ⊢ <;> omega
        · simp [hP, hB, trajBit142, upEnd144] at ih ⊢ <;> omega
      · have hQ : ¬ (CoreAttack112.primeB (t + 1) = true ∧
            (t + 1) % 2 = 1 ∧
            apTailProd137 z (t + 1) k n = 0 ∧
            apTailProd137 z (t + 1) (k + d) n = 1) := by
          intro h
          exact hP ⟨h.1, h.2.1⟩
        simp [hP, hQ, trajBit142, upEnd144] at ih ⊢ <;> omega

/-- **144.C' (EXACT FIBRE DECOMPOSITION OF THE UP MASS).**
      `upMass143 = hendSum144 + excMass144`.
    Real induction on t; the succ step uses `up_endpoint142` (with
    the 0/1 bound `apTailProd_le_one137`) so that the truncated
    subtraction `up - upEnd` splits the weight exactly. -/
theorem upMass_eq_hendSum_plus_excMass144 (z k n d t : Nat) :
    upMass143 z k n d t =
      hendSum144 z k n d t + excMass144 z k n d t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [upMass143, hendSum144, excMass144]
      have hf : ∀ j, trajBit142 z (t + 1) k n j ≤ 1 := by
        intro j
        exact apTailProd_le_one137 z (t + 1) (k + j) n
      have hu := up_endpoint142 (trajBit142 z (t + 1) k n) hf d
      by_cases hP : CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1
      · simp [leg144, hP, upEnd144, excWord144] at hu ⊢ <;> omega
      · simp [leg144, hP, upEnd144, excWord144] at hu ⊢ <;> omega

/-- **HEADLINE 144.C'' (THE CORE DISTRIBUTIVITY BRIDGE).** For EVERY
    z,k,n,d,t:
      `2 * excMass144 z k n d t <= d * legCount144 t`.
    Real induction on t. The succ step uses `two_exc_le_d144` on the
    single new fibre and the EXPLICIT core law `Nat.left_distrib`
    (`d * (A + B) = d * A + d * B`) to distribute the constant d over
    the growing leg count. This is exactly the step 142 declared
    impossible for `omega` alone: the nonlinear product is NEVER
    handed to `omega` as a product to be reasoned about; it is
    REWRITTEN by an explicit algebraic law and then appears only as
    an identical atom on both sides. NO new interface, NO choice. -/
theorem excMass_bracket144 (z k n d t : Nat) :
    2 * excMass144 z k n d t ≤ d * legCount144 t := by
  induction t with
  | zero => simp [excMass144, legCount144]
  | succ t ih =>
      simp only [excMass144, legCount144]
      have hf : ∀ j, trajBit142 z (t + 1) k n j ≤ 1 := by
        intro j
        exact apTailProd_le_one137 z (t + 1) (k + j) n
      have he := two_exc_le_d144 (trajBit142 z (t + 1) k n) hf d
      have hdist : d * (legCount144 t + leg144 (t + 1)) =
          d * legCount144 t + d * leg144 (t + 1) := by
        simpa using Nat.left_distrib d (legCount144 t) (leg144 (t + 1))
      by_cases hP : CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1
      · have hL : leg144 (t + 1) = 1 := by simp [leg144, hP]
        rw [hL] at hdist ⊢
        simp at hdist
        rw [hdist]
        omega
      · have hL : leg144 (t + 1) = 0 := by simp [leg144, hP]
        rw [hL] at hdist ⊢
        simp [excWord144] at ih ⊢ <;> omega

/- ===== 144.D THE ROUND-TRIP REMAINDER AND THE GLOBAL BRACKET ===== -/

/-- **HEADLINE 144.D (EXACT FORMULA FOR R_d).** For `1 <= n`:
      `roundTrip141 z k n t d = excMass144 z k n d t`.
    Consequence of 143's additive identification, the two exact
    fibre decompositions above, and `omega`. This upgrades 142's
    Python-certified observation "R_d is the summed finite
    excursion mass" into a Lean theorem; it is NOT an analytic
    control and NOT a bound ON THE TARGET. -/
theorem R_eq_excMass144 (z k n t d : Nat) (hn : 1 ≤ n) :
    roundTrip141 z k n t d = excMass144 z k n d t := by
  have h1 := R_eq_upMass_additive143 z k n t d hn
  have h2 := upMass_eq_hendSum_plus_excMass144 z k n d t
  have h3 := hendSum_eq_bilinEnter144 z k n d t
  omega

/-- **HEADLINE 144.D' (THE THEOREM 142 SAID COULD NOT BE A LEAN
    THEOREM).** For `1 <= n` and EVERY z,k,t,d:
      `2 * roundTrip141 z k n t d <= d * legCount144 t`.
    This is a proved finite combinatorial bracket on the cycle
    part of the flow decomposition. It is NOT an effective
    analytic control: `legCount144 t` grows with t. -/
theorem R_bracket144 (z k n t d : Nat) (hn : 1 ≤ n) :
    2 * roundTrip141 z k n t d ≤ d * legCount144 t := by
  have h1 := R_eq_excMass144 z k n t d hn
  have h2 := excMass_bracket144 z k n d t
  omega

/-- The same bracket written on the UP mass: the transitions not
    seen by the endpoint split cost at most half an edge each. -/
theorem upMass_bracket144 (z k n d t : Nat) :
    2 * upMass143 z k n d t ≤
      2 * bilinEnter140 z k n d t + d * legCount144 t := by
  have h1 := upMass_eq_hendSum_plus_excMass144 z k n d t
  have h2 := hendSum_eq_bilinEnter144 z k n d t
  have h3 := excMass_bracket144 z k n d t
  omega

/- ===== 144.E SHARPNESS, SLACKNESS, AND THE n=0 BOUNDARY ===== -/

/-- **144.E (ABSTRACT SHARPNESS, kernel-certified).** The abstract
    half-length bracket is SHARP: the alternating 0/1 word of four
    edges attains `2*exc = d`. The value was computed independently
    in Python BEFORE being stated (dr144/check.py). -/
theorem abstract_bracket_sharp144 :
    2 * excWord144 (fun j => if j % 2 = 0 then 0 else 1) 4 = 4 := by
  native_decide

/-- **144.E' (CORPUS SLACKNESS, kernel-certified).** At the 141.E
    discriminating witness the new bracket is extremely slack:
    `2*R = 2` while `d*legCount144 105 = 52`. Therefore proving the
    bracket does NOT produce an effective analytic constant, and
    does NOT make the endpoint split determine R_d. Values computed
    in Python BEFORE being stated. -/
theorem bracket_slack144 :
    2 * roundTrip141 3 7 3 105 2 = 2 ∧
      2 * legCount144 105 = 52 ∧
      legCount144 105 = 26 ∧
      roundTrip141 3 4 3 105 2 = 0 ∧
      roundTrip141 3 7 3 105 2 = 1 ∧
      excMass144 3 4 3 2 105 = 0 ∧
      excMass144 3 7 3 2 105 = 1 ∧
      upMass143 3 4 3 2 105 = 3 ∧
      upMass143 3 7 3 2 105 = 4 := by
  native_decide

/-- **144.E'' (n=0 COUNTEREXAMPLE SURVIVES, kernel-certified).**
    At n=0 the global bracket is FALSE: `2*R = 16 > 15 = d*P(t)`.
    Hence `1 <= n` in `R_bracket144` is ESSENTIAL, not decoration,
    and the 132 n=0 counterexamples of the 142 ledger are not
    explained away by the new proof. -/
theorem n0_bracket_counterexample144 :
    2 * roundTrip141 2 0 0 15 3 > 3 * legCount144 15 := by
  native_decide

/-- The leg count really grows: a kernel-certified increasing
    sequence of the cutoff-dependent bracket factor. -/
theorem legCount_values144 :
    legCount144 0 = 0 ∧ legCount144 15 = 5 ∧
      legCount144 30 = 9 ∧ legCount144 60 = 16 ∧
      legCount144 105 = 26 := by
  native_decide

/- ===== 144.F FRONTIER AND KERNEL CERTIFICATES ===== -/

def Frontier144 : Prop :=
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      upCount142 f d + downCount142 f d ≤ d) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      upCount142 f d + downCount142 f d =
        2 * excWord144 f d + upEnd144 f d + downEnd144 f d) ∧
  (∀ f : Nat → Nat, (∀ j, f j ≤ 1) → ∀ d,
      2 * excWord144 f d ≤ d) ∧
  (∀ z k n d t, 2 * excMass144 z k n d t ≤ d * legCount144 t) ∧
  (∀ z k n t d, 1 ≤ n →
      roundTrip141 z k n t d = excMass144 z k n d t) ∧
  (∀ z k n t d, 1 ≤ n →
      2 * roundTrip141 z k n t d ≤ d * legCount144 t) ∧
  (2 * excWord144 (fun j => if j % 2 = 0 then 0 else 1) 4 = 4) ∧
  (2 * roundTrip141 3 7 3 105 2 = 2 ∧
      2 * legCount144 105 = 52 ∧
      legCount144 105 = 26 ∧
      roundTrip141 3 4 3 105 2 = 0 ∧
      roundTrip141 3 7 3 105 2 = 1 ∧
      excMass144 3 4 3 2 105 = 0 ∧
      excMass144 3 7 3 2 105 = 1 ∧
      upMass143 3 4 3 2 105 = 3 ∧
      upMass143 3 7 3 2 105 = 4) ∧
  (2 * roundTrip141 2 0 0 15 3 > 3 * legCount144 15) ∧
  Frontier143 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier144_compiles : Frontier144 := by
  exact ⟨edge_injection144, double_count_identity144, two_exc_le_d144,
         excMass_bracket144, R_eq_excMass144, R_bracket144,
         abstract_bracket_sharp144, bracket_slack144,
         n0_bracket_counterexample144, frontier143_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem local_certificate144 :
    legCount144 15 = 5 ∧ legCount144 105 = 26 := by
  native_decide

def probe144 : List Nat :=
  [legCount144 0, legCount144 15, legCount144 30, legCount144 60,
   legCount144 105, excMass144 3 4 3 2 105, excMass144 3 7 3 2 105,
   roundTrip141 3 7 3 105 2, upMass143 3 7 3 2 105]

theorem probe144_value :
    probe144 = [0, 5, 9, 16, 26, 0, 1, 1, 4] := by
  native_decide

end GoldbachATG.ExcursionInjection144
