# =====================================================================
# Lab 7 — Tahmin ve Güven Aralıkları  (oranlar bu föyde yoktur)
# =====================================================================

# ---- z-veri ----
qpcr <- read.csv("veri/lab07_qpcr_ct.csv")
qpcr$ct
n     <- length(qpcr$ct)    # örnek çapı
xbar  <- mean(qpcr$ct)      # örnek ortalaması
sigma <- 0.5                # cihazın bilinen standart sapması (üreticiden)
c(n = n, ortalama = xbar)

# ---- z-ga ----
alfa <- 0.05                          # %95 güven  ->  alfa = 0,05
z    <- qnorm(1 - alfa / 2)           # Z tablosu yerine: 1,96
se   <- sigma / sqrt(n)               # standart hata
alt  <- xbar - z * se
ust  <- xbar + z * se
c(z = z, standart_hata = se, alt = alt, ust = ust)

# ---- t-veri ----
brca <- read.csv("veri/lab07_brca1.csv")
summary(brca$brca1)
n    <- length(brca$brca1)
xbar <- mean(brca$brca1)
s    <- sd(brca$brca1)                # örnekten hesaplanan standart sapma
c(n = n, ortalama = xbar, ss = s)

# ---- t-elle ----
t_kritik <- qt(1 - 0.05 / 2, df = n - 1)   # t tablosu: sd = n - 1
se <- s / sqrt(n)
c(t = t_kritik, alt = xbar - t_kritik * se, ust = xbar + t_kritik * se)

# ---- t-hazir ----
# Aynı aralığı tek satırda verir:
t.test(brca$brca1, conf.level = 0.95)$conf.int

# ---- simulasyon, grafik ----
# "%95 güven" ne demek? Gerçek ortalaması 6,3 olan bir yığından 100 kez
# 15'lik örnek çekip her seferinde aralık kuruyoruz.
set.seed(1)
mu_gercek <- 6.3
araliklar <- t(replicate(100, t.test(rnorm(15, mu_gercek, 1.1))$conf.int))
iskalayan <- araliklar[, 1] > mu_gercek | araliklar[, 2] < mu_gercek
sum(iskalayan)                       # gerçek değeri kaçıran aralık sayısı
plot(NA, xlim = c(1, 100), ylim = range(araliklar) + c(0, 0.6),
     xlab = "Deneme no", ylab = "BRCA1 ifadesi (log2)",
     main = "100 farklı örnekten kurulan %95 güven aralıkları")
segments(1:100, araliklar[, 1], 1:100, araliklar[, 2],
         col = ifelse(iskalayan, "#ec4647", "#257de0"), lwd = 2)
abline(h = mu_gercek, lty = 2, col = "#191919")
legend("top", c("gerçek ortalamayı içeriyor", "ıskalıyor"), horiz = TRUE,
       col = c("#257de0", "#ec4647"), lwd = 2, bty = "n")

# ---- genislik, grafik ----
# Aralığın genişliği: güven düzeyi ve örnek çapı ile nasıl değişiyor?
n_degerleri <- 3:60
genislik <- function(guven) {
  2 * qt(1 - (1 - guven) / 2, n_degerleri - 1) * 1.1 / sqrt(n_degerleri)
}
plot(n_degerleri, genislik(0.99), type = "l", lwd = 2, col = "#f47230",
     xlab = "Örnek çapı (n)", ylab = "Aralığın genişliği",
     main = "Daha çok veri = daha dar aralık; daha çok güven = daha geniş aralık")
lines(n_degerleri, genislik(0.95), lwd = 2, col = "#257de0")
lines(n_degerleri, genislik(0.90), lwd = 2, col = "#00b894")
legend("topright", c("%99", "%95", "%90"), col = c("#f47230", "#257de0", "#00b894"),
       lwd = 2, bty = "n", title = "Güven düzeyi")

# ---- varyans ----
pipet <- read.csv("veri/lab07_pipet.csv")
pipet$hacim
n  <- length(pipet$hacim)
s2 <- var(pipet$hacim)                         # örnek varyansı
ki_buyuk <- qchisq(1 - 0.05 / 2, df = n - 1)   # sağ kuyruk (büyük değer)
ki_kucuk <- qchisq(0.05 / 2,     df = n - 1)   # sol kuyruk (küçük değer)
varyans_ga <- c(alt = (n - 1) * s2 / ki_buyuk, ust = (n - 1) * s2 / ki_kucuk)
c(s2 = s2, varyans_ga)
sqrt(varyans_ga)        # standart sapma için aralık: karekök al

# ---- esit-veri, grafik ----
mki <- read.csv("veri/lab07_mki67.csv")
tapply(mki$mki67, mki$doku, mean)
tapply(mki$mki67, mki$doku, sd)
boxplot(mki67 ~ doku, data = mki, col = "#cfe2f8", border = "#257de0", outline = FALSE,
        ylab = "MKI67 ifadesi (log2)", xlab = "Doku",
        main = "Normal ve tümör dokusunda MKI67")
stripchart(mki67 ~ doku, data = mki, vertical = TRUE, method = "jitter",
           pch = 19, col = "#191919", add = TRUE)

# ---- esit-ga ----
var.test(mki67 ~ doku, data = mki)$p.value      # varyanslar eşit mi? (F testi)
t.test(mki67 ~ doku, data = mki, var.equal = TRUE)$conf.int

# ---- welch, grafik ----
fare <- read.csv("veri/lab07_fare.csv")
tapply(fare$agirlik, fare$genotip, var)          # varyanslar çok farklı
var.test(agirlik ~ genotip, data = fare)$p.value
t.test(agirlik ~ genotip, data = fare)           # var.equal yazmazsak: Welch
stripchart(agirlik ~ genotip, data = fare, vertical = TRUE, method = "jitter",
           pch = 19, col = "#257de0", xlab = "Genotip", ylab = "Vücut ağırlığı (g)",
           main = "KO farelerde ağırlık çok daha dağınık")

# ---- eslesik, grafik ----
crp <- read.csv("veri/lab07_crp.csv")
crp$fark <- crp$once - crp$sonra      # her hasta için azalma
crp
t.test(crp$once, crp$sonra, paired = TRUE)$conf.int
matplot(rbind(1, 2), rbind(crp$once, crp$sonra), type = "b", pch = 19, lty = 1,
        col = "#257de0", xaxt = "n", xlim = c(0.8, 2.2),
        xlab = "", ylab = "CRP (mg/L)", main = "Her çizgi bir hasta: tedavi öncesi ve sonrası")
axis(1, at = 1:2, labels = c("Önce", "Sonra"))

# ---- yanlis ----
# Aynı veriyi YANLIŞLIKLA bağımsız gruplar gibi çözseydik:
t.test(crp$once, crp$sonra, var.equal = TRUE)$conf.int
