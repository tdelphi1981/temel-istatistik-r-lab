#import "sablon.typ": *
#show: foy.with(no: "7", baslik: "Güven aralıkları", bolum: "Bölüm 7 — Tahmin ve Güven Aralıkları")
#let L = "lab07"

#kutu("amac")[
- Bir ortalama için güven aralığını hem *elle* (formülle) hem de *tek komutla* kuracaksınız.
- "%95 güven" sözünün gerçekte ne anlama geldiğini bir simülasyonla *göreceksiniz*.
- Varyans için güven aralığı kuracaksınız.
- İki grubu karşılaştırırken doğru formülü seçmeyi öğreneceksiniz: eşit varyans, farklı varyans (Welch), eşleştirilmiş örnek.
Oranlar için güven aralıkları bu föyde yoktur.
]

#kutu("sezgi")[
Bir tümör örneğinde bir genin ifadesini ölçtünüz ve ortalamayı 6,1 buldunuz. Bu sayı #strong[nokta tahmini]dir: hedefe tek bir iğne batırmak gibidir; tam isabet etme ihtimali neredeyse sıfırdır. Güven aralığı iğne yerine bir *halka* atar: "Gerçek ortalama büyük olasılıkla 5,6 ile 6,7 arasında." Halka, belirsizliği gizlemez; açıkça söyler.
]

Bütün güven aralıkları aynı kalıba uyar:

#align(center)[*tahmin  ∓  kritik değer × standart hata*]

Değişen tek şey, hangi tahmini ve hangi kritik değeri (Z, t, χ²) kullandığımızdır.

= Ortalama için aralık: standart sapma *biliniyorsa* (Z)

Laboratuvarda bir qPCR cihazıyla GAPDH referans geninin Ct değerini 10 kez ölçtük. Üretici, cihazın ölçüm standart sapmasını σ = 0,5 olarak veriyor. σ bilindiği için Z (standart normal) dağılımını kullanırız.

#rkod(L, "z-veri")

Formül: $overline(X) ∓ Z_(α\/2) dot sigma / sqrt(n)$. R'da Z tablosuna bakmak yerine `qnorm()` kullanırız: `qnorm(0.975)` bize 1,96'yı verir. Neden 0,975? %95 güven için dışarıda %5 kalır; bu %5 iki uca eşit bölünür (%2,5 + %2,5). Sağ uçtaki sınırın solunda %97,5 kalır.

#rkod(L, "z-ga")

#kutu("rapor")[
"GAPDH Ct değerinin ortalaması %95 güvenle 17,80 ile 18,42 arasındadır." Bir rapor cümlesinde üç şey olmalı: *güven düzeyi*, *hangi büyüklük* ve *birimi*.
]

= Ortalama için aralık: standart sapma *bilinmiyorsa* (t)

Gerçek hayatta σ'yı neredeyse hiç bilmeyiz; onu da örnekten hesaplarız. Şimdi 15 meme tümörü örneğinde BRCA1 geninin ifadesine (log2 TPM) bakıyoruz.

#rkod(L, "t-veri")

σ yerine örnekten hesaplanan `s` kullanıldığı için Z yerine *t dağılımı* kullanılır. t'nin kuyrukları daha kalındır, kritik değer biraz daha büyüktür, aralık biraz daha geniş olur. Bu bir ceza değil, dürüstlüktür: standart sapmayı da tahmin ettiğimiz için ek bir belirsizlik var. Serbestlik derecesi `n - 1` = 14'tür.

#rkod(L, "t-elle")

Aynı aralığı `t.test()` tek satırda verir. Önce elle hesaplayıp sonra hazır fonksiyonla kontrol etmek, ne yaptığınızı anlamanın en iyi yoludur.

#rkod(L, "t-hazir")

#kutu("oku")[
`$conf.int` kısmı, `t.test()` sonucunun içinden yalnızca güven aralığını çeker. İki sayı alt ve üst sınırdır: 5,57 ve 6,67. `attr(,"conf.level")` satırı yalnızca "bu %95'lik aralık" bilgisini hatırlatır.
]

#kutu("dikkat")[
"Gerçek ortalamanın bu aralıkta olma olasılığı %95'tir" demek teknik olarak yanlıştır. Gerçek ortalama sabit bir sayıdır; ya aralığın içindedir ya da değildir. %95, *yöntemin* başarı oranıdır. Bir sonraki bölüm bunu gösteriyor.
]

= "%95 güven" ne demek? Gözünüzle görün

Gerçek ortalamasını *bildiğimiz* (6,3) bir yığından 100 kez 15'lik örnek çekelim ve her seferinde bir %95 güven aralığı kuralım.

#rkod(L, "simulasyon")
#grafik(L, "simulasyon", [Her dikey çizgi bir örnekten kurulan bir güven aralığıdır. Kesikli çizgi gerçek ortalamadır.])

100 aralıktan 3'ü gerçek değeri ıskaladı, 97'si yakaladı. Her yeni denemede bu sayı biraz değişir ama uzun vadede yaklaşık %95'i yakalar. İşte "%95 güven" budur: *bu yöntemle kurulan aralıkların %95'i gerçek değeri içine alır.* Elinizdeki tek aralığın hangi grupta olduğunu bilemezsiniz.

= Aralığın genişliğini ne belirler?

#rkod(L, "genislik")
#grafik(L, "genislik", [Aynı standart sapma (1,1) için örnek çapına ve güven düzeyine göre aralık genişliği.])

Grafikten iki ders çıkıyor:
+ *Daha emin olmak, daha geniş konuşmaktır.* %99'luk eğri hep üsttedir.
+ *Daha çok veri, daha dar aralık verir.* Ama genişlik $1\/sqrt(n)$ ile azalır: aralığı yarıya indirmek için *dört kat* örnek gerekir. Özellikle n küçükken (3–10) her ek örnek çok değerlidir.

= Varyans için güven aralığı (χ²)

Bazen asıl merak ettiğimiz ortalama değil *tutarlılıktır*. Bir mikropipeti 200 µL'ye ayarlayıp 12 kez ölçtük. Pipet ne kadar tutarlı?

#rkod(L, "varyans")

Formül: $((n-1) S^2) / (chi^2_("büyük")) < sigma^2 < ((n-1) S^2) / (chi^2_("küçük"))$.

#kutu("oku")[
- Örnek varyansı 4,32 µL². Varyans için aralık 2,17 ile 12,46 arasında. Karekökünü alınca standart sapma için aralık: *1,47 ile 3,53 µL*.
- Aralık simetrik değildir: 4,32'nin altına 2,2 birim, üstüne 8,1 birim uzanır. Çünkü χ² dağılımı simetrik değildir. Bu yüzden varyans aralığı "∓" ile yazılamaz.
]

#kutu("dikkat")[
En sık hata, kritik değerlerin yerini karıştırmaktır. *Büyük* χ² değeri *alt* sınırın paydasına gider. Kontrol: alt sınır üst sınırdan küçük çıkmalıdır.
]

= İki bağımsız grup: hangi formül?

İki grubun ortalamalarını karşılaştırırken sırayla üç soru sorun:
+ Gruplar *eşleştirilmiş* mi (aynı kişiler iki kez mi ölçüldü)? → Evetse: eşleştirilmiş t (Bölüm 9).
+ Bağımsızsa varyanslar *eşit* kabul edilebilir mi? → Evetse: birleştirilmiş varyanslı t.
+ Varyanslar belirgin farklıysa → *Welch* yaklaşımı.

== Varyanslar eşit: tümör ve normal dokuda MKI67

MKI67, hücre bölünmesinin bir göstergesidir. 10 normal doku ve 12 tümör örneğinde ifadesini karşılaştırıyoruz.

#rkod(L, "esit-veri")
#grafik(L, "esit-veri", [MKI67 ifadesi tümör dokusunda daha yüksek görünüyor.], genislik: 80%)

#rkod(L, "esit-ga")

#kutu("oku")[
- İlk sayı (0,27), varyansların eşitliği için F testinin p-değeridir. 0,05'ten büyük: "varyanslar eşit" varsayımını sürdürebiliriz. Bu yüzden `var.equal = TRUE` yazdık.
- Aralık *normal − tümör* farkı içindir (R grupları alfabetik sıraya koyar: önce "normal", sonra "tumor"). Aralık −2,40 ile −0,40 arasında; *tamamı negatif* ve sıfırı içermiyor.
]

#kutu("rapor")[
"Tümör dokusunda MKI67 ifadesi normal dokudan %95 güvenle 0,40 ile 2,40 log2 birimi daha yüksektir." Aralığın üç olası durumu: tamamı negatif → birinci grup küçük; tamamı pozitif → birinci grup büyük; *sıfırı içeriyor* → fark gösterilemedi.
]

== Varyanslar farklı: Welch yaklaşımı

Yabanıl tip (WT) ve bir gen nakavt edilmiş (KO) farelerin vücut ağırlıklarını karşılaştırıyoruz.

#rkod(L, "welch")
#grafik(L, "welch", [KO farelerin ağırlıkları çok daha geniş bir aralığa yayılmış.], genislik: 80%)

#kutu("oku")[
- KO grubunun varyansı (17,9) WT'nin (0,27) yaklaşık 67 katı. F testinin p-değeri çok küçük (0,00001): varyanslar eşit değil.
- `t.test()` içinde `var.equal` yazmazsanız R *kendiliğinden* Welch yöntemini kullanır. Çıktıdaki `df = 10.408` tam sayı değil: bu, Welch'in yaklaşık serbestlik derecesidir.
- `95 percent confidence interval: 1.75 7.46` → KO fareler WT'lerden ortalama 1,75 ile 7,46 g daha ağır (KO − WT).
]

#kutu("sezgi")[
Bu örnekte asıl biyolojik haber ortalamada değil, *dağınıklıktadır*: nakavt bazı farelerde ağırlığı hiç etkilemezken bazılarında çok etkilemiş olabilir. Grafiği çizmeden yalnızca ortalamaya bakan biri bunu kaçırır.
]

= Eşleştirilmiş örnekler: aynı hastalar, önce ve sonra

10 hastada bir anti-inflamatuvar tedaviden *önce* ve *sonra* CRP (inflamasyon göstergesi, mg/L) ölçüldü. Aynı kişi iki kez ölçüldüğü için gruplar bağımsız değildir.

#rkod(L, "eslesik")
#grafik(L, "eslesik", [Her çizgi bir hasta. Neredeyse bütün çizgiler aşağı iniyor.], genislik: 80%)

Eşleştirilmiş analizde her hastanın kendi farkı (`fark` sütunu) hesaplanır ve bu farkların ortalaması için tek örnek t aralığı kurulur. Sonuç: CRP, tedaviyle %95 güvenle *5,36 ile 7,84 mg/L* arasında azalmıştır.

== Eşleştirmeyi unutursak ne olur?

#rkod(L, "yanlis")

Aynı veriyle aralık *1,17 ile 12,03* oldu: yaklaşık 4,4 kat daha geniş! Bağımsız gruplar gibi davranınca hastalar arasındaki büyük farklılıklar (bazı hastaların CRP'si zaten 17, bazılarınınki 40) hesaba gürültü olarak girer. Eşleştirme bu gürültüyü ortadan kaldırır: her hasta kendisinin kontrolüdür.

#kutu("dikkat")[
Önce-sonra, sağ göz-sol göz, tümör-aynı hastanın normal dokusu gibi tasarımlarda *mutlaka* `paired = TRUE` kullanın.
]

= Kendin dene

#kutu("dene")[
+ BRCA1 verisi için %90 ve %99 güven aralıklarını `t.test(..., conf.level = 0.90)` ile kurun. Hangisi daha geniş? Neden?
+ qPCR verisinde σ bilinmeseydi (t ile) aralık ne olurdu? Z ile kurduğunuz aralıkla karşılaştırın.
+ Pipet verisinde %99'luk varyans aralığını kurun.
+ MKI67 verisini Welch yöntemiyle de çözün (`var.equal` yazmadan). Sonuç çok değişti mi?
+ CRP verisinde yalnızca `fark` sütununu kullanarak `t.test(crp$fark)` çalıştırın. Eşleştirilmiş testle aynı aralığı verdiğini gösterin.
]

#table(columns: (auto, 1fr), [*Durum*], [*R komutu*],
  [Ortalama, σ biliniyor], [`mean(x) + c(-1, 1) * qnorm(0.975) * sigma / sqrt(n)`],
  [Ortalama, σ bilinmiyor], [`t.test(x)$conf.int`],
  [Varyans], [`(n-1)*var(x) / qchisq(c(0.975, 0.025), n-1)`],
  [İki grup, varyanslar eşit], [`t.test(y ~ grup, var.equal = TRUE)`],
  [İki grup, varyanslar farklı], [`t.test(y ~ grup)` (Welch)],
  [Eşleştirilmiş], [`t.test(once, sonra, paired = TRUE)`],
  [Varyansların eşitliği], [`var.test(y ~ grup)`],
)
