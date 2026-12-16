#import "sablon.typ": *
#show: foy.with(no: "10", baslik: "Tek faktörlü varyans çözümlemesi", bolum: "Bölüm 10 — Tek Faktörlü Varyans Çözümlemesi")
#let L = "lab10"

#kutu("amac")[
- İkiden çok grubun ortalamasını tek bir testle (ANOVA) karşılaştıracaksınız.
- Kareler toplamlarını elle hesaplayıp ANOVA tablosunu kendiniz kuracaksınız.
- Varsayımları (normallik, varyans eşitliği) grafik ve testle kontrol edeceksiniz.
- "Hangi gruplar farklı?" sorusunu Scheffe ve Tukey yöntemleriyle yanıtlayacaksınız.
- Rastgele etki modelinde varyans bileşenlerini hesaplayacaksınız.
]

#kutu("sezgi")[
Dört grubu karşılaştırmak için neden altı ayrı t testi yapmıyoruz? Her test %5 hata payı taşır; altı test yapınca *en az birinde yanlışlıkla* "fark var" deme olasılığı yaklaşık %26'ya çıkar. ANOVA dört grubu *tek bir soruyla* sınar: "Bu ortalamaların hepsi aynı yığından mı geliyor?"
]

= Veri: ilaç dozu ve hücre canlılığı

Bir kanser hücre hattına dört farklı koşul uygulandı: ilaç yok (kontrol), düşük, orta ve yüksek doz. Her koşul 6 kuyuda (plaka gözü) denendi ve 48 saat sonra hücre canlılığı (%) ölçüldü. Soru: Doz, canlılığı etkiliyor mu?

#rkod(L, "veri")

#kutu("dikkat")[
`factor(..., levels = ...)` satırını atlamayın. Atlarsanız R grupları alfabetik sıralar (dusuk, kontrol, orta, yuksek) ve grafikler mantıksız bir sırada çıkar. Faktör, R'ın "bu sütun bir *grup* bilgisidir" diye anladığı veri türüdür.
]

#rkod(L, "ozet")
#rkod(L, "kutu")
#grafik(L, "kutu", [Kesikli çizgi genel ortalamadır (81,1). Doz arttıkça canlılık azalıyor gibi görünüyor.])

= ANOVA'nın mantığı: değişkenliği ikiye ayırmak

Her gözlemin genel ortalamadan sapması iki parçaya ayrılır:

#align(center)[(gözlem − genel ort.) = (grup ort. − genel ort.) + (gözlem − grup ort.)]

- *Gruplar arası* parça: grupların birbirinden ne kadar farklı olduğu (dozun etkisi).
- *Gruplar içi* parça: aynı gruptaki kuyuların birbirinden ne kadar farklı olduğu (rastlantısal gürültü).

Bu parçaların kareleri toplanınca *TKT = GAKT + GIKT* eşitliği elde edilir.

#rkod(L, "kt-elle")

`ave()` her gözlemin yanına kendi grubunun ortalamasını yazar; bu sayede iki parçayı tek satırda hesaplarız. Son sütun (`kontrol`) GAKT + GIKT'nin TKT'ye eşit olduğunu doğruluyor.

= F testi

Kareler toplamları serbestlik derecelerine bölünerek *ortalama kareler* (OK) bulunur. F, bu iki ortalama karenin oranıdır:

$ F = "GAOK" / "GIOK" = ("GAKT" \/ (J - 1)) / ("GIKT" \/ (n - J)) $

#rkod(L, "f-elle")

#kutu("sezgi")[
F'yi bir *sinyal/gürültü* oranı gibi okuyun. Doz hiçbir şey yapmasaydı gruplar arası farklar da gruplar içi gürültü kadar olurdu ve F ≈ 1 çıkardı. Burada F = 26,75: sinyal, gürültünün 27 katı.
]

== Hazır komut: `aov()`

#rkod(L, "aov")

#kutu("oku")[
#table(columns: (auto, 1fr),
  [`Df`], [Serbestlik derecesi: doz için J − 1 = 3, artık (gruplar içi) için n − J = 20],
  [`Sum Sq`], [Kareler toplamı: GAKT = 1941,1 ve GIKT = 483,7],
  [`Mean Sq`], [Ortalama kareler: 647,0 ve 24,2],
  [`F value`], [26,75],
  [`Pr(>F)`], [p-değeri = 3,3 × 10#super[−7]. Yıldızlar (`***`) p < 0,001 demektir.],
)
`Residuals` = artıklar = gruplar içi değişkenlik.
]

#kutu("rapor")[
"İlaç dozunun hücre canlılığı üzerine etkisi anlamlıdır (F(3, 20) = 26,75; p < 0,001)."
]

= Varsayımları kontrol etmek

ANOVA dört varsayıma dayanır: gözlemler bağımsızdır, her grup normal dağılır, grup varyansları eşittir ve (sabit etki modelinde) gruplar araştırmacının özellikle seçtiği gruplardır. İlk varsayım tasarımla sağlanır; normallik ve varyans eşitliğini veriyle kontrol ederiz.

#rkod(L, "varsayim")
#grafik(L, "varsayim", [Solda: noktalar çizgiye yakınsa artıklar normaldir. Sağda: her grubun dikey yayılımı benzerse varyanslar eşittir.], genislik: 100%)

#rkod(L, "varsayim-test")

#kutu("oku")[
Bu iki testte *H#sub[0] bizim istediğimiz durumdur* (normal / eşit varyans). Bu yüzden p > 0,05 iyi haberdir:
- Shapiro-Wilk p = 0,096 → artıkların normal olmadığına dair kanıt yok.
- Bartlett p = 0,55 → varyansların farklı olduğuna dair kanıt yok.
Varsayımlar ciddi biçimde bozulursa Lab 14'teki Kruskal–Wallis testini kullanın.
]

= Hangi gruplar farklı? Çoklu karşılaştırmalar

ANOVA "en az bir grup farklı" der ama hangisi olduğunu söylemez. Bunun için *post hoc* (sonradan) karşılaştırmalar yapılır.

== Scheffe yöntemi (ders notlarındaki yöntem)

R'da Scheffe için hazır bir temel fonksiyon yoktur; formülü küçük bir fonksiyon olarak kendimiz yazıyoruz:

$ (overline(X)_i - overline(X)_j) ∓ sqrt((J-1) F_(α; J-1, n-J)) dot sqrt("GIOK" (1/n_i + 1/n_j)) $

#rkod(L, "scheffe")

#kutu("oku")[
- Kontrol − düşük: fark 4,57; aralık (−4,09; 13,22) *sıfırı içeriyor* → düşük doz kontrolden farklı bulunamadı.
- Kontrol − yüksek: fark 23,65; aralık (14,99; 32,31) *tamamen pozitif* → yüksek doz canlılığı belirgin biçimde düşürüyor.
]

`function(g1, g2) { ... }` kendi fonksiyonunuzu yazmanın yoludur: `g1` ve `g2` adlı iki girdi alır, süslü parantez içindeki hesabı yapar ve son satırdaki değeri geri verir.

== Tukey yöntemi: bütün ikilileri bir kerede

#rkod(L, "tukey")

#kutu("oku")[
Her satır bir ikili karşılaştırmadır. `diff` fark, `lwr`–`upr` güven aralığı, `p adj` çoklu karşılaştırmaya göre düzeltilmiş p-değeridir. Yalnızca *düşük–kontrol* karşılaştırması anlamlı değil (p = 0,40); diğer beş ikili anlamlı. Yani düşük doz etkisiz görünüyor; orta dozdan itibaren canlılık belirgin biçimde düşüyor.
]

#rkod(L, "tukey-grafik")
#grafik(L, "tukey-grafik", [Tukey aralıkları. Sıfır çizgisini kesen tek aralık "dusuk-kontrol". (Grafik başlığı ve eksen adı R tarafından İngilizce yazılır.)], genislik: 85%)

#kutu("ipucu")[
Scheffe en *temkinli* yöntemdir: aralıkları Tukey'den geniştir. Tukey yalnızca ikili karşılaştırmalar için tasarlanmıştır ve bu iş için daha güçlüdür. SPSS'te ikisi de "Post Hoc" menüsünde bulunur.
]

= Rastgele etki modeli

Şimdi farklı bir soru: Bir referans serum örneği (gerçek kolesterol değeri aynı), *çok sayıdaki laboratuvar arasından rastgele seçilen* 5 laboratuvara gönderildi; her laboratuvar 4 kez ölçtü. Burada "Lab A ile Lab B farklı mı?" sorusu ilginç değil; asıl soru: *Laboratuvarlar arasında ne kadar değişkenlik var?*

#rkod(L, "rastgele")

Hesap sabit etki modeliyle aynı. F testi anlamlı (p < 0,001): laboratuvarlar arası bir değişkenlik var. Ama yorum farklıdır: sonuç yalnızca bu 5 laboratuvar için değil, *bütün laboratuvarlar yığını* için geçerlidir.

== Varyans bileşenleri

#rkod(L, "bilesen")

$ hat(sigma)^2_("lab") = ("OK"_("arası") - "OK"_("içi")) / n_0 $

#kutu("oku")[
- Laboratuvarlar arası varyans ≈ 19,3, laboratuvar içi (tekrar) varyansı ≈ 6,2.
- Toplam değişkenliğin yaklaşık *%76'sı* laboratuvarlardan geliyor. Yani aynı serum için farklı sonuçlar almanın asıl sebebi ölçüm tekrarı değil, *hangi laboratuvara gittiğinizdir*. Bu, laboratuvarlar arası standardizasyon gerektiğini gösterir.
]

#table(columns: (auto, 1fr, 1fr), [], [*Sabit etki*], [*Rastgele etki*],
  [Gruplar nasıl seçildi?], [Araştırmacı özellikle seçti (4 doz)], [Büyük bir yığından rastgele (5 lab)],
  [Soru], [Bu grupların ortalamaları farklı mı?], [Gruplar arası varyans sıfırdan büyük mü?],
  [Sonuç neyi kapsar?], [Yalnızca bu grupları], [Bütün yığını],
  [Ek çıktı], [Çoklu karşılaştırmalar], [Varyans bileşenleri],
)

= Kendin dene

#kutu("dene")[
+ Scheffe fonksiyonunu kullanarak orta − düşük ve yüksek − orta farklarının aralıklarını bulun. Tukey sonuçlarıyla karşılaştırın.
+ Hücre verisinde kontrol grubunu çıkarıp yalnızca üç doz için ANOVA yapın.
+ `oneway.test(canlilik ~ doz, data = hucre)` çalıştırın. Bu, varyanslar eşit olmasa da kullanılabilen Welch ANOVA'sıdır. Sonuç değişti mi?
+ Laboratuvar verisinin kutu grafiğini çizin. Hangi laboratuvar ötekilerden ayrışıyor?
]

#table(columns: (auto, 1fr), [*Ne yapmak istiyorum?*], [*R komutu*],
  [Grubu faktöre çevir], [`veri$grup <- factor(veri$grup, levels = c(...))`],
  [Tek faktörlü ANOVA], [`summary(aov(y ~ grup, data = veri))`],
  [Normallik / varyans eşitliği], [`shapiro.test(residuals(model))` / `bartlett.test(y ~ grup)`],
  [Tüm ikili karşılaştırmalar], [`TukeyHSD(model)`],
  [Varyanslar eşit değilse], [`oneway.test(y ~ grup)`],
)
