# Panduan Data Science, Machine Learning & Visualisasi

**Author:** FuzailFr — https://github.com/FuzailFr

Standar eksperimen data, pemodelan machine learning (Python/scikit-learn/pandas), dan pembuatan grafik publikasi agar bebas kebocoran data (*data leakage*) dan dapat direproduksi ulang.

---

## 1. Integritas Pipeline & Anti Data Leakage
* **Split sebelum transformasi:** Selalu jalankan `train_test_split` sebelum melakukan scaling, vectorization (`TfidfVectorizer`, `CountVectorizer`), imputasi, atau resampling (SMOTE).
* **Fit hanya pada data latih:** Gunakan `.fit_transform(X_train)` pada data latih dan `.transform(X_test)` pada data uji. Jangan pernah memanggil `.fit()` pada `X_test` atau seluruh dataset.
* **Reproduksibilitas wajib:** Tetapkan `random_state=42` (atau seed eksplisit) pada pemisahan data, pelatihan model, dan sampling.
* **Audit data awal:** Periksa missing values (`isna().sum()`), duplikat, tipe data, dan distribusi kelas (*class imbalance*) sebelum melatih model.

## 2. Evaluasi & Ketelitian Statistik
* **Metrik menyeluruh:** Pada data tidak seimbang, jangan hanya mengandalkan Accuracy. Laporkan Precision, Recall, F1-score (macro/weighted sesuai konteks), dan Confusion Matrix.
* **Uji signifikansi komparatif:** Saat membandingkan dua skenario model pada dataset uji yang sama (misal: sebelum vs sesudah preprocessing), gunakan uji statistik berpasangan seperti **McNemar's test** atau *paired test* pada CV folds, bukan sekadar membandingkan selisih angka mentah.
* **Objektivitas hasil:** Jika pra-pemrosesan menurunkan akurasi atau tidak signifikan secara statistik ($p > 0.05$), jelaskan penyebabnya secara faktual berdasarkan fitur data (misal: hilangnya kata kunci negasi saat penghapusan kata henti).

## 3. Visualisasi Bersih (`matplotlib` / `seaborn`)
* **Resolusi ekspor:** Simpan grafik minimal `dpi=300` dengan `bbox_inches="tight"`. Pastikan ukuran font judul, label sumbu, dan tick terbaca jelas.
* **Desain modern & eksplisit:** Cantumkan nama metrik beserta satuannya pada sumbu `X` dan `Y`. Hilangkan *spines* atas dan kanan (`ax.spines[['top', 'right']].set_visible(False)`).
* **Anti-clutter:** Hindari teks label yang saling tumpang tindih. Gunakan anotasi langsung di atas batang/titik jika kategori sedikit.
* **Palet aksesibel:** Gunakan palet yang aman untuk buta warna (`viridis`, `cividis`, atau palet kontras terukur).

## 4. Kebersihan Skrip Eksperimen
* Satukan konfigurasi utama (path dataset, seed, parameter model) pada konstanta atau dictionary `CONFIG` di awal skrip.
* Ekspor ringkasan metrik ke format terstruktur (`json` atau `csv`) agar hasil dapat diverifikasi ulang tanpa menjalankan ulang seluruh proses.
