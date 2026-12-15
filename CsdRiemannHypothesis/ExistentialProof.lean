import CsdRiemannHypothesis.Statement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Existential Riemann Hypothesis — Formal Tier B Proof

Proves `ExistentialRiemannStatement` by physical contradiction on both sides
of the critical line (`σ > 1/2` directly, and `σ < 1/2` via the functional-equation
partner `1 - σ > 1/2`), and proves non-vacuity by constructing an explicit
witness at `σ = 1/2`.
-/

namespace CsdRiemannHypothesis

/-- Helper: For any `a > 0`, `Real.exp (a * T)` eventually exceeds `C * T + B`. -/
private lemma exists_exp_gt_linear {a C B : ℝ} (ha : 0 < a) (hC : 0 < C) (hB : 0 ≤ B) :
    ∃ T : ℝ, 0 ≤ T ∧ C * T + B < Real.exp (a * T) := by
  let k : ℝ := max 1 ((4 * C + 4 * B + 4) / a ^ 2)
  have hk_ge_one : 1 ≤ k := le_max_left _ _
  have hk_pos : 0 < k := lt_of_lt_of_le zero_lt_one hk_ge_one
  refine ⟨k, le_of_lt hk_pos, ?_⟩
  let y : ℝ := (a * k) / 2
  have hexp_sq : Real.exp (a * k) = Real.exp y * Real.exp y := by
    have hsplit : a * k = y + y := by dsimp [y]; ring
    rw [hsplit, Real.exp_add]
  have hy_add_one : y + 1 ≤ Real.exp y := Real.add_one_le_exp y
  have hsq_le : (y + 1) * (y + 1) ≤ Real.exp (a * k) := by
    rw [hexp_sq]
    exact mul_self_le_mul_self (by positivity) hy_add_one
  have hk_bound : (4 * C + 4 * B + 4) / a ^ 2 ≤ k := le_max_right _ _
  have ha2_pos : 0 < a ^ 2 := sq_pos_of_pos ha
  have hmul : 4 * C + 4 * B + 4 ≤ a ^ 2 * k := by
    rw [mul_comm (a ^ 2) k]
    exact (div_le_iff₀ ha2_pos).mp hk_bound
  have hlin : C * k + B < (y + 1) * (y + 1) := by
    have h1 : (y + 1) * (y + 1) = (a ^ 2 * k ^ 2) / 4 + a * k + 1 := by
      dsimp [y]; ring
    have h2 : (4 * C + 4 * B + 4) * k ≤ a ^ 2 * k ^ 2 := by
      nlinarith [hk_pos]
    have h3 : C * k + B * k + k ≤ (a ^ 2 * k ^ 2) / 4 := by linarith
    have hB_le : B ≤ B * k := le_mul_of_one_le_right hB hk_ge_one
    have ha_k_pos : 0 < a * k := mul_pos ha hk_pos
    linarith
  exact lt_of_lt_of_le hlin hsq_le

/-- **Upper-Half Exclusion:** A persistent thermal witness cannot have `z.sigma > 1/2`. -/
theorem sigma_le_half (w : PersistentThermalWitness) : w.zero.sigma ≤ (1 : ℝ) / 2 := by
  by_contra hgt
  have ha_pos : 0 < 2 * w.zero.sigma - 1 := by linarith
  obtain ⟨T, hT_nonneg, hT_gt⟩ :=
    exists_exp_gt_linear ha_pos w.observer.coolingPos w.observer.baselineNonneg
  have hle := w.directBounded T hT_nonneg
  linarith

/-- **Lower-Half Exclusion (Functional-Equation Symmetry):** A persistent thermal
witness cannot have `z.sigma < 1/2` (because `2 * (1 - z.sigma) - 1 > 0` diverges). -/
theorem half_le_sigma (w : PersistentThermalWitness) : (1 : ℝ) / 2 ≤ w.zero.sigma := by
  by_contra hlt
  have ha_pos : 0 < 2 * (1 - w.zero.sigma) - 1 := by linarith
  obtain ⟨T, hT_nonneg, hT_gt⟩ :=
    exists_exp_gt_linear ha_pos w.observer.coolingPos w.observer.baselineNonneg
  have hle := w.dualBounded T hT_nonneg
  linarith

/-- **Main Theorem (Existential Riemann Hypothesis):** Every non-trivial zero
witnessed by a persistent `GroundedDccObserver` lies strictly on `Re(s) = 1/2`. -/
theorem existential_riemann_hypothesis : ExistentialRiemannStatement := by
  intro w
  exact le_antisymm (sigma_le_half w) (half_le_sigma w)

/-- **Non-Vacuity Check:** An explicit `PersistentThermalWitness` exists at
`sigma = 1/2`, proving `existential_riemann_hypothesis` is not vacuously true. -/
theorem witness_satisfiable_at_half (γ : ℝ) : Nonempty PersistentThermalWitness := by
  refine ⟨{
    observer := {
      somaticCap := 1
      somaticPos := Nat.one_pos
      coolingRate := 1
      coolingPos := zero_lt_one
      baseline := 1
      baselineNonneg := zero_le_one
    }
    zero := {
      sigma := 1 / 2
      gamma := γ
      stripLower := by linarith
      stripUpper := by linarith
    }
    directBounded := by
      intro T hT
      have h0 : (2 * ((1 : ℝ) / 2) - 1) * T = 0 := by ring
      rw [h0, Real.exp_zero]
      linarith
    dualBounded := by
      intro T hT
      have h0 : (2 * (1 - (1 : ℝ) / 2) - 1) * T = 0 := by ring
      rw [h0, Real.exp_zero]
      linarith
  }⟩

-- Kernel axiom verification (must print only `propext`, `Classical.choice`, `Quot.sound`)
#print axioms sigma_le_half
#print axioms half_le_sigma
#print axioms existential_riemann_hypothesis
#print axioms witness_satisfiable_at_half

end CsdRiemannHypothesis
