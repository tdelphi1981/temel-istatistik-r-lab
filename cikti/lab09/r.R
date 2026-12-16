cor(genler$TF, genler$HEDEF)
cor(genler$TF, genler$BASKI)
cor(genler$TF, genler$ILGISIZ)
# Bütün sayısal sütunlar arasında tek seferde (korelasyon matrisi):
round(cor(genler[, c("TF", "HEDEF", "BASKI", "ILGISIZ")]), 2)
