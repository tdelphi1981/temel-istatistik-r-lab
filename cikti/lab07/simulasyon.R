# "%95 güven" ne demek? Gerçek ortalaması 6,3 olan bir yığından 100 kez
# 15'lik örnek çekip her seferinde aralık kuruyoruz.
set.seed(1)
mu_gercek <- 6.3
araliklar <- t(replicate(100, t.test(rnorm(15, mu_gercek, 1.1))$conf.int))
iskalayan <- araliklar[, 1] > mu_gercek | araliklar[, 2] < mu_gercek
sum(iskalayan)                       # gerçek değeri kaçıran aralık sayısı
plot(NA, xlim = c(1, 100), ylim = range(araliklar) + c(0, 0.6),
     xlab = "Deneme no", ylab = "BRCA1 ifadesi (log2)",
     main = "100 farklı örnekten kurulan %95 güven aralıkları")
segments(1:100, araliklar[, 1], 1:100, araliklar[, 2],
         col = ifelse(iskalayan, "#ec4647", "#257de0"), lwd = 2)
abline(h = mu_gercek, lty = 2, col = "#191919")
legend("top", c("gerçek ortalamayı içeriyor", "ıskalıyor"), horiz = TRUE,
       col = c("#257de0", "#ec4647"), lwd = 2, bty = "n")
