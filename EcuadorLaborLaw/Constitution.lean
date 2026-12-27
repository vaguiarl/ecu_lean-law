import EcuadorLaborLaw.Core

/-!
# Constitutional Labor Framework (1998 vs. 2008) & Mandato Constituyente N.° 8

Formalizes the constitutional foundations investigated in Víctor Aguiar (2007), Section III
("Principios y Constitución Política del Ecuador", pp. 21–22), updated to the **2008
Constitution of Montecristi** (Arts. 11.8, 33, 34, 66, 283, 325–333, 424–425),
**Mandato Constituyente N.° 8** (R.O. S 330, May 6, 2008), and the **April 21, 2024
Popular Referendum (Question E)**.
-/

namespace EcuadorLaborLaw

/-- Constitutional paradigm governing Ecuadorian labor law. -/
inductive EconomicConstitutionalModel where
  /-- Constitución de 1998, Art. 244 (cited in Aguiar 2007, p. 22). -/
  | economiaSocialDeMercado_1998
  /-- Constitución de 2008, Art. 283. -/
  | sistemaEconomicoSocialYSolidario_2008
  deriving DecidableEq, Repr

/-- Economic constitutional model active under a given historical regime. -/
def economicModelOf (r : HistoricalRegime) : EconomicConstitutionalModel :=
  if r.underCRE2008 then
    .sistemaEconomicoSocialYSolidario_2008
  else
    .economiaSocialDeMercado_1998

/-- Core constitutional labor principles (Art. 326 CRE 2008 & Art. 11.8 CRE 2008). -/
inductive ConstitutionalLaborPrinciple where
  | plenoEmpleoYEliminacionSubempleo   -- Art. 326 num. 1
  | irrenunciabilidadEIntangibilidad   -- Art. 326 num. 2
  | inDubioProOperario                 -- Art. 326 num. 3
  | igualTrabajoIgualRemuneracion      -- Art. 326 num. 4
  | ambienteAdecuadoYSaludable         -- Art. 326 num. 5
  | libertadOrganizacionSindical       -- Art. 326 num. 7
  | contratacionColectiva              -- Art. 326 num. 13
  | derechoAHuelga                     -- Art. 326 num. 14
  | prohibicionPrecarizacionYPorHoras  -- Art. 327 & Mandato 8
  | salarioDignoYRemuneracionJusta     -- Art. 328
  | participacionUtilidades            -- Art. 328 inc. final
  | proteccionMaternidadYNoDespido     -- Art. 332
  | trabajoNoRemuneradoDelHogar        -- Art. 333
  | progresividadYNoRegresividad       -- Art. 11 num. 8
  deriving DecidableEq, Repr

/-! ## Principle 1: *In Dubio Pro Operario* (Art. 326 num. 3 CRE 2008; Art. 7 CT) -/

/--
*In dubio pro operario* (Art. 326 num. 3 CRE): when two plausible interpretations of a legal
or contractual provision yield worker monetary entitlements `interpA` and `interpB`, the
constitutionally mandated interpretation selects the most favorable entitlement (`max`).
-/
def inDubioProOperario (interpA interpB : Cents) : Cents :=
  max interpA interpB

theorem inDubioProOperario_ge_left (a b : Cents) : a ≤ inDubioProOperario a b :=
  Nat.le_max_left a b

theorem inDubioProOperario_ge_right (a b : Cents) : b ≤ inDubioProOperario a b :=
  Nat.le_max_right a b

theorem inDubioProOperario_comm (a b : Cents) :
    inDubioProOperario a b = inDubioProOperario b a :=
  Nat.max_comm a b

theorem inDubioProOperario_assoc (a b c : Cents) :
    inDubioProOperario (inDubioProOperario a b) c =
      inDubioProOperario a (inDubioProOperario b c) :=
  Nat.max_assoc a b c

theorem inDubioProOperario_idem (a : Cents) : inDubioProOperario a a = a :=
  Nat.max_self a

/-! ## Principle 2: *Irrenunciabilidad e Intangibilidad* (Art. 326 num. 2 CRE; Art. 4 CT) -/

/-- Validity outcome of a contractual clause purporting to set a worker's entitlement. -/
inductive ClauseValidity where
  | valid
  /-- Art. 326 num. 2 CRE: "Será nula toda estipulación en contrario." -/
  | nullAndVoid_Art326_2
  deriving DecidableEq, Repr

/-- Any contractual clause setting an entitlement below the statutory floor is null and void. -/
def checkIrrenunciabilidad (statutoryFloor contractedAmount : Cents) : ClauseValidity :=
  if contractedAmount < statutoryFloor then .nullAndVoid_Art326_2 else .valid

/--
The effective legally enforceable entitlement after applying Art. 326 num. 2 (nullifying any
sub-floor waiver and substituting the statutory floor).
-/
def enforceStatutoryFloor (statutoryFloor contractedAmount : Cents) : Cents :=
  max statutoryFloor contractedAmount

theorem waiver_below_floor_is_null {floor contracted : Cents} (h : contracted < floor) :
    checkIrrenunciabilidad floor contracted = .nullAndVoid_Art326_2 := by
  unfold checkIrrenunciabilidad
  simp [h]

theorem valid_clause_meets_statutory_floor {floor contracted : Cents}
    (h : checkIrrenunciabilidad floor contracted = .valid) :
    floor ≤ contracted := by
  unfold checkIrrenunciabilidad at h
  split at h
  · cases h
  · rename_i hnot
    exact Nat.le_of_not_lt hnot

theorem enforced_entitlement_never_below_floor (floor contracted : Cents) :
    floor ≤ enforceStatutoryFloor floor contracted :=
  Nat.le_max_left floor contracted

/-! ## Principle 3: Non-Regressivity (Art. 11 num. 8 CRE 2008) -/

/--
Art. 11 num. 8 CRE: "Será inconstitucional cualquier acción u omisión de carácter regresivo
que disminuya, menoscabe o anule injustificadamente el ejercicio de los derechos."
Used by the Constitutional Court in Sentencia 002-18-SIN-CC to strike down the 24 SBU cap.
-/
def isRegressiveNorm (priorStatutoryEntitlement proposedEntitlement : Cents) : Bool :=
  proposedEntitlement < priorStatutoryEntitlement

theorem nonRegressive_iff_ge (prior proposed : Cents) :
    isRegressiveNorm prior proposed = false ↔ prior ≤ proposed := by
  unfold isRegressiveNorm
  constructor
  · intro h
    have hnot : ¬ (proposed < prior) := by simpa using h
    exact Nat.le_of_not_lt hnot
  · intro h
    have hnot : ¬ (proposed < prior) := Nat.not_lt.mpr h
    simpa using hnot

/-! ## Art. 327 CRE 2008 & Mandato Constituyente N.° 8 (2008): Prohibition of Precarious Forms -/

/--
Exhaustive list of *actividades complementarias* permitted to be outsourced under
Mandato Constituyente N.° 8 (Art. 3, R.O. S 330, May 6, 2008).
-/
inductive ComplementaryActivity where
  | vigilancia
  | seguridad
  | alimentacion
  | mensajeria
  | limpieza
  deriving DecidableEq, Repr

/-- Structural form of an employment relationship in Ecuador (2000–2026). -/
inductive EmploymentRelationshipForm where
  /-- Direct bilateral contract between employer and worker (Art. 327 CRE). -/
  | directBilateral
  /-- External contracting strictly limited to the 5 complementary services (Mandato 8, Art. 3). -/
  | complementaryService (activity : ComplementaryActivity) (userFirmJointLiability : Bool)
  /-- Outsourcing (*tercerización*) in the user firm's core habitual business (DE 2166/2004; Ley 48/2006). -/
  | coreActivityOutsourcing (outsourcedSharePct : Nat)
  /-- Labor intermediation (*intermediación laboral*, pre-2008). -/
  | laborIntermediation (intermediatedSharePct : Nat)
  /-- Hourly labor contracting (*contratación por horas*, Ley Trole 1, 2000; Reg. RO 305(s), 2001). -/
  | hourlyContract (continuousHourlySharePct : Nat)
  deriving DecidableEq, Repr

/--
Legality of an employment relationship form across historical regimes:
- Under `troleDolarizacion_2000_2006` (Aguiar 2007, pp. 16–21):
  * Hourly contracts permitted up to 40% of continuous workforce (R.O. 305(s), 12-Apr-2001).
  * Outsourcing / intermediation permitted up to 75% of workforce (DE 2166, R.O. 442, 14-Oct-2004).
- Under `underCRE2008` regimes (Mandato 8 & Art. 327 CRE, 2008–2026):
  * Direct bilateral relationship is permitted.
  * Complementary services permitted ONLY with mandatory joint and several liability.
  * Core outsourcing, labor intermediation, and hourly contracts are constitutionally prohibited.
-/
def isPermittedRelationship (regime : HistoricalRegime) (rel : EmploymentRelationshipForm) : Bool :=
  if regime.underCRE2008 then
    match rel with
    | .directBilateral => true
    | .complementaryService _ jointLiability => jointLiability
    | .coreActivityOutsourcing _ => false
    | .laborIntermediation _ => false
    | .hourlyContract _ => false
  else
    match regime with
    | .troleDolarizacion_2000_2006 =>
      match rel with
      | .directBilateral => true
      | .complementaryService _ _ => true
      | .coreActivityOutsourcing pct => pct ≤ 75
      | .laborIntermediation pct => pct ≤ 75
      | .hourlyContract pct => pct ≤ 40
    | .flexibilizacionInicial_1988_1999 =>
      match rel with
      | .directBilateral => true
      | .complementaryService _ _ => true
      | .coreActivityOutsourcing _ => true
      | .laborIntermediation _ => true
      | .hourlyContract _ => false
    | .reformista_1979_1984 =>
      match rel with
      | .directBilateral => true
      | _ => false
    | _ => false

/-- In 2006 (book baseline), hourly contracting up to 40% of continuous staff was legal. -/
theorem hourly_permitted_in_2006_up_to_40pct {pct : Nat} (h : pct ≤ 40) :
    isPermittedRelationship .troleDolarizacion_2000_2006 (.hourlyContract pct) = true := by
  simp [isPermittedRelationship, HistoricalRegime.underCRE2008, h]

/-- In 2006 (book baseline), outsourcing up to 75% of staff was legal (DE 2166/2004). -/
theorem outsourcing_permitted_in_2006_up_to_75pct {pct : Nat} (h : pct ≤ 75) :
    isPermittedRelationship .troleDolarizacion_2000_2006 (.coreActivityOutsourcing pct) = true := by
  simp [isPermittedRelationship, HistoricalRegime.underCRE2008, h]

/-- Under Art. 327 CRE 2008 & Mandato 8 (all regimes 2008–2026), hourly contracting is unconstitutional. -/
theorem hourly_unconstitutional_under_CRE2008
    (r : HistoricalRegime) (h : r.underCRE2008 = true) (pct : Nat) :
    isPermittedRelationship r (.hourlyContract pct) = false := by
  simp [isPermittedRelationship, h]

/-- Under Art. 327 CRE 2008 & Mandato 8, core-activity outsourcing is unconstitutional. -/
theorem core_outsourcing_unconstitutional_under_CRE2008
    (r : HistoricalRegime) (h : r.underCRE2008 = true) (pct : Nat) :
    isPermittedRelationship r (.coreActivityOutsourcing pct) = false := by
  simp [isPermittedRelationship, h]

/-- Under Art. 327 CRE 2008 & Mandato 8, labor intermediation is unconstitutional. -/
theorem intermediation_unconstitutional_under_CRE2008
    (r : HistoricalRegime) (h : r.underCRE2008 = true) (pct : Nat) :
    isPermittedRelationship r (.laborIntermediation pct) = false := by
  simp [isPermittedRelationship, h]

/-- Complementary services under Mandato 8 are permitted iff the user firm assumes joint liability. -/
theorem complementary_requires_joint_liability
    (r : HistoricalRegime) (h : r.underCRE2008 = true)
    (act : ComplementaryActivity) (jl : Bool) :
    isPermittedRelationship r (.complementaryService act jl) = jl := by
  simp [isPermittedRelationship, h]

/-! ## Popular Referendum of April 21, 2024 (Question E) -/

/-- Official CNE results for Question E (hourly & fixed-term contracts), April 21, 2024. -/
def referendum2024_QuestionE_NoBps : Bps := 6950   -- 69.50% NO
def referendum2024_QuestionE_YesBps : Bps := 3050  -- 30.50% YES

theorem referendum_2024_rejected_hourly_and_fixed_term :
    referendum2024_QuestionE_NoBps > referendum2024_QuestionE_YesBps ∧
    referendum2024_QuestionE_NoBps + referendum2024_QuestionE_YesBps = 10000 := by
  decide

/-! ## Codified Constitutional Provisions Registry -/

/-- Canonical registry of constitutional labor instruments in the 1998–2026 Ecuadorian corpus. -/
def constitutionalCorpusRegistry : List LegalProvision := [
  { id := "CRE1998-Art35"
    citation := "Constitución Política de 1998, Art. 35"
    title := "Principios del trabajo (pro-operario, irrenunciabilidad, utilidades, contratación colectiva)"
    rank := .constitution
    effectiveYear := 1998
    status := .repealed "Constitución de la República del Ecuador (R.O. 449, 20-oct-2008)" 2008 },
  { id := "CRE1998-Art244-10"
    citation := "Constitución Política de 1998, Art. 244 num. 10"
    title := "Economía Social de Mercado: pleno empleo y salarios reales con productividad"
    rank := .constitution
    effectiveYear := 1998
    status := .repealed "Constitución de la República del Ecuador (R.O. 449, 20-oct-2008)" 2008 },
  { id := "MC8-2008"
    citation := "Mandato Constituyente N.° 8 (R.O. S 330, 6-may-2008)"
    title := "Eliminación de tercerización, intermediación laboral y contratación por horas"
    rank := .constituentMandateOrILO
    effectiveYear := 2008
    status := .inForce },
  { id := "CRE2008-Art11-8"
    citation := "Constitución de 2008, Art. 11 num. 8"
    title := "Desarrollo progresivo y prohibición de regresividad de derechos"
    rank := .constitution
    effectiveYear := 2008
    status := .inForce },
  { id := "CRE2008-Art33-34"
    citation := "Constitución de 2008, Arts. 33 y 34"
    title := "Derecho al trabajo digno y seguridad social universal irrenunciable"
    rank := .constitution
    effectiveYear := 2008
    status := .inForce },
  { id := "CRE2008-Art325-326"
    citation := "Constitución de 2008, Arts. 325 y 326"
    title := "Modalidades de trabajo y 16 principios rectores (irrenunciabilidad, pro operario, igualdad)"
    rank := .constitution
    effectiveYear := 2008
    status := .inForce },
  { id := "CRE2008-Art327"
    citation := "Constitución de 2008, Art. 327"
    title := "Relación laboral bilateral y directa; prohibición de precarización y trabajo por horas"
    rank := .constitution
    effectiveYear := 2008
    status := .inForce },
  { id := "CRE2008-Art328"
    citation := "Constitución de 2008, Art. 328"
    title := "Remuneración justa, Salario Digno, SBU anual y participación en utilidades"
    rank := .constitution
    effectiveYear := 2008
    status := .inForce },
  { id := "CRE2008-Art329-333"
    citation := "Constitución de 2008, Arts. 329–333"
    title := "Jóvenes, discapacidad, igualdad de mujeres, maternidad y trabajo no remunerado del hogar"
    rank := .constitution
    effectiveYear := 2008
    status := .inForce },
  { id := "CRE2008-Art424-425"
    citation := "Constitución de 2008, Arts. 424 y 425"
    title := "Supremacía constitucional y orden jerárquico de normas"
    rank := .constitution
    effectiveYear := 2008
    status := .inForce }
]

end EcuadorLaborLaw
