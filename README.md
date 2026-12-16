# R Lab Föyleri — Temel İstatistiksel Yöntemler (Bölüm 7–14)

Biyoenformatik öğrencileri için, R'ı hiç bilmeyenlere yönelik uygulama föyleri.
Bütün veri kümeleri **sentetiktir** (bilgisayarda üretilmiştir, gerçek hasta/deney verisi değildir).

## Klasörler

| Klasör | İçerik | Kimin için? |
|---|---|---|
| `pdf/` | Föyler (PDF) | Öğrenci |
| `R/labXX.R` | Her föyün R kodu, satır satır açıklamalı | Öğrenci |
| `veri/` | CSV veri kümeleri | Öğrenci |
| `R/veri_uret.R` | Bütün veri kümelerini `set.seed(2026)` ile yeniden üretir | Öğretim elemanı |
| `foyler/*.typ` | Föylerin Typst kaynakları (`sablon.typ` ortak şablon) | Öğretim elemanı |
| `cikti/`, `grafik/` | R çıktıları ve grafikler (föylere otomatik girer) | Otomatik üretilir |
| `R/calistir.R`, `derle.sh` | Föy üretim araçları | Öğretim elemanı |

## Föyler

| Föy | Konu | Biyolojik bağlam |
|---|---|---|
| Lab 0 | R'a ilk adım | Hasta/kontrol grubunda TP53 ifadesi |
| Lab 7 | Güven aralıkları (oranlar hariç) | qPCR Ct, BRCA1 ifadesi, pipet tutarlılığı, MKI67 tümör/normal, KO/WT fare, tedavi öncesi/sonrası CRP |
| Lab 8 | Ki-kare: bağımsızlık ve homojenlik | Bakteri türü × antibiyotik direnci, vaka-kontrol SNP genotipi, mutasyon × ilaç yanıtı |
| Lab 9 | Korelasyon, Fisher dönüşümü | Transkripsiyon faktörü ve hedef genler, hücre hatları |
| Lab 10 | Tek faktörlü ANOVA, Scheffe/Tukey, rastgele etki | İlaç dozu × hücre canlılığı, laboratuvarlar arası kolesterol ölçümü |
| Lab 11 | İki faktörlü ANOVA, etkileşim | Arabidopsis genotipi × tuz stresi, kök uzunluğu |
| Lab 12 | Basit doğrusal regresyon, trend | Bradford protein standart eğrisi, dirençli izolat trendi |
| Lab 13 | Çoklu regresyon, kısım/kısmi korelasyon, Durbin–Watson | TF + promotör metilasyonu → gen ifadesi, biyoreaktör zaman serisi |
| Lab 14 | İşaret, Wilcoxon, Mann–Whitney, Kruskal–Wallis, Spearman | IL-6, miRNA okuma sayıları, bağırsak mikrobiyotası, tümör evresi |

## Öğrenci için başlangıç

1. R ve RStudio'yu kurun (Lab 0'da anlatılıyor).
2. Bu klasörü RStudio'da **proje** olarak açın (File → New Project → Existing Directory).
3. `pdf/` içindeki föyü okurken `R/` içindeki aynı numaralı dosyayı açıp satır satır çalıştırın.

Kodlar yalnızca temel R kullanır. Tek ek paket Lab 13'teki `lmtest`'tir (`install.packages("lmtest")`).
R dosyalarındaki `# ---- ad ----` satırları yalnızca bölüm işaretidir; R onları açıklama olarak atlar.

## Föyleri yeniden üretmek (öğretim elemanı)

Gerekenler: R ve [Typst](https://typst.app) (0.13+). Klasörde:

```bash
./derle.sh            # veri -> R çıktıları/grafikler -> pdf/
```

Bir föyün metnini değiştirmek için `foyler/labXX.typ`, kodunu değiştirmek için `R/labXX.R` dosyasını düzenleyip
`derle.sh`'yi yeniden çalıştırın. Kod kutuları ve çıktılar föye doğrudan bu dosyalardan girer; elle kopyalamaya gerek yoktur.
Föy metnindeki yorum sayıları (p-değerleri vb.) sabit `set.seed` ile üretilen verilere göre yazılmıştır;
veriyi değiştirirseniz metindeki sayıları da güncelleyin.
