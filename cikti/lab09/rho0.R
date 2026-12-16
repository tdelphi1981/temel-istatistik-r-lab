# H0: rho = 0,80  ;  H1: rho > 0,80
rho0 <- 0.80
z_h <- (atanh(r) - atanh(rho0)) / se
c(z = z_h, p = pnorm(z_h, lower.tail = FALSE))
