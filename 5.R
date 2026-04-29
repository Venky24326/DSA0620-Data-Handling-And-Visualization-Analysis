# Set layout (2x2, last panel empty)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))

# -------- Data --------
days <- paste("Day", 1:7)
x <- 1:7

page_views <- c(120, 150, 170, 140, 180, 200, 220)

ctr_days <- c("Day 7", "Day 5", "Day 6")
ctr_values <- c(5, 4.5, 4.2)

organic <- c(50, 60, 55, 65, 70, 80, 90)
paid <- c(30, 35, 40, 45, 50, 55, 60)
referral <- c(20, 25, 20, 30, 35, 40, 45)

# -------- Plot 1: Daily Page Views Trend --------
plot(x, page_views,
     type = "b",
     col = "blue",
     pch = 16,
     xaxt = "n",
     main = "Daily Page Views Trend",
     xlab = "Days",
     ylab = "Page Views")

axis(1, at = x, labels = days)

# -------- Plot 2: Top 3 Days by CTR --------
barplot(ctr_values,
        names.arg = ctr_days,
        col = "green",
        main = "Top 3 Days by CTR",
        xlab = "Days",
        ylab = "Click Through Rate (%)")

# -------- Plot 3: Traffic Source Distribution --------
traffic_matrix <- rbind(organic, paid, referral)

matplot(x, t(traffic_matrix),
        type = "l",
        lty = 1,
        col = c("black", "green", "pink"),
        xaxt = "n",
        main = "Traffic Source Distribution",
        xlab = "Days",
        ylab = "Traffic")

axis(1, at = x, labels = days)

# Fill area (stacked look)
polygon(c(x, rev(x)),
        c(organic, rep(0, length(x))),
        col = rgb(0,0,0,0.2), border = NA)

polygon(c(x, rev(x)),
        c(organic + paid, rev(organic)),
        col = rgb(0,1,0,0.2), border = NA)

polygon(c(x, rev(x)),
        c(organic + paid + referral, rev(organic + paid)),
        col = rgb(1,0,0,0.2), border = NA)

legend("topleft",
       legend = c("Organic", "Paid", "Referral"),
       fill = c(rgb(0,0,0,0.2), rgb(0,1,0,0.2), rgb(1,0,0,0.2)))

# -------- Plot 4: Empty --------
plot.new()