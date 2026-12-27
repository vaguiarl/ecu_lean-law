#!/usr/bin/env Rscript
# ==============================================================================
# Publication-Grade ggplot2 Figures for INEC ENEMDU 2026 (Jan-Nov 2026)
# Clean layout, zero overlapping legends/labels, 100% internal numeric consistency.
# ==============================================================================

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(scales)
  library(grid)
})

RES_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/results"
FIG_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/figures"
dir.create(FIG_DIR, showWarnings = FALSE, recursive = TRUE)

theme_pub <- function(base_size = 10.2) {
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
  pushViewport(viewport(layout = grid.layout(
    nrow = 3, ncol = 2,
    heights = unit(c(0.13, 0.80, 0.07), "npc"),
    widths = unit(c(0.50, 0.50), "npc")
  )))
  pushViewport(viewport(layout.pos.row = 1, layout.pos.col = 1:2))
  grid.text(main_title, x = 0.02, y = 0.72, just = c("left", "center"),
            gp = gpar(fontsize = 13.5, fontface = "bold", col = "#111827"))
  grid.text(main_subtitle, x = 0.02, y = 0.25, just = c("left", "center"),
            gp = gpar(fontsize = 9.8, col = "#4B5563"))
  popViewport()
  print(p1, vp = viewport(layout.pos.row = 2, layout.pos.col = 1))
  print(p2, vp = viewport(layout.pos.row = 2, layout.pos.col = 2))
  pushViewport(viewport(layout.pos.row = 3, layout.pos.col = 1:2))
  grid.text(caption_txt, x = 0.02, y = 0.55, just = c("left", "center"),
            gp = gpar(fontsize = 8.2, col = "#6B7280"))
  popViewport()
  dev.off()
}

# ==============================================================================
# FIGURE 1: 240-HOUR DIVISOR OVERTIME PARADOX (ENEMDU 2026)
# ==============================================================================
grad_plot <- bind_rows(
  data.frame(cat = "Public\n(LOSEP\nPlacebo)", pct_gt40 = 3.66, se = 0.86, grp = "Control"),
  data.frame(cat = "Priv. Formal\n>$1,400", pct_gt40 = 15.38, se = 1.49, grp = "Private Formal"),
  data.frame(cat = "Priv. Formal\n$900-$1.4k", pct_gt40 = 22.89, se = 1.45, grp = "Private Formal"),
  data.frame(cat = "Priv. Formal\n$650-$900", pct_gt40 = 25.55, se = 1.78, grp = "Private Formal"),
  data.frame(cat = "Priv. Formal\n$520-$650", pct_gt40 = 25.24, se = 1.44, grp = "Private Formal"),
  data.frame(cat = "Priv. Formal\n$480-$520\n(Near SBU)", pct_gt40 = 23.29, se = 1.39, grp = "Private Formal (Near SBU)"),
  data.frame(cat = "Priv. Informal\n(Unregulated)", pct_gt40 = 26.18, se = 1.16, grp = "Unregulated")
)
grad_plot$cat <- factor(grad_plot$cat, levels = grad_plot$cat)

p1a <- ggplot(grad_plot, aes(x = cat, y = pct_gt40, fill = grp)) +
  geom_col(width = 0.64, alpha = 0.92) +
  geom_errorbar(aes(ymin = pct_gt40 - 1.96 * se, ymax = pct_gt40 + 1.96 * se),
                width = 0.22, linewidth = 0.5, color = "#1F2937") +
  geom_text(aes(y = pct_gt40 + 1.96 * se + 1.1, label = sprintf("%.1f%%", pct_gt40)),
            size = 3.0, fontface = "bold", color = "#111827") +
  scale_fill_manual(values = c("Control" = "#94A3B8", "Private Formal" = "#2563EB",
                               "Private Formal (Near SBU)" = "#DC2626", "Unregulated" = "#F59E0B")) +
  scale_y_continuous(limits = c(0, 33.5), labels = function(x) paste0(x, "%")) +
  labs(title = "A. Share Habitually Working >40 Hours/Week (p51a)",
       subtitle = "Private formal workers match unregulated informal rates; regressive gradient peaks near SBU",
       x = NULL, y = "Weighted Share Working >40h/wk") +
  theme_pub(9.6) +
  theme(axis.text.x = element_text(size = 7.8, lineheight = 0.95),
        legend.position = "none")

# Panel B: Single unified legend at bottom, zero overlap!
s_levels <- c(
  "True +50% Overtime Penalty (FLSA Benchmark)",
  "Ecuador Art. 55 Formula (1.5/240 = 1/160)",
  "Observed Paid OT (p26=2, 8.8% of >40h)",
  "Observed All Formal >40h (90.6% 'Horario Normal')"
)
h_grid <- seq(40, 52, by = 1)
ex <- h_grid - 40
theory_df <- bind_rows(
  data.frame(h = h_grid, pct_hw = 100 * ((1 + 1.5 * ex / 40) / (h_grid / 40) - 1),
             lo = NA_real_, hi = NA_real_, series = s_levels[1]),
  data.frame(h = h_grid, pct_hw = 100 * ((1 + ex / 40) / (h_grid / 40) - 1),
             lo = NA_real_, hi = NA_real_, series = s_levels[2]),
  data.frame(h = h_grid,
             pct_hw = 100 * (exp(-0.002845 * ex) - 1),
             lo = 100 * (exp((-0.002845 - 1.96 * 0.002717) * ex) - 1),
             hi = 100 * (exp((-0.002845 + 1.96 * 0.002717) * ex) - 1),
             series = s_levels[3]),
  data.frame(h = h_grid,
             pct_hw = 100 * (exp(-0.020411 * ex) - 1),
             lo = 100 * (exp((-0.020411 - 1.96 * 0.001375) * ex) - 1),
             hi = 100 * (exp((-0.020411 + 1.96 * 0.001375) * ex) - 1),
             series = s_levels[4])
)
theory_df$series <- factor(theory_df$series, levels = s_levels)

col_map <- setNames(c("#059669", "#111827", "#2563EB", "#DC2626"), s_levels)
lty_map <- setNames(c("dashed", "dotted", "solid", "solid"), s_levels)

p1b <- ggplot(theory_df, aes(x = h, y = pct_hw, color = series, linetype = series)) +
  geom_hline(yintercept = 0, color = "#9CA3AF", linewidth = 0.4) +
  geom_ribbon(data = theory_df %>% filter(!is.na(lo)),
              aes(ymin = lo, ymax = hi, fill = series), alpha = 0.16, color = NA, show.legend = FALSE) +
  geom_line(linewidth = 1.15) +
  scale_color_manual(name = NULL, values = col_map) +
  scale_linetype_manual(name = NULL, values = lty_map) +
  scale_fill_manual(values = col_map, guide = "none") +
  scale_x_continuous(breaks = seq(40, 52, 2)) +
  scale_y_continuous(limits = c(-28, 16), labels = function(x) sprintf("%+.0f%%", x)) +
  annotate("text", x = 51.9, y = 13.4, label = "+11.5% (True +50%)", hjust = 1, size = 2.85, color = "#059669", fontface = "bold") +
  annotate("text", x = 51.9, y = 1.8, label = "0.0% (Art. 55 240h Divisor)", hjust = 1, size = 2.85, color = "#111827", fontface = "bold") +
  annotate("text", x = 51.9, y = -6.2, label = "-3.4% (Paid OT p26=2, p=0.30)", hjust = 1, size = 2.85, color = "#2563EB", fontface = "bold") +
  annotate("text", x = 51.9, y = -25.8, label = "-21.7% (All Formal >40h, t=-14.8)", hjust = 1, size = 2.85, color = "#DC2626", fontface = "bold") +
  labs(title = "B. Effective Hourly Wage Trajectory Above 40h/Week",
       subtitle = "Controlled WLS slope (educ, age^2, sex, industry, area, month FE; UPM-clustered 95% CI)",
       x = "Weekly Hours Worked (40h Statutory Baseline -> 52h Art. 55 Cap)",
       y = "% Change in Average Hourly Gross Wage vs 40h") +
  theme_pub(9.6) +
  theme(legend.position = "none")

save_two_panel(
  p1a, p1b, "fig1_overtime_240h_paradox.png",
  "Figure 1. Empirical Signature of Ecuador's 240-Hour Divisor Overtime Paradox (ENEMDU 2026)",
  "Pooled INEC ENEMDU Jan-Nov 2026 (N = 25,081 Private Formal, 13,244 Public, 19,022 Private Informal salaried workers)",
  "Source: Authors' calculations from INEC ENEMDU 2026 (Jan-Nov). Gross wage = p66 + p67. Error bars/ribbons = 95% CI clustered by INEC UPM."
)

# ==============================================================================
# FIGURE 2: SBU ($482) KLEVEN BUNCHING, SHARP FORMALITY RD & EXCLUSION BAND
# ==============================================================================
grid_c <- read.csv(file.path(RES_DIR, "testC_sbu_bunching_grid.csv"), stringsAsFactors = FALSE)
wbins  <- read.csv(file.path(RES_DIR, "testC_wage_formality_bins.csv"), stringsAsFactors = FALSE)

grid_plot <- grid_c %>% filter(wage_mid >= 250, wage_mid <= 980) %>%
  mutate(w_k = w / 1e3, cf_k = cf / 1e3)

p2a <- ggplot(grid_plot, aes(x = wage_mid)) +
  annotate("rect", xmin = 482, xmax = 676.29, ymin = 0, ymax = Inf,
           fill = "#FEF3C7", alpha = 0.55) +
  geom_col(aes(y = w_k), width = 8.5, fill = "#2563EB", alpha = 0.84) +
  geom_line(aes(y = cf_k), color = "#DC2626", linewidth = 1.05, linetype = "dashed") +
  geom_vline(xintercept = 482, color = "#111827", linewidth = 0.75) +
  geom_vline(xintercept = 676.29, color = "#B45309", linewidth = 0.75, linetype = "dashed") +
  annotate("label", x = 493, y = max(grid_plot$w_k) * 0.94,
           label = "2026 SBU = $482\nKleven b = 16.94 (t=5.6)\n6.65x counterfactual\n27.5% of formal FT",
           hjust = 0, vjust = 1, size = 2.7, fontface = "bold", fill = alpha("white", 0.92), color = "#111827") +
  annotate("label", x = 688, y = max(grid_plot$w_k) * 0.55,
           label = "Year-2+ Formal Cost\n= $676.29/mo\n(+40.3% wedge)",
           hjust = 0, vjust = 0.5, size = 2.75, fontface = "bold", fill = "#FFFBEB", color = "#92400E") +
  scale_x_continuous(breaks = seq(300, 950, 100), labels = dollar_format()) +
  scale_y_continuous(labels = comma_format()) +
  labs(title = "A. Private Formal Gross Wage Bunching at SBU ($482)",
       subtitle = "$10 gross wage bins (p66 + p67) vs degree-5 counterfactual; shaded Exclusion Band [$482, $676.29]",
       x = "Monthly Gross Cash Wage (USD)", y = "Weighted Worker-Months (Thousands)") +
  theme_pub(9.6)

wb_sub <- wbins %>% filter(bin20 >= 220, bin20 <= 900)
wb_lo  <- wb_sub %>% filter(bin20 < 482)
wb_hi  <- wb_sub %>% filter(bin20 >= 482)

p2b <- ggplot(wb_sub, aes(x = bin20, y = 100 * formality_rate)) +
  annotate("rect", xmin = 482, xmax = 676.29, ymin = 0, ymax = 100,
           fill = "#FEF3C7", alpha = 0.55) +
  geom_vline(xintercept = 482, color = "#111827", linewidth = 0.75) +
  geom_vline(xintercept = 676.29, color = "#B45309", linewidth = 0.75, linetype = "dashed") +
  geom_point(aes(size = w_tot), color = "#1D4ED8", alpha = 0.86) +
  geom_smooth(data = wb_lo %>% filter(bin20 >= 320), method = "lm", formula = y ~ x, se = TRUE,
              color = "#DC2626", fill = "#FCA5A5", linewidth = 1.0) +
  geom_smooth(data = wb_hi %>% filter(bin20 <= 640), method = "lm", formula = y ~ x, se = TRUE,
              color = "#059669", fill = "#6EE7B7", linewidth = 1.0) +
  scale_size_continuous(range = c(1.6, 5.2), guide = "none") +
  scale_x_continuous(breaks = seq(250, 900, 100), labels = dollar_format()) +
  scale_y_continuous(limits = c(0, 102), labels = function(x) paste0(x, "%")) +
  annotate("label", x = 225, y = 85,
           label = "Sharp RD at $482 (bw=$100):\n+51.2 pp IESS jump (t = 15.98)\n+46.4 pp w/ controls (t = 16.00)",
           hjust = 0, size = 2.85, fontface = "bold", fill = "white", color = "#111827") +
  annotate("label", x = 492, y = 19,
           label = "38.1% of FT Private Informal\nworkers sit inside [$482, $676.29)\n(only 5.5% earn >= $676.29)",
           hjust = 0, size = 2.8, fontface = "bold", fill = "#FFFBEB", color = "#92400E") +
  labs(title = "B. Sharp Formality Discontinuity at SBU = $482",
       subtitle = "Pr(IESS Formal | Gross Wage) for Private FT Salaried (N = 37,421); $20 bins + local linear RD",
       x = "Monthly Gross Cash Wage (USD)", y = "Formal IESS Affiliation Rate (%)") +
  theme_pub(9.6)

save_two_panel(
  p2a, p2b, "fig2_sbu482_rd_bunching.png",
  "Figure 2. SBU ($482) Statutory Wage Bunching, Formality Discontinuity & Exclusion Band",
  "Pooled INEC ENEMDU Jan-Nov 2026: Full-time (>=35h/wk) Private Salaried Workers (N = 24,099 Formal; 13,322 Informal)",
  "Source: INEC ENEMDU 2026 (Jan-Nov). Local linear RD uses triangular kernel & UPM-clustered SEs. Kleven SE from 500 residual bootstrap reps."
)

# ==============================================================================
# FIGURE 3: TENURE CLIFFS — ART. 15/196 YEAR-1 CLIFF & ART. 216 YEAR-20
# ==============================================================================
ten_df <- read.csv(file.path(RES_DIR, "testB_tenure_density.csv"), stringsAsFactors = FALSE)

t_early <- ten_df %>%
  filter(group_sector %in% c("Private_Formal", "Public"), p45 >= 0, p45 <= 10) %>%
  mutate(Sector = ifelse(group_sector == "Private_Formal", "Private Formal (Código del Trabajo)", "Public Sector (LOSEP)"))

p3a <- ggplot(t_early, aes(x = p45, y = pct_temp, color = Sector, shape = Sector)) +
  geom_vline(xintercept = 0.5, linetype = "dashed", color = "#DC2626", linewidth = 0.7) +
  geom_vline(xintercept = 3.0, linetype = "dotted", color = "#6B7280", linewidth = 0.7) +
  geom_line(linewidth = 1.05) +
  geom_point(size = 2.8) +
  scale_color_manual(values = c("Private Formal (Código del Trabajo)" = "#2563EB", "Public Sector (LOSEP)" = "#94A3B8")) +
  scale_x_continuous(breaks = 0:10) +
  scale_y_continuous(limits = c(0, 92), labels = function(x) paste0(x, "%")) +
  annotate("label", x = 3.6, y = 84,
           label = "Year 0 -> 1 Private Formal Cliff:\n62.3% -> 34.3% temp share\nControlled jump: -26.0 pp (t = -8.93)\n(Art. 15 Probation + Art. 196 Reserve)",
           hjust = 0, vjust = 1, size = 2.75, fontface = "bold", fill = "white", color = "#1E3A8A") +
  annotate("text", x = 3.15, y = 6, label = "Year 3: Art. 188\nseverance kink", hjust = 0, size = 2.65, color = "#4B5563") +
  labs(title = "A. Early-Tenure Temporary Contract Cliff (Year 0 -> 1)",
       subtitle = "Share with Temporary/Eventual contract (p43 = 3) by years of tenure (p45)",
       x = "Years of Tenure (p45; 0 = Less than 1 Year)", y = "Temporary Contract Share (%)") +
  theme_pub(9.6) +
  theme(legend.position = "bottom")

pf_t <- ten_df %>% filter(group_sector == "Private_Formal", p45 >= 12, p45 <= 28) %>% select(p45, d_pf = density)
pu_t <- ten_df %>% filter(group_sector == "Public", p45 >= 12, p45 <= 28) %>% select(p45, d_pu = density)
rat_df <- inner_join(pf_t, pu_t, by = "p45") %>%
  mutate(ratio = d_pf / d_pu,
         is_mult5 = ifelse(p45 %% 5 == 0, "Heaped (Multiple of 5)", "Non-Heaped Exact Year"))

p3b <- ggplot(rat_df, aes(x = p45, y = ratio)) +
  geom_vline(xintercept = 19.5, linetype = "dashed", color = "#DC2626", linewidth = 0.8) +
  geom_line(data = rat_df %>% filter(p45 %% 5 != 0), color = "#2563EB", linewidth = 0.9, alpha = 0.65) +
  geom_point(aes(color = is_mult5, shape = is_mult5), size = 3.1) +
  geom_smooth(data = rat_df %>% filter(p45 %% 5 != 0, p45 <= 19), method = "lm", formula = y ~ x, se = FALSE, color = "#1D4ED8", linewidth = 0.9) +
  geom_smooth(data = rat_df %>% filter(p45 %% 5 != 0, p45 >= 21), method = "lm", formula = y ~ x, se = FALSE, color = "#DC2626", linewidth = 0.9) +
  scale_color_manual(values = c("Non-Heaped Exact Year" = "#2563EB", "Heaped (Multiple of 5)" = "#F59E0B")) +
  scale_x_continuous(breaks = seq(12, 28, 2)) +
  scale_y_continuous(limits = c(0.18, 1.08)) +
  annotate("label", x = 12.1, y = 1.06,
           label = "Year 19 -> 20 (Art. 216 Jubilación Patronal):\nNon-heaped PF/Pub drops 0.44 (t=16-19) -> 0.33 (t=21-23)\nDiff-in-Disc vs Informal: -10.0 pp (p=0.052)\nCAVEAT: p45 = occupation tenure (not firm-specific)",
           hjust = 0, vjust = 1, size = 2.6, fill = alpha("white", 0.94), color = "#111827") +
  labs(title = "B. Late-Career Relative Density Around Year 20 (PF / Public)",
       subtitle = "Relative share f(PF)/f(Public) cancels common 5-year heaping; occupation-tenure caveat noted",
       x = "Years of Tenure (p45)", y = "Relative Density Ratio: Private Formal / Public") +
  theme_pub(9.6) +
  theme(legend.position = "bottom")

save_two_panel(
  p3a, p3b, "fig3_tenure_cliffs_art15_art216.png",
  "Figure 3. Tenure Cliffs: Art. 15/196 Year-1 Discontinuity & Art. 216 Year-20 Evidence",
  "Pooled INEC ENEMDU Jan-Nov 2026 (N = 25,335 Private Formal; 13,390 Public; 19,518 Private Informal)",
  "Source: INEC ENEMDU 2026 (Jan-Nov). Note: ENEMDU p45 measures occupation tenure, attenuating single-employer Art. 216 exits; UPM-clustered SEs."
)

# ==============================================================================
# FIGURE 4: IESS SEGURO DE DESEMPLEO 60-DAY CLIFF (exact [1..52w] shares!)
# ==============================================================================
unemp <- read.csv("/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed/enemdu_2026_unemployed.csv",
                  stringsAsFactors = FALSE)
u_all <- unemp %>%
  filter(p37 == 1, !is.na(p38), !is.na(p39), p42 == 2, p38 %in% c(1, 2, 3, 5, 6), p39 >= 1, p39 <= 52) %>%
  mutate(Group = ifelse(p38 %in% c(1, 2, 5),
                        "Involuntary Exit (Eligible for IESS UI at Day 61: p38 in {1,2,5})",
                        "Voluntary Exit Placebo (Ineligible for IESS UI: p38 in {3,6})"))

u_tot <- u_all %>% group_by(Group) %>% summarise(tot_w = sum(fexp), .groups = "drop")
uh_16 <- u_all %>%
  filter(p39 >= 1, p39 <= 16) %>%
  group_by(Group, p39) %>%
  summarise(w = sum(fexp), .groups = "drop") %>%
  left_join(u_tot, by = "Group") %>%
  mutate(pct = 100 * w / tot_w)

p4 <- ggplot(uh_16, aes(x = factor(p39), y = pct, fill = Group)) +
  annotate("rect", xmin = 7.5, xmax = 12.5, ymin = 0, ymax = Inf,
           fill = "#FEE2E2", alpha = 0.55) +
  geom_col(position = position_dodge(width = 0.78), width = 0.72, alpha = 0.92) +
  geom_vline(xintercept = 7.5, linetype = "dashed", color = "#DC2626", linewidth = 0.85) +
  scale_fill_manual(values = c(
    "Involuntary Exit (Eligible for IESS UI at Day 61: p38 in {1,2,5})" = "#DC2626",
    "Voluntary Exit Placebo (Ineligible for IESS UI: p38 in {3,6})" = "#64748B"
  )) +
  scale_y_continuous(limits = c(0, 18.5), labels = function(x) paste0(x, "%")) +
  annotate("label", x = 8.4, y = 17.8,
           label = "Day 60 (~8.57 wks) IESS Subsidy Trigger ($1,687):\nWeeks 8-12 Share: 28.2% Involuntary vs 18.7% Voluntary\nDiff-in-Diff (w/ controls): +11.63 pp (SE=3.95, t=2.95, p=0.0032)\n(Weeks 1-7 pre-cliff: Voluntary >= Involuntary)",
           hjust = 0, vjust = 1, size = 2.95, fontface = "bold", fill = "white", color = "#991B1B") +
  labs(title = "Figure 4. IESS Seguro de Desempleo 60-Day Cliff: Unemployment Duration Distribution (ENEMDU 2026)",
       subtitle = "Weeks since leaving prior private salaried job (p39, N = 2,294: 1,581 Involuntary vs 713 Voluntary Placebo)",
       x = "Weeks Since Leaving Prior Job (p39; Survey Month-Heaping at 4, 8, 12, 16 Weeks)",
       y = "Weighted Share of All Unemployed [1-52 wks] (%)",
       caption = "Source: INEC ENEMDU Jan-Nov 2026 (p42=2 prior private salaried, p37=1, p39 in 1..52w). Shaded = [8-12w] UI activation window. UPM-clustered SEs.") +
  theme_pub(10.0) +
  theme(legend.position = "bottom") +
  guides(fill = guide_legend(ncol = 1))

ggsave(file.path(FIG_DIR, "fig4_ui_60day_cliff.png"), p4, width = 10.6, height = 5.6, dpi = 300, bg = "white")
cat("Re-rendered clean Figures 1-4 successfully.\n")
