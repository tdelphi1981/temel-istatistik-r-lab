# İddia yön içeriyorsa (ör. "TF arttıkça BASKI azalır"): tek yanlı test
cor.test(genler$TF, genler$BASKI, alternative = "less")$p.value
