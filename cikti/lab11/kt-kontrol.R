tablo <- summary(model)[[1]]
round(tablo[, "Sum Sq"], 2)
sum(tablo[, "Sum Sq"])                                        # parçaların toplamı
sum((kok$kok_uzunlugu - mean(kok$kok_uzunlugu))^2)            # = toplam kareler toplamı
