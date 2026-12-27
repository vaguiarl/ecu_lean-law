import EcuadorLaborLaw.Core
import EcuadorLaborLaw.Constitution

/-!
# Contract Modalities, Probation, Inclusion Quotas, Workday & Overtime (1990–2026)

Formalizes:
- **Código del Trabajo Arts. 14, 15, 16.1, 17, 42(33), 47, 49, 50, 55**
- **Ley de Régimen de Maquila (Ley 90, 1990)** — repealed by COPCI (2010)
- **Ley Trole 1 (2000)** — hourly contracts, repealed by Mandato 8 (2008)
- **Ley Orgánica para la Justicia Laboral (2015)** — abolition of fixed-term contracts;
  indefinite contract as typical rule
- **Ley Orgánica de Apoyo Humanitario (2020)** — Teletrabajo (Art. 16.1 CT) and Contrato
  Especial Emergente (Art. 19 LOAH)
- **Acuerdos Ministeriales MDT-2020-220, 221, 222, 223** — Productive, Tourism/Cultural,
  Entrepreneurship, and Youth/Training special contracts
- **Ley Reformatoria para Dignificar el Trabajo del Hogar (R.O. S 94, Aug 2025)**
- **Acuerdo Ministerial MDT-2026-059 (R.O. 4S 240, Mar 10, 2026)** — *Jornada Laboral
  Eficiente* (voluntary distribution of 40h/week up to 10h/day over ≤5 days without Art. 55
  surcharge on hours 9–10 when registered in SUT within 30 days)
-/

namespace EcuadorLaborLaw

/-! ## Individual Contract Modalities (Art. 14–17 CT & Special Laws) -/

inductive ContractModality where
  /-- Art. 14 CT: Modalidad típica y general desde la Ley de Justicia Laboral (2015). -/
  | indefinido
  /-- Antiguo Art. 14 CT (mín. 1 año): derogado en 2015 y rechazado en Consulta Popular 2024. -/
  | plazoFijo
  /-- Ley Trole 1 (2000): abolido por Mandato 8 / Art. 327 CRE (2008) y rechazado en 2024. -/
  | porHoras
  /-- Ley 90 (1990, Aguiar 2007 pp. 14–15): derogada expresamente por COPCI (dic-2010). -/
  | maquilaLey90
  /-- Art. 17 CT: máx. 180 días en 365; recargo del 35% sobre valor hora. -/
  | eventual
  /-- Art. 17 CT: máx. 30 días en un año; recargo del 35% sobre valor hora. -/
  | ocasional
  /-- Art. 17 CT: labores cíclicas o periódicas con derecho de estabilidad estacional. -/
  | deTemporada
  /-- Art. 16.1 / 14 CT: obra o servicio determinado dentro del giro del negocio. -/
  | obraOServicioDeterminado
  /-- Art. 16.1 CT (incorporado por LOAH, jun-2020). -/
  | teletrabajo
  /-- Art. 19 LOAH (jun-2020): hasta 1 año renovable 1 vez; modulado por CC 49-20-IN/25 y 36-22-CN/26. -/
  | especialEmergente
  /-- Acuerdo Ministerial MDT-2020-220 (hasta 1 año renovable 1 vez). -/
  | productivo
  /-- Acuerdo Ministerial MDT-2020-221. -/
  | turisticoCultural
  /-- Acuerdo Ministerial MDT-2020-222 (Ley de Emprendimiento). -/
  | emprendimiento
  /-- Acuerdo Ministerial MDT-2020-223 / Ley Trabajo Juvenil (2016). -/
  | jovenYFormacion
  /-- Trabajo remunerado del hogar (reformado por Ley R.O. S 94, ago-2025). -/
  | trabajoRemuneradoHogar
  deriving DecidableEq, Repr

/-- Whether a contract modality is legally available to be newly entered into under `regime`. -/
def isContractModalityValid (regime : HistoricalRegime) (m : ContractModality) : Bool :=
  match m with
  | .indefinido               => true
  | .eventual                 => true
  | .ocasional                => true
  | .deTemporada              => true
  | .obraOServicioDeterminado => true
  | .trabajoRemuneradoHogar   => true
  | .plazoFijo =>
      match regime with
      | .reformista_1979_1984            => true
      | .flexibilizacionInicial_1988_1999 => true
      | .troleDolarizacion_2000_2006     => true
      | .montecristiMandato8_2008_2014   => true
      | .justiciaLaboral_2015_2019       => false
      | .emergenciaFlexibilidad_2020_2023 => false
      | .vigente_2024_2026               => false
  | .porHoras =>
      match regime with
      | .troleDolarizacion_2000_2006     => true
      | _                                => false
  | .maquilaLey90 =>
      match regime with
      | .flexibilizacionInicial_1988_1999 => true
      | .troleDolarizacion_2000_2006     => true
      | _                                => false
  | .teletrabajo | .especialEmergente | .productivo
  | .turisticoCultural | .emprendimiento | .jovenYFormacion =>
      match regime with
      | .emergenciaFlexibilidad_2020_2023 => true
      | .vigente_2024_2026               => true
      | _                                => false

/-- Indefinite contract is valid in every historical regime and is the general rule since 2015. -/
theorem indefinido_always_valid (r : HistoricalRegime) :
    isContractModalityValid r .indefinido = true := by
  rfl

/-- Fixed-term contracts were valid in 2006 (book baseline) but abolished in 2015–2026. -/
theorem plazoFijo_2006_vs_2026 :
    isContractModalityValid .troleDolarizacion_2000_2006 .plazoFijo = true ∧
    isContractModalityValid .vigente_2024_2026 .plazoFijo = false := by
  decide

/-- Hourly contracts were valid in 2006 (Trole 1) but abolished in 2008–2026. -/
theorem porHoras_2006_vs_2026 :
    isContractModalityValid .troleDolarizacion_2000_2006 .porHoras = true ∧
    isContractModalityValid .vigente_2024_2026 .porHoras = false := by
  decide

/-- Ley 90 Maquila (Aguiar 2007 pp. 14–15) was repealed by COPCI (2010) and is invalid in 2026. -/
theorem maquila_2006_vs_2026 :
    isContractModalityValid .troleDolarizacion_2000_2006 .maquilaLey90 = true ∧
    isContractModalityValid .vigente_2024_2026 .maquilaLey90 = false := by
  decide

/-- Telework and special sectoral contracts (2020) are valid in 2026. -/
theorem modern_contracts_valid_in_2026 :
    isContractModalityValid .vigente_2024_2026 .teletrabajo = true ∧
    isContractModalityValid .vigente_2024_2026 .productivo = true ∧
    isContractModalityValid .vigente_2024_2026 .emprendimiento = true := by
  decide

/-! ## Art. 15 CT: Probation Period (*Período de Prueba*) -/

structure ProbationClause where
  durationDays : Nat
  isFirstTimeBetweenParties : Bool
  isDomesticService : Bool
  workersOnProbation : Nat
  totalWorkforce : Nat
  isNewOrExpandingFirm : Bool
  deriving DecidableEq, Repr

/--
Art. 15 CT validity check:
- Only allowed on first-time indefinite contract between the same parties.
- Max 90 days (max 15 days for domestic service).
- Cannot exceed 15% of total workforce simultaneously (unless new or expanding enterprise).
-/
def isProbationValid (p : ProbationClause) : Bool :=
  let maxDays := if p.isDomesticService then 15 else 90
  p.isFirstTimeBetweenParties &&
  p.durationDays ≤ maxDays &&
  (p.isNewOrExpandingFirm || p.workersOnProbation * 100 ≤ 15 * p.totalWorkforce)

theorem probation_cannot_exceed_90_days (p : ProbationClause)
    (h : isProbationValid p = true) :
    p.durationDays ≤ 90 := by
  unfold isProbationValid at h
  cases hd : p.isDomesticService <;> simp [hd] at h <;> omega

theorem probation_only_once (p : ProbationClause)
    (h : isProbationValid p = true) :
    p.isFirstTimeBetweenParties = true := by
  unfold isProbationValid at h
  cases hd : p.isDomesticService <;> simp [hd] at h
  · exact h.1.1
  · exact h.1.1

/-! ## Art. 17 CT: Eventual & Occasional Contracts (+35% Hourly Surcharge) -/

def eventualMaxDaysIn365 : Nat := 180
def ocasionalMaxDaysInYear : Nat := 30
def eventualOcasionalSurchargeBps : Bps := 3500  -- +35.00%

/-- Art. 17 CT: Hourly rate for eventual/occasional contracts includes a +35% surcharge. -/
def eventualHourlyRate (baseHourlyCents : Cents) : Cents :=
  baseHourlyCents + applyBps baseHourlyCents eventualOcasionalSurchargeBps

theorem eventual_rate_ge_base (base : Cents) : base ≤ eventualHourlyRate base :=
  Nat.le_add_right base _

/-- Valid duration check for Art. 17 eventual and occasional contracts. -/
def isEventualDurationValid (daysIn365 : Nat) : Bool := daysIn365 ≤ eventualMaxDaysIn365
def isOcasionalDurationValid (daysInYear : Nat) : Bool := daysInYear ≤ ocasionalMaxDaysInYear

/-! ## Ley Reformatoria para Dignificar el Trabajo del Hogar (R.O. S 94, Aug 2025) -/

structure DomesticWorkerContract where
  workerAge : Nat
  isEmancipatedMinor : Bool
  affiliatedToIESSFromDayOne : Bool
  deriving DecidableEq, Repr

/--
R.O. S 94 (August 2025): Prohibits paid domestic work for minors under 18, except emancipated
adolescents over 15, and mandates strict IESS affiliation from day one.
-/
def isValidDomesticContract2025 (c : DomesticWorkerContract) : Bool :=
  c.affiliatedToIESSFromDayOne &&
  (c.workerAge ≥ 18 || (c.isEmancipatedMinor && c.workerAge > 15))

theorem unemancipated_minor_prohibited_domestic_2025 (age : Nat) (h : age < 18) (iess : Bool) :
    isValidDomesticContract2025 ⟨age, false, iess⟩ = false := by
  unfold isValidDomesticContract2025
  have hnot : ¬ (18 ≤ age) := by omega
  simp [hnot]

/-! ## Art. 42 num. 33 CT: Disability Inclusion Quota (4% for ≥ 25 Workers) -/

/-- Employers with ≥ 25 workers must hire at least 4% persons with disabilities. -/
def isDisabilityQuotaCompliant (totalWorkforce disabledWorkers : Nat) : Bool :=
  if totalWorkforce < 25 then true
  else disabledWorkers * 100 ≥ 4 * totalWorkforce

/-- Monthly statutory penalty for non-compliance: 10 SBU (Art. 42 num. 33 CT & LOD). -/
def disabilityQuotaMonthlyFine (totalWorkforce disabledWorkers : Nat) (sbu : Cents) : Cents :=
  if isDisabilityQuotaCompliant totalWorkforce disabledWorkers then 0 else 10 * sbu

theorem small_firm_exempt_from_4pct_quota {n d : Nat} (h : n < 25) :
    isDisabilityQuotaCompliant n d = true := by
  simp [isDisabilityQuotaCompliant, h]

theorem firm_of_25_needs_at_least_1_disabled_worker :
    isDisabilityQuotaCompliant 25 0 = false ∧
    isDisabilityQuotaCompliant 25 1 = true := by
  decide

/-! ## Workday, Overtime (Arts. 47, 49, 50, 55 CT) & *Jornada Laboral Eficiente* (MDT-2026-059) -/

def maxOrdinaryDailyHours : Nat := 8
def maxOrdinaryWeeklyHours : Nat := 40
def mandatoryConsecutiveRestHours : Nat := 48
def maxJornadaEficienteDailyHours : Nat := 10
def maxJornadaEficienteDaysPerWeek : Nat := 5
def sutRegistrationDeadlineDays : Nat := 30

/-- Overtime and shift surcharge rates in basis points (Arts. 49 & 55 CT). -/
def nightShiftSurchargeBps : Bps := 2500          -- +25% (19:00–06:00, Art. 49 CT)
def supplementaryDaySurchargeBps : Bps := 5000    -- +50% (until 24:00, Art. 55 num. 2 CT)
def supplementaryNightSurchargeBps : Bps := 10000 -- +100% (00:00–06:00, Art. 55 num. 2 CT)
def extraordinarySurchargeBps : Bps := 10000      -- +100% (weekends & holidays, Art. 55 num. 4 CT)

/-- A weekly working schedule proposal under Ecuadorian labor law. -/
structure WeeklyWorkSchedule where
  dailyHours : Nat
  workDaysPerWeek : Nat
  writtenBilateralConsent : Bool
  registeredInSUTWithin30Days : Bool
  deriving DecidableEq, Repr

/-- Total hours scheduled across the workweek. -/
def WeeklyWorkSchedule.totalWeeklyHours (s : WeeklyWorkSchedule) : Nat :=
  s.dailyHours * s.workDaysPerWeek

/--
Acuerdo Ministerial MDT-2026-059 (R.O. 4S 240, March 10, 2026) — *Jornada Laboral Eficiente*:
Allows distributing the 40-hour ordinary workweek across ≤ 5 days with up to 10 hours/day
(e.g., 4 days × 10h) without treating hours 9 and 10 as supplementary overtime, PROVIDED:
1. Voluntary written bilateral agreement (contract or addendum),
2. Registration in the SUT within 30 days,
3. Workdays ≤ 5, daily hours ≤ 10, and total weekly hours ≤ 40.
-/
def qualifiesForJornadaEficiente2026 (s : WeeklyWorkSchedule) : Bool :=
  s.writtenBilateralConsent &&
  s.registeredInSUTWithin30Days &&
  s.workDaysPerWeek ≤ maxJornadaEficienteDaysPerWeek &&
  s.dailyHours ≤ maxJornadaEficienteDailyHours &&
  s.totalWeeklyHours ≤ maxOrdinaryWeeklyHours

/--
Computes the number of weekly supplementary overtime hours triggering Art. 55 CT (+50% / +100%):
- If the schedule qualifies under MDT-2026-059, hours 9 and 10 inside the 40h cap yield `0`
  supplementary hours.
- Otherwise, standard Art. 47 & Art. 55 CT applies: any hours above 8h/day or 40h/week are
  supplementary overtime.
-/
def weeklySupplementaryHours (s : WeeklyWorkSchedule) : Nat :=
  if qualifiesForJornadaEficiente2026 s then
    0
  else
    let dailyExcess := (s.dailyHours - maxOrdinaryDailyHours) * s.workDaysPerWeek
    let weeklyExcess := s.totalWeeklyHours - maxOrdinaryWeeklyHours
    max dailyExcess weeklyExcess

/-- Under MDT-2026-059, a consensual 4×10h schedule registered in SUT has zero overtime hours. -/
theorem jornada_4x10_with_consent_zero_overtime :
    weeklySupplementaryHours ⟨10, 4, true, true⟩ = 0 := by
  decide

/-- Without written bilateral consent, the same 4×10h schedule triggers 8 overtime hours (Art. 55 CT). -/
theorem jornada_4x10_without_consent_triggers_8h_overtime :
    weeklySupplementaryHours ⟨10, 4, false, true⟩ = 8 := by
  decide

/-- Without SUT registration within 30 days, a 4×10h schedule does NOT qualify for MDT-2026-059. -/
theorem jornada_4x10_without_SUT_triggers_8h_overtime :
    weeklySupplementaryHours ⟨10, 4, true, false⟩ = 8 := by
  decide

/-- Any schedule exceeding 40 weekly hours NEVER qualifies for MDT-2026-059 and triggers Art. 55 CT. -/
theorem exceeding_40h_never_qualifies_jornada_eficiente (s : WeeklyWorkSchedule)
    (h : s.totalWeeklyHours > 40) :
    qualifiesForJornadaEficiente2026 s = false ∧ weeklySupplementaryHours s ≥ s.totalWeeklyHours - 40 := by
  have hnot : ¬ (s.totalWeeklyHours ≤ 40) := by omega
  have hq : qualifiesForJornadaEficiente2026 s = false := by
    unfold qualifiesForJornadaEficiente2026 maxOrdinaryWeeklyHours
    simp [hnot]
  constructor
  · exact hq
  · unfold weeklySupplementaryHours maxOrdinaryWeeklyHours
    rw [hq]
    simp only [Bool.false_eq_true, ↓reduceIte]
    exact Nat.le_max_right _ _

end EcuadorLaborLaw
