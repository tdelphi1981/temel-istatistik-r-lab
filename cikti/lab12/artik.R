par(mfrow = c(1, 2), mar = c(4, 4, 3, 1), cex = 0.9)
plot(fitted(model), residuals(model), pch = 19, col = "#257de0",
     xlab = "Kestirilen absorbans", ylab = "Artık", main = "Artıklar: rastgele dağılmalı")
abline(h = 0, lty = 2)
qqnorm(residuals(model), pch = 19, col = "#257de0", main = "Artıkların Q-Q grafiği",
       xlab = "Kuramsal nicelikler", ylab = "Artıklar")
qqline(residuals(model))
