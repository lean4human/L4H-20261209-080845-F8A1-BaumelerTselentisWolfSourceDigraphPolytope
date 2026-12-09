# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kefalopoda inequalities for the source-digraph polytope

## Original statement

    A source is a vertex of in-degree zero. For each $n\ge 2$, let $Q_n^{\mathrm{src}}\subseteq\mathbb R^{n(n-1)}$ be the convex hull of the adjacency vectors of all digraphs on $[n]$ that have at least one source. The coordinate $(s,r)$ of an adjacency vector is $1$ if the arc $s\to r$ is present and $0$ otherwise.
    
    Let $\widetilde Q_n^{\mathrm{src}}$ be the set of real vectors $x=(x_{sr})_{s\ne r}$ satisfying the trivial and kefalopoda inequalities of Definition 13.
    $$
    \begin{aligned}
    0 &\le x_{sr} && (s\ne r),\\
    x_{sr} &\le 1 && (n\ge 3,\ s\ne r),\\
    \sum_{r\in[n]} x_{f(r),r} &\le n-1
      && \bigl(f:[n]\to[n],\ \forall r\in[n]\; f(r)\ne r\bigr).
    \end{aligned}
    $$
    
    Does $\widetilde Q_n^{\mathrm{src}}=Q_n^{\mathrm{src}}$ hold for every natural number $n\ge 2$?

## Source or original work

    Ämin Baumeler, Eleftherios-Ermis Tselentis, and Stefan Wolf, *Graphical Tests of Causality*, arXiv:2511.22552v1 (27 November 2025). Section 5, p. 24, paragraph immediately after Definition 13 and Eqs. (58)–(60). “In general, this identity is unsolved.”

## Definitions and assumptions

    Let $n\ge 2$ be a natural number and $[n]=\{0,\ldots,n-1\}$. The graphs are simple directed graphs on $[n]$. Their arcs form a subset of the ordered pairs $(s,r)$ with $s\ne r$, where $s$ is the sender and $r$ is the receiver. All polytope coordinates lie in $\mathbb R$.
