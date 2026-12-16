reaktor <- read.csv("veri/lab13_biyoreaktor.csv")
head(reaktor)
model_r <- lm(biyokutle ~ sicaklik + glukoz, data = reaktor)
round(coef(model_r), 3)
