import Mathlib

open Matrix Finset
open scoped BigOperators RealInnerProductSpace

/- Definitions follow D5/S3/Estimation/CorrelationTopEigenvectorWeight.lean
   at TrureTuring revision 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5. -/

/-- A real positive semidefinite matrix with unit diagonal. -/
def StepanovHerrmannGuhrQIII5.IsCorrelation {n : ℕ} (c : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  c.PosSemidef ∧ ∀ i, c i i = 1

/-- The mean over strictly lower triangular correlation coefficients. -/
noncomputable def StepanovHerrmannGuhrQIII5.meanCorr {n : ℕ} (c : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  2 / ((n : ℝ) * ((n : ℝ) - 1)) * ∑ i, ∑ j with j < i, c i j

/-- The source standard deviation over the off-diagonal correlations. -/
noncomputable def StepanovHerrmannGuhrQIII5.stdCorr {n : ℕ} (c : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  Real.sqrt (2 / ((n : ℝ) * ((n : ℝ) - 1)) *
    ∑ i, ∑ j with j < i, c i j ^ 2 - StepanovHerrmannGuhrQIII5.meanCorr c ^ 2)

/-- The normalized all-ones vector. -/
noncomputable def StepanovHerrmannGuhrQIII5.delta (n : ℕ) : EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun _ => (Real.sqrt (n : ℝ))⁻¹)

/-- Every top eigenvector has less weight than another vector in each eigenbasis. -/
def StepanovHerrmannGuhrQIII5.SatisfiesWGap {n : ℕ} (c : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∀ (v : OrthonormalBasis (Fin n) ℝ (EuclideanSpace ℝ (Fin n)))
    (l : Fin n → ℝ),
    (∀ j, c *ᵥ (v j : Fin n → ℝ) = l j • (v j : Fin n → ℝ)) →
    ∀ i, (∀ j, l j ≤ l i) →
      ∃ j, j ≠ i ∧
        ⟪v i, StepanovHerrmannGuhrQIII5.delta n⟫ ^ 2 < ⟪v j, StepanovHerrmannGuhrQIII5.delta n⟫ ^ 2

/-- The source domain A minus the union of A₁ and A₂. -/
def StepanovHerrmannGuhrQIII5.domainD (c σ : ℝ) : Prop :=
  (0 < c ∧ 0 < σ ∧ c ^ 2 + σ ^ 2 < 1) ∧
    ¬ (c ≥ 1 / 2 ∨ σ < c) ∧
    ¬ (σ > Real.sqrt 3 * c ∨ (c < σ ∧ σ < 1 - c))

/-- Question III.5 under the preregistered eventual-existence reading. -/
def wishpool_target_prop : Prop :=
  ∀ c σ : ℝ, StepanovHerrmannGuhrQIII5.domainD c σ →
    ((∃ m : ℕ, ∀ n ≥ m, ∃ a : Matrix (Fin n) (Fin n) ℝ,
      StepanovHerrmannGuhrQIII5.IsCorrelation a ∧
        StepanovHerrmannGuhrQIII5.meanCorr a = c ∧ StepanovHerrmannGuhrQIII5.stdCorr a = σ ∧
        StepanovHerrmannGuhrQIII5.SatisfiesWGap a) ↔ c < σ)
