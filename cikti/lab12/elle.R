x <- bradford$konsantrasyon; y <- bradford$absorbans
b1 <- sum((x - mean(x)) * (y - mean(y))) / sum((x - mean(x))^2)   # eğim
b0 <- mean(y) - b1 * mean(x)                                      # kesişim
c(b0 = b0, b1 = b1)
