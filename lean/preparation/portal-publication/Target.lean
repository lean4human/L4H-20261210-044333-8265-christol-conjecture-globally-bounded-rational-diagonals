import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.PowerSeries.Derivative

/-- A nonzero polynomial-coefficient homogeneous differential operator annihilates `f`. -/
def christolDFinite (f : PowerSeries ℚ) : Prop :=
  ∃ order : ℕ, ∃ p : Fin (order + 1) → Polynomial ℚ,
    p (Fin.last order) ≠ 0 ∧
      (Finset.univ.sum fun i : Fin (order + 1) =>
        (p i).toPowerSeries *
          Nat.iterate (fun g : PowerSeries ℚ => PowerSeries.derivative g) (i : ℕ) f) = 0

/-- Integral scaling of the positive-index coefficients and a positive complex radius. -/
def christolGloballyBounded (f : PowerSeries ℚ) : Prop :=
  (∃ C : ℤ, C ≠ 0 ∧ ∀ n : ℕ, 1 ≤ n →
    ∃ a : ℤ, (C : ℚ) ^ n * PowerSeries.coeff n f = (a : ℚ)) ∧
  (∃ radius : ℝ, 0 < radius ∧ ∀ z : ℂ, ‖z‖ < radius →
    Summable (fun n : ℕ => ((PowerSeries.coeff n f : ℚ) : ℂ) * z ^ n))

/-- The full diagonal of the expansion at the origin of a rational function over ℚ. -/
def christolIsRationalDiagonal (f : PowerSeries ℚ) : Prop :=
  ∃ d : ℕ, ∃ P Q : MvPolynomial (Fin (d + 1)) ℚ,
    MvPowerSeries.constantCoeff Q.toMvPowerSeries ≠ 0 ∧
      ∃ A : MvPowerSeries (Fin (d + 1)) ℚ,
        Q.toMvPowerSeries * A = P.toMvPowerSeries ∧
          ∀ n : ℕ, PowerSeries.coeff n f =
            MvPowerSeries.coeff
              (Finsupp.equivFunOnFinite.symm (fun _ : Fin (d + 1) => n)) A

def wishpool_target_prop : Prop :=
  ∀ f : PowerSeries ℚ, christolDFinite f → christolGloballyBounded f →
    christolIsRationalDiagonal f
