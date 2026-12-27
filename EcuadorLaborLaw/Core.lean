/-!
# Core Legal Ontology, Kelsenian Hierarchy (Art. 425 CRE 2008), and Exact Arithmetic

Foundational primitives for formalizing Ecuadorian labor law from the historical corpus in
Víctor Aguiar (2007), *El Mercado Laboral Ecuatoriano: Propuesta de una reforma*, updated
through December 2026.

Design principles (aligned with Lean 4 Law-as-Code conventions such as `lean-law-core` and
`leyes-ecuador-lean`):
- Zero Mathlib dependency for instantaneous kernel verification.
- Exact integer/natural monetary arithmetic in USD cents (`Cents`) and basis points (`Bps`,
  where `10000 = 100.00%`) so statutory percentages (15%, 11.15%, 9.45%, 8.33%, 25%, 35%,
  36.25%) admit decidable, exact proofs without floating-point drift.
- Explicit Kelsenian hierarchy (`NormRank`, Art. 424–425 CRE 2008) and diachronic regime
  indexing (`HistoricalRegime`, 1979–2026) to prove formal comparisons between the 2006
  book baseline and the 2026 legal corpus.
-/

namespace EcuadorLaborLaw

/-- Monetary amounts in exact U.S. dollar cents (Ecuador adopted USD in 2000 via Ley Trole 1). -/
abbrev Cents := Nat

/-- Signed monetary delta in exact U.S. dollar cents. -/
abbrev SignedCents := Int

/-- Percentage rates expressed in basis points (`10000 = 100.00%`, `100 = 1.00%`, `1 = 0.01%`). -/
abbrev Bps := Nat

/-- Signed percentage rates in basis points (e.g., projected CPI inflation or deflation). -/
abbrev SignedBps := Int

/-- Construct exact USD cents from whole dollars. -/
def dollars (d : Nat) : Cents := d * 100

/-- Apply a basis-point rate (`bps / 10000`) to a cent amount using integer floor division. -/
def applyBps (amount : Cents) (bps : Bps) : Cents :=
  (amount * bps) / 10000

/-- Format `Cents` as `$D.CC`. -/
def formatUSD (c : Cents) : String :=
  let whole := c / 100
  let frac := c % 100
  let fracStr := if frac < 10 then s!"0{frac}" else s!"{frac}"
  s!"${whole}.{fracStr}"

theorem applyBps_zero_amount (bps : Bps) : applyBps 0 bps = 0 := by
  simp [applyBps]

theorem applyBps_zero_rate (amount : Cents) : applyBps amount 0 = 0 := by
  simp [applyBps]

theorem applyBps_full (amount : Cents) : applyBps amount 10000 = amount := by
  unfold applyBps
  exact Nat.mul_div_cancel amount (by decide : 0 < 10000)

theorem applyBps_mono_amount {a b : Cents} (h : a ≤ b) (bps : Bps) :
    applyBps a bps ≤ applyBps b bps := by
  unfold applyBps
  exact Nat.div_le_div_right (Nat.mul_le_mul_right bps h)

theorem applyBps_mono_rate (amount : Cents) {r₁ r₂ : Bps} (h : r₁ ≤ r₂) :
    applyBps amount r₁ ≤ applyBps amount r₂ := by
  unfold applyBps
  exact Nat.div_le_div_right (Nat.mul_le_mul_left amount h)

/-! ## Kelsenian Normative Hierarchy (Constitución 2008, Arts. 424–425) -/

/--
Hierarchical order of legal norms under Article 425 of the 2008 Constitution of Ecuador
(*orden jerárquico de aplicación de las normas*), extended with Constituent Mandates
and labor contractual instruments.
-/
inductive NormRank where
  /-- Constitución de la República del Ecuador (Art. 424 CRE). -/
  | constitution
  /-- Mandatos Constituyentes de la Asamblea de Montecristi (e.g., Mandato N.° 8) y Tratados Internacionales de DD.HH./OIT más favorables. -/
  | constituentMandateOrILO
  /-- Leyes Orgánicas (e.g., COPCI, LOSEP, Justicia Laboral, Trabajo Juvenil, LOAH, Economía Violeta, Igualdad Salarial). -/
  | organicLaw
  /-- Leyes Ordinarias y Códigos (e.g., Código del Trabajo codificado en 2005 y reformas ordinarias). -/
  | ordinaryLaw
  /-- Decretos Ejecutivos (e.g., Decreto Ejecutivo N.° 538 para SBU 2027). -/
  | executiveDecree
  /-- Acuerdos Ministeriales del Ministerio del Trabajo (e.g., MDT-2020-185, MDT-2025-195, MDT-2026-059). -/
  | ministerialAgreement
  /-- Contratos Colectivos de Trabajo (Art. 220 CT). -/
  | collectiveContract
  /-- Contratos Individuales de Trabajo (Art. 8 CT). -/
  | individualContract
  deriving DecidableEq, Repr

/-- Numerical priority in the Ecuadorian Kelsenian pyramid (higher value = superior norm). -/
def NormRank.priority : NormRank → Nat
  | .constitution            => 8
  | .constituentMandateOrILO => 7
  | .organicLaw              => 6
  | .ordinaryLaw             => 5
  | .executiveDecree         => 4
  | .ministerialAgreement    => 3
  | .collectiveContract      => 2
  | .individualContract      => 1

/-- `a` strictly outranks `b` in the Kelsenian hierarchy of Art. 425 CRE. -/
def NormRank.outranks (a b : NormRank) : Bool :=
  a.priority > b.priority

/--
Art. 424 CRE Supremacy Theorem: The Constitution strictly outranks every non-constitutional norm.
-/
theorem constitution_supremacy (r : NormRank) (h : r ≠ .constitution) :
    NormRank.constitution.outranks r = true := by
  cases r <;> simp [NormRank.outranks, NormRank.priority] at h ⊢

/-- Organic laws strictly outrank ordinary laws, decrees, ministerial agreements, and contracts. -/
theorem organic_outranks_ministerial :
    NormRank.organicLaw.outranks .ministerialAgreement = true := by
  decide

/-- Statutory law (ordinary or organic) strictly outranks ministerial agreements. -/
theorem ordinaryLaw_outranks_ministerial :
    NormRank.ordinaryLaw.outranks .ministerialAgreement = true := by
  decide

/--
Normative conflict resolution under Art. 425 CRE combined with the labor favorability principle
(Art. 326 num. 3 CRE):
- Normally, the hierarchically superior norm prevails.
- Exception (labor law *pro operario* / minimum-floor rule): a lower norm (e.g. a collective
  or individual contract) may validly grant **strictly higher** rights than a statutory floor
  when it does not contradict a constitutional prohibition.
-/
inductive ConflictOutcome where
  | higherNormPrevails
  | lowerNormPermittedAsMoreFavorable
  | equivalentRankLexPosterior
  deriving DecidableEq, Repr

def resolveNormativeConflict
    (higher lower : NormRank)
    (violatesConstitutionalProhibition : Bool)
    (lowerGrantsStrictlyGreaterRight : Bool) : ConflictOutcome :=
  if higher.priority = lower.priority then
    .equivalentRankLexPosterior
  else if violatesConstitutionalProhibition then
    .higherNormPrevails
  else if lowerGrantsStrictlyGreaterRight then
    .lowerNormPermittedAsMoreFavorable
  else
    .higherNormPrevails

theorem constitutional_prohibition_cannot_be_overridden
    (r : NormRank) (h : r ≠ .constitution) (fav : Bool) :
    resolveNormativeConflict .constitution r true fav = .higherNormPrevails := by
  cases r <;> simp [resolveNormativeConflict, NormRank.priority] at h ⊢

/-! ## Historical Legal Regimes of Ecuadorian Labor Law (1979–2026) -/

/--
Seven institutional eras of Ecuadorian labor law:
- Eras 1–3 correspond directly to Section III of Víctor Aguiar (2007), pp. 13–21.
- Eras 4–7 capture the 2008–2026 update.
-/
inductive HistoricalRegime where
  /-- 1979–1984 (Roldós, Hurtado): 40h workweek, 15th salary, strong union influence. -/
  | reformista_1979_1984
  /-- 1988–1999 (Borja–Mahuad): Ley 90 Maquila, Ley 133 (30 workers for union), 1998 outsourcing. -/
  | flexibilizacionInicial_1988_1999
  /-- 2000–2006 (Noboa–Palacio): Dollarization, Trole 1 & 2, hourly contracts, CONADES, Ley 48/2006. Book baseline. -/
  | troleDolarizacion_2000_2006
  /-- 2008–2014 (Montecristi): Mandato 8, CRE 2008, LOSEP 2010, COPCI Salario Digno, 21 sectoral commissions. -/
  | montecristiMandato8_2008_2014
  /-- 2015–2019: Ley de Justicia Laboral, end of fixed-term contracts, CNTS, Seguro de Desempleo, CC 002/018-18. -/
  | justiciaLaboral_2015_2019
  /-- 2020–2023: LOAH (Teletrabajo, Contrato Emergente), MDT-2020-185/220..223, Economía Violeta. -/
  | emergenciaFlexibilidad_2020_2023
  /-- 2024–2026: Referendum NO (69.5%), Igualdad Salarial, Trabajo Hogar 2025, CC 49/52-25 & 36-22-CN/26, MDT-2026-059, SBU $482/$500. -/
  | vigente_2024_2026
  deriving DecidableEq, Repr

/-- Map a calendar year to its corresponding institutional labor regime. -/
def regimeOfYear (year : Nat) : HistoricalRegime :=
  if year ≤ 1987 then .reformista_1979_1984
  else if year ≤ 1999 then .flexibilizacionInicial_1988_1999
  else if year ≤ 2007 then .troleDolarizacion_2000_2006
  else if year ≤ 2014 then .montecristiMandato8_2008_2014
  else if year ≤ 2019 then .justiciaLaboral_2015_2019
  else if year ≤ 2023 then .emergenciaFlexibilidad_2020_2023
  else .vigente_2024_2026

/-- Whether a regime operates under the 2008 Montecristi Constitution. -/
def HistoricalRegime.underCRE2008 : HistoricalRegime → Bool
  | .reformista_1979_1984            => false
  | .flexibilizacionInicial_1988_1999 => false
  | .troleDolarizacion_2000_2006     => false
  | .montecristiMandato8_2008_2014   => true
  | .justiciaLaboral_2015_2019       => true
  | .emergenciaFlexibilidad_2020_2023 => true
  | .vigente_2024_2026               => true

/-! ## Statutory Lifecycle & Constitutional Control Registry -/

/-- Legal validity status of a statutory instrument or provision. -/
inductive ProvisionStatus where
  | inForce
  | repealed (byCitation : String) (repealYear : Nat)
  | struckDownUnconstitutional (ruling : String) (rulingYear : Nat)
  | conditionallyConstitutional (ruling : String) (rulingYear : Nat) (condition : String)
  deriving DecidableEq, Repr

/-- Metadata for a codified legal provision in the Ecuadorian labor corpus. -/
structure LegalProvision where
  id : String
  citation : String
  title : String
  rank : NormRank
  effectiveYear : Nat
  status : ProvisionStatus
  deriving DecidableEq, Repr

/-- Determine whether a legal provision is legally operative in a given year. -/
def LegalProvision.isOperativeIn (p : LegalProvision) (year : Nat) : Bool :=
  if year < p.effectiveYear then
    false
  else
    match p.status with
    | .inForce => true
    | .conditionallyConstitutional _ _ _ => true
    | .repealed _ repealYear => year < repealYear
    | .struckDownUnconstitutional _ rulingYear => year < rulingYear

/-- Once declared unconstitutional by the Constitutional Court, a provision is inoperative from `rulingYear` onward. -/
theorem unconstitutional_provision_inoperative
    (p : LegalProvision) (ruling : String) (ry year : Nat)
    (hs : p.status = .struckDownUnconstitutional ruling ry)
    (hy : ry ≤ year) :
    p.isOperativeIn year = false := by
  unfold LegalProvision.isOperativeIn
  split
  · rfl
  · rw [hs]
    simp [Nat.not_lt.mpr hy]

/-- Once repealed, a provision is inoperative from `repealYear` onward. -/
theorem repealed_provision_inoperative
    (p : LegalProvision) (cit : String) (ry year : Nat)
    (hs : p.status = .repealed cit ry)
    (hy : ry ≤ year) :
    p.isOperativeIn year = false := by
  unfold LegalProvision.isOperativeIn
  split
  · rfl
  · rw [hs]
    simp [Nat.not_lt.mpr hy]

end EcuadorLaborLaw
