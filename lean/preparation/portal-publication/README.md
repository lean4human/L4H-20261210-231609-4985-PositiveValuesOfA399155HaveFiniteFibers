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

## Source attribution

Authors: Jaylen Dilkhush

Location: A399155, COMMENTS, fourth entry, first sentence. See the entry description and OFFSET for the sequence.

Jaylen Dilkhush’s entry records the finite-occurrence claim as an empirical observation. OEIS A175126 and A309892 provide the two subtraction counts on the stated domain. Trureturing proves the finite-occurrence claim in its fixed Lean result.

Previous manuscript commit: `d4073df86a58f31268996617f7435d8e085244f5`

## 中文题面

对每个整数 $n\ge 2$，从 $n$ 开始，每一步减去当前整数的最小素因子，记到达 $0$ 所需的步数为 $f(n)$。若每一步改为减去当前整数的最大素因子，记到达 $0$ 所需的步数为 $g(n)$。令 $a(n)=f(n)-g(n)$。

对每个正整数 $v$，集合 $\{n\in\mathbb N\mid n\ge 2,\ a(n)=v\}$ 是否有限？
