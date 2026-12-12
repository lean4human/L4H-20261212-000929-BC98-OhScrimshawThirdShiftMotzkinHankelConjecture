# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Oh–Scrimshaw’s Conjecture on Shift-Three q-Motzkin Hankel Determinants (Printed Version)

## Original statement

    For each integer $n\ge 1$, define $t_n$ and take $f_n$ from the preceding conjecture in the paper.
    
    $$
    t_n(q)=\sum_{k=0}^{\lfloor n/3\rfloor}q^{3k},
    \qquad
    f_n(q)=
    \begin{cases}
    \displaystyle\sum_{\substack{1\le k\le n\\k\not\equiv 1\pmod 3}}q^k
        & \text{if } n\equiv 0\pmod 3,\\
    (q+1)t_n(q) & \text{otherwise}.
    \end{cases}
    $$
    
    The printed conjecture asserts that for every integer $n\ge 1$ there exist an integer $c_n\ge 0$ and a polynomial $g_n(q)\in\mathbb{Z}_{\ge 0}[q]$ such that
    
    $$
    \det\bigl[M_{i+j+3}(q)\bigr]_{0\le i,j<n}
      =(-1)^{\lfloor n/3\rfloor}q^{c_n}f_n(q).
    $$
    
    If $n\equiv 1\pmod 3$, then $g_n(q)=(q+1)^2t_n(q)^2$. If $n\equiv 2\pmod 3$, then $t_n(q)\mid g_n(q)$.
    
    The printed equation uses $f_n$ and the conditions on the nonnegative-coefficient polynomial use $g_n$. On the following page the authors note that $f_{3m+1}(q)=f_{3m+2}(q)$ for $m\ge 0$.

## Source or original work

    Se-Jin Oh and Travis Scrimshaw. Identities from representation theory. First arXiv version, April 30, 2018. Appendix A, Conjecture A dot Three on page sixty-two, with the note at the start of page sixty-three.

## Definitions and assumptions

    Let $q$ be an indeterminate. All displayed polynomial identities and divisibility are in $\mathbb{Z}[q]$. Define Cigler's sequence $M_r(q)$ for every integer $r\ge 0$ by
    
    $$
    M_0(q)=1,\qquad
    M_{r+1}(q)=M_r(q)+\sum_{k=0}^{r-1} q^{k+1}M_k(q)M_{r-k-1}(q).
    $$
    
    The sum is empty at $r=0$.
