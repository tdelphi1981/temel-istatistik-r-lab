# =====================================================================
# Lab 9 — Korelasyon
# =====================================================================

# ---- veri ----
genler <- read.csv("veri/lab09_genler.csv")
head(genler)
# TF: bir transkripsiyon faktörü; HEDEF: TF'nin açtığı gen;
# BASKI: TF'nin kıstığı gen; ILGISIZ: TF ile işi olmayan bir gen

# ---- serpme, grafik ----
par(mfrow = c(1, 3), mar = c(4, 4, 3, 1), cex = 0.9)
plot(genler$TF, genler$HEDEF, pch = 19, col = "#257de0",
     xlab = "TF ifadesi", ylab = "HEDEF ifadesi", main = "Pozitif ilişki")
plot(genler$TF, genler$BASKI, pch = 19, col = "#257de0",
     xlab = "TF ifadesi", ylab = "BASKI ifadesi", main = "Negatif ilişki")
plot(genler$TF, genler$ILGISIZ, pch = 19, col = "#257de0",
     xlab = "TF ifadesi", ylab = "ILGISIZ ifadesi", main = "İlişki yok")

# ---- r ----
cor(genler$TF, genler$HEDEF)
cor(genler$TF, genler$BASKI)
cor(genler$TF, genler$ILGISIZ)
# Bütün sayısal sütunlar arasında tek seferde (korelasyon matrisi):
round(cor(genler[, c("TF", "HEDEF", "BASKI", "ILGISIZ")]), 2)

# ---- elle ----
x <- genler$TF; y <- genler$HEDEF
kov <- sum((x - mean(x)) * (y - mean(y))) / (length(x) - 1)   # kovaryans
r   <- kov / (sd(x) * sd(y))                                  # korelasyon
c(kovaryans = kov, r = r)

# ---- test ----
# H0: rho = 0 (ilişki yok).  cor.test hem t testini hem güven aralığını verir
cor.test(genler$TF, genler$HEDEF)

# ---- test-elle ----
n <- length(x)
t_h <- r * sqrt(n - 2) / sqrt(1 - r^2)
c(t = t_h, kritik = qt(0.975, df = n - 2))

# ---- tek-yanli ----
# İddia yön içeriyorsa (ör. "TF arttıkça BASKI azalır"): tek yanlı test
cor.test(genler$TF, genler$BASKI, alternative = "less")$p.value

# ---- fisher ----
# Fisher dönüşümü: Z_r = 0,5 * ln((1 + r)/(1 - r))  —  R'da atanh(r)
z_r <- atanh(r)
se  <- 1 / sqrt(n - 3)
ga_z <- z_r + c(-1, 1) * qnorm(0.975) * se    # Z ölçeğinde aralık
tanh(ga_z)                                    # geri dönüştür: rho için %95 GA

# ---- rho0 ----
# H0: rho = 0,80  ;  H1: rho > 0,80
rho0 <- 0.80
z_h <- (atanh(r) - atanh(rho0)) / se
c(z = z_h, p = pnorm(z_h, lower.tail = FALSE))

# ---- iki-r ----
# Karaciğer ve böbrekte TF–HEDEF korelasyonu aynı mı?
kc <- genler[genler$doku == "karaciger", ]
bb <- genler[genler$doku == "bobrek", ]
r1 <- cor(kc$TF, kc$HEDEF); n1 <- nrow(kc)
r2 <- cor(bb$TF, bb$HEDEF); n2 <- nrow(bb)
z_h <- (atanh(r1) - atanh(r2)) / sqrt(1 / (n1 - 3) + 1 / (n2 - 3))
c(r_karaciger = r1, r_bobrek = r2, z = z_h, p = 2 * pnorm(-abs(z_h)))

# ---- cok-r ----
hatlar <- read.csv("veri/lab09_hucre_hatlari.csv")
ozet <- do.call(rbind, lapply(split(hatlar, hatlar$hat), function(d)
  data.frame(n = nrow(d), r = cor(d$GEN1, d$GEN2))))
ozet$Zr <- atanh(ozet$r)
round(ozet, 3)
w  <- ozet$n - 3
ki <- sum(w * ozet$Zr^2) - sum(w * ozet$Zr)^2 / sum(w)
c(ki_kare = ki, sd = nrow(ozet) - 1,
  p = pchisq(ki, df = nrow(ozet) - 1, lower.tail = FALSE))

# ---- tuzak, grafik ----
# Uyarı: r yalnızca DOĞRUSAL ilişkiyi ölçer, aykırı değere duyarlıdır.
set.seed(3)
a <- rnorm(15); b <- rnorm(15)
a2 <- c(a, 6); b2 <- c(b, 6)                 # tek bir aykırı örnek ekledik
d  <- seq(-3, 3, length = 25); e <- d^2      # kusursuz ama EĞRİ ilişki
par(mfrow = c(1, 2), mar = c(4, 4, 4, 1), cex = 0.9)
plot(a2, b2, pch = 19, col = c(rep("#257de0", 15), "#ec4647"), xlab = "gen A", ylab = "gen B",
     main = paste0("Tek aykırı nokta ile r = ", round(cor(a2, b2), 2),
                   "\naykırı nokta olmadan r = ", round(cor(a, b), 2)))
plot(d, e, pch = 19, col = "#257de0", xlab = "sıcaklık sapması", ylab = "stres yanıtı",
     main = paste0("Eğri ilişki: r = ", round(cor(d, e), 2)))
