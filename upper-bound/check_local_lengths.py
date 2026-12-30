"""Run the fixed-sample polynomial checks, then verify local quotient lengths."""

# Based on the local calculation developed with OpenAI Codex for @soyo-seoul.
from fractions import Fraction as F
from math import comb
from pathlib import Path
import runpy

# Use the same input polynomials. Compute the local lengths directly from
# the truncated ideals without using the factorization of the resultant.
data = runpy.run_path(str(Path(__file__).with_name("check_sample.py")))


def powers(n):
    for d in range(n):
        for i in range(d + 1):
            yield i, d - i


def add(row, index, val):
    row[index] = row.get(index, 0) + val
    if not row[index]:
        del row[index]


def reduce_z(k):
    # 19 z^2 + 22 z + 6 = 0 at the conjugate pair on t1=0
    a, b = F(1), F(0)
    for _ in range(k):
        a, b = -6*b/19, a-22*b/19
    return a, b


def expand(poly, point, n):
    # t2=1, t1=u+x, t3=v+y. None denotes (u,v)=(0,z).
    u, v = point or (0, 0)
    out = {}
    for (r, _, s), c in poly.items():
        for i, j in powers(n):
            if i > r or j > s:
                continue
            scale = c*comb(r, i)*comb(s, j)*u**(r-i)
            coeff = (v**(s-j),) if point else reduce_z(s-j)
            for k, a in enumerate(coeff):
                add(out, (i, j, k), scale*a)
    return out


def length(polys, n, degree):
    basis = {}
    for poly in polys:
        for r, s in powers(n):
            for t in range(degree):
                row = {}
                for (i, j, k), c in poly.items():
                    if i+r+j+s >= n:
                        continue
                    for l, a in enumerate(reduce_z(k+t)):
                        add(row, (i+r, j+s, l), c*a)
                while row:
                    p = min(row)
                    v = row[p]
                    if p not in basis:
                        basis[p] = {key: a/v for key, a in row.items()}
                        break
                    for key, a in basis[p].items():
                        add(row, key, -v*a)
    assert len(basis) % degree == 0
    return n*(n+1)//2 - len(basis)//degree


print("Local quotient dimensions over the residue field for n = 1 through 10:")
for point in [(-14, 2), (F(-31, 5), F(3, 5)), (F(-54, 11), F(4, 11)),
              (-2, 0), (-3, 0), None]:
    polys = [expand(data[key], point, 10) for key in ("h", "g")]
    dims = [length(polys, n, 1 if point else 2) for n in range(1, 11)]
    print(point or "(0,z), both embeddings", dims)
    expected_length = 24 if point and point[1] else 2
    assert dims[-2:] == [expected_length, expected_length], point
print("PASS: local lengths 24 at three base points and 2 at four edge points.")
