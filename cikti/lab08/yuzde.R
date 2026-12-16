yuzde <- prop.table(tablo, margin = 1) * 100   # her türün kendi içinde yüzdesi
round(yuzde, 1)
par(mar = c(7, 8, 3, 1))                     # sol kenarı genişlet: tür adları sığsın
barplot(t(yuzde), horiz = TRUE, las = 1,
        col = c("#257de0", "#f2a600", "#ec4647"), border = "white",
        xlab = "Yüzde (%)", main = "Türlere göre direnç durumu")
legend("bottom", c("duyarlı", "orta", "dirençli"), fill = c("#257de0", "#f2a600", "#ec4647"),
       horiz = TRUE, bty = "n", xpd = TRUE, inset = c(0, -0.5))
