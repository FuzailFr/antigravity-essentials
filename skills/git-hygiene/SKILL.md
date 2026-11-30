---
name: git-hygiene
description: Clean Git workflows, Conventional Commits, and safe repository hygiene. Use when staging changes, drafting commit messages, summarizing diffs, or auditing files before pushing.
---

# Git Hygiene — Conventional Commits & Clean History

**Creator:** FuzailFr — https://github.com/FuzailFr

Standar alur kerja Git agar riwayat commit rapi, atomik, bebas file sensitif atau artefak sampah, dan mengikuti format Conventional Commits tanpa basa-basi.

---

## 1. Inspeksi Sebelum Commit
Selalu jalankan pemeriksaan status dan diff sebelum menyusun pesan commit:
* Cek `git status` untuk memastikan tidak ada file yang tidak seharusnya ikut ter-commit.
* Cek `git diff --staged` (atau `git diff`) untuk memahami perubahan nyata pada kode, bukan menebak dari nama file.
* **Tolak file sensitif & sampah:** Pastikan `.env`, kredensial/API key, `.venv/`, `node_modules/`, `__pycache__/`, file cache sementara, dan dataset mentah berukuran raksasa sudah masuk `.gitignore`.

## 2. Format Conventional Commits
Gunakan struktur standar berikut:
```text
<type>(<optional-scope>): <imperative-summary>

[optional body explaining WHY, not WHAT]
```

**Tipe Commit yang Diizinkan:**
* `feat`: Menambah fitur atau kemampuan baru.
* `fix`: Memperbaiki bug atau perilaku yang salah.
* `refactor`: Mengubah struktur kode tanpa mengubah fungsionalitas eksternal.
* `docs`: Perubahan dokumentasi (`README.md`, komentar, panduan).
* `chore`: Pemeliharaan build, dependensi, atau konfigurasi (`.gitignore`, manifest).
* `test`: Menambah atau memperbaiki skrip pengujian.

**Aturan Penulisan Pesan:**
* Gunakan kata kerja imperatif (*add*, *fix*, *update*, *remove* — bukan *added* atau *fixing*).
* Batasi baris subjek maksimal 72 karakter, huruf kecil di awal ringkasan, tanpa titik di akhir.
* **Dilarang keras memakai emoji** atau kata-kata klise AI (*"update various files"*, *"make improvements"*).

## 3. Prinsip Commit Atomik
* Satu commit untuk satu tujuan logis yang utuh. Jangan mencampur perbaikan bug dengan perombakan format seluruh repositori dalam satu commit.
* Jangan pernah menjalankan `git push --force` ke branch utama (`main`/`master`) kecuali diminta secara eksplisit oleh pengguna.
