n <- length(x)
t_h <- r * sqrt(n - 2) / sqrt(1 - r^2)
c(t = t_h, kritik = qt(0.975, df = n - 2))
