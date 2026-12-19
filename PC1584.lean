import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Connected.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QuadraticDynamics

def henon (c b : ℂ) (z : ℂ × ℂ) : ℂ × ℂ :=
  (z.1 ^ 2 + c - b * z.2, z.1)

noncomputable def reverse (b : ℂ) (z : ℂ × ℂ) : ℂ × ℂ := (z.2 / b, z.1 / b)

theorem reverse_identity (c b : ℂ) (hb : b ≠ 0) (z : ℂ × ℂ) :
    henon (c / b ^ 2) (1 / b) (reverse b (henon c b z)) = reverse b z := by
  apply Prod.ext
  · simp only [henon, reverse]
    field_simp
    ring
  · rfl

theorem trace_two (x y c b : ℂ)
    (hx : x ^ 2 + c = (1 + b) * y)
    (hy : y ^ 2 + c = (1 + b) * x) (hne : x ≠ y) :
    4*x*y - 2*b = 2*(2*(c + (1+b)^2) - b) := by
  have he : (x-y)*(x+y+(1+b)) = 0 := by
    linear_combination hx - hy
  have h := (mul_eq_zero.mp he).resolve_left (sub_ne_zero.mpr hne)
  linear_combination -4 * hx + 4*(x-(1+b)) * h

/-- Rays are indexed outwards from the central point.
    Entry zero of a slope or position ray is at distance one. -/
def ray (a : ℂ) (h : ℕ → ℂ) : ℕ → ℂ
  | 0 => 1
  | n+1 => a * h n * ray a h n

theorem ray_bound (a : ℂ) (ha : ‖a‖ = 1) (h : ℕ → ℂ)
    (N : ℕ) (r : ℝ) (small : ∀ i ≥ N, ‖h i‖ ≤ r) (k : ℕ) :
    ‖ray a h (N+k)‖ ≤ r^k * ‖ray a h N‖ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← Nat.add_assoc, ray, norm_mul, norm_mul, ha, one_mul, pow_succ', mul_assoc r]
    exact mul_le_mul (small _ (Nat.le_add_right N k)) ih
      (norm_nonneg _) ((norm_nonneg _).trans (small N le_rfl))

theorem tangent_from_slopes (b z : ℂ) (x y h g : ℕ → ℂ)
    (left : ∀ i, h i * (2 * x i - b * h (i+1)) = 1)
    (right : ∀ i, g i * (2 * y i - b * g (i+1)) = 1)
    (join : 2*z = b * (h 0 + g 0)) :
    ∃ u v : ℕ → ℂ, u 0 = 1 ∧ v 0 = 1 ∧
      v 1 = 2*z - b*u 1 ∧
      (∀ i, u i = 2*x i*u (i+1) - b*u (i+2)) ∧
      (∀ i, v (i+2) = 2*y i*v (i+1) - b*v i) ∧
      u = ray 1 h ∧ v = ray b g := by
  refine ⟨ray 1 h, ray b g, rfl, rfl, ?_, ?_, ?_, rfl, rfl⟩
  · simp only [ray]
    linear_combination -join
  · intro i
    simp only [ray]
    linear_combination -ray 1 h i * left i
  · intro i
    simp only [ray]
    linear_combination -b * ray b g i * right i

theorem exclude_multiplier (t a d x y : ℝ) (q : ℕ)
    (hx : x ≤ |q*t-d|) (hy : y ≤ |a|)
    (x0 : 0 ≤ x) (y0 : 0 ≤ y) (outside : d^2 < x^2+y^2) :
    ¬ ((q:ℝ)^2 * t^2 + a^2 ≤ 2 * d * q * t) := by
  intro bad
  have ex := pow_le_pow_left₀ x0 hx 2
  have ey := pow_le_pow_left₀ y0 hy 2
  rw [sq_abs] at ex ey
  nlinarith

theorem separate (M : Set (ℂ × ℂ))
    (inside : ∃ z ∈ M, ‖z.2‖ < 1)
    (outside : ∃ z ∈ M, 1 < ‖z.2‖)
    (missing : ∀ z ∈ M, ‖z.2‖ ≠ 1) : ¬ IsPreconnected M := by
  intro h
  obtain ⟨a, ha, ha'⟩ := inside
  obtain ⟨b, hb, hb'⟩ := outside
  have cont : Continuous (fun z : ℂ × ℂ => ‖z.2‖) := continuous_snd.norm
  obtain ⟨z, _, hl, hr⟩ := h {z | ‖z.2‖ < 1} {z | 1 < ‖z.2‖}
    (isOpen_lt cont continuous_const) (isOpen_lt continuous_const cont)
    (fun z hz => lt_or_gt_of_ne (missing z hz)) ⟨a,ha,ha'⟩ ⟨b,hb,hb'⟩
  exact (lt_asymm (show ‖z.2‖ < 1 from hl)) hr

#print axioms reverse_identity
#print axioms trace_two
#print axioms ray_bound
#print axioms tangent_from_slopes
#print axioms exclude_multiplier
#print axioms separate

end QuadraticDynamics
