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
