TKT  <- sum((y - mean(y))^2)
AKT  <- sum(residuals(model)^2)          # artık (hata) kareler toplamı
c(R2 = 1 - AKT / TKT, r_kare = cor(x, y)^2)
