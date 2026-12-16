# Fisher dönüşümü: Z_r = 0,5 * ln((1 + r)/(1 - r))  —  R'da atanh(r)
z_r <- atanh(r)
se  <- 1 / sqrt(n - 3)
ga_z <- z_r + c(-1, 1) * qnorm(0.975) * se    # Z ölçeğinde aralık
tanh(ga_z)                                    # geri dönüştür: rho için %95 GA
