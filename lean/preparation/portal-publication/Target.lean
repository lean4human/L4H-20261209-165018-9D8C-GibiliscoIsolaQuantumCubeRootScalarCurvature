import Mathlib

open scoped BigOperators MatrixOrder ComplexOrder

/-- Eigenvalues with multiplicity. The target uses this only for positive definite matrices. -/
noncomputable def GibiliscoIsolaCubeRoot.eigenvalues {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℂ) : Fin n → ℝ :=
  if h : A.IsHermitian then h.eigenvalues else 0

/-- Prefix sum after sorting the entries in descending order. -/
noncomputable def GibiliscoIsolaCubeRoot.sortedPrefixSum {n : ℕ}
    (eigenvalues : Fin n → ℝ) (k : ℕ) : ℝ :=
  (((List.ofFn eigenvalues).mergeSort (fun a b => decide (b ≤ a))).take k).sum

/-- The paper's mixing order, with the more mixed spectrum first. -/
def GibiliscoIsolaCubeRoot.moreMixed {n : ℕ} (x y : Fin n → ℝ) : Prop :=
  (∀ k < n, GibiliscoIsolaCubeRoot.sortedPrefixSum x k ≤
    GibiliscoIsolaCubeRoot.sortedPrefixSum y k) ∧
  GibiliscoIsolaCubeRoot.sortedPrefixSum x n = GibiliscoIsolaCubeRoot.sortedPrefixSum y n

/-- Power sum of the eigenvalue cube roots. -/
noncomputable def GibiliscoIsolaCubeRoot.rootMoment {n : ℕ}
    (eigenvalues : Fin n → ℝ) (k : ℕ) : ℝ :=
  ∑ i, (eigenvalues i ^ (1 / 3 : ℝ)) ^ k

/-- Spectral formula for the scalar curvature of the pullback by A ↦ 3A^(1/3). -/
noncomputable def GibiliscoIsolaCubeRoot.spectralCurvature {n : ℕ}
    (eigenvalues : Fin n → ℝ) : ℝ :=
  let s := GibiliscoIsolaCubeRoot.rootMoment eigenvalues
  (((4 * (n : ℝ) ^ 2 - 2) * (s 1) ^ 2 - 2 * (n : ℝ) * s 2) * s 4 -
    8 * (n : ℝ) * s 1 * s 5 + 8 * s 6) / (9 * (s 4) ^ 2)

open GibiliscoIsolaCubeRoot (eigenvalues moreMixed spectralCurvature)

/-- The quantum p = 3 instance of Gibilisco–Isola Conjecture 4.2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ A B : Matrix (Fin n) (Fin n) ℂ,
    A.PosDef → A.trace = 1 → B.PosDef → B.trace = 1 →
    moreMixed (eigenvalues A) (eigenvalues B) →
    spectralCurvature (eigenvalues B) ≤ spectralCurvature (eigenvalues A) ∧
      ((¬ ∃ π : Equiv.Perm (Fin n), eigenvalues A = eigenvalues B ∘ π) →
        spectralCurvature (eigenvalues B) < spectralCurvature (eigenvalues A))
