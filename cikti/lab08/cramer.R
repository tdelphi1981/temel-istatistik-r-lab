# Etki büyüklüğü: Cramér v (0 = ilişki yok, 1 = tam ilişki)
n <- sum(tablo)
k <- min(nrow(tablo), ncol(tablo))
cramer_v <- sqrt(ki_kare / (n * (k - 1)))
cramer_v
