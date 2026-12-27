import EcuadorLaborLaw.Core
import EcuadorLaborLaw.Constitution
import EcuadorLaborLaw.Contracts
import EcuadorLaborLaw.WagesAndBenefits
import EcuadorLaborLaw.TerminationAndPensions

/-!
# Constitutional & Kelsenian Audit of Statutory Reform Proposals (2026 Corpus)

Purely legal audit — using ONLY Ecuador's constitutional, statutory, and jurisprudential rules
(Arts. 11.8, 326–328, 424–425 CRE 2008; Mandato Constituyente N.° 8; Código del Trabajo;
Sentencia CC 002-18-SIN-CC; April 2024 Referendum) — of the legislative reform proposals
examined in Section VI of Víctor Aguiar (2007), pp. 72–75.

Zero exogenous economic variables appear in this module: every theorem classifies **which
normative rank (Constitutional Amendment, Organic Statute, or Tax/Ordinary Statute)** is
legally required under the 2026 legal order.
-/

namespace EcuadorLaborLaw

/-- Normative pathway legally required to enact a proposed reform under the 2026 legal order. -/
inductive ReformLegalPathway where
  /-- Valid under the 2008 Constitution via statute or administrative regulation. -/
  | permissibleViaStatute
  /-- Requires reforming an Organic Law / Código del Trabajo in the National Assembly (no CRE conflict). -/
  | requiresOrganicStatutoryReform
  /-- Conflicts with the 2008 Constitution (Art. 11.8, 326, 327, or 328); requires Constitutional Amendment. -/
  | requiresConstitutionalAmendment (conflictingArticle : String)
  /-- Logically ill-formed legal rule (e.g. statutory floor exceeds ceiling). -/
  | invalidLegalSpecification
  deriving DecidableEq, Repr

/-! ## 1. Wage-Band Reform (Replacing Unilateral CNTS Discretion, Book pp. 72–74) -/

structure WageBandProposal where
  bandFloor : Cents
  bandCeiling : Cents
  prevSBU : Cents
  allowsDownwardNominalAdjustment : Bool
  deriving DecidableEq, Repr

/--
Pure legal audit against Art. 11(8) CRE (non-regressivity) and Art. 328 CRE:
- A band permitting nominal cuts below `prevSBU` violates Art. 11(8) & Art. 328 CRE and requires
  a constitutional amendment.
- A band preserving `prevSBU ≤ bandFloor ≤ bandCeiling` is legally permissible by reforming
  Arts. 118 & 126 CT.
-/
def auditWageBandProposal (p : WageBandProposal) : ReformLegalPathway :=
  if p.bandCeiling < p.bandFloor then
    .invalidLegalSpecification
  else if p.allowsDownwardNominalAdjustment || p.bandFloor < p.prevSBU then
    .requiresConstitutionalAmendment "Art. 11 num. 8 y Art. 328 CRE (no regresividad y salario digno)"
  else
    .permissibleViaStatute

theorem downward_wage_band_requires_CRE_amendment
    (floor ceil prev : Cents) (hOrder : floor ≤ ceil) :
    auditWageBandProposal ⟨floor, ceil, prev, true⟩ =
      .requiresConstitutionalAmendment "Art. 11 num. 8 y Art. 328 CRE (no regresividad y salario digno)" := by
  unfold auditWageBandProposal
  have hnot : ¬ (ceil < floor) := Nat.not_lt.mpr hOrder
  simp [hnot]

theorem non_regressive_wage_band_permissible_via_statute
    (floor ceil prev : Cents) (hFloor : prev ≤ floor) (hOrder : floor ≤ ceil) :
    auditWageBandProposal ⟨floor, ceil, prev, false⟩ = .permissibleViaStatute := by
  unfold auditWageBandProposal
  have h1 : ¬ (ceil < floor) := Nat.not_lt.mpr hOrder
  have h2 : ¬ (floor < prev) := Nat.not_lt.mpr hFloor
  simp [h1, h2]

/-! ## 2. Contract Duration & Severance Cap Reform (Book p. 74) -/

structure ContractAndSeveranceReform where
  reintroduceFixedTermContracts : Bool
  reintroduceHourlyContracts : Bool
  proposedSeveranceCapMonths : Nat
  deriving DecidableEq, Repr

/--
Pure legal audit against Art. 327 CRE, Mandato 8, Art. 11(8) CRE, and Art. 14 / 188 CT:
- Hourly contracts violate Art. 327 CRE & Mandato 8 → requires constitutional amendment.
- Lowering the 25-month Art. 188 severance cap is regressive under Art. 11(8) CRE → requires
  constitutional amendment.
- Reintroducing ≥1-year fixed-term contracts alone conflicts only with statutory Art. 14 CT
  (reformed in 2015), not Art. 327 CRE → requires organic statutory reform.
-/
def auditContractReform (p : ContractAndSeveranceReform) : ReformLegalPathway :=
  if p.reintroduceHourlyContracts then
    .requiresConstitutionalAmendment "Art. 327 CRE y Mandato Constituyente N.° 8 (prohibición de trabajo por horas)"
  else if p.proposedSeveranceCapMonths < 25 then
    .requiresConstitutionalAmendment "Art. 11 num. 8 y Art. 326 num. 2 CRE (no regresividad en indemnizaciones Art. 188 CT)"
  else if p.reintroduceFixedTermContracts then
    .requiresOrganicStatutoryReform
  else
    .permissibleViaStatute

theorem book_pillar3_lower_severance_cap_blocked_by_CRE :
    auditContractReform ⟨true, false, 12⟩ =
      .requiresConstitutionalAmendment "Art. 11 num. 8 y Art. 326 num. 2 CRE (no regresividad en indemnizaciones Art. 188 CT)" := by
  decide

theorem fixed_term_only_requires_statutory_reform :
    auditContractReform ⟨true, false, 25⟩ = .requiresOrganicStatutoryReform := by
  decide

/-! ## 3. Profit-Sharing Band Reform (10%–15%, Book p. 74) -/

structure ProfitSharingReform where
  minProfitShareBps : Bps
  maxProfitShareBps : Bps
  deriving DecidableEq, Repr

def auditProfitSharingReform (p : ProfitSharingReform) : ReformLegalPathway :=
  if p.maxProfitShareBps < p.minProfitShareBps then
    .invalidLegalSpecification
  else if isRegressiveNorm profitShareTotalBps p.minProfitShareBps then
    .requiresConstitutionalAmendment
      "Art. 11 num. 8 y Art. 328 CRE; precedente vinculante Sentencia CC N.° 002-18-SIN-CC"
  else
    .permissibleViaStatute

theorem book_pillar4a_10_to_15pct_is_regressive :
    auditProfitSharingReform ⟨1000, 1500⟩ =
      .requiresConstitutionalAmendment
        "Art. 11 num. 8 y Art. 328 CRE; precedente vinculante Sentencia CC N.° 002-18-SIN-CC" := by
  decide

theorem profit_sharing_bonus_above_15pct_is_permissible :
    auditProfitSharingReform ⟨1500, 2000⟩ = .permissibleViaStatute := by
  decide

/-! ## 4. Corporate Income Tax Rate Reduction (Book p. 75) -/

/--
Cutting the statutory corporate income tax rate (`newTaxBps < 2500`) while keeping the 15% worker
profit share intact (`1500 bps`):
1. Introduces ZERO regressivity under Art. 11(8) / Art. 328 CRE, and
2. Strictly reduces the combined statutory profit levy (`15% + 0.85 × tax`) below `36.25%`.
-/
theorem tax_cut_strictly_lowers_statutory_levy_without_labor_regressivity
    {newTaxBps : Bps} (hCut : newTaxBps < corporateIncomeTaxGeneralBps) :
    isRegressiveNorm profitShareTotalBps profitShareTotalBps = false ∧
    effectiveCorporateBurdenBps profitShareTotalBps newTaxBps <
      effectiveCorporateBurdenBps profitShareTotalBps corporateIncomeTaxGeneralBps := by
  constructor
  · decide
  · unfold effectiveCorporateBurdenBps profitShareTotalBps corporateIncomeTaxGeneralBps at *
    dsimp [Bps] at *
    omega

theorem tax_cut_to_20pct_yields_3200bps :
    effectiveCorporateBurdenBps profitShareTotalBps 2000 = 3200 := by
  decide

theorem tax_cut_to_22pct_yields_3370bps :
    effectiveCorporateBurdenBps profitShareTotalBps 2200 = 3370 := by
  decide

end EcuadorLaborLaw
