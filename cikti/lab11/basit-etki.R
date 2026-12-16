# Etkileşim anlamlı olduğunda: genotipleri HER tuz düzeyinde ayrı ayrı karşılaştır
for (t in levels(kok$tuz)) {
  alt <- kok[kok$tuz == t, ]
  p <- summary(aov(kok_uzunlugu ~ genotip, data = alt))[[1]][1, "Pr(>F)"]
  cat(t, ": genotipler arası fark için p =", signif(p, 3), "\n")
}
