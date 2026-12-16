#import "sablon.typ": *
#show: foy.with(no: "12", baslik: "Basit doğrusal regresyon", bolum: "Bölüm 12 — Basit Doğrusal Regresyon")
#let L = "lab12"

#kutu("amac")[
- Bir laboratuvar standart eğrisini (Bradford) regresyonla kuracaksınız.
- En küçük kareler katsayılarını elle, `lm()` ile ve matrislerle bulacaksınız.
- `summary()` çıktısının her satırını okuyabileceksiniz: katsayılar, t testleri, R², F testi.
- Güven aralığı ile kestirim aralığının farkını grafikte göreceksiniz.
- Artık çözümlemesi yapacak ve zaman serisinde trend kuracaksınız.
]

#kutu("sezgi", baslik: "Korelasyondan regresyona")[
Korelasyon "iki değişken birlikte hareket ediyor mu?" sorusunu yanıtlar. Regresyon bir adım öteye gider: "X *bir birim* artınca Y *ne kadar* değişir?" ve "X'i bildiğimde Y'yi ne kadar iyi tahmin edebilirim?" Regresyon bir *modeldir*: $Y = β_0 + β_1 X + ε$.
]

= Veri: Bradford protein standart eğrisi

Bradford yöntemi, bir örnekteki protein miktarını renk değişiminden ölçer: protein arttıkça 595 nm'deki absorbans artar. Bilinmeyen bir örneği ölçmeden önce, derişimi *bilinen* standart örneklerle (BSA) bir eğri kurulur. Burada 8 derişim, her biri 2 tekrar ölçülmüş.

#rkod(L, "veri")

Bu örnekte *bağımsız değişken* (X) derişim, *bağımlı değişken* (Y) absorbanstır. X'i biz ayarladık; Y onun sonucunda ölçüldü.

= Önce serpme diyagramı

#rkod(L, "serpme")
#grafik(L, "serpme", [Noktalar aşağı yukarı bir doğru üzerinde: doğrusal model uygun görünüyor.])

#kutu("dikkat")[
Regresyon kurmadan önce *mutlaka* serpme diyagramı çizin. Noktalar eğri bir yol izliyorsa (Bradford'da çok yüksek derişimlerde doygunluk olur) doğrusal model yanlış sonuç verir.
]

= En küçük kareler: katsayıları elle bulmak

Veriye "en iyi uyan" doğru, noktaların doğruya olan *dikey* uzaklıklarının karelerinin toplamını en küçük yapan doğrudur. Bu ölçütten şu formüller çıkar:

$ b_1 = (sum (X_i - overline(X))(Y_i - overline(Y))) / (sum (X_i - overline(X))^2) quad quad b_0 = overline(Y) - b_1 overline(X) $

#rkod(L, "elle")

= `lm()` ile model kurmak

`lm()` "linear model" (doğrusal model) demektir. Formülü `Y ~ X` biçiminde yazarız: "Y'yi X ile açıkla".

#rkod(L, "lm")

#kutu("oku", baslik: "Katsayıları yorumlamak")[
- *b#sub[1] = 0,001114 (eğim)*: Protein derişimi 1 µg/mL arttığında absorbans ortalama 0,001114 birim artar. Daha anlaşılır ölçekte: 100 µg/mL artış → absorbansta 0,111 artış.
- *b#sub[0] = 0,054 (kesişim)*: Protein hiç yokken (derişim = 0) beklenen absorbans. Bu, boyanın ve küvetin kendi absorbansıdır (*kör* değeri).
Kestirilen doğru: *Absorbans = 0,054 + 0,001114 × Derişim*.
]

= `summary()` çıktısını satır satır okumak

#rkod(L, "ozet")

#kutu("oku")[
#table(columns: (auto, 1fr),
  [`Residuals`], [Artıkların (gözlenen − kestirilen) beş sayılık özeti. Ortanca sıfıra yakın, uçlar simetrik olmalı.],
  [`Estimate`], [Katsayılar: b#sub[0] = 0,054 ve b#sub[1] = 0,001114 (`1.114e-03` = 1,114 × 10#super[−3]).],
  [`Std. Error`], [Katsayıların standart hataları.],
  [`t value`, `Pr(>|t|)`], [H#sub[0]: β = 0 testi. Eğim için t = 39,4 ve p ≈ 10#super[−15]: derişim absorbansı kesinlikle etkiliyor.],
  [`Residual standard error`], [Noktaların doğrudan ortalama sapması: 0,026 absorbans birimi.],
  [`Multiple R-squared`], [R² = 0,991. Absorbanstaki değişkenliğin %99,1'i derişimle açıklanıyor.],
  [`F-statistic`], [Modelin bütün olarak anlamlılığı. Basit regresyonda F = t² (1553 = 39,4²).],
)
]

= Belirleme katsayısı R²

$ R^2 = 1 - "AKT" / "TKT" $

AKT, modelin açıklayamadığı (artık) kareler toplamı; TKT, Y'deki toplam değişkenliktir.

#rkod(L, "r2")

Basit regresyonda R², korelasyon katsayısının karesine eşittir (r² = 0,991, yani r = 0,996).

= Katsayılar için güven aralığı ve ANOVA tablosu

#rkod(L, "confint")

Eğim için %95 güven aralığı (0,001054; 0,001175) sıfırı içermiyor: t testiyle aynı karar.

#rkod(L, "anova")

Regresyon ANOVA tablosu, Y'deki değişkenliği "modelin açıkladığı" (1,043) ve "açıklanamayan" (0,0094) olarak ikiye ayırır. Lab 10'daki mantığın aynısı.

= Kestirim: bilinmeyen örnekler

#rkod(L, "tahmin")

#kutu("sezgi", baslik: "İki farklı aralık, iki farklı soru")[
- *Güven aralığı* (`confidence`): "Derişimi 350 olan *bütün* örneklerin *ortalama* absorbansı ne?" → (0,430; 0,458). Dar.
- *Kestirim aralığı* (`prediction`): "Derişimi 350 olan *tek bir* yeni örneği ölçersem ne okurum?" → (0,387; 0,501). Geniş, çünkü tek bir ölçümün kendi rastlantısal hatası da işin içinde.
]

Laboratuvarda asıl ihtiyaç tersidir: absorbansı ölçtük, derişimi bilmek istiyoruz. Denklemi X için çözeriz: $X = (Y - b_0) \/ b_1$.

#rkod(L, "ters")

Absorbansı 0,52 okunan örneğin protein derişimi yaklaşık *418 µg/mL*'dir.

#rkod(L, "bant")
#grafik(L, "bant", [Koyu bant: ortalama için güven bandı. Açık bant: tek ölçüm için kestirim bandı. Bantlar, X'in ortalamasından (350) uzaklaştıkça genişler.])

#kutu("dikkat")[
Standart eğrinin *dışına* kestirim yapmayın (dışdeğerleme). Eğriyi 0–700 µg/mL ile kurdunuz; absorbansı 1,5 olan bir örnek için çıkacak sayıya güvenemezsiniz. Böyle bir örneği seyreltip yeniden ölçün.
]

= Varsayımlar ve artık çözümlemesi

Regresyon modeli, hataların (1) ortalamasının sıfır, (2) varyansının sabit, (3) normal dağılımlı ve (4) birbirinden bağımsız olduğunu varsayar. Bunu artıklara bakarak kontrol ederiz.

#rkod(L, "artik")
#grafik(L, "artik", [Solda artıklar rastgele dağılmış, belirgin bir desen yok. Sağda noktalar çizgiye yakın: normallik makul.], genislik: 100%)

#kutu("ipucu")[
Sol grafikte görmek *istemediğiniz* desenler: (a) huni biçimi (varyans X ile artıyor), (b) U ya da ters U biçimi (ilişki aslında eğri). `plot(model)` komutu R'ın dört hazır tanı grafiğini çizer.
]

= Matrislerle regresyon

Ders notlarındaki matris gösterimi: $bold(b) = (bold(X)^T bold(X))^(-1) bold(X)^T bold(y)$. X matrisinin ilk sütunu 1'lerden oluşur (kesişim için).

#rkod(L, "matris")

R'da `%*%` matris çarpımı, `t()` devrik (transpoz), `solve()` ters matris demektir. Sonuç, `lm()` ile bulduğumuz katsayıların aynısıdır. Bu gösterim Lab 13'te çoklu regresyona hiçbir değişiklik yapmadan genişler.

= Trend: zaman serisinde regresyon

Bir hastanede 2012–2025 arasında her yıl saptanan karbapenem dirençli izolat sayısı. Zamanı X olarak kullanırız. Hesabı kolaylaştırmak için yılı 0, 1, 2, … diye kodlarız (2012 = 0).

#rkod(L, "trend")
#grafik(L, "trend", [Turuncu çizgi doğrusal trend.])

#kutu("oku")[
- Eğim 3,43: dirençli izolat sayısı her yıl ortalama *3,4 adet* artıyor.
- Kesişim 15,6: 2012 yılı (t = 0) için trendin verdiği değer.
- 2026 için kestirim 63,7; %95 kestirim aralığı (57,4; 69,9). Trendin aynı biçimde süreceği varsayımına dayanır.
]

= Kendin dene

#kutu("dene")[
+ Absorbansı 0,30 ve 0,75 ölçülen iki örneğin derişimini bulun.
+ 0 derişimli (kör) ölçümleri çıkarıp modeli yeniden kurun. Eğim değişti mi?
+ Derişimi 650 µg/mL olan bir örnek için güven ve kestirim aralıklarını bulun. 350 için bulduklarınızdan daha mı geniş? Neden?
+ Trend verisinde zamanı "ortası sıfır" olacak biçimde kodlayın (`trend$yil - mean(trend$yil)`). Kesişim neye eşit oldu?
]

#table(columns: (auto, 1fr), [*Ne yapmak istiyorum?*], [*R komutu*],
  [Model kur], [`model <- lm(y ~ x, data = veri)`],
  [Tam özet], [`summary(model)`],
  [Katsayılar / güven aralıkları], [`coef(model)` / `confint(model)`],
  [Regresyon ANOVA tablosu], [`anova(model)`],
  [Kestirim], [`predict(model, yeni, interval = "confidence")` veya `"prediction"`],
  [Artıklar / kestirilen değerler], [`residuals(model)` / `fitted(model)`],
  [Doğruyu grafiğe ekle], [`abline(model)`],
)
