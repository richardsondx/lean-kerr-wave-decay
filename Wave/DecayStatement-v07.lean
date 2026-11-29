/-
Linear wave decay on Schwarzschild, stated in Lean.
Unit Fix Cycle 6, attempt 1 of 1.
Run stage2-kerr-wave-decay-2026-11-27-01.
Date: 28 Nov 2026.
Baseline: Lean 4.36.0, Mathlib v4.36.0.
Mathlib commit: fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
This file is v07.
It supersedes Wave/DecayStatement-v06.lean, called v06 here.
It is a full copy of v06, with corrections below.
It does not edit v06 in place.

Fix, found in Verdict-v06:
- Verdict-v06 blocks v06 on R1 and R5.
- The v06 compile exits 1 at import line 209.
- Metric.olean was missing from the Phase 1 build tree.
- Fix Cycle 6 restores Metric.olean per-file.
- The route is one lean process with explicit LEAN_PATH.
- The route uses no flock lock and no whole-project build.
- The restore log is rebuild-metric-v07.log in the run folder.
- The v07 compile log is compile-v07.log in the run folder.
- No statement, rate, or proof in this file changes.
- No Kerr decay Prop appears in this file.

Correction, found in Re-check 3:
- Re-check 3 found the DRSR pointwise rate wrong.
- The v04 file stated pointwise decay τ^-1 on Kerr.
- DRSR Corollary 3.1 gives no τ^-1 line.
- Corollary 3.1 gives pointwise decay τ^{-3/2+δ} for bounded r.
- This file corrects the rate to τ^{-3/2+δ} for bounded r.
- DRSR Corollary 3.1 states both rates used here.

Correction, found in the re-check of Fix Cycle 1:
- The re-check log is recheck-log.md in the run folder.
- The Neon review in that log drives this correction.
- The v02 t^-3 Prop quantified over every C^2 wave solution.
- It stated no data hypothesis.
- Price's law needs suitable data.
- The paper theorems assume smooth data with falloff.
- A general C^2 solution need not obey t^-3.
- This file adds a data hypothesis predicate.
- The predicate is SchwarzschildPriceLawData.
- It names smooth data with finite energy and falloff.
- Compactly supported smooth initial data is one example.
- The predicate is a hypothesis, not a proved characterization.
- Lean does not prove that this class matches the paper class.
- Gap G22 tracks that match as open work.
- The pointwise part of the decay Prop now needs the data hypothesis.
- The local energy part keeps its v02 form.
- The projection theorems below match the new premises.
- No theorem keeps an implication that no longer follows.

Correction, found in the U5 verdict:
- The U5 verdict blocks the v03 Kerr extension.
- That extension claimed t^-3 for every C^2 Kerr solution.
- It stated no Kerr data hypothesis.
- It cited no Kerr paper source for t^-3.
- DRSR 2016 gives τ^-2 energy and τ^{-3/2+δ} pointwise decay for bounded r on hyperboloidal slices.
- DRSR 2016 does not give constant-t t^-3 on Kerr.
- This file deletes the Kerr extension Prop entirely.
- Kerr decay now stays a Queued gap only.

Data hypothesis, in plain words:
- SchwarzschildPriceLawData means smooth data with finite energy and falloff.
- Smooth means the field is C^2 on the exterior.
- Finite energy means the energy at time zero has a finite bound.
- Falloff means the initial field and its time derivative vanish beyond a radius.
- That vanishing models compactly supported smooth initial data.
- The paper theorems assume falloff of this kind.
- The Lean predicate states these three conditions as a conjunction.
- It does not claim Lean proves the paper data class.

Corrected attribution:
- Price 1972 conjectured the t^-3 field rate.
- Price 1972 is Phys. Rev. D 5, 2419-2438.
- Donninger, Schlag, and Soffer give the t^-3 upper bound.
- Their paper is arXiv:0911.3179, Theorem 1.1.
- That paper proves sharp pointwise t^-3 decay for scalar waves.
- It proves the bound under weighted norms on the data.
- Dafermos and Rodnianski proved an upper bound for collapsing self-gravitating scalar fields.
- Their paper is arXiv:gr-qc/0309115, Invent. Math. 162 (2005) 381-457.
- Web search confirmed that paper number.
- Its scope differs from the fixed Schwarzschild case.
- It assumes spherically symmetric initial data.
- It does not prove t^-3 for linear waves on fixed Schwarzschild.
- Do not cite it alone for the fixed Schwarzschild t^-3 bound.
- Angelopoulos, Aretakis, and Gajic proved the sharp version.
- Their paper is arXiv:1612.01566.
- It gives precise late-time asymptotics, not only an upper bound.
- It assumes smooth, compactly supported initial data.
- Dafermos, Rodnianski, and Shlapentokh-Rothman 2016 is DRSR 2016.
- DRSR 2016 is Ann. Math. 183 (2016) 787-913, arXiv:1402.7034.
- DRSR 2016 gives hyperboloidal energy decay τ^-2.
- DRSR 2016 gives pointwise decay τ^{-3/2+δ} for bounded r.
- DRSR Corollary 3.1 states both rates.
- Its abstract gives no t^-3 number.
- DRSR 2016 does not prove t^-3 alone.
- Do not attribute t^-3 to DRSR 2016 alone.
- Tataru also proves a t^-3 local decay rate.
- That result covers stationary asymptotically flat backgrounds.
- It is a further source, not the source used here.

Local rate note:
- The local bound (1 + t)^-2 is an upper bound only.
- It is not sharp.
- No numbered source states it for constant-t local energy.
- The closest source is the Dafermos-Rodnianski 2009 flux bound.
- That bound is F ≤ C E (v+^-2 + u+^-2).
- That paper is Comm. Pure Appl. Math. 62, 859-919.
- Flux through achronal sets differs from constant-t local energy.
- Do not present the flux bound as the local energy result.
- Neon claims the sharp local energy rate is near (1 + t)^-8.
- Neon claims the sharp pointwise rate is (1 + t)^-2 without a vanishing constant.
- The re-check did not verify either Neon number.
- Both numbers stay unconfirmed in this file.

Correction, found in U4:
- Total energy on constant-t slices is conserved.
- The vector ∂t is Killing on the Schwarzschild exterior.
- A Killing field gives a conserved energy current.
- The v01 claim was false.
- V01 claimed total energy obeys E(t) ≤ C / (1 + t)^2.
- No nonzero radiative solution obeys that bound.
- Radiation leaves each bounded region, but it stays on the slice.
- Total energy on the slice does not tend to zero.
- Astra and Neon reviews in U4 found this error.
- Both reviews agree on this point.
- This file corrects the claim.
- Polynomial decay now bounds local energy, not total energy.
- Local energy is energy inside a fixed radius R.
- A new Prop states total energy conservation.
- That Prop is a statement, not a proof.

Corrected attribution, v03:
- The full corrected attribution sits at the top of this file.
- The v02 sentence on Dafermos and Rodnianski is removed.
- That sentence claimed they proved t^-3 for fixed Schwarzschild.
- Web search did not confirm that claim for fixed Schwarzschild.
- Donninger, Schlag, and Soffer now carry the t^-3 upper bound.
- Their paper is arXiv:0911.3179, Theorem 1.1.

Local rate note, v03:
- The local bound (1 + t)^-2 is an upper bound only.
- It is not sharp.
- The sharp local energy rate is uncertain in this file.
- No numbered source states it for constant-t local energy.
- The closest source is the Dafermos-Rodnianski 2009 flux bound.
- DRSR 2016 uses hyperboloidal slices, not constant-t slices.
- Constant-t local energy is a different quantity.
- Do not conflate the two foliations.

Kerr note:
- Kerr decay is deferred to gaps G7, G22, and G23.
- This file defines no Kerr energy.
- This file states no Kerr decay Prop.
- No t^-3 Kerr claim remains in this file.
- DRSR 2016 gives hyperboloidal energy decay τ^-2 on Kerr.
- DRSR 2016 gives pointwise decay τ^{-3/2+δ} for bounded r on Kerr.
- DRSR Corollary 3.1 states both rates.
- DRSR 2016 is Ann. Math. 183 (2016) 787-913, arXiv:1402.7034.
- DRSR 2016 does not give constant-t t^-3 on Kerr.
- The hyperboloidal foliation definition is a Queued gap.
- Gap G23 tracks that definition.
- Gap G22 tracks the Kerr data class.

Conventions, repeated from the plan:
- Signature is (-, +, +, +).
- Riemann sign is R(X, Y)Z = ∇_X∇_Y Z - ∇_Y∇_X Z - ∇_[X, Y]Z.
- Coordinates are x 0 = t, x 1 = r, x 2 = θ, x 3 = φ.
- This file proves no decay theorem.

What is defined here:
- Schwarzschild data, from Kerr with a = 0.
- The wave operator, from Kerr inverse components and symbols.
- The wave solution predicate, from that operator.
- The data hypothesis predicate, from smoothness, energy, and falloff.
- The energy density, from first derivatives and the metric factor.
- The total energy and the local energy, as integrals over the exterior.
- The three decay claims, as statement Props.
- Total energy conservation, as a statement Prop.
- No Kerr decay Prop, Kerr decay stays a Queued gap.

What is assumed here, not defined:
- Kerr energy is not defined in this file.
- No Kerr energy definition exists in this file.
- The decay claims are Props, not proved theorems.
- The proved theorems below are data lemmas and projections.
- Each projection assumes the decay Prop as a hypothesis.
- Local decay does not imply total boundedness.
- Total boundedness needs total energy finiteness at t = 0.
- That fact is gap G8.
- The old total-boundedness theorem is renamed, not kept.

Decay rates, corrected in v03:
- Local energy obeys E_R(t) ≤ C / (1 + t)^2.
- R is fixed, with 2 * M < R.
- This is an upper bound only.
- It is not sharp.
- Total energy is conserved, not decaying.
- Total energy obeys E(t) = E(0) for all t ≥ 0.
- That equality is a statement Prop, not a proof.
- The field obeys |ψ| ≤ C / (1 + t)^3 at fixed radius.
- This bound needs the data hypothesis.
- It holds only when SchwarzschildPriceLawData holds.
- This matches Price's law for a scalar field.
- Price 1972 conjectured this rate.
- Donninger, Schlag, and Soffer proved it as an upper bound.
- Their paper is arXiv:0911.3179, Theorem 1.1.
- Angelopoulos, Aretakis, and Gajic proved the sharp version.
- Their paper is arXiv:1612.01566.
- DRSR 2016 gives hyperboloidal energy τ^-2.
- DRSR 2016 does not prove t^-3 alone.

Import decision:
- This file imports PseudoRiemannian.KerrMetric.
- The import works from the run folder.
- No standalone fallback was needed.
- U1 already compiled the same import in Audit/WaveInventory.lean.
-/

import PseudoRiemannian.KerrMetric
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Prod

open MeasureTheory
open scoped BigOperators

namespace SchwarzschildWave

/-- Schwarzschild Δ, from Kerr Δ with a = 0. -/
noncomputable def schwarzschildDelta (M r : ℝ) : ℝ := KerrMetric.Delta M 0 r

/-- Schwarzschild Σ, from Kerr Σ with a = 0. -/
noncomputable def schwarzschildSigma (r θ : ℝ) : ℝ := KerrMetric.Sigma 0 r θ

/-- Schwarzschild outer horizon, from Kerr r+ with a = 0. -/
noncomputable def schwarzschildRPlus (M : ℝ) : ℝ := KerrMetric.rPlus M 0

/-- Schwarzschild components, from Kerr components with a = 0. -/
noncomputable def schwarzschildComponents (M : ℝ) :
    (Fin 4 → ℝ) → Fin 4 → Fin 4 → ℝ :=
  KerrMetric.kerrComponents M 0

/-- Schwarzschild Δ is r^2 - 2 M r. -/
theorem schwarzschildDelta_eq (M r : ℝ) :
    schwarzschildDelta M r = r ^ 2 - 2 * M * r := by
  unfold schwarzschildDelta KerrMetric.Delta
  ring

/-- Schwarzschild Σ is r^2. -/
theorem schwarzschildSigma_eq (r θ : ℝ) :
    schwarzschildSigma r θ = r ^ 2 := by
  simp [schwarzschildSigma, KerrMetric.Sigma]

/-- Schwarzschild outer horizon is 2 M. -/
theorem schwarzschildRPlus_eq (M : ℝ) (hM : 0 < M) :
    schwarzschildRPlus M = 2 * M := by
  unfold schwarzschildRPlus KerrMetric.rPlus
  rw [show M ^ 2 - (0 : ℝ) ^ 2 = M ^ 2 by ring]
  rw [Real.sqrt_sq (le_of_lt hM)]
  ring

/-- Schwarzschild g_tt is -(1 - 2 M / r). -/
theorem schwarzschildComponents_tt (M : ℝ) (x : Fin 4 → ℝ) :
    schwarzschildComponents M x 0 0 = -(1 - 2 * M * x 1 / (x 1) ^ 2) := by
  simp [schwarzschildComponents, KerrMetric.kerrComponents, KerrMetric.Sigma]

/-- Schwarzschild g_rr is r^2 / (r^2 - 2 M r). -/
theorem schwarzschildComponents_rr (M : ℝ) (x : Fin 4 → ℝ) :
    schwarzschildComponents M x 1 1 = (x 1) ^ 2 / ((x 1) ^ 2 - 2 * M * x 1) := by
  simp [schwarzschildComponents, KerrMetric.kerrComponents, KerrMetric.Sigma,
    KerrMetric.Delta]

/-- Schwarzschild g_θθ is r^2. -/
theorem schwarzschildComponents_theta (M : ℝ) (x : Fin 4 → ℝ) :
    schwarzschildComponents M x 2 2 = (x 1) ^ 2 := by
  simp [schwarzschildComponents, KerrMetric.kerrComponents, KerrMetric.Sigma]

/-- Schwarzschild g_φφ is r^2 sin^2 θ. -/
theorem schwarzschildComponents_phiphi (M : ℝ) (x : Fin 4 → ℝ) :
    schwarzschildComponents M x 3 3 = (x 1) ^ 2 * (Real.sin (x 2)) ^ 2 := by
  simp [schwarzschildComponents, KerrMetric.kerrComponents, KerrMetric.Sigma]

/-- Schwarzschild g_tφ is 0. -/
theorem schwarzschildComponents_tphi (M : ℝ) (x : Fin 4 → ℝ) :
    schwarzschildComponents M x 0 3 = 0 := by
  simp [schwarzschildComponents, KerrMetric.kerrComponents, KerrMetric.Sigma]

/-- Schwarzschild Δ is positive outside the horizon. -/
theorem schwarzschildDelta_pos_of_exterior {M : ℝ} (hM : 0 < M) {x : Fin 4 → ℝ}
    (hr : schwarzschildRPlus M < x 1) (hsin : Real.sin (x 2) ≠ 0) :
    0 < schwarzschildDelta M (x 1) := by
  have ha : |(0 : ℝ)| < M := by simpa using hM
  have hx : KerrMetric.IsKerrChartPoint M 0 x := ⟨hr, hsin⟩
  exact KerrMetric.delta_pos_of_chart hM ha hx

/-- Kerr wave operator, from inverse components and symbols. -/
noncomputable def kerrWaveOperator (M a : ℝ) (ψ : (Fin 4 → ℝ) → ℝ)
    (x : Fin 4 → ℝ) : ℝ :=
  ∑ μ, ∑ ν, KerrMetric.kerrInverseComponents M a x μ ν *
    (fderiv ℝ (fun y => fderiv ℝ ψ y (Pi.single ν 1)) x (Pi.single μ 1)
      - ∑ l, KerrMetric.kerrChristoffel M a x l μ ν *
          fderiv ℝ ψ x (Pi.single l 1))

/-- Kerr wave solution: ψ is C^2 and the operator kills ψ. -/
def IsKerrWaveSolution (M a : ℝ) (ψ : (Fin 4 → ℝ) → ℝ) : Prop :=
  ContDiff ℝ 2 ψ ∧ ∀ x, kerrWaveOperator M a ψ x = 0

/-- Schwarzschild wave operator, from Kerr with a = 0. -/
noncomputable def schwarzschildWaveOperator (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ)
    (x : Fin 4 → ℝ) : ℝ :=
  kerrWaveOperator M 0 ψ x

/-- Schwarzschild wave solution, from Kerr with a = 0. -/
def IsSchwarzschildWaveSolution (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ) : Prop :=
  IsKerrWaveSolution M 0 ψ

/-- Schwarzschild energy density on a t slice. -/
noncomputable def schwarzschildEnergyDensity (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ)
    (x : Fin 4 → ℝ) : ℝ :=
  (1 / 2) * ((fderiv ℝ ψ x (Pi.single 0 1)) ^ 2 / (1 - 2 * M / x 1)
    + (1 - 2 * M / x 1) * (fderiv ℝ ψ x (Pi.single 1 1)) ^ 2
    + (fderiv ℝ ψ x (Pi.single 2 1)) ^ 2 / (x 1) ^ 2
    + (fderiv ℝ ψ x (Pi.single 3 1)) ^ 2 /
        ((x 1) ^ 2 * (Real.sin (x 2)) ^ 2))

/-- The energy density is nonnegative outside the horizon. -/
theorem schwarzschildEnergyDensity_nonneg {M : ℝ} (hM : 0 < M)
    {ψ : (Fin 4 → ℝ) → ℝ} {x : Fin 4 → ℝ} (hr : 2 * M < x 1) :
    0 ≤ schwarzschildEnergyDensity M ψ x := by
  have hr0 : 0 < x 1 := by linarith
  have hf : 0 < 1 - 2 * M / x 1 := by
    rw [sub_pos, div_lt_one hr0]
    exact hr
  unfold schwarzschildEnergyDensity
  positivity

/-- Spatial region of the Schwarzschild exterior. -/
noncomputable def schwarzschildSpatialRegion (M : ℝ) : Set (ℝ × ℝ × ℝ) :=
  {p | 2 * M < p.1 ∧ 0 < p.2.1 ∧ p.2.1 < Real.pi ∧
    0 < p.2.2 ∧ p.2.2 < 2 * Real.pi}

/-- Total Schwarzschild wave energy at time t. -/
noncomputable def schwarzschildWaveEnergy (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ)
    (t : ℝ) : ℝ :=
  ∫ p in schwarzschildSpatialRegion M,
    schwarzschildEnergyDensity M ψ ![t, p.1, p.2.1, p.2.2] *
      (p.1 ^ 2 * Real.sin p.2.1)

/-- Local Schwarzschild wave energy at time t, inside radius R. -/
noncomputable def schwarzschildLocalEnergy (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ)
    (t R : ℝ) : ℝ :=
  ∫ p in {p : ℝ × ℝ × ℝ | 2 * M < p.1 ∧ p.1 ≤ R ∧ 0 < p.2.1 ∧
      p.2.1 < Real.pi ∧ 0 < p.2.2 ∧ p.2.2 < 2 * Real.pi},
    schwarzschildEnergyDensity M ψ ![t, p.1, p.2.1, p.2.2] *
      (p.1 ^ 2 * Real.sin p.2.1)

/-- Bounded energy, stated as a Prop, not proved. -/
def SchwarzschildBoundedEnergy (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ) : Prop :=
  IsSchwarzschildWaveSolution M ψ →
    ∃ C : ℝ, 0 < C ∧ ∀ t, 0 ≤ t → schwarzschildWaveEnergy M ψ t ≤ C

/-- Integrated local energy decay, stated as a Prop, not proved. -/
def SchwarzschildIntegratedLocalEnergyDecay (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ) :
    Prop :=
  IsSchwarzschildWaveSolution M ψ →
    ∃ C : ℝ, 0 < C ∧ ∀ (R T : ℝ), 2 * M < R → 0 ≤ T →
      ∫ t in Set.Icc (0 : ℝ) T, schwarzschildLocalEnergy M ψ t R
        ≤ C * schwarzschildWaveEnergy M ψ 0

/-- Price-law data: smooth field, finite energy at time zero, and compact
initial support. This is a hypothesis predicate, not a proved
characterization of the paper data class. -/
def SchwarzschildPriceLawData (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ) : Prop :=
  ContDiff ℝ 2 ψ ∧
    (∃ C : ℝ, 0 < C ∧ schwarzschildWaveEnergy M ψ 0 ≤ C) ∧
    (∃ R0 : ℝ, 2 * M < R0 ∧ ∀ x, x 0 = 0 → R0 < x 1 →
      ψ x = 0 ∧ fderiv ℝ ψ x (Pi.single 0 1) = 0)

/-- Polynomial decay, stated as a Prop, not proved.
The local energy part needs only a wave solution.
The pointwise part also needs the Price-law data hypothesis. -/
def SchwarzschildPolynomialDecay (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ) : Prop :=
  IsSchwarzschildWaveSolution M ψ →
    ∃ C R : ℝ, 0 < C ∧ 2 * M < R ∧
      (∀ t, 0 ≤ t → schwarzschildLocalEnergy M ψ t R ≤ C / (1 + t) ^ 2) ∧
      (SchwarzschildPriceLawData M ψ →
        ∀ x, 0 ≤ x 0 → 2 * M < x 1 → x 1 ≤ R →
          |ψ x| ≤ C / (1 + x 0) ^ 3)

/-- Total energy conservation, stated as a Prop, not proved. -/
def SchwarzschildTotalEnergyConserved (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ) : Prop :=
  IsSchwarzschildWaveSolution M ψ →
    ∀ t, 0 ≤ t → schwarzschildWaveEnergy M ψ t = schwarzschildWaveEnergy M ψ 0

/-- The three decay claims, joined as one Prop. -/
def SchwarzschildWaveDecay (M : ℝ) (ψ : (Fin 4 → ℝ) → ℝ) : Prop :=
  SchwarzschildBoundedEnergy M ψ ∧
    SchwarzschildIntegratedLocalEnergyDecay M ψ ∧
    SchwarzschildPolynomialDecay M ψ

/-- Polynomial decay gives its local energy part. -/
theorem polynomial_decay_local_energy_part {M : ℝ} {ψ : (Fin 4 → ℝ) → ℝ}
    (h : SchwarzschildPolynomialDecay M ψ)
    (hψ : IsSchwarzschildWaveSolution M ψ) :
    ∃ C R : ℝ, 0 < C ∧ 2 * M < R ∧
      ∀ t, 0 ≤ t → schwarzschildLocalEnergy M ψ t R ≤ C / (1 + t) ^ 2 := by
  obtain ⟨C, R, hC, hR, hE, _⟩ := h hψ
  exact ⟨C, R, hC, hR, hE⟩

/-- Polynomial decay gives its pointwise part, under the data hypothesis. -/
theorem polynomial_decay_pointwise_part {M : ℝ} {ψ : (Fin 4 → ℝ) → ℝ}
    (h : SchwarzschildPolynomialDecay M ψ)
    (hψ : IsSchwarzschildWaveSolution M ψ)
    (hData : SchwarzschildPriceLawData M ψ) :
    ∃ C R : ℝ, 0 < C ∧ 2 * M < R ∧
      ∀ x, 0 ≤ x 0 → 2 * M < x 1 → x 1 ≤ R →
        |ψ x| ≤ C / (1 + x 0) ^ 3 := by
  obtain ⟨C, R, hC, hR, _, hP⟩ := h hψ
  exact ⟨C, R, hC, hR, hP hData⟩

/-- Polynomial decay gives local bounded energy. -/
theorem polynomial_decay_implies_local_bounded_energy {M : ℝ}
    {ψ : (Fin 4 → ℝ) → ℝ}
    (h : SchwarzschildPolynomialDecay M ψ)
    (hψ : IsSchwarzschildWaveSolution M ψ) :
    ∃ C R : ℝ, 0 < C ∧ 2 * M < R ∧
      ∀ t, 0 ≤ t → schwarzschildLocalEnergy M ψ t R ≤ C := by
  obtain ⟨C, R, hC, hR, hE, _⟩ := h hψ
  refine ⟨C, R, hC, hR, fun t ht => ?_⟩
  refine le_trans (hE t ht) ?_
  exact div_le_self hC.le (one_le_pow₀ (by linarith : (1 : ℝ) ≤ 1 + t))

#print axioms schwarzschildDelta_eq
#print axioms schwarzschildSigma_eq
#print axioms schwarzschildRPlus_eq
#print axioms schwarzschildComponents_tt
#print axioms schwarzschildComponents_rr
#print axioms schwarzschildComponents_theta
#print axioms schwarzschildComponents_phiphi
#print axioms schwarzschildComponents_tphi
#print axioms schwarzschildDelta_pos_of_exterior
#print axioms schwarzschildEnergyDensity_nonneg
#print axioms polynomial_decay_local_energy_part
#print axioms polynomial_decay_pointwise_part
#print axioms polynomial_decay_implies_local_bounded_energy

end SchwarzschildWave
