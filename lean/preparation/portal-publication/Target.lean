import Mathlib

def octahedronScalarShadow (M : Matrix (Fin 2) (Fin 3) ℝ) :
    Set (EuclideanSpace ℝ (Fin 2)) :=
  convexHull ℝ {p | ∃ j : Fin 3,
    p = WithLp.toLp 2 (Matrix.col M j) ∨ p = -(WithLp.toLp 2 (Matrix.col M j))}

def octahedronScalarEnclosingLengths (P : Set (EuclideanSpace ℝ (Fin 2))) : Set ℝ :=
  {l : ℝ | 0 ≤ l ∧
    ∃ R : Matrix.specialOrthogonalGroup (Fin 2) ℝ, ∃ t : EuclideanSpace ℝ (Fin 2),
      ∀ p : EuclideanSpace ℝ (Fin 2), p ∈ P → ∀ i : Fin 2,
        |(Matrix.mulVec (R : Matrix (Fin 2) (Fin 2) ℝ) (WithLp.ofLp (p - t))) i| ≤ l / 2}

noncomputable def octahedronScalarValue (P : Set (EuclideanSpace ℝ (Fin 2))) : ℝ :=
  Metric.diam (convexHull ℝ P) + (23 : ℝ) / 10 * sInf (octahedronScalarEnclosingLengths P)

def octahedronScalarProjectionValues : Set ℝ :=
  {r : ℝ | ∃ M : Matrix (Fin 2) (Fin 3) ℝ,
    M * M.transpose = 1 ∧ r = octahedronScalarValue (octahedronScalarShadow M)}

def wishpool_target_prop : Prop :=
  sSup octahedronScalarProjectionValues ≤
    (3 * Real.sqrt 2 / 4) * sInf octahedronScalarProjectionValues
