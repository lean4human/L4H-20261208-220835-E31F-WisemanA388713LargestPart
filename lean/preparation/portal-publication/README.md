# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gus Wiseman’s OEIS A388713 conjecture on partitions by largest part

## Original statement

    For every pair of integers $n,k$ with $0\le k\le n$, let $T(n,k)$ count the superdiagonal reversed partitions of $n$ with largest part $k$, and let $C(n,k)$ count the partitions of $n$ with largest part $k$ whose initial intervals are choosable. Does the following equality hold?
    
    $$T(n,k)=C(n,k).$$

## Source or original work

    Gus Wiseman, OEIS A388713, conjecture in the Comments. Added in revision #2 (22 September 2025) and retained in approved revision #10 (23 September 2025).

## Definitions and assumptions

    An integer partition consists of positive parts. In a reversed partition the parts are listed in weakly increasing order $y_1\le\cdots\le y_m$. This list is superdiagonal if $y_i\ge i$ for every $1\le i\le m$. The initial interval of a part $x_i$ is $\{1,\ldots,x_i\}$. These intervals are choosable if there exist pairwise distinct integers $z_1,\ldots,z_m$ with $1\le z_i\le x_i$ for every part occurrence $i$. The empty partition has no largest part, so $T(0,0)=C(0,0)=0$, as in the first row of the OEIS triangle.
