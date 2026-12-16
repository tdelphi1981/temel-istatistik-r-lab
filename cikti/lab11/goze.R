# Göze (hücre) ortalamaları: satır = genotip, sütun = tuz
round(tapply(kok$kok_uzunlugu, list(kok$genotip, kok$tuz), mean), 2)
round(tapply(kok$kok_uzunlugu, kok$genotip, mean), 2)   # satır ortalamaları
round(tapply(kok$kok_uzunlugu, kok$tuz, mean), 2)       # sütun ortalamaları
