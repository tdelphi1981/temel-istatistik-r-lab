x <- genler$TF; y <- genler$HEDEF
kov <- sum((x - mean(x)) * (y - mean(y))) / (length(x) - 1)   # kovaryans
r   <- kov / (sd(x) * sd(y))                                  # korelasyon
c(kovaryans = kov, r = r)
