import Mathlib

/-!
# FFThreshold: the threshold arithmetic of fable-R3 §3

Pure real analysis: for `q > 1`, `p ≥ 2` and `q > 9^(4p/(p-1))` the error term
`h²·81^h·q^((h + h/p + 2)/2) + 4h²·q^(h/2) + 2h²` is eventually `< q^h / 2`.
(`δ ≤ h/p + 1` has already been substituted in the exponent; `p` prime is not needed.)
-/

open Filter Topology

namespace FFKomb

/-- Abstract form: three geometric ratios `< 1`, polynomial factor `h²`. -/
theorem eventually_small (q ρ σ τ : ℝ) (hρ0 : 0 ≤ ρ) (hρ : ρ < 1) (hσ0 : 0 ≤ σ) (hσ : σ < 1)
    (hτ0 : 0 ≤ τ) (hτ : τ < 1) :
    ∀ᶠ h : ℕ in atTop,
      q * ((h : ℝ) ^ 2 * ρ ^ h) + 4 * ((h : ℝ) ^ 2 * σ ^ h) + 2 * ((h : ℝ) ^ 2 * τ ^ h) < 1 / 2 := by
  have h1 := tendsto_pow_const_mul_const_pow_of_abs_lt_one 2 (r := ρ) (by rw [abs_of_nonneg hρ0]; exact hρ)
  have h2 := tendsto_pow_const_mul_const_pow_of_abs_lt_one 2 (r := σ) (by rw [abs_of_nonneg hσ0]; exact hσ)
  have h3 := tendsto_pow_const_mul_const_pow_of_abs_lt_one 2 (r := τ) (by rw [abs_of_nonneg hτ0]; exact hτ)
  have h := ((h1.const_mul q).add (h2.const_mul 4)).add (h3.const_mul 2)
  have h0 : q * 0 + 4 * 0 + 2 * (0 : ℝ) = 0 := by ring
  rw [h0] at h
  exact h.eventually (eventually_lt_nhds (by norm_num : (0 : ℝ) < 1 / 2))

/-- **R3 threshold.** For real `q > 1` and `p ≥ 2` with `q > 9^(4p/(p-1))`, for all large `h`:
`h²·81^h·q^((h + h/p + 2)/2) + 4h²·q^(h/2) + 2h² < q^h / 2`. -/
theorem threshold (q : ℝ) (p : ℕ) (hq : 1 < q) (hp : 2 ≤ p)
    (hqp : (9 : ℝ) ^ ((4 * (p : ℝ)) / ((p : ℝ) - 1)) < q) :
    ∃ h₁ : ℕ, ∀ h : ℕ, h₁ ≤ h →
      (h : ℝ) ^ 2 * (81 : ℝ) ^ h * q ^ (((h : ℝ) + (h : ℝ) / (p : ℝ) + 2) / 2)
        + 4 * (h : ℝ) ^ 2 * q ^ ((h : ℝ) / 2) + 2 * (h : ℝ) ^ 2 < q ^ h / 2 := by
  have hq0 : 0 < q := by linarith
  have hp' : (2 : ℝ) ≤ (p : ℝ) := by exact_mod_cast hp
  have hp0 : (0 : ℝ) < (p : ℝ) := by linarith
  have hp1 : (0 : ℝ) < (p : ℝ) - 1 := by linarith
  set c : ℝ := ((p : ℝ) - 1) / (2 * (p : ℝ)) with hc
  have hc0 : 0 < c := by positivity
  -- q^c > 81
  have h81 : (81 : ℝ) < q ^ c := by
    have e1 : ((9 : ℝ) ^ ((4 * (p : ℝ)) / ((p : ℝ) - 1))) ^ c = 81 := by
      rw [← Real.rpow_mul (by norm_num)]
      have : (4 * (p : ℝ)) / ((p : ℝ) - 1) * c = (2 : ℕ) := by
        rw [hc]; field_simp; norm_num
      rw [this, Real.rpow_natCast]; norm_num
    rw [← e1]
    exact Real.rpow_lt_rpow (by positivity) hqp hc0
  have hqc : 0 < q ^ c := Real.rpow_pos_of_pos hq0 c
  have hneg : q ^ (-c) = (q ^ c)⁻¹ := Real.rpow_neg hq0.le c
  set ρ : ℝ := 81 * q ^ (-c) with hρdef
  have hρ0 : 0 ≤ ρ := by positivity
  have hρ1 : ρ < 1 := by
    rw [hρdef, hneg, ← div_eq_mul_inv, div_lt_one hqc]; exact h81
  set σ : ℝ := q ^ (-(1 / 2) : ℝ) with hσdef
  have hσ0 : 0 ≤ σ := by positivity
  have hσ1 : σ < 1 := Real.rpow_lt_one_of_one_lt_of_neg hq (by norm_num)
  have hτ0 : 0 ≤ q⁻¹ := by positivity
  have hτ1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  obtain ⟨h₁, H⟩ := eventually_atTop.mp (eventually_small q ρ σ q⁻¹ hρ0 hρ1 hσ0 hσ1 hτ0 hτ1)
  refine ⟨h₁, fun h hh => ?_⟩
  have Hh := H h hh
  have hqh : 0 < q ^ h := pow_pos hq0 h
  -- exponent identities
  have E1 : q ^ (((h : ℝ) + (h : ℝ) / (p : ℝ) + 2) / 2) = q ^ h * q * (q ^ (-c)) ^ h := by
    have : ((h : ℝ) + (h : ℝ) / (p : ℝ) + 2) / 2 = (h : ℝ) + 1 + (-c) * (h : ℝ) := by
      rw [hc]; field_simp; ring
    rw [this, Real.rpow_add hq0, Real.rpow_add hq0, Real.rpow_one, Real.rpow_natCast,
      Real.rpow_mul hq0.le, Real.rpow_natCast]
  have E2 : q ^ ((h : ℝ) / 2) = q ^ h * σ ^ h := by
    have : (h : ℝ) / 2 = (h : ℝ) + (-(1 / 2) : ℝ) * (h : ℝ) := by ring
    rw [this, Real.rpow_add hq0, Real.rpow_natCast, Real.rpow_mul hq0.le, Real.rpow_natCast]
  have E3 : (1 : ℝ) = q ^ h * (q⁻¹) ^ h := by
    rw [← mul_pow, mul_inv_cancel₀ hq0.ne', one_pow]
  have key : (h : ℝ) ^ 2 * (81 : ℝ) ^ h * q ^ (((h : ℝ) + (h : ℝ) / (p : ℝ) + 2) / 2)
        + 4 * (h : ℝ) ^ 2 * q ^ ((h : ℝ) / 2) + 2 * (h : ℝ) ^ 2
      = q ^ h * (q * ((h : ℝ) ^ 2 * ρ ^ h) + 4 * ((h : ℝ) ^ 2 * σ ^ h)
          + 2 * ((h : ℝ) ^ 2 * (q⁻¹) ^ h)) := by
    rw [E1, E2, hρdef, mul_pow]
    have : 2 * (h : ℝ) ^ 2 = 2 * (h : ℝ) ^ 2 * (q ^ h * (q⁻¹) ^ h) := by rw [← E3, mul_one]
    rw [this]; ring
  rw [key]
  calc q ^ h * (q * ((h : ℝ) ^ 2 * ρ ^ h) + 4 * ((h : ℝ) ^ 2 * σ ^ h)
          + 2 * ((h : ℝ) ^ 2 * (q⁻¹) ^ h)) < q ^ h * (1 / 2) := mul_lt_mul_of_pos_left Hh hqh
    _ = q ^ h / 2 := by ring

end FFKomb

#print axioms FFKomb.eventually_small
#print axioms FFKomb.threshold
