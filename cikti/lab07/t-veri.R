brca <- read.csv("veri/lab07_brca1.csv")
summary(brca$brca1)
n    <- length(brca$brca1)
xbar <- mean(brca$brca1)
s    <- sd(brca$brca1)                # örnekten hesaplanan standart sapma
c(n = n, ortalama = xbar, ss = s)
