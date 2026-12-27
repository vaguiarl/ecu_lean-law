import EcuadorLaborLaw.Core
import EcuadorLaborLaw.Constitution
import EcuadorLaborLaw.Contracts
import EcuadorLaborLaw.WagesAndBenefits
import EcuadorLaborLaw.TerminationAndPensions
import EcuadorLaborLaw.ModelFreeInefficiencies

/-!
# Ineficiencias Model-Free Adicionales: Seguridad Social, Jubilación Patronal, Visto Bueno y Umbrales Colectivos

Extensión 100% libre de modelos económicos (cero `MPL`, cero funciones de producción o utilidad)
deducida estrictamente de los textos normativos vigentes en Ecuador (2026):

7. **Paradojas Actuariales de la Jubilación Patronal (Arts. 216 y 218 CT; CNJ Res. 07-2021 y 16-2025):**
   - *Dispersión de 5,68× por edad* con idénticos 25 años de servicio e idéntico salario (`$46.50/mes`
     a los 40 años vs. `$264.40/mes` a los 80 años por la tabla congelada de coeficientes del Art. 218).
   - *Brecha vitalicia del +100%* entre dos carreras de 25 años con exactamente los mismos `$300,000`
     de ingreso total vitalicio (`$216.53/mes` plana vs. `$433.06/mes` creciente en últimos 5 años).
   - *Penalización del -33,3% por doble jubilación IESS* (`$30/mes → $20/mes` bajo Art. 216 num. 2).
8. **Trampas del Seguro de Desempleo del IESS (Ley de Seguridad Social Arts. 283–284; Ley 2016):**
   - *Dominancia estricta del Fondo Solidario puro (`350% SBU = $1,687`)* sobre la modalidad mixta
     decreciente (`70%→50% = 300% w`) para todo trabajador con `6w < 7×SBU` (sin gastar su cesantía!).
   - *Muro del Día 59 vs. Día 61*: re-emplearse formalmente el Día 59 por un mes al SBU (`$436.46` neto)
     destruye `$1,687.00` del Fondo Solidario (impuesto marginal estatutario >100%).
   - *Subsidio de simulación por causal de salida*: etiquetar una separación como involuntaria en vez
     de mutuo acuerdo extrae `+$1,687.00` netos de un tercero (el IESS).
9. **Asimetría Procesal y Ausencia de Cosa Juzgada del *Visto Bueno* (Arts. 172, 173, 183 y 622 CT):**
   - Consignación obligatoria asimétrica (`1×w` empleador vs. `$0` trabajador) combinada con `valor
     de informe` (Art. 183 CT, sin cosa juzgada), duplicando litigio administrativo + judicial.
10. **Cascada de Umbrales "Por Cabeza" (`N ∈ {10, 25, 30, 50, 100}` — Arts. 42, 155, 220, 434, 443, 452, 459 CT):**
    - Fraccionar exactamente 120 trabajadores en `5` razones sociales de `24` extingue legalmente
      4 de los 5 mandatos sociales mayores (discapacidad 4%, sindicato/contrato colectivo, guardería
      gratuita y trabajador social) sin reducir una sola hora de trabajo.
11. **Impuesto a la Movilidad Laboral Formal en Fondos de Reserva (Arts. 196–197 CT) y Asimetría del +100% en Vacaciones (Arts. 74–75 CT):**
    - 22 meses continuos en 2 empleadores (`11 + 11`) producen `$0` de fondos de reserva; los mismos
      22 meses con reingreso al mismo empleador (Art. 197 CT) producen `10` meses (`$401.50` al SBU 2026).
    - Idénticos 15 días de vacaciones no gozadas valen el doble (`+100%`) según el etiquetado (Art. 74 vs. Art. 75).
-/

namespace EcuadorLaborLaw

/-! ## Ineficiencia 7: Paradojas Actuariales de la Jubilación Patronal (Arts. 216 y 218 CT) -/

/--
Tabla oficial de coeficientes del **Artículo 218 del Código del Trabajo** (escalada ×10000 para
aritmética entera exacta con 4 decimales).
-/
def art218CoeffX10000 : Nat → Option Nat
  | 40 => some 129547  -- 12,9547
  | 45 => some 112374  -- 11,2374
  | 50 => some  93930  --  9,3930
  | 55 => some  75553  --  7,5553
  | 60 => some  57728  --  5,7728
  | 65 => some  43412  --  4,3412
  | 70 => some  32849  --  3,2849
  | 75 => some  26455  --  2,6455
  | 80 => some  22787  --  2,2787
  | _  => none

/--
Capital neto del haber individual (Art. 216 regla 1 + CNJ Res. 16-2025 cuando el empleador
depositó/pagó legalmente el fondo de reserva, el cual se suma y se deduce en igual cuantía):
  `0.05 × (12 × promedioMensualUltimos5Anios) × aniosServicio`.
-/
def art216NetCapital (avgMonthlyLast5Yrs : Cents) (yearsOfService : Nat) : Cents :=
  applyBps (12 * avgMonthlyLast5Yrs * yearsOfService) 500

/-- Pensión mensual actuarial bruta aplicando el coeficiente de edad del Art. 218 CT. -/
def art216RawMonthlyPension (avgMonthlyLast5Yrs : Cents) (yearsOfService : Nat) (coeffX10000 : Nat) : Cents :=
  let cap := art216NetCapital avgMonthlyLast5Yrs yearsOfService
  (cap * 10000) / (coeffX10000 * 12)

/--
Pensión mensual efectiva bajo Art. 216 num. 2 CT y Res. CNJ 07-2021:
- Piso mínimo: `$30/mes` si solo percibe jubilación patronal; `$20/mes` si percibe doble jubilación (IESS).
- Tope máximo: remuneración media del último año (`avgLastYearWage`, CNJ 07-2021).
-/
def art216EffectiveMonthlyPension
    (avgMonthlyLast5Yrs avgLastYearWage : Cents)
    (yearsOfService coeffX10000 : Nat)
    (alsoReceivesIESSPension : Bool) : Cents :=
  let raw := art216RawMonthlyPension avgMonthlyLast5Yrs yearsOfService coeffX10000
  let floor := if alsoReceivesIESSPension then dollars 20 else dollars 30
  min (max raw floor) avgLastYearWage

/--
**Ineficiencia Model-Free 7A (Dispersión de 5,68× por Edad en la Tabla del Art. 218 CT):**
Con exactamente **25 años de servicio** y exactamente el mismo **SBU 2026 (`$482/mes`)**:
- Jubilado a los 40 años (`coef = 12,9547`): pensión mensual = **`$46.50`**.
- Jubilado a los 65 años (`coef = 4,3412`): pensión mensual = **`$138.78`** (~3× mayor).
- Jubilado a los 80 años (`coef = 2,2787`): pensión mensual = **`$264.40`** (**>5,6× mayor**).
-/
theorem art218_age_dispersion_over_5_6x_same_service_and_wage :
    let p40 := art216RawMonthlyPension sbu2026 25 129547
    let p65 := art216RawMonthlyPension sbu2026 25  43412
    let p80 := art216RawMonthlyPension sbu2026 25  22787
    p40 = 4650 ∧
    p65 = 13878 ∧
    p80 = 26440 ∧
    p80 > 5 * p40 ∧
    p65 > 2 * p40 := by
  decide

/--
**Ineficiencia Model-Free 7B (Idéntico Ingreso Vitalicio de `$300,000`, Pensión Patronal +100%):**
Dos carreras de 25 años (jubilación a los 60 años, `coef = 5,7728`) con exactamente **`$300,000`**
de salario total vitalicio:
- Carrera plana (`$1,000/mes` × 300 meses): pensión vitalicia = **`$216.53/mes`**.
- Carrera creciente (`$750/mes` × 240 meses + `$2,000/mes` × 60 meses = `$300,000` exactos):
  pensión vitalicia = **`$433.06/mes` (¡EXACTAMENTE EL DOBLE, +100% VITALICIO!)**.
-/
theorem art216_identical_lifetime_pay_doubles_pension :
    let lifetimeFlat := 300 * dollars 1000
    let lifetimeRising := 240 * dollars 750 + 60 * dollars 2000
    let penFlat := art216RawMonthlyPension (dollars 1000) 25 57728
    let penRising := art216RawMonthlyPension (dollars 2000) 25 57728
    lifetimeFlat = lifetimeRising ∧
    penFlat = 21653 ∧
    penRising = 43306 ∧
    penRising = 2 * penFlat := by
  decide

/--
**Ineficiencia Model-Free 7C (Penalización de `-33,3%` por Doble Jubilación IESS, Art. 216 num. 2):**
Para un trabajador permanente a tiempo parcial (10h/semana = 1/4 SBU 2026 = `$120.50/mes`) con
25 años al jubilarse a los 45 años (`coef = 11,2374`), su pensión actuarial es `$13.40/mes`.
Sin pensión IESS recibe el piso de **`$30.00/mes`**; al adquirir derecho a pensión del IESS,
su pensión patronal **cae en `$10.00/mes` (`-33,3%`)** a **`$20.00/mes`**!
-/
theorem art216_double_pension_penalty_33pct :
    let wPart := proportionalPartTimeWage sbu2026 10
    let pSoloPatronal := art216EffectiveMonthlyPension wPart wPart 25 112374 false
    let pDobleIESS := art216EffectiveMonthlyPension wPart wPart 25 112374 true
    wPart = 12050 ∧
    pSoloPatronal = dollars 30 ∧
    pDobleIESS = dollars 20 ∧
    pDobleIESS < pSoloPatronal := by
  decide

/-! ## Ineficiencia 8: Trampas del Seguro de Desempleo del IESS (Arts. 283–284 LSS) -/

/-- Modalidad A (Solo Fondo Solidario Fijo): 5 pagos iguales de 70% SBU sin tocar la cesantía individual. -/
def iessSolidaryFixed5MonthTotal (sbu : Cents) : Cents :=
  5 * applyBps sbu 7000

/-- Modalidad B (Mixta Decreciente: 70%, 65%, 60%, 55%, 50% del salario promedio últimos 12 meses). -/
def iessMixedDecreasing5MonthTotal (avgMonthlyWage : Cents) : Cents :=
  applyBps avgMonthlyWage 7000 +
  applyBps avgMonthlyWage 6500 +
  applyBps avgMonthlyWage 6000 +
  applyBps avgMonthlyWage 5500 +
  applyBps avgMonthlyWage 5000

/-- Subsidio total exigible al Fondo Solidario según causal de salida y días continuos de cesantía. -/
def iessSolidaryClaimableSubsidy (sbu : Cents) (daysUnemployed : Nat) (involuntaryExit : Bool) : Cents :=
  if involuntaryExit && daysUnemployed ≥ 61 then
    iessSolidaryFixed5MonthTotal sbu
  else
    0

/--
**Ineficiencia Model-Free 8A (Dominancia Estricta del Fondo Solidario Puro sobre la Modalidad Mixta):**
Al SBU 2026 (`$482`), optar por el **Fondo Solidario puro** paga **`$1,687.00`** (`350% SBU`)
sin consumir un centavo de la cuenta individual de cesantía, mientras la escala decreciente
`70%→50%` suma apenas **`$1,446.00`** (`300% SBU`) — **`$241.00` MENOS**!
En general, para cualquier salario `w` con `300 * w < 350 * sbu` (todo salario hasta `~$562.33`
en 2026), la opción fija solidaria domina estrictamente en efectivo a la escala decreciente.
-/
theorem iess_solidary_fixed_strictly_dominates_mixed_at_sbu2026 :
    iessSolidaryFixed5MonthTotal sbu2026 = 168700 ∧
    iessMixedDecreasing5MonthTotal sbu2026 = 144600 ∧
    iessSolidaryFixed5MonthTotal sbu2026 - iessMixedDecreasing5MonthTotal sbu2026 = 24100 := by
  decide

/--
**Ineficiencia Model-Free 8B (Muro del Día 59 vs. Día 61 — Impuesto Marginal >100% al Re-empleo Formal):**
Un trabajador despedido al SBU 2026 que acepta un empleo formal el **Día 59** recibe `$0` del
Fondo Solidario (perdiendo **`$1,687.00`**, equivalente a más de **3,86 meses de sueldo neto base**
`$436.46`!), mientras que permanecer fuera del IESS hasta el **Día 61** desbloquea los `$1,687.00`
del Fondo Solidario!
-/
theorem iess_day_59_reemployment_cliff_exceeds_3_months_net_pay :
    let oneMonthNetBaseSBU := sbu2026 - employeeIESS sbu2026
    iessSolidaryClaimableSubsidy sbu2026 59 true = 0 ∧
    iessSolidaryClaimableSubsidy sbu2026 61 true = 168700 ∧
    3 * oneMonthNetBaseSBU < iessSolidaryClaimableSubsidy sbu2026 61 true := by
  decide

/--
**Ineficiencia Model-Free 8C (Subsidio de Simulación por Causal de Salida):**
Para la misma persona y mismos 61+ días sin empleo, etiquetar una salida pactada como *mutuo
acuerdo / renuncia* (`involuntaryExit = false`) otorga **`$0`** del Fondo Solidario, mientras
etiquetarla como *involuntaria* (`involuntaryExit = true`) extrae **`+$1,687.00`** de un tercero (IESS).
-/
theorem iess_exit_label_collusion_subsidy (sbu : Cents) (hsbu : 20 ≤ sbu) :
    iessSolidaryClaimableSubsidy sbu 61 false = 0 ∧
    0 < iessSolidaryClaimableSubsidy sbu 61 true := by
  unfold iessSolidaryClaimableSubsidy iessSolidaryFixed5MonthTotal applyBps
  dsimp [Cents] at *
  constructor
  · rfl
  · omega

/-! ## Ineficiencia 9: Asimetría Procesal y Ausencia de Cosa Juzgada del *Visto Bueno* (Arts. 172, 173, 183 y 622 CT) -/

inductive VistoBuenoApplicant where
  | employer_Art172
  | worker_Art173
  deriving DecidableEq, Repr

/-- Depósito de consignación legal obligatorio para solicitar suspensión (Art. 622 CT). -/
def vistoBuenoSuspensionDeposit (monthlyWage : Cents) : VistoBuenoApplicant → Cents
  | .employer_Art172 => monthlyWage
  | .worker_Art173   => 0

/-- Art. 183 inc. 2 CT: la resolución del Inspector tiene solo `valor de informe` (NO produce cosa juzgada). -/
def vistoBuenoInspectorHasResJudicata : Bool := false

/--
**Ineficiencia Model-Free 9 (Asimetría de Consignación + Duplicación Litigiosa sin Cosa Juzgada):**
1. El empleador debe consignar `1 × w` (Art. 622), mientras el trabajador consigna `$0`;
2. Incluso si el Inspector concede el Visto Bueno al empleador, la resolución carece de cosa
   juzgada (`vistoBuenoInspectorHasResJudicata = false`, Art. 183 CT), manteniendo intacto el
   riesgo judicial completo del Art. 188 + Art. 185 CT (`totalOrdinaryDismissalPayout`).
-/
theorem visto_bueno_asymmetric_deposit_and_no_res_judicata {w : Cents} (hw : 0 < w) :
    vistoBuenoSuspensionDeposit w .worker_Art173 = 0 ∧
    vistoBuenoSuspensionDeposit w .worker_Art173 < vistoBuenoSuspensionDeposit w .employer_Art172 ∧
    vistoBuenoInspectorHasResJudicata = false :=
  ⟨rfl, hw, rfl⟩

/-! ## Ineficiencia 10: Cascada de Umbrales "Por Cabeza" (`N ∈ {10, 25, 30, 50, 100}`) -/

/-- Número de mandatos laborales mayores activados estrictamente por conteo de cabezas en 1 razón social. -/
def activeHeadcountMandates (n : Nat) : Nat :=
  (if n ≥ 10  then 1 else 0) +  -- Art. 434 CT: Reglamento Interno de Higiene y Seguridad
  (if n ≥ 25  then 1 else 0) +  -- Art. 42.33 CT: Cuota 4% discapacidad (multa 10 SBU/mes)
  (if n ≥ 30  then 1 else 0) +  -- Arts. 220/443/452/459 CT: Sindicato, Comité, Contrato Colectivo y Fuero
  (if n ≥ 50  then 1 else 0) +  -- Art. 155 & 42.2 CT: Guardería infantil gratuita y comedor
  (if n ≥ 100 then 1 else 0)    -- Art. 42.24 CT: Trabajador social de planta

def canFormEnterpriseUnionOrCommittee (n : Nat) : Bool := n ≥ 30
def requiresFreeDaycareArt155 (n : Nat) : Bool := n ≥ 50
def requiresSocialWorkerArt42_24 (n : Nat) : Bool := n ≥ 100

/--
**Ineficiencia Model-Free 10 (Evasión Simultánea de 4 de los 5 Mandatos Sociales vía 5 Razones de 24):**
Exactamente los mismos **120 trabajadores** (`5 × 24 = 120`):
- En **1 sola empresa** (`N = 120`): activa los **5 mandatos** (incluye cuota 4% discapacidad,
  sindicato/comité/contrato colectivo, guardería gratuita y trabajador social).
- En **5 razones sociales de 24 trabajadores** (`N = 24` cada una): **4 de los 5 mandatos se
  extinguen legalmente a CERO** en todas y cada una de las 5 sociedades (`0` cuota discapacidad,
  `0` sindicatos de empresa, `0` guardería gratuita, `0` trabajador social)!
-/
theorem headcount_cascade_evasion_120_vs_5x24 :
    5 * 24 = 120 ∧
    activeHeadcountMandates 120 = 5 ∧
    activeHeadcountMandates 24 = 1 ∧
    isDisabilityQuotaCompliant 120 0 = false ∧
    isDisabilityQuotaCompliant 24 0 = true ∧
    canFormEnterpriseUnionOrCommittee 120 = true ∧
    canFormEnterpriseUnionOrCommittee 24 = false ∧
    requiresFreeDaycareArt155 120 = true ∧
    requiresFreeDaycareArt155 24 = false ∧
    requiresSocialWorkerArt42_24 120 = true ∧
    requiresSocialWorkerArt42_24 24 = false := by
  decide

/-! ## Ineficiencia 11: Impuesto a la Movilidad Laboral (Arts. 196–197 CT) y Asimetría de Vacaciones (Arts. 74–75 CT) -/

/--
Meses con derecho a Fondos de Reserva (Art. 196 y Art. 197 CT) sobre dos períodos laborales de
`m1` y `m2` meses:
- Si ambos períodos son con el **mismo empleador** (Art. 197 CT: reingreso), se suman los tiempos
  (`m1 + m2 - 12`).
- Si son con **empleadores distintos**, cada contrato reinicia el período de carencia de 12 meses
  (`(m1 - 12) + (m2 - 12)`).
-/
def reserveFundMonthsAccrued (m1 m2 : Nat) (sameEmployer : Bool) : Nat :=
  if sameEmployer then
    (m1 + m2) - 12
  else
    (m1 - 12) + (m2 - 12)

/--
**Ineficiencia Model-Free 11A (Impuesto Puro a la Movilidad Laboral Formal, Arts. 196–197 CT):**
Para exactamente los mismos **22 meses** de trabajo formal (`11 + 11` meses al SBU 2026):
- Con 2 empleadores distintos: **`0` meses** de Fondos de Reserva (`$0.00`).
- Con reingreso al mismo empleador (Art. 197 CT): **`10` meses** de Fondos de Reserva (**`$401.50`**)!
Más generalmente, siempre que `m1 ≤ 12`, `m2 ≤ 12` y `m1 + m2 > 12`, cambiar de empleador
destruye exactamente `m1 + m2 - 12` meses completos de Fondos de Reserva!
-/
theorem art197_mobility_tax_destroys_reserve_funds
    {m1 m2 : Nat} (h1 : m1 ≤ 12) (h2 : m2 ≤ 12) (hSum : 12 < m1 + m2) :
    reserveFundMonthsAccrued m1 m2 false = 0 ∧
    reserveFundMonthsAccrued m1 m2 true = m1 + m2 - 12 ∧
    0 < reserveFundMonthsAccrued m1 m2 true := by
  unfold reserveFundMonthsAccrued
  refine ⟨?_, ?_, ?_⟩
  · simp only [Bool.false_eq_true, ↓reduceIte]; omega
  · simp only [↓reduceIte]
  · simp only [↓reduceIte]; omega

theorem art197_concrete_22_months_sbu2026 :
    reserveFundMonthsAccrued 11 11 false * applyBps sbu2026 reserveFundBps = 0 ∧
    reserveFundMonthsAccrued 11 11 true * applyBps sbu2026 reserveFundBps = 40150 := by
  decide

/--
**Ineficiencia Model-Free 11B (Asimetría del +100% en Vacaciones No Gozadas, Art. 74 vs. Art. 75 CT):**
Exactamente los mismos 15 días de vacaciones acumuladas (`w / 2`) liquidados al cese cuestan el
**doble (`+100%`)** si se etiquetan como postergación patronal (Art. 74 CT) frente a acumulación
voluntaria del trabajador (Art. 75 CT).
-/
def liquidatedVacation15Days (monthlyWage : Cents) (employerPostponedArt74 : Bool) : Cents :=
  let base := monthlyWage / 2
  if employerPostponedArt74 then 2 * base else base

theorem art74_vs_art75_vacation_label_doubles_payout {w : Cents} (hw : 2 ≤ w) :
    liquidatedVacation15Days w true = 2 * liquidatedVacation15Days w false ∧
    liquidatedVacation15Days w false < liquidatedVacation15Days w true := by
  unfold liquidatedVacation15Days
  constructor
  · rfl
  · simp only [↓reduceIte, Bool.false_eq_true]
    dsimp [Cents] at *
    omega

end EcuadorLaborLaw
