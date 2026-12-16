par(mfrow = c(1, 3), mar = c(4, 4, 3, 1), cex = 0.9)
plot(genler$TF, genler$HEDEF, pch = 19, col = "#257de0",
     xlab = "TF ifadesi", ylab = "HEDEF ifadesi", main = "Pozitif ilişki")
plot(genler$TF, genler$BASKI, pch = 19, col = "#257de0",
     xlab = "TF ifadesi", ylab = "BASKI ifadesi", main = "Negatif ilişki")
plot(genler$TF, genler$ILGISIZ, pch = 19, col = "#257de0",
     xlab = "TF ifadesi", ylab = "ILGISIZ ifadesi", main = "İlişki yok")
