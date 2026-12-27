import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Títulos VII y VIII: Sanciones, Desistimiento, Abandono y Prescripción (Arts. 627–637)

Line-by-line formalization of all **11 articles** (Arts. 627 through 637, including appended
Disposiciones Generales, Disposiciones Transitorias y Artículo Final) of Ecuador's
*Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento del Registro
Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloVII_VIII

/-! ## Título VII: De las Sanciones (Arts. 627–633) -/

/-- Art. 627.- Sanciones previa audiencia del infractor. -/
def art627 : ArticleRecord := {
  id := "627"
  artNum := 627
  titulo := "Título VII"
  heading := "Sanciones previa audiencia del infractor"
  status := .vigente
  category := .sancionMulta
  summary := "Las sanciones y multas laborales deben constar en acta motivada y, en todo caso, antes de imponerlas se debe oír previamente al infractor."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 628.- Caso de violación de las normas del Código del Trabajo (reformado por Mandato 8 Art. 7). -/
def art628 : ArticleRecord := {
  id := "628"
  artNum := 628
  titulo := "Título VII"
  heading := "Caso de violación de las normas del Código del Trabajo"
  status := .reformado "Mandato Constituyente No. 8 Art. 7 (R.O. 330-S, 6-V-2008): eleva multas residuales de $200/$50 a 3–20 SBU (Director) y hasta 3 SBU (jueces/inspectores)"
  category := .sancionMulta
  summary := "A falta de sanción especial, el texto literal fija hasta $200 (Director) y $50 (jueces/inspectores), pero Mandato 8 Art. 7 las elevó a 3–20 SBU y hasta 3 SBU, considerando gravedad y capacidad económica."
  monetaryUnit := .sbuMultiple 200000
  threshold := none
  citesCT := []
}

/-- Art. 629.- Multa impuesta por la Dirección Regional del Trabajo. -/
def art629 : ArticleRecord := {
  id := "629"
  artNum := 629
  titulo := "Título VII"
  heading := "Multa impuesta por la Dirección Regional del Trabajo"
  status := .vigente
  category := .sancionMulta
  summary := "Contra la multa impuesta por la Dirección Regional del Trabajo no cabe recurso alguno; si hubiere sido impuesta por otra autoridad, procede apelación ante el Director Regional del Trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 630.- Procedimiento coactivo (reformado por Art. 58, R.O. 483-3S, 20-IV-2015). -/
def art630 : ArticleRecord := {
  id := "630"
  artNum := 630
  titulo := "Título VII"
  heading := "Procedimiento coactivo"
  status := .reformado "Ley Orgánica para la Justicia Laboral Art. 58 (R.O. 483-3S, 20-IV-2015): extiende jurisdicción coactiva a utilidades del Art. 104 CT"
  category := .procedimientoAutoridad
  summary := "Para recaudar multas y utilidades impagas del Art. 104 CT se emplea el procedimiento coactivo concedido al Ministerio del Trabajo (texto aún remite al derogado Código de Procedimiento Civil)."
  monetaryUnit := .none
  threshold := none
  citesCT := ["104"]
}

/-- Art. 631.- Competencia para imposición de sanciones. -/
def art631 : ArticleRecord := {
  id := "631"
  artNum := 631
  titulo := "Título VII"
  heading := "Competencia para imposición de sanciones"
  status := .vigente
  category := .sancionMulta
  summary := "Tienen competencia para imponer multas y sanciones las autoridades del trabajo dentro de su respectiva jurisdicción y de las funciones encomendadas en el Código."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 632.- Caso de reincidencia. -/
def art632 : ArticleRecord := {
  id := "632"
  artNum := 632
  titulo := "Título VII"
  heading := "Caso de reincidencia"
  status := .vigente
  category := .sancionMulta
  summary := "En caso de reincidencia en una misma infracción o de concurrencia de infracciones, la multa será aumentada en un porcentaje prudencial o se impondrá el máximo legal."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 633.- Inversión del producto de las multas. -/
def art633 : ArticleRecord := {
  id := "633"
  artNum := 633
  titulo := "Título VII"
  heading := "Inversión del producto de las multas"
  status := .vigente
  category := .sancionMulta
  summary := "Sin destino especial, las multas se invierten en mejorar servicios de las Direcciones Regionales del Trabajo y deben depositarse en la cuenta-multas ministerial bajo pena de destitución."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Título VIII: Del Desistimiento, del Abandono y de la Prescripción (Arts. 634–637) -/

/-- Art. 634.- Término para la declaratoria de abandono (sustituido por COGEP, R.O. 506-S, 22-V-2015). -/
def art634 : ArticleRecord := {
  id := "634"
  artNum := 634
  titulo := "Título VIII"
  heading := "Término para la declaratoria de abandono"
  status := .reformado "COGEP Disp. Ref. 6ta num. 9 (R.O. 506-S, 22-V-2015): remite al término de abandono previsto en el COGEP"
  category := .prescripcionPlazo
  summary := "El término para declarar el abandono de una instancia o recurso en materia laboral será el previsto en el Código Orgánico General de Procesos (COGEP)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 635.- Prescripción de las acciones provenientes de actos o contratos. -/
def art635 : ArticleRecord := {
  id := "635"
  artNum := 635
  titulo := "Título VIII"
  heading := "Prescripción de las acciones provenientes de actos o contratos"
  status := .vigente
  category := .prescripcionPlazo
  summary := "Las acciones provenientes de actos y contratos de trabajo prescriben en 3 años contados desde la terminación de la relación laboral, salvo prescripciones especiales de corto tiempo."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Prescripción ordinaria de acciones laborales: 3 años (36 meses) desde la terminación laboral"
  }
  citesCT := []
}

/-- Art. 636.- Prescripciones especiales. -/
def art636 : ArticleRecord := {
  id := "636"
  artNum := 636
  titulo := "Título VIII"
  heading := "Prescripciones especiales"
  status := .vigente
  category := .prescripcionPlazo
  summary := "Prescriben en 1 mes: (a) acción del trabajador para reintegrarse al puesto dejado provisionalmente; (b) acción patronal para despedir o terminar el contrato; y (c) reclamo patronal por obra defectuosa."
  monetaryUnit := .none
  threshold := some {
    metric := "months"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Prescripción de corto tiempo: 1 mes para reintegro provisional, terminación patronal y reclamo por obra defectuosa"
  }
  citesCT := []
}

/-- Art. 637.- Suspensión e interrupción de la prescripción (incluye Disposiciones Generales 2016 y Transitorias). -/
def art637 : ArticleRecord := {
  id := "637"
  artNum := 637
  titulo := "Título VIII"
  heading := "Suspensión e interrupción de la prescripción"
  status := .reformado "Ley s/n (R.O. 906-S, 20-XII-2016): agrega 5 Disposiciones Generales sobre traslado de feriados y servicios mínimos tras el Art. 637"
  category := .prescripcionPlazo
  summary := "La prescripción de 3 años o más se suspende e interrumpe según el Derecho Civil, pero pasados 5 años desde la exigibilidad no cabe suspensión. Incluye Disposiciones Generales de 2016."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Tope absoluto de prescripción: transcurridos 5 años (60 meses) desde la exigibilidad no se acepta suspensión"
  }
  citesCT := []
}

/-! ## Executable Pure-Law Rules (Arts. 627–637 CT) -/

/-- Authority imposing a residual sanction under Art. 628 CT / Mandato 8 Art. 7. -/
inductive LaborSanctionAuthority where
  | directorRegional
  | juezOInspector
  deriving DecidableEq, Repr

/-- Special 1-month actions under Art. 636 CT. -/
inductive SpecialShortAction where
  | workerProvisionalReinstatement
  | employerDismissalOrTermination
  | employerDefectiveWorkIndemnity
  deriving DecidableEq, Repr

/-- Art. 627 CT: Administrative sanction is valid only with reasoned minutes and prior hearing. -/
def rule_art627_sanctionProcedurallyValid
    (hasReasonedActa offenderHeardPrior : Bool) : Bool :=
  hasReasonedActa && offenderHeardPrior

/-- Art. 628 CT (literal unamended text): Nominal USD cap ($200 Director Regional; $50 judges/inspectors). -/
def rule_art628_literalCtMaxFineCents : LaborSanctionAuthority → Cents
  | .directorRegional => dollars 200
  | .juezOInspector   => dollars 50

/-- Art. 628 CT + Mandato Constituyente No. 8 Art. 7: Operative SBU-indexed minimum fine (3 SBU for Director). -/
def rule_art628_mandato8MinFineCents (auth : LaborSanctionAuthority) (sbuCents : Cents) : Cents :=
  match auth with
  | .directorRegional => 3 * sbuCents
  | .juezOInspector   => 0

/-- Art. 628 CT + Mandato Constituyente No. 8 Art. 7: Operative SBU-indexed maximum fine (20 SBU / 3 SBU). -/
def rule_art628_mandato8MaxFineCents (auth : LaborSanctionAuthority) (sbuCents : Cents) : Cents :=
  match auth with
  | .directorRegional => 20 * sbuCents
  | .juezOInspector   => 3 * sbuCents

/-- Art. 628 CT + Mandato 8 Art. 7: Whether a proposed residual fine falls within statutory SBU bounds. -/
def rule_art628_mandato8FineInRange
    (auth : LaborSanctionAuthority) (sbuCents fineCents : Cents) : Bool :=
  rule_art628_mandato8MinFineCents auth sbuCents ≤ fineCents &&
  fineCents ≤ rule_art628_mandato8MaxFineCents auth sbuCents

/-- Art. 629 CT: Administrative appeal is barred if imposed by Dirección Regional; allowed otherwise. -/
def rule_art629_appealToDirectorAllowed (imposedByDirectorRegional : Bool) : Bool :=
  !imposedByDirectorRegional

/-- Art. 630 CT: Coactive collection applies to labor fines and unpaid Art. 104 CT profit-sharing. -/
def rule_art630_coactiveCollectionEligible
    (isFine isArt104ProfitSharing : Bool) : Bool :=
  isFine || isArt104ProfitSharing

/-- Art. 631 CT: Sanctioning competence requires both territorial jurisdiction and statutory role. -/
def rule_art631_hasSanctionCompetence
    (withinJurisdiction withinAssignedFunctions : Bool) : Bool :=
  withinJurisdiction && withinAssignedFunctions

/-- Art. 632 CT: Recidivism or concurrence increases the fine by a prudent bps rate or sets the statutory max. -/
def rule_art632_aggravatedFineCents
    (baseFineCents maxFineCents increaseBps : Nat)
    (isRecidivistOrConcurrent useStatutoryMax : Bool) : Cents :=
  if !isRecidivistOrConcurrent then
    min baseFineCents maxFineCents
  else if useStatutoryMax then
    maxFineCents
  else
    min maxFineCents (baseFineCents + applyBps baseFineCents increaseBps)

/-- Art. 633 CT: Failure to deposit collected fines into the Ministry `cuenta-multas` triggers destitution. -/
def rule_art633_triggersDestitution (depositedInCuentaMultas : Bool) : Bool :=
  !depositedInCuentaMultas

/-- Art. 634 CT: Judicial abandonment applies once inactive days reach the governing COGEP threshold. -/
def rule_art634_abandonmentTriggered (inactiveTermDays cogepTermDays : Nat) : Bool :=
  cogepTermDays ≤ inactiveTermDays

/-- Art. 635 CT: General labor action is timely while strictly under 3 years (36 months) post-termination. -/
def rule_art635_generalActionTimely (monthsSinceTermination : Nat) : Bool :=
  monthsSinceTermination < 36

/-- Art. 636 CT: Special short-term action prescribes at 1 month (`elapsedMonths < 1` is timely). -/
def rule_art636_specialActionTimely
    (_kind : SpecialShortAction) (elapsedMonths : Nat) : Bool :=
  elapsedMonths < 1

/--
Art. 637 CT: Prescription ≥ 3 years may be suspended/interrupted under Civil Law, but once
5 years (60 months) have elapsed since exigibility, no suspension is accepted and action is barred.
-/
def rule_art637_actionTimelyWithSuspension
    (monthsSinceExigible effectiveMonthsAfterSuspension : Nat) : Bool :=
  monthsSinceExigible < 60 && effectiveMonthsAfterSuspension < 36

/-- Complete ordered list of all 11 articles in Títulos VII y VIII (Arts. 627–637). -/
def articles : List ArticleRecord :=
  [ art627, art628, art629, art630, art631, art632, art633
  , art634, art635, art636, art637
  ]

/-! ## Verified Theorems -/

theorem count_exact : articles.length = 11 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem structural_corpus_audit :
    (activeArticles articles).length = 11 ∧
    (derogatedArticles articles).length = 0 ∧
    headcountCliffArticles articles = [] ∧
    sbuIndexedArticles articles = [art628] := by decide

/--
Art. 628 CT vs. Mandato Constituyente No. 8 Art. 7 Gap Theorem:
At the 2026 SBU ($482.00 = 48,200 cents), even the **minimum** Mandato 8 fine imposed by the
Director Regional del Trabajo (3 × SBU = $1,446) exceeds 7× the literal unamended Art. 628 CT
cap ($200), and the 20-SBU maximum ($9,640) exceeds 48× the literal cap.
-/
theorem art628_mandato8_dwarfs_literal_ct_cap :
    let sbu2026 := dollars 482
    rule_art628_literalCtMaxFineCents .directorRegional = 20000 ∧
    rule_art628_mandato8MinFineCents .directorRegional sbu2026 = 144600 ∧
    rule_art628_mandato8MaxFineCents .directorRegional sbu2026 = 964000 ∧
    7 * rule_art628_literalCtMaxFineCents .directorRegional <
      rule_art628_mandato8MinFineCents .directorRegional sbu2026 ∧
    48 * rule_art628_literalCtMaxFineCents .directorRegional <
      rule_art628_mandato8MaxFineCents .directorRegional sbu2026 := by
  decide

/--
Arts. 627 & 629 CT Administrative Procedural Asymmetry Theorem:
Every fine requires reasoned minutes and prior hearing (Art. 627), yet once imposed by the
Dirección Regional del Trabajo no administrative appeal is permitted (Art. 629), unlike fines
imposed by judges or labor inspectors.
-/
theorem arts627_629_procedural_guard_and_appeal_bar :
    rule_art627_sanctionProcedurallyValid true false = false ∧
    rule_art627_sanctionProcedurallyValid false true = false ∧
    rule_art629_appealToDirectorAllowed true = false ∧
    rule_art629_appealToDirectorAllowed false = true := by
  decide

/--
Art. 632 CT Recidivism Non-Reduction Theorem:
When recidivism or concurrence occurs and `baseFineCents ≤ maxFineCents`, the aggravated fine
is never below the base fine and never exceeds the statutory maximum.
-/
theorem art632_aggravated_fine_bounded
    {base maxFin bps : Nat} (h : base ≤ maxFin) (useMax : Bool) :
    base ≤ rule_art632_aggravatedFineCents base maxFin bps true useMax ∧
    rule_art632_aggravatedFineCents base maxFin bps true useMax ≤ maxFin := by
  unfold rule_art632_aggravatedFineCents
  cases useMax
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    exact ⟨Nat.le_min.mpr ⟨h, Nat.le_add_right base _⟩, Nat.min_le_left maxFin _⟩
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    exact ⟨h, Nat.le_refl maxFin⟩

/--
Arts. 635 & 636 CT 36× Employer-Worker Prescription Asymmetry Theorem:
At 1 completed month (`elapsedMonths = 1`), an employer's action to dismiss/terminate under
Art. 636(b) is already prescribed (`false`), whereas a worker's general claim under Art. 635
remains timely up through 35 completed months (and prescribes at 36 months).
-/
theorem arts635_636_thirty_six_fold_asymmetry :
    rule_art636_specialActionTimely .employerDismissalOrTermination 0 = true ∧
    rule_art636_specialActionTimely .employerDismissalOrTermination 1 = false ∧
    rule_art635_generalActionTimely 35 = true ∧
    rule_art635_generalActionTimely 36 = false := by
  decide

/--
Art. 637 CT Absolute 5-Year Caducity Theorem:
Once 5 years (60 months) have elapsed since exigibility (`60 ≤ monthsSinceExigible`),
no civil-law suspension ground can preserve the action—even if suspended clock months equal `0`.
-/
theorem art637_five_year_bar_overrides_suspension
    {monthsSinceExigible effectiveMonths : Nat} (h : 60 ≤ monthsSinceExigible) :
    rule_art637_actionTimelyWithSuspension monthsSinceExigible effectiveMonths = false := by
  unfold rule_art637_actionTimelyWithSuspension
  have hnot : ¬ (monthsSinceExigible < 60) := Nat.not_lt.mpr h
  simp [hnot]

end EcuadorLaborLaw.Corpus.TituloVII_VIII
