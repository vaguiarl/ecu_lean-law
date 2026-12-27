import EcuadorLaborLaw.Core

/-!
# Shared Schema for Exhaustive Line-by-Line Formalization of the Código del Trabajo (2026)

Source Corpus: **Código del Trabajo de la República del Ecuador** (Codificación No. 2005-017,
Suplemento del Registro Oficial No. 167, 16-XII-2005), consolidated official text published by
the Defensoría Pública del Ecuador / Ediciones Legales updated through **Suplemento del
Registro Oficial No. 286, 18-V-2026** (**663 articles**: Art. 1 through Art. 637 including
all innumerated/decimal articles).

Design discipline:
- **100% pure law** — zero exogenous economic models or utility/production functions.
- **1-to-1 article traceability** — every single article of the Código del Trabajo appears as
  a typed `ArticleRecord` with its exact official article ID, legal status (`vigente`,
  `reformado`, `derogado`, `inconstitucionalParcial`, `inconstitucionalTotal`), monetary
  indexing unit, quantitative cutoff/threshold (if any), and internal CT cross-references.
- **Executable rules alongside records** — substantive quantitative, threshold, deadline,
  fine, and procedural articles are paired with executable Lean 4 functions and kernel-checked
  theorems (`0 sorry`).
-/

namespace EcuadorLaborLaw.Corpus

/-- Enacted legal status of an article in the May 18, 2026 consolidated Código del Trabajo. -/
inductive VigenciaStatus where
  | vigente
  | reformado (nota : String)
  | derogado (nota : String)
  | inconstitucionalParcial (nota : String)
  | inconstitucionalTotal (nota : String)
  deriving DecidableEq, Repr

def VigenciaStatus.isActive : VigenciaStatus → Bool
  | .vigente => true
  | .reformado _ => true
  | .inconstitucionalParcial _ => true
  | .derogado _ => false
  | .inconstitucionalTotal _ => false

def VigenciaStatus.isDerogado : VigenciaStatus → Bool
  | .derogado _ => true
  | _ => false

/-- Thematic legal classification of a Código del Trabajo article. -/
inductive NormCategory where
  | principio
  | definicion
  | obligacionEmpleador
  | prohibicionEmpleador
  | obligacionTrabajador
  | prohibicionTrabajador
  | derechoBeneficio
  | jornadaDescanso
  | remuneracionUtilidades
  | terminacionIndemnizacion
  | jubilacionFondos
  | colectivoHuelga
  | modalidadEspecial
  | riesgosTrabajo
  | procedimientoAutoridad
  | sancionMulta
  | prescripcionPlazo
  | derogado
  deriving DecidableEq, Repr

/--
Monetary or indexing unit referenced in a statutory obligation, benefit, cap, or fine.
Enables whole-code mechanical auditing of:
- Obsolete `$4` *Salario Mínimo Vital General* (SMVG) fines (`smvgLegacy`),
- Fixed nominal USD fines frozen since 2000–2005 (`usdFixed`),
- SBU-indexed clauses (`sbuMultiple`) that collide with Art. 130 CT's anti-indexation rule.
-/
inductive MonetaryUnit where
  | none
  | usdFixed (cents : Nat)         -- Fixed nominal USD amount (e.g., $4.00 = 400, $200.00 = 20000)
  | smvgLegacy (pct : Nat)         -- Legacy % of Salario Mínimo Vital General ($4.00)
  | sbuMultiple (bps : Nat)        -- Multiple of SBU in bps (10000 = 1× SBU, 100000 = 10× SBU)
  | wageMultiple (bps : Nat)       -- Multiple of worker remuneration in bps (10000 = 1× wage)
  | percentPool (bps : Nat)        -- Share of profit/revenue pool in bps (1500 = 15%)
  deriving DecidableEq, Repr

def MonetaryUnit.isSbuIndexed : MonetaryUnit → Bool
  | .sbuMultiple _ => true
  | _ => false

def MonetaryUnit.isLegacyOrFrozenNominal : MonetaryUnit → Bool
  | .smvgLegacy _ => true
  | .usdFixed _ => true
  | _ => false

/-- Quantitative threshold or boundary cliff embedded in an article. -/
structure ThresholdRule where
  metric : String            -- e.g., "headcount", "days", "months", "years", "hours_week", "age"
  cutoff : Nat               -- statutory integer cutoff
  isHeadcountNotFTE : Bool   -- true iff the rule counts raw heads regardless of hours worked
  description : String
  deriving DecidableEq, Repr

/--
1-to-1 formal record of a single article of Ecuador's Código del Trabajo (R.O.S. 286, 18-V-2026).
-/
structure ArticleRecord where
  id : String                        -- Exact statutory ID: "1", "42", "42.3", "195.1", ..., "637"
  artNum : Nat                       -- Base integer number (1..637)
  titulo : String                    -- Official Title ("Título Preliminar", "Título I", ...)
  heading : String                   -- Official article rubric
  status : VigenciaStatus            -- Active / Reformado / Derogado / Inconstitucional
  category : NormCategory            -- Primary legal category
  summary : String                   -- Concise, legally exact statement of the enacted norm
  monetaryUnit : MonetaryUnit        -- Monetary/indexing unit (if any)
  threshold : Option ThresholdRule   -- Quantitative threshold/cliff (if any)
  citesCT : List String              -- Internal Código del Trabajo articles referenced in normative text
  deriving DecidableEq, Repr

/-- Helper: active articles in a list. -/
def activeArticles (xs : List ArticleRecord) : List ArticleRecord :=
  xs.filter (fun a => a.status.isActive)

/-- Helper: derogated articles in a list. -/
def derogatedArticles (xs : List ArticleRecord) : List ArticleRecord :=
  xs.filter (fun a => a.status.isDerogado)

/-- Helper: active articles with a raw headcount-not-FTE threshold. -/
def headcountCliffArticles (xs : List ArticleRecord) : List ArticleRecord :=
  xs.filter (fun a =>
    a.status.isActive &&
    match a.threshold with
    | some t => t.isHeadcountNotFTE
    | none => false)

/-- Helper: active articles indexed to SBU (potentially colliding with Art. 130 CT). -/
def sbuIndexedArticles (xs : List ArticleRecord) : List ArticleRecord :=
  xs.filter (fun a => a.status.isActive && a.monetaryUnit.isSbuIndexed)

/-- Helper: active articles with obsolete SMVG ($4) or frozen fixed-USD monetary amounts. -/
def legacyNominalArticles (xs : List ArticleRecord) : List ArticleRecord :=
  xs.filter (fun a => a.status.isActive && a.monetaryUnit.isLegacyOrFrozenNominal)

/-- Helper: check if all article IDs in a list are pairwise distinct. -/
def hasUniqueIds (xs : List ArticleRecord) : Bool :=
  (xs.map (·.id)).eraseDups.length == xs.length

/-- Helper: find all `(liveArtId, derogatedTargetId)` broken internal cross-references. -/
def brokenDerogatedRefs (corpus : List ArticleRecord) : List (String × String) :=
  let derogIds := (derogatedArticles corpus).map (·.id)
  corpus.foldr (fun a acc =>
    if a.status.isActive then
      let bad := a.citesCT.filter (fun ref => derogIds.contains ref)
      bad.map (fun r => (a.id, r)) ++ acc
    else acc) []

end EcuadorLaborLaw.Corpus
