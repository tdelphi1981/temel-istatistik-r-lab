# c() birden çok değeri tek bir kutuda birleştirir: buna VEKTÖR denir
ifade <- c(8.1, 7.6, 9.0, 8.4, 7.9)
ifade
length(ifade)   # kaç değer var?
mean(ifade)     # ortalama
sd(ifade)       # standart sapma
ifade[2]        # 2. eleman
ifade > 8       # her eleman için "8'den büyük mü?" sorusu: TRUE / FALSE
