# Exact checks for the upper-bound manuscript

The [manuscript](paper/paper.pdf) contains the proposed proof of the uniform upper bound. These scripts reproduce the algebra on one fixed sample.

## Run

From the repository root, use Python 3.11 or later with assertions enabled. The scripts use only the standard library and were tested with CPython 3.13.14.

```sh
python3 -B upper-bound/check_local_lengths.py
```

This command runs [the polynomial and resultant checks](check_sample.py), then computes the local quotient dimensions. For the first stage alone, run `python3 -B upper-bound/check_sample.py`. Each stage prints `PASS` after its assertions succeed.

## Fixed input and arithmetic

For precision matrix $A_i$ and mean $\mu_i$, write $b_i=A_i\mu_i$. A matrix triple lists its upper-triangular entries $(A_{11},A_{12},A_{22})$.

| Component | $A_i$ | $b_i$ |
| --- | --- | --- |
| 1 | $(1,0,1)$ | $(-33,1)$ |
| 2 | $(2,0,3)$ | $(-90,2)$ |
| 3 | $(4,1,5)$ | $(-182,4)$ |

The level shift is $e=1/7$. Differentiation eliminates the weight terms, so the calculation needs no numerical weights. All arithmetic is exact, with integers, rational numbers, the field of order 1,000,003, and the quadratic field given by $19z^2+22z+6=0$. The computation uses no random seed or floating-point tolerance.

## Expected results

| Check | Result for the sample |
| --- | --- |
| Polynomial identities | The determinant expansion, the Jacobian identity, and the projective vector and chart identities agree as polynomials. The checked degrees of $D,S,H,W,V,G_e$ are $2,3,10,7,6,15$. Each component of $W$ and $V$ has the stated degree. |
| Local orders | $H_e$ has order 4 at each of the three base points. The corrected polar has order 6 there. |
| Sylvester resultant | In the chart $t_2=1$ with projection $X=t_1+13t_3$, the degree is 150 modulo 1,000,003. Three linear factors have multiplicity 24, two further linear factors and one quadratic factor have multiplicity 2, and the residual has degree 70 and is square-free. |
| Local quotient lengths | Rational and quadratic-field ranks for the truncated ideals give 24 at each of the three base points and 2 at each of the four points on the two coordinate lines outside the positive triangle. The reported dimensions have stabilized by the last two truncations. |

Let $Q$ be the local quotient by the two curve equations and $\mathfrak m$ its maximal ideal. Equality of the dimensions of $Q/\mathfrak m^n$ and $Q/\mathfrak m^{n+1}$ implies $\mathfrak m^n=\mathfrak m^{n+1}$. Nakayama’s lemma then gives $\mathfrak m^n=0$, so the stable dimension is the full local length.

The residual degree is a finite-field result on this projected sample. It does not give the number of real tangencies inside the positive triangle or the number of modes. The uniform count, treatment of degenerate maxima, and perturbation arguments belong to the manuscript.
