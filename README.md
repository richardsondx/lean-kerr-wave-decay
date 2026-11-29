# lean-kerr-wave-decay

Linear wave decay on Kerr and Schwarzschild black holes in Lean. Energy estimates, Morawetz, redshift, and trapping for the wave equation. The linear core of black-hole stability.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A satellite. It builds on the floor, lean-geometry-pde. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. |

## Status

Statement done. Judge DONE on pred-kerr-wave-decay-v02, 28 Nov 2026.

This repo states linear wave decay and maps the gaps. It proves no theorem about Kerr stability.

[GAP-v07.md](GAP-v07.md) lists 23 gaps. All 23 are Queued. The next job is a Queued gap from GAP-v07.md.

## What Lean has checked

- [Wave/DecayStatement-v07.lean](Wave/DecayStatement-v07.lean) holds 13 theorems. It compiles with exit 0. It has no sorry and no admit. Every axioms line lists only propext, Classical.choice, and Quot.sound.
- [Wave/MinkowskiEnergy.lean](Wave/MinkowskiEnergy.lean) proves the Minkowski 1+1 energy-current identity in 6 theorems.
- [Audit/WaveInventory.lean](Audit/WaveInventory.lean) records 28 items that exist in Mathlib and 10 items that do not. Each missing item carries a one-line reason.

## What this project covers

- The Schwarzschild wave-decay statement, with local energy decay and Price law data. Its source is Dafermos-Shlapentokh-Smit Theorem 1.1, arXiv:0911.3179.
- The Minkowski 1+1 energy-current identity, proved in 6 theorems.
- An audit of what Mathlib has and misses for wave decay.
- A downstream example that matches the v07 Lean lines it cites.
- A Kerr note that cites Dafermos-Rodnianski-Shlapentokh-Rothman Corollary 3.1. It states hyperboloidal energy decay tau^-2 on Kerr. It states pointwise decay tau^{-3/2+delta} for bounded r. It defers Kerr decay to Queued gaps.

## What this project does not claim

- This repo proves no Kerr stability result.
- This file states no Kerr decay Prop.
- No constant-t t^-3 claim stands on Kerr.
- The next job is a Queued gap from GAP-v07.md. That job needs its own approval gate.

## How to build and check it

This project uses Lean 4 with Mathlib v4.36.0.

Check the statement file. Run it from the floor build tree, so the floor metric imports resolve:

```bash
cd lean-phase1
lake env lean <PATH-TO>/Wave/DecayStatement-v07.lean
```

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

No standalone lake build is claimed here. The check runs from the floor tree.

The files in this repo:

- [Wave/DecayStatement-v07.lean](Wave/DecayStatement-v07.lean), the statement file.
- [Wave/MinkowskiEnergy.lean](Wave/MinkowskiEnergy.lean), the Minkowski proof.
- [Audit/WaveInventory.lean](Audit/WaveInventory.lean), the audit file.
- [docs/DownstreamExample-v07.md](docs/DownstreamExample-v07.md), the downstream example.
- [GAP-v07.md](GAP-v07.md), the gap map.
- [verdict-v07.md](verdict-v07.md) and [final-report-v07.md](final-report-v07.md), the judge record.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## How it relates to the other projects

This project is a satellite. It builds on the floor, [lean-geometry-pde](https://github.com/richardsondx/lean-geometry-pde). It states the linear core of black-hole stability. The hub index is [physics-in-lean](https://github.com/richardsondx/physics-in-lean).

## Prior work

The audit records what Mathlib has and misses for wave decay. 28 items exist. 10 items do not. Each missing item carries a one-line reason. Full detail sits in [Audit/WaveInventory.lean](Audit/WaveInventory.lean).

## References

- Dafermos, Shlapentokh-Smit. Theorem 1.1. arXiv:0911.3179.
- Dafermos, Rodnianski, Shlapentokh-Rothman. Corollary 3.1.
- Full detail sits in [GAP-v07.md](GAP-v07.md).

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-kerr-wave-decay,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-kerr-wave-decay: Linear Wave Decay on Kerr and Schwarzschild Black Holes},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-kerr-wave-decay}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT license.
