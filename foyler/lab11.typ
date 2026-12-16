#import "sablon.typ": *
#show: foy.with(no: "11", baslik: "İki faktörlü varyans çözümlemesi", bolum: "Bölüm 11 — İki Faktörlü Varyans Çözümlemesi")
#let L = "lab11"

#kutu("amac")[
- İki faktörün (genotip ve tuz stresi) etkisini aynı anda inceleyeceksiniz.
- *Etkileşim* kavramını bir grafikle göreceksiniz.
- Üç F testini (iki ana etki + etkileşim) okuyacaksınız.
- Etkileşim varken sonuçları doğru yorumlamayı öğreneceksiniz.
]

#kutu("sezgi", baslik: "Etkileşim nedir?")[
Bir ilacın etkisi kadınlarda ve erkeklerde aynıysa etkileşim yoktur. İlaç kadınlarda çok, erkeklerde az etkiliyse *ilaç × cinsiyet etkileşimi* vardır: bir faktörün etkisi, öteki faktörün düzeyine *bağlıdır*. Biyolojide en ilginç bulgular çoğu zaman etkileşimlerdir: "Bu mutasyon bitkiyi yalnızca tuz stresi altında etkiliyor."
]

= Veri: Arabidopsis'te kök uzunluğu

Model bitki Arabidopsis thaliana'nın üç genotipi (yabanıl tip *WT* ve iki mutant: *mutA*, *mutB*) üç farklı tuz derişiminde (0, 50, 100 mM NaCl) yetiştirildi. Her genotip × tuz kombinasyonunda 4 fide var: 3 × 3 × 4 = 36 fide. 10 gün sonra kök uzunluğu (mm) ölçüldü.

#rkod(L, "veri")

Her gözede (hücrede) aynı sayıda gözlem (4) olması *dengeli tasarım* demektir. İki faktörlü ANOVA'nın hesapları dengeli tasarımda en basit hâlini alır.

= Göze, satır ve sütun ortalamaları

#rkod(L, "goze")

`tapply()` içine iki faktörü `list()` ile verince iki yönlü bir ortalama tablosu elde ederiz. Satır ortalamaları genotipin, sütun ortalamaları tuzun *ana etkisini* özetler.

= Etkileşim grafiği: önce bakın

#rkod(L, "etkilesim-grafik")
#grafik(L, "etkilesim-grafik", [Her çizgi bir genotip. WT ve mutA neredeyse paralel; mutB çok daha dik iniyor.])

#kutu("oku", baslik: "Etkileşim grafiği nasıl okunur?")[
- *Çizgiler paralelse*: etkileşim yok. Tuzun etkisi her genotipte aynı.
- *Çizgiler paralel değilse* (açılıyor, daralıyor veya kesişiyor): etkileşim var.
Burada WT ve mutA'nın çizgileri neredeyse paralel; ama mutB tuz olmadan ötekilerle aynı uzunlukta kökler yaparken, 100 mM tuzda kök uzunluğu 11 mm'ye düşüyor. mutB *tuza duyarlı* bir mutant.
]

= Model ve üç F testi

#rkod(L, "model")

R formülünde `genotip * tuz` yazmak, `genotip + tuz + genotip:tuz` yazmanın kısaltmasıdır. `:` işareti etkileşim terimidir.

#kutu("oku")[
Tablo üç ayrı hipotezi sınar:
#table(columns: (auto, auto, 1fr),
  [*Satır*], [*F ve p*], [*Yorum*],
  [`genotip`], [F = 94,5; p < 0,001], [Genotiplerin ortalama kök uzunlukları farklı],
  [`tuz`], [F = 275,7; p < 0,001], [Tuz derişimi kök uzunluğunu etkiliyor],
  [`genotip:tuz`], [F = 28,5; p < 0,001], [Tuzun etkisi genotipe göre değişiyor: *etkileşim var*],
)
Serbestlik dereceleri: genotip I − 1 = 2, tuz J − 1 = 2, etkileşim (I − 1)(J − 1) = 4, artık IJ(n − 1) = 27.
]

== Kareler toplamının dört parçası

İki faktörlü ANOVA'da toplam değişkenlik *dört* parçaya ayrılır: satır faktörü + sütun faktörü + etkileşim + hata.

#rkod(L, "kt-kontrol")

Dört parçanın toplamı (2970,4), toplam kareler toplamına tam olarak eşit. Tuz, değişkenliğin en büyük parçasını (1858) açıklıyor.

= Etkileşim varken nasıl yorumlanır?

#kutu("dikkat")[
Etkileşim anlamlıysa ana etkileri *tek başına* yorumlamak yanıltıcıdır. "Genotiplerin ortalaması farklı" demek eksik kalır, çünkü genotipler arasındaki fark tuz derişimine göre değişiyor. Tuzsuz ortamda mutB normal; sorun yalnızca tuzda ortaya çıkıyor.
]

Ders notlarındaki Scheffe karşılaştırmalarında olduğu gibi, ana etki düzeyleri için çoklu karşılaştırma yapılabilir:

#rkod(L, "tukey")

mutA ile WT arasında fark yok (p = 0,41); mutB ikisinden de ortalama 8–9 mm kısa. Ama bu ortalama, üç tuz düzeyinin *ortalamasıdır* ve mutB'nin hikâyesini tam anlatmaz. Daha doğru yol, her tuz düzeyinde genotipleri ayrı ayrı karşılaştırmaktır (*basit etkiler*):

#rkod(L, "basit-etki")

`for (t in ...)` bir *döngüdür*: süslü parantez içindeki işi her tuz düzeyi için tekrar eder. `cat()` sonucu ekrana yazar.

#kutu("oku")[
Genotipler arasındaki fark her tuz düzeyinde anlamlı, ama giderek büyüyor: 0 mM'de p = 0,02, 100 mM'de p ≈ 5 × 10#super[−7]. Göze ortalamalarına dönünce 0 mM'deki küçük farkın aslında mutA'dan (43 mm) geldiği, 100 mM'deki büyük farkın ise mutB'den (11 mm) geldiği görülüyor.
]

#kutu("rapor")[
"Genotip ve tuz derişiminin kök uzunluğu üzerinde anlamlı bir etkileşimi vardır (F(4, 27) = 28,52; p < 0,001). mutB genotipi tuz stresine karşı belirgin biçimde daha duyarlıdır: 100 mM NaCl'de ortalama kök uzunluğu WT'de 29,3 mm iken mutB'de 11,4 mm'dir."
]

= Varsayımlar

#rkod(L, "varsayim")

Bartlett testinde dokuz gözenin her biri ayrı bir grup sayılır (`interaction(genotip, tuz)`). İki test de p > 0,05: varsayımlar makul.

= Etkileşimi modele koymazsak ne olur?

#rkod(L, "etkilesimsiz")

Etkileşim terimini çıkarınca onun açıkladığı değişkenlik (384,4) hataya karışır: hata kareler toplamı 91,0'dan 475,4'e çıkar, F değerleri belirgin biçimde küçülür. Gerçek bir etkileşimi görmezden gelmek, hem önemli bir biyolojik bulguyu kaçırmak hem de testlerin gücünü düşürmek demektir.

= Kendin dene

#kutu("dene")[
+ Yalnızca WT ve mutA genotiplerini alıp iki faktörlü ANOVA'yı tekrarlayın. Etkileşim hâlâ anlamlı mı? Grafikteki paralel çizgilerle tutarlı mı?
+ Etkileşim grafiğini tersten çizin: `x.factor = kok$genotip`, `trace.factor = kok$tuz`. Aynı bilgiyi nasıl gösteriyor?
+ 100 mM tuz düzeyi için `TukeyHSD(aov(kok_uzunlugu ~ genotip, data = ...))` çalıştırın. Hangi genotip çiftleri farklı?
+ `TukeyHSD(model, which = "tuz")` ile tuz düzeylerini karşılaştırın.
]

#table(columns: (auto, 1fr), [*Ne yapmak istiyorum?*], [*R komutu*],
  [Göze ortalamaları], [`tapply(y, list(A, B), mean)`],
  [Etkileşim grafiği], [`interaction.plot(B, A, y)`],
  [Etkileşimli model], [`summary(aov(y ~ A * B, data = veri))`],
  [Etkileşimsiz model], [`summary(aov(y ~ A + B, data = veri))`],
  [Ana etki karşılaştırmaları], [`TukeyHSD(model, which = "A")`],
)
