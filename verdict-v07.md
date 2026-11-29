# Verdict, v07, linear wave decay on Kerr and Schwarzschild

- Date: 28 Nov 2026.
- Run: stage2-kerr-wave-decay-2026-11-27-01.
- Predicate: pred-kerr-wave-decay-v02.
- Canonical files: Wave/DecayStatement-v07.lean, docs/DownstreamExample-v07.md, GAP-v07.md.
- Judge: fresh judge, 0 model calls, 0 spawns.
- Fix attempt: 1 of 1 in this envelope.

## Words

- pass means a check meets its bar.
- fail means a check does not meet its bar.
- done means the predicate holds for the files.
- gap means named work that remains.
- check means one verifier or judge test.
- cost means money the run spent.
- ride means a stale line sits inside a passing check, so it blocks nothing.
- block means a flaw stops DONE.

## Result

- Verdict: DONE.
- Checks pass: 13.
- Checks fail: 0.
- Both v06 blocks are fixed in v07.
- The v07 compile exits 0.
- The axioms output lists only the three allowed axioms.
- The GAP axioms claim now cites real v07 compile output.
- No proof is claimed anywhere in this run.

## Evidence

### R1: v07 compiles, exit 0

- Bar: the statement file compiles with exit 0.
- Result: pass.
- I read recheck6-compile.log myself.
- Its START line reads 2026-11-28T20:28:28Z.
- Its EXIT line reads 0.
- Its END line reads 2026-11-28T20:41:11Z.
- Its wall time is 763 seconds.
- Its error lines number 0.
- The fix compile also exits 0 in 535 seconds.
- The fix rerun also exits 0 in 944 seconds.
- Three exit 0 compiles cover v07.
- The v06 block on R1 is fixed.

### R2: no sorry, no admit

- Bar: grep sorry or admit returns zero hits.
- Result: pass.
- My own grep returns zero hits.
- My grep exits 1, which means zero hits here.
- I ran it on Wave/DecayStatement-v07.lean myself.

### R3: no KerrWaveDecayExtension

- Bar: grep KerrWaveDecayExtension returns zero hits.
- Result: pass.
- My own grep returns zero hits.
- My grep exits 1, which means zero hits here.
- I ran it on Wave/DecayStatement-v07.lean myself.

### R4: diff v06 to v07 shows only intended changes

- Bar: the diff shows header and version changes only.
- Result: pass.
- My own diff has 26 lines total.
- Every changed line sits in the header.
- No statement, rate, or proof line changes.
- The file grows from 438 lines to 450 lines.
- The import moves from line 209 to line 221.

### R5: axioms output lists only the three allowed axioms

- Bar: each axioms line lists only propext, Classical.choice, and Quot.sound.
- Result: pass.
- I read all 13 axioms lines in recheck6-compile.log myself.
- Each line lists only those three axioms.
- The last line wraps over three log lines.
- No other axiom text appears in any axioms line.
- The fix compile prints the same 13 lines.
- The fix rerun prints the same 13 lines.
- The v06 block on R5 is fixed.

### R6: Kerr note cites DRSR and names Queued gaps

- Bar: the Kerr note cites DRSR and names Queued gaps.
- Result: pass.
- I read the Kerr note myself at Lean lines 152 to 164.
- Line 153 defers Kerr decay to gaps G7, G22, and G23.
- Line 155 states this file states no Kerr decay Prop.
- Line 156 states no t^-3 Kerr claim remains in this file.
- Line 157 states hyperboloidal energy decay tau^-2 on Kerr.
- Line 158 states pointwise decay tau^{-3/2+delta} for bounded r.
- Line 159 states DRSR Corollary 3.1 states both rates.
- Line 160 cites DRSR 2016, Ann. Math. 183 (2016) 787-913, arXiv:1402.7034.
- Line 161 states DRSR 2016 gives no constant-t t^-3 on Kerr.
- Lines 162 to 164 name G23 and G22 as Queued gaps.

### R7: GAP-v07 lists 23 gaps, all Queued, with G24 present

- Bar: GAP-v07 lists 23 gaps, all Queued, with G24 present.
- Result: pass.
- My own grep counts 23 gap headers.
- The headers run G1 to G15, then G17 to G24.
- G16 stays absent, it moved to build notes in v02.
- My own grep counts 23 Status Queued lines.
- My own grep counts 0 Status Accepted lines.
- G24 sits at line 421.
- G24 names Hintz Kerr t^-3 source verification.
- The counts section at line 471 says total gaps 23.
- The counts section says Queued 23 and Accepted 0.

### R8: downstream lines 9, 114, and 117 read correctly for v07

- Bar: downstream lines 9, 114, and 117 read correctly for v07.
- Result: pass.
- I read all three lines myself.
- Line 9 says it does not edit v06 in place.
- Line 114 says the re-check checks the data hypothesis identifier third.
- Line 117 says no Kerr decay Prop appears in v07.

### R9: downstream example matches the v07 Lean lines it cites

- Bar: the downstream statement matches the v07 Lean definitions it uses.
- Result: pass.
- I checked the cited definitions myself by line.
- IsSchwarzschildWaveSolution sits at v07 Lean line 317.
- schwarzschildWaveEnergy sits at v07 Lean line 346.
- SchwarzschildPriceLawData sits at v07 Lean line 376.
- SchwarzschildPolynomialDecay sits at v07 Lean line 385.
- SchwarzschildTotalEnergyConserved sits at v07 Lean line 394.
- SchwarzschildWaveDecay sits at v07 Lean line 399.
- The downstream bounds match the Lean text.

### R10: citations check out in the papers

- Bar: DRSR Corollary 3.1, DSS Theorem 1.1, and the Hintz abstract check out.
- Result: pass.
- The fresh verifier re-opened each source in this cycle.
- The verifier read the DRSR PDF at arXiv:1402.7034.
- The verifier read the DSS PDF at arXiv:0911.3179.
- The verifier read the Hintz abstract at arXiv:2004.01664.
- The verifier reports the rates match the corollary exactly.
- I verified the citation text inside the Lean file myself.
- I verified the GAP source lines for G21, G22, and G23 myself.
- I did not re-open the PDFs myself in this judge turn.
- The verifier fresh read stands as the evidence for R10.

### R11: every GAP-v07 line number matches the true v07 lines

- Bar: every GAP-v07 line number matches the true v07 lines.
- Result: pass.
- I spot-checked ten cited lines myself.
- Line 221 holds the KerrMetric import.
- Line 300 holds kerrWaveOperator.
- Line 317 holds IsSchwarzschildWaveSolution.
- Line 346 holds schwarzschildWaveEnergy.
- Line 361 holds SchwarzschildBoundedEnergy.
- Line 366 holds SchwarzschildIntegratedLocalEnergyDecay.
- Line 376 holds SchwarzschildPriceLawData.
- Line 385 holds SchwarzschildPolynomialDecay.
- Line 394 holds SchwarzschildTotalEnergyConserved.
- Line 399 holds SchwarzschildWaveDecay.
- No mismatch appears in my spot check.
- The verifier checked the full set and found none either.

### R12: GAP-v07 compile claim cites a real v07 compile log

- Bar: the claim cites a real v07 compile log and names no result it lacks.
- Result: pass.
- I read GAP-v07 lines 532 to 542 myself.
- The lines cite compile-v07.log, compile-v07-rerun.log, lake-build-metric-v07.log, and rebuild-metric-v07.log.
- All four logs exist in the run folder.
- I read compile-v07.log myself: COMPILE_EXIT 0, wall 535 seconds.
- I read compile-v07-rerun.log myself: COMPILE_EXIT 0, wall 944 seconds.
- I read lake-build-metric-v07.log myself: LAKE_BUILD_EXIT 0, wall 578 seconds.
- I read rebuild-metric-v07.log myself: LEAN_EXIT 0 and LEAN2_EXIT 0.
- The per-file sha256 is 265207712e78ecf7bf1ff0ef96e116eebf6660f6de3876b46876a397e182b8f0.
- The lake-built sha256 is 61fa3f74f1178a5a2e60f6450b49a7744d0eaebc9293aab510cfe57bdfb686eb.
- The current Metric.olean sha256 matches the lake-built value.
- I ran sha256sum on Metric.olean myself.
- No v07 compile result in the claim lacks a log.

### R13: GAP axioms claim rests on a real v07 compile

- Bar: the axioms claim rests on a real v07 compile output or a plan statement.
- Result: pass.
- I read GAP-v07 lines 543 to 546 myself.
- The lines say each axioms line shows only the three allowed axioms.
- The lines say the v07 compile prints 13 axioms lines.
- The lines cite real v07 compile output, not a plan.
- Compile-v07.log holds 13 axioms lines, repeated once in its tail.
- Compile-v07-rerun.log holds 13 axioms lines.
- Recheck6-compile.log holds 13 axioms lines.
- Each line lists only propext, Classical.choice, and Quot.sound.
- My own compile read confirms the claim.
- The v06 line 528 defect is fixed.

## Stale lines, ruled one by one

### Stale line 1: GAP-v07 line 525, v06 compile

- Line 525 reads: The v06 compile has not run yet at the time this file was written.
- I read line 525 myself.
- The line is false.
- Verdict-v06 records the v06 compile exit 1 after 8 seconds.
- Recheck5-compile.log holds that exit 1.
- GAP-v07 was written after verdict-v06.
- The line is a stale carry-over from GAP-v06.
- No predicate bar governs v06 history sentences.
- The v07 compile claim at lines 532 to 546 is true and cited.
- The line names no v07 result.
- It rides on R12, which passes.
- It blocks nothing under the predicate as written.
- It must be corrected in the next gap version.
- Ruling: false line, rides on R12, not a block.

### Stale line 2: GAP-v07 B2, Metric.olean absent

- B2 sits at GAP-v07 lines 456 to 468.
- Line 459 says Metric.olean is absent from the Phase 1 build tree.
- Line 462 says Lean status is Missing artifact.
- I read both lines myself.
- Both lines are false in present tense now.
- Metric.olean exists in the build tree.
- I checked it myself: 939528 bytes, dated 28 Nov 2026 20:11 UTC.
- Metric.ilean exists too, 13270 bytes.
- Metric.olean.hash exists too, 16 bytes.
- B2 is a build note, not a gap.
- The counts section says the build notes are B1 and B2, not gaps.
- No predicate bar governs build-note tense.
- The bar B2 touches is R1, the compile that loads the artifact.
- R1 passes three times with exit 0.
- The compile itself proves the artifact exists.
- It rides on R1, which passes.
- It blocks nothing under the predicate as written.
- It must be corrected in the next gap version.
- Ruling: false in present tense, rides on R1, not a block.

### Stale line 3: GAP-v07 line 44, v04 history

- Line 44 reads: Unblocks lines now point at Wave/DecayStatement-v07.lean.
- I read line 44 myself.
- Line 44 sits in the What changed in v04 section.
- The line is false as v04 history.
- In v04 the Unblocks lines pointed at the v04 file.
- The global v06 to v07 rename caused this line.
- No predicate bar governs the history section.
- The operative Unblocks lines in the gap entries point at v07 correctly.
- R11 passes, and my own spot check confirms the line numbers.
- It rides on R11, which passes.
- It blocks nothing under the predicate as written.
- It must be corrected in the next gap version.
- Ruling: false as history, rides on R11, not a block.

### Stale line 4: compile-v07.log false ls error

- Compile-v07.log holds two ls errors for Metric.olean and Metric.ilean.
- I read them myself in the log.
- The ls ran before the cd into the Phase 1 directory.
- The fix log records this as Deviation 6.
- The compile ran after the cd and exited 0.
- The exit 0 proves Metric.olean existed and loaded.
- The log is evidence, not a canonical checked file.
- The predicate bar is compile exit 0, which holds.
- It rides on R1, which passes.
- It blocks nothing under the predicate as written.
- Ruling: log artifact, rides on R1, not a block.

## Carried bars, unchanged files

- The predicate also names the audit file, the Minkowski proof, and the Astra and Neon reviews.
- Those bars rest on earlier-cycle evidence, not on fresh v07 re-checks.
- The v06 to v07 diff proves no substance change.
- My own diff shows header and version lines only.
- Wave/MinkowskiEnergy.lean is unchanged since 08:02 UTC 28 Nov 2026.
- It holds 6 theorems and zero sorry or admit hits by my grep.
- Audit/WaveInventory.lean is unchanged since 07:28 UTC 28 Nov 2026.
- It holds zero sorry or admit hits by my grep.
- The v06 files keep their 15:55 UTC mtimes, unedited.
- No Phase 1 source file changed.
- All eight Phase 1 Lean sources date from 27 Nov 2026.
- Astra and Neon reviewed the statement and gap map in earlier cycles.
- The substance they reviewed is identical in v07.
- This is carried evidence, not a relaxed bar.
- A substance change would need fresh reviews.

## Units

- U1 Statement file: Wave/DecayStatement-v07.lean. Check: compile exits 0. Result: pass.
- U2 Downstream file: docs/DownstreamExample-v07.md. Check: it matches the v07 Lean lines. Result: pass.
- U3 Gap map file: GAP-v07.md. Check: gaps, line numbers, and compile claim match. Result: pass, with four stale lines flagged above.
- U4 Independent check file: recheck6-log.md. Check: the verifier re-compiles v07 and re-opens each cited source. Result: pass.
- U5 Verifier compile log: recheck6-compile.log. Check: exit 0 and 13 axioms lines. Result: pass.

## Kit

- Research brief kit, reused, proven, workspace/handover-kerr-full-stability-2026-11-25/kit/.

## Gaps

- Total gaps: 23.
- Queued: 23.
- Accepted: 0.
- Fixed: 0.
- G16 stays a build note, not a gap.
- G22 tracks the Kerr data class, and it stays Queued.
- G23 tracks the hyperboloidal foliation definition, and it stays Queued.
- G7 tracks the Kerr energy definition, and it stays Queued.
- G24 tracks the Hintz source check, and it stays Queued.
- The full gap list sits in GAP-v07.md.
- Four readability breaks sit outside that list.
- First, GAP-v07 line 525 must say the v06 compile ran, exit 1.
- Second, GAP-v07 B2 must say Metric.olean exists now.
- Third, GAP-v07 line 44 must point at the v04 file.
- Fourth, the compile log ls artifact needs no fix, it is already explained.
- No proof is claimed for any gap.

## Cost and envelope

- Hard cap: $4.
- Spend: $0.
- Run budget: $3.40.
- Held back: $0.60.
- Fix attempts used: 1 of 1.
- Fix attempts left: 0 of 1.
- Model calls used: 0 of 6.
- Model calls left: 6 of 6.
- Spawns used: 2 of 3.
- Spawns left: 1 of 3.
- Judge cost: $0, 0 model calls, 0 spawns.

## Next step

- Correct the four stale lines in the next gap version.
- The v07 files stand as DONE under pred-kerr-wave-decay-v02.
- The next job is a Queued gap from GAP-v07.md.
- That job needs its own approval gate.
- No push, post, deploy, or send follows from this verdict.
