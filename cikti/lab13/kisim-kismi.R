# metilasyon'un NET katkısı. Önce metilasyon'u diğer X'lerden (TF, yas) arındır:
e_met <- residuals(lm(metilasyon ~ TF + yas, data = gen))
# Kısım (part) korelasyon: Y'nin kendisi ile arındırılmış metilasyon
kisim <- cor(gen$HEDEF, e_met)
# Kısmi (partial) korelasyon: Y de TF ve yaştan arındırılır
e_y <- residuals(lm(HEDEF ~ TF + yas, data = gen))
kismi <- cor(e_y, e_met)
round(c(basit = cor(gen$HEDEF, gen$metilasyon), kisim = kisim, kismi = kismi), 3)
