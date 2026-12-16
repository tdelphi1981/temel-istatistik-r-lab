e <- residuals(model_r)
plot(reaktor$saat, e, type = "b", pch = 19, col = "#257de0",
     xlab = "Saat", ylab = "Artık",
     main = "Artıklar zamana göre: art arda gelenler birbirine benziyor")
abline(h = 0, lty = 2)
