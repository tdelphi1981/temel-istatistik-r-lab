tablo <- summary(model2)[[1]]
OK_arasi <- tablo[1, "Mean Sq"]; OK_ici <- tablo[2, "Mean Sq"]
n0 <- 4                                        # her laboratuvarda tekrar sayısı
var_lab  <- (OK_arasi - OK_ici) / n0           # laboratuvarlar arası varyans
var_hata <- OK_ici                             # laboratuvar içi (tekrar) varyansı
c(lab_arasi = var_lab, lab_ici = var_hata,
  lab_payi = var_lab / (var_lab + var_hata))   # toplam değişkenliğin lablardan gelen payı
