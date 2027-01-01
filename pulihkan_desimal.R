# Memulihkan titik desimal yang hilang pada variabel ekonomi makro.
#
# Di dataset_A.csv dan dataset_B.csv, titik desimal empat kolom ekonomi hilang:
#   93.994 tersimpan sebagai 93994, 93.2 sebagai 932, -1.8 sebagai -18, dst.
# Panjang angka aslinya berbeda-beda, jadi membagi dengan satu konstanta tidak
# cukup (93.2 akan terbaca jauh lebih kecil dari 93.994).
#
# Setiap nilai cons.price.idx menandai tepat satu bulan kampanye, sehingga tabel
# di bawah cukup untuk memulihkan keempat kolom sekaligus tahunnya. Nilai dan
# urutan bulan diambil dari data asli UCI Bank Marketing (bank-additional-full.csv,
# tersusun kronologis Mei 2008 - November 2010):
# https://archive.ics.uci.edu/dataset/222/bank+marketing
#
# File CSV mentah sengaja tidak diubah; pemulihan dilakukan saat data dibaca.

periode_kampanye <- read.table(header = TRUE, stringsAsFactors = FALSE, text = "
year month emp.var.rate cons.price.idx cons.conf.idx nr.employed
2008 may  1.1 93.994 -36.4 5191.0
2008 jun  1.4 94.465 -41.8 5228.1
2008 jul  1.4 93.918 -42.7 5228.1
2008 aug  1.4 93.444 -36.1 5228.1
2008 oct -0.1 93.798 -40.4 5195.8
2008 nov -0.1 93.200 -42.0 5195.8
2008 dec -0.2 92.756 -45.9 5176.3
2009 mar -1.8 92.843 -50.0 5099.1
2009 apr -1.8 93.075 -47.1 5099.1
2009 may -1.8 92.893 -46.2 5099.1
2009 jun -2.9 92.963 -40.8 5076.2
2009 jul -2.9 92.469 -33.6 5076.2
2009 aug -2.9 92.201 -31.4 5076.2
2009 sep -3.4 92.379 -29.8 5017.5
2009 oct -3.4 92.431 -26.9 5017.5
2009 nov -3.4 92.649 -30.1 5017.5
2009 dec -3.0 92.713 -33.0 5023.5
2010 mar -1.8 93.369 -34.8 5008.7
2010 apr -1.8 93.749 -34.6 5008.7
2010 may -1.8 93.876 -40.0 5008.7
2010 jun -1.7 94.055 -39.8 4991.6
2010 jul -1.7 94.215 -40.3 4991.6
2010 aug -1.7 94.027 -38.3 4991.6
2010 sep -1.1 94.199 -37.5 4963.6
2010 oct -1.1 94.601 -49.5 4963.6
2010 nov -1.1 94.767 -50.8 4963.6
")

kolom_ekonomi <- c("emp.var.rate", "cons.price.idx", "cons.conf.idx", "nr.employed")

# Bentuk angka setelah titik desimalnya hilang: -1.8 -> -18, 93.2 -> 932.
tanpa_titik <- function(x) as.numeric(gsub(".", "", as.character(x), fixed = TRUE))

pulihkan_desimal <- function(df) {
  baris <- match(df$cons.price.idx, tanpa_titik(periode_kampanye$cons.price.idx))
  if (anyNA(baris)) {
    stop("Ada cons.price.idx yang tidak dikenali. Apakah desimalnya sudah dipulihkan?")
  }
  periode <- periode_kampanye[baris, ]

  # Kolom ekonomi lain dan bulan harus menunjuk ke periode yang sama.
  for (kolom in kolom_ekonomi) {
    stopifnot(all(df[[kolom]] == tanpa_titik(periode[[kolom]])))
  }
  stopifnot(all(as.character(df$month) == periode$month))

  df[kolom_ekonomi] <- periode[kolom_ekonomi]
  df$year <- periode$year
  df
}

baca_data_bank <- function(path) {
  df <- read.csv(path, stringsAsFactors = FALSE)
  df$euribor3m <- as.numeric(df$euribor3m)
  stopifnot(!anyNA(df))
  pulihkan_desimal(df)
}
