qpcr <- read.csv("veri/lab07_qpcr_ct.csv")
qpcr$ct
n     <- length(qpcr$ct)    # örnek çapı
xbar  <- mean(qpcr$ct)      # örnek ortalaması
sigma <- 0.5                # cihazın bilinen standart sapması (üreticiden)
c(n = n, ortalama = xbar)
