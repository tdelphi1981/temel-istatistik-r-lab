# Beklenen frekans = (satır toplamı × sütun toplamı) / genel toplam
beklenen <- outer(rowSums(tablo), colSums(tablo)) / sum(tablo)
ki_kare  <- sum((tablo - beklenen)^2 / beklenen)
sd       <- (nrow(tablo) - 1) * (ncol(tablo) - 1)
kritik   <- qchisq(0.95, df = sd)
round(c(ki_kare = ki_kare, sd = sd, kritik = kritik), 3)
pchisq(ki_kare, df = sd, lower.tail = FALSE)   # p-değeri
