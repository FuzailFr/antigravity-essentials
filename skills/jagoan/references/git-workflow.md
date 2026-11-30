# Panduan Git Workflow & Conventional Commits

**Author:** FuzailFr — https://github.com/FuzailFr

Standar pengelolaan repositori Git agar riwayat commit rapi, atomik, bebas file sensitif atau artefak sementara, dan konsisten mengikuti Conventional Commits.

---

## 1. Inspeksi Wajib Sebelum Commit
Lakukan pemeriksaan berikut sebelum menyusun pesan commit:
* Jalankan `git status` untuk memastikan hanya file yang relevan yang masuk staging.
* Jalankan `git diff --staged` (atau `git diff`) untuk memverifikasi perubahan nyata pada kode, bukan menebak dari nama file.
* **Cegah kebocoran file sensitif:** Pastikan `.env`, API key/token, `.venv/`, `node_modules/`, `__pycache__/`, cache sementara, dan dataset mentah berukuran besar terdaftar di `.gitignore`.

## 2. Format Conventional Commits
Gunakan struktur standar berikut:
```text
<type>(<optional-scope>): <imperative-summary>

[optional body explaining WHY, not WHAT]
```

**Tipe Commit Standar:**
* `feat`: Menambah fitur atau modul baru.
* `fix`: Memperbaiki bug atau perilaku tidak sesuai.
* `refactor`: Merapikan struktur internal tanpa mengubah fungsionalitas.
* `docs`: Pembaruan dokumentasi (`README.md`, panduan, catatan).
* `chore`: Pemeliharaan dependensi, konfigurasi build, `.gitignore`, atau manifest.
* `test`: Menambah atau memperbarui pengujian otomatis.

**Aturan Pesan Commit:**
* Gunakan kata kerja imperatif (*add*, *fix*, *update*, *remove*, *merge* — bukan *added* atau *updating*).
* Baris subjek maksimal 72 karakter, huruf kecil setelah tipe, tanpa titik di akhir kalimat.
* **Tanpa emoji atau frasa klise AI** (hindari *"update various files"* atau *"improve things"*).

## 3. Disiplin Commit & Branch
* **Commit atomik:** Satu commit untuk satu tujuan logis yang utuh; pisahkan refaktor besar dari perbaikan bug kecil.
* **Aman terhadap riwayat bersama:** Jangan pernah menjalankan `git push --force` ke branch utama (`main`/`master`) kecuali diminta secara eksplisit oleh pengguna.
