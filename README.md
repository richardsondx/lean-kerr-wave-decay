# lean-kerr-wave-decay

Linear wave decay on Kerr and Schwarzschild black holes in Lean. Energy estimates, Morawetz, redshift, and trapping for the wave equation. The linear core of black-hole stability.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Status

- Judge DONE on pred-kerr-wave-decay-v02, 28 Nov 2026.
- This repo states linear wave decay and maps the gaps. It proves no theorem about Kerr stability.
- Wave/DecayStatement-v07.lean holds 13 theorems. It compiles with exit 0. It has no sorry and no admit.
- Every axioms line lists only propext, Classical.choice, and Quot.sound.
- Wave/MinkowskiEnergy.lean proves the Minkowski 1+1 energy-current identity in 6 theorems.
- Audit/WaveInventory.lean records 28 items that exist in Mathlib and 10 items that do not. Each missing item carries a one-line reason.
- GAP-v07.md lists 23 gaps. All 23 are Queued. The next job is a Queued gap from GAP-v07.md.
- 7 files live on main. The head commit is "Add final report v07", 28 Nov 2026.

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

The files in this repo:

- Wave/DecayStatement-v07.lean, the statement file.
- Wave/MinkowskiEnergy.lean, the Minkowski proof.
- Audit/WaveInventory.lean, the audit file.
- docs/DownstreamExample-v07.md, the downstream example.
- GAP-v07.md, the gap map.
- verdict-v07.md and final-report-v07.md, the judge record.

## How it relates to the other projects

This project is a satellite. It builds on the floor, [lean-geometry-pde](https://github.com/richardsondx/lean-geometry-pde). It imports the floor Kerr metric file. It states the linear core of black-hole stability. The hub index is [physics-in-lean](https://github.com/richardsondx/physics-in-lean).

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT license.
