# Set layout (2x2 but only 3 plots used)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))

# -------- Data --------
ages <- c(25, 28, 30, 35, 40)
satisfaction <- c(3, 4, 5, 4, 5)

# -------- Plot 1: Histogram --------
hist(ages,
     col = "lightblue",
     main = "Distribution of Customer Ages",
     xlab = "Age",
     ylab = "Frequency",
     breaks = 3)

# -------- Plot 2: Pie Chart --------
sat_counts <- table(satisfaction)

pie(sat_counts,
    col = c("red", "blue", "green"),
    main = "Customer Satisfaction Distribution")

# -------- Plot 3: Bar Chart --------
bar_data <- table(satisfaction)

barplot(bar_data,
        col = c("purple", "orange", "violet"),
        main = "Satisfaction by Age Group",
        xlab = "Satisfaction Score",
        ylab = "Count")

legend("topright",
       legend = c("40-50", "30-40", "20-30"),
       fill = c("purple", "orange", "violet"))