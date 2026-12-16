# =====================================================================
# Lab 12 — Basit doğrusal regresyon
# =====================================================================

# ---- veri ----
bradford <- read.csv("veri/lab12_bradford.csv")
bradford          # 8 derişim, her biri 2 tekrar (toplam 16 ölçüm)

# ---- serpme, grafik ----
plot(bradford$konsantrasyon, bradford$absorbans, pch = 19, col = "#257de0",
     xlab = "Protein derişimi (µg/mL)", ylab = "Absorbans (595 nm)",
     main = "Bradford standart eğrisi: önce serpme diyagramı")

# ---- elle ----
x <- bradford$konsantrasyon; y <- bradford$absorbans
b1 <- sum((x - mean(x)) * (y - mean(y))) / sum((x - mean(x))^2)   # eğim
b0 <- mean(y) - b1 * mean(x)                                      # kesişim
c(b0 = b0, b1 = b1)

# ---- lm ----
model <- lm(absorbans ~ konsantrasyon, data = bradford)
coef(model)

# ---- ozet ----
summary(model)

# ---- r2 ----
TKT  <- sum((y - mean(y))^2)
AKT  <- sum(residuals(model)^2)          # artık (hata) kareler toplamı
c(R2 = 1 - AKT / TKT, r_kare = cor(x, y)^2)

# ---- confint ----
confint(model, level = 0.95)

# ---- anova ----
anova(model)

# ---- tahmin ----
# Bilinmeyen bir örnek için: derişimi 350 µg/mL olan örneğin absorbansı ne olur?
yeni <- data.frame(konsantrasyon = 350)
predict(model, yeni, interval = "confidence")   # ORTALAMA absorbans için aralık
predict(model, yeni, interval = "prediction")   # TEK bir ölçüm için aralık

# ---- ters ----
# Laboratuvarda asıl soru tersidir: absorbansı 0,52 çıkan örneğin derişimi kaç?
unname((0.52 - coef(model)[1]) / coef(model)[2])

# ---- bant, grafik ----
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

# ---- artik, grafik ----
par(mfrow = c(1, 2), mar = c(4, 4, 3, 1), cex = 0.9)
plot(fitted(model), residuals(model), pch = 19, col = "#257de0",
     xlab = "Kestirilen absorbans", ylab = "Artık", main = "Artıklar: rastgele dağılmalı")
abline(h = 0, lty = 2)
qqnorm(residuals(model), pch = 19, col = "#257de0", main = "Artıkların Q-Q grafiği",
       xlab = "Kuramsal nicelikler", ylab = "Artıklar")
qqline(residuals(model))

# ---- matris ----
X <- cbind(1, x)                         # ilk sütun 1'ler: kesişim (b0) için
b <- solve(t(X) %*% X) %*% t(X) %*% y    # b = (X'X)^-1 X'y
b

# ---- trend, grafik ----
trend <- read.csv("veri/lab12_trend.csv")
trend$t <- trend$yil - 2012              # zamanı 0, 1, 2, ... diye kodla
model_t <- lm(direncli ~ t, data = trend)
coef(model_t)
predict(model_t, data.frame(t = 2026 - 2012), interval = "prediction")
plot(trend$yil, trend$direncli, pch = 19, col = "#257de0", type = "b",
     xlab = "Yıl", ylab = "Dirençli izolat sayısı",
     main = "Karbapenem dirençli izolatlarda doğrusal trend")
lines(trend$yil, fitted(model_t), lwd = 2, col = "#f47230")
