import Mathlib

/-- Quantum probability transfer `T_QM(φ, α)` through the angle `φ` during the symmetric time
window of rescaled length `α = ħT/(4MR²)` (arXiv 2612.00327v1, Eq. (17)), for a particle on a
ring whose state has the angular-momentum amplitudes `c m` for `m ∈ [-N, N]`. The quadratic form
is real, so each term contributes its real part. `Real.sinc x = sin x / x` with `Real.sinc 0 = 1`. -/
noncomputable def ringTransfer (N : ℕ) (c : ℤ → ℂ) (φ α : ℝ) : ℝ :=
  α / Real.pi * ∑ m ∈ Finset.Icc (-(N : ℤ)) N, ∑ n ∈ Finset.Icc (-(N : ℤ)) N,
    ((m + n : ℤ) : ℝ) * Real.sinc (α * ((m ^ 2 - n ^ 2 : ℤ) : ℝ)) *
      (starRingEnd ℂ (c m) * c n *
        Complex.exp (((-(((m - n : ℤ) : ℝ) * φ) : ℝ) : ℂ) * Complex.I)).re

/-- The amplitudes `c m`, `m ∈ [-N, N]`, describe a normalized state. -/
def ringNormalized (N : ℕ) (c : ℤ → ℂ) : Prop :=
  ∑ m ∈ Finset.Icc (-(N : ℤ)) N, Complex.normSq (c m) = 1

/-- The wave function `ψ(θ, -T/2) = (2π)^(-1/2) ∑ₘ cₘ e^{i(mθ + m²α)}` at the start of the time
window, written with the rescaled length `α` of the window (arXiv 2612.00327v1, Eq. (14)). -/
noncomputable def ringInitialWave (N : ℕ) (c : ℤ → ℂ) (α θ : ℝ) : ℂ :=
  ((Real.sqrt (2 * Real.pi))⁻¹ : ℝ) * ∑ m ∈ Finset.Icc (-(N : ℤ)) N,
    c m * Complex.exp ((((m : ℝ) * θ + (m : ℝ) ^ 2 * α) : ℝ) * Complex.I)

/-- At `α = π/2` the transfers through two antipodal points differ by `1 - 2P`, where `P` is the
initial probability of the half circle from `φ` to `φ + π` (arXiv 2612.00327v1, Eq. (45)). -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (c : ℤ → ℂ) (φ : ℝ), ringNormalized N c →
    ringTransfer N c φ (Real.pi / 2) - ringTransfer N c (φ + Real.pi) (Real.pi / 2) =
      1 - 2 * ∫ θ in φ..φ + Real.pi, Complex.normSq (ringInitialWave N c (Real.pi / 2) θ)
