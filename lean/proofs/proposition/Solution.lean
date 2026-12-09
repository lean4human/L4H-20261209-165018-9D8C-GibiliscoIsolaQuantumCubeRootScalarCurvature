-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Geometry.AlphaGeometry.QuantumCubeRootScalarCurvatureMonotone

open D5.S3.Geometry.AlphaGeometry.QuantumCubeRootScalarCurvatureMonotone
  (densityStates eig scal3_eq_spectral_ratio result)
open D5.S3.Geometry.AlphaGeometry.CubeRootSpectralMonotonicity.Vector
  (lambdaRatio spectralRatio spectralN)
open D5.S3.Geometry.AlphaGeometry.PairCurvatureInequality (P_evalSum)

private theorem quantumCubeRootLambdaRatio_eq {n : ℕ} (spectrum : Fin n → ℝ) :
    lambdaRatio spectrum = GibiliscoIsolaCubeRoot.spectralCurvature spectrum := by
  simp only [lambdaRatio, spectralRatio, spectralN, P_evalSum,
    GibiliscoIsolaCubeRoot.spectralCurvature, GibiliscoIsolaCubeRoot.rootMoment]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn A B hA hTraceA hB hTraceB hMix
  have hDensityA : A ∈ densityStates n := ⟨hA, hTraceA⟩
  have hDensityB : B ∈ densityStates n := ⟨hB, hTraceB⟩
  have hMix' :
      D5.S3.Geometry.AlphaGeometry.PositiveSimplexGeometryAndMixing.moreMixed (eig A) (eig B) :=
    hMix
  change GibiliscoIsolaCubeRoot.spectralCurvature (eig B) ≤
      GibiliscoIsolaCubeRoot.spectralCurvature (eig A) ∧
    ((¬ ∃ π : Equiv.Perm (Fin n), eig A = eig B ∘ π) →
      GibiliscoIsolaCubeRoot.spectralCurvature (eig B) <
        GibiliscoIsolaCubeRoot.spectralCurvature (eig A))
  simpa only [scal3_eq_spectral_ratio n hn A hDensityA,
    scal3_eq_spectral_ratio n hn B hDensityB, quantumCubeRootLambdaRatio_eq] using
    (result n hn A B hDensityA hDensityB hMix')
