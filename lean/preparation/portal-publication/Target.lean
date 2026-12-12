import Mathlib

def wishpool_target_prop : Prop :=
  ∀ q : ℕ, 3 ≤ q →
    let eigenvalue (r : ℕ) : ℝ :=
      2 * Real.cos ((r : ℝ) * Real.pi / (q : ℝ))
    let sine (r : ℕ) (j : Fin (q - 1)) : ℝ :=
      Real.sin ((r : ℝ) * ((j.val : ℝ) + 1) * Real.pi / (q : ℝ))
    let mixingEntry (t : ℝ) (j k : Fin (q - 1)) : ℝ :=
      Complex.normSq (Finset.sum (Finset.range (q - 1)) (fun m =>
        let r := m + 1
        let projectorEntry : ℝ := (2 / (q : ℝ)) * sine r j * sine r k
        Complex.exp (Complex.I * (t : ℂ) * (eigenvalue r : ℂ)) *
          (projectorEntry : ℂ)))
    (∃ μ : MeasureTheory.Measure ℝ, μ Set.univ = 1 ∧
      ∀ j k : Fin (q - 1),
        MeasureTheory.integral μ (fun t => mixingEntry t j k) = 1 / ((q - 1 : ℕ) : ℝ)) ↔
      (∀ r s u v : ℕ, 1 ≤ r → r < s → s < q → 1 ≤ u → u < v → v < q →
        eigenvalue r - eigenvalue s = eigenvalue u - eigenvalue v →
        (s - r) % 2 = (v - u) % 2)
