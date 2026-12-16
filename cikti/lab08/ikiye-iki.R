# 2×2 tabloda R, Yates süreklilik düzeltmesini kendiliğinden uygular.
yanit <- matrix(c(18, 7, 12, 23), nrow = 2,
                dimnames = list(mutasyon = c("var", "yok"),
                                ilaca_yanit = c("evet", "hayir")))
yanit
chisq.test(yanit)                  # Yates düzeltmeli (varsayılan)
chisq.test(yanit, correct = FALSE) # düzeltmesiz
