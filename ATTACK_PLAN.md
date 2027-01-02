# Frozen Attack Plan — ATC-FD (freedom-dimension attack on the coefficient return set)

STATUS: this file is the binding plan for every subsequent round. Do not
re-label modules, do not reintroduce the circle method / sieve as the main
line, and do not replace a failed operator by a new name.

## 0. The underlying move (imitated, not copied)

WRITE THE EQUATIONS → ASK WHICH SOLUTIONS STILL PASS EVERY PROVED EQUATION
→ NAME THOSE DEGREES OF FREEDOM AS OBJECTS → FIND AN INDEPENDENT OPERATOR
THAT KILLS THEM ONE BY ONE → attach a decidable budget to each module →
glue.

Source of the move, verbatim: ATC VII Recognition — "A recurrence with a
single step leaves considerable freedom... We use the FIRST HECKE OPERATOR
AT THE OTHER PLACES to read a representation from EACH FREQUENCY."
Same move elsewhere: guide sec:base tensor price (additive under tensor
product, non-increasing under separated linear maps = two independent
measurements); SAC 13.7 (one scalar prices every local layer); VII.A
(products compatible already at each finite resolution); family 391
(translate a survival probability into a halting probability so the
freedom becomes visible).

REV-1 (tri-axial, Study 263; user asked whether the PROPERTIES of ATG,
SAC and ATC were combined): the original frozen plan mentioned ATG ZERO
times — it was ATC's move + SAC's scalar. The missing axis is now a PROVED
ledger, see GoldbachATG/TriAxial263.lean and dr282/report.json. The three
properties couple on ONE decomposition, not as three labels:
  oddProd123 (z+1) = oddProd123 z * modulusStep152 z
is simultaneously (a) ATG's tensor product at a fixed site: the price
"d log rank M" ADDS by modulusStep152 (cost263, cost_succ263), and a
separated read cannot increase it (costPrefix_le263); (b) ATC's product on
disjoint measurement sets: the readout is a union263 of hit lists,
compatible at EVERY finite resolution (union_mono263,
union_length_le263); (c) the object priced by SAC's ONE scalar: 219.C gives
cap263 n = 2n+2 distinct new prime sites, each of capacity EXACTLY 1
(236.B/237.E), with cap_distinct263 certifying distinctness.
Their coupling is the product structure d * log rank M:
  d = SAC sites (cap263), log rank = ATC parameter layers (J),
  cost = ATG additive ledger (cost263).
triAxial_readout_bound263 is a FORWARD pricing theorem: the ATC readout is
bounded by pairCap263 n J = cap263 n * J. ledger263 (n+1) = ledger263 n +
(modulusStep152 n + 2) is additive, with no rounding, at every finite
resolution. dr282: cost (ceil log2 surrogate) -> 47, cap -> 176, readout
-> 69/121; Delta <= cap held on 10/11 layers, and the single violation
(n=2, Delta=19 > cap=6) is the SIGNAL that a single-site capacity does NOT
price a parameter-layer readout. Hence P4's decisive target is the JOINT
(site, layer) readout priced by the additive tri-axial ledger, amplified
by the ATG gap_amplification160 / power_beats_poly160 interface.

FORBIDDEN (these produced the "variant of the original proposition" rounds):
* cutting the CONCLUSION into conjuncts and calling them modules;
* labels "GRH-shaped" / "spectral-hypothesis-shaped"; family 384 (ERH for
  Dedekind zeta) and 389 VII (grand RH) are ANNOUNCED PROVED in history.md,
  and inside test-lean the corpus is axiomatized (README: "axiomatized,
  never asserted as proved"). Proved → nothing to attack; axiom → cannot be
  attacked inside this ledger. Both readings make such a label empty;
* circle method / sieve as the main line;
* equivalences X <-> Result2, conditional chains whose premise contains the
  conclusion, "explain what is still missing" essays, new W-side functionals
  (245.F proves every f(W(P)) orthogonal to the target);
* analytic input import, new axioms, Mathlib, sorry.

## 1. Inventory of PROVED parts (operators and glue, never attack targets)

219.C / front_minDiv_new219 : for EVERY m>=1 (no upper bound), the return
    frontState247 n m = minDiv117(2*oddProd123 n*m - 1) is a true prime
    > 2n+1; one tower index delivers 2n+2 distinct new primes.
260.A multiplicative closure : F(W) = F(u)*P(v), W = compParam260 A u v,
    A = oddProd123 n, F(u)=2Au-1, P(v)=2Av+1.
262.A diagonal identification : q = z implies q = k+1; the self-return
    j = 1 supplies atom197 primePred182 k q = 1 and hence Carrier246.
    This DELETED the whole M2 module.
261.A zero-tolerance glue : q+z = 2(k+1) with q != z constructs the atom
    directly; no analytic margin, no major/minor arc, no sieve level.
246.A / 226.E / 199.C / 212.B : Goal246 <-> Result2, terminal bridge only.
389 XX available / affine-equality table; SAC sec.7 exact taps; SAC Thm 13.7
    local layers; VII.A finite-resolution compatibility; guide sec:returns
    ("EVERY return counts, including the SELF-return j=1"; IV Thm 1.3
    length-2 cycles recover the whole spectrum).
245.F boundary : any f(W(P)) is orthogonal to the target.
oddProd_factor123 : every odd q <= 2n'+1 divides oddProd123 n'; A(n) | A(n').

## 2. The four freedom coordinates to be killed (the real decomposition)

Equation to be satisfied for a window k: two coefficient returns q, z of
one section with q+z = 2(k+1). Degrees of freedom still allowed by all
proved equations:

FD1 TOWER-MODULUS freedom : n, A(n) = oddProd123 n. Single n gives only
    ~20 exact hits below 120 (dr281 best_single = 20).
FD2 PARAMETER freedom : u, v; z = minDiv F(u), d = minDiv P(v),
    q = min(z,d) = minDiv F(W) by 260.A. Effective radius J(k): max 12,
    mean 7.74 at J<=12 (dr281).
FD3 FREQUENCY / RESIDUE-CLASS freedom : m mod A; the 389 XX affine readout
    table; "first Hecke operator at the other places" reads each frequency.
FD4 DIAGONAL vs OFF-DIAGONAL freedom : q = z ALREADY KILLED by 262.A;
    q < z is EXACTLY minDiv(P(v)) < z by the SAC 13.7 layer comparison
    (dr280: 0 violations). Diagonal 20 k, off-diagonal 50 k, overlap 1.

Measured shape of the remaining freedom (dr281, 2981 items): the family
generates k up to ~1e11 yet hits only 69/121 windows below 120 exactly;
max gap 6; union over n<=12 = 69, multi-place gain 49. So the obstruction
is ALIGNMENT OF RESIDUE CLASSES, not supply volume.

TOOL-PROPERTY ASSIGNMENT (rev-1, binding; each FD is killed by a PROPERTY,
not by a theorem name):
  FD1 -> ATG additivity (tower switch is a tensor product at a fixed site;
         cost263 grows by modulusStep152) + ATC "first Hecke operator at
         the other places" (219.C gives 2n+2 new sites).
  FD2 -> SAC ONE scalar prices all J layers (cap263, exact-tap radius) +
         ATG "log rank" factor (the number of states readable per site,
         unbounded m in front_minDiv_new219).
  FD3 -> ATC disjoint-measurement products at finite resolution +
         389 XX available / affine-equality closure.
  FD4 -> ATC diagonal identification (self-return j=1, 262.A) +
         SAC 13.7 layer comparison (q<z <=> minDiv(P(v)) < z).
The joint budget is pairCap263 = d * log rank M. Any stage that prices a
layer readout with a single-site capacity repeats the n=2 error of dr282.

## 3. Stages (each: forward attempt + reverse falsification; compute first,
   then prove; kernel certification; CI two guards)

P0 FROZEN LEDGER (this file, main-line section, checklist). No label
   regression; any round that reintroduces a "GRH-shaped module" is void.

P1 FREEDOM TABLE. For finite window [0,B] build freedomTable(B): for each k
   a minimal witness (n,u,v,q,z,J(k)) as a kernel-decidable Bool with a
   real-induction spec (261.G already supplies the Bool form). Reverse:
   search for a k whose minimal witness is not unique / whose J(k) jumps.

P2 KILL FD1. Operator: tower switch n -> n+1 together with the 2n+2 new
   primes of 219.C. Prove or refute: "the new hit set is NOT an affine
   translate of the old one", with the 389 XX available bit-length closure
   as the budget. Forward success = each n produces at least one new
   residue class; reverse failure = construct the smallest n where every
   new hit lies in an old class, then DELETE the operator (no renaming).

P3 KILL FD2/FD3 (uniform radius). Strengthen 261.G to
   forall B, exists J, forall k<=B, coverAt261 J k = true. Reverse:
   minimal counterexample k with J(k) > f(B); dr281 already has
   max J(k)=12 at B=120. If J(k) is unbounded and no operator kills it,
   go to P4 (do not restate P3 with new words).

P4 RESIDUE-CLASS OPERATOR (decisive stage, rev-1 tri-axial). Because
   A(n) | A(n+1) (oddProd_factor123), the return set of F_{A(n+1)} and
   that of F_{A(n)} are divisibility-coupled; imitate "one Hecke polynomial
   at one place" by proving a computable JOINT (site, layer) coverage
   increment Delta(n,J) of the tower switch on the coefficient return set.
   It must be priced by the tri-axial ledger, NOT by a single-site cap:
      Delta(n,J) <= pairCap263 n J = cap263 n * J  (SAC sites * ATC layers),
      cost of the switch = modulusStep152 n (ATG additivity),
      ledger263 (n+1) = ledger263 n + modulusStep152 n + 2.
   Forward: the ATG amplification interface (gap_amplification160,
   power_beats_poly160, price_amplifies263) makes the accumulated joint
   readout dominate the constant error L_c, so Delta covers every
   sufficiently large k => M1 obtained. Reverse: Delta(n,J) identically
   empty, or J(k) unbounded with no killer, or the joint readout violates
   the pairCap ledger => FALSIFY the plan itself and apply 231.E
   (theorem-level closure of this coordinate, no new round number).

P5 GLUE AND CLOSE. M1 + 262.A (diagonal) + 261.A (zero-tolerance)
   => Goal246 => Result2, assumption list IN THE TYPE (README hard rule);
   Result2 stays a def; the CI guard rejects unconditional claims.

P6 DOWNSTREAM, OUT OF THIS PLAN: Result1, U1/U2 recognition, effective N0,
   finite verification.

## 4. Stop / falsification conditions (binding)

* A constructive smallest counterexample kills the sub-operator; the
  sub-operator is removed, NOT renamed and NOT continued as a new module.
* P4 Delta(n) identically empty => theorem-level closure, no new numbering.
* No X <-> Result2, no premise-contains-conclusion chain, no
  "what is still missing" essay counts as progress.
* Budget: 0 sorry, no new axiom, no analytic input, no Mathlib.
  history.md withdrawals (sign error in stabilization-trace cancellation,
  three manuscripts withdrawn), 14 proof repairs, 300/719 ~= 42% formalization
  coverage are ONLY the 227.E semantic-fidelity reminder: the compiler
  certifies derivations, not the fidelity of load-bearing premises.

## 5. Current state at freezing time

CI 53195613677 (feef13f) completed success, two guards passed; waves 89-93
verbatim code defects, mathematical claims unchanged. M1, Result2, Result1
OPEN. The words "GRH-shaped module of Li--Liu" in the 262/281 write-up are
RETRACTED AS RHETORIC (see section 0) and must not be used again.

REV-1 state: plan commit 4f09b80 CI 53253295186 success. Study 263
(GoldbachATG/TriAxial263.lean, Rounds/Round263.lean) supplies the ATG axis
as unconditional ledgers; dr282 is the independent tri-axial computation.
This is a COMPLETION OF THE DECOMPOSITION, not progress toward Result2:
no Result2 claim, no equivalence, 0 sorry, no analytic input.

FIDELITY BOUNDARY of the tri-axial coupling: cost263 / pairCap263 /
union263 are DISCRETE CORPUS SURROGATES, not formalisations of the original
geometric theorems. ATG's "d log rank M" is replaced by the additive Nat
ledger modulusStep152; SAC's single scalar is cap263 together with the
corpus-derived capacity-exactly-1 (236.B/237.E), not SAC Thm 1.3 itself;
ATC's "products of sections for disjoint measurement sets compatible at
every finite resolution" (VII.A README: "In the generic category", "We
CHOOSE the spaces...") is replaced by union263 of finite hit lists — a
construction choice, not an equivalence. The coupling is a STRUCTURAL
CORRESPONDENCE on one factorisation, which is why it is a pricing device
rather than a new certificate. dr282/reverse.json: pairCap263 n 12 >=
Delta(n) on all 11 layers, but predicate sensitivity is PARTIAL (real 69 /
mod4 22 / allOdd 69), so the ledger does not separate the all-odd model.
No claim that any ATG/SAC/ATC theorem was re-proved or imported.
