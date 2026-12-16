# Föy üretim aracı (öğrenciye dağıtılmaz): R/labXX.R dosyasını "# ---- ad ----"
# işaretlerinden parçalara böler, her parçayı çalıştırır; kodu ve çıktıyı
# cikti/labXX/ altına, grafikleri grafik/ altına yazar.
args <- commandArgs(TRUE); lab <- args[1]
satir <- readLines(file.path("R", paste0(lab, ".R")), encoding = "UTF-8")
bas <- grep("^# ---- .* ----$", satir)
od <- file.path("cikti", lab); dir.create(od, recursive = TRUE, showWarnings = FALSE)
env <- new.env(parent = globalenv())
for (k in seq_along(bas)) {
  baslik <- sub("^# ---- (.*) ----$", "\\1", satir[bas[k]])
  parca <- strsplit(baslik, ",\\s*")[[1]]; ad <- parca[1]; grafik <- "grafik" %in% parca
  son <- if (k < length(bas)) bas[k + 1] - 1 else length(satir)
  kod <- satir[(bas[k] + 1):son]
  while (length(kod) && grepl("^\\s*$", kod[length(kod)])) kod <- kod[-length(kod)]
  writeLines(kod, file.path(od, paste0(ad, ".R")), useBytes = TRUE)
  if (grafik) {
    png(file.path("grafik", paste0(lab, "-", ad, ".png")), width = 7, height = 4.2,
        units = "in", res = 200, family = "sans")
    par(las = 1, bty = "l", mgp = c(2.5, .7, 0), mar = c(4, 4.3, 2.5, 1),
        font.main = 1, cex.main = 1.05, col.axis = "#444444", fg = "#666666")
  }
  ifadeler <- parse(text = kod, keep.source = FALSE)
  out <- character()
  for (e in ifadeler) {
    out <- c(out, capture.output({
      r <- withCallingHandlers(withVisible(eval(e, env)),
             warning = function(w) { cat("Uyarı:", conditionMessage(w), "\n"); invokeRestart("muffleWarning") },
             message = function(m) { if (!inherits(m, "packageStartupMessage")) cat(conditionMessage(m)); invokeRestart("muffleMessage") })
      if (r$visible) print(r$value)
    }))
  }
  if (grafik) dev.off()
  writeLines(out, file.path(od, paste0(ad, ".txt")), useBytes = TRUE)
}
cat(lab, ":", length(bas), "parça işlendi\n")
