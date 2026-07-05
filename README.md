# PlyOps — Sistem Manajemen Produksi Plywood

Aplikasi web manajemen produksi plywood: login multi-role, tracking 12 tahap
produksi, master data, persediaan, QC, dan laporan. Data disimpan di database
gratis **Supabase**, aplikasi di-hosting gratis di **Vercel** (atau Netlify).

Total waktu setup: ±15–20 menit, semua gratis, tidak perlu kartu kredit.

---

## BAGIAN 1 — Setup Database Gratis (Supabase)

1. Buka **https://supabase.com** → klik **Start your project** → daftar/login
   (bisa pakai akun GitHub atau Google, gratis, tanpa kartu kredit).
2. Klik **New Project**.
   - Isi nama project (contoh: `plyops`)
   - Buat password database (simpan, tidak akan dipakai langsung tapi wajib diisi)
   - Pilih region terdekat (contoh: Singapore)
   - Klik **Create new project** dan tunggu ±2 menit sampai project siap.
3. Setelah project siap, buka menu **SQL Editor** di sidebar kiri.
4. Klik **New query**, lalu copy-paste **seluruh isi file `schema.sql`**
   (disertakan dalam paket ini), lalu klik **Run**.
   → Ini akan membuat tabel `app_storage` tempat semua data aplikasi disimpan.
5. Buka menu **Project Settings** (ikon gear) → **API**.
   Catat dua nilai ini:
   - **Project URL** (contoh: `https://abcdefgh.supabase.co`)
   - **anon public key** (kunci panjang, aman untuk dipakai di frontend)

Selesai — database gratis Anda sudah siap.

---

## BAGIAN 2 — Upload Kode ke GitHub

1. Buat akun gratis di **https://github.com** bila belum punya.
2. Klik **New repository** → beri nama (contoh: `plyops-app`) → **Create repository**.
3. Upload semua file dalam paket ini ke repo tersebut. Cara termudah tanpa
   command line: di halaman repo GitHub, klik **Add file → Upload files**,
   lalu drag-and-drop seluruh isi folder proyek ini (kecuali folder
   `node_modules` jika ada), lalu klik **Commit changes**.

   *(Jika biasa pakai git: `git init`, `git add .`, `git commit -m "init"`,
   `git remote add origin <url-repo-anda>`, `git push -u origin main`.)*

---

## BAGIAN 3 — Deploy Gratis ke Vercel

1. Buka **https://vercel.com** → **Sign Up** → pilih **Continue with GitHub**
   (gratis, tanpa kartu kredit).
2. Klik **Add New... → Project**.
3. Pilih repo `plyops-app` yang tadi dibuat → klik **Import**.
4. Vercel akan otomatis mendeteksi ini sebagai proyek **Vite**. Sebelum klik
   Deploy, buka bagian **Environment Variables** dan tambahkan dua baris ini
   (nilainya dari Bagian 1 langkah 5):

   | Name | Value |
   |---|---|
   | `VITE_SUPABASE_URL` | `https://xxxxx.supabase.co` |
   | `VITE_SUPABASE_ANON_KEY` | `isi-anon-key-anda` |

5. Klik **Deploy**. Tunggu ±1 menit.
6. Setelah selesai, Anda akan mendapat URL publik gratis seperti:
   `https://plyops-app.vercel.app` — ini alamat aplikasi Anda yang sudah online.

### Alternatif: Netlify (jika lebih suka)
1. Buka **https://app.netlify.com** → **Sign up** dengan GitHub.
2. **Add new site → Import an existing project** → pilih repo `plyops-app`.
3. Build command: `npm run build` — Publish directory: `dist`.
4. Di **Site settings → Environment variables**, tambahkan
   `VITE_SUPABASE_URL` dan `VITE_SUPABASE_ANON_KEY` seperti di atas.
5. Klik **Deploy site**.

---

## BAGIAN 4 — Selesai, Login

Buka URL yang diberikan Vercel/Netlify. Login dengan akun demo bawaan:

| Username | Password | Peran |
|---|---|---|
| admin | admin123 | Administrator |
| ppic | ppic123 | PPIC / Kepala Produksi |
| operator | operator123 | Operator Produksi |
| qc | qc123 | Staff QC |
| gudang | gudang123 | Staff Gudang |
| owner | owner123 | Owner / Manajemen |

Setiap kali dijalankan pertama kali, aplikasi otomatis mengisi data contoh
(master bahan baku, produk, mesin, dsb.) ke database Supabase Anda. Setelah
itu semua perubahan (input produksi, stok, QC, dst.) tersimpan permanen di
Supabase dan bisa diakses dari perangkat mana pun lewat URL yang sama.

---

## Catatan Penting Soal Keamanan

- Login di aplikasi ini adalah pengecekan sederhana di sisi browser (cocok
  untuk penggunaan internal/tim kecil), **bukan** sistem autentikasi tingkat
  produksi. Password tersimpan sebagai teks biasa di database.
- Siapa pun yang punya `anon key` bisa membaca/menulis data (lihat
  penjelasan di `schema.sql`). Untuk penggunaan internal dengan akses
  terbatas, ini biasanya cukup — tapi **jangan gunakan untuk data rahasia
  atau publik luas** tanpa upgrade ke Supabase Auth + password terenkripsi.
- Free tier Supabase: cukup besar untuk skala kecil–menengah (500MB
  database, 2 project aktif). Free tier Vercel: bandwidth & build generous
  untuk penggunaan internal perusahaan kecil.

## Menjalankan di Komputer Sendiri (opsional)

```bash
npm install
cp .env.example .env   # lalu isi dengan URL & anon key Supabase Anda
npm run dev
```
