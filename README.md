# Ancilla-free photonic pair sources cannot produce |AME(4,3)⟩ — Lean 4 proof

Lean 4 proof that no weighting of the complete graph $K_4$ over an integral domain with $2 \ne 0$
(in particular over $\mathbb{C}$) has perfect-matching sums equal to the four-qutrit AME state
$\sum_{i,j \in \mathbb{Z}/3} |i, j, i+j, i+2j\rangle$, nor to any state in its local
$\mathrm{GL}_3^{\otimes 4}$ orbit. This answers one case of Question 5 of Krenn, Gu and Soltész,
*Questions on the structure of perfect matchings inspired by quantum physics* (arXiv:1902.06023).

- Main theorems: `ame43_no_pair_source_solution`, `ame43_slocc_orbit_no_solution`,
  `ame43_no_solution_complex` in `PhotonicAME43/AME43.lean`.
- Section 7 of `PhotonicAME43/AME43.lean` treats a different model: on four paths, three-photon
  sources on each triple of paths and single-photon sources on each path. Post-selecting one photon
  per path, the accepted patterns are the five perfect matchings of the hypergraph whose edges are
  the four triples and the four singletons (one triple with the single on the remaining path, four
  ways; or the four singles together). `hyper31ModelAmp` is the sum over these five matchings for
  arbitrary weights, and `hyper31_ame43_has_solution` proves that with the $\{0,1\}$ weights
  `hyper31V`, `hyper31H` it equals the AME(4,3) state on all 81 basis states, over every
  commutative ring. This corrects an earlier version, which omitted the four-singles matching and
  so gave amplitude 2 on $|0000\rangle$; see `CHANGELOG.md`.
- `PhotonicAME43/FormalConjecturesWrapper.lean` states `pmSum4_no_solution_ame43` with the same text
  as in `FormalConjectures/Paper/MonochromaticQuantumGraph.lean`. The definitions `WeightsN`, `V`,
  `pmSumN` are copies of those in Formal Conjectures (`Type*` in place of `Type`).
- No `sorry`, no `native_decide`. Axioms: `propext`, `Classical.choice`, `Quot.sound`.

Build (Lean v4.34.1, Mathlib pinned in `lake-manifest.json`):

    lake exe cache get
    lake build

Paper, certificates and independent verifiers: https://doi.org/10.5281/zenodo.24576893

AI assistance: this formalisation was written with substantial help from AI assistants, including
Claude (Anthropic). The author checked and re-ran it.

License: Apache-2.0.
