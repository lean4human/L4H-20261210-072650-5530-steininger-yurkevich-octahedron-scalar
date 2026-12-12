-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Geometry.Polygons.SteiningerYurkevichOctahedronScalarRefutation

open D5.S3.Geometry.Polygons

private theorem octahedronScalarShadow_eq (M : Matrix (Fin 2) (Fin 3) ℝ) :
    SteiningerYurkevichOctahedronScalarRefutation.shadow M = octahedronScalarShadow M := by
  unfold SteiningerYurkevichOctahedronScalarRefutation.shadow
    D5.S3.Quantum.Entanglement.SymmetricBellPolytopeNotCrossPolytope.crossPolytope
    D5.S3.Combinatorics.Geometry.CrossPolytopeFaceCounts.crossHull
  rw [Set.image_image]
  change ((EuclideanSpace.equiv (Fin 2) ℝ).symm.toLinearMap.comp M.mulVecLin) '' convexHull ℝ _ = _
  rw [LinearMap.image_convexHull]
  unfold octahedronScalarShadow
  congr 1
  ext p
  simp only [Set.mem_image, Set.mem_ofPred_eq, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨x, ⟨j, rfl | rfl⟩, rfl⟩
    · exact ⟨j, Or.inl (by ext i; simp [Matrix.col])⟩
    · exact ⟨j, Or.inr (by ext i; simp [Matrix.col, Matrix.mulVec_neg])⟩
  · rintro ⟨j, rfl | rfl⟩
    · refine ⟨Pi.single j 1, ⟨j, Or.inl rfl⟩, ?_⟩
      ext i; simp [Matrix.col]
    · refine ⟨-Pi.single j 1, ⟨j, Or.inr rfl⟩, ?_⟩
      ext i; simp [Matrix.col, Matrix.mulVec_neg]

private theorem octahedronScalarProjectionValues_eq :
    SteiningerYurkevichOctahedronScalarRefutation.projectionValues =
      octahedronScalarProjectionValues := by
  ext r
  simp only [SteiningerYurkevichOctahedronScalarRefutation.projectionValues,
    Set.mem_ofPred_eq, SteiningerYurkevichOctahedronScalarRefutation.IsProjection,
    octahedronScalarShadow_eq, SteiningerYurkevichOctahedronScalarRefutation.octahedralScalar,
    SteiningerYurkevichOctahedronScalarRefutation.diameter,
    SteiningerYurkevichOctahedronScalarRefutation.squareSide,
    SteiningerYurkevichOctahedronScalarRefutation.enclosingSquareLengths,
    octahedronScalarProjectionValues, octahedronScalarValue, octahedronScalarEnclosingLengths]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply SteiningerYurkevichOctahedronScalarRefutation.result
  simpa only [SteiningerYurkevichOctahedronScalarRefutation.claim,
    octahedronScalarProjectionValues_eq, wishpool_target_prop] using h
