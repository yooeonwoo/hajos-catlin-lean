/-
Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import HajosCatlin.Defs
public import HajosCatlin.Proof

@[expose] public section

open SimpleGraph CatlinProof

namespace HajosConjecture

/--
**Catlin (1979): counterexamples for every $k \ge 7$.**

*Reference:* Catlin, P. A. (1979). "Hajós' graph-coloring conjecture: variations and
counterexamples." *J. Combin. Theory Ser. B* 26, pp. 268--274.
-/
theorem hajos_conjecture.variants.catlin (k : ℕ) (hk : 7 ≤ k) :
    ∃ (V : Type) (_ : Fintype V) (G : SimpleGraph V),
      (k : ℕ∞) ≤ G.chromaticNumber ∧ ¬ ContainsSubdivision (completeGraph (Fin k)) G := by
  induction k, hk using Nat.le_induction with
  | base =>
    exact ⟨Fin 13, inferInstance, baseGraph, baseColorBound _ baseTriple, base_no_subdivision⟩
  | succ n _ ih =>
    obtain ⟨V, _, G, hc, hs⟩ := ih
    exact ⟨Option V, inferInstance, cone G, coneColorBound _ (fun _ => trivial) (fun h => h) hc,
      fun h => hs (uncone h)⟩

end HajosConjecture
