# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s common order-9 recurrence conjecture for OEIS A235280

## Original statement

    For positive integers $n,k$, let $T(n,k)$ count the indexed $(n+1)\times(k+1)$ arrays with entries in $\{0,1,2,3,4\}$ such that every contiguous $2\times2$ block $\begin{smallmatrix}a&b\\c&d\end{smallmatrix}$ satisfies $|(a+d)-(b+c)|=5$.
    
    With signed lag coefficients $(c_1,\ldots,c_9)=(1,15,-15,-80,80,180,-180,-144,144)$, Hardin’s conjecture is that for every $n,k\ge 1$, both of the following identities hold.
    
    $$
    \begin{aligned}
    T(n+9,k)&=\sum_{j=1}^{9} c_j\,T(n+9-j,k),\\
    T(n,k+9)&=\sum_{j=1}^{9} c_j\,T(n,k+9-j).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A235280 (entry dated 5 January 2014). OEIS A235280, FORMULA, first and last lines (rev. #9, 18 June 2022, internal lines 19 and 22), “apparently all rows and columns satisfy the same order 9 recurrence”. NAME and OFFSET specify the arrays and positive indices. The signed lags are in A235279, FORMULA (rev. #9, internal line 7).

## Definitions and assumptions

    Each indexed array is counted individually. The two table indices start at $1$. The recurrence uses integer arithmetic and starts at varying index $10$ in either direction, including slices whose fixed index is $1$.
