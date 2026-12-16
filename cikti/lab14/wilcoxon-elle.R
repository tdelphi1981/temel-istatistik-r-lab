siralar <- rank(abs(fark))              # mutlak farkların sıra sayıları
T_arti  <- sum(siralar[fark > 0])
T_eksi  <- sum(siralar[fark < 0])
c(T_arti = T_arti, T_eksi = T_eksi)
