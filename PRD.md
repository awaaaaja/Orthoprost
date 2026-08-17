# PRD — Website Ade Orthoprost

**Versi:** 1.0
**Tanggal:** 17 Agustus 2026
**Klien:** Ade Saputra, Amd. OP — Ade Orthoprost, Padang
**Stack:** Vue 3 + Supabase (Auth + Postgres + Storage) + Vite
**Tema Desain:** Glassmorphism Klinis ("Bening seperti Poly Propylene") — lihat `DESIGN.md`

---

## 1. Latar Belakang & Masalah

Ade Orthoprost adalah usaha spesialis ortotik–prostetik (alat bantu gerak: brace, kaki palsu, tangan palsu) di Padang, Sumatera Barat, dikelola oleh Ade Saputra, Amd. OP. Saat ini:

- Daftar harga hanya berupa PDF/scan yang dikirim manual via WhatsApp.
- Tidak ada katalog visual (foto produk) yang bisa dilihat calon pasien/keluarga sebelum datang.
- Tidak ada kehadiran web sama sekali — hanya Instagram (@adeorthoprost, 357 followers).
- Update harga/bahan harus edit ulang dokumen Word/PDF setiap kali berubah.

**Tujuan produk:** website katalog + profil usaha yang (a) membangun kepercayaan pasien terhadap kompetensi & kualitas alat, (b) menyajikan katalog produk dengan harga & bahan yang transparan dan mudah dicari, (c) memudahkan kontak langsung ke WhatsApp, dan (d) punya admin panel agar Ade Saputra sendiri bisa update produk/harga/foto tanpa bantuan developer.

## 2. Target Pengguna

| Persona | Kebutuhan |
|---|---|
| **Pasien / Keluarga Pasien** | Cari tahu jenis alat bantu, kisaran harga, bahan, lihat foto produk, langsung chat WA untuk konsultasi/pesan |
| **Tenaga Medis / Faskes Perujuk** (dokter, fisioterapis, rumah sakit) | Cek ketersediaan jenis alat (mis. TLSO, AFO anak) untuk rujukan pasien |
| **Ade Saputra (Admin/Owner)** | Update harga, tambah/edit/hapus produk, upload foto produk, kelola kategori, tanpa perlu tahu coding |

## 3. Ruang Lingkup Fitur

### 3.1 Situs Publik (Public Site)

1. **Beranda (Hero + Ringkasan)**
   - Hero dengan headline yang menegaskan presisi & kepedulian (bukan template "Selamat Datang di Website Kami")
   - Ringkasan 4 kategori utama: Orthosis Ekstremitas Atas, Orthosis Ekstremitas Bawah, Orthosis Spinal, Prosthesis + Mobility Aids
   - Bagian "Kenapa Ade Orthoprost" — kompetensi (Amd. OP resmi), material berkualitas, pengalaman
   - CTA utama: tombol WhatsApp mengambang (floating WA button) di semua halaman

2. **Katalog Produk**
   - Grid/list produk dikelompokkan per kategori & sub-kategori (persis struktur PDF: SEWHO, WHO, SO, HO, HKAFO, KAFO, AFO, FO, KO, TLSO, LSO, CO, Upper/Lower Prosthesis, Mobility Aids)
   - Filter by kategori (tab), search by nama alat
   - Setiap kartu produk: foto, nama alat, harga (format Rupiah), bahan, badge kategori
   - Halaman detail produk (opsional tapi direkomendasikan): foto lebih besar, deskripsi, bahan, harga, tombol "Tanya via WhatsApp" yang membawa nama produk otomatis ke pesan WA (`wa.me` dengan prefilled text)
   - Catatan harga: *"Harga sewaktu-waktu dapat berubah, hubungi kami untuk info terkini"* — tampil jelas (bukan disembunyikan), sesuai disclaimer asli di PDF

3. **Tentang Kami**
   - Profil Ade Saputra, Amd. OP
   - Lingkup layanan (dari IG bio): produksi kaki palsu & tangan palsu, alat bantu ortopedi, rehabilitasi medis, tumbuh kembang anak, stroke/CP
   - Lokasi: Padang, Sumatera Barat

4. **Kontak**
   - Nomor WA: 081374000597 (klik-to-chat)
   - Link Instagram: instagram.com/adeorthoprost
   - Peta lokasi (jika alamat lengkap tersedia — perlu konfirmasi alamat detail ke klien)
   - Jam operasional (perlu konfirmasi ke klien)

### 3.2 Admin Panel (Protected Route `/admin`)

1. **Login Admin**
   - Supabase Auth (email + password), single admin role untuk fase awal (bisa diperluas multi-admin nanti)
   - Redirect otomatis ke `/admin/login` jika belum autentikasi

2. **Dashboard**
   - Ringkasan jumlah produk per kategori
   - Produk yang belum punya foto (checklist agar katalog lengkap visual)

3. **Manajemen Produk (CRUD)**
   - Tabel/list semua produk dengan pencarian & filter kategori
   - Tambah produk baru: nama alat, kategori, sub-kategori, harga, bahan, deskripsi, **upload foto** (drag & drop / pilih file), status aktif/nonaktif
   - Edit produk (termasuk ganti foto)
   - Hapus produk (dengan konfirmasi, soft-delete direkomendasikan: `is_active = false` daripada hard delete)
   - Upload foto: langsung ke Supabase Storage bucket `product-images`, preview sebelum simpan, kompresi/resize di sisi klien sebelum upload (maks dimensi & ukuran file dibatasi)

4. **Manajemen Kategori & Sub-kategori**
   - Kategori bersifat semi-tetap (4 kategori utama dari PDF), tapi sub-kategori (SEWHO, WHO, dst.) bisa ditambah/edit agar fleksibel untuk produk baru di masa depan

5. **Pengaturan Umum (opsional, fase 2)**
   - Edit nomor WA, jam operasional, teks "Tentang Kami" langsung dari admin panel (tanpa redeploy)

## 4. Model Data (Ringkasan — detail lengkap di `AGENTS.md`)

- `categories` — kategori utama (Upper Extremity Orthosis, Lower Extremity Orthosis, Orthosis Spinal, Prosthesis, Mobility Aids)
- `subcategories` — sub-kategori per kategori (SEWHO, WHO, SO, HO, HKAFO, KAFO, AFO, FO, KO, TLSO, LSO, CO, dll.), relasi ke `categories`
- `products` — nama alat, harga, bahan, deskripsi, foto (URL Storage), relasi ke `subcategories`, status aktif, urutan tampil
- `admins` — dikelola via Supabase Auth (tabel `auth.users` + tabel profil `admin_profiles` jika perlu nama tampilan)

## 5. Kebutuhan Non-Fungsional

- **Responsif penuh** — mayoritas pasien kemungkinan besar akses dari HP (perlu prioritas mobile-first)
- **Performa** — gambar produk di-lazy-load & dioptimasi (WebP, ukuran maks ditentukan di `AGENTS.md`)
- **Aksesibilitas dasar** — kontras teks cukup di atas panel kaca (glass panel sering jadi masalah kontras — jadi perhatian khusus di `DESIGN.md`), fokus keyboard terlihat
- **SEO dasar** — meta title/description per halaman, karena calon pasien kemungkinan cari via Google ("kaki palsu Padang", "brace scoliosis Padang", dll.)
- **Keamanan** — RLS Supabase: publik hanya bisa `SELECT` produk aktif; hanya admin terautentikasi yang bisa `INSERT/UPDATE/DELETE`
- **Harga sewaktu-waktu berubah** — bukan e-commerce, tidak ada checkout/pembayaran online di fase 1. Semua transaksi lanjut manual via WhatsApp.

## 6. Di Luar Cakupan (Out of Scope) — Fase 1

- Checkout / pembayaran online
- Sistem booking jadwal konsultasi otomatis
- Multi-bahasa (Inggris) — bisa fase 2
- Multi-admin dengan role berjenjang — fase 2
- Live chat di web (cukup WA click-to-chat)

## 7. Hal yang Perlu Dikonfirmasi ke Klien (Ade Saputra)

- Alamat lengkap klinik/bengkel untuk peta & halaman kontak
- Jam operasional
- Foto produk asli (PDF tidak berisi foto — katalog awal bisa tampil tanpa foto dengan placeholder ikon per kategori, foto ditambah bertahap lewat admin panel)
- Apakah harga di katalog publik ditampilkan apa adanya, atau sebagian kategori (mis. prostesis custom) ditandai "Hubungi untuk harga" — mengikuti pola PDF asli yang punya baris kosong ("……………") untuk item tertentu

## 8. Metrik Keberhasilan

- Admin (Ade Saputra) bisa menambah 1 produk baru + foto dalam < 3 menit tanpa bantuan developer
- Waktu muat halaman katalog < 2.5s di koneksi 4G biasa
- Rasio klik tombol WhatsApp dari halaman produk (jika dipasang analytics sederhana — opsional)
