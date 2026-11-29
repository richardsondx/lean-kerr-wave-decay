/-
Minkowski 1+1 energy-current identity, proved in Lean.
Unit U2, run stage2-kerr-wave-decay-2026-11-27-01.
Date: 28 Nov 2026.
Baseline: Lean 4.36.0, Mathlib v4.36.0.
Mathlib commit: fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

Conventions, repeated from the plan:
- Signature is (-, +, +, +).
- Riemann sign is R(X, Y)Z = ∇_X∇_Y Z - ∇_Y∇_X Z - ∇_[X, Y]Z.
- Coordinates are p.1 = t and p.2 = x.
- This file proves no decay theorem.

What is defined here:
- The t and x partials, from fderiv.
- The energy density e = (ψ_t^2 + ψ_x^2) / 2.
- The energy flux p = -ψ_t * ψ_x.
- The second partials ψ_tt and ψ_xx.

What is proved here:
- The pointwise identity ∂t e + ∂x p = ψ_t * (ψ_tt - ψ_xx).
- The proof assumes ψ is C^2.
- The mixed-partial step uses Mathlib symmetry of second derivatives.
- The wave equation is not used.
- The identity holds off shell.

What is not proved here:
- No decay, no bounded energy, no estimate.
- This file is a property test of the energy machinery only.
-/

import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Const
import Mathlib.Analysis.Calculus.FDeriv.CompCLM
import Mathlib.Analysis.Calculus.ContDiff.Basic

namespace MinkowskiWave

/-- The t partial of ψ at p. -/
noncomputable def minkowskiPartialT (ψ : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  fderiv ℝ ψ p (1, 0)

/-- The x partial of ψ at p. -/
noncomputable def minkowskiPartialX (ψ : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  fderiv ℝ ψ p (0, 1)

/-- The Minkowski energy density at p. -/
noncomputable def minkowskiEnergyDensity (ψ : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  ((minkowskiPartialT ψ p) ^ 2 + (minkowskiPartialX ψ p) ^ 2) / 2

/-- The Minkowski energy flux at p. -/
noncomputable def minkowskiEnergyFlux (ψ : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  - (minkowskiPartialT ψ p * minkowskiPartialX ψ p)

/-- The second t partial of ψ at p. -/
noncomputable def minkowskiPartialTT (ψ : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  fderiv ℝ (minkowskiPartialT ψ) p (1, 0)

/-- The second x partial of ψ at p. -/
noncomputable def minkowskiPartialXX (ψ : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  fderiv ℝ (minkowskiPartialX ψ) p (0, 1)

/-- The fderiv of a partial function, in a direction. -/
theorem fderiv_partial_apply {ψ : ℝ × ℝ → ℝ} {p : ℝ × ℝ}
    (hψ : ContDiff ℝ 2 ψ) (w v : ℝ × ℝ) :
    fderiv ℝ (fun q => fderiv ℝ ψ q w) p v
      = (fderiv ℝ (fderiv ℝ ψ) p v) w := by
  have hcd1 : ContDiffAt ℝ 1 (fderiv ℝ ψ) p :=
    (hψ.contDiffAt (x := p)).fderiv_right (by norm_num)
  have hd : DifferentiableAt ℝ (fderiv ℝ ψ) p := hcd1.differentiableAt one_ne_zero
  have h1 : HasFDerivAt (fderiv ℝ ψ) (fderiv ℝ (fderiv ℝ ψ) p) p :=
    hd.hasFDerivAt
  have h2 := ((ContinuousLinearMap.apply ℝ ℝ) w).hasFDerivAt
    (x := fderiv ℝ ψ p)
  have h3 := HasFDerivAt.comp p h2 h1
  have h4 := congrArg (fun L : (ℝ × ℝ) →L[ℝ] ℝ => L v) h3.fderiv
  exact h4

/-- A partial function has a derivative, from the second derivative. -/
theorem hasFDerivAt_partial {ψ : ℝ × ℝ → ℝ} {p : ℝ × ℝ}
    (hψ : ContDiff ℝ 2 ψ) (w : ℝ × ℝ) :
    HasFDerivAt (fun q => fderiv ℝ ψ q w)
      ((fderiv ℝ (fderiv ℝ ψ) p).flip w) p := by
  have hcd1 : ContDiffAt ℝ 1 (fderiv ℝ ψ) p :=
    (hψ.contDiffAt (x := p)).fderiv_right (by norm_num)
  have hd : DifferentiableAt ℝ (fderiv ℝ ψ) p := hcd1.differentiableAt one_ne_zero
  have h := hd.hasFDerivAt.clm_apply (hasFDerivAt_const w p)
  simpa using h

/-- Mixed partials agree for C^2 ψ. -/
theorem minkowski_mixed_partial {ψ : ℝ × ℝ → ℝ} {p : ℝ × ℝ}
    (hψ : ContDiff ℝ 2 ψ) :
    fderiv ℝ (minkowskiPartialX ψ) p (1, 0)
      = fderiv ℝ (minkowskiPartialT ψ) p (0, 1) := by
  show fderiv ℝ (fun q => fderiv ℝ ψ q (0, 1)) p (1, 0)
      = fderiv ℝ (fun q => fderiv ℝ ψ q (1, 0)) p (0, 1)
  rw [fderiv_partial_apply hψ (0, 1) (1, 0),
    fderiv_partial_apply hψ (1, 0) (0, 1)]
  exact ((hψ.contDiffAt (x := p)).isSymmSndFDerivAt (by simp)).eq (1, 0) (0, 1)

/-- The t derivative of the energy density. -/
theorem fderiv_energyDensity_t {ψ : ℝ × ℝ → ℝ} {p : ℝ × ℝ}
    (hψ : ContDiff ℝ 2 ψ) :
    fderiv ℝ (minkowskiEnergyDensity ψ) p (1, 0)
      = minkowskiPartialT ψ p * minkowskiPartialTT ψ p
        + minkowskiPartialX ψ p * fderiv ℝ (minkowskiPartialX ψ) p (1, 0) := by
  have hAT := hasFDerivAt_partial (p := p) hψ (1, 0)
  have hAX := hasFDerivAt_partial (p := p) hψ (0, 1)
  have hT2 := hAT.pow 2
  have hX2 := hAX.pow 2
  have hSum : HasFDerivAt
      (fun q => (minkowskiPartialT ψ q) ^ 2 + (minkowskiPartialX ψ q) ^ 2)
      (((2 • minkowskiPartialT ψ p ^ (2 - 1)) •
          ((fderiv ℝ (fderiv ℝ ψ) p).flip (1, 0)))
        + ((2 • minkowskiPartialX ψ p ^ (2 - 1)) •
          ((fderiv ℝ (fderiv ℝ ψ) p).flip (0, 1)))) p :=
    hT2.add hX2
  have hdef : minkowskiEnergyDensity ψ
      = fun q => (1 / 2 : ℝ) * ((minkowskiPartialT ψ q) ^ 2
          + (minkowskiPartialX ψ q) ^ 2) := by
    funext q
    simp only [minkowskiEnergyDensity]
    ring
  have hE := hSum.const_mul (1 / 2 : ℝ)
  rw [hdef, hE.fderiv]
  simp only [smul_apply, add_apply,
    ContinuousLinearMap.flip_apply, smul_eq_mul, nsmul_eq_mul,
    Nat.reduceSub, pow_one]
  rw [← fderiv_partial_apply hψ (1, 0) (1, 0),
    ← fderiv_partial_apply hψ (0, 1) (1, 0)]
  rw [show fderiv ℝ (fun q => fderiv ℝ ψ q (1, 0)) p (1, 0)
      = minkowskiPartialTT ψ p from rfl]
  rw [show fderiv ℝ (fun q => fderiv ℝ ψ q (0, 1)) p (1, 0)
      = fderiv ℝ (minkowskiPartialX ψ) p (1, 0) from rfl]
  ring

/-- The x derivative of the energy flux. -/
theorem fderiv_energyFlux_x {ψ : ℝ × ℝ → ℝ} {p : ℝ × ℝ}
    (hψ : ContDiff ℝ 2 ψ) :
    fderiv ℝ (minkowskiEnergyFlux ψ) p (0, 1)
      = -(minkowskiPartialT ψ p * minkowskiPartialXX ψ p
          + minkowskiPartialX ψ p * fderiv ℝ (minkowskiPartialT ψ) p (0, 1)) := by
  have hAT := hasFDerivAt_partial (p := p) hψ (1, 0)
  have hAX := hasFDerivAt_partial (p := p) hψ (0, 1)
  have hProd : HasFDerivAt (fun q => minkowskiPartialT ψ q * minkowskiPartialX ψ q)
      ((minkowskiPartialT ψ p) • ((fderiv ℝ (fderiv ℝ ψ) p).flip (0, 1))
        + (minkowskiPartialX ψ p) • ((fderiv ℝ (fderiv ℝ ψ) p).flip (1, 0))) p :=
    hAT.mul hAX
  have hF := hProd.neg
  show fderiv ℝ (-(fun q => minkowskiPartialT ψ q * minkowskiPartialX ψ q))
      p (0, 1) = _
  rw [hF.fderiv]
  simp only [neg_apply, add_apply,
    smul_apply, ContinuousLinearMap.flip_apply, smul_eq_mul]
  rw [← fderiv_partial_apply hψ (0, 1) (0, 1),
    ← fderiv_partial_apply hψ (1, 0) (0, 1)]
  rw [show fderiv ℝ (fun q => fderiv ℝ ψ q (0, 1)) p (0, 1)
      = minkowskiPartialXX ψ p from rfl]
  rw [show fderiv ℝ (fun q => fderiv ℝ ψ q (1, 0)) p (0, 1)
      = fderiv ℝ (minkowskiPartialT ψ) p (0, 1) from rfl]

/-- The Minkowski energy-current identity, for C^2 ψ. -/
theorem minkowski_energy_current_identity {ψ : ℝ × ℝ → ℝ} {p : ℝ × ℝ}
    (hψ : ContDiff ℝ 2 ψ) :
    fderiv ℝ (minkowskiEnergyDensity ψ) p (1, 0)
      + fderiv ℝ (minkowskiEnergyFlux ψ) p (0, 1)
      = minkowskiPartialT ψ p * (minkowskiPartialTT ψ p - minkowskiPartialXX ψ p) := by
  rw [fderiv_energyDensity_t hψ, fderiv_energyFlux_x hψ,
    minkowski_mixed_partial hψ]
  ring

#print axioms fderiv_partial_apply
#print axioms hasFDerivAt_partial
#print axioms minkowski_mixed_partial
#print axioms fderiv_energyDensity_t
#print axioms fderiv_energyFlux_x
#print axioms minkowski_energy_current_identity

end MinkowskiWave
