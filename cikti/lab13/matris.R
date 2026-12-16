X <- cbind(1, gen$TF, gen$metilasyon, gen$yas)
y <- gen$HEDEF
b <- solve(t(X) %*% X) %*% t(X) %*% y
round(b, 4)
