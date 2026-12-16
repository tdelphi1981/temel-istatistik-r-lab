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
