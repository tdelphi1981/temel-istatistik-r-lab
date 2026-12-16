shapiro.test(residuals(model))
bartlett.test(kok_uzunlugu ~ interaction(genotip, tuz), data = kok)
