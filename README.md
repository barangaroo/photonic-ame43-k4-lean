# Ancilla-free photonic pair sources cannot produce |AME(4,3)⟩ — Lean 4 proof

Lean 4 proof that no weighting of the complete graph $K_4$ over an integral domain with $2 \ne 0$
(in particular over $\mathbb{C}$) has perfect-matching sums equal to the four-qutrit AME state
$\sum_{i,j \in \mathbb{Z}/3} |i, j, i+j, i+2j\rangle$, nor to any state in its local
$\mathrm{GL}_3^{\otimes 4}$ orbit. This answers one case of Question 5 of Krenn, Gu and Soltész,
*Questions on the structure of perfect matchings inspired by quantum physics* (arXiv:1902.06023).

- Main theorems: `ame43_no_pair_source_solution`, `ame43_slocc_orbit_no_solution`,
  `ame43_no_solution_complex` in `PhotonicAME43/AME43.lean`.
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
