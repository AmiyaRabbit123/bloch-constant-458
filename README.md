# A lower bound of 0.458 for Bloch's constant by five-dimensional coefficient refinement

**PeiFeng Zeng.** Lean 4 proof and numerical certificates for the classical Bloch constant.

For every holomorphic function on the open unit disk with derivative of
modulus one at zero, there is an open subset on which the function maps
bijectively onto an open disk of radius **229/500 = 0.458**. In particular,
the classical Bloch constant is at least 0.458. This does not determine the
optimal constant.

## What to check

Both theorems are in [Solution.lean](Solution.lean):

* `C57a.bloch_endpoint` states the exact open-disk conclusion directly,
  with no project-specific definition of a schlicht disk.
* `C57a.bloch_458` states `229 / 500 <= C57a.blochConst` over the reals.
  [Analysis.lean](Bloch/Analysis.lean) defines each radius by a supremum and
  the constant by an infimum, using derivative one. A rotation of the range
  preserves radii. The identity map bounds the infimum before conversion
  from the extended nonnegative reals.

The [archived kernel project](archive/Lean458-Kernel-verified.zip) is the
exact source bundle identified in the manuscript. Its SHA-256 is
`8d8346e05caf11a86d082b43a5bbfdab6d403054f090a80480450e67ae9b72ef`.
It contains the original 1,525 proof and audit modules, its own build driver
and a local run record, not compiled objects.

This checkout has 1,601 proof and audit modules plus the isolated comparison
specification. It shares angular data across boxes without changing either
theorem, the dual rows or the subdivision. The [local audit](audit/NOTES.md)
was incremental: 103 unchanged modules were reused after checking their
hashes. It is not an independent verification. `SHA256SUMS.txt` covers all
tracked files other than itself.

## Reproduce the Lean proof

Use a fresh checkout, Git, elan with Lean 4.36.0, and Python 3.10 or newer.
The manifest pins Mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.
Run from the repository root for the shared version. For the original version,
run the same commands inside the extracted `Lean458-Kernel` directory:

```sh
lake exe cache get
python rebuild.py --jobs 2
```

Allow several hours and several GiB per simultaneous row reduction. Use
`--jobs 1` for low memory. The driver invokes Lean directly and keeps objects
in `.kernel/`; it does not supply proof results. Inspect `.kernel/verified.txt`
and compare the statements and axioms with [the recorded audit](audit/verified.txt).
The source fingerprint includes Lean's platform-specific version string.
For an independent rebuild do not reuse objects from a prior run.

Alternatively, set `LEAN_NUM_THREADS=1`, run `lake build AxiomAudit`, then
`lake env lean AxiomAudit.lean`. The expected axiom set is `propext`,
`Classical.choice`, `Quot.sound`. Neither proof uses a native evaluation axiom.

[Challenge.lean](Challenge.lean) is a specification for Comparator. The two
deliberate `sorry` placeholders occur only there. No proof imports it, and
the default build does not compile it. `lake build Challenge` checks only
that specification. The optional GitHub preflight requires manual dispatch;
it does not register or submit this work.

## How the certificate works

Normalize the weighted derivative and fix the phases of the second and third
coefficients of the derivative. The five real coordinates are the real second
coefficient and both components of the third and fourth. A separate order-112
witness bounds the modulus of the third by 331/100. The remaining 265 rows
use 24,160 samples and order 192: 176 boundary estimates, 88 coefficient
constraints and one estimate at the origin. The fourth linear term is removed
before estimating the residual and restored in the affine bound.

The subdivision excludes 12,703 boxes (8 by the cubic bound, 10,593 by
inherited constraints and 2,102 by twelve new ones). Each of the 19,211
remaining boxes uses a fixed disk center. On each arc the selected row
bounds the boundary distance by two endpoint tests and a curvature penalty.
The kernel checks 1,618,551 arcs. The 75 [tile modules](Bloch/Tiles) supply
28,708 distinct entries. [ArcCache.lean](Bloch/ArcCache.lean) proves that the
shared data give the original arc test and that each chain covers the full
boundary. Each box still has its own bounds and endpoint checks.
[Replay.lean](Bloch/Replay.lean) assembles
the checked rows and subtrees. [Endpoint.lean](Bloch/Endpoint.lean) transfers
the exact radius to the original holomorphic map.

## Replay the companion integer certificate

```sh
python -I -B integer/check.py 0.458
```

Only the Python standard library is needed. This checks the unchanged v3
inputs and the twelve added rows, runs the upstream verifier at the new
target, rejects the original geometry and eight negative controls, and
recomputes the finite bounds with a second implementation. See the
[recorded output](integer/verification.txt). This witness has **1,618,534**
arcs: the Lean chord test requires 17 additional subdivisions. The integer
programs do not prove the analytic reduction and are not trusted by Lean.

## Sources, changes and attribution

* G. Du, copyright (c) 2026. [0.452015 Lean project](https://github.com/math-optimization-problems/c57a-bloch-constant/tree/7a8ab628ac24e9163af2b1da3bd5ecbca03a5081/lower-bound-lean):
  analytic reduction, fixed-point checker, soundness proofs and cubic witness.
  This adaptation retains [CC BY-NC-SA 4.0](LICENSE).
* PeiFeng Zeng, [0.4528 paper](https://hexagonmath.org/2612.05771v1) and
  [Lean project](https://github.com/AmiyaRabbit123/bloch-constant-4528/tree/e7a10ea7788caa50bc54ed7eee3db14a076c3bbe):
  adaptive recentering and exact-radius transfer.
* Nakul Tiruviluamala, copyright (c) 2026. [0.4530 certificate, v3](https://github.com/theslyprofessor/c57a-bloch-lb-v3/tree/4e9039fe04c0b1984671bace77383803bfe0f4a7):
  initial five-dimensional partition, samples and upstream Python verifier.
  The [MIT notice](integer/theslyprofessor-c57a-bloch-lb-v3-4e9039f/LICENSE)
  and citation file are preserved; the upstream files remain under MIT.

The new computation adds twelve constraints, refines boxes, chooses centers
and arc witnesses, and checks the resulting cover by kernel reduction and
subtree composition. OpenAI Codex assisted with the mathematics, numerical
search, programming, formalization, verification and writing at PeiFeng Zeng's
request. Floating-point optimization suggested witnesses only. Local checks
are not independent review, registration, endorsement or evidence of priority.
