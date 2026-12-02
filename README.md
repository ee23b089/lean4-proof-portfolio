# Lean 4 Proof Portfolio

A Lean 4 project focused on theorem proving and proof organization with Mathlib. It covers induction, finite sums, algebraic normalization, and translating mathematical identities into machine-checked proofs.

## Contents

- `ProofsForProgrammers/FiniteSums.lean` proves that the sum of the first `n` positive odd numbers is `n²` by induction.
- `ProofsForProgrammers/Algebra.lean` proves a polynomial identity over the integers and nonnegativity of squares.

## Requirements

- Lean 4 and Lake, managed with `elan`
- Mathlib 4, pinned to the `v4.36.0` release

## Build

From this directory:

```sh
lake update
lake exe cache get
lake build
```

Open this folder (the one containing `lakefile.lean`) in VS Code with the Lean 4 extension for interactive goals and diagnostics.

## Proof notes

### Sum of odd numbers

The induction step uses `Finset.sum_range_succ` to expose the next odd summand. The induction hypothesis reduces the left side to `n² + (2n + 1)`, and `ring` closes the polynomial identity `(n + 1)²`.

### Algebraic identities

The `ring` tactic proves equality by normalizing both sides in a commutative ring. It does not use numerical approximation or unchecked rewriting. `sq_nonneg` supplies the ordered-ring fact that a real square is nonnegative.

## Next improvements

1. Add a theorem with a nontrivial divisibility or modular-arithmetic argument.
2. Add a short problem statement and a hand-written proof sketch for each result.
3. Build with `lake build` locally, then add a CI workflow and badge only after the build succeeds.
4. Share the public GitHub repository URL when an application asks for Lean 4 work.

## License

MIT; see `LICENSE`.
