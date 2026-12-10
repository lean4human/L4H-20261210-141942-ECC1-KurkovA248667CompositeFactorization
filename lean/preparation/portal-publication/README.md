# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov's conjecture on composite terms of OEIS A248667

## Original statement

    For each positive integer $n$, form the integer polynomial
    
    $$
    P_n(X)=\sum_{j=0}^{n-1}\prod_{i=j+1}^{n-1}(nX+i).
    $$
    
    This is the numerator of the sum in OEIS A248667 when written over the specified denominator $\prod_{i=1}^{n-1}(nX+i)$. Put
    
    $$
    A=\{n\ge 1:\;P_n\text{ has relatively prime integer coefficients}\}.
    $$
    
    The conjecture asserts that an increasing enumeration $a(1),a(2),\ldots$ of exactly $A$ exists and that, for every such enumeration, each composite term $a(k)$ with $k\ge 1$ can be written as
    
    $$
    a(k)=a(i)a(j),\qquad i>1,\quad j>1.
    $$

## Source or original work

    Clark Kimberling, The On-Line Encyclopedia of Integer Sequences, A248667 (Oct 11, 2014), with the conjecture contributed by Mikhail Kurkov on Apr 09, 2022. A248667, revision 53 as recorded in the TrureTuring archive, COMMENTS paragraph 3 (Mikhail Kurkov, Apr 09 2022). The NAME, OFFSET (1,2), COMMENTS paragraph 1 and EXAMPLE define the polynomial and the increasing sequence.

## Definitions and assumptions

    An empty product equals $1$. The numerator is formed using the stated full denominator, before any cancellation. The enumeration uses positive indices, with auxiliary value $a(0)=0$ in Lean. It is strictly increasing and its positive-index range equals $A$. A composite term is an integer greater than $1$ that is not prime. The indices $i,j$ may be equal.
