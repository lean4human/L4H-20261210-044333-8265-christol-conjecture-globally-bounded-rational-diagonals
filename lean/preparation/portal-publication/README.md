# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Christol’s conjecture on globally bounded D-finite series and rational diagonals

## Original statement

    Let $f(x)=\sum_{n\ge 0}a_n x^n\in\mathbb{Q}[[x]]$ be D-finite and globally bounded. Must there exist an integer $k\ge 1$ and a rational function $R(x_1,\ldots,x_k)$ over $\mathbb{Q}$, with a denominator nonzero at the origin, such that $f(t)=\operatorname{Diag}(R)(t)$?
    
    Known cases. By Furstenberg’s theorem (Proposition 3.2 in Matveeva), algebraic series in $\mathbb{Q}[[x]]$ admit a bivariate rational diagonal representation. Matveeva’s Theorem 3.4 treats the Motzkin-type recurrence
    $$
    (n+2)m_n=(2n+1)m_{n-1}+(3n-3)m_{n-2}\qquad(n\ge 2),
    $$
    with arbitrary $m_0,m_1\in\mathbb{Q}$. In this family, the generating series $M(x)=\sum_{n\ge 0}m_n x^n$ is globally bounded if and only if $m_0=m_1$. In that case it is algebraic and admits a bivariate rational diagonal representation.

## Source or original work

    Gilles Christol, Globally bounded solutions of differential equations, in K. Nagasaka and E. Fouvry (eds.), Analytic Number Theory, Lecture Notes in Mathematics 1434, Springer, 1990, pp. 45–64. Conjecture 4, p. 55, is the original reference. Anastasia Matveeva, On the integrality of some P-recursive sequences, arXiv:2511.02121v1 (3 November 2025). §3, p. 9 restates it as Conjecture 3.5 and names Christol.

## Definitions and assumptions

    For every $n\ge 0$, the coefficient satisfies $a_n\in\mathbb{Q}$. We initially view the series as formal.
    
    D-finite means that for some integer $r\ge 0$ there are polynomials $p_0,\ldots,p_r\in\mathbb{Q}[x]$ with $p_r\ne 0$ such that
    $$
    \sum_{j=0}^r p_j(x) f^{(j)}(x)=0
    $$
    as a formal power series, where $f^{(j)}$ is the $j$-th formal derivative and $f^{(0)}=f$.
    
    Globally bounded means both that there is one $C\in\mathbb{Z}\setminus\{0\}$ such that for every $n\ge 1$ we have $C^n a_n\in\mathbb{Z}$, equivalently $f(Cx)-f(0)\in\mathbb{Z}[[x]]$, and that the complex power series has positive radius of convergence. The second condition means that some real $\rho>0$ makes $\sum_{n\ge 0}a_n z^n$ converge for every $z\in\mathbb{C}$ with $|z|<\rho$. The integer scaling condition leaves $a_0$ arbitrary in $\mathbb{Q}$.
    
    For the rational diagonal, write $R=P/Q$ with $P,Q\in\mathbb{Q}[x_1,\ldots,x_k]$ and $Q(\mathbf{0})\ne 0$. Let $c_{n_1,\ldots,n_k}$ be the coefficient of $x_1^{n_1}\cdots x_k^{n_k}$ in the unique formal expansion of $R$ at the origin. Then
    $$
    \operatorname{Diag}(R)(t)=\sum_{n\ge 0}c_{n,\ldots,n}\,t^n.
    $$
    The number of variables $k$ may depend on $f$.

## Source attribution

Authors: Gilles Christol

Location: Christol (1990), Conjecture 4, p. 55. Restated in Matveeva, arXiv:2511.02121v1, §3, p. 9, Conjecture 3.5. Definitions 1.2 and 1.4–1.5, p. 4, and Definition 3.1, p. 8.

Christol proposed the general implication in 1990. Furstenberg’s theorem (Matveeva, Proposition 3.2) gives a bivariate rational diagonal for every algebraic series over the rationals. For the Motzkin-type family (2.1), Matveeva’s Theorems 2.3 and 3.4 and Corollary 2.5 link global boundedness, equality of the initial values, and algebraicity, giving the diagonal conclusion in that family. Proposition 3.3 establishes global boundedness of rational diagonals.

Previous manuscript commit: `62b4e9fc60c28ce81f8a939d96fb386e99f993a6`

## 中文题面

设 $f(x)=\sum_{n\ge 0}a_n x^n\in\mathbb{Q}[[x]]$ 是 D-有限且全局有界的。是否必存在整数 $k\ge 1$ 和一个有理函数 $R(x_1,\ldots,x_k)$，其系数在 $\mathbb{Q}$ 中，且在原点分母非零，使得 $f(t)=\operatorname{Diag}(R)(t)$？

已知特例。 由 Furstenberg 定理（Matveeva 论文中的命题 3.2），$\mathbb{Q}[[x]]$ 中的代数级数可表示为二元有理函数的对角线。Matveeva 的定理 3.4 处理 Motzkin 型递推
$$
(n+2)m_n=(2n+1)m_{n-1}+(3n-3)m_{n-2}\qquad(n\ge 2),
$$
其中 $m_0,m_1\in\mathbb{Q}$ 任取。在这一族中，生成级数 $M(x)=\sum_{n\ge 0}m_n x^n$ 全局有界当且仅当 $m_0=m_1$。此时它是代数级数，可表示为二元有理函数的对角线。
