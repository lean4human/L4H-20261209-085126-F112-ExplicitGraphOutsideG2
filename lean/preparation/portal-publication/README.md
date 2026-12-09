# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    An explicit graph with no π-representation by two 2-uniform words

## Original statement

    For a finite simple graph $G$, let $\pi_{x,y}(w)$ be the word obtained by retaining only the letters $x$ and $y$ in $w$, in their original order. Write $G\in\mathcal{G}_2$ precisely when there are two words $w,v$ over $V(G)$ such that each vertex occurs exactly twice in each word and, for every pair of distinct vertices $x,y$, the edge $\{x,y\}$ belongs to $G$ if and only if $\pi_{x,y}(w)=\pi_{x,y}(v)$.
    
    The authors ask for an explicit graph outside $\mathcal{G}_2$. Let $A=\{0,\ldots,23\}$ and let $U_{24}$ be the bipartite graph with vertex parts $A$ and the set of all subsets of $A$, taken as disjoint copies. A point $a$ is adjacent to a subset $S$ exactly when $a\in S$. Show that $U_{24}\notin\mathcal{G}_2$.

## Source or original work

    Duncan Adamson, Amanita Dietz, Pamela Fleischmann, Annika Huch, and Silas Cato Sacher, 2-word-π-representable Graphs, arXiv:2605.27183v1 (26 May 2026). §5 Conclusion, p. 19, final paragraph. “We did not find an example of a graph G such that G ∉ G₂. By Remark 30 we know that such a graph exists. Finding such a graph remains an open problem.” The projection and representation are defined in §2, pp. 4–5, and the uniform classes in Definition 14, p. 10.

## Definitions and assumptions

    Graphs are finite, simple and undirected. The two words are finite, and their alphabet is the entire vertex set in each case. The subset part of $U_{24}$ includes the empty set, and there are no edges within either part.
