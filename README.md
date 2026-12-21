# goldbach-atg-lean

Statement-level Lean formalization scaffolding for the ATG-based strong Goldbach program.

## What this repository is

It is a **claim ledger with a compiler attached**. The corpus (six December-2026
preprints plus three follow-up papers) is *axiomatized*, never asserted as proved.
Every theorem whose conclusion is `Result2` must carry its assumption list in its type.
The point is to make the recurring "Result 2 achieved / retracted / achieved again"
oscillation **unrepresentable**: the compiler checks types, namespaces, quantifier
order, and the status of every assertion.

## CI (official Lean tooling)

- `lean-toolchain` pins `leanprover/lean4:v4.37.1`; elan installs exactly that version.
- `lakefile.toml` declares one `lean_lib` with explicit `roots` (no Lake DSL parsing).
- `.github/workflows/lean-ci.yml` uses **`leanprover/lean-action@v1`**, which runs
  `lake build` and caches `.lake` (key = OS + arch + manifest + commit hash).
- Workflow-root `permissions: {}`, job-level least privilege, `timeout-minutes`,
  `concurrency` with `cancel-in-progress`, SHA-pinned `actions/checkout`,
  `defaults.run.shell: bash` (pipefail), `if: failure()` artifact + fallback log,
  and `paths-ignore: ci-logs/**` to avoid CI loops.

## Hard rules (enforced by CI)

1. `axiom CorpusAxioms : Prop` and one `axiom` per load-bearing source statement,
   each with a docstring naming the exact section/equation. This is the
   citation-to-assertion table; a misquoted axiom is a *local* defect, not a
   retraction of the chain.
2. No declaration of the form `theorem Result2 : ...`. `Result2` is a `def`;
   unconditional claims are rejected by the CI guard.
3. Every namespace keeps its own `L`. The four meanings of `L` are four
   different declarations (`SHA.L`, `ERH.L : Band`, `SYM.L`, `GoldbachATG.ℓ`).
   `Λ` (label group) and `q` (digit prime) have different types.
4. Each round's Lean goes into `Rounds/RoundNN.lean` AND is registered in
   `lakefile.toml`'s `roots`. CI's `lake build` compiles every root, so any
   elaboration error, missing instance, or broken quantifier fails the build.
   A guard step checks that no round file is missing from `roots`.
5. A failing CI means a logical or code defect: fix the axiom/statement/proof,
   do not restate the English summary.

## Layout

- `GoldbachATG/Basic.lean` — notation dictionary, `r_N`, `Result1`, `Result2`.
- `GoldbachATG/Corpus.lean` — axiomatized load-bearing statements with citations.
- `GoldbachATG/Checks.lean` — compiler-checked regressions (trivial idempotents,
  the `K=9` boundary failure, `Result1 → Result2`).
- `GoldbachATG/W1W2.lean` — the current frontier as two explicit statements.
- `Rounds/RoundL.lean` — first formalization round (E2–E5 realization in SYM §9.11
  and SHA Thm 27.6, conditional theorem with `W1 ∧ W2` in its type).

## Status

`Result2` is **OPEN**. The repository proves only conditional statements of the
form `CorpusAxioms → ... → Result2`. It does not prove the Goldbach conjecture,
and it does not refute it.
