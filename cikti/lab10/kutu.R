boxplot(canlilik ~ doz, data = hucre, col = "#cfe2f8", border = "#257de0", outline = FALSE,
        xlab = "İlaç dozu", ylab = "Hücre canlılığı (%)",
        main = "Dört doz grubunda hücre canlılığı (her grupta 6 kuyu)")
stripchart(canlilik ~ doz, data = hucre, vertical = TRUE, method = "jitter",
           pch = 19, col = "#191919", add = TRUE)
abline(h = mean(hucre$canlilik), lty = 2, col = "#666666")
