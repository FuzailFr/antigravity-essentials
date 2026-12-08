# Panduan Keamanan & Audit Celah Berbasis Bukti (Security by Design)

**Author:** FuzailFr — https://github.com/FuzailFr  
**Referensi Metodologi:** Terinspirasi dari alur *source-first & trust-boundary verification* pada [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) (diringkas khusus agar tetap hemat token).

Panduan pencegahan celah keamanan saat menulis kode sekaligus metodologi audit tingkat tinggi (*zero false-positive*) tanpa membebani kuota token.

---

## 1. Metodologi Audit Hemat Token (*Source-First & Trust Boundary*)

Saat pengguna meminta audit keamanan atau pengecekan sebelum rilis, **jangan menebak dari nama file** dan **jangan membaca file UI/CSS yang tidak relevan**. Fokus hanya pada *entry point* (route, auth, middleware, query DB, handler upload/URL, dan config).

### Langkah Audit Terfokus (Single-Pass Efisien):
1. **Petakan Trust Boundary:** Tentukan pihak berhak akses rendah (*unauthenticated user*, user biasa, atau input eksternal) dan aset sensitif yang dilindungi (data user lain, saldo, token, eksekusi sistem).
2. **Lacak Source -> Sink:** Ikuti alur input dari titik masuk (*parsing, normalization, auth check*) hingga ke eksekusi akhir (*DB query, file system, HTTP fetch, state mutation*).
3. **Bandingkan Jalur Kembar (*Sibling Paths*):** Cek endpoint versi lama, fitur *batch/bulk*, *webhook*, *retry*, atau jalur error yang menghasilkan efek sama — sering kali kontrol auth hanya dipasang di endpoint utama dan lupa di jalur kembarnya.
4. **Uji Tantang Mandiri (*Self-Challenge Gate*):** Sebelum menyimpulkan temuan, verifikasi ulang kode untuk memastikan tidak ada middleware global, validasi skema, atau default framework yang sebenarnya sudah memblokir serangan tersebut.

### Aturan Ketat Pelaporan Temuan (Anti-False Positive):
* **Wajib Bukti Kode:** Setiap temuan harus menyertakan `File:Baris`, aktor pelaku, aset terdampak, dan alur eksploitasi nyata yang terlihat di kode.
* **Dilarang Membesar-Besarkan Dampak:** Jangan mengklaim crash biasa sebagai eksekusi kode jarak jauh (RCE), atau aksi pada data milik sendiri sebagai eskalasi hak akses.
* **Pisahkan Bug Nyata vs Saran Hardening:** Kekurangan *best practice* (misal belum ada header tertentu) tanpa jalur serangan nyata ke suatu aset harus dilabeli `[HARDENING]`, bukan `[HIGH]`.
* **Jujur Saat Tidak Terlihat (`[NEEDS_VALIDATION]`):** Jika kepastian celah bergantung pada konfigurasi di luar kode (misal aturan RLS Supabase di dashboard atau setting server/Nginx), tandai `[NEEDS_VALIDATION]` dan sebutkan tepat apa yang perlu dicek, tanpa mengarang tingkat keparahan.
* **Smallest Effective Fix:** Berikan perbaikan minimal yang langsung menutup celah pada *trust boundary* tersebut.

---

## 2. Pencegahan Celah Keamanan Populer (OWASP Essentials)

* **SQL / NoSQL Injection:** Wajib gunakan *parameterized queries* atau sanitasi ORM. Dilarang melakukan konkatenasi string pada query (`"SELECT ... WHERE id = " + id`).
* **Cross-Site Scripting (XSS):** Hindari rendering HTML mentah (`dangerouslySetInnerHTML`, `v-html`, `innerHTML`) kecuali telah disanitasi (misal DOMPurify). Terapkan `Content-Security-Policy` dan `X-Content-Type-Options: nosniff`.
* **Broken Auth & IDOR:** Validasi otorisasi mutlak di sisi server pada setiap request. Pastikan query selalu mengikat kepemilikan (`WHERE id = ? AND user_id = current_user.id`). Hash password dengan `Argon2id` atau `bcrypt`.
* **Supabase & Database RLS:** Jika memakai Supabase/PostgreSQL, wajib aktifkan **Row-Level Security (RLS)** dengan policy berbasis `auth.uid()` di tiap tabel, dan jangan pernah mengekspos `service_role` key ke client.
* **Rate Limiting Endpoint:** Terapkan rate limiting pada setiap endpoint sensitif/publik (auth, form, mutasi, AI proxy) untuk mencegah brute-force dan penyalahgunaan kuota.
* **CSRF:** Terapkan token CSRF untuk form berbasis session dan gunakan cookie `HttpOnly`, `Secure`, `SameSite=Lax/Strict`.
* **SSRF:** Jika server mengambil URL dari input pengguna, blokir alamat IP lokal/internal (`127.0.0.1`, `10.0.0.0/8`, `169.254.169.254`) dan batasi protokol ke `http/https`.

---

## 3. Pengelolaan Rahasia & Integrasi AI

* **Secrets:** Jangan pernah melakukan *hardcode* token, password, atau private key di kode sumber maupun riwayat Git. Gunakan `.env`, sediakan `.env.example` kosong, dan masukkan `.env` ke `.gitignore`.
* **Integrasi AI / LLM:**
  * Panggil API key AI hanya dari backend/server-side.
  * Perlakukan output AI sebagai data tidak tepercaya (validasi skema output seperti Zod sebelum masuk DB/eksekusi).
  * Pasang *timeout*, batas *rate-limit* (HTTP 429), serta isolasi input pengguna dari instruksi sistem untuk mencegah *prompt injection*.

---

## 4. Kejujuran Keamanan
Jangan pernah mengklaim kode "100% aman" atau "kebal retas". Bedakan secara tegas antara hasil peninjauan kode statis dan hasil pengujian penetrasi nyata di lingkungan runtime.
