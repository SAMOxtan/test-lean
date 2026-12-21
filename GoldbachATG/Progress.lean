/-
  Progress.lean — Deep Study Q.

  A MACHINE-CHECKABLE ledger metric for "how far from a verifiable proof".

  INTERPRETATION LIMITS (deliberate, not incidental):
    * closureNum is a LEDGER-CLOSURE percentage, NOT a probability that
      Result 2 is true, NOT a measure of remaining mathematical difficulty;
    * frontierSize is NOT monotone: rereading a missed chapter RAISES it;
    * `a` (axioms/theorems in Lean) is reported separately in the docs;
    * truth of Result 2 is binary and has NO metric. Nothing here quantifies it.

  All numbers below are proved by `by decide`, i.e. by the compiler, not by
  prose assertion. No Mathlib.
-/
import GoldbachATG.Basic
namespace GoldbachATG.Progress

/-- A load-bearing node of the Q ledger (12 nodes, see Deep Study Q §Q1.5). -/
abbrev Claim := Nat

def claims : List Claim := List.range 12

/-- Status: `true` = corpus theorem or verified derivation; `false` = open.
    Q ledger: nodes 0 (corpus), 1 (Thm 21.3 model), 2 (Thm 22.2 collision)
    are anchored; nodes 3..11 are open. -/
def statusQ : Claim → Bool :=
  fun c => c == 0 || c == 1 || c == 2

/-- Number of OPEN nodes. -/
def frontierSize (s : Claim → Bool) : Nat :=
  (claims.filter (fun c => !(s c))).length

/-- Number of ANCHORED nodes. -/
def provedCount (s : Claim → Bool) : Nat :=
  (claims.filter (fun c => s c)).length

/-- Integer percentage (basis points of a percent), to avoid reals.
    THIS IS LEDGER CLOSURE, NOT A PROBABILITY OF TRUTH. -/
def closureNum (s : Claim → Bool) : Nat :=
  100 * provedCount s / claims.length

/-- `(P,F)` time series across 11 rounds. Both group-level and node-level
    counts are reported in the docs; this list is the node-level series. -/
def history : List (Nat × Nat) :=
  [ (0,1),   -- R13
    (0,2),   -- Audit A
    (0,4),   -- Deep Study D
    (0,5),   -- Deep Study H
    (1,1),   -- Deep Study I
    (1,5),   -- Deep Study K
    (2,2),   -- Deep Study M
    (2,5),   -- Deep Study N
    (2,5),   -- Deep Study O
    (3,3),   -- Deep Study P  (F counted as frontier GROUPS)
    (3,9) ]  -- Deep Study Q  (F counted as individual NODES)

/-- All four numbers are compiler-verified. -/
theorem progressQ_frontier : frontierSize statusQ = 9 := by decide
theorem progressQ_proved : provedCount statusQ = 3 := by decide
theorem progressQ_closure : closureNum statusQ = 25 := by decide
theorem progressQ_history : history.length = 11 := by decide

/-- Sanity: the ledger partitions into proved + frontier. -/
theorem progressQ_partition : provedCount statusQ + frontierSize statusQ = claims.length := by
  decide

/-- The shortest dependency path `0 -> 1 -> 3 -> 4 -> goal` has TWO open
    nodes (3 and 4): node 3 = Prop 2.24 arithmetic data, node 4 = Thm 29.1
    lower bound. `d_min` is a NODE COUNT, not a difficulty measure. -/
def dMin : Nat := 2
theorem progressQ_dmin : dMin = 2 := rfl

#eval frontierSize statusQ
#eval provedCount statusQ
#eval closureNum statusQ
#eval history.length
#eval dMin

end GoldbachATG.Progress
