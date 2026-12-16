// Ortak föy şablonu: renkli kutular, R kodu + çıktı blokları, grafikler.
#let mavi = rgb("#257de0")
#let renkler = (
  amac:   (rgb("#257de0"), rgb("#eaf2fc"), "BU FÖYDE"),
  sezgi:  (rgb("#008a17"), rgb("#e8f5ea"), "SEZGİ: GÜNLÜK DİLLE"),
  dikkat: (rgb("#c62f30"), rgb("#fdecec"), "DİKKAT: SIK YAPILAN HATA"),
  ipucu:  (rgb("#b07800"), rgb("#fdf5e2"), "İPUCU"),
  dene:   (rgb("#6a4ce2"), rgb("#f0ecfc"), "KENDİN DENE"),
  oku:    (rgb("#00806a"), rgb("#e5f6f2"), "ÇIKTIYI NASIL OKURUM?"),
  rapor:  (rgb("#444444"), rgb("#f2f2f2"), "RAPORA NASIL YAZILIR?"),
  tanim:  (rgb("#257de0"), rgb("#ffffff"), "TANIM"),
)

#let kutu(tur, govde, baslik: none) = {
  let (koyu, acik, etiket) = renkler.at(tur)
  block(width: 100%, fill: acik, stroke: (left: 3pt + koyu), inset: (x: 10pt, y: 8pt),
        radius: (right: 3pt), breakable: false, above: 10pt, below: 10pt)[
    #text(size: 8.5pt, weight: "bold", fill: koyu, tracking: 0.04em)[#etiket#if baslik != none [ — #baslik]]
    #v(-2pt)
    #govde
  ]
}

#let rkod(lab, ad) = {
  let kod = read("/cikti/" + lab + "/" + ad + ".R")
  let cikti = read("/cikti/" + lab + "/" + ad + ".txt")
  block(width: 100%, fill: rgb("#f4f6f9"), stroke: 0.5pt + rgb("#d5dbe3"), inset: 8pt,
        radius: (top: 3pt, bottom: if cikti.trim() == "" { 3pt } else { 0pt }),
        above: 8pt, below: 0pt, breakable: true)[
    #raw(kod, lang: "r", block: true)
  ]
  if cikti.trim() != "" {
    block(width: 100%, fill: white, stroke: 0.5pt + rgb("#d5dbe3"), inset: 8pt,
          radius: (bottom: 3pt), above: 0pt, below: 10pt, breakable: true)[
      #text(size: 6.5pt, fill: rgb("#8a96a3"), weight: "bold", tracking: 0.06em)[ÇIKTI] #v(-5pt)
      #text(fill: rgb("#333333"), raw(cikti, block: true))
    ]
  } else { v(10pt) }
}

#let grafik(lab, ad, yazi, genislik: 92%) = figure(
  image("/grafik/" + lab + "-" + ad + ".png", width: genislik),
  caption: yazi,
)

#let foy(no: "", baslik: "", bolum: "", govde) = {
  set document(title: "R Lab " + no + " — " + baslik, author: "Temel İstatistiksel Yöntemler")
  set page(paper: "a4", margin: (x: 2cm, top: 2.2cm, bottom: 2cm),
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8pt, fill: rgb("#777777"))
        [Temel İstatistiksel Yöntemler · R Lab #no #h(1fr) #baslik]
        v(-6pt); line(length: 100%, stroke: 0.4pt + rgb("#cccccc"))
      }
    },
    footer: context { set text(size: 8pt, fill: rgb("#777777")); h(1fr); counter(page).display("1 / 1", both: true); h(1fr) })
  set text(font: "Libertinus Serif", size: 11pt, lang: "tr")
  set par(justify: true, leading: 0.62em, spacing: 0.9em)
  show raw: set text(font: "DejaVu Sans Mono", size: 8pt)
  show raw.where(block: false): box.with(fill: rgb("#eef1f5"), inset: (x: 2.5pt, y: 0pt), outset: (y: 2.5pt), radius: 2pt)
  set heading(numbering: "1.")
  show heading.where(level: 1): it => { v(6pt); text(size: 14pt, fill: mavi, it); v(2pt) }
  show heading.where(level: 2): it => text(size: 12pt, it)
  show figure.caption: set text(size: 9pt, fill: rgb("#444444"))
  set figure(gap: 6pt)
  set table(stroke: 0.4pt + rgb("#bbbbbb"), inset: 5pt)
  show table: set text(size: 9.5pt)

  block(width: 100%, fill: mavi, inset: 14pt, radius: 4pt)[
    #set text(fill: white)
    #text(size: 9pt, tracking: 0.08em)[TEMEL İSTATİSTİKSEL YÖNTEMLER · R UYGULAMA FÖYÜ]
    #v(2pt)
    #text(size: 22pt, weight: "bold")[Lab #no — #baslik]
    #if bolum != "" [ #v(-4pt) #text(size: 10pt)[Ders notlarındaki karşılığı: #bolum] ]
  ]
  v(4pt)
  govde
}
