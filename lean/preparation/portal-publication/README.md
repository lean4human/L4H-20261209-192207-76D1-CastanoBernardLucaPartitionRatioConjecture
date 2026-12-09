# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Castaño–Bernard–Luca Conjecture 1 on eventual monotonicity of partition ratios

## Original statement

    Let $A\subseteq\mathbb{Z}_{>0}$, and let $p_A(n)$ count unordered partitions of $n$ into parts from $A$, with $p_A(0)=1$. For every integer $k$, define $p_A^{(k)}(n)$ by the formal power series identity
    
    $$
    \sum_{n\ge 0}p_A^{(k)}(n)X^n=(1-X)^k\prod_{a\in A}\frac{1}{1-X^a}.
    $$
    
    Set $p_A^{(k)}(-1)=0$ and define the ratio wherever its denominator is nonzero:
    
    $$
    \rho_A^{(k)}(n)=\frac{p_A^{(k+1)}(n)}{p_A^{(k)}(n)}
    =\frac{p_A^{(k)}(n)-p_A^{(k)}(n-1)}{p_A^{(k)}(n)}.
    $$
    
    Is it true that, for every $k\in\mathbb{Z}$ and every such $A$ satisfying $P_{k+1},P_{k+2},\ldots$, there exists an $N\ge 1$ such that for all integers $n\ge N$,
    
    $$
    \rho_A^{(k)}(n+1)<\rho_A^{(k)}(n)?
    $$

## Source or original work

    Carlos Castaño-Bernard and Florian Luca, On Petersson’s partition limit formula, arXiv:2011.14601v1 (30 November 2020). Section 4, p. 9, Conjecture 1. The coefficients are defined at the end of p. 7 (Section 3), property P_j at the beginning of p. 8, and the ratio at the beginning of p. 9.

## Definitions and assumptions

    For a nonnegative integer $j$, property $P_j$ means $|A|>j$ and $\gcd(A\setminus S)=1$ for every subset $S\subseteq A$ with $|S|=j$. For negative $j$ the deletion condition is vacuous. Thus the hypothesis requires every $P_j$ with $j\ge 0$ and $j>k$. In particular $A$ is infinite. Under these hypotheses the coefficients at order $k$ are eventually positive, by the Bateman–Erdős result recalled in Section 4. Lean uses successive backward differences for positive orders and successive partial sums for negative orders, and compares adjacent ratios at positive indices with both denominators positive.
