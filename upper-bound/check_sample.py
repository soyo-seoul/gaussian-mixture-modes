"""Exact polynomial and resultant checks for the upper-bound sample."""

# Based on the calculation developed with OpenAI Codex for @soyo-seoul.
import sys
from math import comb

if not __debug__:
    raise SystemExit("Run with assertions enabled (without -O or -OO).")

print("Python", sys.version.split()[0])
# Sparse integer polynomials in t1,t2,t3.
zero = (0, 0, 0)
def unit(i):
    return tuple(int(j == i) for j in range(3))

class Poly(dict):
    def __add__(self, other):
        r = Poly(self)
        if isinstance(other, int):
            other = {zero: other}
        for k, v in other.items():
            r[k] = r.get(k, 0) + v
            if not r[k]:
                del r[k]
        return r
    __radd__ = __add__
    def __neg__(self):
        return self * -1
    def __sub__(self, other):
        return self + (-other)
    def __rsub__(self, other):
        return -self + other
    def __mul__(self, other):
        if isinstance(other, int):
            return Poly({k: v*other for k, v in self.items() if other})
        r = {}
        for (a,b,c), u in self.items():
            for (d,e,f), v in other.items():
                k = a+d, b+e, c+f
                r[k] = r.get(k,0) + u*v
        return Poly({k:v for k,v in r.items() if v})
    __rmul__ = __mul__
    def __pow__(self, n):
        r = Poly({zero:1})
        for _ in range(n):
            r = r*self
        return r
    def diff(self, i):
        return Poly({tuple(a-b for a,b in zip(k,unit(i))):k[i]*v
                     for k,v in self.items() if k[i]})
    def strip(self, i):
        assert all(k[i] for k in self)
        return Poly({tuple(a-b for a,b in zip(k,unit(i))):v for k,v in self.items()})
    def hom(self, n):
        return bool(self) and all(sum(k)==n for k in self)
    def subst(self, xs):
        return sum(c*xs[0]**i*xs[1]**j*xs[2]**k for (i,j,k),c in self.items())
    def order(self):
        return min(i+j for i,j,k in self)

t = u,v,w = [Poly({unit(i):1}) for i in range(3)]
I = range(3)
A = [(1,0,1), (2,0,3), (4,1,5)]
b = [(-9*x-26*y-24*z,x) for x,y,z in A]
assert all(a > 0 and a*c > d*d for a, d, c in A)
print("A (xx,xy,yy) =", A, "b =", b)
def mix(values):
    return [sum(x*y for x,y in zip(t,col)) for col in zip(*values)]
def mv(M,x):
    a,b,c=M
    return a*x[0]+b*x[1], b*x[0]+c*x[1]
def dot(x,y):
    return sum(a*b for a,b in zip(x,y))
def det(x,y):
    return x[0]*y[1]-x[1]*y[0]
def symdet(M):
    return M[0]*M[2]-M[1]**2
def grad(p):
    return [p.diff(i) for i in I]

B = a,d,c = mix(A)
D = symdet(B)
adj = c,-d,a
N = mv(adj,mix(b))
Q = [tuple(j*D-h for j,h in zip(bi,mv(Ai,N))) for bi,Ai in zip(b,A)]
assert all(not f for f in mix(Q))
S = det(Q[0],Q[1]).strip(2)
assert all(det(Q[i-2],Q[i-1])==t[i]*S for i in I)
H = D**5-D**2*dot(t,[dot(q,mv(adj,q)) for q in Q])+u*v*w*sum(t)*S**2
outer = mix([(x*x,x*y,y*y) for x,y in Q])
assert H == symdet([D**2*x-y for x,y in zip(B,outer)])
assert D.hom(2) and S.hom(3) and H.hom(10)
# Twice the rational numerator, and twice the 1-form.
P = [2*dot(bi,N)*D-dot(N,mv(Ai,N)) for Ai,bi in zip(A,b)]
def omega(i):
    p = P[i]-P[2]
    return [2*D**3*(w*t[i].diff(j)-t[i]*w.diff(j))-
            t[i]*w*(D*p.diff(j)-2*p*D.diff(j)) for j in I]
W = omega(0)
assert not dot(t,W)
assert det(W,omega(1)) == 4*w**2*D*H
# V is scaled by 8, H_e is scaled by 7 (e=1/7).
V = [W[i-2].diff((i+2)%3)-W[i-1].diff((i+1)%3) for i in I]
assert all(t[i-2]*V[i-1]-t[i-1]*V[i-2]==8*W[i] for i in I)
h = 7*H-D**5
g = dot(V,grad(h))
assert w*g-10*V[2]*h == 8*(W[1]*h.diff(0)-W[0]*h.diff(1))
assert all(coefficient.hom(7) for coefficient in W), "Degree of W"
assert all(coefficient.hom(6) for coefficient in V), "Degree of V"
assert h.hom(10) and g.hom(15)
print("Exact determinant, Jacobian, cross product, chart identities OK")
print("Degrees D,S,H,W,V,G_e = 2,3,10,7,6,15")
pts = []
for q in (2,3,4):
    x,y,z = 3*q*q+2*q-2, 1-q*q+q, -q
    assert all(p.subst([x,y,z])==0 for p in [D,*N])
    pts.append((x,y,z))
    # local chart t=(x+u,y+v,z) at the base point
    loc = [u+x,v+y,z]
    f = h.subst(loc)
    aa,bb = [p.subst(loc) for p in W[:2]]
    m = f.order()
    ell = Poly({k:e for k,e in bb.items() if sum(k)==2}).strip(0)
    corrected = bb*f.diff(0)-aa*f.diff(1)-m*ell*f
    assert (m, corrected.order()) == (4, 6)
    print("base",pts[-1],"orders H_e, corrected polar =",m,corrected.order())

# Independent resultant check over a finite field in the chart
# t=(X-13Y,1,Y). Univariate arrays are in ascending order.
p = 1000003
assert all(p%i for i in range(2,1001))
def project(f,n,x):
    row = [0]*(n+1)
    for (i,j,k),a in f.items():
        for r in range(i+1):
            row[r+k] += a*comb(i,r)*(-13)**r*x**(i-r)
    return [a%p for a in row]

def resultant(x):
    a,b = project(h,10,x), project(g,15,x)
    assert a[-1] and b[-1]
    M = [[0]*j+f+[0]*(24-j-len(f)+1)
         for f in (a,b) for j in range(26-len(f))]
    res = 1
    for i in range(25):
        j = next((j for j in range(i,25) if M[j][i]),None)
        if j is None:
            return 0
        if j!=i:
            M[i],M[j] = M[j],M[i]
            res = -res
        res = res*M[i][i]%p
        inv = pow(M[i][i],-1,p)
        for row in M[i+1:]:
            if row[i]:
                k = row[i]*inv%p
                for j in range(i,25):
                    row[j] = (row[j]-k*M[i][j])%p
    return res

def trim(a):
    while a and not a[-1]:
        a.pop()
    return a
def mul(a,b):
    c = [0]*(len(a)+len(b)-1)
    for i,t0 in enumerate(a):
        for j,t1 in enumerate(b):
            c[i+j] = (c[i+j]+t0*t1)%p
    return trim(c)
def divrem(a,b):
    r = a[:]
    q = [0]*max(0,len(a)-len(b)+1)
    inv = pow(b[-1],-1,p)
    while len(r)>=len(b):
        j = len(r)-len(b)
        s = q[j] = r[-1]*inv%p
        for i,v0 in enumerate(b):
            r[i+j] = (r[i+j]-s*v0)%p
        trim(r)
    return trim(q),r
def evalmod(a,x):
    v0 = 0
    for c0 in reversed(a):
        v0 = (x*v0+c0)%p
    return v0
def interpolate(n):
    a = [0]*(n+1)
    b = [1]
    for x in range(n+1):
        fac = (resultant(x)-evalmod(a,x))*pow(evalmod(b,x),-1,p)%p
        for j,c0 in enumerate(b):
            a[j] = (a[j]+c0*fac)%p
        b = mul(b,[-x,1])
    return trim(a)
def gcd(a,b):
    while b:
        a,b = b,divrem(a,b)[1]
    return a
# The polynomials have total degrees 10 and 15 in this chart. Their
# leading Y coefficients are nonzero constants, so the degree in X of
# the resultant is at most 150. Values at 151 distinct points suffice.
r = interpolate(150)
assert len(r)==151 and evalmod(r,219)==resultant(219)
print("Sylvester resultant mod",p,"degree",len(r)-1)
# D(t1,1,0)=(t1+2)(t1+3), 169 D(0,1,X/13)=1014+286 X+19 X^2
edges = [[2,1],[3,1],[1014,286,19]]
bases = [[-(x+13*z)%p,y%p] for x,y,z in pts]
factors = bases+edges
for i,factor in enumerate(factors):
    assert all(len(gcd(factor,b0))==1 for b0 in factors[:i])
    assert len(gcd(factor,[i*c0%p for i,c0 in enumerate(factor)][1:]))==1
    mult = 0
    while True:
        q0,rem = divrem(r,factor)
        if rem:
            break
        mult += 1
        r = q0
    print("projected factor",factor,"multiplicity",mult)
    assert mult==(24 if i<3 else 2)
assert len(r)==71
assert all(len(gcd(r,factor))==1 for factor in factors)
squarefree = len(gcd(r, [i*c0 % p for i, c0 in enumerate(r)][1:])) == 1
assert squarefree, "The residual resultant has a repeated factor."
print("residual degree", len(r)-1, "squarefree", squarefree)
print("PASS: fixed-sample identities, orders and finite-field resultant.")
