# Downstream example, linear wave decay on Schwarzschild, v07

- Date: 28 Nov 2026.
- Run: stage2-kerr-wave-decay-2026-11-27-01.
- Unit: Fix Cycle 6, attempt 1 of 1.
- Status: this statement fails today.
- This file is v07.
- It supersedes docs/DownstreamExample-v06.md, called v06 here.
- It does not edit v06 in place.
- Fix Cycle 6 restores Metric.olean per-file, log rebuild-metric-v07.log.
- The v07 compile log is compile-v07.log in the run folder.
- No statement, rate, or proof in this file changes.
- Source: research report, section 3.19.
- Paper result: Dafermos, Rodnianski, and Shlapentokh-Rothman proved decay on subextremal Kerr on hyperboloidal slices.
- DRSR 2016 gives hyperboloidal energy τ ^ -2 on Kerr.
- DRSR 2016 gives pointwise τ ^ {-3/2+δ} for bounded r on Kerr.
- DRSR Corollary 3.1 states both rates.
- DRSR 2016 does not give constant-t t ^ -3 on Kerr.
- Kerr decay is deferred to gaps G7, G22, and G23.
- This file states no Kerr decay Prop.
- The t ^ -3 rate below covers Schwarzschild only.
- Price 1972 conjectured the t ^ -3 rate.
- Donninger, Schlag, and Soffer prove the t ^ -3 upper bound.
- Their paper is arXiv:0911.3179, Theorem 1.1.
- Angelopoulos, Aretakis, and Gajic proved the sharp version.
- Their paper is arXiv:1612.01566.

## What changed from v03, and why

- V03 stated a pointwise Kerr t ^ -3 bound as a Prop.
- That Prop quantified over every C ^ 2 Kerr solution.
- It stated no Kerr data hypothesis.
- It cited no Kerr paper source for t ^ -3.
- DRSR 2016 gives τ ^ -2 energy and τ ^ {-3/2+δ} pointwise decay for bounded r on hyperboloidal slices.
- DRSR 2016 does not give constant-t t ^ -3 on Kerr.
- V04 deletes the Kerr Prop entirely.
- V04 states Kerr decay as a Queued gap only.
- V05 corrects the DRSR pointwise rate to τ ^ {-3/2+δ} for bounded r.
- The Schwarzschild statement below keeps its v03 form.
- No Kerr example remains in this file.

## What changed from v02, and why

- V02 quantified the t ^ -3 bound over every C ^ 2 wave solution.
- V02 stated no data hypothesis.
- The re-check found that claim too strong.
- Price's law needs suitable data.
- The paper theorems assume smooth data with falloff.
- V03 adds the data hypothesis predicate SchwarzschildPriceLawData.
- That predicate names smooth data with finite energy and falloff.
- Compactly supported smooth initial data is one example.
- The pointwise part now needs that hypothesis.
- The local energy part keeps its v02 form.
- It needs no data hypothesis.
- The v02 attribution is corrected in v03.
- V02 said Dafermos and Rodnianski proved t ^ -3.
- Web search did not confirm that claim for fixed Schwarzschild.
- Their confirmed upper-bound paper covers collapsing scalar fields.
- That paper is arXiv:gr-qc/0309115, Invent. Math. 162 (2005) 381-457.
- It assumes spherically symmetric initial data.
- Donninger, Schlag, and Soffer now carry the t ^ -3 bound.
- The local (1 + t) ^ -2 rate stays an upper bound only.
- No numbered source states it for constant-t local energy.
- The closest source is the Dafermos-Rodnianski 2009 flux bound.

## Statement

```lean
theorem schwarzschild_wave_decay (M : ℝ) (hM : 0 < M)
    (ψ : (Fin 4 → ℝ) → ℝ)
    (hψ : IsSchwarzschildWaveSolution M ψ) :
    ∃ C R : ℝ, 0 < C ∧ 2 * M < R ∧
      (∀ t : ℝ, 0 ≤ t →
        schwarzschildLocalEnergy M ψ t R ≤ C / (1 + t) ^ 2) ∧
      (SchwarzschildPriceLawData M ψ →
        ∀ x, 0 ≤ x 0 → 2 * M < x 1 → x 1 ≤ R →
          |ψ x| ≤ C / (1 + x 0) ^ 3)
```

- The local energy bound needs only a wave solution.
- The pointwise bound also needs the data hypothesis.
- The pointwise bound is |ψ x| ≤ C / (1 + x 0) ^ 3.
- It holds for x 1 ≤ R.
- It holds at fixed radius.

## Why it fails today

- Lean fails on the first unknown identifier, IsSchwarzschildWaveSolution.
- The second unknown identifier is schwarzschildLocalEnergy.
- The third unknown identifier is SchwarzschildPriceLawData.
- In v01 the second identifier was SchwarzschildWaveEnergy.
- That name stood for total energy.
- V02 replaces it with the local energy name.
- V03 adds the data hypothesis name.
- No Schwarzschild metric definition exists in KerrMetric.lean.
- Kerr with a = 0 gives Schwarzschild components.
- No named definition states that fact.
- No energy current exists for the wave on this background.
- No Morawetz estimate exists in Mathlib.
- No redshift estimate exists in Mathlib.

## What already exists

- KerrMetric.kerrComponents and kerrChristoffel already exist for the metric side.
- The Bessel potential Sobolev layer already exists on flat space.
- The Gronwall and Picard-Lindelof tools already exist for ODEs.
- None of these items states wave decay on a curved background.

## Check for re-check

- Re-check re-runs this statement and records the exact failure.
- Re-check checks the first unknown identifier first.
- Re-check checks the local energy identifier second.
- Re-check checks the data hypothesis identifier third.
- Re-check confirms total energy no longer appears in the bound.
- Re-check confirms the pointwise part carries the data hypothesis.
- Re-check confirms no Kerr decay Prop appears in v07.
- Re-check confirms Kerr decay stays a Queued gap only.
- The statement stays a target, not a proof.
