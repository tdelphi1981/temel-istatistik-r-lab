# genotip * tuz  =  genotip + tuz + genotip:tuz  (iki ana etki + etkileşim)
model <- aov(kok_uzunlugu ~ genotip * tuz, data = kok)
summary(model)
