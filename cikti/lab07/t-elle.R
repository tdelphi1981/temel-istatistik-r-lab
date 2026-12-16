t_kritik <- qt(1 - 0.05 / 2, df = n - 1)   # t tablosu: sd = n - 1
se <- s / sqrt(n)
c(t = t_kritik, alt = xbar - t_kritik * se, ust = xbar + t_kritik * se)
