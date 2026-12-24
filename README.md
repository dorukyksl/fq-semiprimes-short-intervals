# Products of two irreducible polynomials in short intervals over a fixed finite field

Author: Doruk Yüksel. Version of 24 December 2026.

## Declaration on the use of AI

This work was carried out using AI language models (Anthropic's Fable), which were used to develop and check the arguments, the computations and the manuscript. The proofs have not yet been independently verified by a human expert; comments and corrections are welcome. The elementary arithmetic layer is machine-checked in Lean (Section 8); the cohomological arguments are not.

Lean scope: only Lemma 10, the arithmetic of Theorem B, the totals for h ≤ 4 and the threshold on q are formalized (`lean/ff-komb/`); Theorems A, B, C themselves are not.

This is not a solution of Erdős problem 430; it is a function-field statement about products of two primes. Odd degree is not treated.

## English

**Claim (Theorem C, even degree only).** Fix a prime power q = p^e > 9^{4p/(p−1)}. For all h ≥ h_1(q), every monic n ∈ F_q[t] of degree 2h has monic irreducible P, Q of degree h with deg(n − PQ) < h and PQ ≠ n. This covers q ≥ 2^26 for p = 2, q ≥ 3^13 for p = 3, and every q > 9^5 for p ≥ 5.

**Tool.** Theorem A bounds the multiplicity of any S_n-representation in H_c^*(X_{n,m,c}) by an explicit character pairing Γ_j(ρ), in every characteristic. Here X_{n,m,c} are Sawin's short-interval varieties. Theorem B gives Σ_{a,b} B(π_{ab}) ≤ h²·81^h.

**Relation to recent work (see `main.tex`, "Relation to earlier work").** Hayata–Tsushima (Zenodo 25398922, 18 Dec 2026) is unrefereed and AI-assisted. It uses essentially the same method: weak Lefschetz to the middle degree, specialisation, and Euler characteristics of general slices. Their Theorem 8.1, read with one colour, already gives exponential bounds for the exterior-power (hook) isotypic parts of H_c^*(X_{n,m,c}). Their Theorem 1.6 covers prime k-tuples in short intervals of proportional length at fixed large q. Not found there or elsewhere in the literature searched:
- the full S_n-character θ_j of a general monic linear section (so every ρ);
- the induced representations π_{ab} needed for products of two primes;
- Theorem C.

S. Chen (Hexagon 2612.02251) proves qualitative Chowla correlations by a non-cohomological method and does not overlap. The search is not exhaustive (`novelty.md`).

**What was checked, and how.**
- *Lean 4 (machine-checked).* Lemma 10 (the ((2r+1)^n − 1)/2 inequality), the arithmetic of Theorem B, the totals 3, 108, 5489, 299216 for h ≤ 4, and the threshold on q. This used Lean 4.36.0 and Mathlib fc4f59e. Both files were re-compiled on 24 Dec 2026 with exit code 0, and the axioms are only propext, Classical.choice and Quot.sound.
- *Numerical consistency checks (not proofs).* These are in `main.tex` §7, `t4/` and `checks/`. They cover:
  - signs and integrality of the character formula;
  - lines and planes in V_4 over F_2, F_3 and F_4;
  - a cross-check of Lemma 8(i) against the Euler characteristic in Hayata–Tsushima's (9.4), which agrees for d ≤ 12.
- *Not independently verified:* everything cohomological. `main.tex` §9 lists what was not re-checked.

**Compiling.** `main.pdf` was compiled from `main.tex` with Tectonic 0.17.0 (`tectonic -X compile main.tex`).

**Timestamp.** `timestamp/` holds an RFC 3161 timestamp from FreeTSA for `timestamp/SHA256SUMS`. That file lists the SHA-256 of every file in this repository except the `timestamp/` folder itself. To verify, see `timestamp/TIMESTAMP.md`.

## Türkçe

**Yapay zekâ kullanımı beyanı.** Bu çalışma yapay zekâ dil modelleri (Anthropic'in Fable modeli) kullanılarak yapıldı; modeller argümanları, hesapları ve makaleyi geliştirmek ve kontrol etmek için kullanıldı. İspatlar henüz bir insan uzman tarafından bağımsız olarak doğrulanmadı; yorum ve düzeltmeler memnuniyetle karşılanır. Temel aritmetik katman Lean ile makinece doğrulandı (Bölüm 8); kohomolojik argümanlar doğrulanmadı. Bu, Erdős problem 430'un çözümü değildir. Tek derece ele alınmadı.

**İddia (Teorem C).** Sabit q = p^e > 9^{4p/(p−1)} ve yeterince büyük h için, F_q[t] içindeki derecesi 2h olan her monik n için derecesi h olan monik indirgenemez P, Q vardır: deg(n − PQ) < h ve PQ ≠ n.

**Yenilik.** Hayata–Tsushima (Zenodo 25398922) aynı yöntemi kullanıyor. Onların Teorem 8.1'i tek renkle okunduğunda dış kuvvet (kanca) izotipik parçaları için üstel sınırı zaten veriyor. Bu yüzden yöntem ve kanca durumu için yenilik iddia edilmiyor. Taranan literatürde şunlar bulunamadı:
- genel monik doğrusal kesitin tam karakteri θ_j;
- iki asalın çarpımı için gereken π_ab temsilleri;
- Teorem C.

S. Chen'in makalesi örtüşmüyor. Ayrıntı `novelty.md` dosyasında.

## Files
- `main.tex`, `main.pdf` — the manuscript.
- `novelty.md` — the novelty search and verdict, and the arXiv and Palomar requirements.
- `lean/ff-komb/` — Lean 4 formalization of the arithmetic layer, with its own README.
- `t4/` — tests on planes in V_4:
  - `planes.c` (F_2), `planes3.c` (F_3), `planes4.c` (F_4) and the field tables `gf.h`;
  - brute-force checks `brute*.py`, plus `drive*.py`, `ana.py` and `roots.py`;
  - data files `S_r13.json`, `S3_r8.json`, `ext3_*.txt`, `S4_k7.json` and `k8_*.txt`.
- `checks/ht_crosscheck.py` — the comparison with Hayata–Tsushima's Euler characteristic.
- `timestamp/` — the RFC 3161 timestamp and how to verify it.
- `LICENSE` — CC BY 4.0 for the text, MIT for the code.
