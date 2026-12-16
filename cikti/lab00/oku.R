# Veri dosyasını okuyup "hastalar" adlı bir TABLOYA (data frame) koyuyoruz.
# Dosya yolu, RStudio projesinin klasörüne göredir.
hastalar <- read.csv("veri/lab00_hastalar.csv")
head(hastalar)      # ilk 6 satır
str(hastalar)       # her sütunun türü: num = sayı, chr = metin, int = tam sayı
