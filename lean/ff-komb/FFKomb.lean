import Mathlib

/-!
# FFKomb: the arithmetic / combinatorial layer of fable-G1 §5–§6

Everything here is about polynomials in `ℚ[X]`, binomial coefficients and natural numbers.
Nothing about finite fields, irreducible polynomials, cohomology or `Q_F` is stated or assumed.

* §1 definitions `Φ_j`, `A_λ`, `B_μ` (G1 §5, "Algebra" and Lemma 9);
* §2 Lemma 10 as an inequality for `Φ_j(∏ A_{λ_i} · ∏ B_{μ_i})` (`lemma10`);
* §3 the arithmetic used in Theorem B (`theoremB_arith`, `theoremB_bound`, `sq_mul_pow_le`);
* sanity anchors and the exact totals 3, 108, 5489, 299216 for `h = 1..4` (`t4.py`).

No `axiom`, `sorry`, `native_decide`. `decide +kernel` (plain kernel evaluation, no extra axiom)
is used only for closed numerical identities in `ℚ`.
-/

open Polynomial Finset

namespace FFKomb

/-! ## 1. Definitions -/

/-- `Φ_j(X^s)`: `(-1)^(s-j) * C(s-1, j-1) * s!` for `s ≥ j ≥ 1`, and `0` otherwise. -/
def phiC (j s : ℕ) : ℚ :=
  if 1 ≤ j ∧ j ≤ s then (-1 : ℚ) ^ (s - j) * ((s - 1).choose (j - 1) : ℚ) * (s.factorial : ℚ)
  else 0

/-- The linear functional `Φ_j : ℚ[X] → ℚ`. -/
noncomputable def Phi (j : ℕ) : ℚ[X] →ₗ[ℚ] ℚ :=
  Polynomial.lsum fun s => phiC j s • (LinearMap.id : ℚ →ₗ[ℚ] ℚ)

/-- Coefficient of `X^s` in `A_λ`. -/
def cA (l s : ℕ) : ℚ := (l.choose s : ℚ) / (s.factorial : ℚ)

/-- Coefficient of `X^s` in `B_μ`. -/
def cB : ℕ → ℕ → ℚ
  | 0, s => if s = 0 then 1 else 0
  | 1, s => if s ≤ 1 then 1 else 0
  | (m + 2), s =>
      if 2 ≤ s ∧ s ≤ m + 2 then
        (-1 : ℚ) ^ (m + 2 - s) * (m.choose (s - 2) : ℚ) / (s.factorial : ℚ)
      else 0

/-- `A_λ = Σ_s C(λ, s) X^s / s!`. -/
noncomputable def A (l : ℕ) : ℚ[X] :=
  ∑ s ∈ range (l + 1), C ((l.choose s : ℚ) / (s.factorial : ℚ)) * X ^ s

/-- `B_0 = 1`, `B_1 = 1 + X`, `B_μ = Σ_{s=2}^{μ} (-1)^(μ-s) C(μ-2, s-2) X^s / s!` for `μ ≥ 2`. -/
noncomputable def B : ℕ → ℚ[X]
  | 0 => 1
  | 1 => 1 + X
  | (m + 2) =>
      ∑ s ∈ Icc 2 (m + 2),
        C ((-1 : ℚ) ^ (m + 2 - s) * (m.choose (s - 2) : ℚ) / (s.factorial : ℚ)) * X ^ s

/-! ## Basic lemmas -/

theorem Phi_apply (j : ℕ) (p : ℚ[X]) : Phi j p = ∑ s ∈ p.support, p.coeff s * phiC j s := by
  simp [Phi, Polynomial.lsum_apply, Polynomial.sum_def, mul_comm]

theorem Phi_monomial (j s : ℕ) (a : ℚ) : Phi j (monomial s a) = a * phiC j s := by
  simp [Phi, Polynomial.lsum_apply, Polynomial.sum_monomial_index, mul_comm]

/-- `Φ_j(X^s) = (-1)^(s-j) C(s-1, j-1) s!` for `s ≥ j ≥ 1`. -/
theorem Phi_X_pow (j s : ℕ) : Phi j (X ^ s) = phiC j s := by
  rw [X_pow_eq_monomial, Phi_monomial, one_mul]

theorem Phi_X_pow_of_le {j s : ℕ} (hj : 1 ≤ j) (hjs : j ≤ s) :
    Phi j (X ^ s) = (-1 : ℚ) ^ (s - j) * ((s - 1).choose (j - 1) : ℚ) * (s.factorial : ℚ) := by
  rw [Phi_X_pow, phiC, ite_eq_left ⟨hj, hjs⟩]

theorem Phi_X_pow_of_lt {j s : ℕ} (hjs : s < j) : Phi j (X ^ s) = 0 := by
  rw [Phi_X_pow, phiC, ite_eq_right (by omega)]

theorem Phi_eq_sum_range (j : ℕ) (p : ℚ[X]) (d : ℕ) (hd : ∀ s, d < s → p.coeff s = 0) :
    Phi j p = ∑ s ∈ range (d + 1), p.coeff s * phiC j s := by
  rw [Phi_apply]
  apply Finset.sum_subset
  · intro s hs
    rw [mem_support_iff] at hs
    rw [mem_range]
    by_contra h
    exact hs (hd s (by omega))
  · intro s _ hs
    rw [notMem_support_iff] at hs
    rw [hs, zero_mul]

theorem coeff_A (l s : ℕ) : (A l).coeff s = cA l s := by
  unfold A cA
  simp only [finsetSum_coeff, coeff_C_mul, coeff_X_pow]
  by_cases h : s < l + 1
  · rw [Finset.sum_eq_single s]
    · simp
    · intro b _ hb; simp [Ne.symm hb]
    · intro hs; exact absurd (mem_range.mpr h) hs
  · rw [Finset.sum_eq_zero]
    · rw [Nat.choose_eq_zero_of_lt (by omega)]; simp
    · intro b hb
      rw [mem_range] at hb
      have : s ≠ b := by omega
      simp [this]

theorem coeff_B (m s : ℕ) : (B m).coeff s = cB m s := by
  match m with
  | 0 => simp [B, cB, coeff_one]
  | 1 =>
    simp only [B, cB, coeff_add, coeff_one, coeff_X]
    rcases s with _ | _ | s <;> simp
  | (m + 2) =>
    simp only [B, cB, finsetSum_coeff, coeff_C_mul, coeff_X_pow]
    by_cases h : 2 ≤ s ∧ s ≤ m + 2
    · rw [ite_eq_left h, Finset.sum_eq_single s]
      · simp
      · intro b _ hb; rw [ite_eq_right (Ne.symm hb), mul_zero]
      · intro hs; exact absurd (mem_Icc.mpr h) hs
    · rw [ite_eq_right h, Finset.sum_eq_zero]
      intro b hb
      rw [mem_Icc] at hb
      have : s ≠ b := by omega
      rw [ite_eq_right this, mul_zero]

theorem A_zero : A 0 = 1 := by
  ext s
  rw [coeff_A, coeff_one, cA]
  rcases s with _ | s <;> simp

/-! ## 2. Lemma 10 -/

/-- Coefficientwise domination: `|[X^s] p| ≤ [X^s] q` for all `s`. -/
def Dom (p q : ℚ[X]) : Prop := ∀ s, |p.coeff s| ≤ q.coeff s

theorem Dom.mul {p q p' q' : ℚ[X]} (h1 : Dom p q) (h2 : Dom p' q') : Dom (p * p') (q * q') := by
  intro s
  rw [coeff_mul, coeff_mul]
  calc |∑ x ∈ antidiagonal s, p.coeff x.1 * p'.coeff x.2|
      ≤ ∑ x ∈ antidiagonal s, |p.coeff x.1 * p'.coeff x.2| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ x ∈ antidiagonal s, q.coeff x.1 * q'.coeff x.2 := by
        apply sum_le_sum
        intro x _
        rw [abs_mul]
        exact mul_le_mul (h1 _) (h2 _) (abs_nonneg _) ((abs_nonneg _).trans (h1 _))

theorem Dom.one : Dom 1 1 := by
  intro s
  rw [coeff_one]
  split_ifs <;> simp

theorem cA_nonneg (l s : ℕ) : 0 ≤ cA l s := by unfold cA; positivity

theorem Dom_A (l : ℕ) : Dom (A l) (A l) := by
  intro s
  rw [coeff_A, abs_of_nonneg (cA_nonneg l s)]

theorem choose_le_choose_add_two (m t : ℕ) : m.choose t ≤ (m + 2).choose (t + 2) := by
  have h1 : (m + 2).choose (t + 2) = (m + 1).choose (t + 1) + (m + 1).choose (t + 2) :=
    Nat.choose_succ_succ' (m + 1) (t + 1)
  have h2 : (m + 1).choose (t + 1) = m.choose t + m.choose (t + 1) := Nat.choose_succ_succ' m t
  omega

/-- `|[X^s] B_μ| ≤ [X^s] A_μ`. -/
theorem abs_cB_le_cA (m s : ℕ) : |cB m s| ≤ cA m s := by
  match m with
  | 0 =>
    rcases s with _ | s <;> simp [cB, cA]
  | 1 =>
    rcases s with _ | _ | s <;> simp [cB, cA, Nat.choose_eq_zero_of_lt]
  | (m + 2) =>
    simp only [cB]
    split_ifs with h
    · obtain ⟨t, rfl⟩ : ∃ t, s = t + 2 := ⟨s - 2, by omega⟩
      rw [abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, Nat.abs_cast, Nat.abs_cast]
      unfold cA
      apply div_le_div_of_nonneg_right _ (by positivity)
      exact_mod_cast choose_le_choose_add_two m t
    · rw [abs_zero]; exact cA_nonneg _ _

theorem Dom_B (m : ℕ) : Dom (B m) (A m) := by
  intro s
  rw [coeff_A, coeff_B]
  exact abs_cB_le_cA m s

theorem Dom_listA (l : List ℕ) : Dom (l.map A).prod (l.map A).prod := by
  induction l with
  | nil => simpa using Dom.one
  | cons v l ih => simpa using (Dom_A v).mul ih

theorem Dom_listB (l : List ℕ) : Dom (l.map B).prod (l.map A).prod := by
  induction l with
  | nil => simpa using Dom.one
  | cons v l ih => simpa using (Dom_B v).mul ih

/-- Number of nonzero parts of a list. -/
def nz (l : List ℕ) : ℕ := (l.filter (· ≠ 0)).length

theorem nz_append (l l' : List ℕ) : nz (l ++ l') = nz l + nz l' := by
  simp [nz]

theorem choose_mul_pow_le (r a b : ℕ) : (a + b).choose a * r ^ b ≤ (r + 1) ^ (a + b) := by
  rw [add_pow]
  have h := Finset.single_le_sum (f := fun m => r ^ m * 1 ^ (a + b - m) * (a + b).choose m)
    (s := range (a + b + 1)) (fun _ _ => Nat.zero_le _) (mem_range.mpr (by omega : b < a + b + 1))
  simp only [one_pow, mul_one] at h ⊢
  rw [Nat.choose_symm_of_eq_add (rfl : a + b = a + b), mul_comm]
  exact h

/-- `s! · [X^s] ∏ A_{ν_i} ≤ r^s · C(n, s)`. -/
theorem egf_bound (l : List ℕ) (s : ℕ) :
    (s.factorial : ℚ) * ((l.map A).prod).coeff s ≤ (nz l : ℚ) ^ s * (l.sum.choose s : ℚ) := by
  induction l generalizing s with
  | nil =>
    rcases s with _ | s <;> simp [nz, coeff_one]
  | cons v l ih =>
    by_cases hv : v = 0
    · subst hv
      simpa [nz, A_zero] using ih s
    · have hnz : nz (v :: l) = nz l + 1 := by simp [nz, hv]
      rw [hnz, List.map_cons, List.prod_cons, List.sum_cons, coeff_mul]
      set P := (l.map A).prod
      calc (s.factorial : ℚ) * ∑ x ∈ antidiagonal s, (A v).coeff x.1 * P.coeff x.2
          = ∑ x ∈ antidiagonal s, ((s.choose x.1 : ℚ) * (v.choose x.1 : ℚ)) *
              ((x.2.factorial : ℚ) * P.coeff x.2) := by
            rw [mul_sum]
            apply sum_congr rfl
            rintro ⟨a, b⟩ hx
            obtain rfl : a + b = s := by simpa using hx
            dsimp only
            simp only [coeff_A, cA]
            have h' : ((a + b).factorial : ℚ) = (a + b).choose a * a.factorial * b.factorial := by
              have h0 := Nat.add_choose_mul_factorial_mul_factorial a b
              rw [← Nat.choose_symm_of_eq_add (rfl : a + b = a + b)] at h0
              exact_mod_cast h0.symm
            rw [h']
            have ha : (a.factorial : ℚ) ≠ 0 := by positivity
            field_simp
        _ ≤ ∑ x ∈ antidiagonal s, ((s.choose x.1 : ℚ) * (v.choose x.1 : ℚ)) *
              ((nz l : ℚ) ^ x.2 * (l.sum.choose x.2 : ℚ)) := by
            apply sum_le_sum
            intro x _
            exact mul_le_mul_of_nonneg_left (ih x.2) (by positivity)
        _ ≤ ∑ x ∈ antidiagonal s, ((nz l : ℚ) + 1) ^ s *
              ((v.choose x.1 : ℚ) * (l.sum.choose x.2 : ℚ)) := by
            apply sum_le_sum
            rintro ⟨a, b⟩ hx
            obtain rfl : a + b = s := by simpa using hx
            dsimp only
            have h := choose_mul_pow_le (nz l) a b
            have h' : ((a + b).choose a : ℚ) * (nz l : ℚ) ^ b ≤ ((nz l : ℚ) + 1) ^ (a + b) := by
              exact_mod_cast h
            calc ((a + b).choose a : ℚ) * (v.choose a : ℚ) * ((nz l : ℚ) ^ b * (l.sum.choose b : ℚ))
                = (((a + b).choose a : ℚ) * (nz l : ℚ) ^ b) *
                    ((v.choose a : ℚ) * (l.sum.choose b : ℚ)) := by ring
              _ ≤ _ := mul_le_mul_of_nonneg_right h' (by positivity)
        _ = (((nz l + 1 : ℕ) : ℚ)) ^ s * ((v + l.sum).choose s : ℚ) := by
            rw [← mul_sum, Nat.add_choose_eq]
            push_cast
            rfl

theorem sum_Icc_one (f : ℕ → ℚ) (M : ℕ) : ∑ j ∈ Icc 1 M, f j = ∑ i ∈ range M, f (i + 1) := by
  induction M with
  | zero => simp
  | succ M ih => rw [Finset.sum_Icc_succ_top (by omega), ih, Finset.sum_range_succ]

theorem abs_phiC_succ (i s : ℕ) :
    |phiC (i + 1) s| = if i < s then ((s - 1).choose i : ℚ) * (s.factorial : ℚ) else 0 := by
  unfold phiC
  by_cases h : i < s
  · rw [ite_eq_left ⟨by omega, by omega⟩, ite_eq_left h, abs_mul, abs_mul, abs_pow, abs_neg, abs_one,
      one_pow, one_mul, Nat.abs_cast, Nat.abs_cast, Nat.add_sub_cancel]
  · rw [ite_eq_right (by omega), ite_eq_right h, abs_zero]

/-- `Σ_{j=1}^{M} |Φ_j(X^s)| ≤ 2^(s-1) s!` for `s ≥ 1` (any `M`). -/
theorem sum_abs_phiC_le (M s : ℕ) (hs : 1 ≤ s) :
    ∑ j ∈ Icc 1 M, |phiC j s| ≤ (2 : ℚ) ^ (s - 1) * (s.factorial : ℚ) := by
  rw [sum_Icc_one]
  simp only [abs_phiC_succ]
  rw [← Finset.sum_filter]
  have hsub : (range M).filter (fun i => i < s) ⊆ range s := by
    intro i hi
    rw [mem_filter] at hi
    exact mem_range.mpr hi.2
  calc ∑ i ∈ (range M).filter (fun i => i < s), ((s - 1).choose i : ℚ) * (s.factorial : ℚ)
      ≤ ∑ i ∈ range s, ((s - 1).choose i : ℚ) * (s.factorial : ℚ) :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)
    _ = (2 : ℚ) ^ (s - 1) * (s.factorial : ℚ) := by
        rw [← Finset.sum_mul]
        obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
        rw [Nat.add_sub_cancel]
        have := Nat.sum_range_choose t
        have h2 : (∑ i ∈ range (t + 1), (t.choose i : ℚ)) = 2 ^ t := by exact_mod_cast this
        rw [h2]

/-- `Σ_{j=1}^{M} |Φ_j(X^s)| = 2^(s-1) s!` for `1 ≤ s ≤ M`. -/
theorem sum_abs_Phi_X_pow (M s : ℕ) (hs : 1 ≤ s) (hsM : s ≤ M) :
    ∑ j ∈ Icc 1 M, |Phi j (X ^ s)| = (2 : ℚ) ^ (s - 1) * (s.factorial : ℚ) := by
  simp only [Phi_X_pow]
  rw [sum_Icc_one]
  simp only [abs_phiC_succ]
  rw [← Finset.sum_filter]
  have hfil : (range M).filter (fun i => i < s) = range s := by
    ext i
    simp only [mem_filter, mem_range]
    omega
  rw [hfil, ← Finset.sum_mul]
  obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
  rw [Nat.add_sub_cancel]
  have := Nat.sum_range_choose t
  have h2 : (∑ i ∈ range (t + 1), (t.choose i : ℚ)) = 2 ^ t := by exact_mod_cast this
  rw [h2]

theorem phiC_zero_right (j : ℕ) (hj : 1 ≤ j) : phiC j 0 = 0 := by
  unfold phiC
  rw [ite_eq_right (by omega)]

/-- `Σ_{s=1}^{n} 2^(s-1) r^s C(n,s) = ((2r+1)^n - 1)/2`. -/
theorem sum_closed_form (r : ℚ) (n : ℕ) :
    ∑ s ∈ Icc 1 n, (2 : ℚ) ^ (s - 1) * r ^ s * (n.choose s : ℚ) = ((2 * r + 1) ^ n - 1) / 2 := by
  rw [sum_Icc_one, add_pow, Finset.sum_range_succ']
  simp only [Nat.add_sub_cancel, one_pow, mul_one, pow_zero, Nat.choose_zero_right, Nat.cast_one]
  rw [add_sub_cancel_right, Finset.sum_div]
  apply sum_congr rfl
  intro i _
  rw [mul_pow, pow_succ 2 i]
  ring

/-- General domination bound: if `|[X^s] P| ≤ r^s C(n,s)/s!` for all `s`, then
`Σ_{j=1}^{M} |Φ_j(P)| ≤ Σ_{s=1}^{n} 2^(s-1) r^s C(n,s)`. -/
theorem sum_abs_Phi_le_of_coeff_bound (P : ℚ[X]) (r : ℚ) (n M : ℕ)
    (hP : ∀ s, (s.factorial : ℚ) * |P.coeff s| ≤ r ^ s * (n.choose s : ℚ)) :
    ∑ j ∈ Icc 1 M, |Phi j P| ≤ ∑ s ∈ Icc 1 n, (2 : ℚ) ^ (s - 1) * r ^ s * (n.choose s : ℚ) := by
  have hvanish : ∀ s, n < s → P.coeff s = 0 := by
    intro s hs
    have h := hP s
    rw [Nat.choose_eq_zero_of_lt hs, Nat.cast_zero, mul_zero] at h
    have hf : (0 : ℚ) < s.factorial := by positivity
    have : |P.coeff s| ≤ 0 := by
      by_contra hc
      rw [not_le] at hc
      nlinarith [mul_pos hf hc]
    exact abs_nonpos_iff.mp this
  calc ∑ j ∈ Icc 1 M, |Phi j P|
      ≤ ∑ j ∈ Icc 1 M, ∑ s ∈ range (n + 1), |P.coeff s| * |phiC j s| := by
        apply sum_le_sum
        intro j _
        rw [Phi_eq_sum_range j P n hvanish]
        refine (abs_sum_le_sum_abs _ _).trans (le_of_eq ?_)
        apply sum_congr rfl
        intro s _
        rw [abs_mul]
    _ = ∑ s ∈ range (n + 1), |P.coeff s| * ∑ j ∈ Icc 1 M, |phiC j s| := by
        rw [Finset.sum_comm]
        apply sum_congr rfl
        intro s _
        rw [Finset.mul_sum]
    _ = ∑ i ∈ range n, |P.coeff (i + 1)| * ∑ j ∈ Icc 1 M, |phiC j (i + 1)| := by
        rw [Finset.sum_range_succ']
        have : ∑ j ∈ Icc 1 M, |phiC j 0| = 0 := by
          apply Finset.sum_eq_zero
          intro j hj
          rw [mem_Icc] at hj
          rw [phiC_zero_right j hj.1, abs_zero]
        rw [this, mul_zero, add_zero]
    _ ≤ ∑ i ∈ range n, (2 : ℚ) ^ (i + 1 - 1) * r ^ (i + 1) * (n.choose (i + 1) : ℚ) := by
        apply sum_le_sum
        intro i _
        have h1 := sum_abs_phiC_le M (i + 1) (by omega)
        have h2 := hP (i + 1)
        calc |P.coeff (i + 1)| * ∑ j ∈ Icc 1 M, |phiC j (i + 1)|
            ≤ |P.coeff (i + 1)| * ((2 : ℚ) ^ (i + 1 - 1) * ((i + 1).factorial : ℚ)) :=
              mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
          _ = (2 : ℚ) ^ (i + 1 - 1) * (((i + 1).factorial : ℚ) * |P.coeff (i + 1)|) := by ring
          _ ≤ (2 : ℚ) ^ (i + 1 - 1) * (r ^ (i + 1) * (n.choose (i + 1) : ℚ)) :=
              mul_le_mul_of_nonneg_left h2 (by positivity)
          _ = _ := by ring
    _ = ∑ s ∈ Icc 1 n, (2 : ℚ) ^ (s - 1) * r ^ s * (n.choose s : ℚ) := by
        rw [sum_Icc_one]

/-- **Lemma 10 (intermediate form).** -/
theorem lemma10_sum (lam mu : List ℕ) (n r M : ℕ) (hn : lam.sum + mu.sum = n)
    (hr : nz lam + nz mu ≤ r) :
    ∑ j ∈ Icc 1 M, |Phi j ((lam.map A).prod * (mu.map B).prod)| ≤
      ∑ s ∈ Icc 1 n, (2 : ℚ) ^ (s - 1) * (r : ℚ) ^ s * (n.choose s : ℚ) := by
  apply sum_abs_Phi_le_of_coeff_bound
  intro s
  have hdom : Dom ((lam.map A).prod * (mu.map B).prod) (((lam ++ mu).map A).prod) := by
    rw [List.map_append, List.prod_append]
    exact (Dom_listA lam).mul (Dom_listB mu)
  have h1 := egf_bound (lam ++ mu) s
  rw [nz_append, List.sum_append, hn] at h1
  have hr' : ((nz lam + nz mu : ℕ) : ℚ) ≤ (r : ℚ) := by exact_mod_cast hr
  calc (s.factorial : ℚ) * |((lam.map A).prod * (mu.map B).prod).coeff s|
      ≤ (s.factorial : ℚ) * (((lam ++ mu).map A).prod).coeff s :=
        mul_le_mul_of_nonneg_left (hdom s) (by positivity)
    _ ≤ ((nz lam + nz mu : ℕ) : ℚ) ^ s * (n.choose s : ℚ) := h1
    _ ≤ (r : ℚ) ^ s * (n.choose s : ℚ) :=
        mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) hr' s) (by positivity)

/-- **Lemma 10.** For lists `λ, μ` with at most `r` nonzero parts in total and `Σλ + Σμ = n`:
`Σ_{j=1}^{n} |Φ_j(∏ A_{λ_i} · ∏ B_{μ_i})| ≤ ((2r+1)^n - 1)/2`. -/
theorem lemma10 (lam mu : List ℕ) (n r : ℕ) (hn : lam.sum + mu.sum = n)
    (hr : nz lam + nz mu ≤ r) :
    ∑ j ∈ Icc 1 n, |Phi j ((lam.map A).prod * (mu.map B).prod)| ≤
      ((2 * (r : ℚ) + 1) ^ n - 1) / 2 := by
  rw [← sum_closed_form]
  exact lemma10_sum lam mu n r n hn hr

/-! ## 3. Theorem B arithmetic -/

theorem two_mul_add_three_le (h : ℕ) (hh : 1 ≤ h) : 2 * h + 3 ≤ 9 ^ (2 * h) := by
  induction h, hh using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have : 9 ^ (2 * (n + 1)) = 81 * 9 ^ (2 * n) := by ring
    omega

/-- For `N = 2h`, `h ≥ 1`: `1 + (9^N - 1)/2 + h + 1 ≤ 9^N` (in `ℕ`; `9^N - 1` is even). -/
theorem theoremB_arith_nat (h : ℕ) (hh : 1 ≤ h) :
    1 + (9 ^ (2 * h) - 1) / 2 + h + 1 ≤ 9 ^ (2 * h) := by
  have := two_mul_add_three_le h hh
  omega

/-- The same over `ℚ` (exact division). -/
theorem theoremB_arith (h : ℕ) (hh : 1 ≤ h) :
    1 + ((9 : ℚ) ^ (2 * h) - 1) / 2 + h + 1 ≤ (9 : ℚ) ^ (2 * h) := by
  have h1 : ((2 * h + 3 : ℕ) : ℚ) ≤ ((9 ^ (2 * h) : ℕ) : ℚ) := by
    exact_mod_cast two_mul_add_three_le h hh
  push_cast at h1
  linarith

theorem nz_le_length (l : List ℕ) : nz l ≤ l.length := List.length_filter_le _ _

/-- **Theorem B, combinatorial part.** For `h ≥ 1` and `a, b ≤ h`:
`1 + Σ_{j=h}^{2h} (|Φ_j(A_{h-a} B_a A_{h-b} B_b)| + 1) ≤ 9^(2h)`. -/
theorem theoremB_bound (h a b : ℕ) (hh : 1 ≤ h) (ha : a ≤ h) (hb : b ≤ h) :
    1 + ∑ j ∈ Icc h (2 * h), (|Phi j (A (h - a) * B a * (A (h - b) * B b))| + 1) ≤
      (9 : ℚ) ^ (2 * h) := by
  have key := lemma10 [h - a, h - b] [a, b] (2 * h) 4 (by simp; omega)
    (by have := nz_le_length [h - a, h - b]; have := nz_le_length [a, b]; simp at *; omega)
  have hpoly : ([h - a, h - b].map A).prod * ([a, b].map B).prod
      = A (h - a) * B a * (A (h - b) * B b) := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil]; ring
  rw [hpoly] at key
  have hsub : Icc h (2 * h) ⊆ Icc 1 (2 * h) := Finset.Icc_subset_Icc_left hh
  have h1 : ∑ j ∈ Icc h (2 * h), |Phi j (A (h - a) * B a * (A (h - b) * B b))| ≤
      ∑ j ∈ Icc 1 (2 * h), |Phi j (A (h - a) * B a * (A (h - b) * B b))| :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => abs_nonneg _)
  have hcard : ((Icc h (2 * h)).card : ℚ) = h + 1 := by
    rw [Nat.card_Icc]
    have : 2 * h + 1 - h = h + 1 := by omega
    rw [this]; push_cast; ring
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, mul_one, hcard]
  have h2 := theoremB_arith h hh
  have h3 : (2 * ((4 : ℕ) : ℚ) + 1) = 9 := by norm_num
  rw [h3] at key
  linarith

/-- `h²·81^h ≤ 100^h` for `h ≥ 34` (slightly more than G1 needs). -/
theorem sq_mul_pow_le_of_34 (h : ℕ) (hh : 34 ≤ h) : h ^ 2 * 81 ^ h ≤ 100 ^ h := by
  induction h, hh using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have h1 : 81 * (n + 1) ^ 2 ≤ 100 * n ^ 2 := by nlinarith
    calc (n + 1) ^ 2 * 81 ^ (n + 1) = (81 * (n + 1) ^ 2) * 81 ^ n := by ring
      _ ≤ (100 * n ^ 2) * 81 ^ n := Nat.mul_le_mul_right _ h1
      _ = 100 * (n ^ 2 * 81 ^ n) := by ring
      _ ≤ 100 * 100 ^ n := Nat.mul_le_mul_left _ ih
      _ = 100 ^ (n + 1) := by ring

/-- `h²·81^h ≤ 100^h` for `h ≥ 35` (G1, Theorem B). -/
theorem sq_mul_pow_le (h : ℕ) (hh : 35 ≤ h) : h ^ 2 * 81 ^ h ≤ 100 ^ h :=
  sq_mul_pow_le_of_34 h (by omega)

/-- The inequality fails at `h = 33`. -/
theorem sq_mul_pow_not_le_33 : ¬ (33 ^ 2 * 81 ^ 33 ≤ 100 ^ 33) := by norm_num

/-! ## Evaluation of `Φ_j` on explicit polynomials; sanity anchors from G1 -/

theorem cA_eq_zero {l s : ℕ} (h : l < s) : cA l s = 0 := by
  simp [cA, Nat.choose_eq_zero_of_lt h]

theorem cB_eq_zero {m s : ℕ} (h : m < s) : cB m s = 0 := by
  match m with
  | 0 => simp only [cB]; rw [ite_eq_right (by omega)]
  | 1 => simp only [cB]; rw [ite_eq_right (by omega)]
  | (m + 2) => simp only [cB]; rw [ite_eq_right (by omega)]

theorem natDegree_A_le (l : ℕ) : (A l).natDegree ≤ l :=
  natDegree_le_iff_coeff_eq_zero.mpr fun s hs => by rw [coeff_A, cA_eq_zero hs]

theorem natDegree_B_le (m : ℕ) : (B m).natDegree ≤ m :=
  natDegree_le_iff_coeff_eq_zero.mpr fun s hs => by rw [coeff_B, cB_eq_zero hs]

theorem Phi_eq_of_natDegree_le (j : ℕ) (p : ℚ[X]) (d : ℕ) (hp : p.natDegree ≤ d) :
    Phi j p = ∑ s ∈ range (d + 1), p.coeff s * phiC j s :=
  Phi_eq_sum_range j p d (natDegree_le_iff_coeff_eq_zero.mp hp)

theorem Phi_mul_eq (j : ℕ) (p q : ℚ[X]) (dp dq : ℕ) (hp : p.natDegree ≤ dp)
    (hq : q.natDegree ≤ dq) :
    Phi j (p * q) = ∑ s ∈ range (dp + dq + 1),
      (∑ x ∈ antidiagonal s, p.coeff x.1 * q.coeff x.2) * phiC j s := by
  rw [Phi_eq_of_natDegree_le j (p * q) (dp + dq) (natDegree_mul_le_of_le hp hq)]
  simp only [coeff_mul]

/-- `⟨θ_j, 1⟩ = Φ_j(A_n) = 1` (G1 §5, Examples), checked for `n = 4`. -/
example : ∀ j ∈ Icc 1 4, Phi j (A 4) = 1 := by
  intro j hj
  rw [Phi_eq_of_natDegree_le j _ 4 (natDegree_A_le 4)]
  simp only [coeff_A]
  revert j
  decide +kernel

/-- G1 §7 item 8: `|Φ_2(A_1 B_2)| = 5`. -/
theorem anchor_A1B2 : Phi 2 (A 1 * B 2) = -5 := by
  rw [Phi_mul_eq 2 _ _ 1 2 (natDegree_A_le 1) (natDegree_B_le 2)]
  simp only [coeff_A, coeff_B]
  decide +kernel

/-- G1 §7 item 7: `|Φ_j(B_2²)| = 18, 18, 6` for `j = 2, 3, 4`. -/
theorem anchor_B2B2 :
    Phi 2 (B 2 * B 2) = 18 ∧ Phi 3 (B 2 * B 2) = -18 ∧ Phi 4 (B 2 * B 2) = 6 := by
  simp only [Phi_mul_eq _ _ _ 2 2 (natDegree_B_le 2) (natDegree_B_le 2), coeff_B]
  decide +kernel

/-! ## Exact totals of the Theorem A bound for `h = 1, 2, 3` (G1 §6, `t4.py`) -/

/-- Hook combination `Hk_a = Σ_{i ≤ a} (-1)^(a-i) A_{h-i} B_i`. -/
noncomputable def Hk (h a : ℕ) : ℚ[X] :=
  ∑ i ∈ range (a + 1), C ((-1 : ℚ) ^ (a - i)) * (A (h - i) * B i)

/-- `Γ_j(π_ab) = (-1)^(2h-j) (Φ_j(Hk_a Hk_b) - δ_{a0} δ_{b0})`. -/
noncomputable def Gam (h a b j : ℕ) : ℚ :=
  (-1 : ℚ) ^ (2 * h - j) * (Phi j (Hk h a * Hk h b) - (if a = 0 ∧ b = 0 then 1 else 0))

/-- `Σ_{a,b<h} (δ_{a0}δ_{b0} + Σ_{j=h}^{2h} Γ_j(π_ab))`. -/
noncomputable def total (h : ℕ) : ℚ :=
  ∑ a ∈ range h, ∑ b ∈ range h,
    ((if a = 0 ∧ b = 0 then 1 else 0) + ∑ j ∈ Icc h (2 * h), Gam h a b j)

/-- Coefficients of `Hk_a` (computable). -/
def cHk (h a s : ℕ) : ℚ :=
  ∑ i ∈ range (a + 1), (-1 : ℚ) ^ (a - i) * ∑ x ∈ antidiagonal s, cA (h - i) x.1 * cB i x.2

/-- Computable mirror of `total`. -/
def totalC (h : ℕ) : ℚ :=
  ∑ a ∈ range h, ∑ b ∈ range h,
    ((if a = 0 ∧ b = 0 then 1 else 0) + ∑ j ∈ Icc h (2 * h),
      (-1 : ℚ) ^ (2 * h - j) *
        ((∑ s ∈ range (h + h + 1), (∑ x ∈ antidiagonal s, cHk h a x.1 * cHk h b x.2) * phiC j s)
          - (if a = 0 ∧ b = 0 then 1 else 0)))

theorem coeff_Hk (h a s : ℕ) : (Hk h a).coeff s = cHk h a s := by
  unfold Hk cHk
  rw [finsetSum_coeff]
  apply sum_congr rfl
  intro i _
  rw [coeff_C_mul, coeff_mul]
  simp only [coeff_A, coeff_B]

theorem natDegree_Hk_le (h a : ℕ) (ha : a ≤ h) : (Hk h a).natDegree ≤ h := by
  apply natDegree_sum_le_of_forall_le
  intro i hi
  rw [mem_range] at hi
  refine (natDegree_C_mul_le _ _).trans ?_
  exact (natDegree_mul_le_of_le (natDegree_A_le (h - i)) (natDegree_B_le i)).trans (by omega)

/-- The polynomial definition agrees with the computable mirror, for every `h`. -/
theorem total_eq_totalC (h : ℕ) : total h = totalC h := by
  unfold total totalC
  apply sum_congr rfl
  intro a ha
  apply sum_congr rfl
  intro b hb
  rw [mem_range] at ha hb
  congr 1
  apply sum_congr rfl
  intro j _
  rw [Gam, Phi_mul_eq j _ _ h h (natDegree_Hk_le h a ha.le) (natDegree_Hk_le h b hb.le)]
  simp only [coeff_Hk]

theorem total_one : total 1 = 3 := by
  rw [total_eq_totalC]; decide +kernel

theorem total_two : total 2 = 108 := by
  rw [total_eq_totalC]; decide +kernel

theorem total_three : total 3 = 5489 := by
  rw [total_eq_totalC]; decide +kernel

theorem total_four : total 4 = 299216 := by
  rw [total_eq_totalC]; decide +kernel

end FFKomb

#print axioms FFKomb.total_four
#print axioms FFKomb.Phi_X_pow
#print axioms FFKomb.sum_abs_Phi_X_pow
#print axioms FFKomb.abs_cB_le_cA
#print axioms FFKomb.egf_bound
#print axioms FFKomb.sum_closed_form
#print axioms FFKomb.lemma10_sum
#print axioms FFKomb.lemma10
#print axioms FFKomb.theoremB_arith_nat
#print axioms FFKomb.theoremB_arith
#print axioms FFKomb.theoremB_bound
#print axioms FFKomb.sq_mul_pow_le
#print axioms FFKomb.anchor_A1B2
#print axioms FFKomb.anchor_B2B2
#print axioms FFKomb.total_eq_totalC
#print axioms FFKomb.total_one
#print axioms FFKomb.total_two
#print axioms FFKomb.total_three
