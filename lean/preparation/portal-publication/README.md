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

    Francesco Brenti and Paolo Sentinelli, Wachs permutations, Bruhat order and weak order, arXiv:2212.04932v1 (9 December 2022), §6, Conjecture 6.1, p. 36.

## Definitions and assumptions

    The size $n$ is positive and may be even or odd. The endpoints are comparable in the induced order, and all elements of the interval are Wachs permutations. The Möbius function is normalized by $\mu_{W(S_n)}(u,u)=1$ and satisfies $\mu_{W(S_n)}(u,v)=-\sum_{u\le z<v}\mu_{W(S_n)}(u,z)$ for $u<v$, with $z\in W(S_n)$.
