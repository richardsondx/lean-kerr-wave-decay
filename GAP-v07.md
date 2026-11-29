# Gap map, linear wave decay on Kerr and Schwarzschild, v07

- Date: 28 Nov 2026.
- Run: stage2-kerr-wave-decay-2026-11-27-01.
- Unit: Fix Cycle 6, attempt 1 of 1.
- Baseline: Lean 4.36.0, Mathlib v4.36.0.
- Mathlib commit: fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
- This file is v07.
- It supersedes GAP-v06.md, called v06 here.
- It is a full copy of GAP-v06.md, with corrections below.
- It does not edit GAP-v06.md in place.
- What changed in v07: Fix Cycle 6 restores Metric.olean per-file, log rebuild-metric-v07.log.
- What changed in v07: the v07 compile log is compile-v07.log in the run folder.
- What changed in v07: Unblocks lines now point at Wave/DecayStatement-v07.lean.
- What changed in v07: line numbers moved by 12 because the v07 header is longer.
- What changed in v07: no prior gap drops, no rate changes, no Kerr Prop added.
- Re-check 3 found the DRSR pointwise rate wrong.
- The v04 rate τ^-1 has no literal match in Corollary 3.1.
- This file corrects the rate to τ^{-3/2+δ} for bounded r.
- This file adds G24 for the Hintz source check.
- This file proves no decay theorem.
- This file lists gaps only.
- Each entry is one gap.
- Each entry is a vertical list.
- Each entry names a paper source, a Lean status, an owner, and a next step.
- Each entry ends Queued or Accepted.
- Nothing here counts as done unless U1 or U2 proved it.

## What changed in v04

- The U5 verdict blocks the v03 Kerr extension.
- That extension claimed t^-3 for every C^2 Kerr solution.
- It stated no Kerr data hypothesis.
- It cited no Kerr paper source for t^-3.
- Wave/DecayStatement-v04.lean deletes the Kerr Prop entirely.
- Grep KerrWaveDecayExtension on the v04 file returns zero hits.
- Kerr decay is a Queued gap only in v04.
- DRSR 2016 gives hyperboloidal energy decay τ^-2 on Kerr.
- DRSR 2016 gives pointwise decay τ^{-3/2+δ} for bounded r on Kerr.
- DRSR 2016 does not give constant-t t^-3 on Kerr.
- G7, G14, G21, and G22 now state Kerr decay as a Queued gap only.
- G23 is a new gap for the hyperboloidal foliation definition.
- G19 gains an active-voice Lean-status line.
- Unblocks lines now point at Wave/DecayStatement-v07.lean.
- Line numbers moved because the v04 header is longer.
- All 22 prior gaps stay in the list.
- No prior gap drops silently in v04.

## What changed in v03

- The re-check of Fix Cycle 1 found three live issues.
- The v02 t^-3 Prop stated no data hypothesis.
- Wave/DecayStatement-v03.lean adds SchwarzschildPriceLawData.
- The pointwise part of the decay Prop now needs that hypothesis.
- The local energy part keeps its v02 form.
- The v02 t^-3 attribution is corrected in v03.
- Donninger, Schlag, and Soffer now carry the t^-3 upper bound.
- Their paper is arXiv:0911.3179, Theorem 1.1.
- The Dafermos and Rodnianski upper-bound paper is now scoped.
- Web search confirmed its paper number, but its setting differs.
- G21 gains a paper source in v03.
- G22 is a new gap.
- G22 tracks the data hypothesis characterization.
- Unblocks lines now point at Wave/DecayStatement-v03.lean.
- Line numbers moved because the v03 header and predicate are longer.

## What changed in v02

- The v01 total-energy decay claim was false.
- Total energy on constant-t slices is conserved.
- The vector ∂t is Killing on the Schwarzschild exterior.
- Astra and Neon reviews in U4 found this error.
- Wave/DecayStatement-v02.lean corrects the claim.
- Polynomial decay now bounds local energy, not total energy.
- A new Prop states total energy conservation.
- That Prop is a statement, not a proof.
- The Kerr extension now states a pointwise bound only.
- Kerr energy decay is deferred to gap G7.
- G8, G9, G10, G11, and G19 each gain a paper source.
- G16 moves to the Build notes section below.
- G16 is an environment fact, not work that remains.
- G20 and G21 are new gaps.
- G20 covers the total energy conservation proof.
- G21 covers the concordance for each decay Prop.

## What U1 and U2 already proved

- U1 confirmed 28 items present: 19 in Mathlib and 9 in Phase 1.
- U1 confirmed 11 items absent in Mathlib and 3 items in satellite repos.
- U2 proved 13 theorems in Wave/DecayStatement.lean.
- U2 proved 6 theorems in Wave/MinkowskiEnergy.lean.
- U2 stated 3 decay claims as Props, not as proved theorems.
- U2 records only propext, Classical.choice, and Quot.sound as axioms.
- The 3 decay claims are bounded energy, integrated local energy decay, and polynomial decay.
- No decay claim in this run is proved.
- Fix Cycle 2 proved 13 theorems in Wave/DecayStatement-v03.lean.
- The v03 count is 13, the same count as v02.
- The v03 theorems use the corrected data-hypothesis statements.
- The v03 file adds one new statement predicate.
- That predicate is SchwarzschildPriceLawData.
- The v02 file adds one new statement Prop.
- That Prop is SchwarzschildTotalEnergyConserved.
- Fix Cycle 3 proved 13 theorems in Wave/DecayStatement-v04.lean.
- The v04 count is 13, the same count as v03.
- The v04 file deletes the Kerr extension Prop.
- No Kerr decay Prop exists in the v04 file.

## Scope limit

- The full Kerr decay proof needs microlocal b-analysis and Nash-Moser.
- Those tools sit outside this run.
- This run states decay and maps gaps only.
- The plan Phase 5 says the full proof needs 5 to 10 person-years.
- That range is a guess, and it sits outside this run.

## G1: Morawetz estimate

- Name: Morawetz estimate.
- What it is: It bounds a spacetime integral of the solution with a positive weight.
- Paper source: Dafermos and Rodnianski, 2000s to 2010s, per report section 3.19.
- Paper note: The original Morawetz year is uncertain in the sources checked.
- Unblocks: `SchwarzschildIntegratedLocalEnergyDecay`, Wave/DecayStatement-v07.lean, line 366.
- Lean status: Absent in Mathlib. Git grep finds zero hits for Morawetz.
- Owner: Unassigned.
- Next step: State the estimate as a Prop over Schwarzschild data first.
- Status: Queued.

## G2: Redshift estimate

- Name: Redshift estimate.
- What it is: It controls derivatives at the horizon with a redshift gain.
- Paper source: Dafermos, Holzegel, and Rodnianski, 2016, per report section 3.2.
- Unblocks: `SchwarzschildBoundedEnergy`, Wave/DecayStatement-v07.lean, line 361.
- Lean status: Absent in Mathlib. Git grep finds zero hits for redshift.
- Owner: Unassigned.
- Next step: Define the redshift vector field near the horizon first.
- Status: Queued.

## G3: Trapping at the photon sphere

- Name: Trapping at the photon sphere.
- What it is: It handles the loss of derivatives at trapped null geodesics.
- Paper source: Giorgi, Klainerman, and Szeftel, 2022, per report section 3.3.
- Unblocks: `SchwarzschildIntegratedLocalEnergyDecay`, Wave/DecayStatement-v07.lean, line 366.
- Lean status: Absent in Mathlib. Git grep finds zero hits for photon sphere.
- Owner: Unassigned.
- Next step: State the trapped set as a predicate on null geodesics first.
- Status: Queued.

## G4: r^p weighted energy estimates

- Name: r^p weighted energy estimates.
- What it is: They weight the energy by powers of r to gain decay at infinity.
- Paper source: Dafermos and Rodnianski, year uncertain in the sources checked.
- Paper note: The plan names r^p estimates in its hardest-missing list.
- Unblocks: `SchwarzschildPolynomialDecay`, Wave/DecayStatement-v07.lean, line 385.
- Lean status: Absent in Mathlib. The report section 2b lists no wave energy estimates on manifolds.
- Owner: Unassigned.
- Next step: Prove the r^p hierarchy on Minkowski space first.
- Status: Queued.

## G5: Vector-field method

- Name: Vector-field method.
- What it is: It builds energy currents from vector fields and their deformation tensors.
- Paper source: Klainerman, year uncertain in the sources checked.
- Paper note: The report section 2b names the vector-field method as missing.
- Unblocks: Proof of `SchwarzschildBoundedEnergy`, Wave/DecayStatement-v07.lean, line 361.
- Lean status: Absent in Mathlib. Git grep finds zero hits for vector field method.
- Owner: Unassigned.
- Next step: Formalise the deformation tensor for a chosen multiplier first.
- Status: Queued.

## G6: Integrated local energy decay proof

- Name: Integrated local energy decay proof.
- What it is: It proves the time integral of local energy stays bounded by initial energy.
- Paper source: Dafermos, Rodnianski, and Shlapentokh-Rothman, year uncertain in the sources checked.
- Unblocks: `SchwarzschildIntegratedLocalEnergyDecay`, Wave/DecayStatement-v07.lean, line 366.
- Lean status: Stated as Prop. The file states it and proves nothing about it.
- Owner: Unassigned.
- Next step: Prove Morawetz, redshift, and trapping first, then combine them.
- Status: Queued.

## G7: Kerr energy definition

- Name: Kerr energy definition.
- What it is: It defines a finite energy for waves on Kerr from a timelike vector field.
- Paper source: Dafermos, Rodnianski, and Shlapentokh-Rothman, 2016.
- Paper note: DRSR 2016 is Ann. Math. 183 (2016) 787-913, arXiv:1402.7034.
- Paper note: DRSR 2016 gives hyperboloidal energy decay τ^-2 on Kerr.
- Paper note: DRSR 2016 gives pointwise decay τ^{-3/2+δ} for bounded r on Kerr.
- Paper note: Kerr decay is a Queued gap only in v04.
- Paper note: No Kerr decay Prop exists in Wave/DecayStatement-v07.lean.
- Unblocks: Kerr decay, Queued gap only, no Prop in Wave/DecayStatement-v07.lean.
- Lean status: Absent in Phase 1. The file takes no Kerr energy parameter now.
- Owner: Unassigned.
- Next step: Define the Kerr energy from the Kerr metric and a multiplier first.
- Status: Queued.

## G8: Energy finiteness for the defined integral

- Name: Energy finiteness for the defined integral.
- What it is: It proves the defined energy integral is finite for finite-energy data.
- Paper source: Choquet-Bruhat, Christodoulou, and Francaviglia, 1979.
- Paper note: The paper proves existence in spaces of finite-energy solutions.
- Paper title: On the wave equation in curved spacetime.
- Journal: Annales de l'Institut Henri Poincaré, section A, volume 31, pages 399 to 414.
- Unblocks: `schwarzschildWaveEnergy`, Wave/DecayStatement-v07.lean, line 346.
- Lean status: Absent in Phase 1. The file defines the integral and proves no finiteness.
- Owner: Unassigned.
- Next step: Prove integrability of the density over the exterior region first.
- Status: Queued.

## G9: Wave operator equals textbook d'Alembertian

- Name: Wave operator equals textbook d'Alembertian.
- What it is: It proves the defined operator equals the divergence-form d'Alembertian.
- Paper source: Moschidis, 2015.
- Paper note: The paper states the divergence form with the metric volume factor.
- Paper title: The r^p-weighted energy method of Dafermos and Rodnianski.
- Paper id: arXiv 1509.08489.
- Unblocks: `kerrWaveOperator`, Wave/DecayStatement-v07.lean, line 300.
- Lean status: Absent in Phase 1. The file defines the operator and proves no equality.
- Owner: Unassigned.
- Next step: State the divergence form with the metric volume factor first.
- Status: Queued.

## G10: Sobolev spaces on the Schwarzschild exterior

- Name: Sobolev spaces on the Schwarzschild exterior.
- What it is: They give the function spaces for finite-energy data on the exterior.
- Paper source: Hebey, 1996.
- Paper note: The book covers Sobolev spaces on complete noncompact manifolds.
- Book title: Sobolev Spaces on Riemannian Manifolds.
- Book series: Springer Lecture Notes in Mathematics, volume 1635.
- Unblocks: `IsSchwarzschildWaveSolution`, Wave/DecayStatement-v07.lean, line 317.
- Lean status: Absent in Mathlib. The report section 2b lists no W^{k,p} on manifolds.
- Lean note: Mathlib holds Bessel-potential Sobolev spaces on flat space only.
- Owner: Unassigned.
- Next step: Define W^{k,p} on domains by weak derivatives first.
- Status: Queued.

## G11: Weighted Sobolev spaces

- Name: Weighted Sobolev spaces.
- What it is: They weight norms by powers of r at infinity and at the horizon.
- Paper source: Bartnik, 1986.
- Paper note: The paper surveys elliptic operators on weighted Sobolev spaces.
- Paper title: The mass of an asymptotically flat manifold.
- Journal: Communications on Pure and Applied Mathematics, volume 39, pages 661 to 693.
- Unblocks: `SchwarzschildPolynomialDecay`, Wave/DecayStatement-v07.lean, line 385.
- Lean status: Absent in Mathlib. U1 git grep finds zero hits for WeightedSobolev.
- Owner: Unassigned.
- Next step: Define weighted spaces on flat space before the curved case.
- Status: Queued.

## G12: Strichartz on curved backgrounds

- Name: Strichartz on curved backgrounds.
- What it is: It gives dispersive space-time bounds for waves on curved backgrounds.
- Paper source: Keel and Tao, year uncertain in the sources checked.
- Paper note: Tau Ceti proves flat-space Strichartz only, per report section 1.3.
- Unblocks: `SchwarzschildPolynomialDecay`, Wave/DecayStatement-v07.lean, line 385.
- Lean status: Absent in Mathlib. Git grep finds zero hits for Strichartz.
- Owner: Unassigned.
- Next step: Port the flat-space estimate before the curved case.
- Status: Queued.

## G13: Teukolsky equation

- Name: Teukolsky equation.
- What it is: It decouples Kerr perturbations into one master wave equation.
- Paper source: Whiting, 1989, per report section 3.20.
- Paper note: The Teukolsky equation year is uncertain in the sources checked.
- Paper note: Kerr decay is a Queued gap only in v04.
- Paper note: No Kerr decay Prop exists in Wave/DecayStatement-v07.lean.
- Unblocks: Kerr decay, Queued gap only, no Prop in Wave/DecayStatement-v07.lean.
- Lean status: Absent in Mathlib. Git grep finds zero hits for Teukolsky.
- Owner: Unassigned.
- Next step: State the separated radial and angular equations first.
- Status: Queued.

## G14: Superradiance control for Kerr

- Name: Superradiance control for Kerr.
- What it is: It bounds the energy gain from waves that extract spin energy.
- Paper source: Giorgi, Klainerman, and Szeftel, 2022, per report section 3.3.
- Paper note: Kerr decay is a Queued gap only in v04.
- Paper note: No Kerr decay Prop exists in Wave/DecayStatement-v07.lean.
- Unblocks: Kerr decay, Queued gap only, no Prop in Wave/DecayStatement-v07.lean.
- Lean status: Absent in Mathlib. Git grep finds zero hits for superradiance.
- Owner: Unassigned.
- Next step: State the superradiant frequency range as a predicate first.
- Status: Queued.

## G15: Regge-Wheeler equation

- Name: Regge-Wheeler equation.
- What it is: It reduces Schwarzschild waves to a one-dimensional wave with a potential.
- Paper source: Dafermos, Holzegel, and Rodnianski, 2016, per report section 3.2.
- Paper note: The original Regge-Wheeler year is uncertain in the sources checked.
- Unblocks: `SchwarzschildBoundedEnergy`, Wave/DecayStatement-v07.lean, line 361.
- Lean status: Absent in Mathlib. Git grep finds zero hits for Regge-Wheeler.
- Owner: Unassigned.
- Next step: Derive the tortoise coordinate and the potential first.
- Status: Queued.

## G17: Bounded energy proof

- Name: Bounded energy proof.
- What it is: It proves energy stays bounded by initial energy for all time.
- Paper source: Dafermos, Rodnianski, and Shlapentokh-Rothman, year uncertain in the sources checked.
- Unblocks: `SchwarzschildBoundedEnergy`, Wave/DecayStatement-v07.lean, line 361.
- Lean status: Stated as Prop. The file states it and proves nothing about it.
- Owner: Unassigned.
- Next step: Prove the energy identity on Schwarzschild, then bound the flux terms.
- Status: Queued.

## G18: Polynomial decay proof

- Name: Polynomial decay proof.
- What it is: It proves local energy decays like C over one plus t squared.
- Paper source: Rodnianski, year uncertain in the sources checked.
- Paper note: The report section 3.19 states t^-3 decay for a scalar field.
- Paper note: The v01 total-energy form of this gap was false.
- Paper note: The v02 form bounds local energy only.
- Paper note: The v03 form adds a data hypothesis for the pointwise part.
- Paper note: The t^-3 upper bound now cites Donninger, Schlag, and Soffer, arXiv:0911.3179.
- Unblocks: `SchwarzschildPolynomialDecay`, Wave/DecayStatement-v07.lean, line 385.
- Lean status: Stated as Prop. The file states it and proves nothing about it.
- Owner: Unassigned.
- Next step: Prove the r^p hierarchy and integrated decay first, then combine them.
- Status: Queued.

## G19: Schwarzschild energy-current identity

- Name: Schwarzschild energy-current identity.
- What it is: It extends the proved Minkowski identity to the Schwarzschild background.
- Paper source: Dafermos and Rodnianski, 2009.
- Paper note: The paper uses an integral energy identity and bounds the energy flux.
- Paper title: The red-shift effect and radiation decay on black hole spacetimes.
- Journal: Communications on Pure and Applied Mathematics, volume 62, pages 859 to 919.
- Unblocks: Proof of `SchwarzschildBoundedEnergy`, Wave/DecayStatement-v07.lean, line 361.
- Lean status: Proved on Minkowski only. Wave/MinkowskiEnergy.lean, line 166, proves minkowski_energy_current_identity.
- Owner: Unassigned.
- Next step: Repeat the Minkowski proof with the Schwarzschild metric factor.
- Status: Queued.

## G20: Total energy conservation proof

- Name: Total energy conservation proof.
- What it is: It proves total energy on constant-t slices equals initial total energy.
- Paper source: Dafermos and Rodnianski, 2009.
- Paper note: The paper bounds the energy flux and uses an integral energy identity.
- Paper title: The red-shift effect and radiation decay on black hole spacetimes.
- Journal: Communications on Pure and Applied Mathematics, volume 62, pages 859 to 919.
- Unblocks: `SchwarzschildTotalEnergyConserved`, Wave/DecayStatement-v07.lean, line 394.
- Lean status: Stated as Prop. The file states it and proves nothing about it.
- Owner: Unassigned.
- Next step: Prove it from the Killing field and the divergence theorem.
- Status: Queued.

## G21: Concordance for each decay Prop

- Name: Concordance for each decay Prop.
- What it is: It maps each decay Prop to its exact paper theorem.
- Paper source: Dafermos, Rodnianski, and Shlapentokh-Rothman, 2016.
- Paper note: DRSR 2016 is Ann. Math. 183 (2016) 787-913, arXiv:1402.7034.
- Paper note: DRSR 2016 gives hyperboloidal energy decay τ^-2.
- Paper source: Donninger, Schlag, and Soffer, arXiv:0911.3179, Theorem 1.1.
- Paper note: That paper proves sharp pointwise t^-3 decay for scalar waves.
- Paper note: G21 is a statement check, not a paper result.
- Paper note: The papers above are the theorems the concordance maps.
- Paper note: No paper proves a concordance task by itself.
- Paper note: Kerr decay is a Queued gap only in v04.
- Paper note: No Kerr decay Prop exists in Wave/DecayStatement-v07.lean.
- Paper note: The concordance maps Schwarzschild Props only in v04.
- Paper note: Kerr mapping waits for the G23 foliation definition.
- Unblocks: `SchwarzschildWaveDecay`, Wave/DecayStatement-v07.lean, line 399.
- Lean status: Absent in this run. No concordance file exists yet.
- Owner: Unassigned.
- Next step: Map each Prop to the exact paper theorem, data norm, foliation, flux, region, and quantifier order.
- Status: Queued.

## G22: Data hypothesis characterization

- Name: Data hypothesis characterization.
- What it is: It states the exact data class the paper theorems assume.
- Paper source: Donninger, Schlag, and Soffer, arXiv:0911.3179, Theorem 1.1.
- Paper note: Theorem 1.1 bounds t^-3 by weighted norms on the data.
- Paper note: Those norms weight derivatives of the initial data by powers of r.
- Paper source: Angelopoulos, Aretakis, and Gajic, arXiv:1612.01566.
- Paper note: That paper assumes smooth, compactly supported initial data.
- Paper note: The v03 predicate names smoothness, finite energy, and compact support.
- Paper note: The v03 predicate does not prove it matches the paper class.
- Paper note: Kerr decay is a Queued gap only in v04.
- Paper note: No Kerr decay Prop exists in Wave/DecayStatement-v07.lean.
- Paper note: No Kerr t^-3 paper source appears in the record.
- Paper note: The v04 predicate names no Kerr data class.
- Unblocks: `SchwarzschildPriceLawData`, Wave/DecayStatement-v07.lean, line 376.
- Lean status: Stated as a hypothesis predicate. The file states it and proves no match.
- Owner: Unassigned.
- Next step: State the exact data class the paper theorems assume, with its norms and weights.
- Status: Queued.

## G23: Hyperboloidal foliation definition for Kerr

- Name: Hyperboloidal foliation definition for Kerr.
- What it is: It defines hyperboloidal slices on Kerr for decay statements.
- Paper source: Dafermos, Rodnianski, and Shlapentokh-Rothman, 2016.
- Paper note: DRSR 2016 is Ann. Math. 183 (2016) 787-913, arXiv:1402.7034.
- Paper note: DRSR 2016 gives hyperboloidal energy decay τ^-2 on Kerr.
- Paper note: DRSR 2016 gives pointwise decay τ^{-3/2+δ} for bounded r on Kerr.
- Unblocks: Kerr decay, Queued gap only, no Prop in Wave/DecayStatement-v07.lean.
- Lean status: Absent in this run. No hyperboloidal definition exists yet.
- Owner: Unassigned.
- Next step: Define hyperboloidal slices from DRSR 2016.
- Status: Queued.

## G24: Hintz Kerr t^-3 source verification

- Name: Hintz Kerr t^-3 source verification.
- What it is: It verifies the theorem number and data class in Hintz, arXiv:2004.01664, for t^-3 decay on subextremal Kerr.
- Paper source: Peter Hintz, arXiv:2004.01664, Communications in Mathematical Physics, 2021.
- Paper note: The abstract gives φ(t,x) = c t^-3 + O(t^-4+) for bounded |x| on subextremal Kerr.
- Paper note: The abstract names no theorem number.
- Paper note: The theorem number stays unverified in this run.
- Unblocks: A sourced Kerr t^-3 Prop in a future cycle.
- Lean status: Absent in this run. No Kerr decay Prop exists in Wave/DecayStatement-v07.lean.
- Owner: Unassigned.
- Next step: Verify the theorem number in arXiv:2004.01664 and check its data class.
- Status: Queued.

## Build notes

- This section holds environment facts, not work that remains.
- No item here counts as a gap.
- No item here ends Queued or Accepted.

### B1: Partial Mathlib build fact, Bochner import

- Name: Partial Mathlib build fact, Bochner import.
- What it is: It records that the Bochner module has no top-level olean in lean-phase1.
- Paper source: Not applicable; this is a build fact, not a paper result.
- Unblocks: `schwarzschildWaveEnergy`, Wave/DecayStatement-v07.lean, line 346.
- Lean status: Partial build. `Bochner.Basic` has an olean, and the top-level `Bochner` does not.
- Owner: Unassigned.
- Next step: Keep importing `Mathlib.MeasureTheory.Integral.Bochner.Basic` directly.
- Status: Build note.
- Note: This was G16 in GAP.md.
- Note: G16 moved here in v02.
- Note: The U4 checker found no user acceptance for G16.
- Note: A build fact is not a gap, so it leaves the gap list.

### B2: Missing Metric.olean build fact

- Name: Missing Metric.olean build fact.
- What it is: It records that PseudoRiemannian/Metric.olean is absent from the Phase 1 build tree.
- Paper source: Not applicable; this is a build fact, not a paper result.
- Unblocks: Wave/DecayStatement-v07.lean, line 221, which imports PseudoRiemannian.KerrMetric.
- Lean status: Missing artifact. Metric.lean source exists. Metric.trace exists, dated 09:39 UTC. KerrMetric.olean and LeviCivita.olean exist.
- Owner: Fix worker, Fix Cycle 6.
- Next step: Fix Cycle 6 restores PseudoRiemannian.Metric per-file, no flock lock, no whole-project build, log rebuild-metric-v07.log. Compile v07 only after ls shows Metric.olean on disk.
- Status: Build note.
- Note: Verdict-v05 rules R1, R5, and R12 fail on this missing artifact and on the false GAP-v05 compile claim.
- Note: The fix-log-cycle4 claim that Lean needs no Metric.olean is false. Three v05 compiles falsify it.

## Counts by status

- Total gaps: 23.
- Queued: 23.
- Accepted: 0.
- Fixed: 0.
- Build notes: 2.
- The build notes are B1 and B2, not gaps.
- G16 left the gap list in v02.
- G20 and G21 joined the gap list in v02.
- G22 joined the gap list in v03.
- G23 joined the gap list in v04.
- G24 joined the gap list in v05.
- All 22 prior gaps stay in the list.

## Paper sources not confirmed

- G1: the original Morawetz year is uncertain.
- G4: the r^p year is uncertain.
- G5: the Klainerman year is uncertain.
- G6: the Dafermos, Rodnianski, and Shlapentokh-Rothman year is uncertain.
- G7: the Dafermos, Rodnianski, and Shlapentokh-Rothman year is uncertain.
- G12: the Keel and Tao year is uncertain.
- G13: the Teukolsky equation year is uncertain.
- G15: the original Regge-Wheeler year is uncertain.
- G17: the Dafermos, Rodnianski, and Shlapentokh-Rothman year is uncertain.
- G18: the Rodnianski year is uncertain.
- G8, G9, G10, G11, and G19 gained sources in v02.
- Those five sources were found by web search in Fix Cycle 1.
- G21 gained a paper source in v03.
- G21 maps to DRSR 2016 and to Donninger, Schlag, and Soffer, arXiv:0911.3179.
- G21 stays a statement check, not a paper result.
- G22 joined in v03 with a paper source.
- G22 cites Donninger, Schlag, and Soffer, arXiv:0911.3179, and Angelopoulos, Aretakis, and Gajic, arXiv:1612.01566.
- G23 joined in v04 with a paper source.
- G23 cites DRSR 2016, Ann. Math. 183 (2016) 787-913, arXiv:1402.7034.

## Verification, grep results

- Grep `^theorem ` on Wave/DecayStatement-v07.lean returns 13 lines.
- Grep `^theorem ` on Wave/MinkowskiEnergy.lean returns 6 lines.
- Grep for sorry or admit on the three Lean files returns no hits.
- U1 records the same zero hits in Audit/WaveInventory.lean, lines 75 to 78.
- Git grep finds zero files for Redshift, Teukolsky, Regge-Wheeler, Superradiance, Morawetz, Strichartz, photon sphere, and vector field method.
- Git log in the Mathlib tree returns fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
- Grep Teukolsky or Regge in the run-folder Lean files returns no hits.
- Ls finds no Bochner.olean at the top level.
- Ls finds Bochner/Basic.olean in the build tree.
- The Mathlib source has no Bochner.lean file, only a Bochner directory.
- Wave/DecayStatement-v07.lean imports Bochner.Basic at line 223.
- Wave/DecayStatement-v07.lean states no Kerr energy parameter.
- Wave/DecayStatement-v07.lean states no Kerr decay Prop.
- Grep KerrWaveDecayExtension on Wave/DecayStatement-v07.lean returns zero hits.
- Wave/DecayStatement-v07.lean states total energy conservation at line 394.
- Wave/DecayStatement-v07.lean defines SchwarzschildPriceLawData at line 376.
- Wave/DecayStatement-v07.lean states polynomial decay at line 385.
- The v06 compile has not run yet at the time this file was written.
- The v05 compile history is honest: three v05 compiles exit 1.
- Each v05 compile fails at import line 209, Metric.olean does not exist.
- The v05 coordinator compile exits 1 after 227 seconds.
- Its log is compile-v05-coordinator.log in the run folder.
- The v04 compile exit 0, wall 137 minutes 59 seconds, belongs to v04 only.
- Its log is compile-v04-coordinator.log in the run folder.
- The v07 compile exits 0, wall 535 seconds.
- Its start is 2026-11-28T19:52:18Z and its end is 2026-11-28T20:01:13Z.
- Its log is compile-v07.log in the run folder.
- The v07 compile ran against the per-file Metric.olean, sha256 265207712e78ecf7bf1ff0ef96e116eebf6660f6de3876b46876a397e182b8f0.
- The v07 compile rerun exits 0, wall 944 seconds.
- Its start is 2026-11-28T20:11:40Z and its end is 2026-11-28T20:27:25Z.
- Its log is compile-v07-rerun.log in the run folder.
- The rerun ran against the lake-built Metric.olean, sha256 61fa3f74f1178a5a2e60f6450b49a7744d0eaebc9293aab510cfe57bdfb686eb.
- The lake build that rebuilt Metric.olean exits 0, wall 578 seconds.
- Its log is lake-build-metric-v07.log in the run folder.
- The restore log is rebuild-metric-v07.log in the run folder.
- Each `#print axioms` line shows propext, Classical.choice, and Quot.sound only.
- The v07 compile prints 13 axioms lines, one per `#print axioms` line.
- One axioms line wraps over three lines in the log.
- No other axiom appears in any axioms line.
