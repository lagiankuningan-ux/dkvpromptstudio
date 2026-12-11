-- ============================================================
-- SETUP SUPABASE UNTUK DKV PROMPT STUDIO
-- Jalankan sekali di: Supabase Dashboard -> SQL Editor -> New query
-- ============================================================

create table if not exists public.hasil_kuis (
  id bigint generated always as identity primary key,
  nama text not null,
  topik text default '',
  pct int not null default 0,
  benar int default 0,
  total int default 0,
  bintang int default 0,
  tim text default '',
  badges text default '',
  tanggal date not null default current_date,
  dikirim timestamptz not null default now()
);

-- Keamanan tingkat baris (RLS):
-- siswa (anon) boleh MENYIMPAN hasil, boleh MEMBACA untuk peringkat,
-- tapi TIDAK bisa mengubah/menghapus -> nilai tidak bisa diedit setelah dikirim.
alter table public.hasil_kuis enable row level security;

drop policy if exists "siswa_insert" on public.hasil_kuis;
create policy "siswa_insert" on public.hasil_kuis
  for insert to anon with check (true);

drop policy if exists "baca_hasil" on public.hasil_kuis;
create policy "baca_hasil" on public.hasil_kuis
  for select to anon using (true);

create index if not exists hasil_kuis_nama_idx on public.hasil_kuis (nama);

-- SELESAI (bagian kuis). Bagian bank soal custom:
create table if not exists public.soal_custom (
  id bigint generated always as identity primary key,
  topik text not null,
  pertanyaan text not null,
  opsi text[] not null,
  jawaban int not null default 0,
  penjelasan text default '',
  created_at timestamptz not null default now()
);

alter table public.soal_custom enable row level security;

drop policy if exists "siswa_baca_soal" on public.soal_custom;
create policy "siswa_baca_soal" on public.soal_custom
  for select to anon using (true);

drop policy if exists "guru_tambah_soal" on public.soal_custom;
create policy "guru_tambah_soal" on public.soal_custom
  for insert to anon with check (true);

drop policy if exists "guru_hapus_soal" on public.soal_custom;
create policy "guru_hapus_soal" on public.soal_custom
  for delete to anon using (true);

-- Langkah berikutnya:
-- 1. Buka Settings -> API -> salin "Project URL" dan "anon public key"
-- 2. Tempel ke index.html pada baris: const SUPA_CFG = {url:'', anon:'', ...}
