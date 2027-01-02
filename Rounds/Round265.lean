/-
  Round 265 (English). P4 DEEP ATTACK CONTINUED: EXACT RESIDUE-CLASS
  CHARACTERISATION AND THE TWO-CHANNEL THEOREM.

  User protocol: each round delivers 2 documents; every summary restates
  the Result2 chain with [proved]/[missing] marks; long commands go to
  the background, no hard waiting.

  From Study 264 the tower site axis collapses to the BASE site 2, so the
  coefficient return set is S = {minDiv117 (30m-1) : m >= 1}. This round
  characterises that set exactly: minDiv_char265, minDiv_le_cofactor265,
  two_channel265 (prime channel x=q with LINEAR parameter, or composite
  channel q^2<=x with QUADRATIC parameter), composite_channel_radius265,
  front_period265. dr284: 1999/1999 and 1237/1237 characterisation
  instances, 1560/1560 CRT pairs, 300 explicit primes with m/q <= 5.43.

  See GoldbachATG/ResidueCharter265.lean; dr284/report.json.
-/
import GoldbachATG.ResidueCharter265

namespace GoldbachATG.Rounds.Round265

open GoldbachATG.ResidueCharter265

theorem round265 : Statement265 := statement265

theorem round265_certificate : Certificate265 := certificate265

def round265_verdict : List String := verdict265

theorem round265_verdict_length : round265_verdict.length = 10 := by
  native_decide

end GoldbachATG.Rounds.Round265
