# =====================================================================
# Lab 10 — Tek faktörlü varyans çözümlemesi (ANOVA)
# =====================================================================

# ---- veri ----
hucre <- read.csv("veri/lab10_canlilik.csv")
# doz sütununu sıralı bir FAKTÖRE çeviriyoruz (yoksa alfabetik sıralanır)
hucre$doz <- factor(hucre$doz, levels = c("kontrol", "dusuk", "orta", "yuksek"))
head(hucre)
table(hucre$doz)

# ---- ozet ----
tapply(hucre$canlilik, hucre$doz, mean)
tapply(hucre$canlilik, hucre$doz, sd)
mean(hucre$canlilik)          # genel ortalama

# ---- kutu, grafik ----
boxplot(canlilik ~ doz, data = hucre, col = "#cfe2f8", border = "#257de0", outline = FALSE,
        xlab = "İlaç dozu", ylab = "Hücre canlılığı (%)",
        main = "Dört doz grubunda hücre canlılığı (her grupta 6 kuyu)")
stripchart(canlilik ~ doz, data = hucre, vertical = TRUE, method = "jitter",
           pch = 19, col = "#191919", add = TRUE)
abline(h = mean(hucre$canlilik), lty = 2, col = "#666666")

# ---- kt-elle ----
genel <- mean(hucre$canlilik)
grup_ort <- ave(hucre$canlilik, hucre$doz)       # her gözlemin kendi grup ortalaması
TKT  <- sum((hucre$canlilik - genel)^2)          # toplam
GAKT <- sum((grup_ort - genel)^2)                # gruplar arası
GIKT <- sum((hucre$canlilik - grup_ort)^2)       # gruplar içi
c(TKT = TKT, GAKT = GAKT, GIKT = GIKT, kontrol = GAKT + GIKT)

# ---- f-elle ----
J <- nlevels(hucre$doz); n <- nrow(hucre)
GAOK <- GAKT / (J - 1)
GIOK <- GIKT / (n - J)
F_h  <- GAOK / GIOK
round(c(GAOK = GAOK, GIOK = GIOK, F = F_h, kritik = qf(0.95, J - 1, n - J)), 3)
pf(F_h, J - 1, n - J, lower.tail = FALSE)     # p-değeri

# ---- aov ----
model <- aov(canlilik ~ doz, data = hucre)
summary(model)

# ---- varsayim, grafik ----
# Varsayımlar: (1) artıklar normal, (2) grup varyansları eşit
par(mfrow = c(1, 2), mar = c(4, 4, 3, 1), cex = 0.9)
qqnorm(residuals(model), pch = 19, col = "#257de0", main = "Artıkların Q-Q grafiği",
       xlab = "Kuramsal nicelikler", ylab = "Artıklar")
qqline(residuals(model), col = "#191919")
plot(fitted(model), residuals(model), pch = 19, col = "#257de0",
     xlab = "Grup ortalaması (kestirim)", ylab = "Artık", main = "Artıklar ve gruplar")
abline(h = 0, lty = 2)

# ---- varsayim-test ----
shapiro.test(residuals(model))                 # H0: artıklar normal dağılır
bartlett.test(canlilik ~ doz, data = hucre)    # H0: varyanslar eşit

# ---- scheffe ----
# Scheffe: iki grubun farkı için güven aralığı
scheffe <- function(g1, g2) {
  ni <- table(hucre$doz)
  ort <- tapply(hucre$canlilik, hucre$doz, mean)
  fark <- ort[g1] - ort[g2]
  se <- sqrt(GIOK * (1 / ni[g1] + 1 / ni[g2]))
  kritik <- sqrt((J - 1) * qf(0.95, J - 1, n - J))
  c(fark = unname(fark), alt = unname(fark - kritik * se),
    ust = unname(fark + kritik * se))
}
round(scheffe("kontrol", "dusuk"), 2)
round(scheffe("kontrol", "yuksek"), 2)

# ---- tukey ----
TukeyHSD(model)

# ---- tukey-grafik, grafik ----
par(mar = c(4, 9, 3, 1))
plot(TukeyHSD(model), las = 1, col = "#257de0")

# ---- rastgele ----
lab <- read.csv("veri/lab10_laboratuvar.csv")
tapply(lab$kolesterol, lab$laboratuvar, mean)
model2 <- aov(kolesterol ~ laboratuvar, data = lab)
summary(model2)

# ---- bilesen ----
tablo <- summary(model2)[[1]]
OK_arasi <- tablo[1, "Mean Sq"]; OK_ici <- tablo[2, "Mean Sq"]
n0 <- 4                                        # her laboratuvarda tekrar sayısı
var_lab  <- (OK_arasi - OK_ici) / n0           # laboratuvarlar arası varyans
var_hata <- OK_ici                             # laboratuvar içi (tekrar) varyansı
c(lab_arasi = var_lab, lab_ici = var_hata,
  lab_payi = var_lab / (var_lab + var_hata))   # toplam değişkenliğin lablardan gelen payı
