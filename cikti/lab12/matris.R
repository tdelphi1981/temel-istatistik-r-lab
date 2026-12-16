X <- cbind(1, x)                         # ilk sütun 1'ler: kesişim (b0) için
b <- solve(t(X) %*% X) %*% t(X) %*% y    # b = (X'X)^-1 X'y
b
