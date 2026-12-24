# yayin-ff — taslak / draft (yerel, yayımlanmadı / local only, not published)

## Türkçe özet

**İddia (çift derece).** Sabit bir q = p^e > 9^{4p/(p−1)} ve yeterince büyük h için, F_q[t] içindeki derecesi 2h olan her monik n polinomuna, derecesi h olan iki monik indirgenemez P, Q ile deg(n − PQ) < h olacak şekilde yaklaşılabilir (PQ ≠ n). p = 2 için q ≥ 2^26, p = 3 için q ≥ 3^13.

**Araç (Teorem A).** Sawin'in X_{n,m,c} varyetelerinin kompakt destekli kohomolojisinde her S_n temsilinin çokluğu için, her karakteristikte, açık bir karakter eşleşmesiyle verilen üst sınır; kanca temsilleri için üstel (9^{2h}) sınır (Teorem B).

**Durum — lütfen önce bunu okuyun.**
- İspat yapay zekâ modelleri tarafından üretildi ve yalnızca yapay zekâ modelleri tarafından hakemlendi.
- Hiçbir insan uzman kontrol etmedi.
- Yalnızca aritmetik katman Lean ile makinece doğrulandı (`lean/ff-komb/`: Lemma 10, Teorem B aritmetiği, 3/108/5489/299216 toplamları, q eşiği). Kohomolojik ispat (Teorem A/B'nin kendisi, Sawin'in önermeleri, Deligne) formalize EDİLMEDİ.
- Bu, Erdős problem 430'un çözümü değildir; fonksiyon cismi benzeri bir ifadedir.
- Tek derece ele alınmadı.

**Yenilik.** Karar (B): kısmen biliniyor. Möbius/işaret karakteri tarafı sabit tek q için zaten biliniyor (Sawin–Shusterman 1808.04001; Gou–Wang–Xu 2611.18825 Önerme 7.3). İşaret dışındaki izotipik parçalar için üstel Betti sınırı ve yukarıdaki iddia, taranan literatürde bulunamadı. Tarama eksiksiz değil (Zenodo/Hexagon'daki yeni YZ destekli notların yalnızca özetleri görüldü). Ayrıntı: `novelty.md`.

**Doğrulanan / doğrulanmayan.**
- Doğrulanan (sayısal tutarlılık, ispat değil): karakter formülünün işaretleri ve tamsayılığı (n ≤ 9–11); V_4 içindeki doğrularda p = 2 için eşitlik 5/14/18; V_4 içindeki düzlemler: p = 3'te g_2(sgn) = 8 eşitliği gözlendi (4 düzlem, T^9 ve T^10 katsayıları sıfır); p = 2'de F_2 üzerindeki 140 düzlemde en çok 7; F_4 üzerinde bir düzlemde 8 destekleniyor (c_8 = −4^6, kök modülleri 1,2,2,4,4,4,4,4) ama sıfırlanma kontrolü yok — p = 2'de eşitlik destekleniyor, kesinleşmedi; hiçbir düzlem üst sınırı aşmıyor; Teorem B toplamları h ≤ 34.
- Dış girdilerin ifadeleri PDF metniyle karşılaştırıldı (Sawin Önerme 2.5, Lemma 3.6, Önerme 4.2; Wan–Zhang Lemma 2.3.3; Sawin 2102.09730 Lemma 2.7).
- Doğrulanmayan: `main.tex` içindeki "What was not re-checked" bölümüne bakın.
- **Derleme:** bu makinede pdflatex/xelatex/tectonic yok; `main.tex` derlenmedi. Yalnızca ortam/parantez dengesi betikle kontrol edildi.

**Yükleme.** arXiv: YZ yazar olamaz, YZ kullanımı makalede açıklanmalı, math için kişisel onay (endorsement) şart. Palomar: yalnızca Lean ile makinece doğrulanmış ispat kabul eder; kâğıt ispat kabul edilmez. Hiçbir yere yükleme yapılmadı.

## English summary

**Claim (even degree only).** For a fixed prime power q = p^e > 9^{4p/(p−1)} and all h ≥ h_1(q), every monic n ∈ F_q[t] of degree 2h has monic irreducible P, Q of degree h with deg(n − PQ) < h, PQ ≠ n (q ≥ 2^26 if p = 2, q ≥ 3^13 if p = 3).

**Tool.** Theorem A: bounds for the multiplicity of any S_n-representation in H_c^*(X_{n,m,c}) by an explicit character pairing, in every characteristic; Theorem B: Σ_{a,b} B(π_{ab}) ≤ h²·81^h.

**Status.** AI-generated, AI-refereed, not checked by any human expert. Only the arithmetic layer is machine-checked in Lean (`lean/ff-komb/`); the cohomological proof is not formalized. Plane test: the predicted value g_2(sgn) = 8 is attained for planes over F_3 (vanishing checks at T^9, T^10); in characteristic 2 it is supported by one F_4-plane (c_8 = −4^6, root moduli 1,2,2,4,4,4,4,4; no vanishing check) and not reached over F_2 (max 7). Not a solution of Erdős problem 430; a function-field analogue. Odd degree not treated. `main.tex` has **not been compiled** (no TeX installation on this machine); only a brace/environment balance check was run.

**Novelty.** Verdict (B), partially known: the sign/Möbius side is known at fixed odd q; nothing was found for other isotypic parts or for the claim above, but the search is incomplete (see `novelty.md`).

## Files
- `main.tex` — manuscript (author: Doruk Yüksel).
- `novelty.md` — novelty search, verdict, arXiv/Palomar requirements with URLs.
- `t4/` — plane tests in V_4: `planes.c` (F_2), `planes3.c` (F_3), `planes4.c` (F_4), `gf.h` (field tables, from the referee code), `brute*.py` (independent brute-force checks for small fields), `drive*.py`, `ana.py`, `roots.py`, data `S_r13.json` (F_2), `S3_r8.json` + `ext3_*.txt` (F_3), `S4_k7.json` (F_4).
