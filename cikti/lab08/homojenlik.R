snp <- read.csv("veri/lab08_snp.csv")
tablo2 <- table(snp$durum, snp$genotip)
addmargins(tablo2)                     # 200 hasta ve 200 kontrol: önceden sabit
round(prop.table(tablo2, 1) * 100, 1)
