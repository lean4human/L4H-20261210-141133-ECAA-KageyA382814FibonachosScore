# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey’s OEIS A382814 conjectures on Fibonachos ties and first-player majority

## Original statement

    Prove both conjectures for the Fibonachos score $a(n)$.
    
    1. For every integer $n\ge 1$, the players tie, so $2a(n)=n$, if and only if $n\in\{2,8,10,32\}$.
    2. For every integer $n>32$, the first player takes more than half the heap, so $2a(n)>n$, if and only if there is an odd natural number $m$ such that
       $$F_m-1\le n\le F_{m+1}-2.$$

## Source or original work

    Peter Kagey, OEIS A382814 (2025). A382814, COMMENTS, the two paragraphs labeled “Conjecture”. OFFSET and MATHEMATICA give the positive indexing and the score rule.

## Definitions and assumptions

    Let $F_0=0$, $F_1=1$, and $F_{i+2}=F_{i+1}+F_i$ for $i\ge 0$. Two players alternate taking from a heap of $n$ nachos, starting at Fibonacci index $i=1$. At each move with nachos remaining, reset $i$ to $1$ if $F_i$ exceeds the remaining heap. The player whose turn it is takes $F_i$ nachos, then the index increases by one and the turn passes to the other player. Play stops when the heap is empty. Write $a(n)$ for the total taken by the first player.
