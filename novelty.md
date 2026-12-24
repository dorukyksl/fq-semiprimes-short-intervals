# Novelty check and upload requirements (24 Dec 2026)

Tags: **[read]** = text read by me or a reading sub-agent in the extracted PDF/TeX; **[abs]** = abstract/metadata only; **[derived]** = our own deduction from a read statement, not stated by the source.

## 1. Verdict: (B) — partially known

**Known (so must not be claimed as new):**

1. **Möbius cancellation in every short interval of length h ≥ εn at fixed (odd) q.**
   - Sawin–Shusterman, arXiv:1808.04001 (Ann. of Math. 2022), Thm 1.3 (k = 1, shifts up to a fixed power of X) and Thm 1.7 (Möbius in progressions to arbitrary moduli, level → 1); their §1.4 says short intervals follow "since T ↦ 1/T allows one to think of short intervals as arithmetic progressions" [read]. Threshold q > p²e²·(function of level); odd p.
   - Gou–Wang–Xu, arXiv:2611.18825, Prop. 7.3 [read]: |Σ_{deg w<L} Π_i μ(a_i w + b_i)| ≤ 10^{L+2r+e+1} q^{3L/4+3}, q odd; s = 1, a_1 = 1, D = 1 is admissible in (7.10), so this is a short-interval Möbius bound with an **exponential Betti bound 6^M for the sign local system** (Wan–Zhang weak Lefschetz + degree-≤2 Bézout parametrisation) [derived: the specialisation; they do not state it as a theorem].
   - GitHub CappuChira/fq-goldbach-twins-bihomogeneous, paper/main.tex, "Theorem D" (unrefereed, author unclear) [read]: s-point Chowla in short intervals L = ⌊ηn⌋, odd q > Λ(2s/η)^4, saving δ = ½(¼ − log_q Λ). For s = 1 its Betti bound is about Λ(2/η)^{ηn}, which for short intervals may be numerically *smaller* than our 2·3^{n−2} (not compared object-by-object).
   - Consequently our "B(sgn) ≤ 2·3^{n−2}" is an improvement in kind only: it covers characteristic 2, lives on X_{n,m,c} with Sawin's near-square-root exponent (h+δ+1)/2, and has a clean constant. It is **not** a headline.
2. **Fixed-q von Mangoldt for squarefree moduli, level → 1**: Sawin, arXiv:2102.09730 (Acta 2024), Thm 1.2 / Thm 1.7 [read]. Exponential Betti bounds C_1(ρ), C_2(ρ) via characteristic cycles — squarefree moduli only.
3. **Fixed-q primes in short intervals with h/n > 15/31 ≈ 0.484**: Bagshaw, arXiv:2401.10399, Thm 2.5 (level ω < 1/2 + 1/62, arbitrary modulus, odd q > p²e²(…)²) plus the reversal T ↦ 1/T [derived; Bagshaw does not mention short intervals; the superscripts in the q-threshold were read from PDF text and should be re-checked]. Gorodetsky arXiv:1810.00483 [abs]: h > n/2.
4. **Products of two primes in every residue class, squarefree modulus, fixed q > 1024e²**: Xie, arXiv:2510.17612 p.1–2 [read], quoting Sawin (Acta) Lemma 9.14 (not checked first-hand).
5. **Constant-coefficient bounds for X_{n,m,c}**: Wan–Zhang, arXiv:2501.12623 (only v1 exists; Adv. Math. 490), §1.2 Remark (b): (2n+2)^n, (2k+2)^n, and (2max(r,r̃)+4)^{Σd_i} for the factorisation varieties of Sawin's moments paper [read]. Whole text: no isotypic/sign/Möbius/Λ-specific bound.

**Not found anywhere we looked (candidates for novelty):**

- **Theorem A**: C^n bounds for S_n-isotypic parts (hooks, Ind(1⊠sgn), general ρ) of H_c^*(X_{n,m,c}), any characteristic, with the closed formula θ_j.
- **Q_F (even degree)**: at fixed q, monic irreducible P, Q of degree h with deg(n − PQ) < h for every monic n of degree 2h. Equivalently an Erdős–Odlyzko–Sárközy-type statement for the modulus T^{h+1} (non-squarefree). Only squarefree moduli are in the literature.
- **Fixed-q primes in every short interval h ≥ εn** (below 15/31).

Stated gaps in the literature supporting this:
- Sawin 2102.09730, intro [read]: the squarefree result allows fixed-q asymptotics for divisor, Möbius and von Mangoldt, "while [40] could only obtain them for the divisor function" ([40] = 1809.05137, short intervals).
- Sawin 1809.05137 intro [read]: for Möbius/von Mangoldt the short-interval results "are not yet nontrivial in the large n limit".
- Sawin survey arXiv:2005.09693 §3.3 "Future work" [read] concerns moduli neither squarefree nor a power of T, and large d_i; no fixed-q short-interval prime statement.
- Sawin–Shusterman arXiv:2512.24080 [read; proofs of §2–§3 keyword-scanned only]: squarefree moduli, slopes ≤ 1 at ∞; applications are Mordell's problem and variance of short Kloosterman sums. No Λ/μ, no prime-power modulus, no Betti bounds for X_{n,m,c}.
- Gou–Wang–Xu: only Goldbach and prime pairs over F_q[T], q odd > 10^200; sign local system only. Sub-agent assessment [derived]: the Betti half of Prop. 7.3 might be adaptable to Ind(1⊠sgn) via a factorisation space with an order-2 cover, but the Euler-characteristic step uses a free involution of order prime to p (fails as written for S_n-covers when p ≤ n), the vanishing range Prop. 7.2 is sign-only, and everything assumes char ≠ 2.

**Risks to the verdict (honest gaps):**
- A wave of AI-assisted Zenodo / "Hexagon" deposits (Nov–Dec 2026) exists in exactly this area and could only be checked by metadata. **Closest in method:** Hayata–Tsushima, "Hardy–Littlewood tuples in polynomial and skew polynomial rings over fixed finite fields", Zenodo record 25398922 (18 Dec 2026) [abs, record page read 24 Dec; full text NOT read]: fixed-q prime tuples; uses tensor products of exterior powers of the standard representation in H_c of ordered roots, a vanishing criterion near the top degree, and "Euler characteristics on general slices". Not short intervals, not X_{n,m,c}, no products of two primes — but the slice/Euler-characteristic technique for exterior-power isotypic parts overlaps with Lemmas 5–8 of our proof, so priority for the *method* cannot be claimed without reading it. Also unresolved: "Uniform multipoint Chowla correlations with multiplicative twists over every fixed finite field" (S.-H. Chen, Hexagon, 15 Dec 2026). Characteristic-2 Chowla claims: Zenodo 25063772, 24847650, 25184003 [abs].
- Semantic Scholar rate-limited and incomplete; Google Scholar, zbMATH, ADS not searched. Sawin (Acta) Lemma 9.14 not read first-hand.
- The much larger claim "primes in every short interval h ≥ εn at fixed q > 5^{2p/(ε(p−1))}" is NOT in the manuscript; it was not refereed here.

## 2. What was searched / read

- Full or near-full reads: GWX §1.3, §1.5, §7; SS 2512.24080 (§1, §3–§7; §2 proofs scanned); CappuChira main.tex (Theorem D + proof, Betti propositions; rest by keyword); Bagshaw §1–2; Wan–Zhang §1.2 + keyword scan; Sawin 1809.05137 intro; Sawin 2102.09730 intro; SS 1808.04001 §1; survey §3.2–3.3.
- arXiv API: 42 abstract queries (short intervals × function field/F_q[t]; Betti numbers; factorization functions; semiprimes / products of two primes; Odlyzko; von Mangoldt; Möbius incl. char 2; level of distribution; prescribed coefficients; non-squarefree / prime-power modulus; Chowla; twin prime; Goldbach; "fixed finite field"). Author listings 2025–26: Sawin, Shusterman, Wan, D. Zhang, V. Y. Wang, Gorodetsky, Bary-Soroker, Xie, Bagshaw, Entin. 8 web searches; 21 Zenodo metadata queries.
- Citing lists (2024–2026) via Semantic Scholar + OpenAlex: 1809.05137 (25 / 17), 2102.09730 (11 / 20), 2501.12623 (8 / 14), 2611.18825 (4 / 34), 1808.04001 (49), 2401.10399, 2510.17612.
- Identified and not relevant: 2610.28822 (Fouvry–Shparlinski–Xi; fixed degree, p → ∞, coefficient boxes), 2611.00623 (Molla), 2606.26440 (Ma), 2607.04632 (integer survey).

## 3. Upload requirements (public pages, checked 24 Dec 2026)

### arXiv
- AI cannot be an author; significant AI use must be disclosed in the paper; human authors "take full responsibility for all its contents" — https://info.arxiv.org/help/moderation/index.html
- AI as a tool is allowed if disclosed; limit of two submissions per month from 1 Oct 2026 — https://blog.arxiv.org/2026/10/01/updated-rate-limit-policy/
- Moderators may decline for lack of "originality, novelty, significance" (moderation page).
- A 1-year ban for unchecked LLM output (hallucinated references etc.) is press-reported only (https://www.404media.co/new-arxiv-rules-ai-generated-papers-ban/), not stated on info.arxiv.org.
- **Endorsement**: required for a first submission; since 10 Dec 2025 every new math author "must be personally endorsed" regardless of institutional e-mail — https://blog.arxiv.org/arxiv/2025/12/10/updated-endorsement-policy-for-arxiv-mathematics and https://info.arxiv.org/help/endorsement.html. Staff cannot waive it (https://blog.arxiv.org/2026/01/21/attention-authors-updated-endorsement-policy).
- TeX source required for TeX-produced papers; registered account + Submittal Agreement; licence choice irrevocable — https://info.arxiv.org/help/submit/index.html, https://info.arxiv.org/help/license/index.html

### Palomar (https://palomar-registry.org, policy at github.com/PalomarRegistry/PalomarPolicy)
- "a public, searchable registry of Lean formalizations whose proofs have been machine-checked"; incubated by the Lean FRO and ICARM. "Palomar is a registry, not a journal."
- **A Lean proof is mandatory. There is no paper-only route.** Entry only "after mechanical verification succeeds"; the informal account is optional. No `sorry`, no `native_decide`, only the three standard axioms; Challenge.lean / Solution.lean / comparator.json / formalization.yaml in a public GitHub repo at a fixed commit.
- No problem list: any result passing a research-interest test may be registered; new results allowed; conditional results allowed if hypotheses are theorem arguments. "Do not claim novelty without a credible literature search."
- AI-produced formalizations allowed and must be declared in `automation.methods`; authors must be humans.
- LLM editorial review, no appeal; registration is permanent; needs GitHub sign-in by the user.
- **Consequence for this result:** Theorem A and Q_F cannot go to Palomar (ℓ-adic cohomology is not formalized). Only the combinatorial arithmetic (Lemma 10 / Theorem B inequality) could be formalized, and that alone would probably fail the research-interest test unless stated as a conditional theorem with Theorem A as a hypothesis.

### What only the user can do
arXiv account, Submittal Agreement, licence, obtaining a personal endorsement from an arXiv math author, signing as human author with AI disclosure; GitHub repository and Palomar authorisation/registration.

## 4. Plane test (Task 4), summary
g_2(sgn) = 8 for a general plane in V_4. F_3: all 1170 rational planes to r ≤ 8; 96 have c_8 = ±3^6 with weight pattern (1, √3, √3, 3×5); 4 continued to r = 10: degree exactly 8 (T^9, T^10 coefficients vanish). F_2: all 140 planes to r ≤ 13: maximum degree 7; the 21 non-polynomial cases are rational with ≤ 3 even-degree and ≤ 2 odd-degree eigenvalues. F_4: 16 random planes to k ≤ 7, one continued to k = 8: c_8 = −4^6, root moduli 1,2,2,4,4,4,4,4 (no vanishing check). So: equality confirmed for p = 3, supported but not confirmed for p = 2; no plane contradicts the bounds; "≤ 8 for all planes" only tested in this one-sided sense. Code and data: yayin-ff/t4/.
