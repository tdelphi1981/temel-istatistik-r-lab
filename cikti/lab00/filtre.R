# Yalnızca hasta grubunu seç (köşeli parantez: [satır koşulu, sütun])
hasta_grubu <- hastalar[hastalar$grup == "hasta", ]
nrow(hasta_grubu)
mean(hasta_grubu$tp53_ifade)
# Her grubun ortalamasını tek komutla:
tapply(hastalar$tp53_ifade, hastalar$grup, mean)
