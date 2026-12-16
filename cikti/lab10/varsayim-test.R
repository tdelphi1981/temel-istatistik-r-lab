shapiro.test(residuals(model))                 # H0: artıklar normal dağılır
bartlett.test(canlilik ~ doz, data = hucre)    # H0: varyanslar eşit
