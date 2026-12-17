import Mathlib

/-
The tiling predicate adapts Erdos634.Triangle.IsCongruentTriangleTileable
from Formal Conjectures (commit 9bc65daced6ad17f08f3fada894af359ce75c38b).
Copyright 2026 The Formal Conjectures Authors.
Licensed under the Apache License, Version 2.0 (https://www.apache.org/licenses/LICENSE-2.0).
-/

private abbrev E634Triangle := Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2))

private def E634SideLengths (triangle : E634Triangle) : Multiset ℝ :=
  {dist (triangle.points 0) (triangle.points 1),
   dist (triangle.points 1) (triangle.points 2),
   dist (triangle.points 2) (triangle.points 0)}

private def E634Tileable (n : ℕ) : Prop :=
  ∃ (outer : E634Triangle) (tiles : Finset E634Triangle),
    tiles.card = n ∧
    (∀ first ∈ tiles, ∀ second ∈ tiles,
      first ≠ second → first.interior ∩ second.interior = ∅) ∧
    (∀ first ∈ tiles, ∀ second ∈ tiles, E634SideLengths first = E634SideLengths second) ∧
    (⋃ tile ∈ tiles, tile.closedInterior) = outer.closedInterior

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, Nat.Prime p → 3 < p → p % 4 = 3 → ¬ E634Tileable p
