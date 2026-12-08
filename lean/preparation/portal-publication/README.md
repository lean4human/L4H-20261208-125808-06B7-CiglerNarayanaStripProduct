# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 2 on the Narayana Strip Product at Heights 4m and 4m+1

## Original statement

    Let $\Delta_{2n}^{(h)}$ be the set of Dyck paths of length $2n$ whose heights stay in $0\le y\le h$. A path starts and finishes at height zero and takes unit up-steps and down-steps. The weight of an up-step is $1$ and the weight of a down-step from height $k+1$ to height $k$ is the $k$-th entry (starting at $k=0$) of the chosen weight sequence.
    
    Use the following two periodic weight sequences.
    
    $$
    \tau^+(t)=(1,t,1,t,\ldots),\qquad
    \tau^-(t)=(1,t,-1,-t,1,t,-1,-t,\ldots).
    $$
    
    Write $C_n^{(h)}(t)$ and $c_n^{(h)}(t)$ for the sums of the corresponding path weights (products of step weights) over $\Delta_{2n}^{(h)}$, with the empty path having weight $1$. Define the formal power series
    
    $$
    C^{(h)}(t,z)=\sum_{n\ge0}C_n^{(h)}(t)z^n,\qquad
    c^{(h)}(t,z)=\sum_{n\ge0}c_n^{(h)}(t)z^n.
    $$
    
    Prove that for every integer $m\ge1$ both identities hold in $\mathbb Z[t][[z]]$.
    
    $$
    \begin{aligned}
    C^{(4m)}(t^2,z^2)&=c^{(4m)}(t,z)c^{(4m)}(-t,-z),\\
    C^{(4m+1)}(t^2,z^2)&=c^{(4m+1)}(t,z)c^{(4m+1)}(-t,-z).
    \end{aligned}
    $$
    
    Equivalently, for each $h\in\{4m,4m+1\}$ and every integer $N\ge0$, the following equality holds in $\mathbb Z[t]$.
    
    $$
    \begin{cases}
    C_{N/2}^{(h)}(t^2),&N\text{ even},\\
    0,&N\text{ odd}
    \end{cases}
    =\sum_{i=0}^N c_i^{(h)}(t)(-1)^{N-i}c_{N-i}^{(h)}(-t).
    $$

## Source or original work

    Johann Cigler, Some sequences and number triangles which are related to Narayana polynomials and to q-Narayana polynomials for q=-1, arXiv:2608.03363v2 (2 September 2026). arXiv:2608.03363v2, §4, Conjecture 2, equation (79), p. 20. In v1, §4, Conjecture 1, equation (62), p. 17.

## Definitions and assumptions

    The block index $m$ is an integer with $m\ge1$. Path lengths are $2n$ with $n\ge0$, and the height bound is inclusive. The coefficients lie in $\mathbb Z[t]$ with $t$ an indeterminate, and $z$ is the formal semilength variable. The identities concern all $z$-coefficients, including the constant and odd-degree coefficients.
