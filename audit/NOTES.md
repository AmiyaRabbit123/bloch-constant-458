# Local audit, 2026-12-23 (UTC+8)

Lean 4.36.0 for Windows. This is an incremental check, not a clean production
run or a Palomar decision. The original build records, source and object
hashes were checked for 103 unchanged modules (including the 89 row modules).
The new cache theorem module, 75 tile modules and 1,417 box modules were all
compiled locally. `Bloch.Rows`, `Bloch.Root`, `Bloch.Replay`, `Solution` and
`AxiomAudit` were rebuilt, with the resulting statements in `verified.txt`.
No old box proof or old root was imported. The first audit completed at
02:35:08; the Windows console could not print a Unicode character after the
audit was written. After correcting the display code, all five final modules
were rebuilt, and the driver exited successfully at 02:36:13. The duplicate
final rows in the log correspond to these two runs.

The generator checked every covered box against the unchanged source, and a
separate integer replay read back every tile and recalculated every arc.
The smallest gap above the rounded-up target after the penalty was 2645
units at scale 2^36. This is a certificate check, not an improved bound.
On the first covered box, Lean accepted the original chain and rejected a
truncated chain, a swapped first pair and an empty chain. Adding one to a
cached intercept failed the equality proof as expected.

## Local timing, seconds

`LEAN_NUM_THREADS=1 leanchecker -v Bloch.Boxes.Bnnnn`, with the corresponding
object root on LEAN_PATH. Each sample used a separate process while the other
boxes were being checked. One observation per variant, not an isolated test.

| Box module | Arcs | Original | Shared |
| --- | ---: | ---: | ---: |
| B0321 | 2791 | 58.150 | 15.536 |
| B0670 | 2795 | 60.123 | 16.606 |
| B1209 | 2797 | 55.175 | 16.085 |
| Total | 8383 | 173.449 | 48.226 |

The ratio of 3.60 is for these large box modules only. It excludes checking
imported modules. A separate single-thread run on `Bloch.ArcCache` and tile
modules T000, T037 and T073 (1,152 tiles total) took 26.839 seconds. The
original and cached local compilation times for a six-box experiment were
7.71 and 2.43 seconds, but the latter required a further 10.55 seconds to
construct a separate 463-tile sample table. Sharing benefits larger workloads.
No timing here measures a full comparator or external kernel replay.
