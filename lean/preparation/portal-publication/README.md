# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite Occurrences of Each Positive Value in OEIS A399155

## Original statement

    For each integer $n\ge 2$, let $f(n)$ be the number of steps needed to reach $0$ when each step subtracts the smallest prime factor of the current integer. Let $g(n)$ be the corresponding count when each step subtracts the largest prime factor of the current integer. Set $a(n)=f(n)-g(n)$.
    
    For every positive integer $v$, is the set $\{n\in\mathbb N\mid n\ge 2,\ a(n)=v\}$ finite?

## Source or original work

    Jaylen Dilkhush, OEIS A399155 (2026), entry description, OFFSET and COMMENTS.

## Definitions and assumptions

    The starting index is a natural number $n\ge 2$. Each step recomputes the chosen prime factor. The new integer is strictly smaller and is a nonnegative multiple of that factor. Each walk therefore reaches $0$. The difference is taken in $\mathbb Z$.
