# =====================================================================
# Lab 14 — Parametrik olmayan testler
# =====================================================================

# ---- veri ----
il6 <- read.csv("veri/lab14_il6.csv")
il6$il6
summary(il6$il6)          # ortalama, ortancadan belirgin büyük: sağa çarpık

# ---- dagilim, grafik ----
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

# ---- normallik ----
shapiro.test(il6$il6)

# ---- isaret ----
# İşaret testi. H0: ortanca IL-6 = 4 pg/mL (sağlıklı kişilerin ortancası)
M0 <- 4
fark <- il6$il6 - M0
fark <- fark[fark != 0]                 # sıfır farklar atılır
arti <- sum(fark > 0)
c(arti = arti, eksi = sum(fark < 0), n = length(fark))
binom.test(arti, length(fark), p = 0.5)  # "artı" olma olasılığı 1/2 mi?

# ---- wilcoxon-tek ----
wilcox.test(il6$il6, mu = M0)

# ---- wilcoxon-elle ----
siralar <- rank(abs(fark))              # mutlak farkların sıra sayıları
T_arti  <- sum(siralar[fark > 0])
T_eksi  <- sum(siralar[fark < 0])
c(T_arti = T_arti, T_eksi = T_eksi)

# ---- t-karsilastir ----
t.test(il6$il6, mu = M0)$p.value        # t testi aykırı değerden etkilenir

# ---- mw-veri, grafik ----
mir <- read.csv("veri/lab14_mirna.csv")
tapply(mir$mirna, mir$grup, median)
stripchart(mirna ~ grup, data = mir, vertical = TRUE, method = "jitter", pch = 19,
           col = "#257de0", xlab = "Grup", ylab = "miR-21 okuma sayısı",
           main = "Hasta ve kontrolde mikroRNA okuma sayıları")

# ---- mw ----
wilcox.test(mirna ~ grup, data = mir)   # Mann–Whitney U (R'da "W" diye yazar)

# ---- mw-elle ----
sira <- rank(mir$mirna)                 # iki grup BİRLİKTE sıralanır
R1 <- sum(sira[mir$grup == "hasta"]);   n1 <- sum(mir$grup == "hasta")
R2 <- sum(sira[mir$grup == "kontrol"]); n2 <- sum(mir$grup == "kontrol")
U1 <- R1 - n1 * (n1 + 1) / 2
c(R_hasta = R1, R_kontrol = R2, toplam = R1 + R2,
  kontrol = (n1 + n2) * (n1 + n2 + 1) / 2, U = U1)

# ---- kw-veri, grafik ----
mik <- read.csv("veri/lab14_mikrobiyota.csv")
mik$diyet <- factor(mik$diyet, levels = c("standart", "lifli", "probiyotik"))
tapply(mik$bolluk, mik$diyet, median)
boxplot(bolluk ~ diyet, data = mik, col = "#cfe2f8", border = "#257de0", outline = FALSE,
        xlab = "Diyet", ylab = "Bifidobacterium göreli bolluğu (%)",
        main = "Üç diyet grubunda Bifidobacterium")
stripchart(bolluk ~ diyet, data = mik, vertical = TRUE, method = "jitter",
           pch = 19, col = "#191919", add = TRUE)

# ---- kw ----
kruskal.test(bolluk ~ diyet, data = mik)

# ---- kw-ikili ----
# Hangi gruplar farklı? İkili Wilcoxon testleri, Holm düzeltmesiyle
pairwise.wilcox.test(mik$bolluk, mik$diyet, p.adjust.method = "holm")

# ---- spearman-veri, grafik ----
evre <- read.csv("veri/lab14_evre.csv")
plot(evre$evre, evre$ifade, pch = 19, col = "#257de0", xaxt = "n",
     xlab = "Tümör evresi", ylab = "Gen ifadesi", main = "Evre ilerledikçe ifade artıyor mu?")
axis(1, at = 1:4)

# ---- spearman ----
cor(evre$evre, evre$ifade, method = "spearman")
cor.test(evre$evre, evre$ifade, method = "spearman", exact = FALSE)

# ---- spearman-elle ----
# Spearman = sıra sayılarının Pearson korelasyonu
cor(rank(evre$evre), rank(evre$ifade))
