# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Leading eigenvector weight of correlation matrices (Stepanov–Herrmann–Guhr, Question III.5)

## Original statement

    Define the parameter sets by
    $$
    \begin{aligned}
    A &= \{(c,\sigma)\in\mathbb R^2 : c>0,\ \sigma>0,\ c^2+\sigma^2<1\},\\
    A_1 &= \{(c,\sigma)\in A : c\ge \tfrac12 \text{ or } \sigma<c\},\\
    A_2 &= \{(c,\sigma)\in A : \sigma>\sqrt{3}\,c \text{ or } c<\sigma<1-c\}.
    \end{aligned}
    $$
    
    For every $(c,\sigma)\in A\setminus(A_1\cup A_2)$, prove that $c<\sigma$ if and only if there is an integer $m\ge 2$ such that for every integer $n\ge m$ there exists an $n\times n$ correlation matrix $C$ with $c(C)=c$ and $\sigma(C)=\sigma$ that satisfies $w_1<w_{\max}$ for every choice of orthonormal eigenbasis ordered by decreasing eigenvalue.

## Source or original work

    Stepanov, Herrmann and Guhr ask for existence at each point of the remaining domain in Question III.5. Section VII explicitly leaves the question unanswered in this version.

## Definitions and assumptions

    A correlation matrix is a real symmetric positive semidefinite matrix with all diagonal entries equal to $1$. For $n\ge 2$, its off-diagonal mean and standard deviation are
    $$
    c(C)=\frac{2}{n(n-1)}\sum_{1\le j<i\le n} C_{ij},
    \qquad
    \sigma(C)=\sqrt{\frac{2}{n(n-1)}\sum_{1\le j<i\le n} C_{ij}^2-c(C)^2}.
    $$
    
    Put $\delta_n=(1,\ldots,1)/\sqrt n$. For an orthonormal eigenbasis $(v_j)_{j=1}^n$ with $Cv_j=\lambda_jv_j$ and $\lambda_1\ge\cdots\ge\lambda_n$, let $w_j=\langle v_j,\delta_n\rangle^2$ and $w_{\max}=\max_{1\le j\le n}w_j$. The strict inequality means that some $j\ge 2$ has $w_j>w_1$. If $\lambda_1$ is repeated, the requirement ranges over every such eigenbasis, including every choice of its first vector.
