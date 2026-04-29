# Set layout (2 rows, 2 columns)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))

# Data
months <- c("January", "February", "March", "April", "May")
sales <- c(15000, 16500, 18000, 17000, 18500)

products <- c("Product A", "Product B", "Product C", "Product D")
product_sales <- c(5000, 7000, 6000, 8000)

ad_budget <- c(2000, 3000, 3500, 4000, 5000)
sales_adv <- c(15000, 16500, 17500, 18500, 19000)

# ---- Plot 1: Monthly Sales Trend ----
plot(1:5, sales, type = "b", col = "blue", pch = 16,
     xaxt = "n",
     main = "Monthly Sales Trend",
     xlab = "Month", ylab = "Sales (in $)")
axis(1, at = 1:5, labels = months)

# ---- Plot 2: Top-Selling Products ----
barplot(product_sales,
        names.arg = products,
        col = "green",
        main = "Top-Selling Products",
        xlab = "Products", ylab = "Sales (in $)")

# ---- Plot 3: Advertising vs Sales ----
plot(ad_budget, sales_adv,
     col = "red", pch = 16,
     main = "Advertising vs Sales",
     xlab = "Advertising Budget ($)", ylab = "Sales ($)")

# ---- Plot 4: Sales Overview ----
plot(1:5, sales, type = "b", col = "purple", pch = 1,
     xaxt = "n",
     main = "Sales Overview",
     xlab = "Month", ylab = "Sales")
axis(1, at = 1:5, labels = months)