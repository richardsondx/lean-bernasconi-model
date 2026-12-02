# lean-bernasconi-model

[![Lean](https://github.com/richardsondx/lean-bernasconi-model/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-bernasconi-model/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Low-autocorrelation sequences in the Bernasconi model, in Lean. The library builds the recorded problem-level layer of the Bernasconi model: the autocorrelation energy value is recorded as c1^2 + c2^2 + c3^2 from the first three recorded off-peak autocorrelation values, a four term extension records the energy with a fourth term, and the merit factor value is recorded as n^2 / (2 * E). It proves energy positivity, vanishing, nonnegativity, a swap identity, and growth under a fourth term, and merit factor positivity, vanishing at zero length, factor 4 growth when the length doubles, and halving when the energy doubles. It states the Bernasconi merit factor class as a recorded schema form with named parameters. No binary sequence, no search result, and no optimal merit factor result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: energy algebra and merit factor algebra, with the sequence layer as a recorded schema form. No library in this program holds binary sequences or autocorrelation energy. This pilot builds the missing problem-level layer only. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. The Bernasconi model shares Ising variables with spin models. Sharing variables is a borderline call in the recount, and the recount decides the areas are separate: no library holds binary sequences or autocorrelation energy, and no file on either side names Bernasconi. This library records the problem-level layer of the Bernasconi area only. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: the recount records a borderline call. The Bernasconi model shares Ising variables, but no library holds binary sequences or autocorrelation energy. No file on either side names Bernasconi. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `autocorrEnergy_pos` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): the autocorrelation energy value is positive when the first term is nonzero. The term being nonzero is a hypothesis of the theorem.
- `autocorrEnergy_zero` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): the autocorrelation energy value vanishes at zero terms.
- `autocorrEnergy_nonneg` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): the autocorrelation energy value is nonnegative.
- `autocorrEnergy_swap` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): the autocorrelation energy value is unchanged by swapping the first two terms.
- `autocorrEnergy_le_energy4` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): adding a fourth squared term grows the recorded energy: the three term value is at most the four term value.
- `autocorrEnergy4_pos` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): the four term energy value is positive when the fourth term is nonzero. The term being nonzero is a hypothesis of the theorem.
- `meritFactor_pos` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): the merit factor value is positive at positive data. The length being nonzero and the positivity of E are hypotheses of the theorem.
- `meritFactor_zero_n` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): the merit factor value vanishes at zero length.
- `meritFactor_double_n` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): doubling the length multiplies the merit factor value by 4. The energy value is nonzero, a hypothesis of the theorem.
- `meritFactor_double_E` in [lean/BernasconiModel.lean](lean/BernasconiModel.lean): doubling the energy halves the merit factor value. The energy value is nonzero, a hypothesis of the theorem.

One statement sits in the same file, stated and not proved:

- `BernasconiStatement`: a recorded schema form of the Bernasconi merit factor class, bench task labs-bernasconi. `BernasconiClass` is a parameter that marks a merit factor value as the merit factor of a binary sequence in the Bernasconi model in the recorded class. The schema says a merit factor value exists in the recorded class above a recorded threshold parameter.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded energy class: positivity, vanishing, nonnegativity, a swap identity, and growth under a fourth term.
- The recorded merit factor class: positivity, vanishing at zero length, factor 4 growth in the length, and halving in the energy.
- A recorded schema form, in Lean, of the Bernasconi merit factor class.

## What this project does not claim

- It does not build a binary sequence and it does not compute an autocorrelation sum.
- It does not find a low-autocorrelation sequence and it does not prove any merit factor value optimal or attainable.
- It does not prove or use Golay's conjectured ceiling. GAP.md records that ceiling as a conjecture.

Those items are open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build BernasconiModel
```

Exit 0, no sorry. The check compiles lean/BernasconiModel.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

No library holds binary sequences or autocorrelation energy, and no file on either side names Bernasconi. The recount records the borderline call on the shared Ising variables and decides the areas are separate. This project builds the recorded problem-level class and proves its first theorems. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-bernasconi-model,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-bernasconi-model: Low-autocorrelation sequences in the Bernasconi model in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-bernasconi-model}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
