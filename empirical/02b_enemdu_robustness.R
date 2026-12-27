#!/usr/bin/env Rscript
# ==============================================================================
# Referee-Grade Robustness, Placebo, & Covariate-Balance Battery (ENEMDU 2026)
# 1. Placebo wage cutoffs ($400, $450, $470 [2025 SBU], $482 [2026 SBU], $550, $600)
# 2. Covariate balance RD at $482 (age, female, college+, urban)
# 3. Overtime 240h-divisor heterogeneity: Large Firms (>=100) vs Small (<100), by Sector
# 4. IESS 60-day UI cliff breakdown by exact exit reason (p38: Despido vs Fin Contrato vs Renuncia)
#    and cross-check with search duration (p33)
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
  library(lmtest)
  library(sandwich)
})

OUT_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/results"
sal <- read.csv("/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed/enemdu_2026_salaried.csv", stringsAsFactors=FALSE)
unemp <- read.csv("/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed/enemdu_2026_unemployed.csv", stringsAsFactors=FALSE)
cl_test <- function(fit, cl) coeftest(fit, vcov = vcovCL(fit, cluster = cl, type = "HC1"))

cat("======================================================================\n")
cat("1. PLACEBO CUTOFFS & COVARIATE BALANCE FOR SBU ($482) FORMALITY RD\n")
cat("======================================================================\n")
priv_ft <- sal %>%
  filter(p42 == 2, p51a >= 35, !is.na(w_gross), w_gross > 0, w_gross <= 5000) %>%
  mutate(
    formal = as.numeric(p44f == 1),
    female = as.numeric(p02 == 2),
    urban  = as.numeric(area == 1),
    college = as.numeric(nnivins >= 5) # Superior
  )

# Exact $1 counts around $470 (2025 SBU) vs $482 (2026 SBU)!
cat("\nExact $1 wage counts around 2025 SBU ($470) vs 2026 SBU ($482) [Private Formal FT]:\n")
pf_ft <- priv_ft %>% filter(formal == 1)
for (w0 in c(460, 465, 470, 475, 480, 481, 482, 483, 484, 485, 490, 500)) {
  sub <- pf_ft %>% filter(round(w_gross) == w0)
  cat(sprintf("  $%3d: n=%5d (weighted=%9.0f)\n", w0, nrow(sub), sum(sub$fexp)))
}

# Placebo cutoffs for Formality RD (bw = $60, triangular kernel, UPM-clustered SEs)
cat("\nPlacebo Cutoffs vs True 2026 SBU ($482) on Pr(IESS Formal) [bw=$60, triangular kernel]:\n")
plac_res <- list()
for (cut_w in c(350, 400, 450, 470, 482, 520, 550, 600, 676)) {
  sub <- priv_ft %>%
    filter(w_gross >= (cut_w - 60), w_gross <= (cut_w + 60)) %>%
    mutate(above = as.numeric(w_gross >= cut_w), wc = w_gross - cut_w,
           k_tri = pmax(0, 1 - abs(wc) / 61))
  fit <- lm(formal ~ above + wc + above:wc, data = sub, weights = fexp * k_tri)
  ct <- cl_test(fit, sub$upm)
  tag <- ifelse(cut_w == 482, "  <=== TRUE 2026 SBU", ifelse(cut_w == 470, "  (2025 SBU)", ifelse(cut_w == 676, "  (Year-2+ full cost)", "")))
  cat(sprintf("  Cutoff $%3d (N=%5d): tau = %+.4f (SE=%.4f, t=%+6.2f, p=%.4g)%s\n",
              cut_w, nrow(sub), ct["above",1], ct["above",2], ct["above",3], ct["above",4], tag))
  plac_res[[as.character(cut_w)]] <- data.frame(
    cutoff = cut_w, n = nrow(sub), tau = ct["above",1], se = ct["above",2], t = ct["above",3], p = ct["above",4]
  )
}
write.csv(bind_rows(plac_res), file.path(OUT_DIR, "rob1_sbu_placebo_cutoffs.csv"), row.names = FALSE)

# Covariate balance RD at $482 (bw = $100)
cat("\nCovariate Balance RD at $482 (bw=$100, triangular kernel):\n")
sub482 <- priv_ft %>%
  filter(w_gross >= 382, w_gross <= 582) %>%
  mutate(above = as.numeric(w_gross >= 482), wc = w_gross - 482, k_tri = pmax(0, 1 - abs(wc)/101))
for (cv in c("p03", "female", "urban", "college")) {
  f <- as.formula(paste0(cv, " ~ above + wc + above:wc"))
  ct <- cl_test(lm(f, data = sub482, weights = fexp * k_tri), sub482$upm)
  cat(sprintf("  %-8s: jump = %+.4f (SE=%.4f, t=%+5.2f, p=%.4f)\n",
              cv, ct["above",1], ct["above",2], ct["above",3], ct["above",4]))
}

cat("\n======================================================================\n")
cat("2. OVERTIME 240h-DIVISOR ROBUSTNESS: LARGE FIRMS (>=100) vs SMALL (<100)\n")
cat("======================================================================\n")
pf_ot <- sal %>%
  filter(group_sector == "Private_Formal", !is.na(p51a), p51a >= 40, p51a <= 52, !is.na(w_gross), w_gross > 0) %>%
  mutate(
    large_firm = ifelse(p47a == 2, "Large Firm (>=100 workers)", "Small/Med Firm (<100 workers)"),
    ex = p51a - 40,
    log_w = log(w_gross),
    log_hw = log(hourly_gross)
  )
for (lf in c("Large Firm (>=100 workers)", "Small/Med Firm (<100 workers)")) {
  s <- pf_ot %>% filter(large_firm == lf)
  gt40 <- weighted.mean(s$p51a > 40, s$fexp)
  fw <- cl_test(lm(log_w ~ ex + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo), data=s, weights=fexp), s$upm)
  fh <- cl_test(lm(log_hw ~ ex + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo), data=s, weights=fexp), s$upm)
  cat(sprintf("  %-30s (N=%5d): >40h=%.2f%% | d log(w)/dh = %+.4f (SE=%.4f) | d log(hw)/dh = %+.4f (SE=%.4f, t=%+.2f)\n",
              lf, nrow(s), 100*gt40, fw["ex",1], fw["ex",2], fh["ex",1], fh["ex",2], fh["ex",3]))
}

# Also Paid OT (p26==2) restricted strictly to LARGE FIRMS (>=100 workers)!
pf_act_lg <- sal %>%
  filter(group_sector == "Private_Formal", p47a == 2, !is.na(p24), p24 >= 40, p24 <= 56, !is.na(w_gross), w_gross > 0,
         (p24 == 40) | (p24 > 40 & p26 == 2)) %>%
  mutate(ex = p24 - 40, log_w = log(w_gross), log_hw = log(w_gross / (4.333333 * p24)))
fw_lg <- cl_test(lm(log_w ~ ex + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo), data=pf_act_lg, weights=fexp), pf_act_lg$upm)
fh_lg <- cl_test(lm(log_hw ~ ex + factor(nnivins) + p03 + I(p03^2) + factor(p02) + factor(rama1) + factor(area) + factor(periodo), data=pf_act_lg, weights=fexp), pf_act_lg$upm)
cat(sprintf("  Large Firms (>=100) PAID OT (p26=2) vs 40h (N=%d, paid_OT=%d): d log(w)/dh=%+.4f (SE=%.4f) | d log(hw)/dh=%+.4f (SE=%.4f, t=%+.2f)\n",
            nrow(pf_act_lg), sum(pf_act_lg$p24 > 40), fw_lg["ex",1], fw_lg["ex",2], fh_lg["ex",1], fh_lg["ex",2], fh_lg["ex",3]))

cat("\n======================================================================\n")
cat("3. IESS 60-DAY UI CLIFF BREAKDOWN BY EXACT EXIT REASON (p38) & SEARCH (p33)\n")
cat("======================================================================\n")
u_all <- unemp %>%
  filter(p37 == 1, p42 == 2, !is.na(p38), !is.na(p39), p39 >= 1, p39 <= 52) %>%
  mutate(
    reason = case_when(
      p38 == 1 ~ "1_Liquidacion (Invol)",
      p38 == 2 ~ "2_Despido_Intempestivo (Invol)",
      p38 == 5 ~ "5_Fin_Contrato (Invol)",
      p38 == 3 ~ "3_Renuncia_Voluntaria (Placebo)",
      p38 == 6 ~ "6_Mal_Negocio (Placebo)",
      TRUE ~ "Other"
    ),
    in_8_12 = as.numeric(p39 >= 8 & p39 <= 12),
    p33_8_12 = as.numeric(!is.na(p33) & p33 >= 8 & p33 <= 12)
  )
for (rs in c("1_Liquidacion (Invol)", "2_Despido_Intempestivo (Invol)", "5_Fin_Contrato (Invol)", "3_Renuncia_Voluntaria (Placebo)")) {
  s <- u_all %>% filter(reason == rs)
  if (nrow(s) >= 10) {
    cat(sprintf("  %-32s (N=%4d): p39 in [8,12]w = %5.2f%% | p33 in [8,12]w = %5.2f%% | mean_p39 = %5.1fw\n",
                rs, nrow(s), 100*weighted.mean(s$in_8_12, s$fexp),
                100*weighted.mean(s$p33_8_12, s$fexp), weighted.mean(s$p39, s$fexp)))
  }
}

# Pure Despido Intempestivo (p38==2) vs Pure Renuncia Voluntaria (p38==3)!
u_pure <- u_all %>% filter(p38 %in% c(2, 3)) %>% mutate(despido = as.numeric(p38 == 2))
fit_pure <- lm(in_8_12 ~ despido + factor(nnivins) + p03 + factor(p02) + factor(area) + factor(periodo), data = u_pure, weights = fexp)
cat("Controlled Diff-in-Diff: PURE Despido Intempestivo (p38=2) vs PURE Renuncia Voluntaria (p38=3) on Pr(p39 in [8,12]w):\n")
print(cl_test(fit_pure, u_pure$upm)["despido", , drop = FALSE])
# Also on p33 (weeks actively searching)!
u_p33 <- u_all %>% filter(p38 %in% c(1, 2, 5, 3), !is.na(p33), p33 >= 1, p33 <= 52) %>% mutate(invol = as.numeric(p38 %in% c(1, 2, 5)))
fit_p33 <- lm(p33_8_12 ~ invol + factor(nnivins) + p03 + factor(p02) + factor(area) + factor(periodo), data = u_p33, weights = fexp)
cat("Controlled Diff-in-Diff on SEARCH DURATION p33 in [8,12]w (Involuntary vs Renuncia Voluntaria):\n")
print(cl_test(fit_p33, u_p33$upm)["invol", , drop = FALSE])
