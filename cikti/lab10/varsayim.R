# Varsayımlar: (1) artıklar normal, (2) grup varyansları eşit
par(mfrow = c(1, 2), mar = c(4, 4, 3, 1), cex = 0.9)
qqnorm(residuals(model), pch = 19, col = "#257de0", main = "Artıkların Q-Q grafiği",
       xlab = "Kuramsal nicelikler", ylab = "Artıklar")
qqline(residuals(model), col = "#191919")
plot(fitted(model), residuals(model), pch = 19, col = "#257de0",
     xlab = "Grup ortalaması (kestirim)", ylab = "Artık", main = "Artıklar ve gruplar")
abline(h = 0, lty = 2)
