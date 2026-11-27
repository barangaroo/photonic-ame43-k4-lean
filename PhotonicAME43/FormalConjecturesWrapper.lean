import PhotonicAME43.AME43

/-!
# Wrapper for formal-conjectures

States `MonochromaticQuantumGraph.pmSum4_no_solution_ame43` from
`FormalConjectures/Paper/MonochromaticQuantumGraph.lean` with the same text.
`WeightsN`, `V`, `pmSumN` and `ame43Target` here are copies of the definitions in that file.
-/

namespace X46X48.PhotonicAME

/-- No weighting of $K_4$ over $\mathbb{C}$ produces $|\mathrm{AME}(4,3)\rangle$. -/
theorem pmSum4_no_solution_ame43 :
    ¬ ∃ W : WeightsN 4 3 ℂ, ∀ ι : V 4 → Fin 3, pmSumN 4 3 W ι = ame43Target ι :=
  ame43_no_solution_complex

#print axioms pmSum4_no_solution_ame43

end X46X48.PhotonicAME
