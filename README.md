# How many peaks can three Gaussians make?

A weighted sum of three bell-shaped densities in the plane can have **at least eight peaks**. The exact maximum is open.

| | Previous literature | This repository | Status |
| --- | --- | --- | --- |
| Lower bound | 7 ([Kabata, Matsumoto and Okuno](https://arxiv.org/abs/2608.01776v2)) | **8** | Verified in Lean |
| Upper bound | 196 ([Nguyen](https://arxiv.org/abs/2605.15531v1), with finiteness from [Améndola and Rodriguez](https://arxiv.org/abs/2608.28558v2)) | **40** (proposed) | Unrefereed, not formalized, internal AI review only |

- **Lower bound** — [accepted Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/7c9211c2e98dfe5b1ab567c4a54a0932f5118664/proofs/three-component-bivariate-gaussian-mixture-modes.lean#L1038-L1051) and [construction](lower-bound/README.md).
- **Proposed upper bound** — [manuscript (PDF)](upper-bound/paper/paper.pdf) and [source](upper-bound/paper/README.md).

## Where are the eight peaks?

This figure shows the **lower-bound example before tilting**. It provides no evidence for the proposed upper bound.

[Full-size figure](lower-bound/figures/atlas.png) · [Five central peaks in detail](lower-bound/figures/central.png)

![Density surface, contour map marking peaks 1–5 together and 6–8 separately, and a close-up of the five peaks along the ridge](lower-bound/figures/atlas.png)

The contour map groups the five central peaks under one label. The bottom panel follows the ridge through them on a nonlinear vertical scale. These five peaks are extremely shallow. Along the ridge, their heights above the neighboring dips range from approximately 1.5 × 10⁻²⁶ to 3.5 × 10⁻²⁵ in normalized density, far below what an ordinary plot can resolve. These values are numerical estimates from the plotting data, not part of the certificate.

A **mode** is a point where the density has a local maximum. Two peaks count separately even if they have the same height. We include degenerate maxima.

We write $M(2,3)$ for the largest possible number of modes of a mixture of three bivariate Gaussians. The weights are positive and sum to one. Each component can have any mean and its own symmetric positive-definite covariance matrix. The eight-peak example uses unequal weights and distinct covariances. It does not establish eight modes under either an equal-weight or a common-covariance restriction.

## What the proofs and checks cover

### Lower bound

The accepted Lean theorem `OMA.solution` proves that **some mixture has at least eight modes**. Its proof chooses a small common exponential tilt. Separately, a rational interval calculation certifies a unique nondegenerate maximum in each of eight disjoint disks for both the original decimal input and its dyadic rounding. The certificate gives no count outside those disks.

### Upper bounds

The **literature bound of 196 modes** follows from Nguyen’s Corollary 3.13 and the finiteness theorem of Améndola and Rodriguez. Section 1.1 of the manuscript derives **123** separately by specializing Pang’s argument. Pang does not state that number in the cited version.

The **proposed bound of 40 modes** comes from a different count. At a stationary point, each component contributes a share of the total density. The three shares sum to one, so they give a point in a triangle. The argument counts points where level curves are tangent to an auxiliary curve. Each such point is an intersection of two algebraic curves. Intersections forced outside the triangle reduce the number available inside.

For the regular mixtures in the argument, this gives at most **79 critical points**, including saddles and minima. The planar index formula then gives at most 40 local maxima and minima combined. For arbitrary mixtures, the proposed limit of 79 applies only to **nondegenerate** critical points and requires no finiteness theorem. Extending the bound of 40 to degenerate maxima uses finiteness of the mode set.

## Reproduce the checks

From the repository root, run Python 3.11 or later with assertions enabled. Both scripts use fixed inputs, exact arithmetic and only the standard library.

```sh
python3 -B lower-bound/verify_modes.py
python3 -B upper-bound/check_local_lengths.py
```

- [Lower-bound certificate](lower-bound/README.md) gives disk data, interval margins and the recorded Lean environment. The optional `--lean` argument compares 36 integer literals with a local copy of the pinned proof. This Python text check does not run Lean.
- [Upper-bound sample](upper-bound/README.md) gives parameters and expected output. The upper-bound scripts check degrees, local intersection lengths and a residual resultant on one example using integers, rationals, a quadratic field and a finite field. They neither count real modes nor establish a uniform bound.

## Licenses

Each file has the license indicated below. The two licenses apply to separate materials.

| Files | License |
| --- | --- |
| `lower-bound/verify_modes.py`, `upper-bound/check_local_lengths.py`, `upper-bound/check_sample.py` | [Apache License 2.0](LICENSE) |
| All `README.md` files, `CITATION.cff`, `upper-bound/paper/paper.typ`, `upper-bound/paper/paper.pdf`, `lower-bound/figures/*.png` and `lower-bound/best.json` | [CC BY 4.0 International](LICENSE-CC-BY-4.0) for original material to the extent the project holds applicable rights |

Third-party material, including embedded fonts, cited works and linked Left to Solve / Open Math Agents files, retains its own terms. See [NOTICE](NOTICE) for attribution and sources.

## Citation and credits

For the repository as a whole, cite @soyo-seoul, *How many peaks can three Gaussians make?* The [citation record](CITATION.cff) also lists the two results separately.

For the lower bound, cite [Open Math Agents PR #414330](https://github.com/lefttosolve2/open-math-agents/pull/414330) and the [proof at merge commit `7c9211c2`](https://github.com/lefttosolve2/open-math-agents/blob/7c9211c2e98dfe5b1ab567c4a54a0932f5118664/proofs/three-component-bivariate-gaussian-mixture-modes.lean#L1038-L1051). For the proposed upper bound, cite the [research manuscript](upper-bound/paper/paper.pdf).

@soyo-seoul maintains the project and submitted the proof. @IamSteveV formalized the [original problem statement](https://github.com/lefttosolve2/open-math-agents/pull/354219). OpenAI Codex contributed to numerical exploration, mathematical arguments and review, the lower-bound Lean proof, reproducibility code and writing. Claude Opus 5.6 and Gemini 4 Neon each reviewed the first English draft once. Sol and Gemini 4 Neon later checked the readability of a typeset revision and this guide. The manuscript’s provenance section gives details.

For corrections or reproduction reports, identify the claim and the relevant section or script. For computations, include the command, inputs, tool version and output.

## References

- Surajit Ray and Bruce G. Lindsay (2005), *The topography of multivariate normal mixtures*, **The Annals of Statistics** 33(5), 2042–2065. Theorem 1 gives the ridgeline representation. [Journal article](https://doi.org/10.1214/009053605000000417).
- Hien Duy Nguyen (2026), *Bounds on the Number of Modes of a Gaussian Mixture Density*, arXiv:2605.15531v1. See Corollary 3.13 for the finite-mode bound and Theorem 3.8 for the ratio coordinates. [Preprint](https://arxiv.org/html/2605.15531v1).
- Carlos Améndola and Jose Israel Rodriguez (2026), *A ridgeline correspondence criterion: the number of modes of a Gaussian mixture is finite*, arXiv:2608.28558v2. Theorem 1.1 gives finiteness of the critical set. [Preprint](https://arxiv.org/html/2608.28558v2#S5).
- Zhekai Pang (2026), *Sharp dimension growth of the maximal number of modes of Gaussian mixtures*, arXiv:2612.22240v1. Section 3 applies the Khovanskii–Rolle method to log-ratio equations for stationary points. [Preprint](https://arxiv.org/html/2612.22240v1#S3).
- J. S. Milne (2021), *Elliptic Curves*, 2nd ed., World Scientific. Chapter I, §1, Theorem 1.18 gives the plane Bézout theorem. [Author’s copy](https://www.jmilne.org/math/Books/EC2.pdf#page=18).
- Yutaro Kabata, Hirotaka Matsumoto, and Akifumi Okuno (2026), *At least seven modes in a heteroscedastic three-component bivariate Gaussian mixture*, arXiv:2608.01776v2. Theorem 1 constructs at least seven nondegenerate modes under equal weights with distinct covariances. [Preprint](https://arxiv.org/html/2608.01776v2#S2).
