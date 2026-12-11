# 🚀 Panduan Online-kan DKV Prompt Studio
### (Kode di GitHub · Aplikasi di Vercel · Data di Supabase)

Isi paket `dkv-prompt-studio.zip` (4 file):

| File | Fungsi |
|---|---|
| `index.html` | Aplikasi utama (satu file, tanpa build) |
| `panel-guru.html` | Dashboard guru (statistik, CSV, bank soal custom) |
| `setup-supabase.sql` | Skema database Supabase (jalankan 1× saja) |
| `Jalankan-DKV.bat` | Jalankan lokal di Windows (opsional) |

> **Prinsip:** GitHub = penyimpan kode · Vercel = hosting statis (gratis) · Supabase = database online.
> Aplikasi ini **tidak perlu build/Node** — cukup upload file statis.

---

## LANGKAH 0 — Pakai lokal di komputer (tanpa online)

1. Ekstrak zip ke folder mana pun (mis. `D:\DKV`).
2. Klik ganda **`Jalankan-DKV.bat`**.
   - **Python terpasang** → app jalan di `http://localhost:8080` (disarankan; browser otomatis terbuka).
   - **Tanpa Python** → app dibuka langsung dari file (`file://`), tetap berfungsi penuh.
3. **Panel guru:** buka `http://localhost:8080/panel-guru.html` (mode server) atau klik ganda `panel-guru.html` (mode file).
4. Tutup jendela hitam untuk menghentikan server.

**Catatan lokal:**
- Semua fitur jalan offline: prompt, kuis, sprint, tantangan 100, sertifikat, badge, papan kelas, bank soal custom (yang sudah ter-cache).
- Kirim nilai ke Supabase tetap bisa dari file:// asal `SUPA_CFG` terisi & ada internet.
- Data tersimpan di browser komputer itu (localStorage) — tidak terlihat dari perangkat lain.

---

## LANGKAH 1 — Supabase (database online)

1. Daftar/login di **https://supabase.com** → **New project** (pilih region `Southeast Asia` / Singapore biar cepat).
   - Isi: nama project, database password, region.
   - Tunggu project jadi (~1 menit).
2. Buka **SQL Editor** → **New query** → paste **seluruh isi `setup-supabase.sql`** → klik **Run**.
   - Berhasil = muncul pesan sukses, tabel `hasil_kuis` dan `soal_custom` terbentuk.
3. Buka **Project Settings → API** (ikon ⚙) → salin dua hal ini:
   - **Project URL** → contoh: `https://abcdefgh.supabase.co`
   - **anon public key** → di bawah `anon` (panjang, diawali `eyJ...`)
4. Buka `index.html` dengan editor teks (Notepad/VS Code), caris baris:
   ```js
   const SUPA_CFG = {url:'', anon:'', table:'hasil_kuis'};
   ```
   Isi jadi (pakai URL & key milikmu):
   ```js
   const SUPA_CFG = {url:'https://abcdefgh.supabase.co', anon:'eyJ...tempel-key-disini...', table:'hasil_kuis'};
   ```
   💡 `panel-guru.html` **tidak perlu diedit** — URL & key diisi lewat form di halaman panel (tersimpan di browser).

### ⚠️ Penting (Supabase free tier)
- Project **gratis bisa pause** setelah ~1 minggu tidak ada aktivitas → buka lagi dashboard Supabase lalu **Restore** (data tetap aman).
- Anon key memang untuk client — keamanan dijamin **RLS** (sudah disiapkan di SQL).

---

## LANGKAH 2 — GitHub (simpan kode)

1. Login **https://github.com** → tombol **+** → **New repository**.
   - Nama: `dkv-prompt-studio` (atau bebas) → **Public** → **Create repository**.
2. Ekstrak zip di komputer → di halaman repo klik **Add file → Upload files** → seret ke-4 file:
   `index.html`, `panel-guru.html`, `setup-supabase.sql`, `Jalankan-DKV.bat`
3. Klik **Commit changes**.

> Setiap kali file berubah (mis. isi SUPA_CFG), upload versi barunya ke GitHub.

---

## LANGKAH 3 — Vercel (online-kan aplikasi)

**Cara A — via Dashboard (mudah):**
1. Login **https://vercel.com** → **Add New → Project**.
2. Import repository `dkv-prompt-studio` dari GitHub.
3. **Framework Preset: Other** · **Build Command: (kosongkan)** · **Output Directory: `.`** (root).
4. Klik **Deploy** → selesai. Dapat URL publik:
   `https://dkv-prompt-studio-xxx.vercel.app`
   - Bisa juga di-custom: Settings → Domains.

**Cara B — via terminal (tanpa import):**
```bat
npx vercel
```
Jalankan di folder hasil ekstrak → login → ikuti prompt (semua default) → dapat URL.

**Alternatif selain Vercel:** GitHub Pages (Settings → Pages → Deploy from branch → `main` / root) → URL: `https://<username>.github.io/dkv-prompt-studio/`.

---

## LANGKAH 4 — Pakai & Update

| Kegunaan | URL |
|---|---|
| Aplikasi siswa | `https://dkv-prompt-studio-xxx.vercel.app/` |
| Panel guru | `https://dkv-prompt-studio-xxx.vercel.app/panel-guru.html` |

- **Panel guru pertama kali:** isi Project URL + anon key Supabase di form panel → klik **Muat Data**.
- **Update aplikasi:** edit file → commit/upload ke GitHub → Vercel **auto redeploy** (± 30 detik).

---

## 🗂️ Di mana data disimpan?

| Data | Tempat |
|---|---|
| Kode & file aplikasi | **GitHub** |
| Aplikasi online | **Vercel** (hosting statis) |
| Nilai/hasil kuis + bank soal custom | **Supabase** (`hasil_kuis`, `soal_custom`) |
| Favorit, prompt custom, preset, galeri, papan kelas, sertifikat, badge | **localStorage** masing-masing perangkat |

> Catatan: data localStorage hanya terlihat di perangkat itu. Nilai kuis yang dikirim ke Supabase terlihat semua perangkat & terbaca panel guru.

---

## 🩺 Cek cepat kalau ada masalah

| Gejala | Penyebab / solusi |
|---|---|
| Toast "Supabase belum diatur — isi SUPA_CFG" | `SUPA_CFG` di index.html masih kosong → isi URL+key, upload ulang ke GitHub |
| Toast "Gagal kirim: ..." | URL/key salah, atau project Supabase paused → restore di dashboard Supabase |
| Panel guru "Gagal memuat" | Isi form kredensial panel dulu (URL + anon key) |
| Halaman 404 di Vercel | File tidak di root repo / deploy dari folder yang salah |
