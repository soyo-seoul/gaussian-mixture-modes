#let ink = rgb("#172c40")
#let sea = rgb("#006a68")
#let title = "Counting modes of three bivariate Gaussian components"
#set document(title: title, author: "@soyo-seoul", date: none)
#let band(body) = text(size: 8.4pt, fill: sea, weight: "bold", tracking: .5pt, body)
#set page(paper: "a4", margin: (x: 61pt, top: 64pt, bottom: 62pt),
  header: [#band[GAUSSIAN MIXTURES #h(1fr) RESEARCH MANUSCRIPT]
    #v(-5pt)#line(length: 100%, stroke: .6pt + sea)],
  footer: context [#band[PREPRINT #h(1fr) #counter(page).display("1 / 1", both: true)]])
#set text(font: "Libertinus Serif", size: 12pt, fill: ink, lang: "en")
#set par(justify: true, leading: .64em, spacing: .95em)
#set heading(numbering: "1.1")
#show heading: set text(fill: sea)
#show link: set text(fill: sea)
#let adj = math.op("adj")
#let ord = math.op("ord")
#let curl = math.op("curl")
#let deg = math.op("deg")
#let eq(n, body) = block(width: 100%, above: .9em, below: .9em, breakable: false)[
  #place(right + horizon)[(#n)]
  #align(center, body)
]
#let panel(body) = block(width: 100%, inset: 12pt, fill: rgb("#edf6f5"), stroke: (left: 2pt + sea), body)
#text(24pt, weight: "bold")[Counting modes of three bivariate\ Gaussian components]
#v(9pt)
#band[\@soyo-seoul  /  PROJECT ACCOUNT]
#h(1fr) _Unrefereed · No formal verification_

#v(4pt)
*Abstract.* We propose an upper bound of 40 modes for a mixture of three planar Gaussian densities. We encode each critical point by the three posterior probabilities of the components. Seven points outside the resulting triangle account for at least 80 of the 150 complex intersections counted with multiplicity.

= Statement and context
#panel[
*Proposed theorem.* Let $f = sum_(i=1)^3 w_i phi_(mu_i,Sigma_i)$, where $phi_(mu,Sigma)$ is the Gaussian probability density on $RR^2$ with mean $mu$ and covariance $Sigma$. Suppose $w_i > 0$, $sum_i w_i = 1$, and each $Sigma_i$ is real symmetric positive definite. Then $f$ has at most *40 distinct local maxima* and at most *79 nondegenerate critical points*.
]

The means are arbitrary. We require neither equal weights nor a common covariance. Modes include degenerate local maxima. We make no claim of priority or sharpness.

*Proof outline.* For a dense family of mixtures, critical points correspond to solutions of two equations in the triangle. Two Khovanskii–Rolle steps bound their number by the number of interior tangencies plus at most $3+6$ open arcs (§§2–4). The tangencies lie on two curves of degrees 10 and 15. Of the 150 intersections counted with multiplicity, at least $3 dot 24+4 dot 2=80$ lie outside the triangle (§§5–6). This leaves at most 70 tangencies and hence *79 critical points* in the regular case. The planar index formula gives at most $(79+1)/2=40$ local maxima and minima combined. Nondegenerate critical points persist under small perturbations, so the bound of 79 applies to them for every mixture. Finiteness [AR] lets us preserve a maximum near each original mode, even a degenerate one (§7).

*Earlier bounds.* Nguyen [N, Thms. 3.1 and 3.12] bounds the number of nondegenerate critical points. With $n=q=M=p_1=p_2=2$, the direct Pfaffian estimate is $2^1 dot 4(2+2 dot 2+1)^2=392$. Introducing a reciprocal in the positive orthant gives $2 dot 3(5 dot 2+5)^2=1350$. If the mode set is finite, [N, Cor. 3.13] gives a bound of $floor((392+1)/2)=196$ modes. Améndola and Rodriguez [AR, Thm. 1.1 and §5] prove finiteness of the entire critical set in our setting and discuss 196 after Problem 6.11. We derive a separate upper bound of *123 modes* from Pang’s argument (§1.1). Neither estimate enters the proof of 40.

The ridgeline of Ray and Lindsay [RL, Thm. 1] and the ratio coordinates of [N, Thm. 3.8 and Prop. 3.9] motivate our parametrization. Pang [P, §3] applies Khovanskii–Rolle counting and Bézout’s theorem to log ratios of weighted densities. We count ends directly on the triangle and estimate local intersection lengths on a complex conic.
#pagebreak()
== A separate specialization of Pang’s argument
We specialize [P, Lemma 3.1 and the proof of Prop. 3.2] to three components in the plane. The bounds of 246 nondegenerate critical points and 123 modes are our deductions. Pang does not state these numbers in version 1.

For $(d,k)=(2,3)$, enclose any finite selection of nondegenerate ratio solutions in an open box in the positive quadrant. They persist inside the box under small level shifts by the implicit function theorem. Sard’s theorem permits regular levels for the first equation and the pair. In Pang’s notation, the two cleared derivative rows $R_1,R_2$ have entries of degree at most $3d=6$ by (14) and (20) of [P]. The degree-four polynomial $rho$ in (17) vanishes on the boundary. Write $J=det(R_1,R_2)$. Applying (21) and (23) separately gives the following bounds on regular fibers.
#align(center)[
#table(columns: 4, align: center, stroke: none, inset: 6pt, fill: (x,y)=>if y==0 {rgb("#edf6f5")},
[Map], [Coordinates], [Degree bounds], [Fiber size at most],
$P^([0])$, $(J,det(nabla J,R_1))$, $(12,11+6)$, [204],
$P^([1])$, $(rho,det(nabla rho,R_1))$, $(4,3+6)$, [36],
$P^([2])$, $(J,rho)$, $(12,4)$, [48])
]
A constant coordinate forces an empty regular fiber. For each fiber, subtract the target values first. A common complex factor of the two equations cannot vanish at a regular solution, since both gradients there would be multiples of its gradient. Remove the greatest common divisor and apply Bézout to the remaining equations. Their degrees can only decrease. Lemma 3.1 of [P] thus bounds the selected count by
$ 204 + (36+48)/2 = 246. $
Using uniform degrees as in (24) would give $2 dot 12 dot 24=576$. Finiteness [AR] and the Morse perturbation and count in [N, Lemma 3.5 and Props. 3.4, 3.7] give $floor((246+1)/2)=123$ modes. Closure under exponential tilting is checked in §7.

= Projective responsibilities and the Jacobian
Write $A_i=Sigma_i^(-1)$, $b_i=A_i mu_i$ and
$ f(x)=sum_i a_i exp(h_i (x)), quad h_i (x)=b_i^T x-1/2 x^T A_i x,
  quad a_i=w_i kappa_i, $
$ kappa_i = sqrt(det A_i)/(2 pi) exp(-1/2 b_i^T A_i^(-1)b_i). $
For fixed $A_i$ and $b_i$, set $c_i=log(a_i/a_3)$ for $i=1,2$ and $c_3=0$. The two log ratios vary freely since
$ w_i = (exp(c_i)/kappa_i)/(sum_j exp(c_j)/kappa_j). $
Together with $Sigma_i=A_i^(-1)$ and $mu_i=A_i^(-1)b_i$, this gives a smooth change of parameters with a smooth inverse. In a small product neighborhood we can vary both levels independently.

#pagebreak()
== The critical equations
Let $Delta$ consist of projective points $t=[t_1:t_2:t_3]$ with a positive representative. Put $T=sum_i t_i$. The slice $T=1$ identifies $Delta$ with an open triangle. Set
$ B=sum_i t_i A_i, quad b=sum_i t_i b_i, quad D=det B, quad N=adj(B)b, quad X=N/D, $
$ q_i=b_i-A_i X, quad Q_i=D b_i-A_i N=D q_i, quad sum_i t_i q_i=0. $
$D,N,Q_i$ are homogeneous quadratics. As $D>0$ on the closed triangle, $X$ is smooth nearby. Consider
$ F_i (t)=log(t_i/t_3)-[h_i (X)-h_3 (X)]=c_i, quad i=1,2. $
At a solution, the posterior probabilities (responsibilities) $a_i exp(h_i (X)) \/ f(X)$ equal $t_i \/ T$, so $nabla f(X)=0$. Conversely, the responsibilities at a critical point $x$ give $B x=b$, so $x=X$. Their uniqueness makes the assignments inverse even if $X$ is not globally injective.

== The determinant
In the chart $t_3=1$, differentiation gives $partial_j X=B^(-1)q_j$ and
$ partial_j F_i=delta_(i j)/t_i-(q_i-q_3)^T B^(-1)q_j. $
Set $C=[q_1,q_2]$, $U=[q_1-q_3,q_2-q_3]$, $E=op("diag")(t_1,t_2)$. Then $J_F=E^(-1)-U^T B^(-1)C$. By Sylvester’s determinant identity,
$ det(J_F E)=det(I-B^(-1) C E U^T), quad
 C E U^T = sum_(j=1)^2 t_j q_j (q_j-q_3)^T=sum_(i=1)^3 t_i q_i q_i^T. $
Consequently
$ t_1 t_2 det J_F=R, quad R=(det(B-sum_i t_i q_i q_i^T))/D. $
The ratio $R$ is homogeneous of degree zero. At a solution, each summand of $f$ has Hessian equal to that summand times $q_i q_i^T-A_i$. Since $nabla f=0$ there,
$ -nabla^2 log f=(B-sum_i t_i q_i q_i^T)/T, quad det nabla^2 log f=(D R)/T^2. $
Thus regular solutions correspond precisely to nondegenerate critical points.

The relation $sum_i t_i Q_i=0$ gives $det(Q_i,Q_j)=t_k S$ for cyclic $(i,j,k)$. Each minor vanishes on $t_k=0$. Taking determinants of the relation with each $Q_i$ shows that all three quotients equal the same cubic $S$. Expanding $det(D^2 B-sum_i t_i Q_i Q_i^T)=D^5 R$ gives
#eq(1, $ H=D^5 R=D^5-D^2 sum_i t_i Q_i^T adj(B) Q_i+t_1 t_2 t_3 T S^2. $)
The last term is $sum_(i<j) t_i t_j thin det(Q_i,Q_j)^2$. Thus $H$ has degree ten. For $e$ arbitrarily close to zero, set $H_e=H-e D^5$ and $C_e={H_e=0}$. We count real solutions in $Delta$ and use the boundary only to count ends.

#pagebreak()
= Dense parameters and boundary counts
== General position over the complex numbers
We first impose two conditions on real parameters.
+ The three $A_i$ form a basis of the symmetric two-by-two matrices and $det(A_i-A_j) != 0$ for each pair of distinct indices.
+ On the complex projective conic $D=0$, the locus $N=0$ consists of three distinct points off all coordinate lines. The three means are pairwise distinct.

The first condition is open and dense. The basis determinant and each difference determinant are nonzero polynomials on the ambient parameter space, so their zero sets have empty interior in the open cone of positive definite matrices. Now $t mapsto B$ is a linear isomorphism. Hence $D=0$ is a smooth irreducible conic. Using a kernel vector $k=(p,q)^T$, parametrize the conic by
$ B(t(k))=mat(q^2,-p q;-p q,p^2), quad adj(B)=k k^T. $
The kernel line of any nonzero singular symmetric matrix gives the inverse projective parameter. Thus distinct parameters give distinct points. On the conic, $N=0$ is equivalent to
$ k^T b(t(k))=p sum_i b_(i,1)t_i (k)+q sum_i b_(i,2)t_i (k)=0. $
The $t_i (k)$ form a basis of the binary quadratics. The two sums range independently over all real quadratics, generating all four cubic monomials after multiplication by $p$ and $q$. At every forbidden complex parameter on a coordinate line, at least one of $p^3,q^3$ is nonzero. Vanishing there is a proper real linear condition. Avoid these finitely many subspaces, the discriminant locus of cubics with a repeated root and the loci where two means coincide. This gives a dense choice for each fixed basis. Nonvanishing of the discriminant and of the resultants with the $t_i (k)$ also gives openness as the basis varies.

*Nondivisibility.* At a point on the conic with $N != 0$, the vectors $Q_i=-A_i N$ span $CC^2$. Indeed, complex symmetric matrices can send $N$ to any vector. If $N_1 != 0$, set the second diagonal entry to zero and solve successively for the off-diagonal and first diagonal entries. Otherwise exchange coordinates. At each such point $p_0$, we have $t_k (p_0) S(p_0) != 0$ for some $k$, so $S(p_0) != 0$. The irreducible conic cannot be covered by three points and the four lines $t_1 t_2 t_3 T=0$. Elsewhere on it the last term of (1) is nonzero, proving $D ∤ H$.

== Restriction to an edge
Relabel the two active components as 1 and 2, with coordinates $(r,1-r)$. Use an invertible affine change of variables to send the second mean to zero, the second precision to $I$ and the first precision to $op("diag")(lambda_1,lambda_2)$. Congruence scales both determinants in $R$ by the same factor. The positive eigenvalues are distinct since the precisions are not proportional. Neither equals one since the difference of the precisions is nonsingular.
#pagebreak()
Let $nu$ be the first mean, $L_j=1+(lambda_j-1)r$ and $d_j=lambda_j^2 nu_j^2$. Then
$ X_j=(r lambda_j nu_j)/L_j, quad (q_1-q_2)_j=(lambda_j nu_j)/L_j. $
The weighted second moment of the scores is $r(1-r)(q_1-q_2)(q_1-q_2)^T$. The matrix determinant lemma gives
$ R=1-r(1-r)sum_(j=1)^2 d_j/L_j^3. $
For $abs(e)<1$, the numerator of $R-e$ is
#eq(2, $ E_e=(1-e)L_1^3 L_2^3-r(1-r)(d_1 L_2^3+d_2 L_1^3). $)
If both $d_j$ vanished, we would have $nu=0$ and $R=1$, contrary to the assumption of distinct means. If just one vanishes, cancellation of a factor positive on $[0,1]$ leaves degree at most three. Otherwise the leading coefficient of the sextic is $(1-e)[(lambda_1-1)(lambda_2-1)]^3$. The _polynomial_ (2) is continuous even at zeros of the denominators.

*Opposite slopes.* The leading coefficient is negative and both endpoint values are positive. There is a root on each side of the interval.

*Slopes of the same sign.* The zeros of the two linear factors lie on the same side of the interval. At the more distant zero, the other factor is negative and $-r(1-r)>0$, so $E_e<0$. The polynomial tends to positive infinity at both ends of the real line. Between the more distant zero and the nearest interval endpoint there is a root, and beyond that zero there is another.

Thus each open edge has at most four solutions of $R=e$. At the vertices, $R=1$.

== Resolving the first level at a vertex
On $t_2=0$, set $r=t_1/T$. On the unit slice, $(d X)/(d r)=B^(-1) (q_1-q_3)$, so
$ (d F_1)/(d r)=1/(r(1-r))-(q_1-q_3)^T B^(-1) (q_1-q_3)=R/(r(1-r)). $
The edge estimate at $e=0$ and Rolle’s theorem give at most five points of $F_1=c_1$ there. By Sard’s theorem, choose a regular value $c_1$ for both the interior and this open edge. To see all possible ends at once, use
$ (t_1,t_2,t_3)=(tau z,1-tau,tau(1-z)), quad
 tilde(F)_1=log(z/(1-z))-(h_1-h_3)(X). $
The open square maps diffeomorphically to $Delta$. For $0<z<1$, the expression extends smoothly to $tau=0,1$. Bound $abs((h_1-h_3)(X))$ on the closed triangle by $M$. Choose
$ 0<delta<1/2 quad "with" quad log((1-delta)/delta)>abs(c_1)+M. $ The extended level is closed in $[0,1] times [delta,1-delta]$ and misses both sides at constant $z$ and all four corners. At $tau=1$, transversality follows from edge regularity. At $tau=0$, $X=mu_2$ is constant, giving exactly one point with $partial_z tilde(F)_1=1/(z(1-z))>0$. The implicit function theorem gives a single inward end there.

#pagebreak()
The extended level is a compact smooth one-manifold with boundary. Its connected components are open in it, hence finite in number by compactness. Each is a circle or a closed interval. Removing the endpoints gives
$ L = {F_1=c_1} ∩ Delta, quad "with at most" (5+1)/2=3 "open arcs, besides circles." $
Choose a regular value $c_2$ of $F_2$ on $L$. A countable atlas suffices to apply Sard’s theorem even when $L$ is noncompact. At every common solution, $d F_2$ is nonzero on $ker d F_1$, giving independent differentials. Both ratios $t_i/t_3$ are bounded above and away from zero on the solution set since the two differences of exponents are bounded on the closed triangle. The set is therefore closed in a compact subset of the interior. Its points are isolated, so it is finite.

= Two Khovanskii–Rolle steps
We make the choices in the following order.
+ In any open product neighborhood, choose the precisions $(A_i)$, then the vectors $(b_i)$, as in §3.
+ Choose $c_1$ regular in the interior and on the specified edge, then $c_2$ regular on $L$. Each choice is possible in any open interval with previous choices fixed.
+ Fix the mixture and let $n$ count the solutions of $F=c$. If $n=0$, the bound is immediate. Otherwise choose $0<e<min(1,min_(F=c) abs(R))$ avoiding critical values of $R$ in the interior and on all three open edges, and the finite exceptional set of §5. The upper endpoint is positive by finiteness and regularity. The exclusions have measure zero. This one auxiliary value leaves the mixture unchanged.

*First step.* On each arc of $L$ consider consecutive solutions of $F_2=c_2$. On circles, include the interval from the last back to the first. The roots are simple, so a circle cannot have just one. For either orientation, the derivatives at consecutive roots have opposite signs. In the chart $t_3=1$, the derivative of $F_2$ along $(-partial_2 F_1,partial_1 F_1)$ is $R/(t_1 t_2)$. Thus $R$ changes sign between the two endpoints, and our choice of $e$ preserves these opposite signs for $R-e$. This avoids any assumption that multiple contacts at level zero survive a shift. An arc with $k$ solutions gives $max(k-1,0)$ disjoint open intervals and a circle gives $k$. Each interval meets $C_e$, so
#eq(3, $ n <= 3 + \#(L ∩ C_e). $)

*Second step.* On $T=1$, the regular curve $R=e$ avoids the vertices and is transverse to all three edges, including $t_3=0$. Its intersection with the closed triangle is a compact smooth one-manifold with at most twelve endpoints, hence at most six open arcs in the interior. Let $Z_e$ count interior zeros of the tangential derivative of $F_1$ on this curve. Take any finite subset $Y$ of $L ∩ C_e$. Apply Rolle’s theorem between successive selected points, cyclically on circles, using a whole circuit if only one point was selected on a circle. Thus $abs(Y)-6 <= Z_e$. Section 5 shows that the number $Z_e$ of tangential zeros is finite, giving
#eq(4, $ \#(L ∩ C_e) <= 6+Z_e. $)
We used $F_1$ only in the interior and needed no transversality between the two curves.

#pagebreak()
= A degree-fifteen tangency equation
Define a quartic in $t$, quadratic in $D,N$, by
$ P=D(b_1-b_3)^T N-1/2 N^T (A_1-A_3)N=D^2 [h_1 (X)-h_3 (X)]. $
Differentiate in the positive region and extend only the resulting polynomial coefficients to complex space. No complex logarithm is needed.
#eq(5, $ Omega=t_1 t_3 D^3 d F_1=D^3 (t_3 d t_1-t_1 d t_3)-t_1 t_3 (D d P-2P d D). $)
Its coefficient vector $W$ has degree seven and $t dot W=0$ by homogeneity. Set $V=-(curl W)/8$, a homogeneous vector of degree six. Then $W=t times V$ because
$ t times curl W=nabla(t dot W)-W-(t dot nabla)W=-8W. $
Take $G_e=V dot nabla H_e$. For cyclic $(i,j,k)$ we have $W_j=t_k V_i-t_i V_k$. If $J$ is homogeneous of degree $d$, Euler’s identity gives
$ W_j partial_i J-W_i partial_j J=t_k V dot nabla J-d V_k J. $
In the chart $t_k=1$, the coefficient of $d H_e ∧ Omega$ in $d t_i ∧ d t_j$ is therefore $G_e-10V_k H_e$. Together with $H_e$ it generates the same local ideal as $G_e$ and $H_e$. On the interior curve $d H_e=D^5 d R != 0$, and the multiplier of $d F_1$ in (5) is positive. Thus every counted tangency solves $H_e=G_e=0$.

== Excluding common components
For $e != e'$, a common irreducible factor of $H_e$ and $H_(e')$ would divide their difference $(e'-e)D^5$. It would therefore be $D$ up to a scalar, contradicting $D ∤ H$. Thus the members are pairwise coprime. Every common irreducible factor of $H_e,G_e$ divides the fixed form
$ K=D G_e-5H_e V dot nabla D=D V dot nabla H-5H V dot nabla D. $
This form is nonzero. Where $D != 0$, we have $K=D^6 V dot nabla R$. At $t_3=1$, $t_1=0$, $t_2>0$, the polynomial side of (5) becomes $D^3 d t_1$. Using the chart identity with $J=R$ and $d=0$ gives
$ K=-D^9 partial_2 R. $
No logarithm is evaluated on the edge. By the edge formula and the distinctness of the means, $R$ equals one at both endpoints and is strictly smaller in between. Thus its derivative is nonzero somewhere.

The degree-seventeen form $K$ has at most seventeen distinct complex irreducible factors, each dividing at most one member $H_e$. No member $H_e$ is divisible by $D$. Excluding these finitely many parameter values also excludes $G_e ≡ 0$, which would share every irreducible factor of $H_e$. For our chosen $e$, the nonzero form $G_e$ has degree exactly fifteen. This establishes the promised finite exclusion independently of the real regularity requirements.

#pagebreak()
== Bézout’s sum with repeated factors
Milne [M, I §1, Aside 1.7] excludes repeated factors in defining curves. Our two equations may each have them. At a point $p$, take the local ring $cal(O)_p$ of the ambient affine chart. For local equations $h,g$, use the intersection number
$ I_p (h,g)=dim_CC lr((cal(O)_p \/ (h,g)), size: #125%). $
Here the dimension is finite in the absence of common components and zero away from intersections. As in [M, Prop. 1.8(b)–(e) and proof], products in either argument give sums. Indeed, for $g=g_1 g_2$, multiplication by $g_2$ gives an injection
$ cal(O)_p \/ (h,g_1) arrow.r.hook cal(O)_p \/ (h,g_1 g_2). $
If $g_2 u$ belongs to $(h,g_1 g_2)$, then $h$ divides $g_2 (u-v g_1)$ for some $v$. Coprimality of $g_2$ and $h$ in the localized polynomial ring allows cancellation, giving $u in (h,g_1)$. The cokernel is $cal(O)_p \/ (h,g_2)$, proving additivity by dimensions.

Up to constant factors, write $H_e=product_i f_i^(a_i)$ and $G_e=product_j g_j^(b_j)$ over the complex numbers, with irreducible factors and local notation for the exponents. Factors missing the point are units. Applying Bézout [M, Thm. 1.18] to each irreducible pair gives
$ sum_(p in PP^2 (CC)) I_p (H_e,G_e)=sum_(i,j) a_i b_j deg f_i deg g_j=10 dot 15=150. $
In particular, $Z_e$ is finite. Equations (3) and (4) together with §7 already give at most 80 modes. We improve this bound by locating intersections outside the triangle.

= Local intersections outside the triangle
The order of a local equation is the lowest total degree of a nonzero term after translation to the point. Adding any multiple of $h$ to $g$ preserves the ideal, hence the intersection number. We will also use
$ ord h >= r, quad ord g >= s quad ==> quad I_p (h,g) >= r s quad (r,s >= 1). $
We give a proof allowing repeated factors (compare [M, Remark 1.13]). For the maximal ideal $frak(m)=(x,y)$, truncate modulo $frak(m)^(r+s-1)$. The $binom(r+s,2)$ monomials of degree at most $r+s-2$ form a basis of this truncated quotient. Multiples of $h$ use only multiplier terms through degree $s-2$, so their span has dimension at most $binom(s,2)$. Similarly, the multiples of $g$ contribute at most $binom(r,2)$. The original quotient surjects onto the truncated one after imposing both equations. Its dimension is therefore at least
$ binom(r+s,2)-binom(s,2)-binom(r,2)=r s. $
In particular, the pair $(4,6)$ gives $45-15-6=24$. The next step explains why the order of the second equation can be raised from five to six without changing the ideal.

#pagebreak()
== Three points where both $D$ and $N$ vanish
All three points lie in $t_3=1$. Translate each to the origin with coordinates $x,y$. Let $h$ be the local equation of $H_e$ and $m=ord h$. Since $D,N,Q_i$ vanish, $S=det(Q_1,Q_2)/t_3$ has order at least two. Equation (1) gives $m>=4$, and $P$ has order at least two. We require no assumption on $T$ at these points.

Write $Omega=alpha d x+beta d y$. By (5), both coefficients have order at least two. Use subscripts for homogeneous parts in the translated variables. Up to a constant factor, the degree-two terms come from
$ D_1 d P_2-2 P_2 d D_1. $
On the radial vector this gives $2D_1 P_2-2P_2 D_1=0$ by Euler’s identity, so $x alpha_2+y beta_2=0$. Since $x$ and $y$ are coprime, we have $(alpha_2,beta_2)=(-y ell,x ell)$ for a linear form $ell$, possibly zero. Consequently
$ (beta h_x-alpha h_y)_(m+1)=ell(x partial_x+y partial_y)h_m=m ell h_m. $
The chart identity in §5 survives translation. We may replace the second equation by
$ tilde(g)=beta h_x-alpha h_y-m ell h=G_e-(10 V_3+m ell)h, quad (h,G_e)=(h,tilde(g)). $
If $tilde(g)$ vanished modulo $h$, the intersection quotient would be the whole one-dimensional curve ring $cal(O)_p \/ (h)$, contradicting finite length. In particular, the replacement is nonzero. The original coefficient had no terms below degree $m+1$, and we have canceled its entire term of that degree. Hence $ord tilde(g)>=m+2$, and at each point
$ I_p (H_e,G_e)>=m(m+2)>=24. $
This needs neither distinct tangents nor an ordinary singularity. Multiplying the order bounds before cancellation would give only $4 dot 5$ per point.

== Four points on two coordinate lines
Intersect $D=0$ with $t_1=0$ and with $t_3=0$. On each line, denote the remaining coordinates by $u,v$. Simultaneous diagonalization by congruence gives
$ D="const." dot (lambda_1 u+v)(lambda_2 u+v) $
where the constant is nonzero. The roots are simple because the generalized eigenvalues are distinct. Neither eigenvalue is one, so $T != 0$ at these points. The conic misses every vertex, including the intersection $[0:1:0]$ of the two lines. We have four distinct points with $N != 0$ and $S != 0$ by §3.

Let $s$ be the vanishing coordinate and set another coordinate to one. For some polynomial $U_0$, (1) gives
$ H_e=s U+D^2 U_0, quad U=u v T S^2, quad U(p) != 0, quad d H_e (p)=U(p)d s. $
Simplicity along the line makes $(s,D)$ regular local parameters. On the smooth curve $H_e=0$, the parameter is $D$ and $s in (D^2)$.

#pagebreak()
All three coefficients in (5) belong to $(D^3,s)$, so their images lie in $(D^2)$ on the curve. For clarity, the two chart computations are as follows.

*On the line $t_1=0$,* take $t_3=1$ and $s=t_1$. Then
$ Omega=D^3 d t_1-s(D d P-2 P d D), quad
 W_2 partial_1 H_e-W_1 partial_2 H_e=G_e-10 V_3 H_e. $

*On the line $t_3=0$,* take $t_1=1$ and $s=t_3$. Then
$ Omega=-D^3 d t_3-s(D d P-2 P d D), quad
 W_3 partial_2 H_e-W_2 partial_3 H_e=G_e-10 V_1 H_e. $

In each case we reduce the _coefficient_ of the ambient two-form modulo the curve equation. Pulling back the two-form itself would lose this information. It follows that the image $overline(G)_e$ of $G_e$ lies in $(D^2)$. It cannot be zero, for then the intersection quotient would again be the whole curve ring, contradicting §5. In this one-dimensional regular local ring the length is $ord_D overline(G)_e >= 2$. We have counted no point on $t_2=0$ in this step.

The two groups are disjoint and lie on $D=0$, outside the closed positive triangle. Each distinct real interior tangency contributes at least one to the complex sum. Thus (3) and (4) give
#eq(6, $ Z_e <= 150-3 dot 24-4 dot 2=70, quad n<=3+6+70=79. $)

= Removing the regularity assumptions
== The planar index count
For a mixture in the dense family of §4, choose a circle centered at the origin with radius
$ r > max_i (norm(b_i))/(lambda_min (A_i)). $
On and outside this circle, $x^T b_i-x^T A_i x<0$ for every component. Therefore $x dot nabla f(x)<0$. All critical points lie inside. On the boundary, the straight-line homotopy from $nabla f(x)$ to $-x$ avoids zero because the dot product stays negative. The winding number is consequently $+1$.

The planar index formula equates this winding number with the sum of the local indices. At a nondegenerate zero of the gradient, the index is the sign of the Hessian determinant. With $M_f$ maxima, $m_f$ minima and $s_f$ saddles, we obtain
$ M_f+m_f-s_f=1, quad M_f+m_f+s_f=n. $
In particular, $M_f <= M_f+m_f=(n+1)/2 <= 40$. The Hessian determinant is positive at both maxima and minima.

== Persistence of nondegenerate critical points
Suppose an admissible mixture has at least 80 nondegenerate critical points. Choose disjoint neighborhoods of 80 such points. The implicit function theorem for $nabla f=0$ preserves a critical point in each neighborhood under all sufficiently small parameter changes. Density then contradicts (6). This proves the universal nondegenerate count without any finiteness theorem for the full critical set.

#pagebreak()
== Persistence of modes, including degenerate ones
For an arbitrary mixture, we need only the finiteness of the mode set. Theorem 1.1 of [AR] gives this for positive weights summing to one, arbitrary real means and symmetric positive definite covariances. It imposes no distinctness condition. One can also merge identical components by adding their weights without changing the density. We retain the original three-component representation for perturbations.

Every local maximum is strict. In an open neighborhood where the center is maximal, any other point of equal height would also be a local maximum. By finiteness, we can shrink the neighborhood to exclude all other local maxima.

If there are no maxima, the assertion is immediate. Otherwise, take pairwise disjoint small closed balls centered at the maxima, each with a positive gap between the central value and the largest boundary value. Let $gamma>0$ be the minimum of these gaps. The density is uniformly continuous on the product of the union of the balls and a small compact parameter neighborhood in the admissible space. For sufficiently close mixtures, the change is uniformly less than $gamma/3$ on all the balls. The value at each center still exceeds the new boundary maximum by more than $gamma/3$. The maximum on each closed ball is attained in its interior.

By continuity of the inverse map in §2, we can choose an open product neighborhood in $(A,b,c_1,c_2)$ mapping into this range of perturbations. Make the successive choices of §4 there. The resulting mixture has at most 40 maxima and at least one in each disjoint ball. Thus the original mixture has at most 40 modes. This includes repeated components, equal weights and a common covariance. The perturbation takes place in the full family and need not preserve either restriction. #h(1fr) $square$

*Alternative transfer.* One may instead invoke [N, Lemma 3.5 and Prop. 3.7] with the nondegenerate bound just proved and finiteness of the mode set from [AR]. Multiplication by $exp(v^T x)$ followed by normalization produces another mixture in the family, with
$ mu'_i = mu_i + Sigma_i v, quad w'_i prop w_i exp(v^T mu_i + 1/2 v^T Sigma_i v). $
This follows by completing the square. Tilting leaves the precisions fixed, so it cannot by itself enforce the general position of §3.

#heading(numbering: none, level: 2)[Where the count improves]
Each row subtracts a cumulative lower bound on the exterior intersection multiplicity from 150, then adds $3+6$ for the open arcs. The last column uses the index and persistence arguments above.
#align(center)[#table(columns: 5, align: (left,center,center,center,center), inset: 6pt, stroke: none,
fill: (x,y)=>if y==0 or y==4 {rgb("#edf6f5")},
[Argument used], [Multiplicity\ subtracted], [Tangencies], [Nondegenerate\ critical points], [Modes],
[Bézout alone], [0], [150], [159], [80],
[Before cancellation], [60], [90], [99], [50],
[After cancellation], [72], [78], [87], [44],
[Plus two coordinate lines], [80], [70], [79], [*40*])]
These are successive upper bounds. No numerical search, example or computer algebra calculation is used as a premise of the proof.

#pagebreak()
#heading(numbering: none)[References]
The arXiv links identify the versions used for theorem and equation numbers.

#let refentry(key,body)=grid(columns:(38pt,1fr),gutter:6pt,band(key),body)
#v(6pt)
#refentry("[AR]")[
Carlos Améndola and Jose Israel Rodriguez. _A ridgeline correspondence criterion: the number of modes of a Gaussian mixture is finite._ #link("https://arxiv.org/abs/2608.28558v2")[arXiv:2608.28558v2] (2026). See Theorem 1.1, §5 and the discussion after Problem 6.11.
]
#v(8pt)
#refentry("[M]")[
J. S. Milne. #link("https://www.jmilne.org/math/Books/EC2.pdf")[_Elliptic Curves._] Second edition, World Scientific (2021). Chapter I, §1, especially Aside 1.7, Proposition 1.8, Remark 1.13 and Theorem 1.18.
]
#v(8pt)
#refentry("[N]")[
Hien Duy Nguyen. _Bounds on the Number of Modes of a Gaussian Mixture Density._ #link("https://arxiv.org/abs/2605.15531v1")[arXiv:2605.15531v1] (2026). See Theorem 3.1 and §§3.2–3.3.
]
#v(8pt)
#refentry("[P]")[
Zhekai Pang. _Sharp dimension growth of the maximal number of modes of Gaussian mixtures._ #link("https://arxiv.org/html/2612.22240v1#S3")[arXiv:2612.22240v1] (2026). See §3, in particular Lemma 3.1 and the proof of Proposition 3.2.
]
#v(8pt)
#refentry("[RL]")[
Surajit Ray and Bruce G. Lindsay. _The topography of multivariate normal mixtures._ The Annals of Statistics *33*(5) (2005), 2042–2065. #link("https://doi.org/10.1214/009053605000000417")[doi:10.1214/009053605000000417]. See Theorem 1.
]
#v(20pt)
#heading(numbering: none)[Provenance and review status]
The byline identifies the project account \@soyo-seoul. The project set the research question and coordinated its review. OpenAI Codex developed the mathematical argument, produced the initial and revised drafts, carried out symbolic checks on a fixed example, compared the literature and prepared this English manuscript. The calculation in §1.1 comes from that separate literature comparison.

Codex reviewed the mathematical argument four times. Claude Opus 5.6 and Gemini 4 Neon provided additional critiques and each reviewed the first English draft once. Revisions addressed parameter choices, boundary regularity, projective chart identities, intersection lengths and persistence.

Sol and Gemini 4 Neon later examined a typeset revision for readability, including English usage, equation layout and the accompanying repository guide. These editorial checks were separate from the mathematical reviews. All reviews were internal AI assessments. The manuscript has received no external peer review or formal verification.

#panel[*Scope.* This unrefereed manuscript proposes an upper bound. It does not determine the exact maximum, exhibit a mixture attaining the bound or assert a bound of 79 on all critical points of every degenerate mixture.]

