hatlar <- read.csv("veri/lab09_hucre_hatlari.csv")
ozet <- do.call(rbind, lapply(split(hatlar, hatlar$hat), function(d)
  data.frame(n = nrow(d), r = cor(d$GEN1, d$GEN2))))
ozet$Zr <- atanh(ozet$r)
round(ozet, 3)
w  <- ozet$n - 3
ki <- sum(w * ozet$Zr^2) - sum(w * ozet$Zr)^2 / sum(w)
c(ki_kare = ki, sd = nrow(ozet) - 1,
  p = pchisq(ki, df = nrow(ozet) - 1, lower.tail = FALSE))
