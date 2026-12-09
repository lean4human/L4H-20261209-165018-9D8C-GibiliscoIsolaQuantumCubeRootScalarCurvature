# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gibilisco–Isola Conjecture 4.2 for quantum cube-root scalar curvature (p = 3)

## Original statement

    For each integer $n\ge 2$, let $\mathcal D_n^1$ be the manifold of positive-definite Hermitian $n\times n$ complex matrices of trace one. Equip it with the metric induced by the pullback along $A\mapsto 3A^{1/3}$ of the real trace inner product $\langle X,Y\rangle=\operatorname{Re}\operatorname{Tr}(X^*Y)$. Write $\mathrm{Scal}_3$ for its scalar curvature. This is the $\alpha=1/3$ geometry in the paper's parametrization.
    
    For $A,B\in\mathcal D_n^1$, call $A$ more mixed than $B$ when $\sum_{i=1}^k\lambda_i^\downarrow(A)\le\sum_{i=1}^k\lambda_i^\downarrow(B)$ for every $1\le k<n$ and the total sums agree. Here $\lambda^\downarrow$ lists the eigenvalues in decreasing order with multiplicities. Prove that whenever $A$ is more mixed than $B$, $\mathrm{Scal}_3(B)\le \mathrm{Scal}_3(A)$, with strict inequality whenever their eigenvalue multisets differ.
    
    The Lean target uses the following spectral formula for this curvature, where $s_k=\sum_{i=1}^n(\lambda_i(A)^{1/3})^k$.
    $$
    \mathrm{Scal}_3(A)=
    \frac{\bigl((4n^2-2)s_1^2-2ns_2\bigr)s_4-8ns_1s_5+8s_6}{9s_4^2}.
    $$

## Source or original work

    Paolo Gibilisco and Tommaso Isola, On the monotonicity of scalar curvature in classical and quantum information geometry, arXiv:math-ph/0407007v2 (8 October 2004), DOI 10.1063/1.1834693. §4.3, printed and PDF p. 11, Conjecture 4.2, second bullet at p = 3, and Definitions 4.5–4.6. The mixing order and strictness are specified in Definitions 2.3–2.6 and 2.8, pp. 3–5.

## Definitions and assumptions

    The dimension is $n\ge2$. Both matrices are positive definite and have trace one. The order compares their eigenvalues, including multiplicities, and the strict conclusion applies when the two spectra differ as multisets.
