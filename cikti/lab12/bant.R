izgara <- data.frame(konsantrasyon = seq(0, 700, length = 100))
g <- predict(model, izgara, interval = "confidence")
k <- predict(model, izgara, interval = "prediction")
plot(x, y, pch = 19, col = "#257de0", xlab = "Protein derişimi (µg/mL)",
     ylab = "Absorbans (595 nm)", main = "Regresyon doğrusu, güven ve kestirim bantları")
polygon(c(izgara$konsantrasyon, rev(izgara$konsantrasyon)), c(k[, 2], rev(k[, 3])),
        col = "#257de020", border = NA)
polygon(c(izgara$konsantrasyon, rev(izgara$konsantrasyon)), c(g[, 2], rev(g[, 3])),
        col = "#257de055", border = NA)
abline(model, lwd = 2, col = "#191919")
legend("topleft", c("regresyon doğrusu", "%95 güven bandı (ortalama)",
                   "%95 kestirim bandı (tek ölçüm)"),
       lwd = c(2, 10, 10), col = c("#191919", "#257de055", "#257de020"), bty = "n")
