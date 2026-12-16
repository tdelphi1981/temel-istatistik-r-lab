DW <- sum(diff(e)^2) / sum(e^2)
c(DW = DW, birinci_gecikme_r = cor(e[-1], e[-length(e)]))
