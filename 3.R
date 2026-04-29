# Set layout (2x2, last panel empty)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))

# -------- Data --------
emp_id <- 1:5
performance <- c(75, 85, 70, 80, 65)

departments <- c("HR", "Marketing", "Sales")
emp_count <- c(20, 10, 25)

years_service <- c(2, 3, 4, 5, 7)

# -------- Plot 1: Employee Performance Trend --------
plot(emp_id, performance,
     type = "b",
     col = "blue",
     pch = 16,
     main = "Employee Performance Trend",
     xlab = "Employee ID",
     ylab = "Performance Score")

legend("center",
       legend = "Performance Score",
       col = "blue",
       lty = 1,
       pch = 16,
       bty = "n")

# -------- Plot 2: Employees by Department --------
barplot(emp_count,
        names.arg = departments,
        col = "green",
        main = "Employees by Department",
        xlab = "Department",
        ylab = "Number of Employees")

# -------- Plot 3: Years of Service vs Performance --------
plot(years_service, performance,
     col = "red",
     pch = 16,
     main = "Years of Service vs Performance",
     xlab = "Years of Service",
     ylab = "Performance Score")

# Add trend line
abline(lm(performance ~ years_service), col = "blue")

# -------- Plot 4: Empty (to match layout) --------
plot.new()