import EcuadorLaborLaw.Core
import EcuadorLaborLaw.Constitution
import EcuadorLaborLaw.WagesAndBenefits

/-!
# Termination, Severance, *Despido Ineficaz*, *Jubilación Patronal* & Public Sector (2006–2026)

Formalizes:
- **Art. 185 CT** — *Bonificación por desahucio* (25% of last monthly wage per completed year).
- **Art. 188 CT** — *Indemnización por despido intempestivo* (3 months up to 3 years; 1 month per
  year or fraction thereof up to a 25-month statutory cap; plus Art. 185 bonus).
- **Arts. 195.1–195.3 CT** — *Despido ineficaz* (added by Ley Justicia Laboral 2015: pregnant /
  maternity workers and union leaders; 30-day filing window; reinstatement + 10% surcharge OR
  12-month additional severance).
- **LOAH Art. 19 (*Contrato Especial Emergente*)** as modified by **CC Sentencia 49-20-IN/25**
  (unilateral early termination = *despido intempestivo*) and **CC Sentencia 36-22-CN/26**
  (term expiry cannot dismiss pregnant or breastfeeding women).
- **Art. 169 num. 6 CT** (*fuerza mayor*) post **CC Sentencia 23-20-CN/21**.
- **Art. 216 CT (*Jubilación Patronal*)** with mandatory **Corte Nacional de Justicia**
  precedents **Res. 07-2021** (pension cap = last-year average wage) and **Res. 16-2025**
  (only legally deposited/paid reserve funds deductible from actuarial capital).
- **Seguro de Desempleo (Ley de Trabajo Juvenil, 2016)**: up to 5 months IESS benefit.
- **Public Sector Regime**: LOSCCA/SENRES (2006 book) → **LOSEP 2010** + **Ministerio del
  Trabajo**, **CC Sentencia 018-18-SIN-CC** (public *obreros* governed by Código del Trabajo),
  and **CC Sentencia 52-25-IN/25** (striking down the June 2025 *Ley Orgánica de Integridad
  Pública* in full for formal violation of *unidad de materia*).
-/

namespace EcuadorLaborLaw

/-! ## Art. 185 CT: *Bonificación por Desahucio* -/

def desahucioRatePerYearBps : Bps := 2500  -- 25.00% of last monthly wage per completed year

/-- Art. 185 CT: 25% of last monthly remuneration per full completed year of service. -/
def desahucioBonus (lastMonthlyWage : Cents) (completedYears : Nat) : Cents :=
  applyBps (lastMonthlyWage * completedYears) desahucioRatePerYearBps

theorem desahucio_zero_years (w : Cents) : desahucioBonus w 0 = 0 := by
  simp [desahucioBonus, applyBps]

theorem desahucio_monotone (w : Cents) {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    desahucioBonus w y₁ ≤ desahucioBonus w y₂ := by
  unfold desahucioBonus
  exact applyBps_mono_amount (Nat.mul_le_mul_left w h) desahucioRatePerYearBps

/-! ## Art. 188 CT: *Indemnización por Despido Intempestivo* -/

/-- Under Art. 188 CT, any fraction of a year counts as a full additional year. -/
def effectiveServiceYearsArt188 (completedYears : Nat) (hasFractionOfYear : Bool) : Nat :=
  completedYears + if hasFractionOfYear then 1 else 0

/--
Art. 188 CT statutory indemnity formula:
- Up to 3 years (with tenure > 0): 3 months of last remuneration.
- More than 3 years: 1 month per year (fraction = full year), capped at 25 months.
-/
def despidoIntempestivoIndemnity (lastMonthlyWage : Cents) (effectiveYears : Nat) : Cents :=
  if effectiveYears = 0 then
    0
  else if effectiveYears ≤ 3 then
    3 * lastMonthlyWage
  else
    min effectiveYears 25 * lastMonthlyWage

/-- Total ordinary unjust dismissal payout = Art. 188 indemnity + Art. 185 desahucio bonus. -/
def totalOrdinaryDismissalPayout
    (lastMonthlyWage : Cents) (completedYears : Nat) (hasFraction : Bool) : Cents :=
  let effYears := effectiveServiceYearsArt188 completedYears hasFraction
  despidoIntempestivoIndemnity lastMonthlyWage effYears + desahucioBonus lastMonthlyWage completedYears

/-- Lower bound: any unjust dismissal with positive tenure pays at least 3 months' wages. -/
theorem despido_lower_bound (w : Cents) {y : Nat} (hy : 1 ≤ y) :
    3 * w ≤ despidoIntempestivoIndemnity w y := by
  unfold despidoIntempestivoIndemnity
  have hne : y ≠ 0 := by omega
  simp only [hne, ↓reduceIte]
  split
  · exact Nat.le_refl _
  · rename_i hgt
    have hge : 3 ≤ min y 25 := by omega
    exact Nat.mul_le_mul_right w hge

/-- Upper bound: Art. 188 indemnity NEVER exceeds 25 months of remuneration. -/
theorem despido_upper_bound (w : Cents) (y : Nat) :
    despidoIntempestivoIndemnity w y ≤ 25 * w := by
  unfold despidoIntempestivoIndemnity
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.mul_le_mul_right w (by decide : 3 ≤ 25)
    · exact Nat.mul_le_mul_right w (Nat.min_le_right y 25)

/-- Monotonicity: Art. 188 indemnity is non-decreasing in effective service years. -/
theorem despido_monotone (w : Cents) {y₁ y₂ : Nat} (hy : y₁ ≤ y₂) :
    despidoIntempestivoIndemnity w y₁ ≤ despidoIntempestivoIndemnity w y₂ := by
  unfold despidoIntempestivoIndemnity
  split
  · exact Nat.zero_le _
  · split
    · split
      · omega
      · split
        · exact Nat.le_refl _
        · have hge : 3 ≤ min y₂ 25 := by omega
          exact Nat.mul_le_mul_right w hge
    · split
      · omega
      · split
        · omega
        · have hmin : min y₁ 25 ≤ min y₂ 25 := by omega
          exact Nat.mul_le_mul_right w hmin

/-- Saturation at statutory cap: for ≥ 25 years, indemnity equals exactly 25 months' wages. -/
theorem despido_caps_at_25_years (w : Cents) {y : Nat} (hy : 25 ≤ y) :
    despidoIntempestivoIndemnity w y = 25 * w := by
  unfold despidoIntempestivoIndemnity
  have h1 : y ≠ 0 := by omega
  have h2 : ¬ (y ≤ 3) := by omega
  have h3 : min y 25 = 25 := by omega
  simp [h1, h2, h3]

/-! ## Arts. 195.1–195.3 CT: *Despido Ineficaz* (Protected Workers) -/

inductive ProtectedDismissalCategory where
  | pregnantOrMaternity
  | unionLeader
  | none
  deriving DecidableEq, Repr

/-- Worker's statutory remedy election upon declaration of *despido ineficaz* (Art. 195.3 CT). -/
inductive IneffectiveDismissalRemedy where
  /-- Reinstatement plus unpaid wages during litigation with a +10% surcharge. -/
  | reinstatement (unpaidMonths : Nat)
  /-- Worker declines reinstatement and receives +12 months additional indemnity on top of Art. 188/185. -/
  | electTerminationWith12MonthBonus
  deriving DecidableEq, Repr

def ineffectiveDismissalFilingWindowDays : Nat := 30
def ineffectiveDismissalBackpaySurchargeBps : Bps := 1000  -- +10.00%

def isIneffectiveDismissalActionValid
    (cat : ProtectedDismissalCategory) (daysSinceDismissal : Nat) : Bool :=
  (cat != .none) && (daysSinceDismissal ≤ ineffectiveDismissalFilingWindowDays)

/-- Monetary payout ordered under Art. 195.3 CT. -/
def ineffectiveDismissalPayout
    (lastMonthlyWage : Cents) (completedYears : Nat) (hasFraction : Bool)
    (remedy : IneffectiveDismissalRemedy) : Cents :=
  match remedy with
  | .reinstatement unpaidMonths =>
      let unpaid := unpaidMonths * lastMonthlyWage
      unpaid + applyBps unpaid ineffectiveDismissalBackpaySurchargeBps
  | .electTerminationWith12MonthBonus =>
      totalOrdinaryDismissalPayout lastMonthlyWage completedYears hasFraction + 12 * lastMonthlyWage

/-- Electing termination under *despido ineficaz* strictly exceeds ordinary dismissal by 12 months' pay. -/
theorem despidoIneficaz_strictly_dominates_ordinary
    {w : Cents} (hw : 0 < w) (completedYears : Nat) (hasFraction : Bool) :
    totalOrdinaryDismissalPayout w completedYears hasFraction <
      ineffectiveDismissalPayout w completedYears hasFraction .electTerminationWith12MonthBonus := by
  unfold ineffectiveDismissalPayout
  dsimp [Cents] at *
  omega

/-! ## LOAH Art. 19 (*Contrato Especial Emergente*) post CC 49-20-IN/25 & CC 36-22-CN/26 -/

/--
Sentencia CC 49-20-IN/25 (2025): Struck down the clause allowing unilateral employer termination
of a *Contrato Especial Emergente* without severance. From 2025 onward, early unilateral
employer termination triggers full Art. 188 CT *despido intempestivo* indemnity.
-/
def emergentEarlyEmployerTerminationTriggersArt188 (year : Nat) : Bool :=
  year ≥ 2025

/--
Sentencia CC 36-22-CN/26 (2026): Expiration of the 1-year term of a *Contrato Especial Emergente*
CANNOT be used to dismiss a pregnant or breastfeeding woman; the contract must be extended or
migrated until the end of the lactation period.
-/
def emergentTermExpiryPermitsDismissal (year : Nat) (isPregnantOrLactating : Bool) : Bool :=
  if year ≥ 2026 && isPregnantOrLactating then false else true

theorem cc_49_20_IN_25_protects_emergent_contracts_in_2026 :
    emergentEarlyEmployerTerminationTriggersArt188 2026 = true := by
  decide

theorem cc_36_22_CN_26_protects_maternity_in_2026 :
    emergentTermExpiryPermitsDismissal 2026 true = false := by
  decide

/-! ## Art. 216 CT: *Jubilación Patronal* + CNJ Res. 07-2021 & 16-2025 -/

/--
Art. 216 & Art. 188 CT eligibility for employer-paid lifetime pension:
- Full right at ≥ 25 years of service (continuous or interrupted) with the same employer.
- Proportional right at 20–24 years if unjustly dismissed (*despido intempestivo*).
-/
def isEmployerPensionEligible (yearsOfService : Nat) (unjustlyDismissed : Bool) : Bool :=
  yearsOfService ≥ 25 || (unjustlyDismissed && yearsOfService ≥ 20)

/--
CNJ Mandatory Resolution 07-2021: Monthly employer pension may NOT exceed the worker's average
monthly remuneration during the final year of service.
-/
def cappedEmployerPension (actuarialMonthly avgLastYearWage : Cents) : Cents :=
  min actuarialMonthly avgLastYearWage

theorem employerPension_never_exceeds_lastYearAvg (actuarial avg : Cents) :
    cappedEmployerPension actuarial avg ≤ avg :=
  Nat.min_le_right actuarial avg

/--
CNJ Mandatory Resolution 16-2025: When calculating the individual actuarial capital for
*jubilación patronal*, the employer may ONLY deduct legally deposited/paid reserve funds,
and NO other statutory benefits or bonuses.
-/
def netEmployerPensionCapital
    (grossActuarialCapital legallyPaidReserveFunds _otherBenefits : Cents) : Cents :=
  grossActuarialCapital - legallyPaidReserveFunds

theorem cnj_16_2025_other_benefits_not_deductible
    (gross rf b₁ b₂ : Cents) :
    netEmployerPensionCapital gross rf b₁ = netEmployerPensionCapital gross rf b₂ := by
  rfl

/-! ## Seguro de Desempleo (Ley de Trabajo Juvenil y Seguro de Desempleo, 2016) -/

/-- Maximum monthly benefit duration for IESS Unemployment Insurance (since March 2016). -/
def unemploymentInsuranceMaxMonths : Nat := 5

def isUnemploymentInsuranceAvailable (year : Nat) : Bool :=
  year ≥ 2016

/-! ## Public Sector Labor Regime (LOSCCA → LOSEP, CC 018-18-SIN-CC & CC 52-25-IN/25) -/

/-- Statutory classification of public-sector personnel (Aguiar 2007, pp. 23–24, 29–30). -/
inductive PublicWorkerRole where
  /-- Servidores públicos (administrative / intellectual staff). -/
  | servidorPublico
  /-- Obreros del sector público (predominantly manual labor, Art. 229 & 326.16 CRE). -/
  | obreroPublico
  deriving DecidableEq, Repr

inductive PublicLaborStatute where
  /-- LOSCCA + SENRES (active in Aguiar 2007 book; repealed by LOSEP Oct 2010). -/
  | loscca_SENRES
  /-- LOSEP + Ministerio del Trabajo (since Oct 6, 2010). -/
  | losep_MDT
  /-- Código del Trabajo (applicable to public *obreros*, restored by CC 018-18-SIN-CC). -/
  | codigoDelTrabajo
  deriving DecidableEq, Repr

/--
Governing public-sector statute by year and role:
- Pre-2010: LOSCCA for *servidores*, Código del Trabajo for *obreros*.
- 2010–2015: LOSEP for *servidores*, Código del Trabajo for *obreros*.
- 2016–2017: 2015 Constitutional Amendments attempted to move new *obreros* under LOSEP.
- 2018–2026: **CC Sentencia 018-18-SIN-CC** struck down the 2015 amendments (restoring Código del
  Trabajo for *obreros*), and **CC Sentencia 52-25-IN/25** struck down the June 2025 LOIP in full
  (preserving LOSEP stability rules for *servidores*).
-/
def governingPublicStatute (year : Nat) (role : PublicWorkerRole) : PublicLaborStatute :=
  if year < 2010 then
    match role with
    | .servidorPublico => .loscca_SENRES
    | .obreroPublico   => .codigoDelTrabajo
  else if year = 2016 || year = 2017 then
    .losep_MDT
  else
    match role with
    | .servidorPublico => .losep_MDT
    | .obreroPublico   => .codigoDelTrabajo

/-- Registry entry for the 2025 *Ley Orgánica de Integridad Pública* struck down by CC 52-25-IN/25. -/
def loip2025Provision : LegalProvision :=
  { id := "LOIP-2025"
    citation := "Ley Orgánica de Integridad Pública (jun-2025)"
    title := "Reforma a contratación pública y estabilidad LOSEP (unidad de materia)"
    rank := .organicLaw
    effectiveYear := 2025
    status := .struckDownUnconstitutional "Sentencia CC N.° 52-25-IN/25 (R.O. Ed. Esp. 96, oct-2025)" 2025 }

/-- Registry entry for the 2015 Art. 97.1 CT 24-SBU profit-sharing cap struck down by CC 002-18-SIN-CC. -/
def profitShareCap2015Provision : LegalProvision :=
  { id := "CT-Art97-1-2015"
    citation := "Ley de Justicia Laboral Art. 15 / CT Art. 97.1 (2015)"
    title := "Límite de 24 SBU al reparto individual de utilidades"
    rank := .organicLaw
    effectiveYear := 2015
    status := .struckDownUnconstitutional "Sentencia CC N.° 002-18-SIN-CC (21-mar-2018)" 2018 }

theorem loip_2025_inoperative_in_2026 :
    loip2025Provision.isOperativeIn 2026 = false := by
  exact unconstitutional_provision_inoperative loip2025Provision
    "Sentencia CC N.° 52-25-IN/25 (R.O. Ed. Esp. 96, oct-2025)" 2025 2026 rfl (by decide)

theorem profitShareCap2015_inoperative_in_2026 :
    profitShareCap2015Provision.isOperativeIn 2026 = false := by
  exact unconstitutional_provision_inoperative profitShareCap2015Provision
    "Sentencia CC N.° 002-18-SIN-CC (21-mar-2018)" 2018 2026 rfl (by decide)

theorem public_sector_2026_split :
    governingPublicStatute 2026 .servidorPublico = .losep_MDT ∧
    governingPublicStatute 2026 .obreroPublico = .codigoDelTrabajo := by
  decide

end EcuadorLaborLaw
