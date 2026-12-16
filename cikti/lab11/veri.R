kok <- read.csv("veri/lab11_kok.csv")
kok$genotip <- factor(kok$genotip, levels = c("WT", "mutA", "mutB"))
kok$tuz     <- factor(kok$tuz,     levels = c("0mM", "50mM", "100mM"))
head(kok)
table(kok$genotip, kok$tuz)        # her gözede 4 bitki: dengeli tasarım
