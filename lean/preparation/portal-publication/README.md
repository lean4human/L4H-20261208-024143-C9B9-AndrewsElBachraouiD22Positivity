# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Andrews and El Bachraoui’s Conjecture 3 on nonnegative coefficients of D′(2,2)

## Original statement

    For fixed parameters $(k,m)=(2,2)$, define the integers $D'(2,2,n)$ by the formal power series
    $$
    \sum_{n\ge 0} D'(2,2,n)q^n
    = \sum_{j\ge 0} q^{2(2j+2)}
      \frac{(q^{2j+4},q^{2j+6};q^2)_\infty}
           {(q^{2j+3};q^2)_\infty^2},
    $$
    Here
    $$
    (a,b;q^2)_\infty=(a;q^2)_\infty(b;q^2)_\infty,
    \qquad
    (a;q^2)_\infty=\prod_{i\ge 0}(1-aq^{2i}).
    $$
    Prove that $D'(2,2,n)\ge 0$ for every $n\in\mathbb N$, including $n=0$.
    
    By Definition 2 and equation (3.1) of the paper, for $n>0$ this is equivalent to saying that among the prescribed two-color partitions of $n$, the number with an even number of even parts larger than the smallest part is at least the number with an odd number.
    

## Source or original work

    George E. Andrews and Mohamed El Bachraoui, Certain positive q-series and inequalities for two-color partitions, arXiv:2507.09276v1 (2025). Section 3, Conjecture 3 (p. 4) uses equation (1.3) and the definition of positivity in Section 1 (p. 1). The authors pose the full fixed-parameter statement as a conjecture in this version.

## Definitions and assumptions

    The parameters are k=m=2 and q is a formal indeterminate. The coefficients lie in ℤ, and n ranges over all natural numbers. In Lean the degree-n coefficient is computed with j and i ranging from 0 through n. Each omitted summand starts in a degree above n, and each omitted factor is congruent to 1 through degree n.
