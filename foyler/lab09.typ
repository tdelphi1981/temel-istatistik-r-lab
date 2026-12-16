#import "sablon.typ": *
#show: foy.with(no: "9", baslik: "Korelasyon", bolum: "Bölüm 9 — Korelasyon")
#let L = "lab09"

#kutu("amac")[
- İki sayısal değişken arasındaki ilişkiyi önce *grafikle*, sonra *sayıyla* (r) göreceksiniz.
- Kovaryanstan korelasyona elle geçeceksiniz.
- H#sub[0]: ρ = 0 testini `cor.test()` ile ve elle yapacaksınız.
- Fisher dönüşümüyle ρ için güven aralığı kuracak, ρ = 0,80 gibi bir değeri sınayacaksınız.
- İki ve daha çok korelasyonun eşit olup olmadığını test edeceksiniz.
- r'nin sizi yanıltabileceği iki durumu göreceksiniz.
]

#kutu("sezgi")[
Korelasyon katsayısı r, iki değişkenin *birlikte ne kadar düzgün bir doğru boyunca hareket ettiğini* ölçer. −1 ile +1 arasındadır. +1: biri artınca öteki de kusursuz bir doğru boyunca artar. −1: biri artınca öteki kusursuz bir doğru boyunca azalır. 0: doğrusal bir ilişki yok.
]

= Veri: bir transkripsiyon faktörü ve üç gen

40 doku örneğinde (20 karaciğer, 20 böbrek) dört genin ifadesi ölçülmüş (log2):
- *TF*: bir transkripsiyon faktörü (diğer genleri açıp kapatan bir protein).
- *HEDEF*: TF'nin *açtığı* bir gen. TF arttıkça artması beklenir.
- *BASKI*: TF'nin *kıstığı* bir gen. TF arttıkça azalması beklenir.
- *ILGISIZ*: TF ile hiçbir ilişkisi olmayan bir gen.

#rkod(L, "veri")

= Her zaman önce grafik

#rkod(L, "serpme")
#grafik(L, "serpme", [Üç farklı ilişki: TF ile HEDEF birlikte artıyor, TF ile BASKI zıt yönde hareket ediyor, ILGISIZ'de belirgin bir desen yok.], genislik: 100%)

`par(mfrow = c(1, 3))` grafik penceresini 1 satır, 3 sütuna böler; böylece üç grafik yan yana çizilir.

= Korelasyon katsayısı r

#rkod(L, "r")

#kutu("oku")[
- TF–HEDEF: r = 0,87 → güçlü pozitif ilişki.
- TF–BASKI: r = −0,75 → güçlü negatif ilişki.
- TF–ILGISIZ: r = 0,12 → sıfıra yakın, ilişki yok denecek kadar zayıf.
Korelasyon matrisinde köşegen hep 1'dir (her gen kendisiyle tam ilişkilidir) ve matris simetriktir.
]

== Elle: kovaryanstan korelasyona

Kovaryans, iki değişkenin ortalamalarından *birlikte* ne kadar saptığını ölçer. Ama birimi vardır ve büyüklüğü ölçeğe bağlıdır. Korelasyon, kovaryansı iki standart sapmaya bölerek bu birimden kurtulur:

$ r = "Kov"(X, Y) / (S_X S_Y) $

#rkod(L, "elle")

= r sıfırdan farklı mı? (H#sub[0]: ρ = 0)

r örnekten hesaplanır; yığındaki gerçek korelasyonu *ρ* (rho) ile gösteririz. Küçük bir örnekte rastlantıyla sıfırdan farklı bir r görebiliriz. Test bunu sorar.

#rkod(L, "test")

#kutu("oku")[
- `t = 10.993, df = 38` → test istatistiği; sd = n − 2 = 38.
- `p-value = 2.304e-13` → 2,3 × 10#super[−13], yani neredeyse sıfır. H#sub[0] reddedilir: TF ile HEDEF arasında gerçek bir ilişki var.
- `95 percent confidence interval: 0.770 0.931` → ρ için %95 güven aralığı.
- `cor 0.872` → örnek korelasyonu r.
]

Elle: $t = r sqrt(n-2) \/ sqrt(1-r^2)$.

#rkod(L, "test-elle")

== Tek yanlı test

"TF arttıkça BASKI *azalır*" iddiası bir yön içeriyor. Bu durumda tek yanlı test yapılır: H#sub[1]: ρ < 0.

#rkod(L, "tek-yanli")

`alternative = "less"` sol kuyruk, `"greater"` sağ kuyruk demektir. p ≈ 9 × 10#super[−9]: iddia güçlü biçimde destekleniyor.

= Fisher dönüşümü

r'nin dağılımı, ρ sıfırdan uzaklaştıkça çarpıklaşır (r, 1'i geçemez). Fisher, r'yi normal dağılan bir değere dönüştürmenin yolunu bulmuştur:

$ Z_r = 1/2 ln((1 + r) / (1 - r)) quad "standart hatası" quad 1 / sqrt(n - 3) $

R'da bu dönüşüm `atanh(r)`, geri dönüşüm `tanh()` fonksiyonudur.

== ρ için güven aralığı

#rkod(L, "fisher")

Sonuç (0,770; 0,931), `cor.test()` çıktısındaki aralıkla birebir aynı: `cor.test()` de arka planda Fisher dönüşümünü kullanır. Aralık r = 0,872'nin etrafında *simetrik değildir*; çünkü üst tarafta 1 sınırı vardır.

== ρ belirli bir değere eşit mi? (H#sub[0]: ρ = 0,80)

Önceki bir çalışmada bu iki gen arasında ρ = 0,80 bulunmuş olsun. Bizim verimiz "korelasyon 0,80'den büyüktür" diyebilir mi? Bu soruyu `cor.test()` yanıtlayamaz (o yalnızca ρ = 0'ı sınar); Fisher dönüşümüyle elle yaparız.

#rkod(L, "rho0")

z = 1,48 ve p = 0,069 > 0,05. r = 0,87, 0,80'den büyük olsa da bu fark rastlantıyla açıklanabilir: ρ'nun 0,80'den büyük olduğu gösterilemedi.

= İki korelasyon eşit mi?

TF–HEDEF ilişkisi karaciğerde ve böbrekte aynı güçte mi?

#rkod(L, "iki-r")

$ Z = (Z_(r_1) - Z_(r_2)) / sqrt(1\/(n_1 - 3) + 1\/(n_2 - 3)) $

Karaciğerde r = 0,86, böbrekte r = 0,88. p = 0,74: iki doku arasında fark yok; düzenleme iki dokuda da benzer güçte.

= İkiden çok korelasyon eşit mi? (χ² testi)

Dört farklı hücre hattında (HeLa, HEK293, MCF7, A549) aynı iki genin korelasyonunu hesapladık. Hepsi aynı mı?

#rkod(L, "cok-r")

#kutu("oku")[
- `split()` veriyi hatlara böler; her hat için n ve r hesaplanıp bir tabloda toplanır.
- Test istatistiği: $chi^2 = sum (n_i - 3) Z_i^2 - (sum (n_i - 3) Z_i)^2 \/ sum (n_i - 3)$, sd = C − 1 = 3.
- r değerleri 0,34 ile 0,70 arasında değişiyor; ama χ² = 2,51, p = 0,47. Örnekler küçük olduğu için bu farklar rastlantıyla açıklanabilir.
]

#kutu("dikkat")[
"Korelasyonlar eşittir" demeyin; doğrusu "korelasyonların farklı olduğu *gösterilemedi*" olur. Bu veride gerçek ρ'ları biz farklı seçtik (veri sentetik), ama hat başına 12–20 örnek bu farkı yakalamaya yetmedi. Küçük örnek = düşük güç.
]

= r'nin sizi yanıltabileceği iki durum

#rkod(L, "tuzak")
#grafik(L, "tuzak", [Solda: tek bir aykırı örnek, aslında ilişkisiz (hatta hafif negatif) iki geni güçlü pozitif ilişkili gösteriyor. Sağda: kusursuz ama eğri bir ilişki, r = 0 veriyor.], genislik: 100%)

#kutu("dikkat")[
+ *r yalnızca doğrusal ilişkiyi ölçer.* Sağdaki grafikte stres yanıtı sıcaklık sapmasına tamamen bağlı, ama ilişki U biçiminde olduğu için r = 0.
+ *Tek bir aykırı değer r'yi altüst edebilir.* Gen ifadesi verilerinde kontamine bir örnek veya bir ölçüm hatası sıkça görülür.
+ *Korelasyon nedensellik değildir.* İki gen aynı üçüncü bir etkene (ör. hücre döngüsü) bağlı olduğu için de birlikte hareket edebilir.
Çözüm: *önce grafik çizin*. Aykırı değer varsa sıra korelasyonunu (Spearman, Lab 14) da deneyin.
]

= Kendin dene

#kutu("dene")[
+ TF–BASKI korelasyonu için %99 güven aralığını `cor.test(..., conf.level = 0.99)` ile bulun, sonra Fisher dönüşümüyle elle doğrulayın.
+ H#sub[0]: ρ = 0,90'ı TF–HEDEF için iki yanlı sınayın.
+ TF–BASKI korelasyonu karaciğer ve böbrekte farklı mı?
+ `tuzak` örneğinde `cor(a2, b2, method = "spearman")` hesaplayın. Aykırı değerden ne kadar etkilendi?
]

#table(columns: (auto, 1fr), [*Ne yapmak istiyorum?*], [*R komutu*],
  [Korelasyon], [`cor(x, y)`; matris: `cor(tablo)`],
  [H#sub[0]: ρ = 0 testi + güven aralığı], [`cor.test(x, y)`],
  [Tek yanlı test], [`cor.test(x, y, alternative = "less")`],
  [Fisher dönüşümü / geri], [`atanh(r)` / `tanh(z)`],
  [H#sub[0]: ρ = ρ#sub[0]], [`(atanh(r) - atanh(rho0)) * sqrt(n - 3)`],
)
