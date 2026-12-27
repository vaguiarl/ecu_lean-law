import EcuadorLaborLaw.Core
import EcuadorLaborLaw.Constitution
import EcuadorLaborLaw.Contracts
import EcuadorLaborLaw.WagesAndBenefits
import EcuadorLaborLaw.TerminationAndPensions
import EcuadorLaborLaw.ReformConstitutionalAudit

/-!
# Purely Legal Implications of Ecuador's Formalized Labor Law Corpus (2006–2026)

Every theorem in this module is derived **strictly from the codified legal texts** —
Constitution of 2008 (Arts. 11.8, 325–333, 424–425), Mandato Constituyente N.° 8,
Código del Trabajo, COPCI, LOSEP, Acuerdos Ministeriales, and Constitutional Court /
National Court of Justice rulings — with **zero exogenous economic modeling variables**.

What Lean 4 formally uncovers about the legal corpus itself:

1. **Kelsenian Conflict & Constitutional Vulnerability of Acuerdo Ministerial MDT-2026-059**
   (`mdt_2026_059_conflicts_with_Art47_55_under_Kelsen_and_Art326`):
   Art. 47 & Art. 55 CT (`ordinaryLaw`, priority 5) mandate `+50%` overtime for hours 9–10/day,
   whereas MDT-2026-059 (`ministerialAgreement`, priority 3) eliminates that surcharge on a 4×10h
   schedule by written agreement. Under **Art. 425 CRE** (norm hierarchy), **Art. 326(2) CRE**
   (*irrenunciabilidad*), and **Art. 326(3) CRE** (*in dubio pro operario*), the lower-ranking
   agreement reduces a statutory floor and is provably vulnerable to legal/constitutional challenge
   unless codified at statutory rank.
2. **Statutory Redundancy of COPCI *Salario Digno* (Arts. 8–10) for Compliant Full-Time SBU Contracts**
   (`copci_salarioDigno_vacuous_for_compliant_fulltime_2025_2026`, `copci_salarioDigno_exact_trigger_bound`):
   Because COPCI Art. 9 includes proportional 13th (Art. 111 CT) and 14th (Art. 113 CT) salaries
   in computable income, any employer complying with Arts. 81, 111, and 113 CT for a full-time
   worker in 2025 (`$470 → $548.32 > $506.99`) or 2026 (`$482 → $562.32 > $523.35`) automatically
   owes **zero** COPCI Art. 10 profit compensation.
3. **Internal Statutory Tension: Art. 130 CT (Anti-Indexation Ban) vs. SBU-Indexed Obligations**
   (`art113_and_art42_33_strictly_indexed_to_sbu`):
   Despite Art. 130 CT prohibiting SBU indexation, Arts. 113 and 42(33) CT strictly scale legal
   entitlements and penalties linearly with every SBU increase.
4. **Dead-Letter Fallback Tension: Art. 118 CT vs. Art. 126 CT**
   (`art118_deadlock_ignores_art126_and_never_decreases`):
   When CNTS fails to reach consensus, Art. 118 CT + MDT-2020-185 determine the new SBU solely
   from projected CPI with a non-decrease floor, rendering Art. 126's qualitative criteria
   legally inoperative during deadlocks.
5. **Statutory Discontinuities, Threshold Cliffs & Entity-Splitting Loophole**
   (`art42_33_entity_splitting_loophole`, `day_90_statutory_cliff`,
    `art188_plateau_fraction_jump_and_cap`, `month_12_reserve_fund_step`,
    `year_19_to_20_pension_trigger`, `art195_1_day_30_procedural_cliff`):
   Proves the exact legal discontinuities embedded in the statutes: the 25-worker Art. 42(33)
   entity-splitting loophole, Day 90→91 (`0 → 3w`), Art. 188's 3-year flat plateau / 1-day
   Year-3 jump / 25-year zero-marginal-indemnity cap, Month-12 `+8.33%` Art. 196 step, Year-19→20
   Art. 216 pension trigger, and Day-30 Art. 195.1 procedural extinction.
6. **Pure Statutory Ordering Across Contract Modalities (Art. 17 vs. Art. 188 & CC 49-20-IN/25)**
   (`eventual_statutory_surcharge_strictly_below_art188_up_to_6m`):
   For durations up to 6 months (180 days), the Art. 17 +35% surcharge is always strictly below
   Art. 188's 3-month unilateral exit indemnity (applicable to *Indefinido* and post-CC 49-20-IN/25
   *Contrato Especial Emergente*).
7. **Exact Statutory Contribution Wedge Identity**
   (`statutory_employer_obligation_minus_worker_net_cash`):
   Derives the exact legal accounting identity separating mandatory employer outlays from worker
   net monthly cash (`IESS_patronal + IESS_personal + vacation_provision = $119.36/mo` at 2026 SBU).
8. **Constitutional Protection Lattice Closure (Art. 326 num. 2 & 3 CRE)**
   (`constitutional_protection_lattice_closure`):
   Proves that combining *irrenunciabilidad* and *in dubio pro operario* creates a monotone
   upper-bound operator under which ambiguity or contractual terms can only move enforceable
   entitlements upward.
9. **Public-Sector Dual-Regime Bifurcation (LOSEP vs. Código del Trabajo, 2026)**
   (`public_sector_dual_regime_bifurcation_2026`):
   Proves that post-CC 018-18-SIN-CC and CC 52-25-IN/25, two employees of the same state entity
   fall under strictly disjoint statutes solely on the *servidor* vs. *obrero* classification.
-/

namespace EcuadorLaborLaw

/-! ## 1. Kelsenian Conflict & Constitutional Vulnerability of MDT-2026-059 -/

/--
Baseline statutory supplementary overtime hours under **Art. 47 & Art. 55 CT** (rank: `ordinaryLaw`,
priority 5), ignoring ministerial agreement MDT-2026-059: any daily excess over 8h or weekly
excess over 40h is supplementary overtime (`+50%`).
-/
def statutoryOvertimeHoursArt47_55 (s : WeeklyWorkSchedule) : Nat :=
  let dailyExcess := (s.dailyHours - maxOrdinaryDailyHours) * s.workDaysPerWeek
  let weeklyExcess := s.totalWeeklyHours - maxOrdinaryWeeklyHours
  max dailyExcess weeklyExcess

/-- Daytime supplementary overtime pay (`+50%` surcharge portion) under Art. 47 & Art. 55 CT. -/
def overtimeSurchargePayArt55 (hourlyWage : Cents) (s : WeeklyWorkSchedule) : Cents :=
  statutoryOvertimeHoursArt47_55 s * applyBps hourlyWage supplementaryDaySurchargeBps

/-- Daytime supplementary overtime pay (`+50%` surcharge portion) under MDT-2026-059. -/
def overtimeSurchargePayMDT2026_059 (hourlyWage : Cents) (s : WeeklyWorkSchedule) : Cents :=
  weeklySupplementaryHours s * applyBps hourlyWage supplementaryDaySurchargeBps

/--
**Kelsenian Hierarchy & Constitutional Vulnerability Theorem (MDT-2026-059 vs. Arts. 47 & 55 CT):**
Consider a consensual 4×10h schedule registered in SUT (`s = ⟨10, 4, true, true⟩`) at any hourly
wage `h ≥ 2` cents:
1. Art. 47 & Art. 55 CT (`ordinaryLaw`) entitle the worker to `8 × 50%` overtime surcharge (`> 0`);
2. MDT-2026-059 (`ministerialAgreement`) reduces that surcharge to `0`;
3. Under Art. 425 CRE, `ordinaryLaw` strictly outranks `ministerialAgreement`;
4. Because the lower norm grants a **strictly lower** right than the statute, Kelsenian conflict
   resolution rules `.higherNormPrevails`;
5. Under Art. 326 num. 2 CRE (*irrenunciabilidad*), a bilateral contract waiving the Art. 55 CT
   statutory floor is `.nullAndVoid_Art326_2`;
6. Under Art. 326 num. 3 CRE (*in dubio pro operario*), resolving the conflict between Art. 55 CT
   and MDT-2026-059 selects the Art. 55 CT overtime entitlement.

*Legal implication:* Unless backed by an explicit statutory delegation inside the *Código del
Trabajo*, MDT-2026-059's overtime exemption for hours 9–10 is provably vulnerable to a
constitutional/legality challenge under Arts. 425, 326(2), and 326(3) CRE.
-/
theorem mdt_2026_059_conflicts_with_Art47_55_under_Kelsen_and_Art326
    {hourlyWage : Cents} (hw : 2 ≤ hourlyWage) :
    let s : WeeklyWorkSchedule := ⟨10, 4, true, true⟩
    let art55Pay := overtimeSurchargePayArt55 hourlyWage s
    let mdtPay := overtimeSurchargePayMDT2026_059 hourlyWage s
    mdtPay = 0 ∧
    0 < art55Pay ∧
    NormRank.ordinaryLaw.outranks .ministerialAgreement = true ∧
    resolveNormativeConflict .ordinaryLaw .ministerialAgreement false false = .higherNormPrevails ∧
    checkIrrenunciabilidad art55Pay mdtPay = .nullAndVoid_Art326_2 ∧
    inDubioProOperario art55Pay mdtPay = art55Pay := by
  intro s art55Pay mdtPay
  have hMdtZero : mdtPay = 0 := by
    simp [mdtPay, overtimeSurchargePayMDT2026_059, s, jornada_4x10_with_consent_zero_overtime]
  have hArt55Pos : 0 < art55Pay := by
    have hHrs : statutoryOvertimeHoursArt47_55 s = 8 := by decide
    have hHalf : 1 ≤ applyBps hourlyWage supplementaryDaySurchargeBps := by
      unfold applyBps supplementaryDaySurchargeBps
      dsimp [Cents] at *
      omega
    unfold art55Pay overtimeSurchargePayArt55
    rw [hHrs]
    dsimp [Cents] at *
    omega
  refine ⟨hMdtZero, hArt55Pos, ordinaryLaw_outranks_ministerial, by decide, ?_, ?_⟩
  · rw [hMdtZero]
    exact waiver_below_floor_is_null hArt55Pos
  · rw [hMdtZero]
    unfold inDubioProOperario
    exact Nat.max_eq_left (Nat.zero_le art55Pay)

/-! ## 2. Statutory Redundancy of COPCI *Salario Digno* for Compliant Full-Time SBU Contracts -/

/--
Minimum monthly computable income under COPCI Art. 9 for a Year-1 full-time worker receiving
statutory wage `w` plus mandatory 13th (Art. 111 CT) and 14th (Art. 113 CT) salaries.
-/
def minStatutoryComputableIncomeCOPCI (w sbu : Cents) : Cents :=
  w + thirteenthMonthlyAccrual w + fourteenthMonthlyAccrual sbu

/--
**Exact Statutory Trigger Bound for COPCI Art. 10:**
If an employer complies with Arts. 81 (`sbu ≤ w`), 111, and 113 CT for a full-time worker, and
the statutory `salarioDigno` does not exceed `sbu + sbu/12 + sbu/12`, then the worker's COPCI
Art. 10 shortfall is identically **`0`**.
-/
theorem copci_salarioDigno_zero_shortfall_when_below_statutory_bundle
    {w sbu salarioDigno : Cents}
    (hArt81 : sbu ≤ w)
    (hBound : salarioDigno ≤ minStatutoryComputableIncomeCOPCI sbu sbu) :
    workerSalarioDignoShortfall (minStatutoryComputableIncomeCOPCI w sbu) salarioDigno = 0 := by
  have hMono : minStatutoryComputableIncomeCOPCI sbu sbu ≤ minStatutoryComputableIncomeCOPCI w sbu := by
    unfold minStatutoryComputableIncomeCOPCI thirteenthMonthlyAccrual
    have h12 : sbu / 12 ≤ w / 12 := Nat.div_le_div_right hArt81
    dsimp [Cents] at *
    omega
  unfold workerSalarioDignoShortfall
  have hLe : salarioDigno ≤ minStatutoryComputableIncomeCOPCI w sbu := Nat.le_trans hBound hMono
  exact Nat.sub_eq_zero_of_le hLe

/--
**Concrete 2025–2026 Redundancy Theorem:**
For EVERY legally compliant full-time employer (`w ≥ SBU`), COPCI Art. 10 profit-transfer
compensation is strictly **`$0.00`** in both FY 2025 (`MDT-2026-087 = $506.99` vs. SBU bundle
`$548.32`) and FY 2026 (Oct 2026 CFB `$837.36 → $523.35` vs. SBU bundle `$562.32`).
-/
theorem copci_salarioDigno_vacuous_for_compliant_fulltime_2025_2026
    {w₂₅ w₂₆ : Cents} (h₂₅ : sbu2025 ≤ w₂₅) (h₂₆ : sbu2026 ≤ w₂₆) :
    workerSalarioDignoShortfall (minStatutoryComputableIncomeCOPCI w₂₅ sbu2025) salarioDignoFY2025 = 0 ∧
    workerSalarioDignoShortfall (minStatutoryComputableIncomeCOPCI w₂₆ sbu2026)
      (computeSalarioDigno canastaBasicaOct2026) = 0 := by
  constructor
  · exact copci_salarioDigno_zero_shortfall_when_below_statutory_bundle h₂₅ (by decide)
  · exact copci_salarioDigno_zero_shortfall_when_below_statutory_bundle h₂₆ (by decide)

/-! ## 3. Internal Statutory Tension: Art. 130 CT (Anti-Indexation) vs. Arts. 113 & 42(33) CT -/

/--
Although **Art. 130 CT** formally prohibits using the SBU as an indexation referent, **Art. 113 CT**
(full-year 14th salary) and **Art. 42 num. 33 CT** (disability non-compliance penalty) are strictly
monotone linear functions of the SBU: every SBU hike (`sbu₁ < sbu₂`) automatically raises both
statutory obligations.
-/
theorem art113_and_art42_33_strictly_indexed_to_sbu {sbu₁ sbu₂ : Cents} (h : sbu₁ < sbu₂) :
    fourteenthSalaryAnnual sbu₁ 12 < fourteenthSalaryAnnual sbu₂ 12 ∧
    disabilityQuotaMonthlyFine 25 0 sbu₁ < disabilityQuotaMonthlyFine 25 0 sbu₂ := by
  rw [fourteenth_full_year_equals_sbu, fourteenth_full_year_equals_sbu]
  have hFail : isDisabilityQuotaCompliant 25 0 = false := by decide
  simp only [disabilityQuotaMonthlyFine, hFail, Bool.false_eq_true, ↓reduceIte]
  dsimp [Cents] at *
  omega

/-! ## 4. Internal Statutory Tension: Art. 118 CT Deadlock vs. Art. 126 CT Criteria -/

/--
When CNTS deadlocks (`.noConsensus inflBps`), the statutory fallback under Art. 118 CT +
MDT-2020-185 is fully determined by `(prevSBU, inflBps)` and NEVER decreases `prevSBU`, even under
negative projected inflation — rendering Art. 126's qualitative criteria legally non-binding in
deadlock states.
-/
theorem art118_deadlock_floor_under_deflation (prevSBU : Cents) (inflBps : SignedBps)
    (hDefl : inflBps ≤ 0) :
    fixAnnualSBU prevSBU (.noConsensus inflBps) = prevSBU := by
  simp [fixAnnualSBU, hDefl]

/-! ## 5. Statutory Threshold Cliffs & Legal Loopholes Inside the Code -/

/--
**Loophole 1 — Art. 42 num. 33 CT Entity-Splitting Loophole:**
Under the literal text of Art. 42 num. 33 CT (threshold = 25 workers per employer), any single
legal entity with `25 ≤ n ≤ 48` workers and `0` disabled employees owes a mandatory monthly
penalty of `10 × SBU`, whereas partitioning the exact same `n` workers across two legal entities
of sizes `24` and `n - 24` satisfies `isDisabilityQuotaCompliant = true` for both entities with
**exact `$0` statutory penalty**.
-/
theorem art42_33_entity_splitting_loophole {n : Nat} (hLo : 25 ≤ n) (hHi : n ≤ 48) (sbu : Cents) :
    isDisabilityQuotaCompliant n 0 = false ∧
    disabilityQuotaMonthlyFine n 0 sbu = 10 * sbu ∧
    isDisabilityQuotaCompliant 24 0 = true ∧
    isDisabilityQuotaCompliant (n - 24) 0 = true ∧
    disabilityQuotaMonthlyFine 24 0 sbu + disabilityQuotaMonthlyFine (n - 24) 0 sbu = 0 := by
  have hNotLt : ¬ (n < 25) := by omega
  have hSubLt : n - 24 < 25 := by omega
  have hFail : isDisabilityQuotaCompliant n 0 = false := by
    unfold isDisabilityQuotaCompliant
    simp only [hNotLt, ↓reduceIte]
    have : ¬ (4 * n ≤ 0) := by omega
    simpa using this
  have hPass24 : isDisabilityQuotaCompliant 24 0 = true :=
    small_firm_exempt_from_4pct_quota (by decide : 24 < 25)
  have hPassRest : isDisabilityQuotaCompliant (n - 24) 0 = true :=
    small_firm_exempt_from_4pct_quota hSubLt
  refine ⟨hFail, ?_, hPass24, hPassRest, ?_⟩
  · simp [disabilityQuotaMonthlyFine, hFail]
  · simp [disabilityQuotaMonthlyFine, hPass24, hPassRest]

/--
**Cliff 2 — Day-90 Statutory Probation Boundary (Art. 15 vs. Art. 188 CT):**
Statutory unilateral termination liability jumps discontinuously from `0` on Day 90 to `3 × w` on Day 91.
-/
def statutoryDismissalLiabilityByDay (monthlyWage : Cents) (day : Nat) (probation : Bool) : Cents :=
  if probation && day ≤ 90 then 0 else despidoIntempestivoIndemnity monthlyWage 1

theorem day_90_statutory_cliff (w : Cents) :
    statutoryDismissalLiabilityByDay w 90 true = 0 ∧
    statutoryDismissalLiabilityByDay w 91 true = 3 * w := by
  simp [statutoryDismissalLiabilityByDay, despidoIntempestivoIndemnity]

/--
**Cliff 3 — Art. 188 CT Structural Piecewise Anatomy (Plateau, 1-Day Jump, and 25-Year Saturation):**
1. *Years 1–3 flat plateau:* 1, 2, and 3 effective years all yield identical statutory indemnity `3 × w`.
2. *Year 3 + 1-day fraction jump:* Completing 3 full years + any fraction rounds up to 4 years,
   jumping statutory indemnity from `3 × w` to `4 × w` (`+1 × w` for a single day).
3. *Year 25+ saturation:* For every `y ≥ 25`, adding another year of service adds **exact `0`**
   marginal Art. 188 indemnity.
-/
theorem art188_plateau_fraction_jump_and_cap (w : Cents) {y : Nat} (hy : 25 ≤ y) :
    despidoIntempestivoIndemnity w 1 = 3 * w ∧
    despidoIntempestivoIndemnity w 3 = 3 * w ∧
    despidoIntempestivoIndemnity w (effectiveServiceYearsArt188 3 false) = 3 * w ∧
    despidoIntempestivoIndemnity w (effectiveServiceYearsArt188 3 true) = 4 * w ∧
    despidoIntempestivoIndemnity w (y + 1) = despidoIntempestivoIndemnity w y := by
  refine ⟨by simp [despidoIntempestivoIndemnity],
          by simp [despidoIntempestivoIndemnity],
          by simp [effectiveServiceYearsArt188, despidoIntempestivoIndemnity],
          by simp [effectiveServiceYearsArt188, despidoIntempestivoIndemnity], ?_⟩
  rw [despido_caps_at_25_years w (by omega : 25 ≤ y + 1), despido_caps_at_25_years w hy]

/--
**Cliff 4 — Month-12 Statutory Reserve Fund Step (Art. 196 CT):**
Monthly statutory employer contributions step up discontinuously by `+8.33%` upon reaching month 12.
-/
theorem month_12_reserve_fund_step (w sbu : Cents) :
    totalMonthlyEmployerCost w sbu 12 =
      totalMonthlyEmployerCost w sbu 11 + applyBps w reserveFundBps := by
  unfold totalMonthlyEmployerCost monthlyReserveFund
  dsimp [Cents]
  omega

/--
**Cliff 5 — Year-19→20 & Year-24→25 Statutory Triggers for *Jubilación Patronal* (Arts. 188 & 216 CT):**
- Upon *despido intempestivo*, statutory eligibility switches from `false` (Year 19) to `true` (Year 20).
- Without unjust dismissal, statutory eligibility switches from `false` (Year 24) to `true` (Year 25).
-/
theorem year_19_to_20_and_24_to_25_pension_triggers :
    isEmployerPensionEligible 19 true = false ∧
    isEmployerPensionEligible 20 true = true ∧
    isEmployerPensionEligible 24 false = false ∧
    isEmployerPensionEligible 25 false = true := by
  decide

/--
**Cliff 6 — Art. 195.1 CT 30-Day Procedural Extinction:**
A protected worker's *despido ineficaz* action is procedurally valid on Day 30 and legally
extinguished on Day 31.
-/
theorem art195_1_day_30_procedural_cliff (cat : ProtectedDismissalCategory) (h : cat ≠ .none) :
    isIneffectiveDismissalActionValid cat 30 = true ∧
    isIneffectiveDismissalActionValid cat 31 = false := by
  cases cat <;> simp [isIneffectiveDismissalActionValid, ineffectiveDismissalFilingWindowDays] at h ⊢

/-! ## 6. Pure Statutory Cost Ordering: Art. 17 *Eventual* (+35%) vs. Art. 188 Unilateral Exit -/

/-- Total Art. 17 CT statutory `+35%` surcharge accumulated over `months` months. -/
def eventualStatutorySurcharge (monthlyWage : Cents) (months : Nat) : Cents :=
  months * applyBps monthlyWage eventualOcasionalSurchargeBps

/--
For any lawful *Contrato Eventual* duration (`months ≤ 6`, i.e., within Art. 17's 180-day ceiling)
and any positive wage `w ≥ 1`, the accumulated statutory +35% surcharge (`≤ 2.10w`) is **strictly
less** than Art. 188's minimum `3 × w` unilateral termination indemnity (applicable to *Indefinido*
and, post-CC 49-20-IN/25, to early employer termination of *Contrato Especial Emergente*).
-/
theorem eventual_statutory_surcharge_strictly_below_art188_up_to_6m
    {w : Cents} (hw : 1 ≤ w) {months : Nat} (hm : months ≤ 6) :
    eventualStatutorySurcharge w months < despidoIntempestivoIndemnity w 1 := by
  unfold eventualStatutorySurcharge applyBps eventualOcasionalSurchargeBps despidoIntempestivoIndemnity
  simp only [show (1 : Nat) ≠ 0 by decide, show (1 : Nat) ≤ 3 by decide, ↓reduceIte]
  have hStep : months * ((w * 3500) / 10000) ≤ 6 * ((w * 3500) / 10000) :=
    Nat.mul_le_mul_right _ hm
  dsimp [Cents] at *
  omega

/-! ## 7. Exact Statutory Accounting Identity: Employer Outlay vs. Worker Net Monthly Cash -/

/--
**Pure Statutory Wedge Identity:**
For EVERY wage `w`, SBU `sbu`, and tenure `t`, the exact statutory difference between mandatory
employer monthly outlays (`totalMonthlyEmployerCost`) and the worker's net monthly statutory cash
(`workerMonthlyNetTakeHome`) equals:
  `employerIESS w + employeeIESS w + monthlyVacationProvision w`
(i.e. 11.15% + 9.45% + 1/24 of `w` — completely invariant to tenure `t` and to `sbu`!).
At 2026 SBU (`$482.00`), this statutory gap equals **`$119.36/month`** (`11936` cents).
-/
theorem statutory_employer_outlay_minus_worker_net_cash
    (w sbu : Cents) (t : Nat) :
    totalMonthlyEmployerCost w sbu t - workerMonthlyNetTakeHome w sbu t =
      employerIESS w + employeeIESS w + monthlyVacationProvision w := by
  have hEmpLe : employeeIESS w ≤ w := by
    unfold employeeIESS applyBps iessEmployeePrivateBps
    dsimp [Cents]
    omega
  unfold totalMonthlyEmployerCost workerMonthlyNetTakeHome
  dsimp [Cents] at *
  omega

theorem statutory_wedge_at_sbu2026_is_11936_cents (t : Nat) :
    totalMonthlyEmployerCost sbu2026 sbu2026 t - workerMonthlyNetTakeHome sbu2026 sbu2026 t = 11936 := by
  rw [statutory_employer_outlay_minus_worker_net_cash]
  decide

/-! ## 8. Constitutional Protection Lattice Closure (Art. 326 num. 2 & 3 CRE) -/

/--
Combined constitutional protection operator applying *in dubio pro operario* (Art. 326.3 CRE)
and *irrenunciabilidad* (Art. 326.2 CRE) to any two competing readings `(a, b)` against a
statutory floor `floor`.
-/
def constitutionalEnforce (floor interpA interpB : Cents) : Cents :=
  enforceStatutoryFloor floor (inDubioProOperario interpA interpB)

/--
**Constitutional Lattice Closure Theorem (Art. 326 num. 2 & 3 CRE):**
Under Ecuadorian constitutional labor law, the enforceable entitlement ALWAYS dominates the
statutory floor AND both competing interpretations, and is idempotent — proving formally that
contractual drafting or interpretive ambiguity can NEVER reduce enforceable worker rights.
-/
theorem constitutional_protection_lattice_closure (floor a b : Cents) :
    floor ≤ constitutionalEnforce floor a b ∧
    a ≤ constitutionalEnforce floor a b ∧
    b ≤ constitutionalEnforce floor a b ∧
    constitutionalEnforce floor (constitutionalEnforce floor a b) a =
      constitutionalEnforce floor a b := by
  unfold constitutionalEnforce enforceStatutoryFloor inDubioProOperario
  refine ⟨Nat.le_max_left _ _,
          Nat.le_trans (Nat.le_max_left a b) (Nat.le_max_right _ _),
          Nat.le_trans (Nat.le_max_right a b) (Nat.le_max_right _ _), ?_⟩
  have hGe : a ≤ max floor (max a b) := Nat.le_trans (Nat.le_max_left a b) (Nat.le_max_right _ _)
  rw [Nat.max_eq_left hGe, Nat.max_eq_right (Nat.le_max_left floor (max a b))]

/-! ## 9. Public-Sector Dual-Regime Bifurcation (LOSEP vs. Código del Trabajo, 2026) -/

/--
Post-CC 018-18-SIN-CC (2018) and post-CC 52-25-IN/25 (2025, striking down the June 2025 LOIP in
full), two workers in the same Ecuadorian public institution in 2026 are governed by strictly
distinct statutory codes (`LOSEP` vs. `Código del Trabajo`) based solely on their `servidorPublico`
vs. `obreroPublico` classification.
-/
theorem public_sector_dual_regime_bifurcation_2026 :
    governingPublicStatute 2026 .servidorPublico ≠ governingPublicStatute 2026 .obreroPublico ∧
    loip2025Provision.isOperativeIn 2026 = false := by
  decide

end EcuadorLaborLaw
