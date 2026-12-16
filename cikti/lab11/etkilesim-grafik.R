interaction.plot(x.factor = kok$tuz, trace.factor = kok$genotip,
                 response = kok$kok_uzunlugu, type = "b", pch = 19, lwd = 2,
                 col = c("#257de0", "#f47230", "#00b894"), lty = 1,
                 xlab = "Tuz derişimi", ylab = "Ortalama kök uzunluğu (mm)",
                 trace.label = "Genotip", main = "Çizgiler paralel değilse: etkileşim var")
