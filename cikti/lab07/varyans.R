pipet <- read.csv("veri/lab07_pipet.csv")
pipet$hacim
n  <- length(pipet$hacim)
s2 <- var(pipet$hacim)                         # örnek varyansı
ki_buyuk <- qchisq(1 - 0.05 / 2, df = n - 1)   # sağ kuyruk (büyük değer)
ki_kucuk <- qchisq(0.05 / 2,     df = n - 1)   # sol kuyruk (küçük değer)
varyans_ga <- c(alt = (n - 1) * s2 / ki_buyuk, ust = (n - 1) * s2 / ki_kucuk)
c(s2 = s2, varyans_ga)
sqrt(varyans_ga)        # standart sapma için aralık: karekök al
