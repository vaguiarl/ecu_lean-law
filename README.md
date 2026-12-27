# `ecu_lean-law` — Debugging Ecuador's Labor Law in Lean 4

[![Lean 4 Verification CI](https://github.com/vaguiarl/ecu_lean-law/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/vaguiarl/ecu_lean-law/actions/workflows/lean_ci.yml)
![Lean 4](https://img.shields.io/badge/Lean-4.37.1-blue)
![Coverage](https://img.shields.io/badge/C%C3%B3digo%20del%20Trabajo-663%2F663%20articles-brightgreen)
![Zero Sorry](https://img.shields.io/badge/sorry-0-brightgreen)
![License: MIT](https://img.shields.io/badge/License-MIT-slate.svg)

**Machine-checked line-by-line formalization of the entire *Código del Trabajo* of Ecuador (all 663 articles, updated through Suplemento del Registro Oficial No. 286, May 18, 2026), constitutional hierarchy (2008 CRE), and linked social-security/tax rules — paired with quasi-experimental empirical quantification on INEC 2006–2026 microdata.**

- **Interactive Online Lean 4 Explorer (All 663 Articles, EN/ES):** https://vaguiarl.github.io/ecu_lean-law/
- **Companion Working Paper (.docx):** [paper/Debugging_Labor_Laws_Ecuador_2026_Working_Paper.docx](paper/Debugging_Labor_Laws_Ecuador_2026_Working_Paper.docx) — Víctor Aguiar, Hugo Aguiar, and Cindy Aguiar
- **Substack Essays (Ready-to-Publish Markdown):** [English](substack/debugging_labor_laws_substack_en.md) · [Español](substack/depurando_leyes_laborales_substack_es.md)

---

## Core Idea: Simple Detection at Scale + Real-World Quantification

1. **100% Pure Law Inside Lean 4 (Zero Economic Models):** No marginal product of labor, production function, or preference assumption enters the Lean codebase. Every theorem verified by Lean's kernel (`290` theorems, `96` concrete examples, `0 sorry`, `0` custom axioms, zero Mathlib dependency) follows strictly from the enacted legal texts.
2. **Line-by-Line Exhaustive Coverage (No Cherry-Picking):** Every single one of the **663 official articles** (`Art. 1` through `Art. 637` + all 26 decimal/innumerated articles) is formally encoded across 16 Title/Chapter modules under `EcuadorLaborLaw/Corpus/` (`17,079` lines total, `371` executable pure-law rules), verified end-to-end by `AllArticles.lean` and `WholeCodeAudit.lean`.
3. **Focus on the Cost of the Main Inefficiencies:** After cataloging all statutory defects at a high level, our empirical pipeline (`empirical/`) tests and prices the main economically costly bugs using **ENEMDU 2026** (all 11 monthly waves, *N* = 301,643) and the **20-year REEM 2006–2025 enterprise universe** (15.4M firm-years; 472,867 longitudinal transitions across 93,206 unique firms).

---

## High-Level Map of All Statutory Issues Detected Across All 663 Articles

| Issue Category | Kernel-Verified Scope | Headline Bugs Caught at Scale |
|---|---|---|
| **1. Incentive-Reversing Formulas & Benefit Cliffs** *(Primary Economic Focus)* | 6 core mechanisms (`Arts. 15, 55, 95, 113, 188, 216 CT`; `Arts. 283–284 LSS`) | **240h overtime paradox** (`1.5 ÷ 240 = 1 ÷ 160` + zero extra 14th salary → legal overtime is **\$514/yr cheaper** than hiring); **regressive 40.3% entry wedge** at \$482 SBU; **60-day \$1,687 UI wait cliff**; **89-day probation churn**; **3,125% late-career raise tax**; **1938 employer pension mortality table**. |
| **2. Raw Headcount-Not-Hours Cliffs** *(Primary Economic Focus)* | **26 active articles** (`whole_code_headcount_cliffs_exact_26`) | **Triple-stacked cliff at `N = 25`**: Art. 42(33) (4% disability quota, \$4,820/mo fine) + **May 14, 2025 Art. 42.3** (age-40 quota) + Art. 430 (infirmary). 25 part-time workers (5 FTEs) pay a **200%-of-payroll fine** while 24 full-time workers pay **\$0**; splitting 25 into 24+1 pays **\$0**. |
| **3. Impossible Compliance & Non-Monotonic Rules** | 5 direct contradictions / inversions (`WholeCodeAudit.lean`) | **May 2025 Art. 42.3** mandates 1% above 25 in Para. 1 yet ≥4% in Para. 2; **Arts. 165 vs. 168** force 5–9 worker industrial firms to hire ≥1 apprentice while capping them at 0 (10%); **Arts. 233/248** drop collective revision payout from 24× to 13×; **Art. 438** pays 15% for better vision (`0.6`) vs. 10% for worse (`0.5`) and leaves exact age 40 undefined; **Art. 139** omits women aged 19–20; **Art. 369** leaves Day 730 unaddressed. |
| **4. Frozen Nominal Fines & 48× Hidden Penalty Trap** | **10 frozen nominal / \$4 SMVG articles** + **6 SBU-indexed articles** vs. Art. 130 | Dolose profit-sharing fraud max fine = **\$80** (Art. 107); accounting refusal = **\$1–\$4** (Art. 128); inspector overreach = **\$4** (Art. 547); literal **Art. 628** prints **\$200** while *Mandato Constituyente No. 8* raised it **48× to \$9,640** (`20 × SBU`). |
| **5. Structural Legal Decay & Constitutional Conflicts** | 3 Kelsenian conflicts, 2 live→repealed CT links, duplicates & missing provinces | **MDT-2026-059** conflicts with Arts. 47/55 CT under Art. 425 CRE; live **Art. 148 → repealed Art. 146** & **Art. 180 → repealed Art. 181**; duplicate 30-day adoption leave (**Arts. 152.2 & 155.2**); dual numeral `10.` in Art. 42; **Arts. 486 & 539** still list only **22 provinces** (omitting Santo Domingo & Santa Elena since 2007); **36× prescription asymmetry** (Arts. 635–636). |

---

## Aggregate Economic Cost of the Main Inefficiencies (2025–2026)

Fixing just the **five empirically quantified bugs** requires **zero Constitutional Amendment** (only Ordinary Law reforms to the *Código del Trabajo* and Organic Law reforms to the *LSS* / *LOD*, all pro-worker or net-pay-neutral under Art. 326 CRE):

| Account (Zero Double-Counting) | Steady-State Annual Value (2026 USD) | % of BCE GDP (\$130.32B) |
|---|---:|---:|
| **A. Real Economic Output / Welfare Recovered** *(pure waste eliminated)* | **\$435.8M – \$1,073.3M / yr** *(micro floor \$321.4M–\$572.6M; 10-yr NPV \$3.4B–\$8.3B)* | **0.33% – 0.82%** |
| **B. Direct IESS Social-Security Cash Recovery** *(20.6% payroll leakage)* | **\$253M – \$597.7M / yr** | **0.19% – 0.46%** |
| **C. Formal Employment Unlocked** *(disjoint margins)* | **92,000 – 181,000** new formal jobs *(+ up to 273,400 FT informal ≥ \$482 formalizable)* | — |
| **D. Worker Paycheck Transfer** *(NOT added to GDP)* | **\$231.0M – \$810.4M / yr** *(Art. 55 `240 → 173.33h` + unpaid OT enforcement)* | *(Transfer)* |

---

## Quick Start: Verify All 663 Articles Locally in Seconds

Requires [elan](https://github.com/leanprover/elan) (automatically selects `leanprover/lean4:v4.37.1` from `lean-toolchain`; zero external Mathlib download required):

```bash
git clone https://github.com/vaguiarl/ecu_lean-law.git
cd ecu_lean-law
lake build                  # Kernel-verifies all 29 files, 663 articles, 290 theorems (0 sorry)
lake exe ecuador-labor-law  # Prints live pure-law audit & 663-article census
```

---

## Repository Layout

```text
ecu_lean-law/
├── EcuadorLaborLaw/
│   ├── Core.lean                                 # Exact cents/bps arithmetic & Art. 425 Kelsen hierarchy
│   ├── Constitution.lean                         # 2008 CRE Arts. 11.8, 325–333, 424–425 & Mandato 8
│   ├── Contracts.lean                            # Contract types, Art. 15 probation, MDT-2026-059
│   ├── WagesAndBenefits.lean                     # SBU 2000–2027, 13th/14th, Art. 97, COPCI, IESS wedge
│   ├── TerminationAndPensions.lean               # Arts. 172–197, Art. 188, Arts. 216–218 1938 table
│   ├── ReformConstitutionalAudit.lean            # Kelsenian rank classifier for every proposed reform
│   ├── LegalImplications.lean                    # Pure-law conflicts & constitutional lattice closure
│   ├── ModelFreeInefficiencies.lean              # Core model-free bugs #1–#6
│   ├── SocialSecurityAndCollectiveInefficiencies.lean  # Bugs #7–#11 (Art. 216, UI 60d, visto bueno, cascade)
│   ├── Tests.lean                                # 96 verified numerical witnesses
│   └── Corpus/                                   # Exhaustive line-by-line formalization (ALL 663 articles)
│       ├── Schema.lean                           # Shared ArticleRecord, MonetaryUnit, ThresholdRule types
│       ├── TituloPreliminar.lean                 # Arts. 1–7
│       ├── TituloI_Cap1_3.lean … TituloVII_VIII.lean  # All 16 Title/Chapter modules (Arts. 1–637)
│       ├── AllArticles.lean                      # Unified 663-article registry & 1..637 coverage proofs
│       └── WholeCodeAudit.lean                   # Corpus-wide census & cross-title bug proofs
├── Main.lean                                     # Executable audit CLI
├── scripts/parse_codigo_trabajo.py               # Deterministic parser for official Defensoría Pública PDF
├── empirical/                                    # Reproducible Python & R scripts (ENEMDU 2026 + REEM 2006–2025)
│   ├── 01..12_*.{py,R}                           # Data prep, RD/bunching, longitudinal panel, GLV cost, plots
│   ├── figures/                                  # High-DPI publication figures (Figures 1–8)
│   └── results/                                  # Aggregated summary CSV outputs
├── paper/                                        # Latest working paper draft (.docx)
└── docs/                                         # Complete 663-article audit summary & Spanish companion notes
```

### Replicating the Empirical Analysis & Corpus Parser
- **Official Legal Source:** Download the consolidated *Código del Trabajo* PDF from the [Biblioteca Digital de la Defensoría Pública del Ecuador](http://biblioteca.defensoria.gob.ec/handle/37000/3819) into `sources/Codigo_del_Trabajo_Defensoria.pdf` (not redistributed here due to third-party editorial copyright) and run `python3 scripts/parse_codigo_trabajo.py`.
- **Official INEC Microdata:** Download **ENEMDU 2026** (Q1–Q2 + Jul–Nov 2026) and **REEM 2006–2025** open-data CSV archives from [ecuadorencifras.gob.ec](https://www.ecuadorencifras.gob.ec/) into `empirical/data/`, then run `empirical/01_enemdu_2026_prep.py` through `empirical/12_plot_longitudinal_reem.R`.

---

## Citation & License

Released under the [MIT License](LICENSE). If you use this formalization or empirical replication code, please cite:

> Aguiar, Víctor, Hugo Aguiar, and Cindy Aguiar (2026). *"Debugging Labor Laws: Model-Free Statutory Inefficiencies and Administrative Evidence from Ecuador."* Working Paper & Open Lean 4 Formalization (`https://github.com/vaguiarl/ecu_lean-law`).
