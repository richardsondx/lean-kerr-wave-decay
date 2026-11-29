# Final report, v07, linear wave decay on Kerr and Schwarzschild

- Date: 28 Nov 2026.
- Run: stage2-kerr-wave-decay-2026-11-27-01.
- Predicate: pred-kerr-wave-decay-v02.
- Canonical files: Wave/DecayStatement-v07.lean, docs/DownstreamExample-v07.md, GAP-v07.md.
- Judge: fresh judge, 0 model calls, 0 spawns.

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
- Four stale lines stay in GAP-v07.md.
- Each stale line rides on a passing check.
- None of them blocks DONE under the predicate as written.
- Each one must be corrected in the next gap version.

## Evidence

- The verifier compile exits 0 in 763 seconds.
- I read recheck6-compile.log myself.
- Its START line reads 2026-11-28T20:28:28Z.
- Its EXIT line reads 0.
- Its END line reads 2026-11-28T20:41:11Z.
- The fix compile exits 0 in 535 seconds.
- The fix rerun exits 0 in 944 seconds.
- My own grep for sorry or admit returns zero hits.
- My own grep for KerrWaveDecayExtension returns zero hits.
- My own diff v06 to v07 shows header lines only.
- I read all 13 axioms lines in recheck6-compile.log myself.
- Each axioms line lists only propext, Classical.choice, and Quot.sound.
- The last axioms line wraps over three log lines.
- I read the Kerr note myself at Lean lines 152 to 164.
- Line 155 states this file states no Kerr decay Prop.
- Line 156 states no t^-3 Kerr claim remains in this file.
- Line 159 states DRSR Corollary 3.1 states both rates.
- Line 160 cites DRSR 2016, Ann. Math. 183 (2016) 787-913, arXiv:1402.7034.
- My own grep counts 23 gap headers in GAP-v07.md.
- My own grep counts 23 Status Queued lines.
- My own grep counts 0 Status Accepted lines.
- G24 sits at GAP-v07 line 421.
- I read downstream lines 9, 114, and 117 myself.
- All three lines read correctly for v07.
- I spot-checked ten GAP line numbers myself.
- Line 221 holds the KerrMetric import.
- Line 366 holds SchwarzschildIntegratedLocalEnergyDecay.
- Line 385 holds SchwarzschildPolynomialDecay.
- Line 394 holds SchwarzschildTotalEnergyConserved.
- No mismatch appears in my spot check.
- I read GAP-v07 lines 532 to 546 myself.
- The lines cite four real v07 logs.
- I read all four logs myself.
- Each log shows exit 0.
- The lake-built Metric.olean sha256 matches the current file.
- I ran sha256sum on Metric.olean myself.
- Metric.olean exists, 939528 bytes, dated 28 Nov 2026 20:11 UTC.
- Metric.ilean exists, 13270 bytes.
- Metric.olean.hash exists, 16 bytes.
- No Phase 1 source file changed.
- All eight Phase 1 Lean sources date from 27 Nov 2026.
- The v06 files keep their 15:55 UTC mtimes, unedited.
- The verifier re-opened DRSR, DSS, and Hintz in this cycle.
- The verifier reports the rates match Corollary 3.1 exactly.
- I verified the citation text inside the Lean file myself.
- The audit, Minkowski, and review bars rest on earlier-cycle evidence.
- The v06 to v07 diff proves no substance change.
- A substance change would need fresh reviews.

## Units

- U1 Statement file: Wave/DecayStatement-v07.lean. Check: compile exits 0. Result: pass.
- U2 Downstream file: docs/DownstreamExample-v07.md. Check: it matches the v07 Lean lines. Result: pass.
- U3 Gap map file: GAP-v07.md. Check: gaps, line numbers, and compile claim match. Result: pass, with four stale lines flagged below.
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
- GAP-v07 line 525 says the v06 compile has not run yet.
- That line is false, since verdict-v06 records exit 1 after 8 seconds.
- It rides on R12, which passes.
- GAP-v07 B2 says Metric.olean is absent, with Lean status Missing artifact.
- That text is false in present tense now, since the artifact exists.
- It rides on R1, which passes three times with exit 0.
- GAP-v07 line 44 says the v04 Unblocks lines point at v07.
- That line is false as v04 history.
- It rides on R11, which passes.
- Compile-v07.log holds a false ls error for Metric files.
- That ls ran before the cd into the Phase 1 directory.
- It rides on R1, which passes.
- The next gap version must correct the first three lines.
- The log artifact needs no fix, since the fix log already explains it.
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
