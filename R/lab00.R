# =====================================================================
# Lab 0 — R'a ilk adım
# Bu dosyayı RStudio'da açın. Bir satırı çalıştırmak için imleci o
# satıra getirip Ctrl+Enter (Mac: Cmd+Enter) tuşlarına basın.
# "#" ile başlayan satırlar açıklamadır; R onları çalıştırmaz.
# =====================================================================

# ---- hesap ----
2 + 3          # toplama
10 / 4         # bölme
2^10           # üs alma: 2'nin 10. kuvveti
sqrt(81)       # karekök
log2(1024)     # 2 tabanında logaritma (gen ifadesinde çok kullanılır)

# ---- atama ----
ct_degeri <- 18.4      # "<-" işareti: sağdaki değeri soldaki isme koy
ct_degeri              # ismi yazınca değeri ekrana gelir
ct_degeri * 2

# ---- vektor ----
# c() birden çok değeri tek bir kutuda birleştirir: buna VEKTÖR denir
ifade <- c(8.1, 7.6, 9.0, 8.4, 7.9)
ifade
length(ifade)   # kaç değer var?
mean(ifade)     # ortalama
sd(ifade)       # standart sapma
ifade[2]        # 2. eleman
ifade > 8       # her eleman için "8'den büyük mü?" sorusu: TRUE / FALSE

# ---- metin ----
genler <- c("TP53", "BRCA1", "MYC")   # metinler tırnak içinde yazılır
genler
paste(genler, "geni")

# ---- oku ----
# Veri dosyasını okuyup "hastalar" adlı bir TABLOYA (data frame) koyuyoruz.
# Dosya yolu, RStudio projesinin klasörüne göredir.
hastalar <- read.csv("veri/lab00_hastalar.csv")
head(hastalar)      # ilk 6 satır
str(hastalar)       # her sütunun türü: num = sayı, chr = metin, int = tam sayı

# ---- sutun ----
hastalar$tp53_ifade          # "$" ile bir sütunu çekip alırız
mean(hastalar$tp53_ifade)
summary(hastalar$tp53_ifade) # en küçük, çeyrekler, ortanca, ortalama, en büyük
table(hastalar$grup)         # metin sütununda her değerden kaç tane var?

# ---- filtre ----
# Yalnızca hasta grubunu seç (köşeli parantez: [satır koşulu, sütun])
hasta_grubu <- hastalar[hastalar$grup == "hasta", ]
nrow(hasta_grubu)
mean(hasta_grubu$tp53_ifade)
# Her grubun ortalamasını tek komutla:
tapply(hastalar$tp53_ifade, hastalar$grup, mean)

# ---- histogram, grafik ----
hist(hastalar$tp53_ifade,
     main = "TP53 ifadesinin dağılımı (20 kişi)",
     xlab = "TP53 ifadesi (log2)", ylab = "Kişi sayısı",
     col = "#257de0", border = "white")

# ---- kutu, grafik ----
boxplot(tp53_ifade ~ grup, data = hastalar,
        main = "Gruplara göre TP53 ifadesi",
        xlab = "Grup", ylab = "TP53 ifadesi (log2)",
        col = "#cfe2f8", border = "#257de0", outline = FALSE)
stripchart(tp53_ifade ~ grup, data = hastalar, vertical = TRUE,
           method = "jitter", pch = 19, col = "#191919", add = TRUE)
