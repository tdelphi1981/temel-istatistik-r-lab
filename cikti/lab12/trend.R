trend <- read.csv("veri/lab12_trend.csv")
trend$t <- trend$yil - 2012              # zamanı 0, 1, 2, ... diye kodla
model_t <- lm(direncli ~ t, data = trend)
coef(model_t)
predict(model_t, data.frame(t = 2026 - 2012), interval = "prediction")
plot(trend$yil, trend$direncli, pch = 19, col = "#257de0", type = "b",
     xlab = "Yıl", ylab = "Dirençli izolat sayısı",
     main = "Karbapenem dirençli izolatlarda doğrusal trend")
lines(trend$yil, fitted(model_t), lwd = 2, col = "#f47230")
