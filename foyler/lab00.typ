#import "sablon.typ": *
#show: foy.with(no: "0", baslik: "R'a ilk adım", bolum: "Tüm föyler için ön hazırlık")
#let L = "lab00"

#kutu("amac")[
- R ve RStudio'yu kurup ilk komutunuzu çalıştıracaksınız.
- Bir veri dosyasını (CSV) okuyup tabloya bakmayı öğreneceksiniz.
- Ortalama, standart sapma gibi özetleri alıp ilk grafiğinizi çizeceksiniz.
Bu föy, sonraki bütün föylerin temelidir. Yaklaşık 45 dakika sürer.
]

= Kurulum: iki program, bir klasör

+ *R*'ı indirin: `https://cran.r-project.org` → işletim sisteminizi seçin → kurun. R, hesapları yapan motordur.
+ *RStudio Desktop*'ı indirin: `https://posit.co/download/rstudio-desktop` → kurun. RStudio, R'ı rahat kullanmanızı sağlayan penceredir. Bundan sonra hep RStudio'yu açacaksınız.
+ Size verilen `R_Lab_Foyleri` klasörünü bilgisayarınıza kopyalayın. İçinde `veri/` (veri dosyaları) ve `R/` (kod dosyaları) klasörleri vardır.
+ RStudio'da *File → New Project → Existing Directory* deyip bu klasörü seçin. Böylece R, dosyaları hangi klasörde arayacağını bilir.

#kutu("sezgi")[
R'ı bir *hesap makinesi + defter* gibi düşünün. Hesap makinesi kısmı yazdığınız komutu hemen hesaplar. Defter kısmı ise sonuçları bir isimle saklar; sonra o isimle geri çağırırsınız.
]

RStudio'da dört bölme görürsünüz. Size en çok lazım olan ikisi:
- *Sol üst (Script):* Kodu yazdığınız yer. `R/lab00.R` dosyasını buradan açın.
- *Sol alt (Console):* Kodun çalıştığı ve sonucun göründüğü yer.

Föylerde *gri kutular* R kodunu, hemen altındaki *beyaz kutular* (ÇIKTI) R'ın verdiği sonucu gösterir. Kodları kendiniz yazmak zorunda değilsiniz: hepsi `R/` klasöründeki dosyalarda hazırdır.

Bir satırı çalıştırmak için imleci o satıra koyup *Ctrl + Enter* (Mac'te *Cmd + Enter*) basın. `#` ile başlayan satırlar açıklamadır; R onları atlar.

= R bir hesap makinesidir

#rkod(L, "hesap")

Çıktıdaki `[1]` işareti "bu satırdaki ilk sonuç" demektir; şimdilik görmezden gelin. `log2()` fonksiyonuna biyoenformatikte çok sık rastlayacaksınız: gen ifadesi değerleri genellikle 2 tabanında logaritması alınarak verilir. 1024'ün log2'si 10'dur, çünkü 2'yi 10 kez çarparsanız 1024 olur.

= Değerleri bir isimle saklamak

#rkod(L, "atama")

`<-` işaretini *"içine koy"* diye okuyun: `ct_degeri <- 18.4` satırı "18,4 sayısını `ct_degeri` adlı kutunun içine koy" demektir. Sağ üstteki *Environment* bölmesinde bu kutuyu görürsünüz.

#kutu("dikkat")[
- R ondalık ayırıcı olarak *nokta* kullanır: `18.4` yazılır, `18,4` yazılmaz. Virgül, değerleri birbirinden ayırmaya yarar.
- R büyük-küçük harfe duyarlıdır: `Ct_degeri` ile `ct_degeri` iki farklı isimdir.
- İsimlerde Türkçe karakter (ç, ğ, ı, ö, ş, ü) ve boşluk kullanmayın. `gen ifadesi` yerine `gen_ifadesi` yazın.
]

= Vektör: aynı türden değerlerin dizisi

Bir hasta grubunun beş ölçümünü tek tek saklamak yerine tek bir isimde toplarız. Buna *vektör* denir ve `c()` ile ("combine", birleştir) yapılır.

#rkod(L, "vektor")

Son satır önemli: `ifade > 8` yazınca R, beş değerin her birine ayrı ayrı "8'den büyük mü?" diye sorar ve beş cevap verir (`TRUE` = evet, `FALSE` = hayır). R'da bir işlem çoğu zaman vektörün bütün elemanlarına birden uygulanır; döngü yazmanız gerekmez.

#rkod(L, "metin")

= Veri dosyasını okumak

Gerçek işte veriyi elle yazmayız; bir dosyadan okuruz. Derslerde kullanacağımız dosyalar *CSV* biçimindedir: her satır bir gözlem (ör. bir hasta), her sütun bir değişkendir (ör. yaş). Excel'de de açılabilir.

`lab00_hastalar.csv` dosyasında 20 kişi var: 10 kontrol, 10 hasta. Her kişi için yaş, cinsiyet ve TP53 geninin ifade düzeyi (log2) kayıtlı.

#rkod(L, "oku")

#kutu("oku")[
- `head()` ilk 6 satırı gösterir. Dosyanın doğru okunup okunmadığını hemen anlarsınız.
- `str()` (structure, yapı) her sütunun *türünü* söyler: `chr` metin, `int` tam sayı, `num` ondalıklı sayı. `20 obs. of 5 variables` = 20 satır, 5 sütun.
]

#kutu("dikkat")[
`cannot open file ... No such file or directory` hatası alırsanız R dosyayı bulamıyordur. Çoğu zaman sebep, RStudio'yu proje olarak açmamaktır (Bölüm 1, adım 4).
]

= Bir sütunla çalışmak

Tablodaki bir sütunu almak için `tablo$sütun` yazarız. `$` işaretini "-nin" diye okuyun: `hastalar$tp53_ifade` = "hastalar tablosunun TP53 sütunu".

#rkod(L, "sutun")

`summary()` beş sayılık bir özet verir: en küçük değer (`Min.`), alt çeyrek (`1st Qu.`, verinin %25'i bundan küçük), ortanca (`Median`), ortalama (`Mean`), üst çeyrek ve en büyük değer (`Max.`).

= Satır seçmek ve gruplara göre özet

#rkod(L, "filtre")

`hastalar[hastalar$grup == "hasta", ]` satırı şöyle okunur: "hastalar tablosundan, grup sütunu `hasta` olan satırları al; virgülden sonra bir şey yazmadığım için bütün sütunları al." Eşitlik sorusu için *iki* eşittir (`==`) kullanılır.

`tapply(değer, grup, fonksiyon)` çok kullanışlıdır: değerleri gruplara ayırır ve her gruba aynı fonksiyonu uygular. Burada hasta grubunun ortalaması (9,28) kontrolden (8,04) yaklaşık 1,2 birim yüksek. log2 ölçeğinde 1,2 birim fark, gerçekte yaklaşık $2^(1.2) approx 2.3$ kat daha fazla ifade demektir.

= İlk grafikler

#rkod(L, "histogram")
#grafik(L, "histogram", [Histogram: değerler aralıklara bölünür, her aralıkta kaç kişi olduğu sütunun yüksekliğiyle gösterilir.])

#rkod(L, "kutu")
#grafik(L, "kutu", [Kutu grafiği ve noktalar. Kutunun içindeki kalın çizgi ortancadır; kutu, ortadaki %50'lik dilimi kapsar. Siyah noktalar tek tek kişilerdir.])

#kutu("ipucu")[
Grafik komutlarındaki `main` başlık, `xlab` ve `ylab` eksen adları, `col` renk demektir. Bir fonksiyonun bütün seçeneklerini görmek için Console'a `?boxplot` yazın: yardım sayfası açılır.
]

= Kendin dene

#kutu("dene")[
+ `hastalar` tablosunda yaşı 50'den büyük olan kişileri seçin. Kaç kişi var?
+ Her cinsiyetin ortalama TP53 ifadesini `tapply()` ile bulun.
+ Kontrol grubundaki TP53 ifadesinin standart sapmasını hesaplayın.
+ Yaşın histogramını çizin; başlığı ve eksen adlarını Türkçe yazın.
]

#kutu("ipucu", baslik: "Cevaplar için yol")[
(1) `nrow(hastalar[hastalar$yas > 50, ])` · (2) `tapply(hastalar$tp53_ifade, hastalar$cinsiyet, mean)` · (3) önce kontrol grubunu seçin, sonra `sd()` · (4) `hist(hastalar$yas, main = "...", xlab = "...")`
]

#v(6pt)
#table(columns: (auto, 1fr), [*Bu föyde öğrendiğiniz komut*], [*Ne işe yarar?*],
  [`x <- 5`], [Değeri bir isimle saklar],
  [`c(1, 2, 3)`], [Vektör oluşturur],
  [`read.csv("dosya.csv")`], [CSV dosyasını tablo olarak okur],
  [`head()`, `str()`, `summary()`], [Tabloya / sütuna hızlı bakış],
  [`tablo$sutun`], [Bir sütunu alır],
  [`tablo[kosul, ]`], [Koşula uyan satırları seçer],
  [`mean()`, `sd()`, `median()`], [Ortalama, standart sapma, ortanca],
  [`table()`, `tapply()`], [Sayım; gruplara göre özet],
  [`hist()`, `boxplot()`, `plot()`], [Histogram, kutu grafiği, serpme grafiği],
)
