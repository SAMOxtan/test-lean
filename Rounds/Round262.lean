/-
  Round 262 (English). ATC DEEP READ -> THE DIAGONAL CLASS SUPPLIES
  THE GLUE; M2 MODULE DELETED.

  User directive: read the ORIGINAL PAPERS deeply, adjudicate whether
  the arithmetic tensor curve series helps our problem, and keep doing
  REAL DERIVATIONS rather than variants of the target.

  Deep read (actual LaTeX):
    atc_guide.tex sec:base / sec:returns / sec:choice / sec:transfer
    atc_VII_paper.tex :565-660 (one section for all motions) and
      :929-975 (Recognition: one Hecke polynomial = one recurrence;
      other places' first Hecke operators read each frequency)
    VII.A, XIX, XX, V, I, VII READMEs
    inspiration/atcXX.tex calculus:rules :1550

  KEY CORRECTION OF OUR OWN 261 JUDGEMENT:
    261.A required q != z and 261.H certified (2,1,1), k=28 as a
    witness that M2 FAILS. ATC "identify pairs of positions in the
    closure of the diagonal" (I 21.3-21.7) plus "the graph of z meets
    the diagonal where z y = y" + the self-return j=1 in I_v(h) and
    the length-2 cycles of IV Thm 1.3 say the diagonal class is a
    BASIC TERM, not an obstruction.

  262.A diag_carrier262 (UNCONDITIONAL): q = z supplies
    Carrier246 primePred182 k directly via front_minDiv_new219,
    oddness, the self-partner atom197 and atom_one_pos_row258.
  262.B pair_carrier_total262: the exact affine equality ALONE
    gives the carrier (diagonal + 261.A), zero tolerance.
  262.C result2_of_cover262: Cover261 -> Result2, with the
    assumption list IN THE TYPE. THE ENTIRE M2 / Gap261 MODULE IS
    DELETED from the decomposition chain.
  262.E coverAt_carrier262: the 389 XX / SAC 7 decidable affine
    readout is SOUND for the real carrier (no M2, no target premise).
  262.F finite_readout_sound262: kernel certificate on [0,40], J=8.
  262.G atcAdjudication262: which ATC mechanisms help, which do not
    migrate (analytic explicit formula, unclassified price choice),
    and the announcement-level caution of history.md.

  dr280: 289 items / 6 families; 109 diagonal q=z instances,
  109/109 carrier-verified, 0 failures; coverage split diag 13 /
  off 24 / union 37 / overlap 0, 37/37 carrier positive; multi-place
  gain 19 (single best n: 16, union n<=8: 35); disjoint-box finite
  resolution compatibility holds.

  HONEST LIMIT: M1 (Cover261, the distribution / affine-readout
  module) is STILL NOT PROVED. The ATC GLOBAL step is analytic and has
  no corpus counterpart; 227.E semantic fidelity still applies.
  NOT Result2, NOT an impossibility theorem, NOT equivalence-as-
  progress, 0 sorry, 0 new axioms, 0 analytic input.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.ATCDiagonal262
import Rounds.Round261

namespace GoldbachATG.Rounds.Round262

open GoldbachATG.ATCDiagonal262
open GoldbachATG.Decomposition261

def round262Statement : Prop := Statement262 ∧ atcAdjudication262.length = 9

theorem round262 : round262Statement := by
  exact ⟨statement262, atcAdjudication262_length⟩

end GoldbachATG.Rounds.Round262
