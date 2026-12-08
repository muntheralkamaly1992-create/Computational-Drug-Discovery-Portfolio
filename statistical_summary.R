library(ggplot2)

data <- read.csv("docking_results.csv")

ggplot(data, aes(x = Glide_GScore, y = MMGBSA_dG_Bind)) +
  geom_point(color = "#1f78b4", size = 3, alpha = 0.8) +
  geom_smooth(method = "lm", se = FALSE, color = "#e31a1c", linetype = "dashed") +
  theme_minimal() +
  labs(
    title = "Correlation: Glide GScore vs. Prime MM-GBSA",
    x = "Glide Docking Score (kcal/mol)",
    y = "MM-GBSA ΔG Bind (kcal/mol)"
  )
ggsave("glide_vs_mmgbsa_correlation.png", width = 7, height = 5, dpi = 300)
