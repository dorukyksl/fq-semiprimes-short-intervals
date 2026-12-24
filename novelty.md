# Novelty check and upload requirements (24 Dec 2026)

Tags: **[read]** = text read by me or a reading sub-agent in the extracted PDF/TeX; **[abs]** = abstract/metadata only; **[derived]** = our own deduction from a read statement, not stated by the source.

## 1. Verdict: (B) — partially known

**Known (so must not be claimed as new):**

1. **Möbius cancellation in every short interval of length h ≥ εn at fixed (odd) q.**
   - Sawin–Shusterman, arXiv:1808.04001 (Ann. of Math. 2022), Thm 1.3 (k = 1, shifts up to a fixed power of X) and Thm 1.7 (Möbius in progressions to arbitrary moduli, level → 1); their §1.4 says short intervals follow "since T ↦ 1/T allows one to think of short intervals as arithmetic progressions" [read]. Threshold q > p²e²·(function of level); odd p.
   - Gou–Wang–Xu, arXiv:2611.18825, Prop. 7.3 [read]: |Σ_{deg w<L} Π_i μ(a_i w + b_i)| ≤ 10^{L+2r+e+1} q^{3L/4+3}, q odd; s = 1, a_1 = 1, D = 1 is admissible in (7.10), so this is a short-interval Möbius bound with an **exponential Betti bound 6^M for the sign local system** (Wan–Zhang weak Lefschetz + degree-≤2 Bézout parametrisation) [derived: the specialisation; they do not state it as a theorem].
   - GitHub CappuChira/fq-goldbach-twins-bihomogeneous, paper/main.tex, "Theorem D" (unrefereed, author unclear) [read]: s-point Chowla in short intervals L = ⌊ηn⌋, odd q > Λ(2s/η)^4, saving δ = ½(¼ − log_q Λ). For s = 1 its Betti bound is about Λ(2/η)^{ηn}, which for short intervals may be numerically *smaller* than our 2·3^{n−2} (not compared object-by-object).
   - Consequently our "B(sgn) ≤ 2·3^{n−2}" is not new in substance. Hayata–Tsushima (item 6) already cover the sign in every characteristic, including characteristic 2. At most the constant differs. It is **not** a headline.
2. **Fixed-q von Mangoldt for squarefree moduli, level → 1**: Sawin, arXiv:2102.09730 (Acta 2024), Thm 1.2 / Thm 1.7 [read]. Exponential Betti bounds C_1(ρ), C_2(ρ) via characteristic cycles — squarefree moduli only.
3. **Fixed-q primes in short intervals with h/n > 15/31 ≈ 0.484**: Bagshaw, arXiv:2401.10399, Thm 2.5 (level ω < 1/2 + 1/62, arbitrary modulus, odd q > p²e²(…)²) plus the reversal T ↦ 1/T [derived; Bagshaw does not mention short intervals; the superscripts in the q-threshold were read from PDF text and should be re-checked]. Gorodetsky arXiv:1810.00483 [abs]: h > n/2.
4. **Products of two primes in every residue class, squarefree modulus, fixed q > 1024e²**: Xie, arXiv:2510.17612 p.1–2 [read], quoting Sawin (Acta) Lemma 9.14 (not checked first-hand).
5. **Constant-coefficient bounds for X_{n,m,c}**: Wan–Zhang, arXiv:2501.12623 (only v1 exists; Adv. Math. 490), §1.2 Remark (b): (2n+2)^n, (2k+2)^n, and (2max(r,r̃)+4)^{Σd_i} for the factorisation varieties of Sawin's moments paper [read]. Whole text: no isotypic/sign/Möbius/Λ-specific bound.
6. **Hook-isotypic exponential bounds, and the method itself**: Hayata–Tsushima, "Hardy–Littlewood tuples in polynomial and skew polynomial rings over fixed finite fields", Zenodo 25398922 (version record 25398923, 18 Dec 2026, 92 pp.; unrefereed; its AI declaration says ChatGPT/Codex were used to develop and check the arguments). Read on 24 Dec 2026, line by line (partly by reading sub-agents): everything except most of §§2.4–5 (local cohomology, the collision induction, the comparison on the monic slice), of which only parts were read. Proofs were read, not checked. Nothing in the parts read line by line treats one monic polynomial with prescribed leading coefficients, non-exterior representations or products of two primes. The setting of §8 allows any number k ≥ 1 of colours, so k = 1 is covered by the statement of Theorem 8.1, but HT never single it out; their applications use k ≥ 2. Findings:
   - Theorem 8.1 [read] bounds, exponentially in d, the compact Betti numbers in degree 2n − a of the full exterior algebra ⊕_j ∧^j V (one copy per colour). This is for the ordered-root cover of any family of k binary forms of degree d whose coefficients have degree ≤ e ∈ {1,2} on A^n. The family L_c, with k = 1, e = 1 and u = 0, is in this class, so the theorem gives exponential bounds for the ∧^a std-isotypic (hook) parts of H_c^*(X_{n,m,c}), including the sign, in every characteristic [derived; HT do not mention X_{n,m,c}].
   - Method [read]: weak Lefschetz to the middle degree (WZ Lemma 2.3.3 and WZ23 = Wan–Zhang, "Hodge and Frobenius colevels", JLMS 2025, Lemmas 3.8–3.9), specialisation as in WZ Lemma 3.1, and two consecutive Euler characteristics of a general (non-monic) system. These are computed on products of P^1 with Chern classes, with a comparison to characteristic 0 and Appendix A for characteristic p. This is essentially the method of our Prop. 4 and Lemmas 5–8, so no novelty is claimed for it.
   - Theorem 1.6 [read] treats prime k-tuples (k ≥ 2) in mixed progressions, including prescribed leading coefficients, i.e. short intervals of length ≥ ηd, for q ≥ T(1,k,η,ρ). With one shift of small degree this contains primes in every short interval of proportional length at fixed large q [derived].
   - Not in HT: general ρ and the closed character θ_j; the S_h × S_h-induced π_{ab} (the factor-pair space g_1g_2 ∈ L_c has coefficients of degree up to h, outside e ≤ 2); products of two primes.
   - Cross-check [num]: HT's χ_a for k = 1, e = 1, u = 0 equals ⟨θ̄_{d−a} − θ̄_{d−a+1}, det(1+σ)⟩ from our Lemma 8(i), for all d ≤ 12 (`checks/ht_crosscheck.py`).
7. **Qualitative multipoint Chowla with multiplicative twists over every fixed F_q**: S. Chen, Hexagon 2612.02251v1 (15 Dec 2026, 23 pp.) [read in full, partly by a reading sub-agent]. Short-interval or leading-coefficient conditions of growing length appear only in auxiliary steps; in the main results the number of prescribed leading coefficients and the modulus are fixed. It averages over all of M_n and is non-cohomological (smoothness selection, mixed moments, sparse sampling). It has no Betti bounds, and its main results concern neither primes, semiprimes nor growing short intervals, so there is no overlap.

**Not found anywhere we looked (candidates for novelty):**

- **Theorem A beyond hooks**: C^n bounds for S_n-isotypic parts of H_c^*(X_{n,m,c}) for representations that are not exterior powers of std. Examples are Ind(1⊠sgn) from Young subgroups with several factors, the S_h × S_h-induced π_{ab}, and general ρ, in any characteristic, with the closed formula θ_j. The hook case is in Hayata–Tsushima Theorem 8.1 (item 6).
- **Q_F (even degree)**: at fixed q, monic irreducible P, Q of degree h with deg(n − PQ) < h for every monic n of degree 2h. Equivalently an Erdős–Odlyzko–Sárközy-type statement for the modulus T^{h+1} (non-squarefree). Only squarefree moduli are in the literature.

Stated gaps in the literature supporting this:
- Sawin 2102.09730, intro [read]: the squarefree result allows fixed-q asymptotics for divisor, Möbius and von Mangoldt, "while [40] could only obtain them for the divisor function" ([40] = 1809.05137, short intervals).
- Sawin 1809.05137 intro [read]: for Möbius/von Mangoldt the short-interval results "are not yet nontrivial in the large n limit".
- Sawin survey arXiv:2005.09693 §3.3 "Future work" [read] concerns moduli neither squarefree nor a power of T, and large d_i; no fixed-q short-interval prime statement.
- Sawin–Shusterman arXiv:2512.24080 [read; proofs of §2–§3 keyword-scanned only]: squarefree moduli, slopes ≤ 1 at ∞; applications are Mordell's problem and variance of short Kloosterman sums. No Λ/μ, no prime-power modulus, no Betti bounds for X_{n,m,c}.
- Gou–Wang–Xu: only Goldbach and prime pairs over F_q[T], q odd > 10^200; sign local system only. Sub-agent assessment [derived]: the Betti half of Prop. 7.3 might be adaptable to Ind(1⊠sgn) via a factorisation space with an order-2 cover, but the Euler-characteristic step uses a free involution of order prime to p (fails as written for S_n-covers when p ≤ n), the vanishing range Prop. 7.2 is sign-only, and everything assumes char ≠ 2.

**Risks to the verdict (honest gaps):**
- A wave of AI-assisted Zenodo / Hexagon deposits (Nov–Dec 2026) exists in exactly this area. Hayata–Tsushima and S. Chen 2612.02251 were read (items 6–7). Checked by abstract only:
  - S. Chen, Hexagon 2612.01695 (binary Goldbach: F = A + (F − A) with both irreducible; sums, not products);
  - R. Chen, Zenodo 24267751 (Möbius sums on intervals of length 2 in characteristic 2).
  - Cited in HT but not read: Tong 2612.01293, Lichtman 2612.01398, Du 2612.02006 and 2612.01386, Conn 2612.01091, Wang–Du–Song 2612.01205.
  - Characteristic-2 Chowla claims, Zenodo 25063772, 24847650, 25184003: abstracts only.
- Semantic Scholar rate-limited and incomplete; Google Scholar, zbMATH, ADS not searched. Sawin (Acta) Lemma 9.14 not read first-hand.
- The much larger claim "primes in every short interval h ≥ εn at fixed q > 5^{2p/(ε(p−1))}" is NOT in the manuscript and was not refereed here. Hayata–Tsushima's Theorem 1.6 claims prime tuples in short intervals of proportional length at fixed large q, so the claim would not be new in any case.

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

### What only the author can do
- arXiv: an account, the Submittal Agreement, the licence choice, a personal endorsement from an arXiv math author, and signing as the human author with the AI disclosure.
- Palomar: authorisation and registration.

## 4. Plane test (Task 4), summary
g_2(sgn) = 8 for a general plane in V_4. F_3: all 1170 rational planes to r ≤ 8; 96 have c_8 = ±3^6 with weight pattern (1, √3, √3, 3×5); 4 continued to r = 10: degree exactly 8 (T^9, T^10 coefficients vanish). F_2: all 140 planes to r ≤ 13: maximum degree 7; the 21 non-polynomial cases are rational with ≤ 3 even-degree and ≤ 2 odd-degree eigenvalues. F_4: 16 random planes to k ≤ 7, one continued to k = 8: c_8 = −4^6, root moduli 1,2,2,4,4,4,4,4 (no vanishing check). So: equality confirmed for p = 3, supported but not confirmed for p = 2; no plane contradicts the bounds; "≤ 8 for all planes" only tested in this one-sided sense. Code and data: `t4/`.
