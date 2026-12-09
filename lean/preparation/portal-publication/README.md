# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the even-minus-odd excedance count positive for all n ≥ 12? (Andrews–Hopkins)

## Original statement

    For a natural number \(n\ge 12\), let \(P(n)\) be the set of integer partitions of \(n\). Write each \(\lambda\in P(n)\) as a finite weakly decreasing list of positive integers \(\lambda=(\lambda_1,\ldots,\lambda_t)\) whose sum is \(n\). The number of excedances of \(\lambda\) is
    \[
    \operatorname{exc}(\lambda)=\#\{i\in\{1,\ldots,t\}:\lambda_i>i\}.
    \]
    Let \(E(n)\) and \(O(n)\) count the partitions in \(P(n)\) with even and odd \(\operatorname{exc}(\lambda)\), respectively. Does \(E(n)>O(n)\) hold for every natural number \(n\ge 12\)?

## Source or original work

    George Andrews and Brian Hopkins, Excedances and Deficiencies of Integer Partitions, arXiv:2611.00435v1 (2026). §2, printed p. 4, the paragraph after the proof of Corollary 7 introducing Table 1 (printed p. 5). HTML anchor S2.p7.1.

## Definitions and assumptions

    Parts retain their multiplicities. Positions start at \(1\), and only the strict inequality \(\lambda_i>i\) contributes to the excedance count. Both parity classes are taken over all partitions of \(n\). Table 1 uses the even count minus the odd count.
