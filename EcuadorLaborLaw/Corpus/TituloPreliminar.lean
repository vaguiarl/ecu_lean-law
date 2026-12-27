import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título Preliminar: Disposiciones Fundamentales (Arts. 1–7)

Line-by-line formalization of Articles 1 through 7 of Ecuador's *Código del Trabajo*
(Codificación No. 2005-017, updated through Suplemento del Registro Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloPreliminar

/-- Art. 1.- Ámbito de este Código. -/
def art1 : ArticleRecord := {
  id := "1"
  artNum := 1
  titulo := "Título Preliminar"
  heading := "Ámbito de este Código"
  status := .vigente
  category := .principio
  summary := "Regula las relaciones entre empleadores y trabajadores en diversas modalidades; leyes especiales y convenios internacionales ratificados aplican a sus casos específicos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 2.- Obligatoriedad del trabajo. -/
def art2 : ArticleRecord := {
  id := "2"
  artNum := 2
  titulo := "Título Preliminar"
  heading := "Obligatoriedad del trabajo"
  status := .vigente
  category := .principio
  summary := "El trabajo es un derecho y un deber social, obligatorio en la forma y con las limitaciones prescritas en la Constitución y las leyes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 3.- Libertad de trabajo y contratación. -/
def art3 : ArticleRecord := {
  id := "3"
  artNum := 3
  titulo := "Título Preliminar"
  heading := "Libertad de trabajo y contratación"
  status := .vigente
  category := .principio
  summary := "Libertad de labor lícita; prohíbe trabajo gratuito u obligatorio salvo urgencia extraordinaria o auxilio inmediato; todo trabajo debe ser remunerado mediante contrato."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 4.- Irrenunciabilidad de derechos. -/
def art4 : ArticleRecord := {
  id := "4"
  artNum := 4
  titulo := "Título Preliminar"
  heading := "Irrenunciabilidad de derechos"
  status := .vigente
  category := .principio
  summary := "Los derechos del trabajador son irrenunciables. Será nula toda estipulación en contrario."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 5.- Protección judicial y administrativa (incluye precedente obligatorio CNJ Res. 18-2024). -/
def art5 : ArticleRecord := {
  id := "5"
  artNum := 5
  titulo := "Título Preliminar"
  heading := "Protección judicial y administrativa"
  status := .reformado "CNJ Res. 18-2024 (R.O. 658-7S, 18-XI-2024): revisión obligatoria de acta de finiquito"
  category := .principio
  summary := "Funcionarios judiciales y administrativos deben prestar oportuna protección; bajo Res. CNJ 18-2024 los jueces deben revisar el acta de finiquito ante indicios de error u omisión sin impugnación expresa."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 6.- Leyes supletorias (sustituido por COGEP, R.O. 506-S, 22-V-2015). -/
def art6 : ArticleRecord := {
  id := "6"
  artNum := 6
  titulo := "Título Preliminar"
  heading := "Leyes supletorias"
  status := .reformado "COGEP Disp. Ref. 6ta num. 1 (R.O. 506-S, 22-V-2015)"
  category := .principio
  summary := "En todo lo no expresamente previsto en el Código del Trabajo se aplican supletoriamente el Código Civil y el COGEP."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 7.- Aplicación favorable al trabajador (in dubio pro operario). -/
def art7 : ArticleRecord := {
  id := "7"
  artNum := 7
  titulo := "Título Preliminar"
  heading := "Aplicación favorable al trabajador"
  status := .vigente
  category := .principio
  summary := "En caso de duda sobre el alcance de disposiciones legales, reglamentarias o contractuales en materia laboral, se aplicarán en el sentido más favorable a los trabajadores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 3, 4, 5 & 7 CT) -/

/-- Art. 3 CT: Work requires remuneration unless extraordinary emergency / immediate aid. -/
def rule_art3_unpaidWorkPermitted (isEmergencyOrAid : Bool) : Bool :=
  isEmergencyOrAid

/-- Art. 4 CT: Any contractual stipulation below the statutory entitlement is null (`false`). -/
def rule_art4_clauseValid (statutoryFloor contractedCents : Cents) : Bool :=
  statutoryFloor ≤ contractedCents

/-- Art. 5 CT + CNJ Res. 18-2024: Judge must review finiquito whenever claim implies error/omission/waiver. -/
def rule_art5_judgeMustReviewFiniquito
    (hasCalcErrorOrOmissionOrWaiver explicitChallenge : Bool) : Bool :=
  hasCalcErrorOrOmissionOrWaiver || explicitChallenge

/-- Art. 7 CT: Under interpretive doubt, select the higher worker entitlement (`max`). -/
def rule_art7_inDubioProOperario (interpA interpB : Cents) : Cents :=
  max interpA interpB

/-- Complete ordered list of all 7 articles in Título Preliminar. -/
def articles : List ArticleRecord :=
  [art1, art2, art3, art4, art5, art6, art7]

/-! ## Verified Theorems (0 sorry) -/

theorem count_exact : articles.length = 7 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem all_preliminary_active : (activeArticles articles).length = 7 := by decide

theorem art3_non_emergency_unpaid_work_prohibited :
    rule_art3_unpaidWorkPermitted false = false := by decide

theorem art4_below_floor_waiver_invalid {floor contracted : Cents} (h : contracted < floor) :
    rule_art4_clauseValid floor contracted = false := by
  unfold rule_art4_clauseValid
  exact decide_eq_false (Nat.not_le_of_gt h)

theorem art5_cnj_18_2024_review_without_explicit_challenge :
    rule_art5_judgeMustReviewFiniquito true false = true := by decide

theorem art7_never_reduces_worker_right (a b : Cents) :
    a ≤ rule_art7_inDubioProOperario a b ∧ b ≤ rule_art7_inDubioProOperario a b := by
  exact ⟨Nat.le_max_left a b, Nat.le_max_right a b⟩

end EcuadorLaborLaw.Corpus.TituloPreliminar
