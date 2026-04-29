# Set layout (2x2, last panel empty)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))

# -------- Data --------
products <- c("Product A", "Product B", "Product C", "Product D", "Product E")
inventory <- c(200, 150, 250, 180, 210)

categories_count <- c(1, 1, 1, 1, 1)  # equal count for demo

price <- c(300, 400, 450, 500, 700)
quantity <- c(100, 150, 170, 200, 250)

# -------- Plot 1: Product Inventory Levels --------
barplot(inventory,
        names.arg = products,
        col = "lightblue",
        main = "Product Inventory Levels",
        xlab = "Products",
        ylab = "Quantity Available")

# -------- Plot 2: Product Categories Distribution --------
barplot(categories_count,
        names.arg = products,
        col = c("green", "purple", "green", "purple", "green"),
        main = "Product Categories Distribution",
        xlab = "Products",
        ylab = "Count")

legend("topright",
       legend = c("Electronics", "Clothing", "Accessories"),
       fill = c("green", "purple", "orange"))

# -------- Plot 3: Price vs Quantity --------
plot(price, quantity,
     col = "red",
     pch = 16,
     main = "Price vs Quantity",
     xlab = "Product Price",
     ylab = "Quantity Available")

# Add trend line
abline(lm(quantity ~ price), col = "blue")

# -------- Plot 4: Empty --------
plot.new()