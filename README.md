# Bank Term Deposit Prediction

Proyek ini bertujuan untuk memprediksi apakah seorang nasabah akan berlangganan produk deposito berjangka berdasarkan data karakteristik demografi, riwayat interaksi bank, dan indikator sosial-ekonomi.

## 📊 Dataset
- **Dataset A (berlabel):** 37.071 observasi, dibagi menjadi data latih 60%, validasi 20%, dan uji 20%.
- **Dataset B (tanpa label):** 4.117 observasi untuk prediksi final.

Data berasal dari UCI Bank Marketing. Di file CSV, titik desimal pada `emp.var.rate`, `cons.price.idx`, `cons.conf.idx`, dan `nr.employed` hilang (misalnya 93.994 tersimpan sebagai `93994`). `pulihkan_desimal.R` memulihkannya saat data dibaca, tanpa mengubah file CSV.

## 🚀 Alur Kerja (Pipeline)
1. **Pembagian data** sebelum preprocessing.
2. **EDA & Preprocessing:**
   - Imputasi nilai `unknown` dengan modus data latih.
   - Penghapusan fitur `duration` karena baru diketahui setelah panggilan selesai (*data leakage*).
   - Scaling variabel numerik dengan aturan dari data latih.
3. **Pengembangan model:** Random Forest, SVM, dan Neural Network (ANN).
4. **Pemilihan threshold dan model** berdasarkan F1 di data validasi, karena kelasnya tidak seimbang.
5. **Evaluasi akhir** satu kali di data uji.
6. **Prediksi** Dataset B dengan model terpilih.

## 📈 Performa di Data Uji

| Model | Threshold | F1 | Precision | Recall | Accuracy | ROC-AUC |
|---|---|---|---|---|---|---|
| **Random Forest (terpilih)** | 0.25 | **0.498** | 47.3% | 52.7% | 87.1% | 0.777 |
| ANN | 0.24 | 0.486 | 45.5% | 52.2% | 86.5% | 0.758 |
| SVM | 0.10 | 0.463 | 47.6% | 45.0% | 87.2% | 0.708 |

- Interval bootstrap 95% untuk F1 Random Forest adalah 0.472 sampai 0.526.
- Selisih F1 Random Forest dan ANN (-0.007 sampai 0.030) belum bisa dibedakan dari kebetulan.
- Menebak "no" untuk semua nasabah sudah menghasilkan akurasi 87.8%, jadi akurasi saja tidak cukup untuk menilai model.

## ⚠️ Keterbatasan
- 3.813 dari 4.117 baris Dataset B memiliki nilai fitur yang sama persis dengan baris di Dataset A. Skor di Dataset B bisa lebih tinggi daripada performa pada nasabah yang benar-benar baru.
- Pembagian data bersifat acak, bukan menurut waktu, sehingga performa pada periode mendatang bisa berbeda.

## 📂 Struktur File
- `realselesai.rmd`: Laporan dan kode utama.
- `pulihkan_desimal.R`: Pembacaan data dan pemulihan titik desimal.
- `Hasil_Prediksi_Dataset_B.csv`: Hasil prediksi target (y) untuk 4.117 nasabah Dataset B.
- `predPD.rmd`, `Prediksi_Pelanggan_Deposito.rmd`: Draf lama, disimpan sebagai arsip.

## 🛠 Requirements
Library R yang dibutuhkan laporan utama:
- `caret`
- `randomForest`
- `e1071`
- `nnet`
- `rmarkdown` dan `knitr`
