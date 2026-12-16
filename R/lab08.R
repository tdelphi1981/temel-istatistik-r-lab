# =====================================================================
# Lab 8 — Ki-kare testleri: bağımsızlık ve homojenlik
# =====================================================================

# ---- veri ----
izolat <- read.csv("veri/lab08_izolatlar.csv")
head(izolat)
nrow(izolat)         # her satır bir bakteri izolatı

# ---- capraz ----
tablo <- table(izolat$tur, izolat$direnc)    # çapraz tablo (gözlenen frekanslar)
tablo <- tablo[, c("duyarli", "orta", "direncli")]   # sütunları mantıklı sıraya koy
tablo
addmargins(tablo)                            # satır ve sütun toplamlarını ekle

# ---- yuzde, grafik ----
yuzde <- prop.table(tablo, margin = 1) * 100   # her türün kendi içinde yüzdesi
round(yuzde, 1)
par(mar = c(7, 8, 3, 1))                     # sol kenarı genişlet: tür adları sığsın
barplot(t(yuzde), horiz = TRUE, las = 1,
        col = c("#257de0", "#f2a600", "#ec4647"), border = "white",
        xlab = "Yüzde (%)", main = "Türlere göre direnç durumu")
legend("bottom", c("duyarlı", "orta", "dirençli"), fill = c("#257de0", "#f2a600", "#ec4647"),
       horiz = TRUE, bty = "n", xpd = TRUE, inset = c(0, -0.5))

# ---- test ----
sonuc <- chisq.test(tablo)
sonuc

# ---- beklenen ----
round(sonuc$expected, 1)          # H0 doğru olsaydı beklenen frekanslar
all(sonuc$expected >= 5)          # altın kural: hepsi en az 5 mi?

# ---- elle ----
# Beklenen frekans = (satır toplamı × sütun toplamı) / genel toplam
beklenen <- outer(rowSums(tablo), colSums(tablo)) / sum(tablo)
ki_kare  <- sum((tablo - beklenen)^2 / beklenen)
sd       <- (nrow(tablo) - 1) * (ncol(tablo) - 1)
kritik   <- qchisq(0.95, df = sd)
round(c(ki_kare = ki_kare, sd = sd, kritik = kritik), 3)
pchisq(ki_kare, df = sd, lower.tail = FALSE)   # p-değeri

# ---- artik ----
# Farkın kaynağı: standartlaştırılmış artıklar (|değer| > 2 dikkat çeker)
round(sonuc$stdres, 2)

# ---- cramer ----
# Etki büyüklüğü: Cramér v (0 = ilişki yok, 1 = tam ilişki)
n <- sum(tablo)
k <- min(nrow(tablo), ncol(tablo))
cramer_v <- sqrt(ki_kare / (n * (k - 1)))
cramer_v

# ---- homojenlik ----
snp <- read.csv("veri/lab08_snp.csv")
tablo2 <- table(snp$durum, snp$genotip)
addmargins(tablo2)                     # 200 hasta ve 200 kontrol: önceden sabit
round(prop.table(tablo2, 1) * 100, 1)

# ---- homojenlik-test ----
sonuc2 <- chisq.test(tablo2)
sonuc2
round(sonuc2$stdres, 2)

# ---- homojenlik-grafik, grafik ----
barplot(prop.table(tablo2, 1) * 100, beside = TRUE,
        col = c("#ec4647", "#257de0"), border = "white",
        ylab = "Grup içindeki yüzde (%)", xlab = "Genotip",
        main = "Hasta ve kontrol gruplarında genotip dağılımı",
        legend.text = c("hasta", "kontrol"), args.legend = list(bty = "n"))

# ---- ikiye-iki ----
# 2×2 tabloda R, Yates süreklilik düzeltmesini kendiliğinden uygular.
yanit <- matrix(c(18, 7, 12, 23), nrow = 2,
                dimnames = list(mutasyon = c("var", "yok"),
                                ilaca_yanit = c("evet", "hayir")))
yanit
chisq.test(yanit)                  # Yates düzeltmeli (varsayılan)
chisq.test(yanit, correct = FALSE) # düzeltmesiz
