library(ggplot2)

# Parameters
dose <- 50            # mg
Vd <- 25              # L
k <- 0.15             # 1/h

# Initial concentration
C0 <- dose / Vd

# Time vector
time <- seq(0, 24, by = 0.1)

# Concentration-time profile
concentration <- C0 * exp(-k * time)

# Data frame
pk_data <- data.frame(time = time, concentration = concentration)

# Plot
p <- ggplot(pk_data, aes(x = time, y = concentration)) +
  geom_line(size = 1) +
  labs(
    title = "One-Compartment PK Model of Doxorubicin",
    x = "Time (hours)",
    y = "Plasma Concentration (mg/L)"
  ) +
  theme_minimal()

# Save plot
ggsave("results/concentration_plot.png", plot = p, width = 7, height = 5)

# PK parameters
AUC <- trapz <- sum(diff(time) * (head(concentration, -1) + tail(concentration, -1)) / 2)
Cmax <- max(concentration)

cat("Cmax:", Cmax, "mg/L\n")
cat("AUC:", AUC, "mg*h/L\n")
