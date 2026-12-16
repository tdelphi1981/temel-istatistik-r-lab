lab <- read.csv("veri/lab10_laboratuvar.csv")
tapply(lab$kolesterol, lab$laboratuvar, mean)
model2 <- aov(kolesterol ~ laboratuvar, data = lab)
summary(model2)
