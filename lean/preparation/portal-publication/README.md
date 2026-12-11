# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Girard–Plagne conjecture on the uniqueness of longest minimal zero-sum sequences in three-dimensional boxes

## Original statement

    For every integer $m\ge 2$, put $B_m=\{-m,-m+1,\ldots,m\}^3\subseteq\mathbb Z^3$. Define $T(m)$ by the following tables. The left column gives a vector and the right column its multiplicity.
    
    When $m$ is odd, use
    
    $$
    \begin{array}{c|c}
    (-m,-m,-m) & 4m^3-8m^2+5m-2\\
    (-m,m-1,m) & 4m^3-2m^2+2m\\
    (m,-m,m-2) & 4m^3-2m^2+m\\
    (m-1,m,-m) & 4m^3-4m^2+2m
    \end{array}
    $$
    
    When $m$ is even, use
    
    $$
    \begin{array}{c|c}
    (-m,-m,-m) & 4m^3-6m^2+4m-1\\
    (-m,m-1,m) & 4m^3-4m^2+2m\\
    (m,-(m-1),m-1) & 4m^3-2m^2+m\\
    (m-1,m,-m) & 4m^3-4m^2+m
    \end{array}
    $$
    
    Prove that for every such $m$, a sequence over $B_m$ is a minimal zero-sum sequence of maximum length if and only if it can be obtained from $T(m)$ by applying the same cube symmetry to all terms and reordering them. A cube symmetry consists of a permutation of the three coordinates and an independent choice of sign for each coordinate. The maximum is taken over all minimal zero-sum sequences over $B_m$, with arbitrary support size.

## Source or original work

    Benjamin Girard and Alain Plagne, The Davenport constant of low-dimensional boxes, arXiv 2610.16562v1, October 2026. The authors pose the uniqueness conjecture in the opening paragraph of Section Two on printed page four. The proof of Theorem Three in Section Four specifies the two sequences by the parity of the radius.

## Definitions and assumptions

    A sequence over $B_m$ is a finite list of terms from $B_m$, with repetitions allowed. The length of $S=(v_1,\ldots,v_\ell)$ is $\ell$. Its support is the set of distinct terms that occur. A nonempty sequence $S$ is minimal zero-sum if $\sum_{i=1}^{\ell}v_i=0$ and $\sum_{i\in I}v_i\ne 0$ for each nonempty proper subset $I$ of $\{1,\ldots,\ell\}$.
