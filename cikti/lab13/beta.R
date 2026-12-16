# Standartlaştırılmış katsayılar (Beta): hangi değişken daha "güçlü"?
gen_z <- as.data.frame(scale(gen[, c("HEDEF", "TF", "metilasyon", "yas")]))
round(coef(lm(HEDEF ~ TF + metilasyon + yas, data = gen_z)), 3)
