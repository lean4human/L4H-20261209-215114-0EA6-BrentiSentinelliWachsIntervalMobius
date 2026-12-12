# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Brenti–Sentinelli Conjecture 6.1 on Möbius values of Wachs Bruhat intervals

## Original statement

    For each positive integer $n$, write $[n]=\{1,\ldots,n\}$ and let $W(S_n)$ consist of the permutations of $[n]$ in which the values $2a-1$ and $2a$ occupy adjacent positions for every $1\le a\le\lfloor n/2\rfloor$. Equip $W(S_n)$ with the partial order induced by strong Bruhat order on $S_n$.
    
    Let $\mu_{W(S_n)}$ be the Möbius function of this finite poset. Brenti and Sentinelli conjecture that for every $n\ge 1$ and all $u,v\in W(S_n)$ with $u\le v$,
    $$
    \mu_{W(S_n)}(u,v)\in\{-1,0,1\}.
    $$

## Source or original work

    Francesco Brenti and Paolo Sentinelli, Wachs permutations, Bruhat order and weak order, arXiv:2212.04932v1 (9 December 2022). Section six, Conjecture Six point One, printed and PDF page thirty-six.

## Definitions and assumptions

    The size $n$ is positive and may be even or odd. The endpoints are comparable in the induced order, and all elements of the interval are Wachs permutations. The Möbius function is normalized by $\mu_{W(S_n)}(u,u)=1$ and satisfies $\mu_{W(S_n)}(u,v)=-\sum_{u\le z<v}\mu_{W(S_n)}(u,z)$ for $u<v$, with $z\in W(S_n)$.

## Source attribution

Authors: Francesco Brenti, Paolo Sentinelli

Location: Section six, Conjecture Six point One, printed and PDF page thirty-six.

In Proposition Three point Fifteen, Brenti and Sentinelli computed the Möbius values for intervals starting at the identity in odd and even sizes. They report checking Conjecture Six point One through size eight. The Trureturing dossier gives a formula and written proof for every positive size and all comparable endpoints, including odd sizes in which the unpaired largest value moves.

Previous manuscript commit: `ac36aa2f68ffc9e9465f424d4551c146cf1b617f`

## 中文题面

对每个正整数 $n$，记 $[n]=\{1,\ldots,n\}$。用 $W(S_n)$ 表示 $[n]$ 的所有 Wachs 置换。一个置换属于 $W(S_n)$ 当且仅当对每个 $1\le a\le\lfloor n/2\rfloor$，数值 $2a-1$ 与 $2a$ 在该置换中所处的位置均相邻。给 $W(S_n)$ 赋予由 $S_n$ 上的强 Bruhat 序诱导的偏序。

记这个有限偏序集的莫比乌斯函数为 $\mu_{W(S_n)}$。Brenti 与 Sentinelli 猜想，对每个 $n\ge 1$ 以及所有满足 $u\le v$ 的 $u,v\in W(S_n)$，有
$$
\mu_{W(S_n)}(u,v)\in\{-1,0,1\}.
$$

## 中文来源说明

Francesco Brenti 与 Paolo Sentinelli，《Wachs permutations, Bruhat order and weak order》，arXiv:2212.04932v1（二零二二年十二月九日）。第六节猜想六点一，印刷页和 PDF 第三十六页。

## Mathematical value

Brenti and Sentinelli computed the Möbius values for intervals starting at the identity. Extending the three-value restriction to arbitrary comparable endpoints would also constrain the reduced Euler characteristic of the order complex of each open interval with distinct comparable endpoints to minus one, zero, or one.

## 中文价值说明

布伦蒂与森蒂内利计算了以恒等置换为下端点的区间莫比乌斯函数值。把三值限制推广到任意可比端点，也会把两个不同且可比的端点所确定的开区间序复形的约化欧拉示性数限制为负一、零或一。
