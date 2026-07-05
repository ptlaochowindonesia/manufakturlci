-- =============================================================
-- Jalankan seluruh isi file ini di: Supabase Dashboard > SQL Editor > New Query > Run
-- =============================================================

create table if not exists app_storage (
  key         text primary key,
  value       jsonb not null,
  updated_at  timestamptz not null default now()
);

-- Aktifkan Row Level Security
alter table app_storage enable row level security;

-- CATATAN KEAMANAN:
-- Aplikasi ini memakai login sederhana di sisi client (untuk simulasi multi-role),
-- BUKAN Supabase Auth. Karena itu, policy di bawah mengizinkan siapa pun yang
-- memegang "anon key" untuk membaca & menulis data (supaya aplikasi tetap berfungsi
-- tanpa Supabase Auth). Ini cukup untuk demo / penggunaan internal terbatas,
-- TAPI TIDAK untuk aplikasi publik dengan data sensitif.
--
-- Jika ingin lebih aman: migrasikan ke Supabase Auth (email/password per pengguna)
-- dan ubah policy di bawah menjadi `auth.uid() is not null`.

create policy "Izinkan baca untuk semua (anon key)"
  on app_storage for select
  using (true);

create policy "Izinkan tulis untuk semua (anon key)"
  on app_storage for insert
  with check (true);

create policy "Izinkan update untuk semua (anon key)"
  on app_storage for update
  using (true);
