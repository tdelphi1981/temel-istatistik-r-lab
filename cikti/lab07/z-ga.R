alfa <- 0.05                          # %95 güven  ->  alfa = 0,05
z    <- qnorm(1 - alfa / 2)           # Z tablosu yerine: 1,96
se   <- sigma / sqrt(n)               # standart hata
alt  <- xbar - z * se
ust  <- xbar + z * se
c(z = z, standart_hata = se, alt = alt, ust = ust)
