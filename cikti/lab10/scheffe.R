# Scheffe: iki grubun farkı için güven aralığı
scheffe <- function(g1, g2) {
  ni <- table(hucre$doz)
  ort <- tapply(hucre$canlilik, hucre$doz, mean)
  fark <- ort[g1] - ort[g2]
  se <- sqrt(GIOK * (1 / ni[g1] + 1 / ni[g2]))
  kritik <- sqrt((J - 1) * qf(0.95, J - 1, n - J))
  c(fark = unname(fark), alt = unname(fark - kritik * se),
    ust = unname(fark + kritik * se))
}
round(scheffe("kontrol", "dusuk"), 2)
round(scheffe("kontrol", "yuksek"), 2)
