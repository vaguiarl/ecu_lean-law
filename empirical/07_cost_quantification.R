#!/usr/bin/env Rscript
# ==============================================================================
# Aggregate Cost Quantification of Ecuador's Model-Free Labor Law Inefficiencies
# Exact 2026 National Population Weighting (Equal-Month Normalized ENEMDU Jan-Nov
# 2026, correcting INEC's 1/3 quarterly weight scaling in Q1/Q2!) + Full INEC
# REEM 2025 Universe (1,241,279 firms) + BCE 2025/2026 Official GDP ($130.32B /
# ~$134.5B est. 2026).
#
# Separates strictly:
#   (A) Pure Model-Free Accounting / Statutory Transfers & FTE Job Equivalents
#   (B) Reduced-Form Deadweight Loss (Harberger / Kleven / GLV 2016 AER)
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
  library(lmtest)
  library(sandwich)
})

PROC_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed"
RES_DIR  <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/results"

sal   <- read.csv(file.path(PROC_DIR, "enemdu_2026_salaried.csv"), stringsAsFactors = FALSE)
unemp <- read.csv(file.path(PROC_DIR, "enemdu_2026_unemployed.csv"), stringsAsFactors = FALSE)
f25   <- read.csv(file.path(PROC_DIR, "reem_2025_firms_5_120.csv"), stringsAsFactors = FALSE)
c25   <- read.csv(file.path(PROC_DIR, "reem_2025_counts.csv"), stringsAsFactors = FALSE)

# Exact monthly population scaling:
# INEC Q1 (202601-202603) & Q2 (202604-202606) quarterly files divide monthly fexp by 3
# so each quarter sums to ~19.06M (1 full population), whereas Jul-Nov monthly files each
# sum to ~19.18M (1 full population each). Multiplying Q1/Q2 fexp by 3 puts all 11 months
# on exact equal national-population footing (~19.15M/month)!
sal   <- sal   %>% mutate(w_eq = ifelse(periodo <= 202606, fexp * 3.0, fexp))
unemp <- unemp %>% mutate(w_eq = ifelse(periodo <= 202606, fexp * 3.0, fexp))

N_MONTHS <- length(unique(sal$periodo)) # 11 months (Jan-Nov 2026)
nat_pop  <- function(df) sum(df$w_eq, na.rm = TRUE) / N_MONTHS

# Official Macroeconomic Benchmarks (BCE 2025 Preliminary & 2026 Projected)
GDP_2025_BCE  <- 130.321e9  # Official BCE 2025 nominal GDP: $130,320.6M
GDP_2026_EST  <- 135.0e9    # Conservative 2026 nominal GDP (+2.6% real + ~1% deflator)

# Lean-verified 2026 Statutory Constants
SBU_2026      <- 482.00
COST_Y1_2026  <- 636.13
COST_Y2_2026  <- 676.29
IESS_TOT_PCT  <- 0.2060     # 11.15% employer + 9.45% employee
WEEKS_YR      <- 50         # 52 weeks minus 15 days statutory vacation

cat("======================================================================\n")
cat("EQUAL-MONTH-WEIGHTED 2026 NATIONAL SALARIED WORKFORCE (JAN-NOV 2026)\n")
cat("======================================================================\n")
for (g in c("Private_Formal", "Public", "Private_Informal", "Other_Salaried")) {
  sub <- sal %>% filter(group_sector == g)
  cat(sprintf("  %-18s: %10s workers (sample N=%6d)\n",
              g, format(round(nat_pop(sub)), big.mark=","), nrow(sub)))
}
tot_priv_sal <- nat_pop(sal %>% filter(p42 == 2))
tot_pf       <- nat_pop(sal %>% filter(group_sector == "Private_Formal"))
tot_pinf     <- nat_pop(sal %>% filter(group_sector == "Private_Informal"))
cat(sprintf("  Total Private Salaried (p42=2): %s (Formality = %.1f%%)\n",
            format(round(tot_priv_sal), big.mark=","), 100 * tot_pf / tot_priv_sal))

# Quick verification that key ENEMDU rates/RD estimates are invariant under equal-month weights!
pf_chk <- sal %>% filter(group_sector == "Private_Formal", !is.na(p51a), p51a > 0)
cat(sprintf("  [Weighting check] Priv Formal >40h (equal-month w_eq) = %.2f%% (prev raw fexp = 23.26%%)\n",
            100 * weighted.mean(pf_chk$p51a > 40, pf_chk$w_eq)))
pinf_ft_chk <- sal %>% filter(group_sector == "Private_Informal", !is.na(p51a), p51a >= 35, !is.na(w_gross), w_gross > 0, w_gross <= 5000)
cat(sprintf("  [Weighting check] Priv Informal FT in [$482,$676.29) (w_eq) = %.2f%% (prev = 38.06%%)\n",
            100 * weighted.mean(pinf_ft_chk$w_gross >= 482 & pinf_ft_chk$w_gross < COST_Y2_2026, pinf_ft_chk$w_eq)))

# ==============================================================================
# CHANNEL 1: 240-HOUR DIVISOR OVERTIME PARADOX (ENEMDU 2026)
# ==============================================================================
cat("\n======================================================================\n")
cat("CHANNEL 1: 240-HOUR DIVISOR OVERTIME PARADOX (PRIVATE FORMAL, 2026)\n")
cat("======================================================================\n")
pf_hr    <- sal %>% filter(group_sector == "Private_Formal", !is.na(p51a), p51a > 0, !is.na(w_gross), w_gross > 0)
pf_gt40  <- pf_hr %>% filter(p51a > 40)
pf_41_52 <- pf_hr %>% filter(p51a >= 41, p51a <= 52)

n_pf_gt40   <- nat_pop(pf_gt40)
wk_ex_all   <- sum(pf_gt40$w_eq * (pf_gt40$p51a - 40)) / N_MONTHS
wk_ex_cap12 <- sum(pf_gt40$w_eq * pmin(12, pf_gt40$p51a - 40)) / N_MONTHS
wk_ex_band  <- sum(pf_41_52$w_eq * (pf_41_52$p51a - 40)) / N_MONTHS

fte_all     <- wk_ex_all / 40
fte_cap12   <- wk_ex_cap12 / 40
fte_band    <- wk_ex_band / 40

# 1A. Pure Statutory 240h-Divisor Transfer (comparing legal Ecuador Art. 55 vs genuine +50% FLSA 173.33h!)
stat_disc_all_yr <- sum(pf_gt40$w_eq * (pf_gt40$p51a - 40) * WEEKS_YR * pf_gt40$w_gross * (1.5/173.3333 - 1.5/240)) / N_MONTHS
stat_disc_c12_yr <- sum(pf_gt40$w_eq * pmin(12, pf_gt40$p51a - 40) * WEEKS_YR * pf_gt40$w_gross * (1.5/173.3333 - 1.5/240)) / N_MONTHS

# 1B. Observed Uncompensated Overtime ("Horario Normal" p26=1 while p24 > 40!)
pf_unpaid <- sal %>% filter(group_sector == "Private_Formal", !is.na(p24), p24 > 40, p26 == 1, !is.na(w_gross), w_gross > 0)
n_unpaid_ot <- nat_pop(pf_unpaid)
unpaid_ot_ecu_yr  <- sum(pf_unpaid$w_eq * (pf_unpaid$p24 - 40) * WEEKS_YR * pf_unpaid$w_gross * (1.5/240)) / N_MONTHS
unpaid_ot_flsa_yr <- sum(pf_unpaid$w_eq * (pf_unpaid$p24 - 40) * WEEKS_YR * pf_unpaid$w_gross * (1.5/173.3333)) / N_MONTHS
iess_loss_ot_yr   <- unpaid_ot_ecu_yr * IESS_TOT_PCT

# 1C. Structural Harberger Misallocation / Hours-Distortion DWL of subsidizing overtime vs hiring:
# Because Art. 55 + Art. 113 turns a intended +50% penalty into a -6% to -11% cost discount (effectively a
# ~35%-55% relative distortion vs international +50% standard), firms distort the hours/headcount margin!
# Conservative micro-DWL on excess hours (0.5 * distortion_rate * excess_hours_wage_bill, where relative
# marginal price distortion vs true +50% = 27.8% pure statutory divisor + 6% Art. 113 lump-sum = 33.8%):
# Wait: excess_hours_wage_bill at straight time = sum(w_eq * (p51a-40) * 50 * w_gross/173.33)
ex_hrs_straight_yr <- sum(pf_gt40$w_eq * (pf_gt40$p51a - 40) * WEEKS_YR * (pf_gt40$w_gross / 173.3333)) / N_MONTHS
# If 25%-50% of excess hours are legally induced by the missing overtime penalty (remember Public is 3.7% vs PF 23.0%!),
# Harberger DWL = 0.5 * (0.338) * (0.25..0.50) * ex_hrs_straight_yr:
dwl_ot_low  <- 0.5 * 0.338 * 0.25 * ex_hrs_straight_yr
dwl_ot_high <- 0.5 * 0.338 * 0.50 * ex_hrs_straight_yr

cat(sprintf("  Private Formal workers >40h/wk (p51a)       : %s workers (%.2f%% of %s)\n",
            format(round(n_pf_gt40), big.mark=","), 100*n_pf_gt40/tot_pf, format(round(tot_pf), big.mark=",")))
cat(sprintf("  Total weekly excess hours (>40h)            : %s hrs/wk (avg +%.2f hrs/worker)\n",
            format(round(wk_ex_all), big.mark=","), wk_ex_all / n_pf_gt40))
cat(sprintf("  FTE 40h-Job Equivalents (ALL excess hrs)    : %s FTE jobs (cap 12h: %s | 41-52h band: %s)\n",
            format(round(fte_all), big.mark=","), format(round(fte_cap12), big.mark=","), format(round(fte_band), big.mark=",")))
cat(sprintf("  Displaced formal hires (25%%-50%% subst)      : %s to %s formal jobs\n",
            format(round(0.25*fte_all), big.mark=","), format(round(0.50*fte_all), big.mark=",")))
cat(sprintf("  Pure statutory 240h-divisor transfer vs FLSA: $%.1fM/yr (all >40h) | $%.1fM/yr (cap 12h)\n",
            stat_disc_all_yr/1e6, stat_disc_c12_yr/1e6))
cat(sprintf("  Workers >40h under 'Horario Normal' (p26=1) : %s workers\n", format(round(n_unpaid_ot), big.mark=",")))
cat(sprintf("  Uncompensated OT transfer (Art.55 rate)     : $%.1fM/yr (at FLSA +50%%: $%.1fM/yr)\n",
            unpaid_ot_ecu_yr/1e6, unpaid_ot_flsa_yr/1e6))
cat(sprintf("  Foregone IESS revenue on uncompensated OT   : $%.1fM/yr (20.6%% combined rate)\n", iess_loss_ot_yr/1e6))
cat(sprintf("  Straight-time value of excess hours         : $%.1fM/yr | Harberger DWL (25%%-50%% induced): $%.1fM-$%.1fM/yr\n",
            ex_hrs_straight_yr/1e6, dwl_ot_low/1e6, dwl_ot_high/1e6))

# ==============================================================================
# CHANNEL 2: SBU ($482) + REGRESSIVE WEDGE EXCLUSION BAND [$482, $676.29)
# ==============================================================================
cat("\n======================================================================\n")
cat("CHANNEL 2: SBU ($482) & EXCLUSION BAND [$482, $676.29) (ENEMDU 2026)\n")
cat("======================================================================\n")
pinf_ft    <- sal %>% filter(group_sector == "Private_Informal", !is.na(p51a), p51a >= 35, !is.na(w_gross), w_gross > 0, w_gross <= 5000)
n_pinf_ft  <- nat_pop(pinf_ft)
pinf_lt482 <- pinf_ft %>% filter(w_gross < 482)
pinf_band  <- pinf_ft %>% filter(w_gross >= 482, w_gross < COST_Y2_2026)
pinf_ge676 <- pinf_ft %>% filter(w_gross >= COST_Y2_2026)

n_lt482    <- nat_pop(pinf_lt482)
n_band     <- nat_pop(pinf_band)
n_ge676    <- nat_pop(pinf_ge676)

payroll_band_yr    <- sum(pinf_band$w_eq * pinf_band$w_gross * 12) / N_MONTHS
iess_loss_band_yr  <- payroll_band_yr * IESS_TOT_PCT
payroll_ft_inf_yr  <- sum(pinf_ft$w_eq * pinf_ft$w_gross * 12) / N_MONTHS
iess_loss_ft_inf   <- payroll_ft_inf_yr * IESS_TOT_PCT

# Harberger welfare loss on the [$482, $676.29) exclusion band:
# A worker earning w in [$482, $676.29) in informal employment has marginal product MPL < $676.29;
# the formal-informal wedge ($194.29/mo = $2,331.48/yr) destroys the formalization surplus
# averaging 0.5 * $194.29/mo ($1,165.74/yr) per marginal worker prevented from formalizing!
# Discounted for partial worker valuation of deferred 13th/14th/IESS (theta = 0.5 -> net tax wedge = 50% of full wedge;
# theta = 0.0 -> 100% of full statutory wedge):
dwl_band_full <- n_band * 0.5 * (COST_Y2_2026 - SBU_2026) * 12
dwl_band_half <- 0.5 * dwl_band_full

# Total Private Formal Annual Gross Payroll (ENEMDU 2026 equal-month weighted!)
pf_payroll_yr <- sum(sal$w_eq[sal$group_sector=="Private_Formal" & !is.na(sal$w_gross) & sal$w_gross>0] *
                     sal$w_gross[sal$group_sector=="Private_Formal" & !is.na(sal$w_gross) & sal$w_gross>0] * 12) / N_MONTHS

cat(sprintf("  Full-time Private Informal workers (p51a>=35): %s workers\n", format(round(n_pinf_ft), big.mark=",")))
cat(sprintf("    - Below SBU (<$482)                        : %s (%.1f%%)\n", format(round(n_lt482), big.mark=","), 100*n_lt482/n_pinf_ft))
cat(sprintf("    - Inside Exclusion Band [$482, $676.29)    : %s (%.1f%%) | Annual Cash Payroll = $%.2fB\n",
            format(round(n_band), big.mark=","), 100*n_band/n_pinf_ft, payroll_band_yr/1e9))
cat(sprintf("    - Above $676.29                            : %s (%.1f%%)\n", format(round(n_ge676), big.mark=","), 100*n_ge676/n_pinf_ft))
cat(sprintf("  Foregone IESS revenue from [$482,$676.29) band: $%.1fM/yr (all FT private informal: $%.1fM/yr)\n",
            iess_loss_band_yr/1e6, iess_loss_ft_inf/1e6))
cat(sprintf("  Exclusion-band Harberger DWL (50%%-100%% wedge) : $%.1fM to $%.1fM/yr\n",
            dwl_band_half/1e6, dwl_band_full/1e6))
cat(sprintf("  Ref: ENEMDU 2026 Total Priv. Formal Payroll   : $%.2fB/yr\n", pf_payroll_yr/1e9))

# ==============================================================================
# CHANNEL 3: FORMAL PART-TIME EXTINCTION (<=30h/wk, ENEMDU 2026)
# ==============================================================================
cat("\n======================================================================\n")
cat("CHANNEL 3: FORMAL PART-TIME EXTINCTION (<=30h/wk, ENEMDU 2026)\n")
cat("======================================================================\n")
pinf_pt <- sal %>% filter(group_sector == "Private_Informal", !is.na(p51a), p51a > 0, p51a <= 30)
pf_pt   <- sal %>% filter(group_sector == "Private_Formal", !is.na(p51a), p51a > 0, p51a <= 30)
n_pinf_pt     <- nat_pop(pinf_pt)
n_pinf_pt_fem <- nat_pop(pinf_pt %>% filter(p02 == 2))
n_pf_pt       <- nat_pop(pf_pt)

cf_pt_small   <- tot_pf * (0.0736 - (n_pf_pt / tot_pf))
cf_pt_oecd    <- tot_pf * (0.1200 - (n_pf_pt / tot_pf))

pt_inf_pay_yr <- sum(pinf_pt$w_eq[!is.na(pinf_pt$w_gross) & pinf_pt$w_gross > 0] *
                     pinf_pt$w_gross[!is.na(pinf_pt$w_gross) & pinf_pt$w_gross > 0] * 12) / N_MONTHS
iess_loss_pt_yr <- pt_inf_pay_yr * IESS_TOT_PCT

# Harberger welfare loss from part-time formalization wedge (our controlled penalty = -46.7 pp formality!
# Conservatively, formalizing 46.7% of informal part-timers saves 0.5 * wedge on their ~$2,500/yr earnings):
dwl_pt_low  <- 0.5 * 0.20 * 0.467 * pt_inf_pay_yr  # 20% net wedge
dwl_pt_high <- 0.5 * 0.40 * 0.467 * pt_inf_pay_yr  # 40% statutory wedge

cat(sprintf("  Informal Private Part-Time (<=30h) workers : %s (%s = %.1f%% women)\n",
            format(round(n_pinf_pt), big.mark=","), format(round(n_pinf_pt_fem), big.mark=","), 100*n_pinf_pt_fem/n_pinf_pt))
cat(sprintf("  Formal Private Part-Time (<=30h) workers   : %s (%.2f%% of formal private)\n",
            format(round(n_pf_pt), big.mark=","), 100*n_pf_pt/tot_pf))
cat(sprintf("  Missing formal part-time jobs (7.4%%-12%%)   : %s to %s formal part-time jobs\n",
            format(round(cf_pt_small), big.mark=","), format(round(cf_pt_oecd), big.mark=",")))
cat(sprintf("  Informal Part-Time Annual Payroll          : $%.1fM/yr (IESS gap at 46.7%% RD penalty: $%.1fM/yr; 100%%: $%.1fM/yr)\n",
            pt_inf_pay_yr/1e6, 0.467*iess_loss_pt_yr/1e6, iess_loss_pt_yr/1e6))
cat(sprintf("  Part-time wedge Harberger DWL (20%%-40%%)    : $%.1fM to $%.1fM/yr\n",
            dwl_pt_low/1e6, dwl_pt_high/1e6))

# ==============================================================================
# CHANNEL 4: ART. 42.33 & FIRM-SIZE NOTCHES — REEM 2025 UNIVERSE + GLV (2016 AER)
# ==============================================================================
cat("\n======================================================================\n")
cat("CHANNEL 4: REEM 2025 FIRM-SIZE NOTCHES (N=10, 25, 50, 100) & GLV MACRO\n")
cat("======================================================================\n")
glv_2025 <- function(df_counts, cutoff, win_lo, win_hi, b_lo, h_hi, deg = 3) {
  sub <- data.frame(N = win_lo:win_hi) %>%
    left_join(df_counts %>% select(N, count), by = "N") %>%
    mutate(count = ifelse(is.na(count), 0, count), logN = log(N))
  in_excl  <- sub$N >= b_lo & sub$N <= h_hi
  in_bunch <- sub$N >= b_lo & sub$N <= (cutoff - 1)
  in_hole  <- sub$N >= cutoff & sub$N <= h_hi
  m <- lm(log(count) ~ poly(logN, deg, raw = TRUE), data = sub[!in_excl & sub$count > 0, ])
  cf <- exp(predict(m, newdata = sub)) * mean(exp(residuals(m)))
  M_firms <- sum(cf[in_hole] - sub$count[in_hole])
  B_firms <- sum(sub$count[in_bunch] - cf[in_bunch])
  jobs_hole  <- sum(sub$N[in_hole]  * (cf[in_hole] - sub$count[in_hole]))
  jobs_bunch <- sum(sub$N[in_bunch] * (sub$count[in_bunch] - cf[in_bunch]))
  list(M_firms = M_firms, B_firms = B_firms, jobs_hole = jobs_hole, jobs_bunch = jobs_bunch,
       net_jobs = jobs_hole - jobs_bunch)
}

priv25_c <- c25 %>% filter(metric == "empleo_ult", forma_grp == "Privado_All")
r25  <- glv_2025(priv25_c, 25,  11, 48,  22, 28,  deg = 3)
r50  <- glv_2025(priv25_c, 50,  30, 72,  47, 53,  deg = 3)
r100 <- glv_2025(priv25_c, 100, 76, 125, 97, 103, deg = 2)

f25_clean <- f25 %>%
  mutate(
    sales = ifelse(!is.na(ventas_totales_rimpe) & ventas_totales_rimpe > 0, ventas_totales_rimpe,
                   ifelse(!is.na(ventas_totales) & ventas_totales > 0, ventas_totales, NA_real_)),
    rem = ifelse(!is.na(remuneraciones) & remuneraciones > 0, remuneraciones, NA_real_)
  )
s25 <- f25_clean %>% filter(forma_grp != "Publico", empleo_ult >= 22, empleo_ult <= 28)
med_rem_25   <- median(s25$rem / s25$empleo_ult, na.rm = TRUE)
mean_rem_25  <- mean(s25$rem / s25$empleo_ult, na.rm = TRUE)
med_sal_25   <- median(s25$sales / s25$empleo_ult, na.rm = TRUE)

gross_hole_jobs <- r25$jobs_hole + r50$jobs_hole + r100$jobs_hole
net_hole_jobs   <- max(0, r25$net_jobs) + max(0, r50$net_jobs) + max(0, r100$net_jobs)

cat(sprintf("  Local missing firms in holes [25-28, 50-53, 100-103]: %.0f + %.0f + %.0f = %.0f firms\n",
            r25$M_firms, r50$M_firms, r100$M_firms, r25$M_firms + r50$M_firms + r100$M_firms))
cat(sprintf("  Local missing jobs (gross hole | net un-bunched)    : %s gross | %s net\n",
            format(round(gross_hole_jobs), big.mark=","), format(round(net_hole_jobs), big.mark=",")))
cat(sprintf("  Direct local payroll in missing holes (med->mean)   : $%.1fM to $%.1fM/yr (sales: $%.1fM/yr)\n",
            gross_hole_jobs * med_rem_25 / 1e6, gross_hole_jobs * mean_rem_25 / 1e6,
            gross_hole_jobs * med_sal_25 / 1e6))

# ==============================================================================
# CHANNEL 5: IESS SEGURO DE DESEMPLEO 60-DAY CLIFF (ENEMDU 2026)
# ==============================================================================
cat("\n======================================================================\n")
cat("CHANNEL 5: IESS SEGURO DE DESEMPLEO 60-DAY CLIFF (ENEMDU 2026)\n")
cat("======================================================================\n")
u_invol <- unemp %>% filter(p37 == 1, p42 == 2, p38 %in% c(1, 2, 5), !is.na(p39), p39 >= 1, p39 <= 52)
n_u_invol <- nat_pop(u_invol)
# Verify DiD on equal-month weights!
u_did <- unemp %>% filter(p37 == 1, p42 == 2, p38 %in% c(1, 2, 3, 5, 6), !is.na(p39), p39 >= 1, p39 <= 52) %>%
  mutate(invol = as.numeric(p38 %in% c(1, 2, 5)), in_8_12 = as.numeric(p39 >= 8 & p39 <= 12))
fit_u_eq <- lm(in_8_12 ~ invol + factor(nnivins) + p03 + factor(p02) + factor(area) + factor(periodo),
               data = u_did, weights = w_eq)
ct_u_eq <- coeftest(fit_u_eq, vcov = vcovCL(fit_u_eq, cluster = u_did$upm, type = "HC1"))
did_eq <- ct_u_eq["invol", 1]
cat(sprintf("  [Weighting check] Controlled UI [8-12w] DiD (equal-month w_eq): %+.4f (SE=%.4f, t=%+.2f, p=%.4f)\n",
            did_eq, ct_u_eq["invol", 2], ct_u_eq["invol", 3], ct_u_eq["invol", 4]))

ex_u_low  <- 0.0886 * n_u_invol   # pure despido
ex_u_base <- did_eq * n_u_invol   # equal-month controlled DiD
ui_loss_low  <- ex_u_low  * SBU_2026 * 12
ui_loss_high <- ex_u_base * 703.2 * 12

cat(sprintf("  Avg monthly stock of involuntarily unemployed priv. salaried: %s workers\n", format(round(n_u_invol), big.mark=",")))
cat(sprintf("  Excess steady-state unemployment (Little's Law)             : %s to %s person-years/yr\n",
            format(round(ex_u_low), big.mark=","), format(round(ex_u_base), big.mark=",")))
cat(sprintf("  Foregone labor output ($482/mo SBU -> $703/mo mean)         : $%.1fM to $%.1fM/yr\n",
            ui_loss_low/1e6, ui_loss_high/1e6))

# ==============================================================================
# CONSOLIDATED SUMMARY TABLE (% OF 2025/2026 ECUADOR GDP)
# ==============================================================================
cat("\n======================================================================\n")
cat("CONSOLIDATED ANNUAL COST SUMMARY (USD MILLIONS & % OF BCE GDP $130.3B)\n")
cat("======================================================================\n")
cat(sprintf("  A. PURE FISCAL / IESS CONTRIBUTION LEAKAGE (ZERO DWL ASSUMPTIONS):\n"))
cat(sprintf("     - Uncompensated >40h formal OT (20.6%% IESS)        : $%6.1fM/yr\n", iess_loss_ot_yr/1e6))
cat(sprintf("     - Exclusion band [$482,$676.29) (20.6%% IESS)       : $%6.1fM/yr\n", iess_loss_band_yr/1e6))
cat(sprintf("     - Informal part-time <=30h (at 46.7%% RD gap, 20.6%%): $%6.1fM/yr\n", 0.467*iess_loss_pt_yr/1e6))
tot_iess_leak <- (iess_loss_ot_yr + iess_loss_band_yr + 0.467*iess_loss_pt_yr) / 1e6
cat(sprintf("     TOTAL DIRECT IESS FISCAL LEAKAGE (3 channels)      : $%6.1fM/yr (%.2f%% of GDP)\n",
            tot_iess_leak, 100 * tot_iess_leak / (GDP_2025_BCE/1e6)))

cat(sprintf("\n  B. DIRECT LABOR-MARKET TRANSFERS & MISALLOCATED PAYROLL:\n"))
cat(sprintf("     - Pure 240h-divisor statutory OT transfer vs FLSA  : $%6.1fM - $%6.1fM/yr\n", stat_disc_c12_yr/1e6, stat_disc_all_yr/1e6))
cat(sprintf("     - Uncompensated formal >40h ('horario normal')     : $%6.1fM/yr (at Art.55 rate)\n", unpaid_ot_ecu_yr/1e6))
cat(sprintf("     - Local REEM 2025 missing-hole payroll (25/50/100) : $%6.1fM - $%6.1fM/yr\n", gross_hole_jobs*med_rem_25/1e6, gross_hole_jobs*mean_rem_25/1e6))

cat(sprintf("\n  C. CONSERVATIVE DIRECT WELFARE / DEADWEIGHT LOSS (MICRO HARBERGER + LITTLE'S LAW):\n"))
cat(sprintf("     - Ch.1 Overtime hours distortion DWL               : $%6.1fM - $%6.1fM/yr\n", dwl_ot_low/1e6, dwl_ot_high/1e6))
cat(sprintf("     - Ch.2 Exclusion band [$482,$676.29) Harberger DWL : $%6.1fM - $%6.1fM/yr\n", dwl_band_half/1e6, dwl_band_full/1e6))
cat(sprintf("     - Ch.3 Part-time formalization Harberger DWL       : $%6.1fM - $%6.1fM/yr\n", dwl_pt_low/1e6, dwl_pt_high/1e6))
cat(sprintf("     - Ch.5 IESS 60-day UI cliff lost output            : $%6.1fM - $%6.1fM/yr\n", ui_loss_low/1e6, ui_loss_high/1e6))
micro_dwl_lo <- (dwl_ot_low + dwl_band_half + dwl_pt_low + ui_loss_low) / 1e6
micro_dwl_hi <- (dwl_ot_high + dwl_band_full + dwl_pt_high + ui_loss_high) / 1e6
cat(sprintf("     SUBTOTAL MICRO DWL (excl. REEM upper-tail GLV)     : $%6.1fM - $%6.1fM/yr (%.2f%% - %.2f%% of GDP)\n",
            micro_dwl_lo, micro_dwl_hi, 100*micro_dwl_lo/(GDP_2025_BCE/1e6), 100*micro_dwl_hi/(GDP_2025_BCE/1e6)))

# Save full equal-month-weighted numbers for chart & report!
out_df <- data.frame(
  channel = c("Ch1_Overtime_240h", "Ch2_Exclusion_Band_482_676", "Ch3_PartTime_Extinction",
              "Ch4_REEM_Size_Notches", "Ch5_UI_60Day_Cliff"),
  workers_affected = c(round(n_pf_gt40), round(n_band), round(n_pinf_pt),
                       round(gross_hole_jobs), round(ex_u_base)),
  jobs_displaced_low = c(round(0.25*fte_all), round(0.50*n_band), round(cf_pt_small),
                         round(net_hole_jobs), round(ex_u_low)),
  jobs_displaced_high = c(round(0.50*fte_all), round(n_band), round(cf_pt_oecd),
                          round(gross_hole_jobs), round(ex_u_base)),
  iess_leak_m = c(iess_loss_ot_yr/1e6, iess_loss_band_yr/1e6, 0.467*iess_loss_pt_yr/1e6,
                  gross_hole_jobs*med_rem_25*IESS_TOT_PCT/1e6, 0),
  dwl_low_m  = c(dwl_ot_low/1e6, dwl_band_half/1e6, dwl_pt_low/1e6, gross_hole_jobs*med_rem_25/1e6, ui_loss_low/1e6),
  dwl_high_m = c(dwl_ot_high/1e6, dwl_band_full/1e6, dwl_pt_high/1e6, gross_hole_jobs*mean_rem_25/1e6, ui_loss_high/1e6)
)
write.csv(out_df, file.path(RES_DIR, "cost_quantification_equal_month.csv"), row.names = FALSE)
