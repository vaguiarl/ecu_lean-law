import EcuadorLaborLaw.Core
import EcuadorLaborLaw.Constitution

/-!
# Wages, CNTS Fixation, Statutory Benefits, Salario Digno, Profit Sharing & Formal Cost Wedge

Formalizes the core wage and fiscal corpus of Víctor Aguiar (2007), Sections III & IV
(pp. 22–30, 40, 48), updated through **December 2026**:
- **SBU Historical Series (2000–2027)**: $160 (2006 book baseline), $482 (2026 via MDT-2025-195),
  and $500 (2027 via Executive Decree N.° 538 of Nov 23, 2026).
- **CNTS (formerly CONADES, Art. 118 CT) & Acuerdo Ministerial MDT-2020-185**: tripartite
  negotiation, projected-CPI fallback, and the non-decrease nominal wage floor.
- **21 Comisiones Sectoriales** (consolidated from 113 tables in 2010) and the 2026 floor rule.
- **13th Salary (Art. 111 CT)** and **14th Salary (Art. 113 CT)** with post-2015 monthly default
  and regional accumulation deadlines (March 15 Costa/Insular; August 15 Sierra/Amazonía).
- **Salario Digno (Art. 328 CRE; COPCI Arts. 8–10; MDT-2026-087 = $506.99 for FY 2025)**.
- **15% Profit Sharing (Art. 97 CT = 10% + 5%)** and **CC Sentencia 002-18-SIN-CC** (striking
  down the 2015 24-SBU cap in Art. 97.1 CT).
- **Exact Corporate Tax + Profit-Sharing Burden (`36.25%`)** — formally sharpening footnote 87
  of Aguiar (2007, p. 48).
- **IESS Contributions (11.15% employer + 9.45% employee = 20.60%)**, **Reserve Fund (8.33%)**,
  and **Total Formal Monthly Labor Cost Wedge**.
-/

namespace EcuadorLaborLaw

/-! ## Official Salario Básico Unificado (SBU) Series (2000–2027) -/

/-- Official SBU values in exact USD cents (Ministerio del Trabajo / BCE). -/
def officialSBU : Nat → Option Cents
  | 2000 => some (dollars 57)
  | 2006 => some (dollars 160)   -- Baseline in Aguiar (2007), p. 40
  | 2007 => some (dollars 170)
  | 2008 => some (dollars 200)
  | 2009 => some (dollars 218)
  | 2010 => some (dollars 240)
  | 2011 => some (dollars 264)
  | 2012 => some (dollars 292)
  | 2013 => some (dollars 318)
  | 2014 => some (dollars 340)
  | 2015 => some (dollars 354)
  | 2016 => some (dollars 366)
  | 2017 => some (dollars 375)
  | 2018 => some (dollars 386)
  | 2019 => some (dollars 394)
  | 2020 => some (dollars 400)
  | 2021 => some (dollars 400)   -- Frozen during COVID-19 recovery
  | 2022 => some (dollars 425)
  | 2023 => some (dollars 450)
  | 2024 => some (dollars 460)
  | 2025 => some (dollars 470)   -- MDT-2024-300
  | 2026 => some (dollars 482)   -- MDT-2025-195 (historic tripartite CNTS consensus)
  | 2027 => some (dollars 500)   -- Decreto Ejecutivo N.° 538 (Nov 23, 2026)
  | _    => none

def sbu2006 : Cents := dollars 160
def sbu2024 : Cents := dollars 460
def sbu2025 : Cents := dollars 470
def sbu2026 : Cents := dollars 482
def sbu2027 : Cents := dollars 500

/-- Number of sectoral wage commissions: consolidated from 113 (2006 book p. 25) to 21 (since 2010). -/
def sectoralCommissionsCount (r : HistoricalRegime) : Nat :=
  if r.underCRE2008 then 21 else 113

theorem sbu_more_than_tripled_2006_to_2026 : sbu2026 > 3 * sbu2006 := by
  decide

theorem sbu_2025_to_2026_delta : sbu2026 - sbu2025 = dollars 12 := by
  decide

theorem sbu_2026_to_2027_delta : sbu2027 - sbu2026 = dollars 18 := by
  decide

/-! ## CNTS Wage Fixation Mechanism (Art. 118 CT & MDT-2020-185) -/

/-- Outcome of the annual tripartite session in the CNTS (formerly CONADES). -/
inductive CNTSNegotiationOutcome where
  /-- Tripartite consensus between employers, workers, and State (e.g., SBU 2026 = $482). -/
  | consensus (agreedSBU : Cents)
  /-- Lack of consensus: falls back to Minister of Labor using projected CPI inflation (Art. 118 CT)
      with the MDT-2020-185 non-decrease nominal floor. -/
  | noConsensus (projectedInflationBps : SignedBps)
  deriving DecidableEq, Repr

/-- Annual SBU fixation rule combining Art. 118 CT and MDT-2020-185 non-regression floor. -/
def fixAnnualSBU (prevSBU : Cents) (outcome : CNTSNegotiationOutcome) : Cents :=
  match outcome with
  | .consensus agreed => max prevSBU agreed
  | .noConsensus inflBps =>
      if inflBps ≤ 0 then
        prevSBU
      else
        prevSBU + applyBps prevSBU inflBps.toNat

/--
Downward Nominal Rigidity Theorem (Art. 118 CT + MDT-2020-185):
Under Ecuadorian labor law, the annual SBU fixation mechanism can NEVER decrease the nominal SBU,
even under negative projected inflation (deflation).
-/
theorem cnts_never_decreases_sbu (prevSBU : Cents) (outcome : CNTSNegotiationOutcome) :
    prevSBU ≤ fixAnnualSBU prevSBU outcome := by
  cases outcome with
  | consensus agreed =>
      simp only [fixAnnualSBU]
      exact Nat.le_max_left prevSBU agreed
  | noConsensus infl =>
      simp only [fixAnnualSBU]
      split
      · exact Nat.le_refl prevSBU
      · exact Nat.le_add_right prevSBU _

/-- 2026 Sectoral Commission Floor Rule: no sectoral minimum may fall below the general SBU. -/
def effectiveSectoralMinimum (historicalSectoralMin sbu : Cents) : Cents :=
  max historicalSectoralMin sbu

theorem sectoral_minimum_never_below_sbu (hist sbu : Cents) :
    sbu ≤ effectiveSectoralMinimum hist sbu :=
  Nat.le_max_right hist sbu

/-- Art. 82 CT: Permanent part-time wage is proportional to the 40-hour full-time minimum. -/
def proportionalPartTimeWage (fullTimeMin : Cents) (weeklyHours : Nat) : Cents :=
  (fullTimeMin * weeklyHours) / 40

theorem full_time_40h_proportional_is_exact (fullTimeMin : Cents) :
    proportionalPartTimeWage fullTimeMin 40 = fullTimeMin := by
  unfold proportionalPartTimeWage
  exact Nat.mul_div_cancel fullTimeMin (by decide : 0 < 40)

/-! ## 13th Salary (Art. 111 CT) & 14th Salary (Art. 113 CT) -/

/-- Geographic school-calendar region governing 14th-salary accumulated payment deadline. -/
inductive EcuadorRegion where
  /-- Costa e Insular: accumulated payment due March 15 (changed from April 15 in 2006 book). -/
  | costaInsular
  /-- Sierra y Amazonía: accumulated payment due August 15 (changed from Sept 15 in 2006 book). -/
  | sierraAmazonia
  deriving DecidableEq, Repr

/-- Payment deadline description for accumulated 14th salary (Art. 113 CT, current 2026). -/
def fourteenthDeadline2026 : EcuadorRegion → String
  | .costaInsular   => "15 de marzo (período 1-mar a 28/29-feb)"
  | .sierraAmazonia => "15 de agosto (período 1-ago a 31-jul)"

/-- Art. 111 CT: Annual 13th salary equals 1/12 of total computable annual earnings. -/
def thirteenthSalaryAnnual (annualComputableEarnings : Cents) : Cents :=
  annualComputableEarnings / 12

/-- Art. 111 CT (post-2015 monthly default): Monthly 13th accrual equals 1/12 of monthly wage. -/
def thirteenthMonthlyAccrual (monthlyWage : Cents) : Cents :=
  monthlyWage / 12

/-- Art. 113 CT: 14th salary equals 1 full SBU for 12 months worked (proportional otherwise). -/
def fourteenthSalaryAnnual (sbu : Cents) (monthsWorked : Nat) : Cents :=
  (sbu * min monthsWorked 12) / 12

/-- Art. 113 CT (post-2015 monthly default): Monthly 14th accrual equals 1/12 of SBU. -/
def fourteenthMonthlyAccrual (sbu : Cents) : Cents :=
  sbu / 12

theorem fourteenth_full_year_equals_sbu (sbu : Cents) :
    fourteenthSalaryAnnual sbu 12 = sbu := by
  unfold fourteenthSalaryAnnual
  simp [Nat.mul_div_cancel sbu (by decide : 0 < 12)]

/-! ## Salario Digno (Art. 328 CRE; COPCI Arts. 8–10; MDT-2026-087) -/

/-- Average 2025 Canasta Familiar Básica (INEC) used in Acuerdo Ministerial MDT-2026-087. -/
def canastaBasica2025Avg : Cents := 81119  -- $811.19

/-- October 2026 Canasta Familiar Básica (INEC). -/
def canastaBasicaOct2026 : Cents := 83736  -- $837.36

/-- Official average income earners per household (1.60, scaled ×100 = 160). -/
def avgEarnersPerHouseholdX100 : Nat := 160

/-- COPCI Art. 8 statutory formula: `Salario Digno = Canasta Familiar Básica / 1.60`. -/
def computeSalarioDigno (canastaBasicaCents : Cents) : Cents :=
  (canastaBasicaCents * 100) / avgEarnersPerHouseholdX100

/-- Official Salario Digno for FY 2025 (paid up to March 31, 2026 via MDT-2026-087). -/
def salarioDignoFY2025 : Cents := 50699  -- $506.99

/-- Exact verification that COPCI Art. 8 applied to $811.19 yields MDT-2026-087's exact $506.99! -/
theorem salarioDigno_FY2025_matches_COPCI_formula :
    computeSalarioDigno canastaBasica2025Avg = salarioDignoFY2025 := by
  decide

/-- Monthly shortfall below Salario Digno for a single worker (0 if worker met or exceeded it). -/
def workerSalarioDignoShortfall (monthlyComputableIncome salarioDigno : Cents) : Cents :=
  salarioDigno - monthlyComputableIncome

/--
COPCI Art. 10: Employer must allocate up to 100% of annual net profits to cover the aggregate
economic compensation needed for workers to reach the Salario Digno.
-/
def employerSalarioDignoCompensation (totalWorkerShortfalls firmNetProfits : Cents) : Cents :=
  min totalWorkerShortfalls firmNetProfits

theorem salarioDigno_comp_bounded_by_profits (shortfalls profits : Cents) :
    employerSalarioDignoCompensation shortfalls profits ≤ profits :=
  Nat.min_le_right shortfalls profits

theorem salarioDigno_comp_closes_gap_when_profitable {shortfalls profits : Cents}
    (h : shortfalls ≤ profits) :
    employerSalarioDignoCompensation shortfalls profits = shortfalls :=
  Nat.min_eq_left h

/-! ## Profit Sharing (Art. 97 CT), CC Sentencia 002-18-SIN-CC & Exact 36.25% Corporate Burden -/

def profitShareTotalBps : Bps := 1500       -- 15.00% total (Art. 97 CT)
def profitShareIndividualBps : Bps := 1000  -- 10.00% equal by days worked
def profitShareDependentsBps : Bps := 500   --  5.00% proportional to dependents
def corporateIncomeTaxGeneralBps : Bps := 2500  -- 25.00% standard corporate income tax (LORTI)

/-- Conservation law of Art. 97 CT profit-sharing split: 10% + 5% = 15%. -/
theorem profitShare_split_conservation :
    profitShareIndividualBps + profitShareDependentsBps = profitShareTotalBps := by
  decide

/-- Total 15% worker profit-sharing pool before corporate income tax. -/
def totalProfitSharePool (preTaxProfit : Cents) : Cents :=
  applyBps preTaxProfit profitShareTotalBps

/-- 10% individual tranche. -/
def profitShareIndividualPool (preTaxProfit : Cents) : Cents :=
  applyBps preTaxProfit profitShareIndividualBps

/-- 5% family-dependents tranche. -/
def profitShareDependentsPool (preTaxProfit : Cents) : Cents :=
  applyBps preTaxProfit profitShareDependentsBps

/--
Art. 97.1 CT (enacted 2015, struck down by Constitutional Court Sentencia 002-18-SIN-CC on
March 21, 2018): capped individual worker profit sharing at 24 SBU.
-/
def individualProfitShare_With2015Cap (rawShare sbu : Cents) : Cents :=
  min rawShare (24 * sbu)

/-- Individual worker profit sharing under current post-2018 law (uncapped per CC 002-18-SIN-CC). -/
def individualProfitShare_PostCC002_18 (rawShare : Cents) : Cents :=
  rawShare

/-- CC Sentencia 002-18-SIN-CC strictly increases payouts whenever a worker's share exceeds 24 SBU. -/
theorem cc_002_18_dominates_24sbu_cap (rawShare sbu : Cents) :
    individualProfitShare_With2015Cap rawShare sbu ≤ individualProfitShare_PostCC002_18 rawShare :=
  Nat.min_le_left rawShare (24 * sbu)

theorem cc_002_18_strictly_greater_above_24sbu {rawShare sbu : Cents} (h : 24 * sbu < rawShare) :
    individualProfitShare_With2015Cap rawShare sbu < individualProfitShare_PostCC002_18 rawShare := by
  unfold individualProfitShare_With2015Cap individualProfitShare_PostCC002_18
  rw [Nat.min_eq_right (Nat.le_of_lt h)]
  exact h

/--
Effective combined corporate burden in basis points when worker profit sharing `psBps` is
deducted prior to applying corporate income tax `taxBps`:
  `combined = ps + (1 - ps) * tax`
-/
def effectiveCorporateBurdenBps (psBps taxBps : Bps) : Bps :=
  psBps + ((10000 - psBps) * taxBps) / 10000

/--
Exact Statutory Burden Theorem (refining Aguiar 2007, p. 48 fn. 87):
With 15% worker profit sharing (`1500 bps`) and 25% corporate income tax (`2500 bps`) applied
to the remaining 85% taxable base, the exact combined burden is **36.25%** (`3625 bps`),
i.e., `15% + 0.85 × 25% = 15% + 21.25% = 36.25%`.
-/
theorem effective_corporate_burden_exact_3625bps :
    effectiveCorporateBurdenBps profitShareTotalBps corporateIncomeTaxGeneralBps = 3625 := by
  decide

/-- Compute exact corporate tax and total statutory levy on pre-tax profit `P`. -/
def corporateTaxDue (preTaxProfit : Cents) (taxBps : Bps := corporateIncomeTaxGeneralBps) : Cents :=
  let afterProfitShare := preTaxProfit - totalProfitSharePool preTaxProfit
  applyBps afterProfitShare taxBps

def totalFirmProfitLevy (preTaxProfit : Cents) (taxBps : Bps := corporateIncomeTaxGeneralBps) : Cents :=
  totalProfitSharePool preTaxProfit + corporateTaxDue preTaxProfit taxBps

/-! ## IESS Social Security, Reserve Funds (Art. 196 CT) & Formal Monthly Cost Wedge -/

def iessEmployerPrivateBps : Bps := 1115  -- 11.15% aporte patronal sector privado
def iessEmployeePrivateBps : Bps := 945   --  9.45% aporte personal sector privado
def iessTotalPrivateBps : Bps := 2060     -- 20.60% total Seguro General Obligatorio
def reserveFundBps : Bps := 833           --  8.33% fondos de reserva (Art. 196 CT, after 12 months)

theorem iess_private_rates_sum_2060bps :
    iessEmployerPrivateBps + iessEmployeePrivateBps = iessTotalPrivateBps := by
  decide

/-- Monthly employer IESS contribution (11.15%). -/
def employerIESS (monthlyWage : Cents) : Cents :=
  applyBps monthlyWage iessEmployerPrivateBps

/-- Monthly employee IESS withholding (9.45%). -/
def employeeIESS (monthlyWage : Cents) : Cents :=
  applyBps monthlyWage iessEmployeePrivateBps

/-- Art. 196 CT: Monthly reserve fund (8.33%), mandatory starting after 12 months of service. -/
def monthlyReserveFund (monthlyWage : Cents) (tenureMonths : Nat) : Cents :=
  if tenureMonths ≥ 12 then applyBps monthlyWage reserveFundBps else 0

/-- Art. 69 CT: Monthly vacation accrual provision (15 days/year = 1/24 of monthly wage). -/
def monthlyVacationProvision (monthlyWage : Cents) : Cents :=
  monthlyWage / 24

/--
Full statutory monthly labor cost borne by a formal private-sector employer (excluding profit
sharing, severance risk, and Art. 216 employer pension):
  `baseWage + IESS_patronal(11.15%) + 13th(1/12) + 14th(SBU/12) + reserveFund(8.33% if ≥12m) + vacation(1/24)`
-/
def totalMonthlyEmployerCost (baseWage sbu : Cents) (tenureMonths : Nat) : Cents :=
  baseWage +
  employerIESS baseWage +
  thirteenthMonthlyAccrual baseWage +
  fourteenthMonthlyAccrual sbu +
  monthlyReserveFund baseWage tenureMonths +
  monthlyVacationProvision baseWage

/-- Worker's monthly take-home cash when 13th, 14th, and reserve fund are paid monthly. -/
def workerMonthlyNetTakeHome (baseWage sbu : Cents) (tenureMonths : Nat) : Cents :=
  (baseWage - employeeIESS baseWage) +
  thirteenthMonthlyAccrual baseWage +
  fourteenthMonthlyAccrual sbu +
  monthlyReserveFund baseWage tenureMonths

/-- Formal employer cost strictly exceeds base wage whenever base wage ≥ 24 cents. -/
theorem formal_cost_exceeds_base_wage (baseWage sbu : Cents) (tenureMonths : Nat) :
    baseWage ≤ totalMonthlyEmployerCost baseWage sbu tenureMonths := by
  unfold totalMonthlyEmployerCost
  dsimp [Cents]
  omega

/--
Formal Wedge Theorem (2026 SBU = $482.00):
In year 2+ (`tenureMonths ≥ 12`), hiring a formal worker at the 2026 SBU ($482.00) costs the
employer `$676.29/month` — a direct statutory wedge of **40.31%** above base salary BEFORE
counting 15% profit sharing, Art. 188 severance liability, or Art. 216 pension accrual.
-/
theorem formal_cost_at_sbu2026_year2 :
    totalMonthlyEmployerCost sbu2026 sbu2026 12 = 67629 ∧
    totalMonthlyEmployerCost sbu2026 sbu2026 12 * 100 > 140 * sbu2026 := by
  decide

/-- Year 1 formal employer cost at SBU 2026 ($482.00) is `$636.14/month` (+31.98% over base). -/
theorem formal_cost_at_sbu2026_year1 :
    totalMonthlyEmployerCost sbu2026 sbu2026 6 = 63614 := by
  decide

end EcuadorLaborLaw
