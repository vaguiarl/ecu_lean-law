#!/usr/bin/env Rscript
# ==============================================================================
# Formal Quasi-Experimental / RD / Bunching Econometrics on INEC ENEMDU 2026
# Pooled Jan-Nov 2026 (11 monthly waves, N = 301,643 persons; 76,720 salaried;
# 6,110 unemployed).
#
# All standard errors account for INEC two-stage cluster sampling (cluster = upm)
# via sandwich::vcovCL or 500-rep residual/cluster bootstrap.
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
  library(lmtest)
  library(sandwich)
})

set.seed(20261225)
OUT_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/results"
dir.create(OUT_DIR, showWarnings = FALSE, recursive = TRUE)

sal <- read.csv("/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed/enemdu_2026_salaried.csv",
                stringsAsFactors = FALSE)
unemp <- read.csv("/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed/enemdu_2026_unemployed.csv",
                  stringsAsFactors = FALSE)

cat("======================================================================\n")
cat("LOADED ENEMDU 2026 (JAN-NOV 2026 POOLED)\n")
cat(sprintf("  Salaried observations   : %s\n", format(nrow(sal), big.mark=",")))
cat(sprintf("  Unemployed observations : %s\n", format(nrow(unemp), big.mark=",")))
cat("======================================================================\n\n")

# Helper: cluster-robust summary on lm with weights
cl_test <- function(fit, cluster_vec) {
  V <- vcovCL(fit, cluster = cluster_vec, type = "HC1")
  coeftest(fit, vcov = V)
}

# Helper: weighted mean & cluster-robust SE via intercept-only WLS
wmean_se <- function(y, w, cl) {
  ok <- !is.na(y) & !is.na(w) & w > 0 & !is.na(cl)
  if (sum(ok) < 5) return(c(mean = NA, se = NA, n = sum(ok)))
  fit <- lm(y[ok] ~ 1, weights = w[ok])
  ct <- cl_test(fit, cl[ok])
  c(mean = ct[1, 1], se = ct[1, 2], n = sum(ok))
}

# ==============================================================================
# TEST A: 240-HOUR DIVISOR OVERTIME PARADOX (Arts. 47, 55, 69, 113 CT)
# ==============================================================================
cat("######################################################################\n")
cat("TEST A: 240-HOUR DIVISOR OVERTIME PARADOX (ENEMDU 2026, p51a & p24)\n")
cat("######################################################################\n")

sal_hr <- sal %>% filter(!is.na(p51a) & p51a > 0 & !is.na(w_gross) & w_gross > 0)

# A1. Hours distribution by institutional group (weighted)
cat("\n--- A1. Habitual Weekly Hours (p51a) & Wage Structure by Sector ---\n")
for (g in c("Private_Formal", "Public", "Private_Informal", "Other_Salaried")) {
  sub <- sal_hr %>% filter(group_sector == g)
  gt40 <- wmean_se(as.numeric(sub$p51a > 40), sub$fexp, sub$upm)
  band <- wmean_se(as.numeric(sub$p51a >= 41 & sub$p51a <= 52), sub$fexp, sub$upm)
  eq40 <- wmean_se(as.numeric(sub$p51a == 40), sub$fexp, sub$upm)
  gt52 <- wmean_se(as.numeric(sub$p51a > 52), sub$fexp, sub$upm)
  mhr  <- wmean_se(sub$p51a, sub$fexp, sub$upm)
  mw   <- wmean_se(sub$w_gross, sub$fexp, sub$upm)
  mhw  <- wmean_se(sub$hourly_gross, sub$fexp, sub$upm)
  cat(sprintf("%-17s (N=%5d): mean_h=%.2f | ==40h: %.2f%% | >40h: %.2f%% (SE=%.2f) | 41-52h: %.2f%% (SE=%.2f) | >52h: %.2f%% | mean_w=$%.1f | $/h=$%.2f\n",
              g, nrow(sub), mhr["mean"], 100*eq40["mean"],
              100*gt40["mean"], 100*gt40["se"],
              100*band["mean"], 100*band["se"],
              100*gt52["mean"], mw["mean"], mhw["mean"]))
}

# A2. Regressive Art. 113 Incentive Gradient INSIDE Private Formal Sector:
# Lean predicts 240h + lump-sum 14th salary overtime discount is LARGEST near SBU ($482)!
cat("\n--- A2. Private Formal Overtime Share by Gross Monthly Wage Bracket ---\n")
pf <- sal_hr %>%
  filter(group_sector == "Private_Formal", p51a >= 35) %>%
  mutate(wage_bin = cut(w_gross,
                        breaks = c(0, 480, 520, 650, 900, 1400, Inf),
                        labels = c("<$480", "$480-$520 (Near SBU)", "$520-$650",
                                   "$650-$900", "$900-$1400", ">$1400"),
                        right = TRUE))

overtime_grad <- list()
for (b in levels(pf$wage_bin)) {
  sub <- pf %>% filter(wage_bin == b)
  gt40 <- wmean_se(as.numeric(sub$p51a > 40), sub$fexp, sub$upm)
  band <- wmean_se(as.numeric(sub$p51a >= 41 & sub$p51a <= 52), sub$fexp, sub$upm)
  gt52 <- wmean_se(as.numeric(sub$p51a > 52), sub$fexp, sub$upm)
  mhr  <- wmean_se(sub$p51a, sub$fexp, sub$upm)
  cat(sprintf("  %-22s (N=%5d): mean_h=%.2f | >40h=%.2f%% (SE=%.2f) | 41-52h=%.2f%% | >52h=%.2f%%\n",
              b, nrow(sub), mhr["mean"], 100*gt40["mean"], 100*gt40["se"],
              100*band["mean"], 100*gt52["mean"]))
  overtime_grad[[b]] <- data.frame(
    wage_bin = b, n = nrow(sub), mean_h = mhr["mean"],
    pct_gt40 = 100*gt40["mean"], se_gt40 = 100*gt40["se"],
    pct_41_52 = 100*band["mean"], pct_gt52 = 100*gt52["mean"]
  )
}
write.csv(bind_rows(overtime_grad), file.path(OUT_DIR, "testA_overtime_wage_gradient.csv"), row.names = FALSE)

# A3. Regression test of Effective Hourly Wage across the 40h Statutory Overtime Cutoff!
# Under a true +50% FLSA penalty, moving from 40h to 48h raises monthly pay by +30% and
# raises average hourly wage by +8.3% (from w/40 to (w + 8*1.5*w/40)/48 = 1.0833 * w/40).
# Under Ecuador's 240h divisor, moving 40h -> 48h pays (1 + 8*4.333*1.5/240) = 1.217x monthly,
# OR if employers treat 48h as flat SBU/horario normal, hourly wage FALLS by -16.7%!
cat("\n--- A3. Hourly Wage & Monthly Wage Comparison: 40h vs 41-52h vs >52h (Private Formal, controlling for educ/age/sex/sector/month) ---\n")
pf_reg <- sal_hr %>%
  filter(group_sector == "Private_Formal", p51a >= 35, p51a <= 72) %>%
  mutate(
    hr_cat = factor(case_when(
      p51a < 40 ~ "35-39h",
      p51a == 40 ~ "40h_ref",
      p51a <= 48 ~ "41-48h",
      p51a <= 52 ~ "49-52h",
      TRUE ~ "53-72h"
    ), levels = c("40h_ref", "35-39h", "41-48h", "49-52h", "53-72h")),
    log_w = log(w_gross),
    log_hw = log(hourly_gross),
    over40 = as.numeric(p51a > 40),
    excess_h = pmax(0, p51a - 40)
  )

fit_w  <- lm(log_w  ~ hr_cat + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo),
             data = pf_reg, weights = fexp)
fit_hw <- lm(log_hw ~ hr_cat + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo),
             data = pf_reg, weights = fexp)
ct_w  <- cl_test(fit_w, pf_reg$upm)
ct_hw <- cl_test(fit_hw, pf_reg$upm)

cat("Log(Gross Monthly Pay) vs 40h baseline (with educ, age^2, sex, industry, area, month FE):\n")
print(ct_w[grep("^hr_cat", rownames(ct_w)), ])
cat("\nLog(Gross Hourly Wage) vs 40h baseline (same controls):\n")
print(ct_hw[grep("^hr_cat", rownames(ct_hw)), ])

# Marginal slope per extra hour above 40h (40h..52h window)
pf_40_52 <- pf_reg %>% filter(p51a >= 40, p51a <= 52)
fit_slope_w  <- lm(log_w  ~ excess_h + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo),
                   data = pf_40_52, weights = fexp)
fit_slope_hw <- lm(log_hw ~ excess_h + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo),
                   data = pf_40_52, weights = fexp)
cat("\nMarginal elasticity per extra habitual hour in [40h, 52h] (note: true +50% overtime implies +3.75%/hr on monthly pay, +1.25%/hr on avg hourly wage):\n")
cat("  d log(w_gross)/dh  :\n"); print(cl_test(fit_slope_w, pf_40_52$upm)["excess_h", , drop=FALSE])
cat("  d log(hourly_w)/dh :\n"); print(cl_test(fit_slope_hw, pf_40_52$upm)["excess_h", , drop=FALSE])

# A4. p26 Reason for working > 40h (Private Formal with p24 > 40!)
cat("\n--- A4. Self-Reported Reason (p26) for Working >40h Last Week (Private Formal, p24 > 40) ---\n")
pf_gt40_act <- sal %>% filter(group_sector == "Private_Formal", !is.na(p24), p24 > 40, !is.na(p26))
p26_tab <- pf_gt40_act %>%
  group_by(p26) %>%
  summarise(n = n(), w = sum(fexp), .groups = "drop") %>%
  mutate(pct_w = 100 * w / sum(w),
         label = c("1"="Horario normal", "2"="Horas extras", "3"="Exceso trabajo/clientes",
                   "4"="Ingreso suficiente", "5"="Otro")[as.character(p26)])
print(as.data.frame(p26_tab))

# Save exact habitual hours histogram (20..65h) by sector for ggplot2
hr_hist <- sal_hr %>%
  filter(group_sector %in% c("Private_Formal", "Public", "Private_Informal"),
         p51a >= 20, p51a <= 65) %>%
  group_by(group_sector, p51a) %>%
  summarise(n = n(), w = sum(fexp), mean_w = weighted.mean(w_gross, fexp),
            mean_hw = weighted.mean(hourly_gross, fexp), .groups = "drop") %>%
  group_by(group_sector) %>%
  mutate(share = w / sum(w)) %>%
  ungroup()
write.csv(hr_hist, file.path(OUT_DIR, "testA_hours_dist.csv"), row.names = FALSE)

# ==============================================================================
# TEST B: TENURE CLIFFS & DIFFERENCE-IN-DISCONTINUITIES (p45)
# Year 0->1 (Art. 15/196), Year 3->4 (Art. 188 kink), Year 19->20 (Art. 216
# Jubilación Patronal guillotine!), Year 24->25
# ==============================================================================
cat("\n######################################################################\n")
cat("TEST B: TENURE CLIFFS & DIFF-IN-DISCONTINUITIES (p45, Art. 188/216 CT)\n")
cat("######################################################################\n")

sal_t <- sal %>%
  filter(group_sector %in% c("Private_Formal", "Public", "Private_Informal"),
         !is.na(p45), p45 >= 0, p45 <= 40)

# B1. Compute exact tenure density f_g(t) and survival S_g(t) = Pr(T >= t)
ten_df <- sal_t %>%
  group_by(group_sector, p45) %>%
  summarise(n = n(), w = sum(fexp),
            mean_w = weighted.mean(w_gross, fexp, na.rm = TRUE),
            mean_age = weighted.mean(p03, fexp, na.rm = TRUE),
            pct_temp = 100 * weighted.mean(as.numeric(p43 == 3), fexp, na.rm = TRUE),
            .groups = "drop") %>%
  group_by(group_sector) %>%
  mutate(tot_w = sum(w), tot_n = sum(n),
         density = w / tot_w,
         density_raw = n / tot_n) %>%
  arrange(group_sector, p45) %>%
  mutate(surv_w = rev(cumsum(rev(density)))) %>%
  ungroup()
write.csv(ten_df, file.path(OUT_DIR, "testB_tenure_density.csv"), row.names = FALSE)

cat("\n--- B1. Survival Shares S(t) = Pr(Tenure >= t) & Key Tenure Brackets ---\n")
for (g in c("Private_Formal", "Public", "Private_Informal")) {
  sub <- sal_t %>% filter(group_sector == g)
  s0   <- weighted.mean(sub$p45 == 0, sub$fexp)
  s1_3 <- weighted.mean(sub$p45 >= 1 & sub$p45 <= 3, sub$fexp)
  s10p <- weighted.mean(sub$p45 >= 10, sub$fexp)
  s15_19 <- weighted.mean(sub$p45 >= 15 & sub$p45 <= 19, sub$fexp)
  s20p <- weighted.mean(sub$p45 >= 20, sub$fexp)
  s20_24 <- weighted.mean(sub$p45 >= 20 & sub$p45 <= 24, sub$fexp)
  s25p <- weighted.mean(sub$p45 >= 25, sub$fexp)
  # Conditional continuation probabilities (immune to entry-level turnover!)
  c_20_given_15 <- sum(sub$fexp[sub$p45 >= 20]) / sum(sub$fexp[sub$p45 >= 15])
  c_20_24_over_15_19 <- sum(sub$fexp[sub$p45 >= 20 & sub$p45 <= 24]) / sum(sub$fexp[sub$p45 >= 15 & sub$p45 <= 19])
  c_25_given_20 <- sum(sub$fexp[sub$p45 >= 25]) / sum(sub$fexp[sub$p45 >= 20])
  mean_t <- weighted.mean(sub$p45, sub$fexp)
  mean_age <- weighted.mean(sub$p03, sub$fexp)
  cat(sprintf("%-17s (N=%5d, mean_age=%.1f, mean_ten=%.2f): t=0:%.1f%% | 1-3:%.1f%% | >=10:%.1f%% | 15-19:%.2f%% | >=20:%.2f%% | [20-24]/[15-19]=%.3f | P(>=20|>=15)=%.3f\n",
              g, nrow(sub), mean_age, mean_t, 100*s0, 100*s1_3, 100*s10p, 100*s15_19, 100*s20p,
              c_20_24_over_15_19, c_20_given_15))
}

# B2. Age-controlled (workers aged 40-64!) continuation past Year 20:
# Controls for demographic age structure differences between public and private sectors!
cat("\n--- B2. Age-Controlled Analysis (Workers Aged 45-64, Long-Tenure Eligible!) ---\n")
sal_old <- sal_t %>% filter(p03 >= 45, p03 <= 64)
for (g in c("Private_Formal", "Public", "Private_Informal")) {
  sub <- sal_old %>% filter(group_sector == g)
  p15_19 <- weighted.mean(sub$p45 >= 15 & sub$p45 <= 19, sub$fexp)
  p20_24 <- weighted.mean(sub$p45 >= 20 & sub$p45 <= 24, sub$fexp)
  p20p   <- weighted.mean(sub$p45 >= 20, sub$fexp)
  p15p   <- weighted.mean(sub$p45 >= 15, sub$fexp)
  p10p   <- weighted.mean(sub$p45 >= 10, sub$fexp)
  ratio  <- p20p / p15p
  ratio2 <- p20_24 / p15_19
  cat(sprintf("  %-17s (Age 45-64, N=%5d): P(>=10)=%.1f%% | P(15-19)=%.2f%% | P(20-24)=%.2f%% | P(>=20)=%.2f%% | P(>=20|>=15)=%.3f | [20-24]/[15-19]=%.3f\n",
              g, nrow(sub), 100*p10p, 100*p15_19, 100*p20_24, 100*p20p, ratio, ratio2))
}

# B3. Formal Difference-in-Discontinuities / Log-Density Ratio Regression across t = 20!
# Compare log(share_PF(t) / share_Pub(t)) for t in [10..30], controlling for linear trend in t
# AND round-5 indicator (though ratio ALREADY cancels common 5-year heaping!).
# Plus individual-level logit/LPM on Pr(Private_Formal | Private_Formal or Public, tenure t, age, educ, sex)!
cat("\n--- B3. Individual-Level Diff-in-Disc at Tenure t = 20 (Private Formal vs Public, t in [12, 28]) ---\n")
# If Art. 216 causes selective exit of Private Formal workers at t >= 20 relative to Public workers,
# then Pr(Private_Formal | t) among {Private_Formal, Public} drops discontinuously at t >= 20
# (or shows a steeper negative slope approaching/crossing 20)!
dd20 <- sal_t %>%
  filter(group_sector %in% c("Private_Formal", "Public"), p45 >= 12, p45 <= 28) %>%
  mutate(
    is_pf = as.numeric(group_sector == "Private_Formal"),
    post20 = as.numeric(p45 >= 20),
    t_c = p45 - 20,
    mult5 = as.numeric(p45 %% 5 == 0),
    k_tri = pmax(0, 1 - abs(t_c) / 9)
  )

# Local linear RD on Pr(Private_Formal | PF or Public) at t = 20, with & without covariates, and donut excluding t=20
fit_dd20_1 <- lm(is_pf ~ post20 + t_c + post20:t_c, data = dd20, weights = fexp * k_tri)
fit_dd20_2 <- lm(is_pf ~ post20 + t_c + post20:t_c + mult5 + p03 + I(p03^2) + factor(nnivins) + factor(p02) + factor(area),
                 data = dd20, weights = fexp * k_tri)
dd20_donut <- dd20 %>% filter(p45 != 20)
fit_dd20_donut <- lm(is_pf ~ post20 + t_c + post20:t_c + p03 + I(p03^2) + factor(nnivins) + factor(p02) + factor(area),
                     data = dd20_donut, weights = fexp * k_tri)

cat("  (1) Local linear RD (tri kernel, bw=8) at t=20 [no covs]:\n")
print(cl_test(fit_dd20_1, dd20$upm)[c("post20", "t_c", "post20:t_c"), ])
cat("  (2) Local linear RD at t=20 [with mult5, age^2, educ, sex, area]:\n")
print(cl_test(fit_dd20_2, dd20$upm)[c("post20", "t_c", "post20:t_c"), ])
cat("  (3) Donut RD excluding t=20 [with age^2, educ, sex, area]:\n")
print(cl_test(fit_dd20_donut, dd20_donut$upm)[c("post20", "t_c", "post20:t_c"), ])

# Also compare Private Formal vs Private Informal around t = 20!
dd20_inf <- sal_t %>%
  filter(group_sector %in% c("Private_Formal", "Private_Informal"), p45 >= 12, p45 <= 28) %>%
  mutate(is_pf = as.numeric(group_sector == "Private_Formal"),
         post20 = as.numeric(p45 >= 20), t_c = p45 - 20, mult5 = as.numeric(p45 %% 5 == 0),
         k_tri = pmax(0, 1 - abs(t_c) / 9))
fit_dd20_inf <- lm(is_pf ~ post20 + t_c + post20:t_c + mult5 + p03 + I(p03^2) + factor(nnivins) + factor(p02) + factor(area),
                   data = dd20_inf, weights = fexp * k_tri)
cat("  (4) Local linear RD at t=20: Private Formal vs Private Informal [with covs]:\n")
print(cl_test(fit_dd20_inf, dd20_inf$upm)[c("post20", "t_c", "post20:t_c"), ])

# B4. Fine-grained counts around t = 15..25 (raw and weighted) for all 3 groups!
cat("\n--- B4. Exact Tenure Counts Around Year 20 (t = 15..25) ---\n")
t_tab <- ten_df %>%
  filter(p45 >= 15, p45 <= 25) %>%
  select(group_sector, p45, n, density)
for (tt in 15:25) {
  pf_r <- t_tab %>% filter(group_sector == "Private_Formal", p45 == tt)
  pu_r <- t_tab %>% filter(group_sector == "Public", p45 == tt)
  in_r <- t_tab %>% filter(group_sector == "Private_Informal", p45 == tt)
  cat(sprintf("  t=%2d | PF: n=%4d (%.3f%%) | Pub: n=%4d (%.3f%%) | PInf: n=%4d (%.3f%%) | Ratio PF/Pub=%.2f\n",
              tt,
              ifelse(nrow(pf_r), pf_r$n, 0), ifelse(nrow(pf_r), 100*pf_r$density, 0),
              ifelse(nrow(pu_r), pu_r$n, 0), ifelse(nrow(pu_r), 100*pu_r$density, 0),
              ifelse(nrow(in_r), in_r$n, 0), ifelse(nrow(in_r), 100*in_r$density, 0),
              ifelse(nrow(pf_r) && nrow(pu_r), pf_r$density / pu_r$density, NA)))
}

# B5. Early-Tenure Cliffs: Year 0->1 (Art. 15/196) & Year 3->4 (Art. 188 kink)
cat("\n--- B5. Early Tenure Profile (t = 0..6): Temporary Contract Share & Density ---\n")
for (tt in 0:6) {
  pf_r <- ten_df %>% filter(group_sector == "Private_Formal", p45 == tt)
  pu_r <- ten_df %>% filter(group_sector == "Public", p45 == tt)
  in_r <- ten_df %>% filter(group_sector == "Private_Informal", p45 == tt)
  cat(sprintf("  t=%d | PF: n=%4d (%.2f%%, temp=%.1f%%, w=$%.0f) | Pub: n=%4d (%.2f%%, temp=%.1f%%) | PInf: n=%4d (%.2f%%)\n",
              tt, pf_r$n, 100*pf_r$density, pf_r$pct_temp, pf_r$mean_w,
              pu_r$n, 100*pu_r$density, pu_r$pct_temp,
              in_r$n, 100*in_r$density))
}

# B6. Art. 95 Terminal-Wage Tax Test: Does Private Formal log(w_gross)-tenure slope
# flatten relative to Public sector after Year 15?
cat("\n--- B6. Art. 95 Terminal-Wage Tax Test: Wage-Tenure Slope (Private Formal vs Public, t in [0, 30]) ---\n")
wt_df <- sal_hr %>%
  filter(group_sector %in% c("Private_Formal", "Public"), !is.na(p45), p45 >= 0, p45 <= 30) %>%
  mutate(
    is_pf = as.numeric(group_sector == "Private_Formal"),
    log_w = log(w_gross),
    t_seg = cut(p45, breaks = c(-1, 5, 10, 15, 19, 24, 30),
                labels = c("0-5", "6-10", "11-15", "16-19", "20-24", "25-30"))
  )
fit_wt <- lm(log_w ~ is_pf * t_seg + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo),
             data = wt_df, weights = fexp)
ct_wt <- cl_test(fit_wt, wt_df$upm)
cat("Interaction is_pf:t_seg (Private Formal wage growth relative to Public, baseline 0-5 yrs):\n")
print(ct_wt[grep("t_seg", rownames(ct_wt)), ])

# ==============================================================================
# TEST C: SBU ($482) WAGE BUNCHING, FORMALITY RD & EXCLUSION BAND [$482, $676.29]
# ==============================================================================
cat("\n######################################################################\n")
cat("TEST C: SBU ($482) BUNCHING, FORMALITY RD & EXCLUSION BAND ($482-$676.29)\n")
cat("######################################################################\n")

# Private salaried workers (p42 == 2), full-time (>= 35h/wk) with valid gross wage
priv_ft <- sal_hr %>%
  filter(p42 == 2, p51a >= 35, w_gross > 0, w_gross <= 5000) %>%
  mutate(
    formal = as.numeric(p44f == 1),
    recv_13 = as.numeric(p44j == 1),
    recv_14 = as.numeric(p44k == 1),
    recv_vac = as.numeric(p44d == 1)
  )

# C1. Exact accounting of Private Informal full-time workers relative to $482 and $676.29
cat("\n--- C1. Private Full-Time Salaried Wage Distribution vs Lean-Proved Thresholds ($482 SBU & $676.29 Full Cost) ---\n")
for (f_val in c(1, 0)) {
  sub <- priv_ft %>% filter(formal == f_val)
  lbl <- ifelse(f_val == 1, "Private Formal (FT>=35h)", "Private Informal (FT>=35h)")
  p_lt482  <- weighted.mean(sub$w_gross < 480, sub$fexp)
  p_at482  <- weighted.mean(sub$w_gross >= 480 & sub$w_gross <= 485, sub$fexp)
  p_band   <- weighted.mean(sub$w_gross >= 482 & sub$w_gross < 676.29, sub$fexp)
  p_ge676  <- weighted.mean(sub$w_gross >= 676.29, sub$fexp)
  med_w    <- median(rep(sub$w_gross, pmax(1, round(sub$fexp / 100))))
  cat(sprintf("  %-27s (N=%5d): <$480: %.2f%% | [$480-$485] (at SBU): %.2f%% | [$482-$676.29): %.2f%% | >=$676.29: %.2f%% | median~$%.0f\n",
              lbl, nrow(sub), 100*p_lt482, 100*p_at482, 100*p_band, 100*p_ge676, med_w))
}

# Also for ALL private salaried (including part-time) and ALL informal salaried (p42 in 2,3,4,10)
all_inf <- sal_hr %>% filter(p42 %in% c(2, 3, 4, 10), p44f == 2, w_gross > 0, w_gross <= 5000)
cat(sprintf("  All Informal Salaried (N=%5d): <$482: %.2f%% | [$482,$676.29): %.2f%% | >=$676.29: %.2f%%\n",
            nrow(all_inf),
            100*weighted.mean(all_inf$w_gross < 482, all_inf$fexp),
            100*weighted.mean(all_inf$w_gross >= 482 & all_inf$w_gross < 676.29, all_inf$fexp),
            100*weighted.mean(all_inf$w_gross >= 676.29, all_inf$fexp)))

# C2. Sharp Local-Linear RD of Formality Probability Pr(IESS | w_gross) at w_gross = $482!
cat("\n--- C2. Sharp Local-Linear RD at SBU = $482: Formality (p44f), 13th (p44j), 14th (p44k), Vacations (p44d) ---\n")
rd_sbu_results <- list()
for (bw in c(60, 100, 150)) {
  sub <- priv_ft %>%
    filter(w_gross >= (482 - bw), w_gross <= (482 + bw)) %>%
    mutate(
      above = as.numeric(w_gross >= 482),
      wc = w_gross - 482,
      k_tri = pmax(0, 1 - abs(wc) / (bw + 1))
    )
  for (outv in c("formal", "recv_13", "recv_14", "recv_vac")) {
    f_rd <- as.formula(paste0(outv, " ~ above + wc + above:wc"))
    fit <- lm(f_rd, data = sub, weights = fexp * k_tri)
    ct <- cl_test(fit, sub$upm)
    # Also with covariates
    f_rd2 <- as.formula(paste0(outv, " ~ above + wc + above:wc + factor(nnivins) + p03 + factor(p02) + factor(rama1) + factor(area)"))
    fit2 <- lm(f_rd2, data = sub, weights = fexp * k_tri)
    ct2 <- cl_test(fit2, sub$upm)
    if (bw == 100 || outv == "formal") {
      cat(sprintf("  bw=$%3d | %-8s (N=%5d): tau = %+.4f (SE=%.4f, t=%+.2f) | w/covs: tau = %+.4f (SE=%.4f, t=%+.2f)\n",
                  bw, outv, nrow(sub),
                  ct["above", 1], ct["above", 2], ct["above", 3],
                  ct2["above", 1], ct2["above", 2], ct2["above", 3]))
    }
    rd_sbu_results[[paste(bw, outv)]] <- data.frame(
      bw = bw, outcome = outv, n = nrow(sub),
      tau = ct["above", 1], se = ct["above", 2], t = ct["above", 3], p = ct["above", 4],
      tau_cov = ct2["above", 1], se_cov = ct2["above", 2], t_cov = ct2["above", 3]
    )
  }
}
write.csv(bind_rows(rd_sbu_results), file.path(OUT_DIR, "testC_sbu_rd.csv"), row.names = FALSE)

# C3. Kleven (2016) Bunching Estimator at SBU = $482 ($10 bins, $200 to $1,000, Private Formal FT)
cat("\n--- C3. Kleven (2016) Bunching at SBU = $482 (Private Formal FT, $10 bins, 500 bootstrap reps) ---\n")
# Bins centered around 482: bin k covers [482 + 10*k - 5, 482 + 10*k + 5), so bin 0 = [477, 487)!
pf_bunch <- priv_ft %>%
  filter(formal == 1, w_gross >= 200, w_gross <= 1000) %>%
  mutate(bin = round((w_gross - 482) / 10)) %>%
  group_by(bin) %>%
  summarise(n = n(), w = sum(fexp), .groups = "drop")

# Complete grid -28..50
grid_c <- data.frame(bin = -25:50) %>%
  left_join(pf_bunch, by = "bin") %>%
  mutate(w = ifelse(is.na(w), 0, w),
         n = ifelse(is.na(n), 0, n),
         wage_mid = 482 + 10 * bin)

kleven_bunch <- function(df, z_var, y_var, excl_lo, excl_hi, poly_deg = 5, B = 500) {
  z <- df[[z_var]]
  y <- df[[y_var]]
  in_excl <- (z >= excl_lo & z <= excl_hi)
  # Fit polynomial outside excluded window
  fit_df <- df[!in_excl, ]
  form <- as.formula(paste0(y_var, " ~ poly(", z_var, ", ", poly_deg, ", raw = TRUE)"))
  m <- lm(form, data = fit_df)
  pred <- pmax(0, predict(m, newdata = df))
  B_hat <- sum(y[in_excl] - pred[in_excl])
  # Average counterfactual height in bunching region
  h0 <- mean(pred[in_excl])
  b_hat <- B_hat / h0
  # Residual bootstrap (Chetty et al. 2011)
  res <- residuals(m)
  b_boot <- numeric(B)
  for (iter in seq_len(B)) {
    y_sim <- pred
    # Resample residuals outside window + add to pred outside, keep observed inside?
    # Standard Chetty et al. (2011): resample residuals across all bins with replacement
    e_sim <- sample(res, length(y), replace = TRUE)
    y_b <- pmax(0, y + e_sim)
    fit_b <- data.frame(zv = z[!in_excl], yv = y_b[!in_excl])
    names(fit_b) <- c(z_var, y_var)
    mb <- lm(form, data = fit_b)
    pb <- pmax(0, predict(mb, newdata = df))
    Bb <- sum(y_b[in_excl] - pb[in_excl])
    hb <- mean(pb[in_excl])
    b_boot[iter] <- ifelse(hb > 0, Bb / hb, NA)
  }
  se_b <- sd(b_boot, na.rm = TRUE)
  list(b = b_hat, se = se_b, t = b_hat / se_b, B_mass = B_hat,
       obs_excl = sum(y[in_excl]), cf_excl = sum(pred[in_excl]),
       cf = pred)
}

kb_sbu <- kleven_bunch(grid_c, "bin", "w", excl_lo = -1, excl_hi = 1, poly_deg = 5, B = 500)
cat(sprintf("  Excess bunching b = %.2f (SE = %.2f, t = %.2f) | Obs mass in [$467,$497]: %.0f vs Counterfactual: %.0f (ratio = %.2fx)\n",
            kb_sbu$b, kb_sbu$se, kb_sbu$t, kb_sbu$obs_excl, kb_sbu$cf_excl,
            kb_sbu$obs_excl / max(1, kb_sbu$cf_excl)))

# Save wage bins for ggplot2 (both Formal & Informal + Formality Rate by $20 wage bins)
wage_bins_plot <- priv_ft %>%
  filter(w_gross >= 150, w_gross <= 1200) %>%
  mutate(bin20 = 482 + 20 * floor((w_gross - 482) / 20) + 10) %>%
  group_by(bin20) %>%
  summarise(n = n(), w_tot = sum(fexp),
            w_formal = sum(fexp[formal == 1]),
            w_informal = sum(fexp[formal == 0]),
            formality_rate = w_formal / w_tot,
            rate_13 = sum(fexp[recv_13 == 1]) / w_tot,
            rate_14 = sum(fexp[recv_14 == 1]) / w_tot,
            .groups = "drop")
write.csv(wage_bins_plot, file.path(OUT_DIR, "testC_wage_formality_bins.csv"), row.names = FALSE)
grid_c$cf <- kb_sbu$cf
write.csv(grid_c, file.path(OUT_DIR, "testC_sbu_bunching_grid.csv"), row.names = FALSE)

# ==============================================================================
# TEST D: ENEMDU 2026 ESTABLISHMENT SIZE DISTRIBUTION (p47b) AROUND N=25 & N=50
# (Preliminary household-survey check while REEM 2025 universe finishes downloading!)
# ==============================================================================
cat("\n######################################################################\n")
cat("TEST D: ENEMDU 2026 ESTABLISHMENT SIZE (p47b) AROUND N=25 & N=50\n")
cat("######################################################################\n")

pf_sz <- sal %>%
  filter(group_sector == "Private_Formal", p47a == 1, !is.na(p47b), p47b >= 1, p47b <= 99)
sz_tab <- pf_sz %>%
  group_by(p47b) %>%
  summarise(n = n(), w = sum(fexp), mean_w = weighted.mean(w_gross, fexp, na.rm = TRUE), .groups = "drop")
write.csv(sz_tab, file.path(OUT_DIR, "testD_enemdu_estsize.csv"), row.names = FALSE)
cat("Private Formal worker counts reported at exact establishment sizes 18..32 (note: survey rounding to 20,25,30!):\n")
for (k in 18:32) {
  r <- sz_tab %>% filter(p47b == k)
  cat(sprintf("  N=%2d: n=%4d | w=%9.0f\n", k, ifelse(nrow(r), r$n, 0), ifelse(nrow(r), r$w, 0)))
}

# ==============================================================================
# TEST E: IESS SEGURO DE DESEMPLEO 60-DAY (~8.57 WEEK) CLIFF (p39 & p33, p38)
# ==============================================================================
cat("\n######################################################################\n")
cat("TEST E: IESS SEGURO DE DESEMPLEO 60-DAY CLIFF (UNEMPLOYED, p39 & p33)\n")
cat("######################################################################\n")

u_prev <- unemp %>%
  filter(p37 == 1, !is.na(p38), !is.na(p39), p39 >= 1, p39 <= 52) %>%
  mutate(
    exit_type = case_when(
      p38 %in% c(1, 2, 4, 5) ~ "Involuntary_Eligible",   # liq, despido, supresion, fin contrato
      p38 %in% c(3, 6)       ~ "Voluntary_Ineligible",   # renuncia, negocio mal
      TRUE ~ "Other"
    ),
    was_private_sal = as.numeric(p42 == 2),
    ge9w = as.numeric(p39 >= 9),
    in_8_12w = as.numeric(p39 >= 8 & p39 <= 12),
    in_4_7w  = as.numeric(p39 >= 4 & p39 <= 7)
  )

cat(sprintf("Unemployed with prior job & valid p39 in [1,52] weeks: N = %d\n", nrow(u_prev)))
for (et in c("Involuntary_Eligible", "Voluntary_Ineligible")) {
  for (sub_lbl in c("All Prior Workers", "Prior Private Salaried (p42=2)")) {
    sub <- u_prev %>% filter(exit_type == et)
    if (sub_lbl != "All Prior Workers") sub <- sub %>% filter(was_private_sal == 1)
    m_p39 <- wmean_se(sub$p39, sub$fexp, sub$upm)
    m_p33 <- wmean_se(sub$p33, sub$fexp, sub$upm)
    p_ge9 <- wmean_se(sub$ge9w, sub$fexp, sub$upm)
    p_8_12 <- wmean_se(sub$in_8_12w, sub$fexp, sub$upm)
    p_4_7  <- wmean_se(sub$in_4_7w, sub$fexp, sub$upm)
    cat(sprintf("  %-21s | %-30s (N=%4d): mean_p39=%.2fwk | >=9wk=%.2f%% (SE=%.2f) | 4-7wk=%.2f%% | 8-12wk=%.2f%% | ratio [8-12]/[4-7]=%.2f\n",
                et, sub_lbl, nrow(sub), m_p39["mean"], 100*p_ge9["mean"], 100*p_ge9["se"],
                100*p_4_7["mean"], 100*p_8_12["mean"], p_8_12["mean"] / p_4_7["mean"]))
  }
}

# Formal Diff-in-Diff on Pr(p39 >= 9 weeks | prior private salaried, involuntary vs voluntary)
u_priv <- u_prev %>% filter(was_private_sal == 1, exit_type %in% c("Involuntary_Eligible", "Voluntary_Ineligible")) %>%
  mutate(invol = as.numeric(exit_type == "Involuntary_Eligible"))
fit_u1 <- lm(ge9w ~ invol + factor(nnivins) + p03 + factor(p02) + factor(area) + factor(periodo),
             data = u_priv, weights = fexp)
fit_u2 <- lm(p39 ~ invol + factor(nnivins) + p03 + factor(p02) + factor(area) + factor(periodo),
             data = u_priv, weights = fexp)
cat("\nControlled regression (Prior Private Salaried, Involuntary vs Voluntary):\n")
cat("  Pr(unemp duration >= 9 wks, i.e. > 60 days):\n")
print(cl_test(fit_u1, u_priv$upm)["invol", , drop = FALSE])
cat("  Weeks since leaving job (p39):\n")
print(cl_test(fit_u2, u_priv$upm)["invol", , drop = FALSE])

# Save weekly p39 distribution for Involuntary vs Voluntary (1..26 weeks)
u_hist <- u_priv %>%
  filter(p39 >= 1, p39 <= 26) %>%
  group_by(exit_type, p39) %>%
  summarise(n = n(), w = sum(fexp), .groups = "drop") %>%
  group_by(exit_type) %>%
  mutate(share = w / sum(w)) %>%
  ungroup()
write.csv(u_hist, file.path(OUT_DIR, "testE_unemp_duration.csv"), row.names = FALSE)

cat("\nALL ENEMDU 2026 ECONOMETRIC TESTS COMPLETE.\n")
