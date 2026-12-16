mir <- read.csv("veri/lab14_mirna.csv")
tapply(mir$mirna, mir$grup, median)
stripchart(mirna ~ grup, data = mir, vertical = TRUE, method = "jitter", pch = 19,
           col = "#257de0", xlab = "Grup", ylab = "miR-21 okuma sayısı",
           main = "Hasta ve kontrolde mikroRNA okuma sayıları")
