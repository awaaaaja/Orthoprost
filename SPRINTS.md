# SPRINTS.md — Rencana Eksekusi Ade Orthoprost

Setiap sprint mengikuti gate: **THINKING → BUILD → EKSEKUSI → REVIEW → PERBAIKI**. Tidak lanjut ke sprint berikutnya sebelum REVIEW sprint berjalan disetujui (atau PERBAIKI selesai).

---

## Sprint 0 — Fondasi Proyek

**THINKING**
- Konfirmasi ulang dengan klien: alamat lengkap, jam operasional, kebijakan tampil harga custom/kosong (lihat PRD §7)
- Finalisasi struktur kategori/subkategori final dari PDF

**BUILD**
- Init proyek Vite + Vue 3 + TypeScript + Tailwind
- Setup project Supabase (buat project baru, catat URL & anon key)
- Buat migration SQL sesuai `AGENTS.md` §4 (categories, subcategories, products, RLS, storage bucket)
- Setup `tokens.css` dari `DESIGN.md` §1–2 (semua CSS variable warna & load font Google Fonts: Instrument Serif, Manrope, IBM Plex Mono)

**EKSEKUSI**
- Jalankan migration ke Supabase
- Jalankan seed data dari `price_list_sph.pdf` (55 produk, 13 subkategori, 4-5 kategori)
- Setup routing dasar (`vue-router`) dengan placeholder view kosong untuk semua halaman di PRD §3

**REVIEW**
- Cek: semua tabel & RLS aktif di Supabase dashboard
- Cek: query `select * from products` dari client anon berhasil (baca), `insert` dari anon gagal (RLS bekerja)
- Cek: seed data cocok 1:1 dengan PDF (spot-check 10 item acak)

**PERBAIKI**
- Perbaiki data seed yang salah ketik/salah kategori jika ditemukan saat review

---

## Sprint 1 — Komponen UI Dasar & Sistem Desain

**THINKING**
- Tentukan komponen `ui/` mana yang reusable di public + admin (GlassPanel, WaButton) vs khusus satu sisi

**BUILD**
- Bangun `GlassPanel.vue`, `GlassCard.vue` sesuai spesifikasi CSS di `DESIGN.md` §3
- Bangun `FittingLine.vue` (SVG signature element, §4)
- Bangun `WaButton.vue` (floating action button + varian inline di halaman produk)
- Bangun layout dasar: `AppHeader.vue` (navbar glass sticky), `AppFooter.vue`

**EKSEKUSI**
- Implementasi di halaman kosong sebagai showcase sementara (`/dev-preview` route, dihapus sebelum production)
- Pastikan responsif: navbar collapse jadi hamburger di mobile, tetap glass style

**REVIEW**
- Screenshot semua komponen di desktop & mobile viewport, cek kontras teks (§1 catatan kontras di `DESIGN.md`)
- Cek `prefers-reduced-motion` dihormati (disable transisi hover/scroll-reveal)

**PERBAIKI**
- Adjust opacity/blur jika kontras teks kurang dari 4.5:1
- Hapus route `/dev-preview` setelah lolos review

---

## Sprint 2 — Situs Publik: Beranda & Katalog

**THINKING**
- Tulis copy final hero (headline, subheadline) — hindari template "Selamat Datang", gunakan nada dari `DESIGN.md` (presisi + kepedulian)
- Tentukan strategi placeholder foto untuk produk yang belum ada foto asli (ikon kategori generik dengan style glass, bukan gambar rusak/broken image)

**BUILD**
- `HomeView.vue`: hero + ringkasan 4 kategori + "Kenapa Ade Orthoprost" + footer
- `CatalogView.vue`: tab kategori, search bar, grid produk dikelompokkan per subkategori dengan `FittingLine` sebagai pemisah
- `ProductCard.vue`: foto/placeholder, nama, badge kategori, harga (format Rupiah via `formatRupiah`)
- `ProductDetailView.vue`: foto besar, deskripsi, bahan, harga, tombol WA dengan pesan prefilled nama produk

**EKSEKUSI**
- Hubungkan ke Supabase: fetch categories/subcategories/products aktif via `catalog.store.ts` (Pinia)
- Implementasi search (client-side filter cukup untuk skala ~55 produk) dan filter tab kategori
- Implementasi lazy-load gambar (`loading="lazy"`, atau `IntersectionObserver` composable)

**REVIEW**
- Cek semua 55 produk tampil benar dengan kategori yang sesuai
- Cek search & filter berfungsi untuk kasus tanpa hasil (empty state jelas, sesuai nada suara di `DESIGN.md` §6)
- Cek tombol WA dari halaman produk membawa nama produk yang benar ke pesan WA
- Test di koneksi throttled (Slow 4G di DevTools) — waktu muat katalog

**PERBAIKI**
- Optimasi jika waktu muat > 2.5s (kompres asset, cek ukuran font-loading)

---

## Sprint 3 — Situs Publik: Tentang & Kontak

**THINKING**
- Finalisasi copy "Tentang Kami" berdasar info IG bio + konfirmasi klien (kompetensi Amd. OP, lingkup layanan)

**BUILD**
- `AboutView.vue`, `ContactView.vue`
- Integrasi peta (jika alamat tersedia — pakai embed Google Maps atau `places_map` sesuai data klien)

**EKSEKUSI**
- Hubungkan info kontak (WA, IG, alamat, jam operasional) — untuk fase 1 hardcode di `.env` / config, bukan dari database (sesuai PRD §3.2.5, pengaturan dinamis adalah fase 2)

**REVIEW**
- Cek semua link (WA, IG) berfungsi dan membuka target benar
- Cek copy sudah direview/disetujui klien (bukan draft AI mentah)

**PERBAIKI**
- Revisi copy sesuai feedback klien

---

## Sprint 4 — Admin Panel: Auth & Dashboard

**THINKING**
- Konfirmasi email admin yang akan didaftarkan sebagai user Supabase Auth pertama (Ade Saputra)

**BUILD**
- `LoginView.vue` dengan form email/password, styling glass konsisten tapi lebih sederhana (bukan hero-style)
- `auth.store.ts`: state session, login, logout
- Navigation guard di `router/index.ts`: semua route `/admin/*` kecuali `/admin/login` wajib session aktif
- `DashboardView.vue`: ringkasan jumlah produk per kategori, daftar produk tanpa foto

**EKSEKUSI**
- Buat user admin pertama langsung via Supabase Dashboard (bukan self-register — tidak ada form signup publik demi keamanan)
- Implementasi guard & redirect logic
- Implementasi dashboard query (count per kategori, filter `image_url is null`)

**REVIEW**
- Cek: akses `/admin/dashboard` tanpa login redirect ke `/admin/login`
- Cek: setelah login, refresh halaman tetap authenticated (session persist)
- Cek: logout benar-benar clear session

**PERBAIKI**
- Perbaiki edge case session expired saat sedang isi form panjang (auto-save draft ke localStorage sebagai mitigasi, opsional)

---

## Sprint 5 — Admin Panel: CRUD Produk + Upload Foto

**THINKING**
- Tentukan UX upload: drag-drop + klik pilih file, preview sebelum submit, progress indicator saat upload

**BUILD**
- `ProductListView.vue`: tabel produk dengan search, filter kategori, aksi edit/hapus/toggle aktif
- `ProductForm.vue`: form tambah/edit sesuai wireframe `DESIGN.md` §5.3, validasi Zod (nama wajib, harga numerik atau kosong+catatan, kategori wajib)
- `ImageUploader.vue`: drag-drop area, preview, kompresi client-side (`browser-image-compression`), progress bar

**EKSEKUSI**
- Implementasi create/update/delete produk via Supabase SDK
- Implementasi upload ke Storage bucket `product-images`, simpan public URL ke kolom `image_url`
- Implementasi soft-delete (`is_active = false`) sebagai default tombol "Hapus", dengan opsi hard-delete terpisah untuk kasus salah input total

**REVIEW**
- Cek: tambah produk baru dengan foto muncul langsung di katalog publik tanpa refresh manual (reactive store atau minimal refetch)
- Cek: edit harga produk existing tersimpan dan tampil benar (format Rupiah)
- Cek: upload foto besar dari HP (test real device) tidak freeze form
- Cek: RLS mencegah user anon melakukan insert/update meski tahu endpoint

**PERBAIKI**
- Perbaiki bug apa pun dari hasil review sebelum sprint ditutup

---

## Sprint 6 — Polish, QA, & Deploy

**THINKING**
- Checklist final sebelum go-live: SEO meta, favicon, error page 404, loading states

**BUILD**
- Tambah meta title/description per halaman (`vue-meta` atau manual `useHead`)
- 404 page dengan gaya konsisten (glass panel + pesan lugas + tombol kembali ke beranda)
- Loading skeleton untuk katalog (glass shimmer, bukan spinner generik — konsisten tema)

**EKSEKUSI**
- Full regression test manual: semua flow publik + admin
- Deploy ke Vercel/Netlify, hubungkan env vars production
- Setup custom domain (jika klien punya) atau subdomain sementara

**REVIEW**
- Test end-to-end di device asli klien (HP Ade Saputra) — pastikan admin panel nyaman dipakai dari HP, bukan cuma desktop
- Cek semua 55 produk + kategori tampil benar di production
- Cek performa production build (Lighthouse mobile score)

**PERBAIKI**
- Perbaikan terakhir berdasar hasil test di device klien
- Serah terima: dokumentasi singkat cara pakai admin panel (bisa jadi 1-pager terpisah jika diminta)
