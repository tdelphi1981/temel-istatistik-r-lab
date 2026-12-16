fare <- read.csv("veri/lab07_fare.csv")
tapply(fare$agirlik, fare$genotip, var)          # varyanslar çok farklı
var.test(agirlik ~ genotip, data = fare)$p.value
t.test(agirlik ~ genotip, data = fare)           # var.equal yazmazsak: Welch
stripchart(agirlik ~ genotip, data = fare, vertical = TRUE, method = "jitter",
           pch = 19, col = "#257de0", xlab = "Genotip", ylab = "Vücut ağırlığı (g)",
           main = "KO farelerde ağırlık çok daha dağınık")
