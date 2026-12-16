mki <- read.csv("veri/lab07_mki67.csv")
tapply(mki$mki67, mki$doku, mean)
tapply(mki$mki67, mki$doku, sd)
boxplot(mki67 ~ doku, data = mki, col = "#cfe2f8", border = "#257de0", outline = FALSE,
        ylab = "MKI67 ifadesi (log2)", xlab = "Doku",
        main = "Normal ve tümör dokusunda MKI67")
stripchart(mki67 ~ doku, data = mki, vertical = TRUE, method = "jitter",
           pch = 19, col = "#191919", add = TRUE)
