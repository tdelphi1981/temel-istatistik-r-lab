#import "sablon.typ": *
#show: foy.with(no: "14", baslik: "Parametrik olmayan testler", bolum: "Bölüm 14 — Parametrik Olmayan Testler")
#let L = "lab14"

#kutu("amac")[
- Verinin normal dağılmadığını grafikle ve testle fark edeceksiniz.
- Tek örnek için işaret testi ve Wilcoxon işaretli sıra testini yapacaksınız.
- İki bağımsız grup için Mann–Whitney U, ikiden çok grup için Kruskal–Wallis testini yapacaksınız.
- Sıralı veriler için Spearman sıra korelasyonunu hesaplayacaksınız.
- Her testin "sıra sayıları" mantığını elle de göreceksiniz.
]

#kutu("sezgi", baslik: "Tek hile: ölçümün yerine sırasını koy")[
t testi, ANOVA ve Pearson korelasyonu verinin normal dağıldığını varsayar. Biyolojik verilerde bu varsayım sık bozulur: sitokin düzeyleri, okuma sayıları, bakteri bollukları genellikle *sağa çarpıktır* (çoğu değer küçük, birkaç değer çok büyük). Parametrik olmayan testler ölçümlerin kendisi yerine *sıralarını* (1., 2., 3., …) kullanır. 48 de olsa 4800 de olsa en büyük değer yalnızca "en büyük" olarak sayılır; aykırı değerler testi yönetemez.
]

#table(columns: (1fr, 1fr, auto), [*Parametrik test*], [*Parametrik olmayan karşılığı*], [*R komutu*],
  [Tek örnek t testi], [İşaret testi, Wilcoxon işaretli sıra], [`binom.test()`, `wilcox.test(x, mu = )`],
  [Eşleştirilmiş t testi], [Wilcoxon işaretli sıra], [`wilcox.test(x, y, paired = TRUE)`],
  [İki bağımsız grup t testi], [Mann–Whitney U], [`wilcox.test(y ~ grup)`],
  [Tek faktörlü ANOVA], [Kruskal–Wallis], [`kruskal.test(y ~ grup)`],
  [Pearson korelasyonu], [Spearman sıra korelasyonu], [`cor.test(x, y, method = "spearman")`],
)

= Veri: hastalarda IL-6 düzeyi

IL-6, inflamasyonda yükselen bir sitokindir. 12 hastada serum IL-6 düzeyi (pg/mL) ölçüldü. Sağlıklı kişilerde ortanca değer 4 pg/mL kabul ediliyor. Soru: Bu hastaların IL-6 düzeyi sağlıklılardan yüksek mi?

#rkod(L, "veri")
#rkod(L, "dagilim")
#grafik(L, "dagilim", [Solda: değerlerin çoğu 3–18 arasında, bir hasta 48. Ortalama (kesikli kırmızı), o tek değer yüzünden ortancanın (siyah) sağına kaymış. Sağda: noktalar çizgiden belirgin sapıyor.], genislik: 100%)

#rkod(L, "normallik")

Shapiro-Wilk p = 0,0004 < 0,05: veri normal dağılmıyor. Ortalama (11,5), ortancadan (6,9) çok büyük; tek bir hasta (48 pg/mL) ortalamayı yukarı çekiyor. Bu durumda *ortalama* yerine *ortanca* hakkında konuşmak daha anlamlıdır.

= İşaret testi

En basit fikir: her hastanın değeri 4'ten büyükse "+", küçükse "−" yazalım. H#sub[0] doğruysa (ortanca gerçekten 4 ise) "+" ve "−" yazı-tura gibi yarı yarıya çıkmalı.

#rkod(L, "isaret")

#kutu("oku")[
- Bir hastanın değeri tam 4,0: fark sıfır, bu hasta işlem dışı kaldı → n = 11.
- 9 artı, 2 eksi. Yazı-turada 11 atışta 9 veya daha fazla yazı (ya da 2 veya daha az) gelme olasılığı p = 0,065.
- p > 0,05: işaret testi farkı *gösteremedi*.
`binom.test(başarı, deneme, p = 0.5)` bu "yazı-tura" olasılığını hesaplar.
]

= Wilcoxon işaretli sıra testi

İşaret testi yalnızca yöne bakar; farkın *büyüklüğünü* atar (4,8 de 48 de sadece "+" sayılır). Wilcoxon testi büyüklüğü de sıralar aracılığıyla hesaba katar:

+ Her gözlem için fark: D = X − 4. Sıfır farklar atılır.
+ Farkların *mutlak* değerleri küçükten büyüğe sıralanır.
+ Her sıraya farkın işareti verilir; artıların ve eksilerin sıra toplamları (T#sub[+], T#sub[−]) bulunur.

#rkod(L, "wilcoxon-elle")

Artı farkların sıra toplamı 61,5; eksilerinki yalnızca 4,5. H#sub[0] doğru olsaydı ikisi yaklaşık eşit olurdu. Kontrol: 61,5 + 4,5 = 66 = 11 × 12 / 2.

#rkod(L, "wilcoxon-tek")

#kutu("oku")[
- `V = 61.5` R'ın T#sub[+] için kullandığı addır.
- `p-value = 0.01275` < 0,05 → H#sub[0] reddedilir: hastaların ortanca IL-6 düzeyi 4 pg/mL'den farklıdır (yüksektir).
- Uyarılar (`ties`, `zeroes`): veride eşit değerler ve sıfır fark olduğu için R tam (exact) p yerine normal yaklaşımla p hesapladı. Bu bir hata değil, bilgilendirmedir.
]

== Aynı soruya t testiyle bakmak

#rkod(L, "t-karsilastir")

#kutu("sezgi", baslik: "Üç test, aynı veri, farklı sonuç")[
#table(columns: (auto, auto, 1fr),
  [*Test*], [*p*], [*Neden?*],
  [İşaret testi], [0,065], [Yalnızca yöne baktığı için bilgi kaybediyor, gücü düşük.],
  [t testi], [0,064], [Aykırı değer (48) standart sapmayı şişirdi, testi körleştirdi.],
  [Wilcoxon], [0,013], [Büyüklüğü sıralarla kullanıyor ama aykırı değerden etkilenmiyor.],
)
Veri çarpık ve aykırı değer içerdiğinde Wilcoxon en uygun seçimdir.
]

= İki bağımsız grup: Mann–Whitney U testi

Bir mikroRNA'nın (miR-21) okuma sayısı, RNA dizileme ile 10 hasta ve 9 sağlıklı kontrolde ölçüldü. Okuma sayıları tipik olarak çarpıktır.

#rkod(L, "mw-veri")
#grafik(L, "mw-veri", [Hasta grubunda okuma sayıları çok daha geniş bir aralığa yayılıyor.], genislik: 80%)

#rkod(L, "mw")

R'da Mann–Whitney testi `wilcox.test()` ile yapılır (iki grubu formülle verince). `W` istatistiği ders notlarındaki U'ya karşılık gelir. p = 0,030 < 0,05: hasta ve kontrol gruplarının okuma sayısı dağılımları farklıdır; hastalarda daha yüksektir (ortanca 334,5'e karşı 103).

== Elle: iki grup birlikte sıralanır

#rkod(L, "mw-elle")

#kutu("oku")[
- Bütün 19 gözlem birlikte sıralandı; hasta grubunun sıra toplamı 127, kontrolünki 63.
- Kontrol: R#sub[1] + R#sub[2] = N(N + 1)/2 = 190. Bu eşitlik sağlanmıyorsa sıralamada hata vardır.
- $U = R_1 - n_1 (n_1 + 1) \/ 2 = 127 - 55 = 72$, R'ın `W` değeriyle aynı.
]

#kutu("rapor")[
"miR-21 okuma sayısı hasta grubunda (ortanca = 334,5) kontrol grubundan (ortanca = 103) anlamlı olarak yüksektir (Mann–Whitney U = 72; p = 0,030)." Parametrik olmayan testlerde ortalama ± SS yerine *ortanca* (ve çeyrekler) raporlanır.
]

= İkiden çok grup: Kruskal–Wallis testi

Fareler üç diyetle (standart, lifli, probiyotik) 4 hafta beslendi; dışkı örneklerinde 16S rRNA dizilemesiyle Bifidobacterium'un göreli bolluğu (%) ölçüldü. Her grupta 8 fare.

#rkod(L, "kw-veri")
#grafik(L, "kw-veri", [Probiyotik grubunda bolluk belirgin yüksek; bir farede %25'e çıkmış.])

#rkod(L, "kw")

Kruskal–Wallis H = 10,21 (R'da `chi-squared` diye yazılır, çünkü H yaklaşık χ² dağılır), sd = J − 1 = 2, p = 0,006: en az bir diyet grubunun bolluğu ötekilerden farklıdır. Bu, ANOVA'nın sıralarla yapılmış hâlidir.

== Hangi gruplar farklı?

#rkod(L, "kw-ikili")

#kutu("oku")[
Tablo ikili Mann–Whitney testlerinin p-değerlerini verir. Üç karşılaştırma yapıldığı için p'ler Holm yöntemiyle düzeltilmiştir (Lab 10'daki çoklu karşılaştırma sorununun aynısı).
- standart – lifli: p = 0,51 → fark yok.
- standart – probiyotik: p = 0,006 → fark var.
- lifli – probiyotik: p = 0,030 → fark var.
Sonuç: Bifidobacterium'u artıran probiyotik diyettir; lifli diyet tek başına standart diyetten ayrışmadı.
]

= Sıra korelasyonu: Spearman

16 hastada tümör *evresi* (1–4) ve bir genin ifadesi kaydedildi. Evre sıralı bir değişkendir: 4. evre 2. evreden "iki kat" kötü değildir, yalnızca daha ileridir. Bu yüzden Pearson yerine Spearman kullanılır.

#rkod(L, "spearman-veri")
#grafik(L, "spearman-veri", [Evre ilerledikçe ifade artma eğiliminde.], genislik: 80%)

#rkod(L, "spearman")

r#sub[s] = 0,67, p = 0,004: evre ile gen ifadesi arasında orta-güçlü, anlamlı, pozitif bir sıra ilişkisi var. Evrede çok sayıda eşit değer olduğu için `exact = FALSE` yazdık; böylece R tam p hesaplamaya çalışıp uyarı vermez.

#rkod(L, "spearman-elle")

Spearman katsayısı, *sıra sayıları* üzerinden hesaplanan Pearson korelasyonundan başka bir şey değildir. Eşit değer yoksa ders notlarındaki kısa formül de aynı sonucu verir: $r_s = 1 - (6 sum d_i^2) / (n(n^2 - 1))$.

#kutu("dikkat")[
Parametrik olmayan testler "varsayımsız" değildir: gözlemlerin bağımsız olmasını yine isterler. Ayrıca veri gerçekten normalse parametrik testlerden biraz daha güçsüzdürler. Kural: önce grafiğe bakın; veri belirgin çarpık, aykırı değerli ya da sıralıysa parametrik olmayan testi seçin.
]

= Kendin dene

#kutu("dene")[
+ IL-6 verisinden 48 değerini çıkarın. t testi ve Wilcoxon testi şimdi ne veriyor? Hangisi daha çok değişti?
+ miR-21 verisinde okuma sayılarının log2'sini alıp (`log2(mir$mirna)`) iki örnek t testi yapın. Mann–Whitney sonucuyla karşılaştırın.
+ Mikrobiyota verisinde Kruskal–Wallis yerine ANOVA yapın ve artıkların normalliğini sınayın. Hangi testi raporlardınız?
+ Spearman ve Pearson korelasyonlarını evre verisinde karşılaştırın.
+ Lab 7'deki CRP verisinde (önce/sonra) `wilcox.test(crp$once, crp$sonra, paired = TRUE)` çalıştırın.
]
