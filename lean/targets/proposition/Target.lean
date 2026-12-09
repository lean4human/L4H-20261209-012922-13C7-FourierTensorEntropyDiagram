import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Trace

open scoped BigOperators Classical ComplexOrder

/-- A complex positive semidefinite matrix with trace one, including mixed states. -/
def FourierEntropyDiagram.IsDensity {ι : Type} [Fintype ι]
    (ρ : Matrix ι ι ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- The normalized cyclic Fourier matrix with the positive exponential of equation (9). -/
noncomputable def FourierEntropyDiagram.cyclic (d : ℕ) : Matrix (Fin d) (Fin d) ℂ :=
  fun j k =>
    (↑(Real.sqrt (d : ℝ)) : ℂ)⁻¹ *
      Complex.exp (2 * (↑Real.pi : ℂ) * Complex.I * (j.val : ℂ) * (k.val : ℂ) / (d : ℂ))

/-- The tensor is indexed by pairs of factor indices in each basis. -/
noncomputable def FourierEntropyDiagram.tensor (d₁ d₂ : ℕ) :
    Matrix (Fin d₁ × Fin d₂) (Fin d₁ × Fin d₂) ℂ :=
  fun j k => FourierEntropyDiagram.cyclic d₁ j.1 k.1 *
    FourierEntropyDiagram.cyclic d₂ j.2 k.2

/-- A finite order is represented by some α and order infinity by none. -/
def FourierEntropyDiagram.ValidOrder (order : Option ℝ) : Prop :=
  match order with
  | some α => (1 / 2 : ℝ) ≤ α
  | none => True

/-- Rényi entropy in bits, with the Shannon and min-entropy values of equation (6). -/
noncomputable def FourierEntropyDiagram.renyi {ι : Type} [Fintype ι]
    (order : Option ℝ) (p : ι → ℝ) : ℝ :=
  match order with
  | none => -Real.logb 2 (⨆ i, p i)
  | some α =>
    if α = 1 then -∑ i, p i * Real.logb 2 (p i)
    else Real.logb 2 (∑ i, (p i) ^ α) / (1 - α)

/-- All pairs of Rényi entropies of the two projective measurements. The columns of U
give the second basis in coordinates of the first basis. -/
noncomputable def FourierEntropyDiagram.diagram {ι : Type} [Fintype ι]
    (U : Matrix ι ι ℂ) (α β : Option ℝ) : Set (ℝ × ℝ) :=
  {h | ∃ ρ : Matrix ι ι ℂ, FourierEntropyDiagram.IsDensity ρ ∧
    h = (FourierEntropyDiagram.renyi α (fun i => (ρ i i).re),
         FourierEntropyDiagram.renyi β (fun j => ((U.conjTranspose * ρ * U) j j).re))}

/-- Conjecture V.7 of Abdelkhalek et al. for every composite factorization. -/
def wishpool_target_prop : Prop :=
  ∀ (d₁ d₂ : ℕ), 2 ≤ d₁ → 2 ≤ d₂ →
    ∀ (α β : Option ℝ),
      FourierEntropyDiagram.ValidOrder α → FourierEntropyDiagram.ValidOrder β →
      FourierEntropyDiagram.diagram (FourierEntropyDiagram.cyclic (d₁ * d₂)) α β =
      FourierEntropyDiagram.diagram (FourierEntropyDiagram.tensor d₁ d₂) α β
