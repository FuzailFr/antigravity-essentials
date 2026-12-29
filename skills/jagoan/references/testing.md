# Panduan Testing Otomatis (Pytest, Vitest & Playwright)

**Author:** FuzailFr — https://github.com/FuzailFr

Standar pengujian otomatis yang fokus pada perilaku nyata, *edge cases*, dan pencegahan regresi tanpa menulis tes basa-basi.

---

## 1. Prioritas Apa yang Harus Dites
Jangan buang waktu menulis tes untuk *getter/setter* sepele. Prioritaskan:
* **Logika Bisnis & Edge Cases:** Input kosong, angka batas (`0`, negatif, nilai maksimum), duplikasi, dan format tidak valid.
* **Trust Boundary & Otorisasi:** Pastikan user tanpa izin mendapat `401/403` dan tidak bisa mengakses data milik user lain (IDOR).
* **Alur Kritis End-to-End (E2E):** Login, pembuatan/mutasi data utama, dan integrasi API penting.

## 2. Disiplin Penulisan Tes (`Pytest` / `Vitest` / `Playwright`)
* **Jangan melonggarkan asersi (*relaxed assertions*):** Jangan pernah mengubah ekspektasi tes hanya agar tes yang gagal terlihat lulus. Perbaiki bug di kode utamanya.
* **Mock seperlunya saja:** Mock hanya layanan eksternal berbayar/jaringan luar (payment gateway, LLM API); jangan memalsukan logika yang justru sedang diuji.
* **Playwright (UI/Web):** Gunakan selector berbasis peran (`getByRole`, `getByLabel`) alih-alih CSS class yang rapuh, dan hindari `waitForTimeout()` statis.
* **Isolasi Tes:** Setiap tes harus dapat dijalankan acak/paralel tanpa bergantung pada urutan tes lain atau meninggalkan data sampah.

## 3. Kejujuran Verifikasi
* Jalankan suite tes yang relevan **setelah edit terakhir**.
* Laporkan cakupan tes secara jujur (misal: *"12/12 unit test lulus dengan mock API"*), bukan mengklaim seluruh aplikasi telah teruji penuh jika baru sebagian yang dijalankan.
