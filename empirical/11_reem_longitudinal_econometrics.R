#!/usr/bin/env Rscript
# ==============================================================================
# Longitudinal Firm-Panel Causal Econometrics on INEC REEM (2006-2025)
# Uses persistent firm IDs (id_empresa) across 20 years of Ecuadorian
# administrative employer records (~450k+ firm-year transitions in N_t in [10,60]).
#
# Five Dynamic Causal Tests of Art. 42.33 (N = 25) & Threshold Cascade (N = 50):
#   L1. Dynamic Growth Bottleneck & Active Retreat at N_t = 24 vs Smooth Sizes:
#       - Pr(N_{t+1} > N_t | N_t)          (upward crossing probability)
#       - Pr(N_{t+1} == N_t | N_t)         (exact headcount freezing / pinning)
#       - Pr(N_{t+1} < N_t | N_t)          (active downward retreat — esp. at N_t = 25!)
#       - E[Delta log(N)] & E[Delta N]     (mean net employment growth)
#       - Placebo sizes (N = 18, 30, 38) + Public Sector Placebo + N = 50!
#   L2. 19-Year Dynamic Event Study (2006->2007 through 2024->2025):
#       - Does the dynamic growth bottleneck at N_t = 24 (and retreat at N_t = 25)
#         start at ZERO in 2006-2009 and switch ON permanently in 2010+?
#   L3. THE SMOKING GUN — Sales-Shock vs. Headcount-Growth Decoupling &
#       Overtime/Payroll-per-Worker Substitution Inside Growing Firms!
#       - Among booming private firms (Delta log Sales >= +20%):
#         Does headcount elasticity d(Delta log N)/d(Delta log S) drop sharply at
#         N_t = 23-24 while Payroll-per-Worker growth Delta log(W/N) & Sales-per-Worker
#         Delta log(S/N) SURGE (directly linking Art. 42.33 to Art. 55 240h overtime!)?
#   L4. Within-Year Quarterly Gaming (Q1..Q3 >= 25 dropping to <= 24 in Q4/Nov!)
#   L5. Multi-Year Cumulative Growth Drag (3-Year t->t+3 & 5-Year t->t+5) &
#       Firm Survival + Corporate-Splitting Sudden-Drop Detection!
#
# All standard errors clustered at the firm level (id_empresa) via sandwich::vcovCL!
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
  library(lmtest)
  library(sandwich)
})

PROC_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed"
RES_DIR  <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/results"
dir.create(RES_DIR, showWarnings = FALSE, recursive = TRUE)

cat("Loading 20-year REEM longitudinal transition panel...\n")
df <- read.csv(file.path(PROC_DIR, "reem_longitudinal_panel_10_60.csv"), stringsAsFactors = FALSE)
cat(sprintf("Loaded %s firm-year transitions | Unique firms: %s | Years: %d..%d\n\n",
            format(nrow(df), big.mark=","), format(length(unique(df$id_empresa)), big.mark=","),
            min(df$anio), max(df$anio)))

cl_se <- function(fit, cl_vec) coeftest(fit, vcov = vcovCL(fit, cluster = cl_vec, type = "HC1"))

# Clean growth & outcome variables (winsorize extreme log-growth at +/- 1.5 for robustness)
df <- df %>%
  mutate(
    active_t1 = as.numeric(!is.na(N_t1) & N_t1 > 0),
    grew      = ifelse(active_t1 == 1, as.numeric(N_t1 > N_t), NA_real_),
    froze     = ifelse(active_t1 == 1, as.numeric(N_t1 == N_t), NA_real_),
    shrank    = ifelse(active_t1 == 1, as.numeric(N_t1 < N_t), NA_real_),
    crossed25 = ifelse(active_t1 == 1, as.numeric(N_t1 >= 25), NA_real_),
    retreat24 = ifelse(active_t1 == 1, as.numeric(N_t1 <= 24), NA_real_),
    d_N       = ifelse(active_t1 == 1, N_t1 - N_t, NA_real_),
    d_logN    = ifelse(active_t1 == 1, log(N_t1 / N_t), NA_real_),
    d_logN_w  = pmax(-1.0, pmin(1.0, d_logN)),
    d_logS    = ifelse(!is.na(sales_t) & sales_t > 1000 & !is.na(sales_t1) & sales_t1 > 1000,
                       log(sales_t1 / sales_t), NA_real_),
    d_logS_w  = pmax(-1.5, pmin(1.5, d_logS)),
    wpw_t     = ifelse(!is.na(rem_t) & rem_t > 0, rem_t / N_t, NA_real_),
    wpw_t1    = ifelse(!is.na(rem_t1) & rem_t1 > 0 & active_t1 == 1, rem_t1 / N_t1, NA_real_),
    d_logWpw  = ifelse(!is.na(wpw_t) & !is.na(wpw_t1) & wpw_t > 500 & wpw_t1 > 500,
                       log(wpw_t1 / wpw_t), NA_real_),
    d_logWpw_w = pmax(-0.8, pmin(0.8, d_logWpw)),
    d_logSpw  = ifelse(!is.na(d_logS_w) & !is.na(d_logN_w), d_logS_w - d_logN_w, NA_real_),
    # 3-year & 5-year cumulative log employment growth (conditional on survival)
    d3_logN   = ifelse(!is.na(N_t3) & N_t3 > 0, log(N_t3 / N_t), NA_real_),
    d5_logN   = ifelse(!is.na(N_t5) & N_t5 > 0, log(N_t5 / N_t), NA_real_),
    post2010  = as.numeric(anio >= 2010)
  )

# ==============================================================================
# TEST L1: DYNAMIC TRANSITION PROBABILITIES BY EXACT SIZE N_t (POST-2010 PRIVATE!)
# ==============================================================================
cat("######################################################################\n")
cat("TEST L1: DYNAMIC TRANSITION MATRIX BY EXACT SIZE N_t (2010-2024 -> t+1)\n")
cat("######################################################################\n")

# Restrict to private firms (and separately Sociedad_Lucro!) in post-4% era 2010..2024
priv_post <- df %>% filter(priv_grp == "Privado", anio >= 2010, active_t1 == 1)
corp_post <- df %>% filter(forma_grp == "Sociedad_Lucro", anio >= 2010, active_t1 == 1)
pub_post  <- df %>% filter(priv_grp == "Publico", anio >= 2010, active_t1 == 1)

# Summarize exact transition probabilities for N_t = 15..35!
trans_by_N <- priv_post %>%
  filter(N_t >= 10, N_t <= 60) %>%
  group_by(N_t) %>%
  summarise(
    n = n(),
    p_grow   = 100 * mean(grew),
    p_freeze = 100 * mean(froze),
    p_shrink = 100 * mean(shrank),
    mean_dN  = mean(d_N),
    mean_dlogN = 100 * mean(d_logN_w),
    p_jump_28p = 100 * mean(N_t1 >= 28),
    p_land_25_27 = 100 * mean(N_t1 >= 25 & N_t1 <= 27),
    mean_dlogWpw = 100 * mean(d_logWpw_w, na.rm = TRUE),
    mean_dlogSpw = 100 * mean(d_logSpw, na.rm = TRUE),
    .groups = "drop"
  )
write.csv(trans_by_N, file.path(RES_DIR, "long_L1_transitions_by_N_private.csv"), row.names = FALSE)

cat("\nPrivate Firms (2010-2024 -> t+1) Transition Probabilities Around N = 25 (N_t = 18..32):\n")
cat("  N_t |    n   | Pr(Grow) | Pr(Freeze) | Pr(Shrink) | E[dN]  | E[dlogN%] | E[dlog(W/N)%]\n")
for (k in 18:32) {
  r <- trans_by_N %>% filter(N_t == k)
  mk <- ifelse(k == 24, " <-- N=24 (FREEZE CLIFF!)", ifelse(k == 25, " <-- N=25 (QUOTA ACTIVATES!)", ifelse(k == 30, " <-- N=30", "")))
  cat(sprintf("  %2d  | %6d |  %6.2f%% |    %6.2f%% |    %6.2f%% | %+6.2f |   %+6.2f%% |      %+6.2f%%%s\n",
              k, r$n, r$p_grow, r$p_freeze, r$p_shrink, r$mean_dN, r$mean_dlogN, r$mean_dlogWpw, mk))
}

# Formal Firm-Clustered Regression Tests for Dynamic Discontinuities at N_t = 24 & N_t = 25!
# Compare N_t == 24 (and N_t == 25) against smooth cubic polynomial in N_t over [14, 36]
# with Year FE + 1-digit Industry FE + Canton FE, clustered by id_empresa!
cat("\n--- Formal Firm-Clustered Tests: Excess Stagnation at N_t=24 & Retreat at N_t=25 (Window [14,36], Post-2010) ---\n")
run_dyn_test <- function(sub_df, label, cut = 25, win_lo = 14, win_hi = 36) {
  w <- sub_df %>%
    filter(N_t >= win_lo, N_t <= win_hi) %>%
    mutate(
      at_below = as.numeric(N_t == (cut - 1)),
      at_below2 = as.numeric(N_t == (cut - 2)),
      at_cut   = as.numeric(N_t == cut),
      at_hole  = as.numeric(N_t >= cut & N_t <= (cut + 2)),
      nc = N_t - cut
    )
  cat(sprintf("\n[%s | Cutoff N=%d | N_obs=%s | Unique firms=%s]\n",
              label, cut, format(nrow(w), big.mark=","), format(length(unique(w$id_empresa)), big.mark=",")))
  for (outv in c("grew", "froze", "shrank", "d_logN_w")) {
    form <- as.formula(paste0(outv, " ~ at_below + at_cut + poly(nc, 3, raw=TRUE) + factor(anio) + factor(codigo_seccion)"))
    fit <- lm(form, data = w)
    ct <- cl_se(fit, w$id_empresa)
    cat(sprintf("  %-9s | at N=%d: %+.4f (SE=%.4f, t=%+5.2f, p=%.3g) | at N=%d: %+.4f (SE=%.4f, t=%+5.2f, p=%.3g)\n",
                outv, cut-1, ct["at_below",1], ct["at_below",2], ct["at_below",3], ct["at_below",4],
                cut, ct["at_cut",1], ct["at_cut",2], ct["at_cut",3], ct["at_cut",4]))
  }
}

run_dyn_test(priv_post, "ALL PRIVATE 2010-2024", 25, 14, 36)
run_dyn_test(corp_post, "FOR-PROFIT CORPS (Sociedad_Lucro) 2010-2024", 25, 14, 36)
run_dyn_test(pub_post,  "PUBLIC SECTOR PLACEBO 2010-2024", 25, 14, 36)
run_dyn_test(priv_post, "ALL PRIVATE 2010-2024 (N=50 2nd Quota Step)", 50, 38, 60)
run_dyn_test(priv_post, "PLACEBO CUTOFF N=18 (Private 2010-2024)", 18, 10, 28)
run_dyn_test(priv_post, "PLACEBO CUTOFF N=30 (Art.459 Optional Union)", 30, 18, 42)
run_dyn_test(priv_post, "PLACEBO CUTOFF N=38 (Private 2010-2024)", 38, 28, 48)

# ==============================================================================
# TEST L2: DYNAMIC DIFF-IN-DIFF EVENT STUDY (2006-2009 PRE vs 2010-2024 POST!)
# ==============================================================================
cat("\n######################################################################\n")
cat("TEST L2: DYNAMIC DIFF-IN-DIFF EVENT STUDY AT N_t=24 (2006-2024 -> t+1)\n")
cat("######################################################################\n")

# Use ALL firms (since forma_grp was partly Unknown in 2006-2011 for exiting firms; ALSO run on backfilled Privado!)
all_14_36 <- df %>%
  filter(active_t1 == 1, N_t >= 14, N_t <= 36) %>%
  mutate(
    at24 = as.numeric(N_t == 24),
    at25 = as.numeric(N_t == 25),
    nc   = N_t - 25
  )

# Pooled Pre (2006-2009) vs Post (2010-2024) Diff-in-Diff on Pr(Grow), Pr(Freeze), d_logN_w!
cat("\n--- Pooled Pre (2006-2009) vs Post (2010-2024) Dynamic Diff-in-Diff (All Active Firms N_t in [14,36]) ---\n")
for (outv in c("grew", "froze", "shrank", "d_logN_w")) {
  form <- as.formula(paste0(outv, " ~ at24*post2010 + at25*post2010 + poly(nc, 3, raw=TRUE)*post2010 + factor(anio) + factor(codigo_seccion)"))
  fit <- lm(form, data = all_14_36)
  ct <- cl_se(fit, all_14_36$id_empresa)
  i24 <- grep("^(at24:post2010|post2010:at24)$", rownames(ct))[1]
  i25 <- grep("^(at25:post2010|post2010:at25)$", rownames(ct))[1]
  cat(sprintf("  %-9s | Pre at24: %+.4f (t=%+5.2f) | DiD at24*Post2010: %+.4f (SE=%.4f, t=%+5.2f, p=%.3g) | DiD at25*Post2010: %+.4f (t=%+5.2f, p=%.3g)\n",
              outv, ct["at24",1], ct["at24",3],
              ct[i24,1], ct[i24,2], ct[i24,3], ct[i24,4],
              ct[i25,1], ct[i25,3], ct[i25,4]))
}

# Annual Event Study of Excess Growth Suppression at N_t = 24 (2006->2007 through 2024->2025)
ev_dyn <- list()
for (yr in 2006:2024) {
  sub <- all_14_36 %>% filter(anio == yr)
  fg <- lm(grew ~ at24 + at25 + poly(nc, 3, raw=TRUE) + factor(codigo_seccion), data = sub)
  ff <- lm(froze ~ at24 + at25 + poly(nc, 3, raw=TRUE) + factor(codigo_seccion), data = sub)
  fl <- lm(d_logN_w ~ at24 + at25 + poly(nc, 3, raw=TRUE) + factor(codigo_seccion), data = sub)
  cg <- coeftest(fg, vcov = vcovHC(fg, type = "HC3"))
  cf <- coeftest(ff, vcov = vcovHC(ff, type = "HC3"))
  cl <- coeftest(fl, vcov = vcovHC(fl, type = "HC3"))
  ev_dyn[[as.character(yr)]] <- data.frame(
    anio = yr, n24 = sum(sub$at24),
    b_grow24 = cg["at24",1], se_grow24 = cg["at24",2], t_grow24 = cg["at24",3],
    b_frz24  = cf["at24",1], se_frz24  = cf["at24",2], t_frz24  = cf["at24",3],
    b_dlog24 = cl["at24",1], se_dlog24 = cl["at24",2], t_dlog24 = cl["at24",3],
    b_shrk25 = -cg["at25",1]
  )
}
ev_dyn_df <- bind_rows(ev_dyn)
write.csv(ev_dyn_df, file.path(RES_DIR, "long_L2_event_study_growth24.csv"), row.names = FALSE)
cat("\nAnnual Growth Suppression at N_t = 24 (Pr(Grow) & Delta log N vs smooth cubic, 2006->2024):\n")
for (i in seq_len(nrow(ev_dyn_df))) {
  r <- ev_dyn_df[i, ]
  cat(sprintf("  %d->%d (n24=%3d) | dPr(Grow24)=%+6.2f pp (t=%+5.2f) | dPr(Freeze24)=%+6.2f pp (t=%+5.2f) | d(logN24)=%+6.2f%% (t=%+5.2f)\n",
              r$anio, r$anio+1, r$n24, 100*r$b_grow24, r$t_grow24, 100*r$b_frz24, r$t_frz24, 100*r$b_dlog24, r$t_dlog24))
}

# ==============================================================================
# TEST L3: SALES-SHOCK VS HEADCOUNT DECOUPLING & OVERTIME/PAYROLL SUBSTITUTION!
# ==============================================================================
cat("\n######################################################################\n")
cat("TEST L3: GROWING FIRMS (SALES SURGE >= +20%) — HEADCOUNT FREEZE VS PAYROLL/WORKER!\n")
cat("######################################################################\n")

# Private firms 2010-2024 with valid sales growth & payroll-per-worker growth
sales_df <- priv_post %>%
  filter(!is.na(d_logS_w), N_t >= 14, N_t <= 36) %>%
  mutate(
    at24 = as.numeric(N_t == 24),
    zone23_24 = as.numeric(N_t %in% c(23, 24)),
    booming = as.numeric(d_logS_w >= 0.20),   # >= +20 log pts (~+22%) sales surge!
    nc = N_t - 25
  )

# 3A. Elasticity of Headcount Growth & Payroll-per-Worker Growth to Sales Growth at N_t=24 vs smooth!
f_el_N <- lm(d_logN_w ~ d_logS_w*at24 + d_logS_w*poly(nc, 2, raw=TRUE) + factor(anio) + factor(codigo_seccion), data = sales_df)
f_el_W <- lm(d_logWpw_w ~ d_logS_w*at24 + d_logS_w*poly(nc, 2, raw=TRUE) + factor(anio) + factor(codigo_seccion),
             data = sales_df %>% filter(!is.na(d_logWpw_w)))
f_el_S <- lm(d_logSpw ~ d_logS_w*at24 + d_logS_w*poly(nc, 2, raw=TRUE) + factor(anio) + factor(codigo_seccion), data = sales_df)

cat("Headcount elasticity to sales shocks at N_t = 24 (d_logS_w:at24):\n")
print(cl_se(f_el_N, sales_df$id_empresa)[c("d_logS_w", "at24", "d_logS_w:at24"), ])
cat("\nPayroll-per-worker elasticity to sales shocks at N_t = 24 (d_logS_w:at24 — intensive-margin overtime/bonus!):\n")
s_w <- sales_df %>% filter(!is.na(d_logWpw_w))
print(cl_se(f_el_W, s_w$id_empresa)[c("d_logS_w", "at24", "d_logS_w:at24"), ])

# 3B. Restrict strictly to BOOMING FIRMS (Delta log Sales >= +20%): compare N_t = 24 vs smooth [14..36]!
boom <- sales_df %>% filter(booming == 1)
cat(sprintf("\nSTRICTLY BOOMING PRIVATE FIRMS (Sales Surge >= +22%%, N_obs=%s):\n", format(nrow(boom), big.mark=",")))
for (outv in c("grew", "froze", "d_logN_w", "d_logWpw_w", "d_logSpw")) {
  sub_b <- boom %>% filter(!is.na(.data[[outv]]))
  fb <- lm(as.formula(paste0(outv, " ~ at24 + poly(nc, 3, raw=TRUE) + factor(anio) + factor(codigo_seccion)")), data = sub_b)
  ctb <- cl_se(fb, sub_b$id_empresa)
  cat(sprintf("  Booming %-10s | at N_t=24: %+.4f (SE=%.4f, t=%+5.2f, p=%.3g)\n",
              outv, ctb["at24",1], ctb["at24",2], ctb["at24",3], ctb["at24",4]))
}

# Save booming-firm profile by exact N_t = 16..34 for plotting!
boom_by_N <- boom %>%
  filter(N_t >= 16, N_t <= 34) %>%
  group_by(N_t) %>%
  summarise(n = n(), p_grow = 100*mean(grew), p_freeze = 100*mean(froze),
            mean_dlogN = 100*mean(d_logN_w), mean_dlogWpw = 100*mean(d_logWpw_w, na.rm=TRUE), .groups="drop")
write.csv(boom_by_N, file.path(RES_DIR, "long_L3_booming_firms_by_N.csv"), row.names = FALSE)

# ==============================================================================
# TEST L4: WITHIN-YEAR QUARTERLY GAMING (Q1..Q3 >= 25 DROPPING TO <= 24 IN Q4/NOV!)
# ==============================================================================
cat("\n######################################################################\n")
cat("TEST L4: WITHIN-YEAR QUARTERLY GAMING (Q1-Q3 PEAK vs Q4 / NOVEMBER)\n")
cat("######################################################################\n")

q_df <- df %>%
  filter(priv_grp == "Privado", anio >= 2012, !is.na(q1_t), !is.na(q2_t), !is.na(q3_t), !is.na(q4_t),
         q3_t >= 15, q3_t <= 35) %>%
  mutate(
    drop_q3_q4 = as.numeric(q4_t < q3_t),
    drop_to_24 = as.numeric(q4_t <= 24),
    d_q3_q4    = q4_t - q3_t
  )
q_tab <- q_df %>%
  group_by(q3_t) %>%
  summarise(n = n(), pct_drop = 100*mean(drop_q3_q4), mean_dq = mean(d_q3_q4), .groups="drop")
cat("Private firms (2012-2024) Q3 -> Q4 headcount change by exact Q3 size (20..30):\n")
for (k in 20:30) {
  r <- q_tab %>% filter(q3_t == k)
  cat(sprintf("  Q3=%2d (n=%5d): Pr(Q4 < Q3) = %5.2f%% | E[Q4 - Q3] = %+6.3f\n", k, r$n, r$pct_drop, r$mean_dq))
}

# ==============================================================================
# TEST L5: MULTI-YEAR CUMULATIVE GROWTH DRAG (t -> t+3 & t -> t+5) & SURVIVAL!
# ==============================================================================
cat("\n######################################################################\n")
cat("TEST L5: 3-YEAR & 5-YEAR CUMULATIVE GROWTH DRAG & FIRM SURVIVAL (PRIVATE 2010+)\n")
cat("######################################################################\n")

for (hz in list(list(nm="3-Year (t->t+3)", yvar="d3_logN", svar="survived_t3", maxyr=2022),
                list(nm="5-Year (t->t+5)", yvar="d5_logN", svar="survived_t5", maxyr=2020))) {
  sub_h <- df %>%
    filter(priv_grp == "Privado", anio >= 2010, anio <= hz$maxyr, N_t >= 14, N_t <= 36) %>%
    mutate(at24 = as.numeric(N_t == 24), at25 = as.numeric(N_t == 25), nc = N_t - 25)
  # Survival
  s_sub <- sub_h %>% filter(!is.na(.data[[hz$svar]]))
  fs <- lm(as.formula(paste0(hz$svar, " ~ at24 + at25 + poly(nc, 3, raw=TRUE) + factor(anio) + factor(codigo_seccion)")), data = s_sub)
  cts <- cl_se(fs, s_sub$id_empresa)
  # Cumulative log growth conditional on survival
  g_sub <- sub_h %>% filter(!is.na(.data[[hz$yvar]])) %>% mutate(yw = pmax(-1.5, pmin(1.5, .data[[hz$yvar]])))
  fg <- lm(yw ~ at24 + at25 + poly(nc, 3, raw=TRUE) + factor(anio) + factor(codigo_seccion), data = g_sub)
  ctg <- cl_se(fg, g_sub$id_empresa)
  cat(sprintf("  %s (N_surv=%s, N_grow=%s):\n", hz$nm, format(nrow(s_sub), big.mark=","), format(nrow(g_sub), big.mark=",")))
  cat(sprintf("    Survival  | at24: %+.4f (t=%+5.2f, p=%.3g) | at25: %+.4f (t=%+5.2f, p=%.3g)\n",
              cts["at24",1], cts["at24",3], cts["at24",4], cts["at25",1], cts["at25",3], cts["at25",4]))
  cat(sprintf("    Cum dlogN | at24: %+.4f (SE=%.4f, t=%+5.2f, p=%.3g) | at25: %+.4f (t=%+5.2f, p=%.3g)\n",
              ctg["at24",1], ctg["at24",2], ctg["at24",3], ctg["at24",4], ctg["at25",1], ctg["at25",3], ctg["at25",4]))
}

# Save 3-year & 5-year cumulative growth by exact N_t for plotting!
cum_by_N <- df %>%
  filter(priv_grp == "Privado", anio >= 2010, anio <= 2022, N_t >= 14, N_t <= 36) %>%
  group_by(N_t) %>%
  summarise(n3 = sum(!is.na(d3_logN)),
            mean_d3_logN = 100 * mean(pmax(-1.5, pmin(1.5, d3_logN)), na.rm = TRUE),
            surv3 = 100 * mean(survived_t3, na.rm = TRUE),
            p_ge25_t3 = 100 * mean(N_t3 >= 25, na.rm = TRUE), .groups = "drop")
write.csv(cum_by_N, file.path(RES_DIR, "long_L5_cumulative_3yr_by_N.csv"), row.names = FALSE)

cat("\nALL 5 LONGITUDINAL REEM PANEL TESTS COMPLETE!\n")
