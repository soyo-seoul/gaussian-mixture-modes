"""Certify eight nondegenerate modes of a bivariate three-Gaussian mixture.

Python 3.11+, standard library only. Run python verify_modes.py [best.json].
Proof checks use integer and rational arithmetic, including when run with -O.
An optional --lean argument compares constants in the pinned upstream proof file.
"""
# Certificate for @soyo-seoul, developed with OpenAI Codex.
from fractions import Fraction as Q
from itertools import combinations
from math import factorial
from pathlib import Path
import argparse
import json
import re

RHO = Q(1, 10**24)
LAMBDA = Q(1, 10**20)
SCALE = 2**400
GRID = 10**80
EPS = Q(1, 10**85)
N = 65


def require(condition, message):
    if not condition:
        raise ValueError(message)


def exp_bounds(q):
    """Enclose exp(q) in positive multiples of 1/GRID, using |q| < 32."""
    require(abs(q) < 32, "exponential argument")
    t = q / 32
    # Compute the degree-64 Taylor polynomial at t exactly.
    # After iteration j this equals 1 + t/j * (1 + t/(j+1) * (...)).
    # Carry the numerator and denominator explicitly to avoid repeated gcds.
    num, den = 1, 1
    for j in range(N - 1, 0, -1):
        den *= j * t.denominator
        num = den + num * t.numerator
    # Use the Taylor remainder bound for |t| < 1 and exp(|t|) < 3.
    require(Q(3, factorial(N)) < EPS, "Taylor remainder")
    # Round outward at the small argument, raise to 32, round outward again.
    lower = (num * GRID * EPS.denominator - den * GRID) // (den * EPS.denominator)
    upper = -((-num * GRID * EPS.denominator - den * GRID) // (den * EPS.denominator))
    require(0 < lower <= upper, "positive exponential enclosure")
    return Q(lower**32 // GRID**31, GRID), Q(-((-upper**32) // GRID**31), GRID)


def at_center(rows, z, rho, lam, i):
    x, y = z
    # The coordinate derivatives have magnitude < U and q < H throughout
    # the square of radius rho. All third partials are bounded by T.
    U, H = (2, 1) if i <= 7 else (6, 2)
    T = 2 * 3**H * (U**3 + 6*U)
    # Accumulate enclosures for fx, fy, -fxx, -fxy, -fyy at z.
    low, high = [Q(0)] * 5, [Q(0)] * 5
    for p, r, s, a, b, c in rows:
        u, v = r-a*x-b*y, s-b*x-c*y
        q = r*x + s*y - (a*x*x + 2*b*x*y + c*y*y)/2
        require(max(abs(u), abs(v)) + 4*rho < U, "linear derivative bound")
        require(q + 2*U*rho < H, "upper bound on quadratic exponent")
        left, right = exp_bounds(q)
        for j, d in enumerate((u, v, a-u*u, b-u*v, c-v*v)):
            low[j] += p*d*(left if d >= 0 else right)
            high[j] += p*d*(right if d >= 0 else left)
    maxabs = [max(abs(l), abs(h)) for l, h in zip(low, high)]
    g = maxabs[0]+maxabs[1]
    shift = lam + 4*rho*T
    A, C = low[2]-shift, low[4]-shift
    determinant = A*C - maxabs[3]**2
    require(g < Q(1, 10**48) and 2*g < rho*lam, f"gradient at {i}")
    require(A > 0 and C > 0 and determinant > 0, f"curvature at {i}")
    # All printed integers are rounded in the direction indicated.
    print(f"{i}   {-((-g*10**52)//1):6}   {A*10**15//1:17}   {determinant*10**22//1:23}")


def check(values, centers, rho, lam, label):
    rows = [values[j:j+6] for j in (0, 6, 12)]
    require(rho > 0 and lam > 0, "radius and curvature")
    require(sum(r[0] for r in rows) < 2, "mass bound")
    for p, r, s, a, b, c in rows:
        require(p > 0 and a > 0 and a*c > b*b, "positive amplitude and precision")
        require(max(abs(a), abs(b), abs(c)) < 2, "precision bound")
    require(len(set(r[3:] for r in rows)) == 3, "distinct precision matrices")
    for (x, y), (u, v) in combinations(centers, 2):
        require(abs(x-u) > 2*rho, "disjoint disks")
    print(label)
    print("i    g*10^52 up     A*10^15 down            det*10^22 down")
    for i, z in enumerate(centers, 1):
        at_center(rows, z, rho, lam, i)
    print("PASS: eight disjoint disks with a unique nondegenerate maximum in each.")


def rounded(q):
    n = round(q*SCALE)
    require(2*abs(n-q*SCALE) < 1, "unambiguous rounding")
    return Q(n, SCALE)


def compare_lean(path, values, centers, rho, lam):
    """Compare integer literals only. The analytic certificate uses no Lean code."""
    text = path.read_text(encoding="utf-8")
    data = [values[i::6] for i in range(6)] + list(zip(*centers))
    for name, seq in zip("pp rr ss aa bb cc xx yy".split(), data):
        match = re.search(r"def " + name + r" [^\n]*:= !\[([^\]]+)\]", text)
        require(match and list(map(int, match[1].split(","))) == [v*SCALE for v in seq], name)
    for name, value in [("rad", rho), ("curv", lam)]:
        match = re.search(r"def " + name + r" : ℤ := (\d+)", text)
        require(match and int(match[1]) == value*SCALE, name)
    print("All 36 rounded literals match the supplied proof file.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path, nargs="?", default=Path(__file__).with_name("best.json"))
    parser.add_argument("--lean", type=Path, help="read input literals from the upstream proof file")
    args = parser.parse_args()
    data = json.loads(args.input.read_text(encoding="utf-8"))
    require(len(data["params"]) == 18 and len(data["modes"]) == 8, "data dimensions")
    require(all(len(z) == 2 for z in data["modes"]), "center dimensions")
    require(all(isinstance(v, str) for v in data["params"]+sum(data["modes"], [])), "exact strings")
    values = tuple(map(Q, data["params"]))
    centers = [tuple(map(Q, z)) for z in data["modes"]]
    check(values, centers, RHO, LAMBDA, "Exact decimal parameters")
    binary = (tuple(map(rounded, values)), [tuple(map(rounded, z)) for z in centers],
              rounded(RHO), rounded(LAMBDA))
    check(*binary, "Nearest multiples of 2^(-400)")
    if args.lean:
        compare_lean(args.lean, *binary)


if __name__ == "__main__":
    main()
