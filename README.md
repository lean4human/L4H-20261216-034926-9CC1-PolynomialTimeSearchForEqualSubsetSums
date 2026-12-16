# Finding two equal subset sums in polynomial time under a bound on the total

## Original statement

Is there a deterministic polynomial time algorithm that, for every list of $n$ natural numbers with $\sum_{i=1}^n a_i<2^n-1$, outputs two different subsets $I,J\subseteq\{1,\ldots,n\}$ such that $\sum_{i\in I}a_i=\sum_{j\in J}a_j$?

## Source or original work

Emo Welzl suggested the Equal Sums problem. Christos H. Papadimitriou published it for positive integers on page 529 of his 1994 paper and credited Welzl on page 531. Open Problem Garden uses natural numbers. An entry of zero gives an immediate pair.

## Definitions and assumptions

Measure time in the binary input length. Equal values at different indices remain separate. The sets can overlap and may be empty. If a zero occurs, its singleton and the empty set give an immediate answer. The problem is therefore equivalent to the positive input version.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Subset-sums equality (pigeonhole version)

https://web.archive.org/web/20241204184508id_/http://www.openproblemgarden.org/op/theoretical_computer_science/subset_sums_equality

File SHA-256: 971868644ea6d3d95ab8b63a810ffb22c7ae656fece72382803fec047e6496eb

Open Problem Garden, node 163, Problem, polynomial time search

Let $ a_1,a_2,\ldots,a_n $ be natural numbers with $ \sum_{i=1}^n a_i < 2^n - 1 $.  It follows from the pigeon-hole principle that there exist distinct subsets $ I,J \subseteq \{1,\ldots,n\} $ with $ \sum_{i \in I} a_i = \sum_{j \in J} a_j $.  Is it possible to find such a pair $ I,J $ in polynomial time?
