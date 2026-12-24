# ff-komb — fable-G1 §5–§6 ve fable-R3 §3'ün aritmetik/kombinatorik katmanı (Lean 4 + Mathlib)

> **English summary.** This folder formalizes in Lean 4 + Mathlib only the arithmetic /
> combinatorial layer of the proof in `../../main.tex`: Lemma 10 (the `((2r+1)^n − 1)/2`
> inequality), the arithmetic in the proof of Theorem B, the totals 3, 108, 5489, 299216
> for h ≤ 4, and the threshold `q > 9^{4p/(p−1)}`. It states **nothing** about finite-field
> polynomials, irreducibility, cohomology or Theorem C, and assumes no such statement as a
> hypothesis. The numbers "G1 Lemma k" and "G1 Proposition 4" below agree with `main.tex` ("G1 Corollary 2.1" is Corollary 1 there); "R3 §3" is the
> threshold argument at the end of the proof of Theorem C. The files were written by an AI
> model; the comparison of the formal statements with the paper was done by an AI model.


Bu klasör kanıtın **yalnızca** `ℚ[X]` polinomları, binom katsayıları ve gerçel sayı eşitsizlikleriyle
ilgili kısmını biçimsel olarak doğrular. Sonlu cisimler üzerindeki polinomlar, indirgenemezlik,
kohomoloji veya `Q_F` hakkında **hiçbir** teorem ifade edilmez; bunların yerine geçen bir hipotez de
kullanılmaz. Dolayısıyla bu dosyalar G1 Teorem A/B'yi ya da `Q_F(n;h)`'yi **kanıtlamaz**; yalnızca
o kanıtın içindeki sayısal/kombinatorik adımları kanıtlar.

Dosyalar: `FFKomb.lean` (611 satır), `FFThreshold.lean` (91 satır). `axiom`, `sorry`, `admit`,
`native_decide`, `implemented_by` yok. Kapalı sayısal eşitlikler (çapalar ve `h = 1..4` toplamları)
için `decide +kernel` kullanıldı: bu yalnızca çekirdek hesaplamasıdır, ek aksiyom getirmez
(aşağıdaki `#print axioms` çıktısında `Lean.ofReduceBool` yoktur).

## Lean'de kanıtlananlar

| Kaynak | Lean adı | İfade |
|---|---|---|
| G1 §5 "Algebra": `Φ_j` tanımı | `Phi`, `phiC`, `Phi_X_pow`, `Phi_X_pow_of_le`, `Phi_X_pow_of_lt` | `Φ_j : ℚ[X] →ₗ[ℚ] ℚ`, `Φ_j(X^s) = (−1)^{s−j}C(s−1,j−1)s!` (`s ≥ j ≥ 1`), aksi halde 0 |
| G1 Lemma 9: `A_λ`, `B_μ` tanımı | `A`, `B`, `coeff_A`, `coeff_B` | `A_λ = Σ C(λ,s)X^s/s!`; `B_0 = 1`, `B_1 = 1+X`, `B_μ = Σ_{s=2}^{μ}(−1)^{μ−s}C(μ−2,s−2)X^s/s!` |
| G1 Lemma 10, adım 1 | `sum_abs_Phi_X_pow`, `sum_abs_phiC_le` | `Σ_{j=1}^{M}|Φ_j(X^s)| = 2^{s−1}s!` (`1 ≤ s ≤ M`); her `M` için `≤` |
| G1 Lemma 10, adım 2 | `abs_cB_le_cA`, `Dom_B`, `Dom.mul` | `|[X^s]B_μ| ≤ [X^s]A_μ`; katsayı baskınlığı çarpımda korunur |
| G1 Lemma 10, adım 3 | `egf_bound` | `s!·[X^s]∏A_{ν_i} ≤ r^s·C(n,s)` (`r` = sıfırdan farklı parça sayısı, `n = Σν_i`) |
| G1 Lemma 10, adım 4 | `sum_closed_form` | `Σ_{s=1}^{n}2^{s−1}r^sC(n,s) = ((2r+1)^n − 1)/2` |
| **G1 Lemma 10** (genel `n`, `r`) | `lemma10_sum`, `lemma10` | `Σλ+Σμ = n`, sıfırdan farklı parça sayısı `≤ r` ise `Σ_{j=1}^{n}|Φ_j(∏A_{λ_i}·∏B_{μ_i})| ≤ Σ_{s=1}^{n}2^{s−1}r^sC(n,s) = ((2r+1)^n − 1)/2` |
| G1 Teorem B, aritmetik | `theoremB_arith_nat`, `theoremB_arith` | `h ≥ 1`: `1 + (9^{2h} − 1)/2 + h + 1 ≤ 9^{2h}` (ℕ ve ℚ) |
| G1 Teorem B, kombinatorik kısım | `theoremB_bound` | `h ≥ 1`, `a,b ≤ h`: `1 + Σ_{j=h}^{2h}(|Φ_j(A_{h−a}B_aA_{h−b}B_b)| + 1) ≤ 9^{2h}` |
| G1 Teorem B, `C = 10` | `sq_mul_pow_le`, `sq_mul_pow_le_of_34`, `sq_mul_pow_not_le_33` | `h ≥ 35` için `h²·81^h ≤ 100^h` (aslında `h ≥ 34` için doğru, `h = 33`'te yanlış) |
| G1 §5 örnek, §7 madde 7–8 (çapalar) | `example` (`Φ_j(A_4) = 1`, `j = 1..4`), `anchor_A1B2`, `anchor_B2B2` | `Φ_2(A_1B_2) = −5`; `Φ_j(B_2²) = 18, −18, 6` (`j = 2,3,4`) |
| G1 §6 "Exact evaluation" (`t4.py`) | `Hk`, `Gam`, `total`, `total_eq_totalC`, `total_one` … `total_four` | `Σ_{a,b<h}(δ_{a0}δ_{b0} + Σ_{j=h}^{2h}Γ_j) = 3, 108, 5489, 299216` (`h = 1,2,3,4`); `Γ_j = (−1)^{2h−j}(Φ_j(Hk_a·Hk_b) − δ_{a0}δ_{b0})`, `Hk_a = Σ_{i≤a}(−1)^{a−i}A_{h−i}B_i` |
| R3 §3 eşik | `eventually_small`, `threshold` | gerçel `q > 1`, `p ≥ 2`, `q > 9^{4p/(p−1)}` ise `∃h₁ ∀h ≥ h₁`: `h²·81^h·q^{(h+h/p+2)/2} + 4h²·q^{h/2} + 2h² < q^h/2` (gerçel üsler; `δ ≤ h/p + 1` üsse yerleştirilmiş; `p` asal olması gerekmiyor) |

Tanımlar `t4.py` ile karşılaştırıldı: `t4.py` `h = 1,2,3,4` için `3, 108, 5489, 299216` veriyor;
`Φ_2(A_1B_2) = −5`, `Φ_j(B_2²) = −6, 18, −18, 6`, `Φ_j(A_n) = 1`. Lean'deki değerler aynı.
(Not: Lemma 10 bir üst sınır olduğu için tek başına tanımların doğruluğunu sınamaz; çapalar ve
kesin toplamlar bunun için eklendi.)

## Biçimselleştirilmeyenler (Lean'de YOK, hipotez olarak da YOK)

| Kaynak | Neden |
|---|---|
| G1 Lemma 1–4 (sapıklık, zayıf Lefschetz, yarı-süreklilik), Önerme 4 | ℓ-adik demetler / sapık demetler Mathlib'de yok |
| G1 Lemma 5 (yoğunlaşma), Lemma 6 (Young bölümleri için Bertini), Lemma 7 (Euler karakteristiği) | étale kohomoloji, Chern sınıfları |
| G1 Lemma 8 (karakter özdeşliği: `θ_j = Φ_j(m_{1+kt})`, yani `θ_j` ile `Φ_j` arasındaki bağ) | `θ_j` kohomolojik izdir; tanımlanamıyor |
| G1 Lemma 9'un **içeriği**: `⟨θ_j, Ind(1⊠sgn)⟩ = Φ_j(∏A·∏B)` | aynı sebep. Lean'de yalnızca sağ taraftaki polinom ifadesi var |
| `Φ_j(e^{tH}) = H^j(1+H)^{−j}` (nilpotent `H`) | biçimselleştirilmedi (gerek duyulmadı) |
| G1 Teorem A ve Teorem B'nin **kendisi** (`B(π_ab) ≤ 9^{2h}`, `Σ B(π_ab) ≤ h²·81^h`) | Betti sayıları tanımlanamıyor; `theoremB_bound` yalnızca polinom eşitsizliğidir |
| `Γ_j ≥ 0`, monotonluk, `π_ab ⊂ τ_ab` | temsil kuramı + Lemma 5 |
| G1'in `h ≤ 34` için `t6.py` hesabı | yalnızca `h ≤ 4` Lean'de |
| Sawin 1809.05137 Prop 2.5, Lemma 3.6, Prop 4.2 | ℓ-adik kohomoloji |
| Deligne, Weil II (ağırlık sınırı) | Mathlib'de yok |
| R3 §1, 2, 4, 5 (iz ifadesi, ana terim, `T`'den `Q_F`'ye geçiş, `δ ≤ h/p + 1`) | sonlu cisim polinomları; bilerek dışarıda |

Bu Mathlib'de (commit `fc4f59e`) ℓ-adik kohomoloji için yalnızca 86 satırlık bir tanım var;
yukarıdakiler bu yüzden doğrulanamaz.

## Derleme / How to compile

Lean 4.36.0 and a built Mathlib checkout at commit `fc4f59e`. Put Mathlib's build
directory, the build directories of its packages and Lean's own `lib/lean` on
`LEAN_PATH`, then run

```sh
lean FFKomb.lean
lean FFThreshold.lean
```

The two files are independent; no `.olean` is produced. (Lean 4.36.0, Mathlib `fc4f59e`.)
Both files compiled without errors or warnings (exit code 0). They were compiled again on
24 Dec 2026 when the repository was prepared, with the same result and the same axiom lists.

## `#print axioms` çıktısı (son temiz derlemeden)

`FFKomb.lean`:

```
'FFKomb.total_four' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.Phi_X_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.sum_abs_Phi_X_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.abs_cB_le_cA' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.egf_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.sum_closed_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.lemma10_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.lemma10' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.theoremB_arith_nat' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.theoremB_arith' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.theoremB_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.sq_mul_pow_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.anchor_A1B2' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.anchor_B2B2' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.total_eq_totalC' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.total_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.total_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.total_three' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`FFThreshold.lean`:

```
'FFKomb.eventually_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'FFKomb.threshold' depends on axioms: [propext, Classical.choice, Quot.sound]
```
