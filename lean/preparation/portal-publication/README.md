# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Real matrix extreme points of a free simplex times the matrix interval

## Original statement

    Does there exist a real free simplex $D_S$, a finite level $n\ge 1$, and a tuple $(X,Y)\in (D_S\times D_C)(n)$ that is matrix extreme but fails Arveson extremality in the real graded product $D_S\times D_C$?

## Source or original work

    Andreas Bluhm, Eric Evert, Igor Klep, Victor Magron, and Ion Nechita. Inclusion Constants for Free Spectrahedra with Applications to Quantum Incompatibility. arXiv:2512.17706v1 (2025). DOI 10.48550/arXiv.2512.17706. §4.2, p. 26, last sentence of the second paragraph of discussion after Theorem 4.13.

## Definitions and assumptions

    Work over $\mathbb R$ at every matrix level. For a positive integer $g$, let $S_j=\operatorname{diag}(s_{1j},\ldots,s_{g+1,j})$ for $1\le j\le g$. The real free simplex $D_S$ is the bounded free spectrahedron with levels consisting of the $g$-tuples of real symmetric $n\times n$ matrices satisfying
    $$
    I_n-\sum_{j=1}^g s_{\ell j}X_j\succeq 0 \qquad (1\le \ell\le g+1).
    $$
    The real matrix interval $D_C(n)$ consists of the real symmetric $n\times n$ matrices $Y$ with $-I_n\preceq Y\preceq I_n$. The product $K=D_S\times D_C$ has levels $K(n)=D_S(n)\times D_C(n)$. The order symbols denote positive semidefinite inequalities.
    
    A tuple $W\in K(n)$ is matrix extreme if every proper matrix convex decomposition $W=\sum_{i=1}^s V_i^{\mathsf T}W^{(i)}V_i$ with $W^{(i)}\in K(n_i)$, surjective $V_i\colon\mathbb R^n\to\mathbb R^{n_i}$ and $\sum_i V_i^{\mathsf T}V_i=I_n$ has $n_i=n$ and each $W^{(i)}$ orthogonally equivalent to $W$. All compressions and conjugations act coordinatewise, and orthogonal equivalence uses one orthogonal matrix for the whole tuple.
    
    A tuple $W\in K(n)$ is Arveson extreme if for every $m\ge 1$ each real dilation
    $$
    \left(\begin{bmatrix}W_j&\beta_j\\\beta_j^{\mathsf T}&\gamma_j\end{bmatrix}\right)_j\in K(n+m)
    $$
    has $\beta_j=0$ in every coordinate.
