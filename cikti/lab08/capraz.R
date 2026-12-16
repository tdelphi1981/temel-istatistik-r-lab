tablo <- table(izolat$tur, izolat$direnc)    # çapraz tablo (gözlenen frekanslar)
tablo <- tablo[, c("duyarli", "orta", "direncli")]   # sütunları mantıklı sıraya koy
tablo
addmargins(tablo)                            # satır ve sütun toplamlarını ekle
