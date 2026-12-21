import Lake
open Lake

package goldbach_atg_lean where
  version := "0.1.0"

lean_lib GoldbachATG where
  srcDir := "."
  roots := #[
    `GoldbachATG.Basic,
    `GoldbachATG.Corpus,
    `GoldbachATG.Checks,
    `GoldbachATG.W1W2,
    `Rounds.RoundL
  ]
