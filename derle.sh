#!/bin/bash
# Bütün föyleri yeniden üretir: veri -> R çıktıları/grafikler -> PDF
set -e
cd "$(dirname "$0")"
TYPST=${TYPST:-typst}
Rscript R/veri_uret.R
for l in lab00 lab07 lab08 lab09 lab10 lab11 lab12 lab13 lab14; do Rscript R/calistir.R $l; done
mkdir -p pdf
declare -A N=([lab00]="Lab00_R_ye_Giris" [lab07]="Lab07_Guven_Araliklari" [lab08]="Lab08_Ki_Kare_Testleri" [lab09]="Lab09_Korelasyon" [lab10]="Lab10_Tek_Faktorlu_ANOVA" [lab11]="Lab11_Iki_Faktorlu_ANOVA" [lab12]="Lab12_Basit_Dogrusal_Regresyon" [lab13]="Lab13_Coklu_Regresyon" [lab14]="Lab14_Parametrik_Olmayan_Testler")
for l in "${!N[@]}"; do $TYPST compile --root . foyler/$l.typ pdf/${N[$l]}.pdf; done
