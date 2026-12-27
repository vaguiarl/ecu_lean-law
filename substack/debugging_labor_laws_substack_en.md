# Debugging Labor Laws: We Translated All 663 Articles of Ecuador's Labor Code Into Lean 4 — And Found Up to $1 Billion a Year in Statutory Bugs

*By Víctor Aguiar, Hugo Aguiar, and Cindy Aguiar*

> **Explore the Live Formalization & Full Paper:**
> - **Interactive Online Lean 4 Explorer (Browse All 663 Articles):** [vaguiarl.github.io/ecu_lean-law](https://vaguiarl.github.io/ecu_lean-law/)
> - **Open-Source Lean 4 Repository & Replication Code (CI Verified, `0 sorry`):** [github.com/vaguiarl/ecu_lean-law](https://github.com/vaguiarl/ecu_lean-law)
> - **Download the Full 24-Page Working Paper (.docx):** [Debugging Labor Laws: Model-Free Statutory Inefficiencies and Administrative Evidence from Ecuador](https://github.com/vaguiarl/ecu_lean-law/raw/main/paper/Debugging_Labor_Laws_Ecuador_2026_Working_Paper.docx)

---

Every few years, Ecuador—like almost every country in Latin America—has the exact same exhausting debate over labor reform. One side insists strong statutory rules protect workers from abuse. The other insists rigid rules destroy formal jobs. Both sides talk past each other because their arguments rest on disputed economic models and political priors.

What if a massive share of the damage has **nothing to do with ideology or economic theory**—and comes instead from literal **bugs in the legal code**?

That is the experiment we just ran. Taking the official May 18, 2026 text of Ecuador's entire Labor Code (*Código del Trabajo*)—**all 663 articles, from Article 1 through Article 637**—alongside the 2008 Constitution, Social Security Law, tax rules, ministerial agreements, and recent court rulings, we translated the law line by line into **Lean 4**, a mathematical proof checker used by mathematicians and software-verification engineers.

Crucially, we kept **zero economic assumptions inside the legal code**. Lean knows nothing about business profits, worker preferences, or GDP. It simply checks what the written statutes logically imply when all 663 articles run together at once.

Then we took the bugs our code caught straight to **Ecuador's official 2006–2026 government registries**—301,643 worker interviews (ENEMDU 2026) and 15.4 million annual company tax-and-payroll records (REEM 2006–2025, tracking 93,206 companies year after year)—to see whether real businesses and workers react, and to calculate the exact dollar bill.

Here is what we found.

---

## One Example Before Anything Else: The "+50%" Overtime Penalty That Costs *Less* Than Hiring

Suppose a company in Ecuador in 2026 needs 160 extra hours of work per month at the legal minimum wage (**$482/month**). It has two completely legal choices:

1. **Hire one new full-time worker:** Counting base pay ($482), mandatory 13th salary ($40.17), mandatory 14th salary ($40.17), employer social security (11.15% = $53.74), paid vacation accrual ($20.08), and the Year-2 reserve fund (8.33% = $40.16), the full legal employer cost is **$676.29 per month** (**$8,115 per year**).
2. **Pay existing employees "+50% penalty" daytime overtime instead:** Ecuador's Labor Code (Art. 55) calculates the hourly wage by dividing monthly pay by **240 hours** (30 calendar days × 8 hours—counting weekends as if they were worked). Multiply by the "+50%" penalty and `1.5 ÷ 240` simplifies to **`1 ÷ 160`**—the exact straight-time rate for a 160-hour work month! Worse still, overtime triggers **$0** in extra 14th salary (Art. 113). Total legal cost for 160 hours of "+50%" overtime: **$636.13 per month**—**$40.16/month cheaper** than hiring, and **$514/year cheaper** over an entire working year.

```lean
-- Verbatim compiling code from EcuadorLaborLaw/ModelFreeInefficiencies.lean:
def overtimeDaytimeBasePay (monthlyWage : Cents) (hours : Nat) : Cents :=
  (monthlyWage * 3 * hours) / 480   -- (w / 240) * 1.5 * hours = w * hours / 160!

theorem art55_160h_overtime_equals_base_monthly_wage (w : Cents) :
    overtimeDaytimeBasePay w 160 = w := by ... -- verified with 0 sorry!
```

You do not need an economic model—or a political ideology—to see that this rule is broken. A statutory penalty intended to discourage overwork and encourage hiring mathematically subsidizes overwork and penalizes hiring.

---

## Why Use Lean 4 If the Arithmetic Is So Simple? **Detection at Scale**

Any smart lawyer immediately asks: *"Once you show me `1.5 ÷ 240 = 1 ÷ 160`, I can check it on a napkin. Why formalize 663 articles in Lean 4?"*

Because once a bug is found, explaining it takes three lines. **Finding every bug across 663 interacting articles without cherry-picking is where human prose reading fails.**

By translating **every single article of the May 18, 2026 *Código del Trabajo*** into one machine-checked codebase (`17,079` lines, `371` executable rules, **`290` kernel-checked theorems**, `0 sorry`, [verified live on GitHub Actions](https://github.com/vaguiarl/ecu_lean-law)), we scanned the *entire* law at scale and mapped every statutory defect into **five high-level categories**:

- **1. Incentive-Reversing Formulas & Benefit Cliffs (Primary Cost Focus):** The 240h overtime discount (−$514/yr vs. hiring); the regressive 40.3% entry payroll wedge created by the flat $482 14th salary; the 60-day $1,687 unemployment insurance cliff; 89-day probation churning (strictly cheaper than keeping one worker under every legal contract); a retroactive 3,125% late-career raise tax on severance; and an archaic 1938 mortality table in employer pensions (*jubilación patronal*).
- **2. 26 Raw Headcount-Not-Hours Cliffs Across the Code (Primary Cost Focus):** Counting *bodies* rather than full-time equivalent hours creates a **triple-stacked wall at exactly 25 workers**: Art. 42(33) (4% disability quota, $4,820/month fine), a **brand-new May 14, 2025 law (Art. 42.3)** mandating workers over age 40, and Art. 430 (mandatory on-site infirmary). Employing 25 part-time workers at 8h/week (just 5 full-time equivalents, $2,410 payroll) triggers a **$4,820/month fine—200% of payroll**—while 24 full-time workers ($11,568 payroll) pay **$0**. Splitting one company of 25 into 24 + 1 legally drops the obligation to **$0**.
- **3. Impossible Compliance & Non-Monotonic Rules:** Our full-code scan caught bugs nobody looking selectively noticed:
  - **May 14, 2025 Art. 42.3 contradicts itself across two consecutive paragraphs:** Paragraph 1 mandates 1 worker over age 40 at 25 workers and **1%** above 25 (giving 1 worker at 100), while Paragraph 2 says the quota cannot be less than **4%** (4 workers at 100).
  - **Arts. 165 vs. 168 are mathematically impossible to obey simultaneously:** Industrial firms with 5–9 workers must employ at least 1 apprentice under Art. 165, while Art. 168 caps apprentices at 10% (which rounds to **0**).
  - **Arts. 233 vs. 248 (collective bargaining):** Negotiating a 13-month dismissal clause instead of 12 months *cuts* total revision payout from **24 months down to 13 months**.
  - **Art. 438 (workplace disability table):** *Better* visual acuity (`0.6`) receives a *higher* disability indemnity (`15%`) than *worse* acuity (`0.5` → `10%`), while exact age 40 is undefined (just like Art. 139 forgets women aged 19–20 and Art. 369 leaves Day 730 unaddressed).
- **4. Archaic $1–$80 Fines & a 48× Hidden Penalty Trap (`10` Frozen Nominal Articles):** Intentional corporate profit-sharing fraud carries a max statutory fine of **$80** (Art. 107); refusing accounting inspection is **$1–$4** (Art. 128); inspector overreach is **$4** (Art. 547). Meanwhile, literal Art. 628 prints a **$200** ceiling even though *Mandato Constituyente No. 8* raised it **48× higher to $9,640** (20 × SBU).
- **5. Structural Legal Decay & Constitutional Conflicts:** Ministerial Agreement MDT-2026-059 conflicts directly with higher-ranking Arts. 47 & 55 CT under Art. 425 CRE; live **Art. 148** still sanctions repealed **Art. 146** (2006) and live **Art. 180** still remits to repealed **Art. 181** (2015); Arts. 152.2 and 155.2 enact the exact same 30-day adoption leave twice; and **Arts. 486 & 539 still divide Ecuador into 22 provinces**, omitting Santo Domingo de los Tsáchilas and Santa Elena nearly twenty years after they were created in 2007.

You can search and inspect every single one of those 663 articles yourself in our **[Live Online Lean 4 Explorer](https://vaguiarl.github.io/ecu_lean-law/)**.

---

## Focusing on What Costs Real Money: Do Firms and Workers Actually React?

Not all legal bugs carry the same economic weight. A forgotten province name is embarrassing legislative clutter; **formula inversions and headcount walls distort jobs, wages, and growth for millions of people every day**. So in the empirical core of the paper, we focus strictly on testing and pricing the **main economic inefficiencies** using INEC's official 2006–2026 microdata.

### 1. Overtime Everywhere, Formal Part-Time Almost Nowhere

Across all 11 monthly waves of ENEMDU 2026, **23% of formal private employees (305,881 workers)** habitually work more than 40 hours/week—more than **six times** the rate among government employees (3.7%). Even among formal workers explicitly reporting **paid overtime**, average hourly pay stays completely flat (−0.3%/hour, rejecting a genuine +50% premium by 6.6 standard errors). Worse, **91%** of formal workers working over 40 hours report it simply as unpaid *"normal schedule"*.

![Overtime Overuse and Flat Hourly Pay Above 40 Hours (ENEMDU 2026)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig1_overtime_240h_paradox.png)

The mirror image is the **virtual extinction of formal part-time work**. Because headcount rules penalize part-timers, only **2.9%** of formal private workers work ≤30 hours/week, compared to **27.9%** of informal workers (**309,666 people—55% of them women**). Inside large companies (100+ employees), formal overtime outnumbers formal part-time work by **15 to 1**.

### 2. The 25-Worker Wall: Missing Corporations, Shell Splitting, and 20-Year Company Behavior

Across **15.4 million company tax-and-payroll records (REEM 2006–2025)**, active for-profit corporations in 2025 plunge **−22.9% in a single step** from **336 companies with 24 workers** to **259 companies with 25 workers**—while unaudited cutoffs (30 workers) and fake cutoffs (18, 38, 62 workers) show **exact zero distortion**.

![Missing Companies at Audited Headcount Thresholds vs. Zero Effect at Placebos (REEM 2012–2025)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig5_reem2025_bunching_n25.png)

Two decades of data seal causation: from **2006 to 2009** (before the 4% quota took full effect in 2010), the missing-company hole at 25–28 workers was **dead zero**. Starting in **2010**, it jumped positive in **all 16 consecutive years through 2025** (1-in-65,536 odds by chance). Right at 24→25, the share of businesses organized as formal corporations drops discontinuously by **−4.9 percentage points**—direct proof of corporate splitting.

![20-Year Before-and-After Event Study and Corporate Splitting at 25 Workers](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig6_reem_event_study_2006_2025.png)

Tracking the **exact same 93,206 companies year after year** (472,867 annual transitions) reveals *how* firms navigate the wall: at 24 workers, overall hiring drops **−2.8 percentage points** (−3.4 pp in corporations), and **88% of that drop comes strictly from canceled small hires (+1 to +3 people)**, whereas **big expansions (+5 or more workers)** that amortize the fixed cost show **zero slowdown (+0.16 pp, p = 0.74)**. The exact same bottleneck repeats at **49→50 workers** (−3.1 pp), appears inside the calendar year ahead of **Q3→Q4** audits (−2.3 pp), freezes even **booming firms** whose sales jumped ≥22%, and is **dead zero** across all four placebos (including government entities at 25 workers).

![Longitudinal Proof: Firms at 24 Workers Cancel Small Hires While Continuing Big Jumps](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig8_reem_longitudinal_dynamics.png)

### 3. The $482 Entry Wall & The 60-Day Unemployment Trap

In ENEMDU 2026, full-time gross cash wages spike dramatically at exact **$482** (`25` workers at $481 → **`4,578`** at $482 → `60` at $483), with social-security formality jumping **+51 percentage points**. Yet **273,426 full-time informal workers (38% of all full-time informal employees) already earn between $482 and $676.29**—already meeting the legal minimum wage, yet locked out of IESS solely by the regressive +40.3% non-wage wedge.

![SBU $482 Bunching, Formality Jump, and the $482–$676.29 Exclusion Band](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig2_sbu482_rd_bunching.png)

And among unemployed workers who previously held private formal jobs, those **fired involuntarily** (eligible for the $1,687 solidary payout only after Day 60) surge in **Weeks 8–12** (**28.2%** vs. **18.7%** among ineligible voluntary quits—a controlled **+8.3 percentage-point** delay).

![IESS 60-Day Unemployment Insurance Cliff (ENEMDU 2026)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig4_ui_60day_cliff.png)

---

## The Punchline: What Ecuador Saves If We Fix These Bugs Tomorrow

The most remarkable legal finding from encoding Ecuador's 2008 Constitution directly inside Lean 4 is this: **fixing all five of these quantified bugs requires ZERO Constitutional Amendment**—only clean Ordinary Law (Labor Code) and Organic Law (Social Security / Disability) fixes, all strictly pro-worker or net-pay-neutral under Article 326 CRE.

Separating accounts strictly so **zero dollars are double-counted** (measured against Ecuador's $130.32 billion 2025 GDP):

![Aggregate Economic, Fiscal, and Employment Cost of Ecuador's Statutory Bugs (2025–2026)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig7_macro_cost_breakdown.png)

- **Real Economic Output Recovered (True Waste Eliminated):** **$436M – $1,073M per year** (**0.33% – 0.82% of GDP**; strict local micro floor **$321M – $573M/year**). Over 10 years at a 5% real discount rate, that is **$3.4 billion to $8.3 billion in net present value**—roughly an entire IMF program created purely by fixing drafting bugs, with zero debt.
- **Direct Social-Security (IESS) Cash Recovery:** **$253M – $598M per year** (**0.19% – 0.46% of GDP**) in leaking 20.6% payroll contributions—a major direct lifeline for Ecuador's IESS pension and health system.
- **Formal Jobs Unlocked:** **92,000 – 181,000** brand-new or unblocked formal jobs (including **61,000 – 124,000 formal part-time jobs**, more than half for women), **plus** up to **273,400** already-employed full-time informal workers earning ≥$482 brought into social security.
- **Immediate Worker Paycheck Gain *(Transfer, NOT added to GDP)*:** Fixing the 240-hour overtime divisor (`240 → 173.33`) and enforcing paid overtime returns **$231M – $810M per year** directly to formal workers' paychecks.
- **And This Is a Strict Lower Bound:** These totals price only **5 of the 11** major bugs—leaving out *jubilación patronal* (Art. 216), late-career severance compression (Art. 95/188), and probation churning (Art. 15).

---

## Open Science: Audit Every Single Article Yourself

We built `ecu_lean-law` so lawyers, economists, judges, and lawmakers don't have to take our word for a single theorem or dollar figure. Every article, proof, econometric script, and step-by-step formalization manual (Appendix A of the paper) is open under an MIT License:

- **Live Online Lean 4 Explorer (All 663 Articles, English / Español):** https://vaguiarl.github.io/ecu_lean-law/
- **GitHub Repository (Lean 4 Code, CI Verification & INEC Replication Scripts):** https://github.com/vaguiarl/ecu_lean-law
- **Download Full 24-Page Working Paper (.docx):** https://github.com/vaguiarl/ecu_lean-law/raw/main/paper/Debugging_Labor_Laws_Ecuador_2026_Working_Paper.docx

Lawyers audit whether our translation of each article matches courtroom reality; Lean 4 guarantees zero hidden logical flaws across all 663 articles; and administrative data tells the country what each bug actually costs. That is how we move labor reform from endless ideological trench warfare to **debugging the law**.
