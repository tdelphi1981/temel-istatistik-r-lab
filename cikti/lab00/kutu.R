boxplot(tp53_ifade ~ grup, data = hastalar,
        main = "Gruplara göre TP53 ifadesi",
        xlab = "Grup", ylab = "TP53 ifadesi (log2)",
        col = "#cfe2f8", border = "#257de0", outline = FALSE)
stripchart(tp53_ifade ~ grup, data = hastalar, vertical = TRUE,
           method = "jitter", pch = 19, col = "#191919", add = TRUE)
