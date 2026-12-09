# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Brask–Chaves conjecture on the chained Bell inequality for odd input counts

## Original statement

    Let $p(a,b\mid x,y)$ be a finite causal outcome-dependent (COD) model with the factorization in Eq. (7). Bob receives Alice's raw output $a$.
    
    $$
    p(a,b\mid x,y)=\sum_{\lambda\in\Lambda}
      w_\lambda A_x(a\mid\lambda)B_y(b\mid a,\lambda).
    $$
    
    For the inequality, use Alice's relabelled output $c=a\oplus r_x$, with $r_x=1$ at even one-based inputs and $r_x=0$ at odd inputs. Here $\oplus$ denotes addition modulo two.
    
    $$
    q(c,b\mid x,y)=p(c\oplus r_x,b\mid x,y).
    $$
    
    Does the following form of Eq. (25) hold for every odd input count and every such model?
    
    $$
    \sum_{i=1}^{n}q(c\ne b\mid i,i)
    +\sum_{i=1}^{n-1}q(c\ne b\mid i+1,i)
    +q(c=b\mid 1,n)\ge 1.
    $$
    
    An event probability under $q$ sums $q(c,b\mid x,y)$ over the output pairs satisfying the event.

## Source or original work

    J. B. Brask and R. Chaves, Bell scenarios with communication, arXiv:1607.08182v1 (27 July 2016). Journal of Physics A: Mathematical and Theoretical 50(9), 094001 (2017). DOI 10.1088/1751-8121/aa5840.

## Definitions and assumptions

    Both parties have inputs $x,y\in\{1,\ldots,n\}$ for the same positive odd integer $n$. Their raw outputs are $a,b\in\{0,1\}$. The hidden-variable set $\Lambda$ is finite. The weights $w_\lambda$ and both response functions $A_x(a\mid\lambda)$ and $B_y(b\mid a,\lambda)$ take nonnegative real values. For all applicable indices, including each raw value $a$ in Bob’s normalization,
    
    $$
    \sum_{\lambda\in\Lambda} w_\lambda=1,\qquad
    \sum_{a=0}^1 A_x(a\mid\lambda)=1,\qquad
    \sum_{b=0}^1 B_y(b\mid a,\lambda)=1.
    $$
