# Karaciğer ve böbrekte TF–HEDEF korelasyonu aynı mı?
kc <- genler[genler$doku == "karaciger", ]
bb <- genler[genler$doku == "bobrek", ]
r1 <- cor(kc$TF, kc$HEDEF); n1 <- nrow(kc)
r2 <- cor(bb$TF, bb$HEDEF); n2 <- nrow(bb)
z_h <- (atanh(r1) - atanh(r2)) / sqrt(1 / (n1 - 3) + 1 / (n2 - 3))
c(r_karaciger = r1, r_bobrek = r2, z = z_h, p = 2 * pnorm(-abs(z_h)))
