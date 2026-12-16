# Aynı veriyi YANLIŞLIKLA bağımsız gruplar gibi çözseydik:
t.test(crp$once, crp$sonra, var.equal = TRUE)$conf.int
