J <- nlevels(hucre$doz); n <- nrow(hucre)
GAOK <- GAKT / (J - 1)
GIOK <- GIKT / (n - J)
F_h  <- GAOK / GIOK
round(c(GAOK = GAOK, GIOK = GIOK, F = F_h, kritik = qf(0.95, J - 1, n - J)), 3)
pf(F_h, J - 1, n - J, lower.tail = FALSE)     # p-değeri
