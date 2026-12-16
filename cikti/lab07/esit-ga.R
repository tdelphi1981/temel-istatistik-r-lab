var.test(mki67 ~ doku, data = mki)$p.value      # varyanslar eşit mi? (F testi)
t.test(mki67 ~ doku, data = mki, var.equal = TRUE)$conf.int
