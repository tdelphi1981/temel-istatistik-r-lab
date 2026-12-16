# =====================================================================
# Lab 11 — İki faktörlü varyans çözümlemesi
# =====================================================================

# ---- veri ----
kok <- read.csv("veri/lab11_kok.csv")
kok$genotip <- factor(kok$genotip, levels = c("WT", "mutA", "mutB"))
kok$tuz     <- factor(kok$tuz,     levels = c("0mM", "50mM", "100mM"))
head(kok)
table(kok$genotip, kok$tuz)        # her gözede 4 bitki: dengeli tasarım

# ---- goze ----
# Göze (hücre) ortalamaları: satır = genotip, sütun = tuz
round(tapply(kok$kok_uzunlugu, list(kok$genotip, kok$tuz), mean), 2)
round(tapply(kok$kok_uzunlugu, kok$genotip, mean), 2)   # satır ortalamaları
round(tapply(kok$kok_uzunlugu, kok$tuz, mean), 2)       # sütun ortalamaları

# ---- etkilesim-grafik, grafik ----
interaction.plot(x.factor = kok$tuz, trace.factor = kok$genotip,
                 response = kok$kok_uzunlugu, type = "b", pch = 19, lwd = 2,
                 col = c("#257de0", "#f47230", "#00b894"), lty = 1,
                 xlab = "Tuz derişimi", ylab = "Ortalama kök uzunluğu (mm)",
                 trace.label = "Genotip", main = "Çizgiler paralel değilse: etkileşim var")

# ---- model ----
# genotip * tuz  =  genotip + tuz + genotip:tuz  (iki ana etki + etkileşim)
model <- aov(kok_uzunlugu ~ genotip * tuz, data = kok)
summary(model)

# ---- kt-kontrol ----
tablo <- summary(model)[[1]]
round(tablo[, "Sum Sq"], 2)
sum(tablo[, "Sum Sq"])                                        # parçaların toplamı
sum((kok$kok_uzunlugu - mean(kok$kok_uzunlugu))^2)            # = toplam kareler toplamı

# ---- tukey ----
TukeyHSD(model, which = "genotip")

# ---- basit-etki ----
# Etkileşim anlamlı olduğunda: genotipleri HER tuz düzeyinde ayrı ayrı karşılaştır
for (t in levels(kok$tuz)) {
  alt <- kok[kok$tuz == t, ]
  p <- summary(aov(kok_uzunlugu ~ genotip, data = alt))[[1]][1, "Pr(>F)"]
  cat(t, ": genotipler arası fark için p =", signif(p, 3), "\n")
}

# ---- varsayim ----
shapiro.test(residuals(model))
bartlett.test(kok_uzunlugu ~ interaction(genotip, tuz), data = kok)

# ---- etkilesimsiz ----
# Karşılaştırma: etkileşim terimi OLMAYAN model (genotip + tuz)
summary(aov(kok_uzunlugu ~ genotip + tuz, data = kok))
