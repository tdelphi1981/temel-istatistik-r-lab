#import "sablon.typ": *
#show: foy.with(no: "13", baslik: "Çoklu regresyon", bolum: "Bölüm 13 — Çoklu Regresyon")
#let L = "lab13"

#kutu("amac")[
- Birden çok bağımsız değişkenle bir gen ifadesini açıklayacaksınız.
- Modelin bütün olarak anlamlılığını (F) ve her katsayıyı tek tek (t) sınayacaksınız.
- Katsayıları matrislerle hesaplayacaksınız.
- Çoklu korelasyon, kısım ve kısmi korelasyonu hesaplayıp yorumlayacaksınız.
- Zaman içinde toplanan verilerde otokorelasyonu Durbin–Watson ile sınayacaksınız.
]

#kutu("sezgi")[
Bir genin ifadesini tek bir etken belirlemez. Bir transkripsiyon faktörü geni *açar*, promotör bölgesindeki DNA metilasyonu geni *susturur*. Çoklu regresyon her etkenin *diğerleri sabit tutulduğunda* ne kadar katkı yaptığını ayırmaya çalışır.
]

= Veri: hedef genin ifadesini ne belirliyor?

45 tümör örneğinde dört şey ölçüldü:
- *HEDEF*: incelediğimiz genin ifadesi (log2) → bağımlı değişken Y.
- *TF*: geni açan transkripsiyon faktörünün ifadesi → X#sub[1].
- *metilasyon*: hedef genin promotöründeki metilasyon yüzdesi → X#sub[2].
- *yas*: hastanın yaşı → X#sub[3]. (Gerçekte ifadeyle ilgisi yok; "gereksiz" bir değişken eklenince ne olduğunu görmek için koyduk.)

#rkod(L, "veri")
#rkod(L, "matris-grafik")
#grafik(L, "matris-grafik", [Serpme matrisi: her kutu iki değişkenin serpme diyagramıdır. HEDEF satırına bakın: TF ile pozitif, metilasyon ile negatif ilişki, yaş ile ilişki yok.], genislik: 80%)

#rkod(L, "kor")

TF ile metilasyon arasında da bir ilişki var (r = −0,43). Bu, ikisinin etkisini birbirinden ayırmayı zorlaştırır; çoklu regresyon tam da bunun için vardır.

= Modeli kurmak

`lm()` formülüne değişkenleri `+` ile ekleriz:

#rkod(L, "model")

#kutu("oku", baslik: "Katsayılar: 'diğerleri sabitken'")[
#table(columns: (auto, auto, 1fr),
  [*Değişken*], [*b ve p*], [*Yorum*],
  [`TF`], [0,865; p < 0,001], [Metilasyon ve yaş sabitken, TF ifadesi 1 birim artınca hedef genin ifadesi ortalama 0,86 birim artar.],
  [`metilasyon`], [−0,043; p < 0,001], [TF ve yaş sabitken, metilasyon 10 puan artınca ifade ortalama 0,43 birim azalır.],
  [`yas`], [−0,002; p = 0,75], [Yaşın anlamlı bir katkısı yok.],
)
]

#kutu("oku", baslik: "Modelin bütünü")[
- `F-statistic: 93.95 on 3 and 41 DF, p-value: < 2.2e-16` → H#sub[0]: β#sub[1] = β#sub[2] = β#sub[3] = 0 reddedilir. Model bir bütün olarak anlamlıdır.
- `Multiple R-squared: 0.873` → ifadedeki değişkenliğin %87,3'ü üç değişkenle açıklanıyor.
- `Adjusted R-squared: 0.8637` → modele eklenen her değişken R²'yi az da olsa artırır, işe yaramasa bile. Düzeltilmiş R² bu şişmeyi cezalandırır. Modelleri karşılaştırırken bunu kullanın.
]

#rkod(L, "confint")

Yaşın güven aralığı (−0,013; 0,010) sıfırı içeriyor; TF ve metilasyonunkiler içermiyor.

= Matrislerle çözüm

Lab 12'deki formül hiç değişmeden çalışır; X matrisine yalnızca yeni sütunlar eklenir:

#rkod(L, "matris")

= Çoklu korelasyon katsayısı R

#rkod(L, "R")

Çoklu korelasyon katsayısı R = √R² = 0,934. Bu, Y ile modelin kestirdiği değerler arasındaki basit korelasyona eşittir (`kontrol` sütunu).

= Hangi değişken daha önemli? Standartlaştırılmış katsayılar

TF log2 birimiyle, metilasyon yüzdeyle ölçülüyor; ham katsayıları (0,865 ve −0,043) karşılaştırmak elma ile armudu karşılaştırmaktır. Bütün değişkenleri standartlaştırırsak (ortalama 0, standart sapma 1) katsayılar karşılaştırılabilir olur. SPSS bunları *Beta* sütununda verir.

#rkod(L, "beta")

TF'nin Beta'sı (0,61), metilasyonunkinden (−0,49) biraz büyük: TF'deki 1 standart sapmalık değişim, metilasyondaki 1 standart sapmalık değişimden daha büyük etki yaratıyor. Yaşın Beta'sı sıfıra yakın.

= Bir değişkenin net katkısı: kısım ve kısmi korelasyon

Metilasyon ile HEDEF arasındaki basit korelasyon −0,76. Ama bu ilişkinin bir kısmı, metilasyonun TF ile ilişkili olmasından kaynaklanıyor olabilir. Metilasyonun *net* katkısını iki yolla ölçeriz:

#rkod(L, "kisim-kismi")

#kutu("sezgi")[
- *Arındırmak*: metilasyonu TF ve yaşla açıklayan bir regresyon kurup *artıklarını* almak. Artık, metilasyonun TF ve yaşla açıklanamayan, "kendine ait" kısmıdır.
- *Kısım korelasyon* (−0,44): HEDEF'in *kendisi* ile arındırılmış metilasyon arasındaki korelasyon. Karesi (0,19), metilasyonun modele *tek başına* kattığı R² artışıdır.
- *Kısmi korelasyon* (−0,78): *İkisi de* TF ve yaştan arındırıldıktan sonra kalan korelasyon. "TF ve yaşı aynı olan hastalar arasında metilasyon ile ifade ne kadar ilişkili?"
]

Kısmi korelasyon (−0,78) basit korelasyondan (−0,76) biraz bile büyük: TF'nin etkisi ayıklanınca metilasyonun susturucu etkisi daha net görünüyor.

= Gereksiz değişken: model karşılaştırması

Yaş modele bir şey katıyor mu? Yaşlı ve yaşsız iki modeli F testiyle karşılaştıralım:

#rkod(L, "karsilastir")

p = 0,75: yaş eklemek modeli anlamlı biçimde iyileştirmiyor. Daha sade model (TF + metilasyon) tercih edilir.

#rkod(L, "kestir")

TF ifadesi 8 ve metilasyonu %20 olan yeni bir hasta için hedef gen ifadesi 8,37 olarak kestiriliyor; %95 kestirim aralığı (7,25; 9,49).

= Otokorelasyon ve Durbin–Watson testi

Regresyon, hataların *birbirinden bağımsız* olduğunu varsayar. Zaman içinde sırayla toplanan verilerde bu varsayım sıkça bozulur: bir saatteki ölçüm yüksek çıktıysa bir sonraki de yüksek çıkma eğilimindedir.

Örnek: bir biyoreaktörde 30 saat boyunca her saat biyokütle, sıcaklık ve glukoz ölçüldü.

#rkod(L, "dw-veri")
#rkod(L, "dw-grafik")
#grafik(L, "dw-grafik", [Artıklar zaman sırasıyla. Uzun "tepeler" ve "çukurlar" var: pozitif artıkları pozitif, negatifleri negatif izliyor.])

#kutu("sezgi")[
Hatalar bağımsız olsaydı artıklar sıfırın etrafında rastgele zıplardı. Burada ise art arda gelen artıklar birbirine benziyor (saat 5–8 hep yukarıda, 19–22 hep aşağıda). Buna *pozitif otokorelasyon* denir.
]

== Durbin–Watson istatistiği

$ d = (sum_(t=2)^n (e_t - e_(t-1))^2) / (sum_(t=1)^n e_t^2) $

#rkod(L, "dw")

`diff(e)` art arda gelen artıkların farkını alır. d ≈ 2(1 − r) bağıntısı vardır; burada r, bir artığın bir öncekiyle korelasyonudur (0,38).

#kutu("oku", baslik: "d nasıl yorumlanır?")[
- d ≈ 2 → otokorelasyon yok.
- d < 2'ye doğru küçüldükçe (0'a yaklaştıkça) → pozitif otokorelasyon.
- d > 2'den büyüdükçe (4'e yaklaştıkça) → negatif otokorelasyon.
Kesin karar için tablo (d#sub[L], d#sub[U]) gerekir. n = 30, k = 2 için %5 düzeyinde yaklaşık d#sub[L] = 1,28, d#sub[U] = 1,57. d = 1,17 < d#sub[L] olduğu için pozitif otokorelasyon vardır.
]

== Hazır test

#rkod(L, "dw-paket")

`lmtest` paketi tabloya bakmadan p-değerini verir: p = 0,002 → pozitif otokorelasyon anlamlı.

#kutu("dikkat")[
Otokorelasyon varken `summary()` çıktısındaki standart hatalar *olduğundan küçük*, p-değerleri *olduğundan iyimser* çıkar. Zaman serisi verilerinde (büyüme eğrileri, zaman içinde gen ifadesi, hasta izlem verileri) DW testini mutlaka yapın.
]

#kutu("ipucu", baslik: "Paket kurmak")[
`lmtest`, R ile birlikte gelmeyen bir *pakettir*. Bir kez `install.packages("lmtest")` ile kurulur; sonra her oturumda `library(lmtest)` ile yüklenir. Kurulum internet bağlantısı ister.
]

= Kendin dene

#kutu("dene")[
+ Yalnızca TF ile basit regresyon kurun. R² ne kadar? TF + metilasyon modelinin R²'si ile karşılaştırın: metilasyon ne kadar ekledi?
+ TF'nin kısım ve kısmi korelasyonunu (metilasyon ve yaştan arındırarak) hesaplayın.
+ Kısım korelasyonun karesinin, "metilasyonlu model R² − metilasyonsuz model R²" farkına eşit olduğunu gösterin.
+ Biyoreaktör modelinde yalnızca sıcaklığı kullanın. DW istatistiği değişti mi?
]

#table(columns: (auto, 1fr), [*Ne yapmak istiyorum?*], [*R komutu*],
  [Çoklu regresyon], [`lm(y ~ x1 + x2 + x3, data = veri)`],
  [Standartlaştırılmış katsayılar], [`lm(y ~ ..., data = as.data.frame(scale(veri)))`],
  [İki modeli karşılaştır], [`anova(kucuk_model, buyuk_model)`],
  [Bir değişkeni arındır], [`residuals(lm(x2 ~ x1 + x3))`],
  [Durbin–Watson], [`sum(diff(e)^2) / sum(e^2)` veya `lmtest::dwtest(model)`],
)
