#!/usr/bin/env Rscript
# ==============================================================================
# Publication-Grade Figure 8: Longitudinal Firm Dynamics & (S,s) Leapfrogging
# Around Art. 42.33 (N = 25 & N = 50) in the 20-Year REEM Panel (2006-2025)
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
  library(ggplot2)
  library(scales)
  library(grid)
})

RES_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/results"
FIG_DIR <- "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/figures"

ss_df <- read.csv(file.path(RES_DIR, "long_L1b_leapfrog_by_N.csv"), stringsAsFactors = FALSE)

theme_pub <- function(base_size = 9.8) {
  theme_minimal(base_size = base_size) +
    theme(
      plot.title = element_text(face = "bold", size = base_size + 1.2, color = "#111827", margin = margin(b = 3)),
      plot.subtitle = element_text(size = base_size - 1.1, color = "#4B5563", margin = margin(b = 8)),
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

# Panel A: Small Incremental Hiring (+1..+3 workers) vs Smooth Cubic Counterfactual across N_t = 16..34
# Also show Pr(Grow) drop visually via Small Incremental Hiring (+1..+3) which accounts for 87% of the effect!
sub_a <- ss_df %>% filter(N_t >= 16, N_t <= 34) %>%
  mutate(
    se_sm = sqrt((p_small_grow/100) * (1 - p_small_grow/100) / n) * 100,
    se_bg = sqrt((p_big_jump/100) * (1 - p_big_jump/100) / n) * 100,
    zone = ifelse(N_t %in% c(24, 25), "Art. 42.33 Notch Zone (N = 24-25)", "Smooth Support")
  )

# Smooth cubic counterfactual fitted excluding N_t in {24, 25}
m_sm <- lm(p_small_grow ~ poly(N_t, 3, raw = TRUE), data = sub_a %>% filter(!(N_t %in% c(24, 25))))
m_bg <- lm(p_big_jump   ~ poly(N_t, 3, raw = TRUE), data = sub_a %>% filter(!(N_t %in% c(24, 25))))
sub_a$cf_sm <- predict(m_sm, newdata = sub_a)
sub_a$cf_bg <- predict(m_bg, newdata = sub_a)

# Long plot comparing Small Incremental Growth (+1..+3) vs Big Leapfrog Jumps (>=+5)!
p8a <- ggplot(sub_a, aes(x = N_t)) +
  annotate("rect", xmin = 23.5, xmax = 25.5, ymin = -Inf, ymax = Inf, fill = "#FEE2E2", alpha = 0.55) +
  geom_vline(xintercept = 24.5, color = "#DC2626", linetype = "dashed", linewidth = 0.8) +
  # Smooth counterfactuals
  geom_line(aes(y = cf_sm), color = "#1E3A8A", linetype = "dashed", linewidth = 0.85, alpha = 0.8) +
  geom_line(aes(y = cf_bg), color = "#059669", linetype = "dashed", linewidth = 0.85, alpha = 0.8) +
  # Observed points + 95% CIs
  geom_errorbar(aes(ymin = p_small_grow - 1.96 * se_sm, ymax = p_small_grow + 1.96 * se_sm),
                width = 0.25, color = "#2563EB", linewidth = 0.45) +
  geom_point(aes(y = p_small_grow, color = "Small Incremental Hiring (+1..+3 workers)"), size = 2.6) +
  geom_errorbar(aes(ymin = p_big_jump - 1.96 * se_bg, ymax = p_big_jump + 1.96 * se_bg),
                width = 0.25, color = "#059669", linewidth = 0.45) +
  geom_point(aes(y = p_big_jump, color = "Large Leapfrog Expansion (>= +5 workers)"), size = 2.6, shape = 17) +
  scale_color_manual(values = c(
    "Small Incremental Hiring (+1..+3 workers)" = "#1D4ED8",
    "Large Leapfrog Expansion (>= +5 workers)" = "#059669"
  )) +
  scale_x_continuous(breaks = seq(16, 34, 2)) +
  scale_y_continuous(limits = c(8.8, 26.5), labels = function(x) paste0(x, "%")) +
  annotate("label", x = 16.2, y = 26.1,
           label = "Dynamic (S,s) Fixed-Cost Notch at N = 24:\nSmall Hiring (+1..+3): -2.44 pp (t = -4.91, p = 9.1e-7)\nLarge Jumps (>= +5): +0.16 pp (t = +0.34, p = 0.74 — NS!)\n87% of growth drop is suppressed incremental hiring",
           hjust = 0, vjust = 1, size = 2.6, fontface = "bold", fill = "white", color = "#111827") +
  labs(title = "A. (S,s) Fixed-Cost Leapfrogging Across N = 25 (Private 2010-2024)",
       subtitle = "Exact 1-year hiring probabilities vs. smooth cubic counterfactual (N = 173,782 transitions)",
       x = "Base-Year November IESS Headcount (N_t)",
       y = "1-Year Transition Probability (%)") +
  theme_pub(9.4) +
  guides(color = guide_legend(nrow = 2))

# Panel B: Forest Plot of Firm-Clustered Dynamic Effects vs. Placebos (95% CI)!
forest_df <- data.frame(
  label = c(
    "For-Profit Corps N=24: Pr(Grow)",
    "All Private N=24: Pr(Grow)",
    "All Private N=24: Small Grow (+1..+3)",
    "All Private N=24: Q3->Q4 Audit Growth",
    "All Private N=49: Pr(Grow) [2nd Step]",
    "All Private N=24: Big Jump (>= +5)",
    "Public Sector Placebo N=24: Pr(Grow)",
    "Private Placebo N=17: Pr(Grow)",
    "Art. 459 Union N=29: Pr(Grow)",
    "Private Placebo N=37: Pr(Grow)"
  ),
  est = c(-3.44, -2.79, -2.44, -2.29, -3.11, +0.16, +0.70, +0.07, +0.62, -0.03),
  se  = c( 0.79,  0.62,  0.50,  0.66,  1.30,  0.46,  1.41,  0.44,  0.79,  1.00),
  grp = c(
    "Treated Statutory Notch", "Treated Statutory Notch", "Treated Statutory Notch",
    "Treated Statutory Notch", "Treated Statutory Notch",
    "Leapfrog / Placebo (Expected Zero)", "Leapfrog / Placebo (Expected Zero)",
    "Leapfrog / Placebo (Expected Zero)", "Leapfrog / Placebo (Expected Zero)",
    "Leapfrog / Placebo (Expected Zero)"
  )
)
forest_df$label <- factor(forest_df$label, levels = rev(forest_df$label))

p8b <- ggplot(forest_df, aes(x = est, y = label, color = grp, shape = grp)) +
  geom_vline(xintercept = 0, color = "#6B7280", linetype = "dashed", linewidth = 0.65) +
  geom_errorbar(aes(xmin = est - 1.96 * se, xmax = est + 1.96 * se),
                orientation = "y", width = 0.25, linewidth = 0.7) +
  geom_point(size = 2.8) +
  geom_text(aes(x = ifelse(est < -1, est - 1.96 * se - 0.25, est + 1.96 * se + 0.25),
                hjust = ifelse(est < -1, 1, 0),
                label = sprintf("%+.2f pp", est)),
            size = 2.6, fontface = "bold", show.legend = FALSE) +
  scale_color_manual(values = c(
    "Treated Statutory Notch" = "#DC2626",
    "Leapfrog / Placebo (Expected Zero)" = "#475569"
  )) +
  scale_shape_manual(values = c("Treated Statutory Notch" = 16, "Leapfrog / Placebo (Expected Zero)" = 1)) +
  scale_x_continuous(limits = c(-7.6, 5.4), labels = function(x) sprintf("%+.0f pp", x)) +
  labs(title = "B. Dynamic Bottleneck vs. Leapfrog & Placebo Tests",
       subtitle = "Firm-clustered (id_empresa) regressions with Year & Industry FE (95% CI)",
       x = "Estimated Discontinuity in Growth Probability (Percentage Points)",
       y = NULL) +
  theme_pub(9.4) +
  guides(color = guide_legend(nrow = 2), shape = guide_legend(nrow = 2)) +
  theme(axis.text.y = element_text(size = 7.9, face = "bold"))

png(file.path(FIG_DIR, "fig8_reem_longitudinal_dynamics.png"), width = 13.0, height = 6.2, units = "in", res = 300, bg = "white")
grid.newpage()
pushViewport(viewport(layout = grid.layout(3, 2, heights = unit(c(0.13, 0.80, 0.07), "npc"), widths = unit(c(0.49, 0.51), "npc"))))
pushViewport(viewport(layout.pos.row = 1, layout.pos.col = 1:2))
grid.text("Figure 8. Longitudinal Firm-Panel Proof of Dynamic (S,s) Bottlenecks at Art. 42.33 Thresholds (REEM 2006-2025)",
          x = 0.02, y = 0.72, just = c("left", "center"), gp = gpar(fontsize = 13.0, fontface = "bold", col = "#111827"))
grid.text("Persistent id_empresa panel (472,867 firm-year transitions across 93,206 unique firms; SEs clustered by firm)",
          x = 0.02, y = 0.25, just = c("left", "center"), gp = gpar(fontsize = 9.5, col = "#4B5563"))
popViewport()
print(p8a, vp = viewport(layout.pos.row = 2, layout.pos.col = 1))
print(p8b, vp = viewport(layout.pos.row = 2, layout.pos.col = 2))
pushViewport(viewport(layout.pos.row = 3, layout.pos.col = 1:2))
grid.text("Source: INEC REEM 2006-2025 administrative longitudinal panel. All specifications include cubic size controls, Year FE, and 1-digit CIIU Industry FE.",
          x = 0.02, y = 0.55, just = c("left", "center"), gp = gpar(fontsize = 8.1, col = "#6B7280"))
popViewport()
dev.off()
cat("Saved Figure 8 successfully!\n")
