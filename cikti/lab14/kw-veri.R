mik <- read.csv("veri/lab14_mikrobiyota.csv")
mik$diyet <- factor(mik$diyet, levels = c("standart", "lifli", "probiyotik"))
tapply(mik$bolluk, mik$diyet, median)
boxplot(bolluk ~ diyet, data = mik, col = "#cfe2f8", border = "#257de0", outline = FALSE,
        xlab = "Diyet", ylab = "Bifidobacterium göreli bolluğu (%)",
        main = "Üç diyet grubunda Bifidobacterium")
stripchart(bolluk ~ diyet, data = mik, vertical = TRUE, method = "jitter",
           pch = 19, col = "#191919", add = TRUE)
