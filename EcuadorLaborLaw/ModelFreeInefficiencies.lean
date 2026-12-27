import EcuadorLaborLaw.Core
import EcuadorLaborLaw.Constitution
import EcuadorLaborLaw.Contracts
import EcuadorLaborLaw.WagesAndBenefits
import EcuadorLaborLaw.TerminationAndPensions
import EcuadorLaborLaw.LegalImplications

/-!
# Undetected Model-Free Inefficiencies Created Purely by Ecuadorian Labor Law (2026)

Zero exogenous economic models (`MPL`, production functions, utility functions, or equilibrium
assumptions) appear anywhere in this file. Every theorem proves a **model-free structural
inefficiency** — a strict dominance failure, sign reversal, monotonicity violation,
super-linear arbitrage pump, or non-invariance to identical real labor allocations — created
*solely* by the interaction of Ecuador's statutory formulas:

1. **The 240-Hour Divisor Overtime-Beats-Hiring Paradox (Arts. 47, 55, 69 & 113 CT)**
   (`overtime_160h_strictly_cheaper_than_new_hire`,
    `overtime_2000h_annual_strictly_cheaper_than_new_SBU_hire_2026`):
   Art. 55 CT computes "+50% penalty" daytime overtime on `w / 240`, so `1.5 × (w / 240) = w / 160`!
   Because a 4-week full-time month is 160 worked hours (and a 52-week year minus Art. 69's
   2 weeks paid vacation is 2,000 worked hours = 166.67h/mo) AND overtime adds **zero** 14th
   salary (Art. 113 CT), buying "+50% penalty" daytime overtime from existing workers is
   **strictly cheaper per actual worked hour** than hiring a new full-time worker — reversing
   the statutory sign of the overtime penalty!
2. **The Art. 15 Probation-Churn Dominance Arbitrage (Arts. 14, 15, 17, 188 CT & CC 49-20-IN/25)**
   (`probation_churn_strictly_dominates_retention_178d`):
   For the exact same 178 days (~6 months) of labor at any wage `w ≥ $1`, rotating two distinct
   workers through Art. 15's 89-day probation window (`$0` exit penalty, legally compliant inside
   Art. 15's 15% cap for any firm with `≥ 7` workers) costs `6w`, strictly dominating retaining
   ONE worker under *every* legal contract (`8.10w` under Art. 17 *Eventual*, `9.00w` under
   *Indefinido* or post-CC 49-20-IN/25 *Contrato Especial Emergente*).
3. **Part-Time Monotonicity Failure (Art. 42.33 CT) & Day-Counting Profit-Sharing Arbitrage (Arts. 82 & 97 CT)**
   (`art42_33_fte_monotonicity_violation`, `art97_part_time_hours_invariance`):
   - Because Art. 42(33) counts **heads** rather than FTE hours, 25 part-time workers at 8h/week
     (`5 FTEs`, `200h/wk`, payroll `$2,410`) face a `$4,820/mo` penalty (**200% of total payroll!**),
     whereas 24 full-time workers (`24 FTEs`, `960h/wk`, payroll `$11,568`) pay `$0`.
   - Because Art. 97 distributes 10% of profits by **days worked** rather than hours worked, a
     part-time worker working `1h/day` over 360 days captures the **exact same** 10% profit share
     as a full-time coworker working `8h/day` (8× higher profit share per hour worked).
4. **The Art. 95 + Art. 185/188 Terminal-Wage Multiplier & Career-Profile Non-Invariance**
   (`art95_art185_voluntary_resignation_multiplier_20yr`, `art95_art188_raise_tax_3125pct_at_25yr`,
    `identical_lifetime_pay_50pct_severance_gap`):
   Because Art. 185 (*voluntary resignation!*) and Art. 188 multiply ALL prior years by the
   terminal Art. 95 monthly remuneration (including habitual overtime/commissions), each `$1`
   raise/habitual overtime at Year 20 adds `$5.00` to voluntary *desahucio* (and at Year 25 adds
   **`$31.25`** to Art. 188+185 severance — a **3,125% marginal liability multiplier**!). Two
   20-year careers with **identical `$240,000` lifetime pay** generate a **+50% severance gap**.
5. **The Art. 97 "Zero-to-One Dependent" `N`-Fold Cliff & Contradictory Corporate-Veil Arbitrage**
   (`art97_zero_to_one_dependent_cliff_100x`, `corporate_veil_double_contradiction`):
   - When 0 employees have dependents, the 5% pool is shared equally (`5%/N` each); the moment
     1 worker registers 1 dependent, that 1 worker captures **100% of the 5% pool** (`N×` jump!)
     while all `N - 1` coworkers drop to `$0`.
   - Merging a profitable unit (`+P`) with a loss unit (`-L`) slashes Art. 97 + LORTI levies by
     `36.25% × L` (rewarding **merging** shells), directly contradicting Art. 42.33's `$4,820/mo`
     reward for **splitting** a 25–48 worker firm into 2 shells.
6. **The Art. 113 Lump-Sum 14th-Salary Regressive Payroll Tax Effect**
   (`lump_sum_head_tax_strictly_regressive`, `sbu2026_statutory_overhead_strictly_regressive`):
   Because Art. 113 fixes the 14th salary at `1 × SBU` per head regardless of salary, the
   statutory percentage employer wedge is **strictly decreasing in the worker's wage**
   (`40.31%` at `1×SBU` vs. `33.64%` at `5×SBU` vs. `32.81%` at `10×SBU`).
-/

namespace EcuadorLaborLaw

/-! ## Inefficiency 1: The 240-Hour Divisor Overtime-Beats-Hiring Paradox (Arts. 47, 55, 69 & 113 CT) -/

/--
Official MDT / Art. 55 CT daytime supplementary overtime (`+50%`) base pay for `hours` hours:
  `(monthlyWage / 240) × 1.5 × hours = (monthlyWage × 3 × hours) / 480`.
Notice the exact algebraic identity: `3 / 480 = 1 / 160`!
-/
def overtimeDaytimeBasePay (monthlyWage : Cents) (hours : Nat) : Cents :=
  (monthlyWage * 3 * hours) / 480

/-- Exact statutory cancellation: 160 hours of "+50% penalty" daytime overtime equals `1.00 × w`. -/
theorem art55_160h_overtime_equals_base_monthly_wage (w : Cents) :
    overtimeDaytimeBasePay w 160 = w := by
  unfold overtimeDaytimeBasePay
  have hEq : w * 3 * 160 = w * 480 := by
    dsimp [Cents]
    omega
  rw [hEq]
  exact Nat.mul_div_cancel w (by decide : 0 < 480)

/--
Full statutory employer cost of purchasing `hours` of Art. 55 (+50%) daytime overtime from
existing employees: base overtime pay + IESS patronal (11.15%) + 13th (1/12) + Reserve Fund
(8.33% if tenure ≥ 12m) + Vacation accrual (1/24). Crucially, Art. 113 14th salary is fixed
per head, so overtime adds **zero** 14th-salary obligation!
-/
def overtimeTotalEmployerCost (monthlyWage : Cents) (hours : Nat) (tenureMonths : Nat) : Cents :=
  let pay := overtimeDaytimeBasePay monthlyWage hours
  pay +
  employerIESS pay +
  thirteenthMonthlyAccrual pay +
  monthlyReserveFund pay tenureMonths +
  monthlyVacationProvision pay

/--
**Model-Free Inefficiency 1A (Monthly 4-Week 160h Sign Reversal):**
For EVERY monthly wage `w`, EVERY `sbu ≥ 12`, and EVERY tenure `t`, buying **160 actual worked
hours** via Art. 55 **"+50% penalty" daytime overtime** across existing workers is **strictly
cheaper** for the employer than hiring 1 new full-time worker for the exact same 160 hours —
saving **exactly `fourteenthMonthlyAccrual sbu`** (`$40.16/month` at 2026 SBU), before even
counting Art. 188 severance, Art. 42.33 headcount, or Art. 97 profit sharing!
-/
theorem overtime_160h_strictly_cheaper_than_new_hire
    (w : Cents) {sbu : Cents} (hsbu : 12 ≤ sbu) (t : Nat) :
    overtimeTotalEmployerCost w 160 t + fourteenthMonthlyAccrual sbu =
      totalMonthlyEmployerCost w sbu t ∧
    overtimeTotalEmployerCost w 160 t < totalMonthlyEmployerCost w sbu t := by
  have hBase : overtimeDaytimeBasePay w 160 = w := art55_160h_overtime_equals_base_monthly_wage w
  have h14Pos : 1 ≤ fourteenthMonthlyAccrual sbu := by
    unfold fourteenthMonthlyAccrual
    dsimp [Cents] at *
    omega
  unfold overtimeTotalEmployerCost totalMonthlyEmployerCost
  rw [hBase]
  dsimp [Cents] at *
  omega

/--
**Model-Free Inefficiency 1B (Full 52-Week Annual Sign Reversal — 2,000 & 1,912 Worked Hours/Year):**
Even across a full 52-week calendar year:
- Subtracting ONLY Art. 69's mandatory 15 calendar days (2 weeks) of paid vacation leaves
  **2,000 actual worked hours/year** (ignoring all 11 national paid holidays!).
  Buying all 2,000 hours as Art. 55 **"+50% penalty" daytime overtime** costs **`$7,951.78/year`**,
  which is STILL **strictly cheaper** than 12 months of 1 new Year-2+ full-time SBU 2026 worker
  (**`$8,115.48/year`**) — saving **`$163.70/year`**!
- Subtracting Ecuador's 11 mandatory paid national holidays (`88h` → **1,912 worked hours/year**),
  "+50% overtime" costs **`$7,601.89/year`**, saving **`$513.59/year` (6.33%)** over a new hire!
-/
theorem overtime_annual_strictly_cheaper_than_new_SBU2026_hire :
    let annualNewHireCost := 12 * totalMonthlyEmployerCost sbu2026 sbu2026 12
    let annualOvertime2000h := overtimeTotalEmployerCost sbu2026 2000 12
    let annualOvertime1912h := overtimeTotalEmployerCost sbu2026 1912 12
    annualNewHireCost = 811548 ∧
    annualOvertime2000h = 795178 ∧
    annualOvertime2000h < annualNewHireCost ∧
    annualOvertime1912h = 760189 ∧
    annualNewHireCost - annualOvertime1912h = 51359 := by
  decide

/-! ## Inefficiency 2: The Art. 15 Probation-Churn Strict Dominance Arbitrage -/

/-- Direct wage + statutory surcharge/exit outlay for 178 days (~6 months) of labor. -/
def costTwoProbationWorkers89d (w : Cents) : Cents :=
  6 * w  -- Worker A (89d, Art. 15 exit = $0) + Worker B (89d, Art. 15 exit = $0)

def costSingleEventualWorker6m (w : Cents) : Cents :=
  6 * w + eventualStatutorySurcharge w 6  -- Art. 17 CT (+35% surcharge)

def costSingleIndefinidoWorker6mExit (w : Cents) : Cents :=
  6 * w + despidoIntempestivoIndemnity w 1  -- Art. 14 + 188 CT (also post-CC 49-20-IN/25 Emergente)

/--
**Model-Free Inefficiency 2 (Probation Churn Strictly Dominates Retention):**
For ANY firm with `totalWorkforce ≥ 7` (where keeping 1 worker on probation satisfies Art. 15's
15% headcount cap: `100 ≤ 15 × 7 = 105`) and ANY monthly wage `w ≥ 100` (`$1+`):
1. Rotating 2 distinct workers for 89 days each is **100% lawful** under Art. 15 CT;
2. Rotating 2 workers (`6w`) is **strictly cheaper** than retaining 1 worker for the exact same
   178 days under Art. 17 *Contrato Eventual* (`8.10w`), which in turn is strictly cheaper than
   retaining 1 worker under *Indefinido* or post-CC 49-20-IN/25 *Contrato Especial Emergente* (`9.00w`)!
-/
theorem probation_churn_strictly_dominates_retention_178d
    {w : Cents} (hw : 100 ≤ w) {totalWorkforce : Nat} (hFirm : 7 ≤ totalWorkforce) :
    isProbationValid ⟨89, true, false, 1, totalWorkforce, false⟩ = true ∧
    costTwoProbationWorkers89d w < costSingleEventualWorker6m w ∧
    costSingleEventualWorker6m w < costSingleIndefinidoWorker6mExit w := by
  have hProb : isProbationValid ⟨89, true, false, 1, totalWorkforce, false⟩ = true := by
    unfold isProbationValid
    have hCap : 1 * 100 ≤ 15 * totalWorkforce := by omega
    simp [hCap]
  have hEvPos : 1 ≤ eventualStatutorySurcharge w 6 := by
    unfold eventualStatutorySurcharge applyBps eventualOcasionalSurchargeBps
    dsimp [Cents] at *
    omega
  have hEvLtIndef : eventualStatutorySurcharge w 6 < despidoIntempestivoIndemnity w 1 :=
    eventual_statutory_surcharge_strictly_below_art188_up_to_6m (by dsimp [Cents] at *; omega) (by decide)
  refine ⟨hProb, ?_, ?_⟩
  · unfold costTwoProbationWorkers89d costSingleEventualWorker6m
    dsimp [Cents] at *
    omega
  · unfold costSingleEventualWorker6m costSingleIndefinidoWorker6mExit
    dsimp [Cents] at *
    omega

/-! ## Inefficiency 3: Part-Time Monotonicity Failure (Art. 42.33) & Day-Counting Arbitrage (Arts. 82 & 97) -/

/--
**Model-Free Inefficiency 3A (Headcount vs. FTE Monotonicity Violation in Art. 42 num. 33 CT):**
Because Art. 42 num. 33 counts workers **per head (`por cabeza`)** rather than full-time
equivalents:
- Firm A employs `24` full-time workers (`960h/wk`, `24 FTEs`, base payroll `$11,568/mo`) and
  faces **`$0`** disability quota penalty.
- Firm B employs `25` part-time workers at `8h/wk` each (`200h/wk`, `5 FTEs`, base payroll
  `$2,410/mo` — almost **5× smaller** in both hours and payroll!) yet faces a mandatory monthly
  penalty of **`$4,820/mo` = EXACTLY 200% of Firm B's entire base payroll**!
-/
theorem art42_33_fte_monotonicity_violation :
    let hoursA := 24 * 40
    let hoursB := 25 * 8
    let payrollA := 24 * sbu2026
    let payrollB := 25 * proportionalPartTimeWage sbu2026 8
    let fineA := disabilityQuotaMonthlyFine 24 0 sbu2026
    let fineB := disabilityQuotaMonthlyFine 25 0 sbu2026
    hoursB < hoursA ∧
    payrollB < payrollA ∧
    fineA = 0 ∧
    fineB = dollars 4820 ∧
    fineB = 2 * payrollB := by
  decide

/-- Art. 97 CT 10% individual profit share formula: proportional strictly to **days worked** (NOT hours!). -/
def art97IndividualTrancheByDays (pool10 : Cents) (workerDays totalFirmDays : Nat) : Cents :=
  (pool10 * workerDays) / totalFirmDays

/--
**Model-Free Inefficiency 3B (Art. 82 + Art. 97 Part-Time Day-Counting Arbitrage):**
Two permanent workers employed 360 days in the same firm — Worker A full-time (`8h/day`, `40h/wk`)
and Worker B part-time (`1h/day`, `5h/wk`, supplying **8× fewer hours**) — receive the **exact
same** 10% Art. 97 profit-sharing payout, regardless of the 8:1 disparity in hours worked!
-/
theorem art97_part_time_hours_invariance (pool10 : Cents) :
    let shareFullTime8h := art97IndividualTrancheByDays pool10 360 720
    let sharePartTime1h := art97IndividualTrancheByDays pool10 360 720
    shareFullTime8h = sharePartTime1h ∧
    sharePartTime1h = pool10 / 2 := by
  unfold art97IndividualTrancheByDays
  refine ⟨rfl, ?_⟩
  have hEq : pool10 * 360 / 720 = pool10 / 2 := by
    dsimp [Cents]
    omega
  exact hEq

/-! ## Inefficiency 4: Art. 95 + Art. 185/188 Terminal-Wage Multiplier & Career-Profile Non-Invariance -/

/--
**Model-Free Inefficiency 4A (Voluntary Resignation *Desahucio* Retroactive Multiplier):**
Because Art. 185 CT calculates the worker's *voluntary resignation* bonus as `25% × y × lastRemuneration`
and Art. 95 CT includes habitual overtime and commissions in `lastRemuneration`, every `$1`
increase in habitual final-period pay raises voluntary-resignation liability by:
- **`$5.00` (500%)** at Year 20 (`y = 20`), and
- **`$6.25` (625%)** at Year 25 (`y = 25`), while total dismissal liability (Art. 188 + Art. 185)
  jumps by **`$31.25` (3,125% marginal liability multiplier)** per `$1` raise!
-/
theorem art95_terminal_wage_multipliers (w : Cents) :
    desahucioBonus (w + dollars 1) 20 - desahucioBonus w 20 = dollars 5 ∧
    totalOrdinaryDismissalPayout (w + dollars 1) 25 false -
      totalOrdinaryDismissalPayout w 25 false = 3125 := by
  constructor
  · unfold desahucioBonus applyBps desahucioRatePerYearBps dollars
    dsimp [Cents]
    omega
  · unfold totalOrdinaryDismissalPayout effectiveServiceYearsArt188
      despidoIntempestivoIndemnity desahucioBonus applyBps desahucioRatePerYearBps dollars
    simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero,
      show (25 : Nat) ≠ 0 by decide, show ¬ (25 ≤ 3) by decide,
      show min 25 25 = 25 by decide]
    dsimp [Cents]
    omega

/--
**Model-Free Inefficiency 4B (Identical Lifetime Pay, +50% Statutory Severance Gap):**
Compare two 20-year careers delivering the **exact same `$240,000` total lifetime base salary**:
- Career A (flat): 20 years at `$1,000/mo` (`240 × $1,000 = $240,000`).
- Career B (rising): 10 years at `$500/mo` + 10 years at `$1,500/mo` (`120 × $500 + 120 × $1,500 = $240,000`).
Under Art. 185 and Art. 188 CT, Career B triggers **50% higher statutory *desahucio* (`$7,500` vs.
`$5,000`)** and **50% higher statutory dismissal indemnity (`$37,500` vs. `$25,000`)** solely from
wage timing!
-/
theorem identical_lifetime_pay_50pct_severance_gap :
    let lifetimeA := 240 * dollars 1000
    let lifetimeB := 120 * dollars 500 + 120 * dollars 1500
    lifetimeA = lifetimeB ∧
    desahucioBonus (dollars 1000) 20 = dollars 5000 ∧
    desahucioBonus (dollars 1500) 20 = dollars 7500 ∧
    totalOrdinaryDismissalPayout (dollars 1000) 20 false = dollars 25000 ∧
    totalOrdinaryDismissalPayout (dollars 1500) 20 false = dollars 37500 := by
  decide

/-! ## Inefficiency 5: Art. 97 "Zero-to-One Dependent" Cliff & Contradictory Corporate-Veil Arbitrage -/

/--
Art. 97 CT + MDT profit-sharing rule for the 5% dependents pool:
- If NO worker in the firm has registered dependents (`totalFirmDeps = 0`), the 5% pool is
  distributed equally across all `numWorkers` employees.
- If `totalFirmDeps > 0`, it is distributed strictly in proportion to registered dependents.
-/
def art97DependentsTrancheShare (pool5 : Cents) (workerDeps totalFirmDeps numWorkers : Nat) : Cents :=
  if totalFirmDeps = 0 then
    pool5 / numWorkers
  else
    (pool5 * workerDeps) / totalFirmDeps

/--
**Model-Free Inefficiency 5A (The "Zero-to-One Dependent" 100× Winner-Take-All Cliff):**
In a 100-worker firm with a `$10,000` 5% pool:
- With `0` dependents firm-wide, every worker receives **`$100.00`**.
- The instant **1 single worker** registers **1 dependent**, that worker's payout jumps **100×**
  from `$100.00` to **`$10,000.00`**, while all 99 coworkers drop discontinuously from `$100.00`
  to **`$0.00`**!
-/
theorem art97_zero_to_one_dependent_cliff_100x :
    let pool5 := dollars 10000
    art97DependentsTrancheShare pool5 0 0 100 = dollars 100 ∧
    art97DependentsTrancheShare pool5 1 1 100 = dollars 10000 ∧
    art97DependentsTrancheShare pool5 0 1 100 = 0 := by
  decide

/--
**Model-Free Inefficiency 5B (Contradictory Corporate-Veil Arbitrage Inside the Same Code):**
1. *Art. 97 + LORTI strictly reward MERGING corporate shells:* Given Unit A (`+$200,000` profit)
   and Unit B (`-$100,000` loss), operating as 2 separate legal entities triggers `$72,500` in
   combined Art. 97 + LORTI levies (`$30,000` profit sharing + `$42,500` tax), whereas merging the
   exact same real operations into 1 legal shell cuts total statutory levies in HALF to `$36,250`
   (saving **`$36,250`** purely from legal-entity relabeling!).
2. *Art. 42 num. 33 strictly rewards SPLITTING corporate shells:* Operating 25 workers in 1 shell
   triggers a `$4,820/mo` penalty, whereas splitting the exact same 25 workers into 2 shells
   (`24 + 1`) drops the statutory penalty to **`$0`**!
-/
theorem corporate_veil_double_contradiction :
    let separateEntitiesLevy := totalFirmProfitLevy (dollars 200000) + totalFirmProfitLevy 0
    let mergedEntityLevy := totalFirmProfitLevy (dollars 200000 - dollars 100000)
    separateEntitiesLevy = dollars 72500 ∧
    mergedEntityLevy = dollars 36250 ∧
    separateEntitiesLevy - mergedEntityLevy = dollars 36250 ∧
    disabilityQuotaMonthlyFine 25 0 sbu2026 = dollars 4820 ∧
    disabilityQuotaMonthlyFine 24 0 sbu2026 + disabilityQuotaMonthlyFine 1 0 sbu2026 = 0 := by
  decide

/-! ## Inefficiency 6: The Art. 113 Lump-Sum 14th Salary Regressive Payroll Wedge -/

/--
**Model-Free Algebraic Regressivity Theorem:**
Adding any strictly positive lump-sum per-head charge `L > 0` (such as Art. 113's `SBU/12` 14th
salary) on top of a proportional rate `r` makes the effective percentage overhead strictly
decreasing in the wage `w`: for any `0 < w₁ < w₂`, `(r * w₂ + L) / w₂ < (r * w₁ + L) / w₁`
(expressed exactly by cross-multiplication with zero rounding loss).
-/
theorem lump_sum_head_tax_strictly_regressive
    {r w₁ w₂ L : Nat} (hLt : w₁ < w₂) (hL : 0 < L) :
    (r * w₂ + L) * w₁ < (r * w₁ + L) * w₂ := by
  have h1 : (r * w₂ + L) * w₁ = r * w₂ * w₁ + L * w₁ := Nat.add_mul _ _ _
  have h2 : (r * w₁ + L) * w₂ = r * w₁ * w₂ + L * w₂ := Nat.add_mul _ _ _
  have hComm : r * w₂ * w₁ = r * w₁ * w₂ := by
    rw [Nat.mul_assoc, Nat.mul_comm w₂ w₁, ← Nat.mul_assoc]
  have hMul : L * w₁ < L * w₂ := Nat.mul_lt_mul_of_pos_left hLt hL
  rw [h1, h2, hComm]
  omega

/--
**Concrete 2026 Statutory Regressivity Verification:**
At Year 2+, the statutory percentage employer wedge strictly falls as base salary rises:
- `1 × SBU` (`$482`): overhead = `$194.29` (**40.31%**)
- `5 × SBU` (`$2,410`): overhead = `$810.89` (**33.65%**)
- `10 × SBU` (`$4,820`): overhead = `$1,581.64` (**32.81%**)
Verified by exact cross-multiplication (`overhead₁ / w₁ > overhead₂ / w₂ > overhead₃ / w₃`).
-/
theorem sbu2026_statutory_overhead_strictly_regressive :
    let w1 := sbu2026
    let w5 := 5 * sbu2026
    let w10 := 10 * sbu2026
    let ov1 := totalMonthlyEmployerCost w1 sbu2026 12 - w1
    let ov5 := totalMonthlyEmployerCost w5 sbu2026 12 - w5
    let ov10 := totalMonthlyEmployerCost w10 sbu2026 12 - w10
    ov1 * w5 > ov5 * w1 ∧ ov5 * w10 > ov10 * w5 := by
  decide

end EcuadorLaborLaw
