# A separating cylinder for the connectedness locus of quadratic Hénon maps

**Theorem.** For \(f=f_{c,b}:(x,y)\mapsto(x^2+c-by,x)\), with \(c,b\in\mathbb C\) and \(|b|=1\), the set \(J=\partial K^+\cap\partial K^-\) is disconnected. Here \(K^\pm\) are the sets of points with bounded forward and backward orbit respectively. Consequently the locus of connected Julia sets in the full parameter space \(\mathbb C^2\), including the polynomial slice \(b=0\), is disconnected.

The proof is computer assisted. We give two sufficient tests for disconnection and a covering by closed boxes on each of which one test succeeds. The certificate is embedded in the accompanying Python verifier. All inequalities used to accept a box are certified by integer arithmetic.

## Reduction to the cylinder

For \(b\ne0\) put \(T_b(x,y)=(y/b,x/b)\). Direct substitution gives
\[
 f_{c/b^2,1/b}\,T_b f_{c,b}=T_b.
\]
Thus \(T_b\) conjugates the inverse to another member of the family, interchanging the two bounded-orbit sets and preserving connectedness of \(J\). Complex conjugation of both coordinates also preserves this property while conjugating both parameters.

The origin gives a connected Julia set on the inside, by the unit circle Julia set of \(z^2\). To find a parameter on the outside, take \(c=0\) and a sufficiently small **nonzero** Jacobian \(a\). The small-perturbation theorem of Hubbard and Oberste-Vorth identifies \(J_{0,a}\) with the inverse limit of the unit circle under squaring. The connected quotient description in [Radu and Tanase, Theorem 5.2](https://doi.org/10.1186/s13663-016-0528-1) also suffices. In their coordinates write \(H_t(x,y)=(x^2+ty,tx)\). For \(t\ne 0\), \(S_t(x,y)=(x,ty)\) satisfies \(H_t S_t=S_t f_{0,-t^2}\), so we can take \(a=-t^2\) with \(t\) sufficiently small. The polynomial is hyperbolic because its only finite critical point is a superattracting fixed point. The inverse limit is connected, being the nested intersection in the product of circles of the compact connected sets imposing just the first \(m\) bonding relations. Inverting gives \((0,1/a)\) on the outside. Once the cylinder is excluded, the two strict inequalities on \(|b|\) give disjoint, nonempty, relatively open sets covering the locus.

## Consequences of connectedness at unit Jacobian modulus

Suppose now \(|b|=1\) and \(J\) is connected. Write \(U^+=\mathbb C^2\setminus K^+\), and \(G^+\) for the forward escape-rate Green function normalized by \(G^+\circ f=2G^+\). It is positive and pluriharmonic on \(U^+\) and zero on \(K^+\). We use the following results of [Bedford and Smillie, *Polynomial diffeomorphisms of complex two-space VI. Connectivity of J*](https://arxiv.org/pdf/math/9612203).

* By Theorems 0.2 and 0.1 every component of \(W^u(P)\cap U^+\) for **any** periodic saddle \(P\) is simply connected in the intrinsic unstable plane. This applies to the inverse as well, by the conjugacy above.
* Theorems 4.11 and 4.12, with the invariant probability uniformly distributed on the orbit of \(P\), imply that there are only finitely many such components and that \(G^+\) restricted to each is a minimal positive harmonic function. The measure is hyperbolic of index one and every atom has positive mass, so these conclusions hold at \(P\) itself. There is at least one component. Otherwise the entire unstable parametrization would be bounded, contradicting Liouville's theorem. Indeed the supremum \(R\) of the coordinate moduli on any bounded full orbit satisfies \(R^2\le 2R+|c|\).

On each component \(O\), a conformal coordinate \(w\) onto the right half-plane has \(G^+=\Re w\). Indeed \(O\) is a proper simply connected plane domain, and the minimal positive harmonic functions on a disk are positive multiples of Poisson kernels by the Poisson representation. In particular,
\[
 \text{there is no critical point of } G^+|_{W^u(P)}
 \text{ in } W^u(P)\cap U^+. \tag{1}
\]
The use of periodic measures here is important. A statement only for almost every point of the maximal entropy measure would not suffice.

### A multiplier bound

Let \(P\) be a saddle fixed by \(f^n\), with expanding eigenvalue \(\lambda\), \(a=\log|\lambda|>0\) and \(D_n=n\log 2\). In the intrinsic unstable coordinate \(z\) centered at \(P\), \(f^n\) acts by \(z\mapsto\lambda z\). This is the usual entire unstable parametrization obtained by iterating the local one-dimensional linearization outwards. Take any one component \(O\) and let \(q\ge1\) be its least period under this multiplication. The induced half-plane automorphism for \(\lambda^q\) has real part \(2^{nq}\Re w\), so after translating the imaginary origin it is multiplication by \(2^{nq}\). Let \(\phi\) be the inverse half-plane coordinate into \(O\) in the \(z\)-plane. On the strip \(|\Im \zeta|<\pi/2\) set \(\psi(\zeta)=\log\phi(\exp\zeta)\). A branch exists since \(0\notin O\). For some integer \(p\),
\[
 \psi(\zeta+qD_n)=\psi(\zeta)+q\log\lambda-2\pi i p .
\]
The rectangle \(0<\Re\zeta<qD_n\) in this strip maps injectively to the flat torus with periods \(2\pi i,\log\lambda\) via \(\psi\). Indeed if two values differ by a lattice vector, the corresponding points of \(O\) differ by multiplication by \(\lambda^m\), so \(q\mid m\) by the component period. Their real strip coordinates then differ by \(mD_n\), forcing \(m=0\), and the exponential is injective on the strip. The image area is at most \(2\pi a\). On every horizontal segment Cauchy–Schwarz bounds the integral of \(|\psi'|^2\) below by \(|q\log\lambda-2\pi ip|^2/(qD_n)\). Integrating over the strip height gives the necessary inequality
\[
 (qa-D_n)^2+\operatorname{dist}(q\arg\lambda,2\pi\mathbb Z)^2
 \ \le\ D_n^2 . \tag{2}
\]
In particular \(qa\le 2D_n\). Since the determinant is \(b^n\), the expanding multiplier of the inverse iterate is \(\lambda/b^n\). It must satisfy (2) as well, possibly with a different \(q\).

## The periodic multiplier test

Put \(A=1+b\). The two fixed points have both coordinates equal to a root \(x\) of \(x^2-Ax+c=0\). The trace of the derivative is \(2x\). If a multiplier has modulus greater than one, (2) gives modulus at most 4. Its partner has reciprocal modulus. If both have unit modulus their sum has modulus at most 2. Hence in all cases \(2|x|\le 4+1/4\) by monotonicity of \(r+1/r\) on \(r\ge1\). Multiplying the two roots gives
\[
 |c|\le(17/8)^2<5 .
\]
Complex conjugation therefore reduces the entire remaining search to the closed upper semicircle for \(b\) and the square \([-5,5]^2\) for \(c\).

For a second test take \(x,y\) to be the roots of \(u^2+Au+A^2+c=0\). Then \(x^2+c=Ay\) and \(y^2+c=Ax\), so \(f^2\) fixes \((x,y)\), even for a repeated root. Its derivative has trace \(4xy-2b=4(A^2+c)-2b\). With \(n=1,2\) and \(z\) the corresponding half-trace, the multipliers are \(z\pm\sqrt{z^2-b^n}\). Either one certified to have modulus above one suffices to apply (2). A parameter box is excluded if for one of these tests either that multiplier or its inverse-iterate partner violates (2) for every positive integer \(q\).

### Certified arithmetic for the multiplier test

Here are the error bounds for the routine `prune`. A triple \((x,y,r)\) means a complex disk with center \((x+iy)/S\) and radius \(r/S\), \(S=2^{48}\). We count errors in grid units. The Euclidean length of an integer pair is bounded by the integer square root of its squared length and that integer plus one. The function \(b=s(1+it)/(1-it)\) with sign \(s=\pm1\) has speed at most 2. Rounding \(t\) down, rounding each coordinate of \(b\) down, and rounding twice the input half-width via twice its floor cost less than \(2+\sqrt2+2<6\) units altogether. The square for \(c\) is enclosed in the input disk as detailed below, with three units for rounding. Sums propagate radii by the triangle inequality. For a product use upper bounds for center lengths times opposite radii plus the product of radii, adding three units after flooring for both center and radius rounding. Halving a disk uses two extra units.

For a square root let \(w\) be the proposed integer pair viewed as a complex number. For any actual radicand \(v\) in physical units the code bounds \(|w^2-S^2v|\) above by an integer \(E\). The smaller distance \(d\) from \(w\) to the two roots of \(S^2v\) satisfies \(d^2\le E\) by factoring. If \(E<m^2\), \(m=\lfloor|w|\rfloor\), the farther root has distance at least \(2m-d\), so \(d\le m-\sqrt{m^2-E}\). Both bounds are rounded outwards. The other root is enclosed by negation. Thus branch crossings do not matter. Multiplication by \(\overline{b^n}\) encloses the inverse-iterate partner.

For a multiplier disk with integer radius \(r\) and floored center length \(m\), require \(m-r>S\). If \(m-r>S\,2^{2n}\), (2) already fails. Otherwise only disks with \(m\le128S\) are tested further. Integrating \(1/z\) along a radius bounds the perturbation in each log coordinate by \(r/(m-r)\), with another \(1/(m-r)\) for flooring the center length in the real logarithm.

The series routine uses the odd powers through 41 for arctangent or hyperbolic arctangent with argument in \([0,1/2]\). The input floor costs less than one unit and its squared value rounded down has error at most two. In the recurrence for powers the error stays below four units, since the multiplier has magnitude at most \(1/4\), the true odd power at most \(1/2\), and the product floor costs less than one unit. The 21 divisions and the tail bounded by \(2^{-43}\cdot4/129\) give total error less than 256 units per series. The identities used are
\[
 \pi=16\arctan(1/5)-4\arctan(1/239),\qquad
 \log 2=2\operatorname{atanh}(1/3).
\]
The center log modulus uses at most seven copies of \(\log2\) plus \(2\operatorname{atanh}((u-1)/(u+1))\) after reduction to \(1\le u<2\). The unsigned principal angle uses reflection to the first octant and \(\arctan t=\pi/4-\arctan((1-t)/(1+t))\) when \(t>1/2\). The allowance \(10^5\) units in each quantity exceeds all these errors including integer divisions.

Thus the real log and angle errors in grid units are bounded by
\(e=\lfloor(r+1)S/(m-r)\rfloor+10^5\). Denote the computed log and unsigned angle by \(l,\theta\), and the computed constants by \(P\) for \(\pi\) and \(D\) for \(D_n\), all in grid units. If \(l-e>0\), only \(q\le 2(D+n10^5)/(l-e)\) need testing. If this bound is too large the test simply declines. Lower bounds for the two absolute deviations on the left of (2), in grid units, are
\[
 (|ql-D|-qe-n10^5)_+,\qquad
 (\operatorname{dist}(q\theta,2P\mathbb Z)-q(e+2\cdot10^5))_+ .
\]
Indeed a nearest integer multiple for an unsigned true angle in \([0,\pi]\) has index at most \(q\), and distance modulo a period is Lipschitz in the angle. The comparison is strict against the squared upper radius \((D+n10^5)^2\). This proves soundness of every multiplier exclusion.

## The escaping tangency test

We give the second exclusion test for \( |b|=1 \). Write the orbit as
\[
 x_{j+1}=x_j^2+c-bx_{j-1},
 \qquad f^j(x_0,x_{-1})=(x_j,x_{j-1}).
\]
The test produces a point escaping in positive time on the unstable manifold of a periodic saddle. Its unstable tangent contracts along the escaping orbit, forcing the derivative of the forward Green function on the manifold to vanish.

### The two ends of the orbit

Fix \(N=6\) and an integer \(p\ge1\). The finite unknowns are \(x_{-N},\ldots,x_p\) and \(h_j\) for \(-N\le j\le p\), \(j\ne0\). Use closed disks of centers \(X_j,H_j\) and strictly positive radii \(R_j,S_j\) for these variables. The reference parameters \(B,C\) and errors \(\beta,\gamma\) satisfy
\[
 |b-B|\le\beta,\qquad |c-C|\le\gamma,\qquad |b|=1 .
\]
The centers need not solve any equations exactly.

For the past, use a list \(A_0,\ldots,A_{q-1}\), read cyclically, and a common radius \(T>0\). The center at time \(-N-1\) is \(A_0\), and earlier indices follow the list backwards. Write
\[
 m_*=\min_i |A_i|-T,\qquad
 W_i=
 \begin{cases}
 \max(T,|X_{-N}-A_{1\bmod q}|+R_{-N})&i=0,\\
 T&i\ne0 .
 \end{cases}
\]
Require \(m_*>1\) and, for every phase \(i\),
\[
 |A_i^2+C-A_{i+1}-B A_{i-1}|+\gamma+\beta|A_{i-1}|
    +T^2+T+W_i < 2|A_i|T. \tag{A}
\]
For each choice of \(x_{-N}\) in its disk there is a unique earlier sequence in the prescribed disks. Indeed, at time \(j\le-N-1\) of phase \(i\), set \(x_j=A_i+e_j\) and use the simultaneous substitution
\[
 e_j\longmapsto
 \frac{x_{j+1}+b x_{j-1}-c-A_i^2-e_j^2}{2A_i}.
\]
Condition (A) gives strict invariance of the product of disks. The Lipschitz constant in the supremum norm is at most \(\rho=(1+T)/\min_i|A_i|<1\). The unique fixed point depends continuously on the boundary value and holomorphically on a neighborhood of its disk by strictness of the inequalities and uniform convergence of the substitutions.

The same contraction on cyclic sequences gives a periodic orbit in these disks. The periodic orbit is a saddle. At each step the derivative sends a vector \((v,w)\) with \(|w|\le|v|\) and \(v\ne0\) to \((2x_jv-bw,v)\), whose first coordinate has magnitude at least \((2m_*-1)|v|\). The return map on the closed disk of slopes \(w/v\) thus has a fixed point, by Brouwer's theorem, with expanding eigenvalue. The other eigenvalue contracts since the determinant of the return has modulus one. This applies even if the least period is smaller than \(q\).

The disk \(x_{-N}\mapsto(x_{-N},x_{-N-1})\) lies on the unstable manifold of that saddle with the corresponding phase. In fact, after \(k\) substitutions started from the periodic sequence, all coordinates more than \(k\) steps from the boundary still agree with the periodic orbit. The remaining error is at most \(2T\rho^k\). Thus sufficiently far backward images stay in the defining neighborhood of the local unstable manifold under all further backward returns and converge to the saddle. This holds uniformly on the holomorphic disk.

The tangent slope of this disk is \(h_{-N-1}\), found from
\[
 h_j=\frac{1}{2x_j-bh_{j-1}},\qquad j\le-N-1 .
\]
Indeed the right side sends the unit disks into disks of radius \(d_-=(2m_*-1)^{-1}<1\), with Lipschitz constant at most \(d_-^2\). This determines a unique sequence in the closed unit disks. Its products \(h_{-N-1}\cdots h_j\) solve the differentiated recurrence with boundary derivative one. To see uniqueness, the difference \(a_j\) between two bounded solutions satisfies \(2x_j a_j=a_{j+1}+b a_{j-1}\), with \(a_{-N}=0\), so its supremum norm is at most \(1/m_*\) times itself. The actual derivatives are bounded by the uniform holomorphic extension and Cauchy's estimate. This proves the claimed slope.

For the future require
\[
 e_*:=|X_p|-R_p>\max\big\{|X_{p-1}|+R_{p-1},\
                  1+\sqrt{1+|C|+\gamma}\big\}. \tag{B}
\]
Then \(|x_j|\) increases to infinity for \(j\ge p\), since
\(|x_{j+1}|\ge |x_j|^2-|x_j|-|c|\) and \(e_*^2-2e_*-|c|>0\).
The equations
\[
 h_j=\frac{1}{2x_j-bh_{j+1}},\qquad j\ge p+1
\]
determine a sequence in the unit disks, bounded by \(d_+=(2e_*-1)^{-1}<1\). Finite continued fractions with any terminal value of modulus at most one converge uniformly for each fixed index, since each step contracts by at most \(d_+^2\). Thus \(h_{p+1}\) is continuous in the two terminal coordinates. The same uniform convergence gives continuity of \(h_{-N-1}\) in the past boundary value.

### Finite equations and the tangency

For \(j\ne0\) put \(k(j)=j+\operatorname{sgn}(j)\). With the boundary values just constructed, let \(F\) denote the square system with rows
\[
\begin{aligned}
 P_j&=x_j^2+c-x_{j+1}-b x_{j-1} &&(-N\le j<p),\\
 P_p&=2x_0-b(h_{-1}+h_1),\\
 Q_j&=h_j(2x_j-bh_{k(j)})-1&&(-N\le j\le p,\ j\ne0).
\end{aligned} \tag{C}
\]
A zero of \(F\) represents an orbit on the unstable manifold above. At negative indices the equations \(Q_j=0\) propagate its tangent slopes, each denominator being nonzero. Explicitly, a tangent \((v_j,v_{j-1})\) with \(v_j\ne0\) and slope \(v_{j-1}/v_j=h_{j-1}\) is carried to \((v_j/h_j,v_j)\). Thus at time zero the tangent has a generator \((v_0,v_{-1})=(1,h_{-1})\). The equation \(P_p=0\) gives \(v_1=b h_1 v_0\) for the derivative sequence \(v_{j+1}=2x_jv_j-bv_{j-1}\). Since \(2x_j-1/h_j=b h_{j+1}\) for \(j>0\), the relation \(v_j=b h_j v_{j-1}\) holds for every \(j\ge1\), including the infinite tail. Consequently \(v_j\to0\).

At this escaping point the derivative of \(G^+\) along the unstable manifold is zero. Indeed \(2^{-j}\log|x_j|\) converges locally uniformly to \(G^+\) in a local holomorphic coordinate on that manifold. On a small disk condition (B) still puts all points in the forward escape region at time \(p\). There the ratio \(x_{j+1}/x_j^2=1+(c-bx_{j-1})/x_j^2\) stays bounded above and away from zero in modulus, by the strict escape inequalities. The resulting series of differences of normalized logarithms is uniformly summable. The logarithms are harmonic, so their first derivatives converge on smaller disks. In the coordinate with initial tangent \((1,h_{-1})\) their complex derivatives are \(2^{-j-1}v_j/x_j\), tending to zero. This contradicts the necessary condition for connectedness on an unstable manifold.

### Checking existence by a finite disk inclusion

Order the coordinates \(x_j\) first, then \(h_j\), in increasing index within each group. Order the rows \(P_j,Q_j\) in the same way. Denote the vector of radii in this order by \(r\). For evaluating the finite polynomial in (C) at the centers use the auxiliary constants
\[
 X_{-N-1}=A_0,\qquad H_{-N-1}=H_{p+1}=0 .
\]
Let \(F_0\) be the resulting value at \(B,C,X,H\). Write \(J,F_b,F_c\) for the finite-variable Jacobian and the two parameter columns there, **holding the auxiliary constants fixed**.

If the finite-variable deviation is \(u\) with \(|u|\le r\) componentwise, the actual system has the expansion
\[
 F=F_0+Ju+F_b(b-B)+F_c(c-C)+\mathcal E.
\]
Here \(|\mathcal E|\le E\) componentwise with
\[
\begin{aligned}
 E(P_j)&=R_j^2+
 \begin{cases}T&j=-N,\\ \beta R_{j-1}&-N<j<p,\end{cases}\\
 E(P_p)&=\beta(S_{-1}+S_1),\\
 E(Q_j)&=S_j(2R_j+S_k)+
   \beta(S_j|H_k|+|H_j|S_k)
   +\mathbf 1_{\{k=-N-1\ \mathrm{or}\ k=p+1\}} |H_j| S_k ,
\end{aligned} \tag{D}
\]
where \(k=k(j)\), \(S_{-N-1}=d_-\) and \(S_{p+1}=d_+\). The exterior coordinate in \(P_{-N}\) has error at most \(T\), multiplied by \(b\) of modulus one. For \(Q_j\) the product of the two slope errors also has coefficient \(-b\). The terms linear in one slope error and in \(b-B\) give the two terms with coefficient \(\beta\). For an exterior slope the linear term in its error was omitted from \(J\), hence the final summand using \(|b|=1\).

The verifier proposes a complex dyadic square matrix \(U\) and checks the strict componentwise inequality
\[
 |UF_0|+\beta|UF_b|+\gamma|UF_c|+|I-UJ|r+|U|E<r. \tag{E}
\]
Absolute values of matrices are entrywise. This test alone validates the proposed matrix. In fact \(I-UJ\) has norm less than one for \(\|u\|=\max_i |u_i|/r_i\), so \(UJ\) is invertible and hence \(U\) is invertible. By (D) and (E) the continuous map \(u\mapsto u-UF\) sends the closed product of disks into itself. Brouwer's theorem gives a fixed point, which is a zero of \(F\). No derivative of the boundary functions is needed in this inclusion. In particular there is no lower bound on \(|x_j|\) required in the finite middle portion of the backward orbit.

### Finite cover and replay

The initial boxes are the products of four equal intervals for \(s t\in[0,1]\), eight equal intervals for each of \(\operatorname{Re} c,\operatorname{Im} c\in[-5,5]\), and a sign \(s=\pm1\). The parameter \(b=s(1+it)/(1-it)\) runs over the closed upper semicircle. Each subdivision bisects all three intervals. Shared faces are included. The tree is read in preorder with one of three tags. A branch has exactly eight children. A multiplier leaf invokes the periodic multiplier exclusion. A fold leaf carries the integers \(p,q\), the cyclic list, finite centers and radii, and the common tail radius, and must pass (A), (B), and (E). A missing record, extra record, unknown tag or failed test causes rejection.

For a box of half-widths \(h,r_c,r_c\) centered at \(t_0,C\), the radius \(1.4150390625\,r_c\) encloses the parameter square. The bound
\[
 |b(t)-b(t_0)|\le \frac{2h}{1+(|t_0|-h)^2}
\]
follows from \(|b'(t)|=2/(1+t^2)\), since the interval lies on one side of zero. In the fold test all dyadics representing the box are exactly representable, even at the permitted depth 18. The working denominator is \(D=2^{39}\). The two coordinates of \(b(t_0)\) are rounded down to the grid of step \(1/D\), and three grid units are added after rounding the displayed radius down. The \(c\) radius is enlarged by one unit. Euclidean norms of Gaussian integers are bounded below by the integer square root of the squared norm and above by that integer plus one. The lower bounds in (A) and (B) are used in the denominators for \(d_-,d_+\), with each result rounded upwards.

The code uses integer numerators with denominator \(D\) for the centers, radii, and proposed matrix, \(D^2\) for \(J,F_b,F_c\), \(D^3\) for \(F_0,E\), and \(D^4\) for the row comparisons in (E). The routine `proposal` uses floating point arithmetic to suggest the columns of \(U\), by solving first for the backward variations, then the forward variations and slopes, then the tangency constraint. All entries are rounded to integers before any acceptance test on the matrix. Even a poor proposal cannot cause false acceptance, since the residual matrix in (E) is computed from scratch by integer arithmetic.

The standalone verifier `verify_pc1584.py` contains the tree and all witnesses in a compressed byte string. Running `python3 -I -B verify_pc1584.py` checks 512 roots, 2,178 subdivisions, 7,591 multiplier leaves and 8,167 fold leaves. The two leaf counts sum to \(512+7\cdot2178=15758\). No sampling assumption or information about the search that suggested the witnesses enters this inclusion proof.

Every parameter on the cylinder is now excluded by (1), (2), or the fixed-point bound. The separation proved at the beginning follows. \(\square\)
