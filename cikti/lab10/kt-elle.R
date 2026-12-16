genel <- mean(hucre$canlilik)
grup_ort <- ave(hucre$canlilik, hucre$doz)       # her gözlemin kendi grup ortalaması
TKT  <- sum((hucre$canlilik - genel)^2)          # toplam
GAKT <- sum((grup_ort - genel)^2)                # gruplar arası
GIKT <- sum((hucre$canlilik - grup_ort)^2)       # gruplar içi
c(TKT = TKT, GAKT = GAKT, GIKT = GIKT, kontrol = GAKT + GIKT)
