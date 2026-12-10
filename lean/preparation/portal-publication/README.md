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

    Carlos Castaño-Bernard and Florian Luca, On Petersson’s partition limit formula, arXiv:2011.14601v1 (30 November 2020). Section 4, p. 9, Conjecture 1. The coefficients are defined at the end of p. 7 (Section 3), property $P_j$ at the beginning of p. 8, and the ratio at the beginning of p. 9.

## Definitions and assumptions

    For a nonnegative integer $j$, property $P_j$ means $|A|>j$ and $\gcd(A\setminus S)=1$ for every subset $S\subseteq A$ with $|S|=j$. For negative $j$ the deletion condition is vacuous. Thus the hypothesis requires every $P_j$ with $j\ge 0$ and $j>k$. In particular $A$ is infinite. Under these hypotheses the coefficients at order $k$ are eventually positive, by the Bateman–Erdős result recalled in Section 4. Lean uses successive backward differences for positive orders and successive partial sums for negative orders, and compares adjacent ratios at positive indices with both denominators positive.

## Source attribution

Authors: Carlos Castaño-Bernard, Florian Luca

Location: Section 4, p. 9, Conjecture 1. The coefficients are defined at the end of p. 7 (Section 3), property P_j at the beginning of p. 8, and the ratio at the beginning of p. 9.

Castaño-Bernard and Luca posed the conjecture in the 2020 preprint. TrureTuring’s fixed refutation at order k = 0 constructs an infinite allowed-part set satisfying every positive-index deletion condition and giving arbitrarily late strict increases of the ratio. A counterexample at k = 0 refutes the universally quantified Conjecture 1.

Previous manuscript commit: `a66018dd8767317be862ab23d19e7878468ee50a`

## 中文题面

设 $A\subseteq\mathbb{Z}_{>0}$，以 $p_A(n)$ 表示将 $n$ 无序分拆为取自 $A$ 的若干部分的方案数，且 $p_A(0)=1$。对任意整数 $k$，通过下列形式幂级数恒等式定义 $p_A^{(k)}(n)$：

$$
\sum_{n\ge 0}p_A^{(k)}(n)X^n=(1-X)^k\prod_{a\in A}\frac{1}{1-X^a}.
$$

约定 $p_A^{(k)}(-1)=0$，在分母非零时定义比值

$$
\rho_A^{(k)}(n)=\frac{p_A^{(k+1)}(n)}{p_A^{(k)}(n)}
=\frac{p_A^{(k)}(n)-p_A^{(k)}(n-1)}{p_A^{(k)}(n)}.
$$

是否对所有 $k\in\mathbb{Z}$ 及满足 $P_{k+1},P_{k+2},\ldots$ 的上述集合 $A$，都存在 $N\ge 1$，使得对每个整数 $n\ge N$ 有

$$
\rho_A^{(k)}(n+1)<\rho_A^{(k)}(n)?
$$

## 中文来源说明

Carlos Castaño-Bernard 与 Florian Luca，《On Petersson’s partition limit formula》，arXiv:2011.14601v1（2020 年 11 月 30 日）。 第 4 节，第 9 页，猜想 1。系数定义见第 3 节第 7 页末，性质 $P_j$ 见第 8 页开头，比值定义见第 9 页开头。
