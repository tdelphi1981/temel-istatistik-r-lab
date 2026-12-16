# Bilinmeyen bir örnek için: derişimi 350 µg/mL olan örneğin absorbansı ne olur?
yeni <- data.frame(konsantrasyon = 350)
predict(model, yeni, interval = "confidence")   # ORTALAMA absorbans için aralık
predict(model, yeni, interval = "prediction")   # TEK bir ölçüm için aralık
