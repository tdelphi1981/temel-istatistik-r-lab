# =====================================================================
# Lab 13 — Çoklu regresyon
# =====================================================================

# ---- veri ----
gen <- read.csv("veri/lab13_hedef_gen.csv")
head(gen)
# HEDEF: hedef genin ifadesi (log2)      TF: transkripsiyon faktörünün ifadesi
# metilasyon: promotör metilasyonu (%)   yas: hastanın yaşı

# ---- matris-grafik, grafik ----
pairs(gen[, c("HEDEF", "TF", "metilasyon", "yas")], pch = 19, col = "#257de0",
      main = "Değişkenler ikişer ikişer")

# ---- kor ----
round(cor(gen[, c("HEDEF", "TF", "metilasyon", "yas")]), 2)

# ---- model ----
model <- lm(HEDEF ~ TF + metilasyon + yas, data = gen)
summary(model)

# ---- confint ----
confint(model)

# ---- matris ----
X <- cbind(1, gen$TF, gen$metilasyon, gen$yas)
y <- gen$HEDEF
b <- solve(t(X) %*% X) %*% t(X) %*% y
round(b, 4)

# ---- R ----
R2 <- summary(model)$r.squared
c(R2 = R2, R_coklu = sqrt(R2), kontrol = cor(y, fitted(model)))

# ---- beta ----
# Standartlaştırılmış katsayılar (Beta): hangi değişken daha "güçlü"?
gen_z <- as.data.frame(scale(gen[, c("HEDEF", "TF", "metilasyon", "yas")]))
round(coef(lm(HEDEF ~ TF + metilasyon + yas, data = gen_z)), 3)

# ---- kisim-kismi ----
# metilasyon'un NET katkısı. Önce metilasyon'u diğer X'lerden (TF, yas) arındır:
e_met <- residuals(lm(metilasyon ~ TF + yas, data = gen))
# Kısım (part) korelasyon: Y'nin kendisi ile arındırılmış metilasyon
kisim <- cor(gen$HEDEF, e_met)
# Kısmi (partial) korelasyon: Y de TF ve yaştan arındırılır
e_y <- residuals(lm(HEDEF ~ TF + yas, data = gen))
kismi <- cor(e_y, e_met)
round(c(basit = cor(gen$HEDEF, gen$metilasyon), kisim = kisim, kismi = kismi), 3)

# ---- karsilastir ----
# Yaş modele bir şey katıyor mu? Küçük ve büyük modeli karşılaştır:
model_kucuk <- lm(HEDEF ~ TF + metilasyon, data = gen)
anova(model_kucuk, model)

# ---- kestir ----
predict(model_kucuk, data.frame(TF = 8, metilasyon = 20), interval = "prediction")

# ---- dw-veri ----
reaktor <- read.csv("veri/lab13_biyoreaktor.csv")
head(reaktor)
model_r <- lm(biyokutle ~ sicaklik + glukoz, data = reaktor)
round(coef(model_r), 3)

# ---- dw-grafik, grafik ----
e <- residuals(model_r)
plot(reaktor$saat, e, type = "b", pch = 19, col = "#257de0",
     xlab = "Saat", ylab = "Artık",
     main = "Artıklar zamana göre: art arda gelenler birbirine benziyor")
abline(h = 0, lty = 2)

# ---- dw ----
DW <- sum(diff(e)^2) / sum(e^2)
c(DW = DW, birinci_gecikme_r = cor(e[-1], e[-length(e)]))

# ---- dw-paket ----
# Hazır test (lmtest paketi; kurulu değilse önce: install.packages("lmtest"))
library(lmtest)
dwtest(model_r)
