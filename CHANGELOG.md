# Changelog

## 2026-12-05

- Corrects Proposition 8 ("A (3+1)-photon source suffices") of the paper at
  https://doi.org/10.5281/zenodo.24576893 (versions 1 and 2): the previous construction gave
  amplitude 2 on |0000⟩, not 1. In the three-photon plus single-photon model, the perfect matching
  made of the four single-photon sources also contributes to |0000⟩, and the earlier Lean amplitude
  `hyper31Amp` left that matching out while the triple avoiding path 0 also emitted 000.
- `hyper31Amp` is replaced by `hyper31ModelAmp`, the sum over all five perfect matchings of the
  hypergraph model, defined for arbitrary weights.
- `hyper31H` no longer contains 000 for the triple avoiding path 0; |0000⟩ now comes from the four
  single-photon sources.
- `hyper31_ame43_nat_verified` (kernel `decide`) and `hyper31_ame43_has_solution` (every
  commutative ring) are restated for the five-matching model amplitude and reproved. Axioms:
  `propext` only. The pair-source no-go theorems are unchanged.

## 2026-11-27

- Initial release (commit ce991b2).
