R2 <- summary(model)$r.squared
c(R2 = R2, R_coklu = sqrt(R2), kontrol = cor(y, fitted(model)))
