# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Steininger–Yurkevich conjecture on the diameter and enclosing square of octahedral projections

## Original statement

    Let $O=\operatorname{conv}\{\pm e_1,\pm e_2,\pm e_3\}\subset\mathbb{R}^3$ be the regular octahedron, where $e_i$ are the standard basis vectors. For a planar projection $P$ of $O$, let $\operatorname{Diam}(P)$ be its Euclidean diameter and let $s(P)$ be the infimum of the side lengths of squares containing $P$. Set $o(P)=\operatorname{Diam}(P)+\frac{23}{10}s(P)$. With both extrema taken over all orthogonal projections $\pi:\mathbb{R}^3\to\mathbb{R}^2$, does the following inequality hold?
    
    $$\sup_{\pi} o(\pi(O)) \le \frac{3\sqrt{2}}{4}\inf_{\pi} o(\pi(O))$$

## Source or original work

    Jakob Steininger and Sergey Yurkevich, The Nieuwland number of the Octahedron, arXiv:2609.10788v1 (September 2026). DOI 10.48550/arXiv.2609.10788. §3, “Remarks and discussion,” printed and PDF p. 8, the unnumbered displayed supremum–infimum inequality for o immediately after Proposition 8 and its proof. The orthonormal-row matrix description of projections is on p. 2.

## Definitions and assumptions

    Each projection is given by a real $2\times 3$ matrix $M$ with $MM^{\mathsf T}=I_2$. Its shadow is the convex hull of its signed columns. The enclosing squares may have any orientation and center in the plane. The infimum is the same for closed squares and for squares whose interiors contain $P$, since a closed enclosure can be enlarged about its center.
