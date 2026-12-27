import EcuadorLaborLaw.Core
import EcuadorLaborLaw.Constitution
import EcuadorLaborLaw.Contracts
import EcuadorLaborLaw.WagesAndBenefits
import EcuadorLaborLaw.TerminationAndPensions
import EcuadorLaborLaw.ReformConstitutionalAudit
import EcuadorLaborLaw.LegalImplications
import EcuadorLaborLaw.ModelFreeInefficiencies
import EcuadorLaborLaw.SocialSecurityAndCollectiveInefficiencies

/-!
# Kernel-Checked Pure-Law Verification Suite (2006 Book Baseline vs. December 2026 Corpus)

Every `example` below is mechanically verified by the Lean 4.37.1 kernel with zero `sorry`
and zero exogenous economic modeling assumptions.
-/

namespace EcuadorLaborLaw.Tests

/-! ## 1. Diachronic Legal Diffs: 2006 (Aguiar Book) vs. 2026 -/

example : regimeOfYear 2006 = .troleDolarizacion_2000_2006 := by decide
example : regimeOfYear 2026 = .vigente_2024_2026 := by decide
example : economicModelOf (regimeOfYear 2006) = .economiaSocialDeMercado_1998 := by decide
example : economicModelOf (regimeOfYear 2026) = .sistemaEconomicoSocialYSolidario_2008 := by decide
example : sectoralCommissionsCount (regimeOfYear 2006) = 113 := by decide
example : sectoralCommissionsCount (regimeOfYear 2026) = 21 := by decide

-- Hourly contracts & core outsourcing: legal in 2006 within caps, unconstitutional in 2026
example : isPermittedRelationship (regimeOfYear 2006) (.hourlyContract 35) = true := by decide
example : isPermittedRelationship (regimeOfYear 2026) (.hourlyContract 1) = false := by decide
example : isPermittedRelationship (regimeOfYear 2006) (.coreActivityOutsourcing 70) = true := by decide
example : isPermittedRelationship (regimeOfYear 2026) (.coreActivityOutsourcing 1) = false := by decide
example : isPermittedRelationship (regimeOfYear 2026) (.complementaryService .seguridad true) = true := by decide
example : isPermittedRelationship (regimeOfYear 2026) (.complementaryService .seguridad false) = false := by decide

/-! ## 2. 2026 Statutory Wages, Salario Digno, IESS & Corporate Profit Levy -/

example : officialSBU 2006 = some 16000 := by decide
example : officialSBU 2025 = some 47000 := by decide
example : officialSBU 2026 = some 48200 := by decide
example : officialSBU 2027 = some 50000 := by decide

example : fixAnnualSBU sbu2026 (.noConsensus (-150)) = sbu2026 := by decide
example : fixAnnualSBU sbu2026 (.noConsensus 250) = 49405 := by decide
example : effectiveSectoralMinimum (dollars 475) sbu2026 = sbu2026 := by decide

example : computeSalarioDigno 81119 = 50699 := by decide
example : workerSalarioDignoShortfall 48200 50699 = 2499 := by decide

example : totalProfitSharePool (dollars 100000) = dollars 15000 := by decide
example : corporateTaxDue (dollars 100000) = dollars 21250 := by decide
example : totalFirmProfitLevy (dollars 100000) = dollars 36250 := by decide

example : employerIESS sbu2026 = 5374 := by decide
example : employeeIESS sbu2026 = 4554 := by decide
example : totalMonthlyEmployerCost sbu2026 sbu2026 12 = 67629 := by decide
example : workerMonthlyNetTakeHome sbu2026 sbu2026 12 = 55693 := by decide

/-! ## 3. Workday (MDT-2026-059), Domestic Work (Aug 2025) & Severance (Arts. 185, 188, 195.3) -/

example : weeklySupplementaryHours ⟨10, 4, true, true⟩ = 0 := by decide
example : weeklySupplementaryHours ⟨9, 5, true, true⟩ = 5 := by decide

example : isValidDomesticContract2025 ⟨17, false, true⟩ = false := by decide
example : isValidDomesticContract2025 ⟨16, true, true⟩ = true := by decide
example : isValidDomesticContract2025 ⟨22, false, false⟩ = false := by decide

example : totalOrdinaryDismissalPayout (dollars 1000) 1 true = dollars 3250 := by decide
example : totalOrdinaryDismissalPayout (dollars 1000) 5 true = dollars 7250 := by decide
example : totalOrdinaryDismissalPayout (dollars 1000) 30 false = dollars 32500 := by decide
example :
    ineffectiveDismissalPayout (dollars 1000) 2 false .electTerminationWith12MonthBonus =
      dollars 15500 := by decide

example : profitShareCap2015Provision.isOperativeIn 2017 = true := by decide
example : profitShareCap2015Provision.isOperativeIn 2018 = false := by decide
example : loip2025Provision.isOperativeIn 2026 = false := by decide
example : emergentEarlyEmployerTerminationTriggersArt188 2026 = true := by decide
example : emergentTermExpiryPermitsDismissal 2026 true = false := by decide

/-! ## 4. Purely Legal Implications, Normative Conflicts & Statutory Loopholes -/

-- Implication 1: Kelsenian conflict between Art. 47/55 CT ($8.00 overtime at $2/hr) and MDT-2026-059 ($0)
example : overtimeSurchargePayArt55 200 ⟨10, 4, true, true⟩ = 800 := by decide
example : overtimeSurchargePayMDT2026_059 200 ⟨10, 4, true, true⟩ = 0 := by decide
example : checkIrrenunciabilidad 800 0 = .nullAndVoid_Art326_2 := by decide

-- Implication 2: COPCI Salario Digno vacuous for full-time compliant SBU contracts (2025 & 2026)
example : minStatutoryComputableIncomeCOPCI sbu2025 sbu2025 = 54832 := by decide
example : workerSalarioDignoShortfall (minStatutoryComputableIncomeCOPCI sbu2025 sbu2025) salarioDignoFY2025 = 0 := by decide
example : minStatutoryComputableIncomeCOPCI sbu2026 sbu2026 = 56232 := by decide
example : workerSalarioDignoShortfall (minStatutoryComputableIncomeCOPCI sbu2026 sbu2026)
            (computeSalarioDigno canastaBasicaOct2026) = 0 := by decide

-- Implication 5: Entity-splitting loophole (Art. 42.33) & statutory tenure cliffs
example : disabilityQuotaMonthlyFine 25 0 sbu2026 = dollars 4820 := by decide
example : disabilityQuotaMonthlyFine 24 0 sbu2026 + disabilityQuotaMonthlyFine 1 0 sbu2026 = 0 := by decide
example : statutoryDismissalLiabilityByDay sbu2026 90 true = 0 := by decide
example : statutoryDismissalLiabilityByDay sbu2026 91 true = 144600 := by decide
example : despidoIntempestivoIndemnity (dollars 1000) (effectiveServiceYearsArt188 3 false) = dollars 3000 := by decide
example : despidoIntempestivoIndemnity (dollars 1000) (effectiveServiceYearsArt188 3 true) = dollars 4000 := by decide
example : isIneffectiveDismissalActionValid .pregnantOrMaternity 30 = true := by decide
example : isIneffectiveDismissalActionValid .pregnantOrMaternity 31 = false := by decide

-- Implication 6: Art. 17 Eventual (+35%, 6m) strictly below Art. 188 exit (3w)
example : eventualStatutorySurcharge sbu2026 6 = 101220 := by decide
example : eventualStatutorySurcharge sbu2026 6 < despidoIntempestivoIndemnity sbu2026 1 := by decide

-- Implication 7: Exact tenure-invariant statutory wedge at 2026 SBU ($119.36/mo)
example : totalMonthlyEmployerCost sbu2026 sbu2026 1 - workerMonthlyNetTakeHome sbu2026 sbu2026 1 = 11936 := by decide
example : totalMonthlyEmployerCost sbu2026 sbu2026 12 - workerMonthlyNetTakeHome sbu2026 sbu2026 12 = 11936 := by decide

-- Implication 8: Constitutional protection lattice closure
example : constitutionalEnforce sbu2026 (dollars 450) (dollars 520) = dollars 520 := by decide
example : constitutionalEnforce sbu2026 (dollars 400) (dollars 450) = sbu2026 := by decide

/-! ## 5. Model-Free Legal Inefficiencies (Zero Economic Models) -/

-- [1] 240h-divisor sign reversal: "+50% penalty" overtime is strictly cheaper than new formal hiring
example : overtimeDaytimeBasePay sbu2026 160 = sbu2026 := by decide
example : overtimeTotalEmployerCost sbu2026 160 12 = 63613 := by decide  -- vs $676.29 new hire!
example : overtimeTotalEmployerCost sbu2026 2000 12 < 12 * totalMonthlyEmployerCost sbu2026 sbu2026 12 := by decide
example : overtimeTotalEmployerCost sbu2026 1912 12 = 760189 := by decide -- saves $513.59/yr!

-- [2] Probation churn (2 x 89d) strictly cheaper than retaining 1 worker under ANY legal contract
example : costTwoProbationWorkers89d sbu2026 = 289200 := by decide
example : costSingleEventualWorker6m sbu2026 = 390420 := by decide
example : costSingleIndefinidoWorker6mExit sbu2026 = 433800 := by decide

-- [3] Art. 42.33 FTE monotonicity failure & Art. 97 part-time day-counting arbitrage
example : disabilityQuotaMonthlyFine 25 0 sbu2026 = 2 * (25 * proportionalPartTimeWage sbu2026 8) := by decide
example : art97IndividualTrancheByDays (dollars 10000) 360 720 = dollars 5000 := by decide

-- [4] Art. 95 + 185/188 terminal-wage multiplier (3,125% at Y25) & identical-lifetime-pay +50% gap
example : totalOrdinaryDismissalPayout (dollars 1001) 25 false - totalOrdinaryDismissalPayout (dollars 1000) 25 false = 3125 := by decide
example : totalOrdinaryDismissalPayout (dollars 1500) 20 false = dollars 37500 := by decide

-- [5] Art. 97 zero-to-one dependent 100x jump & contradictory corporate-veil arbitrage
example : art97DependentsTrancheShare (dollars 10000) 0 0 100 = dollars 100 := by decide
example : art97DependentsTrancheShare (dollars 10000) 1 1 100 = dollars 10000 := by decide

/-! ## 6. Ineficiencias Model-Free en Seguridad Social, Jubilación Patronal y Umbrales Colectivos -/

-- [7] Art. 216/218: dispersión 5.68x por edad, doble pensión por perfil y penalización $30->$20
example : art216RawMonthlyPension sbu2026 25 129547 = 4650 := by decide
example : art216RawMonthlyPension sbu2026 25  22787 = 26440 := by decide
example : art216RawMonthlyPension (dollars 1000) 25 57728 = 21653 := by decide
example : art216RawMonthlyPension (dollars 2000) 25 57728 = 43306 := by decide
example : art216EffectiveMonthlyPension 12050 12050 25 112374 false = dollars 30 := by decide
example : art216EffectiveMonthlyPension 12050 12050 25 112374 true = dollars 20 := by decide

-- [8] Seguro de Desempleo IESS: dominancia solidaria ($1,687 > $1,446) y muro Día 59 vs Día 61
example : iessSolidaryFixed5MonthTotal sbu2026 = 168700 := by decide
example : iessMixedDecreasing5MonthTotal sbu2026 = 144600 := by decide
example : iessSolidaryClaimableSubsidy sbu2026 59 true = 0 := by decide
example : iessSolidaryClaimableSubsidy sbu2026 61 true = 168700 := by decide
example : iessSolidaryClaimableSubsidy sbu2026 61 false = 0 := by decide

-- [9] Visto Bueno: consignación asimétrica y sin cosa juzgada
example : vistoBuenoSuspensionDeposit sbu2026 .employer_Art172 = sbu2026 := by decide
example : vistoBuenoSuspensionDeposit sbu2026 .worker_Art173 = 0 := by decide
example : vistoBuenoInspectorHasResJudicata = false := by decide

-- [10] Cascada de umbrales por cabeza: 120 en 1 sociedad = 5 mandatos vs 5x24 = 1 mandato
example : activeHeadcountMandates 120 = 5 := by decide
example : activeHeadcountMandates 24 = 1 := by decide

-- [11] Impuesto a movilidad en Fondos de Reserva (Arts. 196-197) y recargo 100% vacaciones (Arts. 74-75)
example : reserveFundMonthsAccrued 11 11 false = 0 := by decide
example : reserveFundMonthsAccrued 11 11 true = 10 := by decide
example : liquidatedVacation15Days (dollars 1000) false = dollars 500 := by decide
example : liquidatedVacation15Days (dollars 1000) true = dollars 1000 := by decide

end EcuadorLaborLaw.Tests
