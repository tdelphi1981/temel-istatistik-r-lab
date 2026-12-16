sira <- rank(mir$mirna)                 # iki grup BİRLİKTE sıralanır
R1 <- sum(sira[mir$grup == "hasta"]);   n1 <- sum(mir$grup == "hasta")
R2 <- sum(sira[mir$grup == "kontrol"]); n2 <- sum(mir$grup == "kontrol")
U1 <- R1 - n1 * (n1 + 1) / 2
c(R_hasta = R1, R_kontrol = R2, toplam = R1 + R2,
  kontrol = (n1 + n2) * (n1 + n2 + 1) / 2, U = U1)
