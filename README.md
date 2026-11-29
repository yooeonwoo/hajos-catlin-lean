# Catlin's Counterexamples to Hajós' Conjecture ($k \ge 7$) in Lean 4

Standalone Lean 4 (`v4.35.0-rc2`) formalization of Catlin's theorem (1979) showing that for every $k \ge 7$, there exists a finite simple graph $G$ with $\chi(G) \ge k$ containing no subdivision of $K_k$, matching the exact statement `HajosConjecture.hajos_conjecture.variants.catlin` from `google-deepmind/formal-conjectures`.

## Proof Overview

1. **13-vertex base graph (`baseGraph`):** Partition `Fin 13` into five cliques of sizes `(3, 3, 2, 3, 2)` arranged around a 5-cycle $C_5$, with complete bipartite connections between consecutive bags. Since any three vertices contain an edge (`baseTriple`), $\alpha(G_7) = 2$ and $\chi(G_7) \ge 7$.
2. **Cut obstruction (`cut_exists`, `base_no_subdivision`):** For every 7-element subset $B \subseteq \mathrm{Fin}\,13$, one of the five bags $i$ has strictly fewer free vertices in its two neighboring bags than non-adjacent branch pairs between bag $i$ and the two non-neighboring bags, obstructing any $K_7$-subdivision.
3. **Iterated cone join (`cone`, `uncone`, `coneColorBound`):** Adjoining a universal vertex raises the chromatic number by 1 while dropping any $K_{n+1}$-subdivision down to a $K_n$-subdivision in the base graph, yielding counterexamples for every $k \ge 7$.

## References

- Paul A. Catlin (1979), *Hajós' graph-coloring conjecture: variations and counterexamples*, J. Combin. Theory Ser. B 26(2), 268–274, DOI: `10.1016/0095-8956(79)90062-5`.
- Statement source: `google-deepmind/formal-conjectures`, `FormalConjectures/Wikipedia/HajosConjecture.lean`.
