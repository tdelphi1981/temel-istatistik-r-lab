# Yaş modele bir şey katıyor mu? Küçük ve büyük modeli karşılaştır:
model_kucuk <- lm(HEDEF ~ TF + metilasyon, data = gen)
anova(model_kucuk, model)
