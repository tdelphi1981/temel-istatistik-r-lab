barplot(prop.table(tablo2, 1) * 100, beside = TRUE,
        col = c("#ec4647", "#257de0"), border = "white",
        ylab = "Grup içindeki yüzde (%)", xlab = "Genotip",
        main = "Hasta ve kontrol gruplarında genotip dağılımı",
        legend.text = c("hasta", "kontrol"), args.legend = list(bty = "n"))
