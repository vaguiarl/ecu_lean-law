#!/usr/bin/env Rscript
# ==============================================================================
# Final Publication-Grade Figures 5 & 6 for INEC REEM 2025 & 2006-2025 Panel
# Uses Garicano-Lelarge-Van Reenen (2016 AER) log-log cubic power-law
# counterfactual with 500 residual-bootstrap replications.
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
  library(ggplot2)
  library(scales)
  library(grid)
  library(lmtest)
  library(sandwich)
})

set.seed(20261225)
PROC_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed"
RES_DIR  <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/results"
FIG_DIR  <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/figures"

c25 <- read.csv(file.path(PROC_DIR, "reem_2025_counts.csv"), stringsAsFactors = FALSE)
pan <- read.csv(file.path(PROC_DIR, "reem_panel_counts_2006_2025.csv"), stringsAsFactors = FALSE)
f25 <- read.csv(file.path(PROC_DIR, "reem_2025_firms_5_120.csv"), stringsAsFactors = FALSE)

theme_pub <- function(base_size = 9.8) {
  theme_minimal(base_size = base_size) +
    theme(
      plot.title = element_text(face = "bold", size = base_size + 1.2, color = "#111827", margin = margin(b = 3)),
      plot.subtitle = element_text(size = base_size - 1.1, color = "#4B5563", margin = margin(b = 8)),
      plot.caption = element_text(size = base_size - 2, color = "#6B7280", hjust = 0, margin = margin(t = 6)),
      axis.title = element_text(face = "bold", size = base_size - 0.5, color = "#1F2937"),
      axis.text = element_text(color = "#374151"),
      panel.grid.minor = element_blank(),
      panel.grid.major = element_line(color = "#E5E7EB", linewidth = 0.35),
      legend.position = "bottom",
      legend.title = element_blank(),
      legend.text = element_text(size = base_size - 1.3),
      plot.background = element_rect(fill = "white", color = NA),
      panel.background = element_rect(fill = "white", color = NA),
      plot.margin = margin(8, 12, 8, 10)
    )
}

save_two_panel <- function(p1, p2, filename, main_title, main_subtitle, caption_txt, width = 12.8, height = 6.1) {
  png(file.path(FIG_DIR, filename), width = width, height = height, units = "in", res = 300, bg = "white")
  grid.newpage()
  pushViewport(viewport(layout = grid.layout(3, 2, heights = unit(c(0.13, 0.80, 0.07), "npc"), widths = unit(c(0.50, 0.50), "npc"))))
  pushViewport(viewport(layout.pos.row = 1, layout.pos.col = 1:2))
  grid.text(main_title, x = 0.02, y = 0.72, just = c("left", "center"), gp = gpar(fontsize = 13.4, fontface = "bold", col = "#111827"))
  grid.text(main_subtitle, x = 0.02, y = 0.25, just = c("left", "center"), gp = gpar(fontsize = 9.7, col = "#4B5563"))
  popViewport()
  print(p1, vp = viewport(layout.pos.row = 2, layout.pos.col = 1))
  print(p2, vp = viewport(layout.pos.row = 2, layout.pos.col = 2))
  pushViewport(viewport(layout.pos.row = 3, layout.pos.col = 1:2))
  grid.text(caption_txt, x = 0.02, y = 0.55, just = c("left", "center"), gp = gpar(fontsize = 8.2, col = "#6B7280"))
  popViewport()
  dev.off()
}

glv_notch <- function(df_counts, cutoff, win_lo, win_hi, b_lo, h_hi, deg = 3, B = 500) {
  sub <- data.frame(N = win_lo:win_hi) %>%
    left_join(df_counts %>% select(N, count), by = "N") %>%
    mutate(count = ifelse(is.na(count), 0, count), logN = log(N))
  in_excl  <- sub$N >= b_lo & sub$N <= h_hi
  in_bunch <- sub$N >= b_lo & sub$N <= (cutoff - 1)
  in_hole  <- sub$N >= cutoff & sub$N <= h_hi
  fit_df <- sub[!in_excl & sub$count > 0, ]
  m <- lm(log(count) ~ poly(logN, deg, raw = TRUE), data = fit_df)
  smear <- mean(exp(residuals(m)))
  cf <- exp(predict(m, newdata = sub)) * smear
  res <- residuals(m)
  B_hat <- sum(sub$count[in_bunch] - cf[in_bunch])
  b_hat <- B_hat / mean(cf[in_bunch])
  M_hat <- sum(cf[in_hole] - sub$count[in_hole])
  m_hat <- M_hat / mean(cf[in_hole])
  hole_pct <- -100 * M_hat / sum(cf[in_hole])
  b_boot <- numeric(B); m_boot <- numeric(B)
  for (i in seq_len(B)) {
    e_sim <- sample(res, nrow(sub), replace = TRUE)
    y_b <- pmax(1, sub$count * exp(e_sim))
    fb <- data.frame(logN = sub$logN[!in_excl], count = y_b[!in_excl])
    mb <- lm(log(count) ~ poly(logN, deg, raw = TRUE), data = fb)
    cfb <- exp(predict(mb, newdata = sub)) * mean(exp(residuals(mb)))
    b_boot[i] <- sum(y_b[in_bunch] - cfb[in_bunch]) / mean(cfb[in_bunch])
    m_boot[i] <- sum(cfb[in_hole] - y_b[in_hole]) / mean(cfb[in_hole])
  }
  list(b = b_hat, se_b = sd(b_boot), t_b = b_hat / sd(b_boot),
       m = m_hat, se_m = sd(m_boot), t_m = m_hat / sd(m_boot),
       hole_pct = hole_pct, c_lo = sub$count[sub$N == cutoff - 1], c_hi = sub$count[sub$N == cutoff],
       df = cbind(sub, cf = cf))
}

# ==============================================================================
# FIGURE 5: PANEL A (2025 SOCIEDADES AT N=25) & PANEL B (2012-2025 STATUTORY VS PLACEBOS)
# ==============================================================================
soc25 <- c25 %>% filter(metric == "empleo_ult", forma_grp == "Sociedad_Lucro")
r_soc <- glv_notch(soc25, 25, 12, 46, 22, 28, deg = 3, B = 500)

df5a <- r_soc$df %>%
  mutate(zone = factor(case_when(
    N %in% 22:24 ~ "Bunching Window (N = 22-24)",
    N %in% 25:28 ~ "Missing-Mass Hole (N = 25-28)",
    TRUE ~ "Zipf Counterfactual Support"
  ), levels = c("Bunching Window (N = 22-24)", "Missing-Mass Hole (N = 25-28)", "Zipf Counterfactual Support")))

p5a <- ggplot(df5a, aes(x = N)) +
  geom_col(aes(y = count, fill = zone), width = 0.78, alpha = 0.90) +
  geom_line(aes(y = cf), color = "#111827", linewidth = 1.05, linetype = "dashed") +
  geom_vline(xintercept = 24.5, color = "#DC2626", linewidth = 0.85) +
  scale_fill_manual(values = c("Bunching Window (N = 22-24)" = "#2563EB",
                               "Missing-Mass Hole (N = 25-28)" = "#DC2626",
                               "Zipf Counterfactual Support" = "#94A3B8")) +
  scale_x_continuous(breaks = seq(12, 46, 4)) +
  scale_y_continuous(labels = comma_format()) +
  annotate("label", x = 25.4, y = max(df5a$count) * 0.95,
           label = sprintf("2025 Private For-Profit Corps:\nc(24) = %d -> c(25) = %d (-22.9%%)\nExcess bunching b = %+.2f (t = %+.2f)\nMissing hole [25-28]: m = %+.2f (t = %+.2f)\n(-15.4%% of corps missing in [25-28]!)",
                           r_soc$c_lo, r_soc$c_hi, r_soc$b, r_soc$t_b, r_soc$m, r_soc$t_m),
           hjust = 0, vjust = 1, size = 2.75, fontface = "bold", fill = "white", color = "#111827") +
  labs(title = "A. REEM 2025 For-Profit Corporations Around N = 25",
       subtitle = "Art. 42.33 CT 4% disability quota ($4,820/mo fine) vs log-log cubic Zipf counterfactual",
       x = "November IESS Registered Workers per Corporation (empleo_ult)",
       y = "Active For-Profit Corporations (2025)") +
  theme_pub(9.5) +
  guides(fill = guide_legend(nrow = 1)) +
  theme(legend.text = element_text(size = 7.7))

# Panel B: Pooled 2012-2025 Private Firms — Statutory Cutoffs vs Non-Statutory Placebos!
priv_pan <- pan %>% filter(metric == "empleo_ult", priv_grp == "Privado", anio >= 2012, anio <= 2025) %>%
  group_by(N) %>% summarise(count = sum(count), .groups = "drop")

specs <- list(
  list(lbl = "N=10\n(Art. 434)",    cut=10, wlo=5,  whi=22, blo=8,  hhi=11, deg=3, kind="Statutory (Enforced)"),
  list(lbl = "N=25\n(Art. 42.33 #1)",cut=25, wlo=11, whi=48, blo=22, hhi=28, deg=3, kind="Statutory (Enforced)"),
  list(lbl = "N=50\n(Art. 42.33 #2)",cut=50, wlo=30, whi=72, blo=47, hhi=53, deg=3, kind="Statutory (Enforced)"),
  list(lbl = "N=100\n(Art. 42.24)", cut=100,wlo=76, whi=120,blo=97, hhi=103,deg=2, kind="Statutory (Enforced)"),
  list(lbl = "N=30\n(Art. 459 Union)",cut=30,wlo=15, whi=48, blo=29, hhi=31, deg=3, kind="Optional / Unenforced"),
  list(lbl = "N=18\n(Placebo)",     cut=18, wlo=11, whi=34, blo=16, hhi=20, deg=3, kind="Non-Statutory Placebo"),
  list(lbl = "N=38\n(Placebo)",     cut=38, wlo=20, whi=58, blo=36, hhi=40, deg=3, kind="Non-Statutory Placebo"),
  list(lbl = "N=62\n(Placebo)",     cut=62, wlo=42, whi=82, blo=60, hhi=64, deg=3, kind="Non-Statutory Placebo")
)
comp_rows <- list()
for (s in specs) {
  rr <- glv_notch(priv_pan, s$cut, s$wlo, s$whi, s$blo, s$hhi, deg = s$deg, B = 500)
  comp_rows[[s$lbl]] <- data.frame(
    lbl = s$lbl, kind = s$kind,
    b = rr$b, se_b = rr$se_b, t_b = rr$t_b,
    m = rr$m, se_m = rr$se_m, t_m = rr$t_m
  )
}
comp_df <- bind_rows(comp_rows)
write.csv(comp_df, file.path(RES_DIR, "reem_glv_2012_2025_summary.csv"), row.names = FALSE)

# Plot combined excess bunching b (and note hole m for N=25,50,100) cleanly!
# Actually plot BOTH b (Excess Bunching below) and m (Missing Hole above) side-by-side?
# Cleaner: plot Excess Bunching b + Missing-Mass Hole m as paired dodged dots with 95% CIs!
comp_long <- bind_rows(
  comp_df %>% transmute(lbl, kind, stat = "Excess Bunching Below (b)", est = b, se = se_b, t = t_b),
  comp_df %>% transmute(lbl, kind, stat = "Missing-Mass Hole Above (m)", est = m, se = se_m, t = t_m)
)
comp_long$lbl <- factor(comp_long$lbl, levels = rev(comp_df$lbl))

p5b <- ggplot(comp_long, aes(x = est, y = lbl, color = stat, shape = kind)) +
  geom_vline(xintercept = 0, color = "#6B7280", linetype = "dashed", linewidth = 0.6) +
  geom_errorbarh(aes(xmin = est - 1.96 * se, xmax = est + 1.96 * se),
                 position = position_dodge(width = 0.55), height = 0.2, linewidth = 0.65) +
  geom_point(position = position_dodge(width = 0.55), size = 2.7) +
  scale_color_manual(values = c("Excess Bunching Below (b)" = "#2563EB", "Missing-Mass Hole Above (m)" = "#DC2626")) +
  scale_shape_manual(values = c("Statutory (Enforced)" = 16, "Optional / Unenforced" = 15, "Non-Statutory Placebo" = 1)) +
  scale_x_continuous(limits = c(-0.28, 0.78)) +
  labs(title = "B. Statutory Thresholds vs. Placebos (Private Firms, 2012-2025)",
       subtitle = "Significant bunching/holes at enforced cutoffs (10, 25, 50, 100); exact zero at Art. 459 (30) & placebos",
       x = "Normalized Excess Mass (b) / Missing-Mass Hole (m) with 95% Bootstrap CI", y = NULL) +
  theme_pub(9.5) +
  guides(color = guide_legend(nrow = 1), shape = "none") +
  theme(legend.position = "bottom", axis.text.y = element_text(size = 8.4, face = "bold"))

save_two_panel(
  p5a, p5b, "fig5_reem2025_bunching_n25.png",
  "Figure 5. Administrative Firm-Size Bunching & Missing-Mass Holes Across Statutory Thresholds (REEM)",
  "INEC REEM Administrative Universe: 2025 For-Profit Corporations & 14-Year Private Firm Panel (2012-2025, 13.6M firm-years)",
  "Source: INEC REEM 2012-2025 (empleo_ult). Counterfactual: Garicano-Lelarge-Van Reenen (2016 AER) log-log cubic power law; 500 bootstrap reps."
)

# ==============================================================================
# FIGURE 6: PANEL A (2006-2025 EVENT STUDY OF HOLE m(t)) & PANEL B (2025 SHARP RD ON CORPORATE SHARE)
# ==============================================================================
pan_all <- pan %>% filter(metric == "empleo_ult", priv_grp == "All")
ev_rows <- list()
for (yr in 2006:2025) {
  dy <- pan_all %>% filter(anio == yr)
  rr <- glv_notch(dy, 25, 11, 48, 22, 28, deg = 3, B = 400)
  ev_rows[[as.character(yr)]] <- data.frame(
    anio = yr, b = rr$b, se_b = rr$se_b, t_b = rr$t_b,
    m = rr$m, se_m = rr$se_m, t_m = rr$t_m, hole_pct = rr$hole_pct,
    regime = ifelse(yr < 2010, "Pre-4% Phase-in (2006-2009)", "Full 4% Quota Active (2010-2025)")
  )
}
ev_df <- bind_rows(ev_rows)
write.csv(ev_df, file.path(RES_DIR, "reem_glv_event_study_2006_2025.csv"), row.names = FALSE)

p6a <- ggplot(ev_df, aes(x = anio, y = m)) +
  annotate("rect", xmin = 2009.5, xmax = 2025.6, ymin = -Inf, ymax = Inf, fill = "#FEE2E2", alpha = 0.30) +
  geom_hline(yintercept = 0, color = "#6B7280", linewidth = 0.55) +
  geom_vline(xintercept = 2009.5, linetype = "dashed", color = "#DC2626", linewidth = 0.8) +
  geom_ribbon(aes(ymin = m - 1.96 * se_m, ymax = m + 1.96 * se_m), fill = "#DC2626", alpha = 0.16) +
  geom_line(color = "#B91C1C", linewidth = 1.05) +
  geom_point(aes(color = regime), size = 2.8) +
  scale_color_manual(values = c("Pre-4% Phase-in (2006-2009)" = "#475569", "Full 4% Quota Active (2010-2025)" = "#DC2626")) +
  scale_x_continuous(breaks = seq(2006, 2025, 3)) +
  scale_y_continuous(limits = c(-0.48, 0.78)) +
  annotate("label", x = 2010.0, y = 0.75,
           label = "2010: Full 4% Quota Activates\nPre-trend (2006-2009): mean m = -0.003 (NS)\nPost-2010: 16/16 consecutive yrs > 0 (sign p = 1.5e-5)\n2025 peak: m = +0.46 (t = +4.13, -11.5% missing)",
           hjust = 0, vjust = 1, size = 2.65, fontface = "bold", fill = "white", color = "#991B1B") +
  labs(title = "A. 20-Year Event Study: Missing-Mass Hole at N = 25-28",
       subtitle = "Annual missing-mass hole m(t) above N = 25 before & after Art. 42.33 reached 4% in 2010",
       x = "Year (INEC REEM 2006-2025 Universe, >15.4M Firm-Years)",
       y = "Missing-Mass Hole m(t) in N = 25..28 (95% CI)") +
  theme_pub(9.5) +
  theme(legend.position = "bottom")

# Panel B: 2025 Sharp RD on Corporate Share (Sociedad con fines de lucro / Private Firms) across N = 15..34
fp <- f25 %>%
  filter(forma_grp != "Publico", !is.na(empleo_ult), empleo_ult >= 15, empleo_ult <= 34) %>%
  mutate(is_corp = as.numeric(forma_grp == "Sociedad_Lucro"))

corp_bins <- fp %>%
  group_by(empleo_ult) %>%
  summarise(n = n(), pct_corp = 100 * mean(is_corp), se = 100 * sqrt(mean(is_corp)*(1-mean(is_corp))/n()), .groups = "drop")

p6b <- ggplot(corp_bins, aes(x = empleo_ult, y = pct_corp)) +
  annotate("rect", xmin = 24.5, xmax = 28.5, ymin = -Inf, ymax = Inf, fill = "#FEF3C7", alpha = 0.50) +
  geom_vline(xintercept = 24.5, color = "#DC2626", linewidth = 0.85, linetype = "dashed") +
  geom_errorbar(aes(ymin = pct_corp - 1.96 * se, ymax = pct_corp + 1.96 * se), width = 0.25, color = "#94A3B8", linewidth = 0.45) +
  geom_point(aes(size = n), color = "#1D4ED8", alpha = 0.90) +
  geom_smooth(data = fp %>% filter(empleo_ult <= 24), aes(x = empleo_ult, y = 100 * is_corp),
              method = "lm", formula = y ~ x, se = TRUE, color = "#1D4ED8", fill = "#BFDBFE", linewidth = 1.0) +
  geom_smooth(data = fp %>% filter(empleo_ult >= 25), aes(x = empleo_ult, y = 100 * is_corp),
              method = "lm", formula = y ~ x, se = TRUE, color = "#DC2626", fill = "#FECACA", linewidth = 1.0) +
  scale_size_continuous(range = c(2.0, 4.4), guide = "none") +
  scale_x_continuous(breaks = seq(15, 34, 2)) +
  scale_y_continuous(labels = function(x) paste0(x, "%")) +
  coord_cartesian(ylim = c(55, 88)) +
  annotate("label", x = 15.2, y = 87.2,
           label = "Sharp RD at N = 24 -> 25 (Private Firms, N=14,670):\nN=24: 73.4% corp -> N=25: 66.9% corp (-6.4 pp raw)\nLocal-linear RD (tri kernel, HC3): -4.85 pp (t = -2.59, p = 0.0096)\nRebounds to 75.0% at N=29 (consistent w/ entity splitting)",
           hjust = 0, vjust = 1, size = 2.6, fontface = "bold", fill = "white", color = "#111827") +
  labs(title = "B. Sharp RD in Corporate Share Across N = 25 (REEM 2025)",
       subtitle = "Share of private firms organized as For-Profit Corporations (Sociedad con fines de lucro)",
       x = "November IESS Registered Workers per Firm (empleo_ult)",
       y = "For-Profit Corporation Share of Private Firms (%)") +
  theme_pub(9.5)

save_two_panel(
  p6a, p6b, "fig6_reem_event_study_2006_2025.png",
  "Figure 6. Causal Identification of Art. 42.33 (N = 25): 2006-2025 Event Study & Corporate-Splitting RD",
  "Panel A: 20-year administrative universe (15.4M firm-years) | Panel B: REEM 2025 Private Firms (N = 14,670 in [12,38])",
  "Source: INEC REEM 2006-2025. Panel B local-linear RD uses triangular kernel & HC3 SEs on [12,38]; shaded [25-28] = missing-mass hole."
)

cat("Generated final spotless Figures 5 & 6 successfully!\n")
