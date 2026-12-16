# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finding two equal subset sums in polynomial time under a bound on the total

## Original statement

    Is there a deterministic polynomial time algorithm that, for every list of $n$ natural numbers with $\sum_{i=1}^n a_i<2^n-1$, outputs two different subsets $I,J\subseteq\{1,\ldots,n\}$ such that $\sum_{i\in I}a_i=\sum_{j\in J}a_j$?

## Source or original work

    Emo Welzl suggested the Equal Sums problem. Christos H. Papadimitriou published it for positive integers on page 529 of his 1994 paper and credited Welzl on page 531. Open Problem Garden uses natural numbers. An entry of zero gives an immediate pair.

## Definitions and assumptions

    Measure time in the binary input length. Equal values at different indices remain separate. The sets can overlap and may be empty. If a zero occurs, its singleton and the empty set give an immediate answer. The problem is therefore equivalent to the positive input version.
