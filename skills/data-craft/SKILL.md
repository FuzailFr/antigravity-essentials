---
name: data-craft
description: Data science, Python machine learning, and publication-ready visualization standards. Enforces leak-free preprocessing, reproducible pipelines, statistical rigor, and clean charts. Use for EDA, ML experiments, scikit-learn/pandas workflows, and plotting.
---

# Data Craft — Reproducible ML & Clean Visualization

**Creator:** FuzailFr — https://github.com/FuzailFr

Panduan kerja untuk eksperimen data, machine learning (Python/scikit-learn/pandas), dan visualisasi data agar bebas kebocoran data (*data leakage*), dapat direproduksi ulang, dan menghasilkan grafik berkualitas publikasi.

---

## 1. Integritas Pipeline & Anti Data Leakage
* **Split sebelum transformasi:** Selalu lakukan `train_test_split` sebelum melakukan scaling, vectorization (`TfidfVectorizer`, `CountVectorizer`), imputasi, atau resampling (SMOTE).
* **Fit hanya pada data latih:** Gunakan `.fit_transform(X_train)` pada data latih dan `.transform(X_test)` pada data uji. Jangan pernah melakukan `.fit()` pada `X_test` atau keseluruhan dataset.
* **Reproduksibilitas wajib:** Selalu tetapkan `random_state=42` (atau seed eksplisit) pada splitting, model training, dan sampling.
* **Validasi skema awal:** Periksa missing values (`isna().sum()`), duplikat, distribusi kelas (*class imbalance*), dan tipe data sebelum melatih model.

## 2. Evaluasi & Ketelitian Statistik
* **Jangan hanya laporkan Accuracy:** Pada data tidak seimbang (*imbalanced*), selalu sertakan Precision, Recall, F1-score (macro/weighted sesuai konteks), dan Confusion Matrix.
* **Uji signifikansi komparatif:** Saat membandingkan dua skenario model pada dataset uji yang sama (misal: sebelum vs sesudah preprocessing), gunakan uji statistik berpasangan seperti **McNemar's test** atau *paired bootstrap/t-test* pada CV folds, bukan sekadar membandingkan selisih persentase mentah.
* **Laporkan hasil apa adanya:** Jika perubahan preprocessing menurunkan akurasi atau tidak signifikan secara statistik ($p > 0.05$), jelaskan akar masalahnya secara objektif berdasarkan data (misal: hilangnya kata kunci sentimen seperti negasi saat stopword removal).

## 3. Visualisasi Berkualitas Publikasi (`matplotlib` / `seaborn`)
* **Bersih & terbaca:** Minimal resolusi `dpi=300` untuk ekspor gambar (`bbox_inches="tight"`). Gunakan ukuran font yang proporsional untuk judul, label sumbu, dan tick.
* **Label eksplisit:** Cantumkan nama metrik dan satuan pada sumbu (`X`, `Y`). Hapus *spines* atas dan kanan (`ax.spines[['top', 'right']].set_visible(False)`) untuk tampilan modern.
* **Hindari clutter:** Jangan biarkan teks label bertumpuk. Gunakan anotasi langsung di atas batang/titik data jika jumlah kategori sedikit.
* **Palet aksesibel:** Gunakan palet yang aman untuk buta warna (misal `viridis`, `cividis`, atau warna kontras terukur) alih-alih warna pelangi default.

## 4. Kebersihan Skrip Eksperimen
* Pisahkan konfigurasi (path file, parameter model, seed) di bagian atas skrip atau dictionary `CONFIG`.
* Simpan metrik dan hasil uji ke format terstruktur (`json` atau `csv`) agar mudah diaudit ulang tanpa menjalankan ulang seluruh eksperimen.
