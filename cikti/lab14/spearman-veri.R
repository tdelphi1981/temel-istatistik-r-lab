evre <- read.csv("veri/lab14_evre.csv")
plot(evre$evre, evre$ifade, pch = 19, col = "#257de0", xaxt = "n",
     xlab = "Tümör evresi", ylab = "Gen ifadesi", main = "Evre ilerledikçe ifade artıyor mu?")
axis(1, at = 1:4)
