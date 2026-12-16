# İşaret testi. H0: ortanca IL-6 = 4 pg/mL (sağlıklı kişilerin ortancası)
M0 <- 4
fark <- il6$il6 - M0
fark <- fark[fark != 0]                 # sıfır farklar atılır
arti <- sum(fark > 0)
c(arti = arti, eksi = sum(fark < 0), n = length(fark))
binom.test(arti, length(fark), p = 0.5)  # "artı" olma olasılığı 1/2 mi?
