#import "sablon.typ": *
#show: foy.with(no: "8", baslik: "Ki-kare testleri", bolum: "Bölüm 8 — Ki-Kare Testleri")
#let L = "lab08"

#kutu("amac")[
- Ham veriden çapraz tablo (kontenjans tablosu) oluşturacaksınız.
- Bağımsızlık testini `chisq.test()` ile ve elle yapacaksınız.
- Beklenen frekansları ve "altın kuralı" kontrol edeceksiniz.
- Farkın tablonun *hangi hücresinden* geldiğini artıklarla bulacaksınız.
- İlişkinin gücünü Cramér v ile ölçeceksiniz.
- Bağımsızlık ile homojenlik testinin farkını bir vaka-kontrol örneğinde göreceksiniz.
]

#kutu("sezgi")[
Ki-kare testi iki *nitel* (kategorik) değişken arasında ilişki olup olmadığını sorar. Mantığı tek cümledir: "Hiç ilişki olmasaydı tabloda hangi sayıları görmeyi *beklerdim*, gerçekte hangilerini *gördüm*? Aradaki fark rastlantıyla açıklanabilir mi?"
]

= Veri: 300 klinik bakteri izolatı

Bir hastane laboratuvarında bir yıl içinde rastgele seçilmiş 300 bakteri izolatı var. Her izolat için iki şey kayıtlı: *tür* (E. coli, K. pneumoniae, S. aureus) ve bir antibiyotiğe *direnç durumu* (duyarlı, orta, dirençli). Soru: Direnç durumu türe bağlı mı?

#rkod(L, "veri")

Bu tabloda her satır *bir izolattır*. Ki-kare testine girmeden önce bu satırları saymamız, yani çapraz tablo yapmamız gerekir.

= Çapraz tablo

#rkod(L, "capraz")

`table(satır, sütun)` iki sütunu birlikte sayar. Örneğin 87 izolat hem E. coli hem duyarlı. `addmargins()` satır ve sütun toplamlarını (`Sum`) ekler.

Sayılar türlerin büyüklüğüne bağlı olduğu için (138 E. coli, yalnızca 66 S. aureus) karşılaştırmayı *yüzdelerle* yapmak gerekir:

#rkod(L, "yuzde")
#grafik(L, "yuzde", [Her tür kendi içinde %100. Kırmızı (dirençli) dilim K. pneumoniae'de belirgin büyük.])

`prop.table(tablo, margin = 1)` her *satırı* kendi içinde yüzdeye çevirir (`margin = 2` olsaydı sütunları). Gözle bakınca K. pneumoniae izolatlarının %41,7'si dirençli, E. coli'de bu oran yalnızca %16,7. Ama bu fark rastlantı olabilir mi? Bunu test söyleyecek.

= Bağımsızlık testi

Hipotezler:
- H#sub[0]: Tür ile direnç durumu *bağımsızdır* (ilişki yok).
- H#sub[1]: Tür ile direnç durumu bağımlıdır (ilişki var).

#rkod(L, "test")

#kutu("oku")[
- `X-squared = 22.121` hesaplanan χ² değeridir.
- `df = 4` serbestlik derecesidir: (satır sayısı − 1) × (sütun sayısı − 1) = 2 × 2 = 4.
- `p-value = 0.0001896` yani p ≈ 0,0002. Bu, 0,05'ten çok küçük → H#sub[0] reddedilir.
]

#kutu("rapor")[
"Bakteri türü ile antibiyotik direnç durumu arasında anlamlı bir ilişki bulunmuştur (χ² = 22,12; sd = 4; p < 0,001; Cramér v = 0,19)."
]

= Beklenen frekanslar ve altın kural

#rkod(L, "beklenen")

Beklenen frekans, "hiç ilişki olmasaydı" o hücrede görmeyi beklediğimiz sayıdır. Örneğin E. coli–duyarlı hücresi için: 138 × 154 / 300 = 70,8. Gerçekte 87 gördük; beklenenden 16 fazla.

#kutu("dikkat", baslik: "Altın kural")[
Ki-kare testi, beklenen frekansların *hepsi en az 5* olduğunda güvenilirdir. `all(... >= 5)` bunu tek satırda kontrol eder: `TRUE`. Kural bozulursa R bir uyarı verir (`Chi-squared approximation may be incorrect`). Bu durumda kategorileri birleştirin veya `fisher.test()` kullanın.
]

= Aynı testi elle yapmak

#rkod(L, "elle")

Formül: $chi^2 = sum ("gözlenen" - "beklenen")^2 / "beklenen"$. Elle bulduğumuz 22,121, `chisq.test()` ile aynı. Kritik değer `qchisq(0.95, 4)` = 9,49. 22,12 > 9,49 olduğu için H#sub[0] reddedilir. İki karar yolu her zaman aynı sonucu verir: *|istatistik| > kritik değer* ya da *p < 0,05*.

= Fark nereden geliyor? Artıklar

Test yalnızca "bir yerde fark var" der. *Nerede* olduğunu görmek için standartlaştırılmış artıklara bakarız.

#rkod(L, "artik")

#kutu("oku")[
Kaba kural: |artık| > 2 olan hücreler dikkat çeker. Pozitif değer "beklenenden fazla", negatif değer "beklenenden az" demektir.
- E. coli: duyarlı *fazla* (+3,75), dirençli *az* (−3,72).
- K. pneumoniae: dirençli *fazla* (+3,93), duyarlı *az* (−2,79).
- S. aureus'ta hiçbir hücre 2'yi geçmiyor: bu tür beklenene yakın davranıyor.
Biyolojik yorum: ilişkiyi asıl yaratan K. pneumoniae'nin yüksek direncidir.
]

= İlişki ne kadar güçlü? Cramér v

p-değeri yalnızca "ilişki rastlantı mı?" sorusunu yanıtlar; *ne kadar güçlü* olduğunu söylemez. Çok büyük örneklerde önemsiz ilişkiler bile anlamlı çıkabilir. Bu yüzden bir etki büyüklüğü de raporlanır.

#rkod(L, "cramer")

$v = sqrt(chi^2 \/ (n (k-1)))$; burada k, satır ve sütun sayısından küçük olanıdır. v = 0,19: ilişki *anlamlı ama zayıf-orta* düzeydedir. Kaba yorum: 0,1 zayıf, 0,3 orta, 0,5 ve üstü güçlü.

= Homojenlik testi: vaka-kontrol çalışması

Bir hastalıkla ilişkili olabileceği düşünülen bir SNP'yi (tek nükleotid polimorfizmi) inceliyoruz. Araştırmacı *önceden* 200 hasta ve 200 sağlıklı kontrol seçmiş, her birinin genotipini (AA, AG, GG) belirlemiş.

#rkod(L, "homojenlik")

#kutu("sezgi", baslik: "Bağımsızlık mı, homojenlik mi?")[
Fark hesapta değil, *tasarımdadır*. İzolat örneğinde 300 izolat tek bir yığından rastgele seçildi; tür sayıları kendiliğinden ortaya çıktı → *bağımsızlık*. SNP örneğinde ise grup büyüklükleri (200 + 200) araştırmacı tarafından *önceden sabitlendi* → *homojenlik*: "İki grubun genotip dağılımı aynı mı?" R'daki komut ve hesap ikisinde de aynıdır.
]

#rkod(L, "homojenlik-test")
#grafik(L, "homojenlik-grafik", [GG genotipi hastalarda %27,5, kontrollerde yalnızca %9.])

p-değeri çok küçük (5,4 × 10#super[−7]): hasta ve kontrol gruplarının genotip dağılımı *homojen değildir*. Artıklara göre fark AA ve GG genotiplerinden geliyor: GG hastalarda fazla (+4,79), AA kontrollerde fazla (+4,02). Bu, G alelinin hastalık riskiyle ilişkili olabileceğini düşündürür.

#kutu("dikkat")[
Ki-kare testi *nedensellik* göstermez. "GG genotipi hastalığa yol açar" diyemeyiz; yalnızca "genotip dağılımı gruplar arasında farklıdır" diyebiliriz.
]

= 2 × 2 tablolar ve Yates düzeltmesi

Bir tümörde belirli bir mutasyonun varlığı ile hedefe yönelik bir ilaca yanıt arasındaki ilişkiye bakalım (60 hasta). Veri az olduğunda tabloyu doğrudan `matrix()` ile yazabiliriz.

#rkod(L, "ikiye-iki")

#kutu("oku")[
2 × 2 tablolarda R kendiliğinden *Yates süreklilik düzeltmesi* uygular ve χ² değerini biraz küçültür (8,30 → 6,86). Düzeltme, küçük örneklerde testin aşırı "cesur" olmasını engeller. SPSS bu iki satırı "Pearson Chi-Square" ve "Continuity Correction" olarak verir. İkisinde de p < 0,01: mutasyonu olan hastalar ilaca daha sık yanıt veriyor (18/30'a karşı 7/30).
]

= Kendin dene

#kutu("dene")[
+ İzolat verisinde yalnızca E. coli ve K. pneumoniae'yi alıp (S. aureus'u çıkarıp) testi tekrarlayın. İpucu: `izolat[izolat$tur != "S. aureus", ]`.
+ SNP verisi için Cramér v'yi hesaplayın. İlişki zayıf mı, orta mı?
+ SNP verisinde AG ve GG genotiplerini "G taşıyıcı" olarak birleştirip 2 × 2 tablo kurun ve testi yapın.
+ `fisher.test(yanit)` çalıştırın. p-değeri Yates düzeltmeli sonuca mı, düzeltmesiz sonuca mı daha yakın?
]

#table(columns: (auto, 1fr), [*Ne yapmak istiyorum?*], [*R komutu*],
  [Çapraz tablo], [`table(veri$a, veri$b)`, toplamlarla: `addmargins()`],
  [Satır yüzdeleri], [`prop.table(tablo, 1) * 100`],
  [Ki-kare testi], [`chisq.test(tablo)`],
  [Beklenen frekanslar], [`chisq.test(tablo)$expected`],
  [Standartlaştırılmış artıklar], [`chisq.test(tablo)$stdres`],
  [Cramér v], [`sqrt(X2 / (n * (k - 1)))`],
  [Küçük örnek], [`fisher.test(tablo)`],
)
