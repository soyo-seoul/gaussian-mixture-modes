# At least eight modes in a mixture of three bivariate Gaussians

Research note by **@soyo-seoul**, prepared with OpenAI Codex.

**Theorem.** There exist three bivariate Gaussian densities with positive definite covariance matrices and positive weights summing to one whose mixture has at least eight distinct local maxima. Thus M(2,3) ≥ 8. We count points, even if their density values coincide. The explicit example below uses unequal weights and distinct covariances.

In the explicit untilted example, five maxima lie along a short, nearly flat ridge. Comparing values on tiny circles with values at their centers separates the maxima. These strict inequalities survive a small change in the linear terms. This freedom lets the Lean proof ensure that the set it counts is finite.

Kabata, Matsumoto, and Okuno construct a mixture with equal weights, distinct covariances, and at least seven nondegenerate modes. [Theorem 1, arXiv:2608.01776v2](https://arxiv.org/html/2608.01776v2#S2).

## 1   Exact input before tilting

For a column vector z = (x,y)ᵀ, set hᵢ = (rᵢ,sᵢ)ᵀ and let Aᵢ be symmetric with rows (aᵢ,bᵢ) and (bᵢ,cᵢ). Define the positive function

> F(z) = ∑ᵢ pᵢ exp(qᵢ(z)),     qᵢ(z) = hᵢᵀz − ½ zᵀAᵢz,     i = 1,2,3.

The following decimals specify exact rationals from [best.json](best.json). Each pᵢ is a coefficient before normalization. Direct multiplication gives aᵢ > 0 and aᵢcᵢ > bᵢ² in every block.

~~~
1  p  0.18088359949992823411059976501379510594720023375923
1  r  1.66570954730552098972917495142258656116693628660196
1  s  1.26997593239865440000000000000000000000000000000000
1  a  0.93241780356568920000000000000000000000000000000000
1  b  0.87754583522189267426119211508998826207655142805789
1  c  0.95196860354448170000000000000000000000000000000000
2  p  0.35624848193471763695439664087678729473580052480848
2  r  -1.15221010362896668554580277273722824532042611432284
2  s  0.66516882615269478670940058825264195819230611294677
2  a  0.76442077075349850000000000000000000000000000000000
2  b  -0.66983531127102895459151015416148083762379939189091
2  c  1.08602937507763750000000000000000000000000000000000
3  p  0.46325590806343886000000000000000000000000000000000
3  r  0.23566577295478959636684357441073542414357918046373
3  s  -1.00739826305817289743684697260700839442107467185246
3  a  1.20791641176209890257407228283833635160169729920838
3  b  0.17165924460126109927178281096815618294966702373557
3  c  0.95262744422765580000000000000000000000000000000000
~~~

The first five disk centers below have horizontal spacing 0.0091. The other three are farther away. Their coordinates came from numerical refinement. The certificate uses the printed inputs alone and requires no assumptions about convergence of the search.

---

## 2   Eight strict boundary gaps

Use closed Euclidean disks of radius ρ = 10⁻²⁴ centered at the following points zⱼ. The first coordinates differ pairwise by more than 2ρ. Set λ = 10⁻²⁰.

~~~
                                              -0.0364  -0.00017898998548922345169401141728167314176656919824
                                              -0.0273  -0.00010053865066514287124972755061374714323965313106
                                              -0.0182  -0.00004459699517378886713559969116265601010945708624
                                              -0.0091  -0.00001108834026120565689265353737023415719547295960
                                                    0  0.00000006604024684594926549703983313909719012342987
 0.34835260573714393575585231094789246426927737706424  0.12950293359134037783210798837590568942526002213726
  0.3736965982853325806070708569887355817853984138946  -0.44264043653845788758878722947047116316916431948903
 3.99923444839291054141503970739900245214502355103378  -2.35238337150347094997013291469404414683998365076651
~~~

Write gᵢ = hᵢ − Aᵢz. Differentiation gives the two quantities needed for certification.

> ∇F = ∑ᵢ pᵢ exp(qᵢ) gᵢ,      −D²F = ∑ᵢ pᵢ exp(qᵢ) (Aᵢ − gᵢgᵢᵀ).

**Rational check.** At each center, |qᵢ| < 32. For t = qᵢ/32, enclose exp(t) by its degree 64 Taylor polynomial plus or minus 10⁻⁸⁵, since 3/65! < 10⁻⁸⁵. Round endpoints outward to the grid of step 10⁻⁸⁰, raise the positive endpoints to power 32 and round outward again. Interval substitution gives a common upper bound of 232 × 10⁻⁵² on the sum of absolute gradient components, less than λρ/2.

For disks 1 through 7 take (U,H) = (2,1), and for disk 8 take (6,2). At each center the largest absolute component of each gᵢ plus 4ρ is below U, and qᵢ(zⱼ) + 2Uρ < H. Since every matrix entry has magnitude below 2, the first check bounds each component by U throughout the enclosing square of half-width ρ. Integrating along segments then bounds qᵢ by H.

Each third partial of an exponential term contains one cubic product of gradient entries and three products of a matrix entry with a gradient entry, all multiplied by the exponential. Since ∑ᵢ pᵢ < 2, each third partial of F is bounded in magnitude by T = 2 × 3ᴴ(U³ + 6U). Each Hessian entry varies by at most 2ρT, hence the operator norm of the difference is bounded by at most 4ρT.

For B = −D²F(zⱼ) − (λ + 4ρT)I, let L,N bound the diagonal entries from below and D bound the absolute off-diagonal entry from above. The interval tests give L,N > 0 and LN − D² ≥ 98 × 10⁻²². Thus −D²F exceeds λI in the positive definite order throughout each disk.

**Recomputing the tests.** For each derivative entry, multiply each exponential interval by its exact signed factor, exchanging endpoints when the factor is negative. Sum the three intervals. Use the larger absolute endpoint for each gradient component and for the mixed derivative. Subtract the diagonal shift from each lower diagonal endpoint of the negative Hessian. The smallest determinant bound occurs on disk 3, while the largest gradient bound occurs on disk 8.

**Boundary comparison.** For any vector u of length ρ, Taylor’s inequality gives

> F(zⱼ + u) − F(zⱼ) ≤ ρ (|Fₓ(zⱼ)| + |Fᵧ(zⱼ)|) − λρ²/2 < 0.

On each compact disk F therefore attains its maximum in the interior. Strict concavity gives a unique, nondegenerate maximum there. This local argument leaves the exterior uncounted.

---

## 3   From the certificate to the Lean statement

**Dyadic inputs.** Round all 36 numbers (18 parameters, 16 coordinates, ρ and λ) to the nearest multiple of 2⁻⁴⁰⁰. The rational check also succeeds on these data. Lean independently verifies the gradient bound at the centers and the curvature bound on the full squares by integer intervals, using 200 squarings after exponential range reduction. Write F for this dyadic version below. The same boundary comparison now applies with the rounded centers and radius.

**Finiteness.** Lean’s Set.ncard assigns zero to an infinite set. To use the eight disks in that formulation, consider a common linear tilt

> Fᵥ(z) = exp(−vᵀz) F(z),      ∇ log Fᵥ(z) = ∇ log F(z) − v.

Compactness of the eight circles and continuity give a neighborhood of zero in which every center still exceeds every value on its own circle. By Sard’s theorem choose v in that neighborhood that is a regular value of the smooth map G = ∇ log F. Lean proves existence and supplies no numerical v. The inverse function theorem isolates every point of the closed fiber G⁻¹(v).

For large enough |z|, the radial derivative of each term has the sign of zᵀ(hᵢ − v) − zᵀAᵢz, which is negative because the quadratic form dominates the linear one. Thus all local maxima lie in a fixed closed ball. They belong to the fiber, whose intersection with the ball is compact and discrete, hence finite. Each disk still contributes an interior maximum, proving the required count.

**Normalization.** For kᵢ = hᵢ − v, complete the square with

> Σᵢ = Aᵢ⁻¹,     μᵢ = Σᵢ kᵢ,     dᵢ = 2π pᵢ exp(½ kᵢᵀΣᵢ kᵢ) / √det(Aᵢ).

Component i integrates to dᵢ. Dividing Fᵥ by the sum of the dᵢ gives Gaussian components with means μᵢ, covariances Σᵢ and weights proportional to dᵢ. Positive scaling preserves all local maxima. Taking v = 0 in this formula also normalizes the explicit untilted example.

## 4   Verification and provenance

From the repository root, use Python 3.11 or later and the standard library. The checker was tested with CPython 3.13.14. It certifies the decimal and dyadic inputs using exact rational intervals. The inputs are fixed and the checker uses no random seed. The largest printed gradient bound is 232 × 10⁻⁵², and the smallest printed shifted determinant bound is 98 × 10⁻²². Both runs report eight certified disks.

~~~sh
python3 -B lower-bound/verify_modes.py
~~~

For a separately obtained copy of the pinned proof, `--lean` reads the file as plain text and compares the 36 rounded integer literals. The SHA-256 of the pinned proof bytes is `baf43a36e1bc4b904bd57af27bf552bf4d0ffbf281df1d8e97c736c79cb9d884`. [Proof file at the merge commit](https://github.com/lefttosolve2/open-math-agents/blob/7c9211c2e98dfe5b1ab567c4a54a0932f5118664/proofs/three-component-bivariate-gaussian-mixture-modes.lean).

The Lean result is the existential statement `OMA.solution`, which asserts at least eight distinct local maxima. The separate Python interval certificate establishes uniqueness and nondegeneracy within each of the eight disks for both untilted inputs. It leaves open the number of maxima outside the disks.

**Recorded Lean environment.** A prior local run used Lean 4.33.1 (`819816b2e0a3bf405af45ae5c7af2491d8f5bee6`). The environment had Lake `5.0.0-src+819816b` and reused built dependencies from Formal Conjectures at `9097e2f90e66d2f6244209cb1c07f7120d17ec53` and Mathlib at `0df444a360eaa60ab8c11dca51a86af692955474`. With the pinned statement compiled under its upstream module name, the run compiled the proof module with `lean -j2 -o Proof.olean Proof.lean` and replayed its declarations with `leanchecker --verbose Proof`. The recorded axiom check for `OMA.solution` lists `propext`, `Classical.choice`, and `Quot.sound` only.

@IamSteveV formalized the problem statement. @soyo-seoul submitted the proof in PR #414330, merged on 30 December 2026 UTC. OpenAI Codex was used for the numerical construction, proof strategy, Lean proof, verification tools, and preparation of this note. [Statement at the merge commit](https://github.com/lefttosolve2/open-math-agents/blob/7c9211c2e98dfe5b1ab567c4a54a0932f5118664/statements/three-component-bivariate-gaussian-mixture-modes.lean), [statement PR #354219](https://github.com/lefttosolve2/open-math-agents/pull/354219), [proof PR #414330](https://github.com/lefttosolve2/open-math-agents/pull/414330).

## 5   Density and ridge plots

The plots show the normalized decimal input with `v = 0`. The density surface and contours use a floating-point grid. The nearly flat central ridge was traced along ∂p/∂y = 0 with 78-digit decimal arithmetic. The overview uses a nonlinear vertical scale for the ridge profile. Each close-up has its own vertical range. The disk certificates come from the interval calculation in §2.

![Normalized density, contours, and central ridge profile](figures/atlas.png)

![Five central peaks shown in separate close-ups and the traced ridge path](figures/central.png)



