crp <- read.csv("veri/lab07_crp.csv")
crp$fark <- crp$once - crp$sonra      # her hasta için azalma
crp
t.test(crp$once, crp$sonra, paired = TRUE)$conf.int
matplot(rbind(1, 2), rbind(crp$once, crp$sonra), type = "b", pch = 19, lty = 1,
        col = "#257de0", xaxt = "n", xlim = c(0.8, 2.2),
        xlab = "", ylab = "CRP (mg/L)", main = "Her çizgi bir hasta: tedavi öncesi ve sonrası")
axis(1, at = 1:2, labels = c("Önce", "Sonra"))
