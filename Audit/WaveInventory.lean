/-
Wave inventory for linear wave decay on Kerr and Schwarzschild.
Unit U1, run stage2-kerr-wave-decay-2026-11-27-01.
Baseline: Lean 4.36.0, Mathlib v4.36.0.
Commit: fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
Signature: (-, +, +, +).
This file states no theorem and proves nothing.
Live #check lines mark items that exist.
Commented #check lines mark items that do not exist.
Each commented line carries a one-line reason.
-/

import Mathlib.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita
import Mathlib.Geometry.Manifold.Riemannian.Basic
import Mathlib.Topology.VectorBundle.Riemannian
import Mathlib.Analysis.Distribution.Sobolev
import Mathlib.Analysis.FunctionalSpaces.BesselPotentialSpace
import Mathlib.Analysis.FunctionalSpaces.SobolevInequality
import Mathlib.Analysis.InnerProductSpace.LaxMilgram
import Mathlib.Analysis.Distribution.TemperedDistribution
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import PseudoRiemannian.Metric
import PseudoRiemannian.LeviCivita
import PseudoRiemannian.KerrMetric

/-! ## Geometry API, present in Mathlib v4.36.0 -/

#check @CovariantDerivative
#check @CovariantDerivative.IsLeviCivitaConnection
#check @CovariantDerivative.leviCivitaConnection
#check @CovariantDerivative.IsLeviCivitaConnection.uniqueness
#check @CovariantDerivative.IsLeviCivitaConnection.apply_eq
#check @Bundle.RiemannianBundle
#check @IsContMDiffRiemannianBundle
#check @IsRiemannianManifold

/-! ## Sobolev and Fourier API, present in Mathlib v4.36.0 -/

#check @TemperedDistribution.besselPotential
#check @TemperedDistribution.MemSobolev
#check @BesselPotentialSpace
#check @MeasureTheory.eLpNorm_le_eLpNorm_fderiv
#check @TemperedDistribution.fourier_apply

/-! ## Functional analysis and ODE API, present in Mathlib v4.36.0 -/

#check @IsCoercive.continuousLinearEquivOfBilin
#check @IsPicardLindelof
#check @IsPicardLindelof.exists_eq_forall_mem_Icc_eq_picard
#check @gronwallBound
#check @le_gronwallBound_of_liminf_deriv_right_le
#check @norm_le_gronwallBound_of_norm_deriv_right_le

/-! ## Phase 1 API, present in the local Phase 1 project -/

#check @PseudoRiemannianMetric
#check @minkowskiMetric
#check @ChristoffelSymbols
#check @KerrMetric.Delta
#check @KerrMetric.Sigma
#check @KerrMetric.rPlus
#check @KerrMetric.kerrComponents
#check @KerrMetric.kerrInverseComponents
#check @KerrMetric.kerrChristoffel

/-! ## Absent items, each with a one-line reason -/

-- #check @ChristoffelSymbol
-- Reason: git grep finds zero hits for Christoffel in the Mathlib v4.36.0 tree.
-- #check @LeviCivitaConnection
-- Reason: Mathlib spells it lowercase, CovariantDerivative.leviCivitaConnection, line 359.
-- #check @SobolevInequality
-- Reason: no theorem carries this name; the content lives as eLpNorm lemmas.
-- #check @Strichartz
-- Reason: git grep finds zero hits for Strichartz in the Mathlib v4.36.0 tree.
-- #check @Morawetz
-- Reason: git grep finds zero hits for Morawetz in the Mathlib v4.36.0 tree.
-- #check @WaveEquation
-- Reason: git grep finds zero hits for "wave equation" in the Mathlib v4.36.0 tree.
-- #check @SchwarzschildMetric
-- Reason: git grep finds zero hits for Schwarzschild in the Mathlib v4.36.0 tree.
-- #check @Rellich
-- Reason: git grep finds zero hits for Rellich in the Mathlib v4.36.0 tree.
-- #check @SobolevEmbedding
-- Reason: git grep finds zero hits for SobolevEmbedding in the Mathlib v4.36.0 tree.
-- #check @WeightedSobolev
-- Reason: git grep finds zero hits for WeightedSobolev in the Mathlib v4.36.0 tree.
