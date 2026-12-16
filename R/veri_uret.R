# =====================================================================
# veri_uret.R  —  Tüm lab föylerinin SENTETİK veri kümelerini üretir.
# Veriler gerçek değildir; derste kullanılmak üzere bilgisayarda
# rastgele sayılarla oluşturulmuştur. set.seed() sayesinde bu dosyayı
# kim çalıştırırsa çalıştırsın aynı sayılar çıkar.
# Çalıştırmak için: proje klasöründe  source("R/veri_uret.R")
# =====================================================================
dir.create("veri", showWarnings = FALSE)
yaz <- function(df, ad) write.csv(df, file.path("veri", ad), row.names = FALSE)
set.seed(2026)

# ---------------- Lab 0: R'a giriş ----------------
n <- 20
lab00 <- data.frame(
  hasta_id = sprintf("H%02d", 1:n),
  grup     = rep(c("kontrol", "hasta"), each = 10),
  yas      = pmax(round(rnorm(n, 45, 12)), 19),
  cinsiyet = sample(c("K", "E"), n, replace = TRUE),
  tp53_ifade = round(c(rnorm(10, 8.0, 0.8), rnorm(10, 9.2, 0.9)), 2)
)
yaz(lab00, "lab00_hastalar.csv")

# ---------------- Lab 7: Güven aralıkları ----------------
# (a) qPCR: GAPDH referans geninin Ct değerleri; cihazın ölçüm SS'si bilinir (0,5)
yaz(data.frame(ornek = 1:10, ct = round(rnorm(10, 18.4, 0.5), 2)), "lab07_qpcr_ct.csv")
# (b) 15 tümör örneğinde BRCA1 ifadesi (log2 TPM), SS bilinmiyor
yaz(data.frame(ornek = sprintf("T%02d", 1:15), brca1 = round(rnorm(15, 6.3, 1.1), 2)),
    "lab07_brca1.csv")
# (c) Mikropipet: 200 µL ayarında 12 tekrar ölçüm (µL) — değişkenlik (varyans)
yaz(data.frame(tekrar = 1:12, hacim = round(rnorm(12, 200, 1.8), 1)), "lab07_pipet.csv")
# (d) Tümör vs normal doku — MKI67 ifadesi, benzer varyanslar
yaz(data.frame(doku = rep(c("normal", "tumor"), c(10, 12)),
               mki67 = round(c(rnorm(10, 4.1, 0.9), rnorm(12, 5.6, 0.9)), 2)),
    "lab07_mki67.csv")
# (e) Yabanıl tip (WT) vs nakavt (KO) fare vücut ağırlığı (g) — farklı varyanslar
yaz(data.frame(genotip = rep(c("WT", "KO"), c(8, 11)),
               agirlik = round(c(rnorm(8, 25.0, 0.8), rnorm(11, 27.5, 3.2)), 1)),
    "lab07_fare.csv")
# (f) Eşleştirilmiş: aynı 10 hastada tedavi öncesi/sonrası CRP (mg/L)
once <- round(rnorm(10, 24, 6), 1)
yaz(data.frame(hasta = sprintf("P%02d", 1:10), once = once,
               sonra = round(once - rnorm(10, 6, 2.2), 1)), "lab07_crp.csv")

# ---------------- Lab 8: Ki-kare ----------------
# (a) Bağımsızlık: 300 klinik izolat (TEK örnek); tür ve direnç durumu birlikte gözlenir
tur <- sample(c("E. coli", "K. pneumoniae", "S. aureus"), 300, TRUE, prob = c(.45, .30, .25))
p_dir <- c("E. coli" = .20, "K. pneumoniae" = .45, "S. aureus" = .30)
p_ara <- c("E. coli" = .15, "K. pneumoniae" = .20, "S. aureus" = .25)
direnc <- sapply(tur, function(t) sample(c("duyarli", "orta", "direncli"), 1,
                 prob = c(1 - p_dir[t] - p_ara[t], p_ara[t], p_dir[t])))
yaz(data.frame(izolat = sprintf("I%03d", 1:300), tur = tur, direnc = unname(direnc)),
    "lab08_izolatlar.csv")
# (b) Homojenlik: 200 hasta + 200 kontrol (sayılar ÖNCEDEN sabit); bir SNP'nin genotipi
gen_h <- sample(c("AA", "AG", "GG"), 200, TRUE, prob = c(.30, .48, .22))
gen_k <- sample(c("AA", "AG", "GG"), 200, TRUE, prob = c(.45, .43, .12))
yaz(data.frame(birey = sprintf("B%03d", 1:400), durum = rep(c("hasta", "kontrol"), each = 200),
               genotip = c(gen_h, gen_k)), "lab08_snp.csv")

# ---------------- Lab 9: Korelasyon ----------------
n <- 40
tf  <- rnorm(n, 7, 1.2)                         # transkripsiyon faktörü
hedef <- 2 + 0.8 * tf + rnorm(n, 0, 0.7)        # TF'nin aktive ettiği hedef gen
baski <- 14 - 0.6 * tf + rnorm(n, 0, 0.8)       # TF'nin baskıladığı gen
ilgisiz <- rnorm(n, 5, 1)                       # ilişkisiz gen
yaz(data.frame(ornek = sprintf("S%02d", 1:n), doku = rep(c("karaciger", "bobrek"), each = 20),
               TF = round(tf, 2), HEDEF = round(hedef, 2), BASKI = round(baski, 2),
               ILGISIZ = round(ilgisiz, 2)), "lab09_genler.csv")
# Dört farklı hücre hattında aynı iki genin korelasyonu (r'lerin eşitliği için)
hat <- rep(c("HeLa", "HEK293", "MCF7", "A549"), c(12, 15, 18, 20))
rho <- c(HeLa = .55, HEK293 = .60, MCF7 = .85, A549 = .40)
x <- y <- numeric(length(hat))
for (h in unique(hat)) {
  i <- hat == h; z1 <- rnorm(sum(i)); z2 <- rnorm(sum(i))
  x[i] <- 5 + z1; y[i] <- 8 + rho[h] * z1 + sqrt(1 - rho[h]^2) * z2
}
yaz(data.frame(hat = hat, GEN1 = round(x, 2), GEN2 = round(y, 2)), "lab09_hucre_hatlari.csv")

# ---------------- Lab 10: Tek faktörlü ANOVA ----------------
doz <- factor(rep(c("kontrol", "dusuk", "orta", "yuksek"), each = 6),
              levels = c("kontrol", "dusuk", "orta", "yuksek"))
ort <- c(kontrol = 92, dusuk = 88, orta = 78, yuksek = 70)
yaz(data.frame(kuyu = 1:24, doz = doz,
               canlilik = round(ort[as.character(doz)] + rnorm(24, 0, 5), 1)),
    "lab10_canlilik.csv")
# Rastgele etki: çok sayıda laboratuvar arasından rastgele seçilen 5 lab,
# aynı referans serum örneğinde kolesterol ölçüyor (mg/dL), her lab 4 tekrar
lab_etki <- rnorm(5, 0, 4)
lab <- rep(paste0("Lab", LETTERS[1:5]), each = 4)
yaz(data.frame(laboratuvar = lab,
               kolesterol = round(200 + rep(lab_etki, each = 4) + rnorm(20, 0, 3), 1)),
    "lab10_laboratuvar.csv")

# ---------------- Lab 11: İki faktörlü ANOVA ----------------
genotip <- c("WT", "mutA", "mutB"); tuz <- c("0mM", "50mM", "100mM")
g <- expand.grid(tekrar = 1:4, tuz = tuz, genotip = genotip)
mu <- matrix(c(40, 34, 28,     # WT: tuzla azalır
               39, 33, 27,     # mutA: WT'ye paralel (etkileşim yok)
               41, 26, 14),    # mutB: tuza çok duyarlı (etkileşim)
             nrow = 3, byrow = TRUE, dimnames = list(genotip, tuz))
g$kok_uzunlugu <- round(mu[cbind(as.character(g$genotip), as.character(g$tuz))] +
                          rnorm(nrow(g), 0, 2.5), 1)
yaz(g[, c("genotip", "tuz", "tekrar", "kok_uzunlugu")], "lab11_kok.csv")

# ---------------- Lab 12: Basit doğrusal regresyon ----------------
# Bradford protein standart eğrisi: bilinen BSA derişimi (µg/mL) -> absorbans (595 nm)
kons <- rep(c(0, 100, 200, 300, 400, 500, 600, 700), each = 2)
yaz(data.frame(konsantrasyon = kons,
               absorbans = round(0.05 + 0.0011 * kons + rnorm(16, 0, 0.025), 3)),
    "lab12_bradford.csv")
# Trend: bir hastanede yıllara göre karbapenem dirençli izolat sayısı
yil <- 2012:2025
yaz(data.frame(yil = yil, direncli = round(18 + 3.2 * (yil - 2012) + rnorm(14, 0, 3))),
    "lab12_trend.csv")

# ---------------- Lab 13: Çoklu regresyon ----------------
n <- 45
tf <- rnorm(n, 7, 1.1)
met <- pmin(pmax(rnorm(n, 40, 15) - 4 * (tf - 7), 2), 95)   # metilasyon (%), TF ile hafif ilişkili
yas <- round(runif(n, 25, 75))
y <- 3 + 0.75 * tf - 0.04 * met + 0 * yas + rnorm(n, 0, 0.6)
yaz(data.frame(ornek = sprintf("S%02d", 1:n), HEDEF = round(y, 2), TF = round(tf, 2),
               metilasyon = round(met, 1), yas = yas), "lab13_hedef_gen.csv")
# Zaman serisi: biyoreaktörde 30 saat boyunca saatlik ölçüm; hatalar birbirini izliyor (AR(1))
saat <- 1:30
sic <- round(30 + 2 * sin(saat / 4) + rnorm(30, 0, 0.4), 1)
glu <- round(pmax(20 - 0.5 * saat + rnorm(30, 0, 1), 1), 1)
e <- as.numeric(arima.sim(list(ar = 0.75), n = 30, sd = 0.35))
yaz(data.frame(saat = saat, sicaklik = sic, glukoz = glu,
               biyokutle = round(1 + 0.15 * sic - 0.12 * glu + e, 2)),
    "lab13_biyoreaktor.csv")

# ---------------- Lab 14: Parametrik olmayan testler ----------------
# (a) 12 hastada IL-6 (pg/mL): çarpık dağılım; referans ortanca 7 pg/mL
yaz(data.frame(hasta = sprintf("P%02d", 1:12),
               il6 = round(c(rlnorm(11, log(9), 0.5), 48), 1)), "lab14_il6.csv")
# (b) Hasta vs kontrol: bir mikroRNA'nın okuma sayısı (çarpık)
yaz(data.frame(grup = rep(c("kontrol", "hasta"), c(9, 10)),
               mirna = round(c(rlnorm(9, log(120), 0.6), rlnorm(10, log(260), 0.6)))),
    "lab14_mirna.csv")
# (c) Üç diyet grubunda bağırsakta Bifidobacterium göreli bolluğu (%)
yaz(data.frame(diyet = rep(c("standart", "lifli", "probiyotik"), each = 8),
               bolluk = round(c(rlnorm(8, log(2), .7), rlnorm(8, log(4), .7),
                                rlnorm(8, log(6.5), .7)), 2)), "lab14_mikrobiyota.csv")
# (d) Tümör evresi (1–4, sıralı) ve bir genin ifadesi
evre <- sample(1:4, 16, TRUE)
yaz(data.frame(hasta = sprintf("T%02d", 1:16), evre = evre,
               ifade = round(exp(1 + 0.45 * evre + rnorm(16, 0, .45)), 1)), "lab14_evre.csv")
cat("Tüm veri kümeleri 'veri/' klasörüne yazıldı.\n")
