par(mfrow = c(1, 2), mar = c(4, 4, 3, 1), cex = 0.9)
hist(il6$il6, breaks = 10, col = "#257de0", border = "white",
     main = "IL-6 düzeyleri (12 hasta)", xlab = "IL-6 (pg/mL)", ylab = "Hasta sayısı")
abline(v = c(mean(il6$il6), median(il6$il6)), lwd = 2, lty = c(2, 1),
       col = c("#ec4647", "#191919"))
legend("topright", c("ortalama", "ortanca"), lty = c(2, 1), lwd = 2,
       col = c("#ec4647", "#191919"), bty = "n")
qqnorm(il6$il6, pch = 19, col = "#257de0", main = "Q-Q: normal değil",
       xlab = "Kuramsal nicelikler", ylab = "IL-6")
qqline(il6$il6)
