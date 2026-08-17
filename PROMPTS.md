# PROMPTS.md — Prompt OpenCode per Sprint

Gunakan prompt di bawah secara berurutan per sprint. Setiap prompt sudah mengasumsikan `PRD.md`, `DESIGN.md`, `AGENTS.md`, `SPRINTS.md` berada di root proyek dan bisa dibaca agent. Jalankan gate THINKING → BUILD secara manual/diskusi singkat sebelum trigger prompt EKSEKUSI di bawah.

---

## Sprint 0 — Fondasi Proyek

```
Baca PRD.md, DESIGN.md, dan AGENTS.md di root proyek ini.

Inisialisasi proyek Vue 3 + TypeScript + Vite + Tailwind CSS bernama "adeorthoprost-web"
sesuai struktur folder di AGENTS.md §3.

Lalu buat:
1. File migration SQL di supabase/migrations/0001_init.sql berisi persis skema tabel
   categories, subcategories, products beserta RLS policies dari AGENTS.md §4.
2. File supabase/migrations/0002_storage.sql untuk setup bucket 'product-images'
   dan storage policies dari AGENTS.md §4.2.
3. File supabase/seed.sql yang mengisi:
   - 5 categories: Upper Extremity Orthosis, Lower Extremity Orthosis, Orthosis Spinal,
     Prosthesis, Mobility Aids
   - Seluruh subcategories dan products PERSIS sesuai data pada price_list_sph.pdf
     (semua item dengan harga, bahan yang sudah saya ekstrak sebelumnya di PRD.md).
     Untuk item yang harganya kosong di PDF asli (Hip Disarticulation Prothesis
     Endo Skeletal), isi price = NULL dan price_note = 'Hubungi untuk info harga'.
4. src/assets/styles/tokens.css berisi SEMUA CSS custom property dari DESIGN.md §1
   (warna) ditambah @import Google Fonts untuk Instrument Serif, Manrope, IBM Plex Mono
   dari DESIGN.md §2.
5. .env.example sesuai AGENTS.md §6.
6. Setup vue-router dengan semua route kosong (placeholder <template><div>TODO</div></template>)
   untuk halaman di PRD.md §3.1 dan §3.2.

Jangan implementasi logic bisnis dulu — sprint ini murni fondasi.
```

---

## Sprint 1 — Komponen UI Dasar

```
Baca DESIGN.md §1-6 secara lengkap sebelum mulai.

Bangun komponen berikut di src/components/ui/, tulis dalam <script setup lang="ts">:

1. GlassPanel.vue — wrapper generik dengan style .glass-panel persis dari DESIGN.md §3
   (termasuk hover state), menerima slot default dan prop opsional `noHover: boolean`.

2. GlassCard.vue — turunan GlassPanel khusus untuk kartu (produk/kategori), menerima
   props: image?, title, subtitle?, dan slot untuk footer (harga/badge).

3. FittingLine.vue — komponen SVG signature element dari DESIGN.md §4 (garis putus-putus
   dengan titik di ujung), menerima prop `label?: string` yang tampil di tengah garis
   dengan font mono kecil, warna --accent-copper.

4. WaButton.vue — tombol WhatsApp, dua varian via prop `variant: 'floating' | 'inline'`.
   floating = fixed position pojok kanan bawah dengan micro-pulse animation halus.
   inline = tombol biasa di dalam konten. Terima prop `message?: string` untuk pesan
   prefilled, generate link via composable buildWaLink dari AGENTS.md §7.

5. AppHeader.vue — navbar sticky pakai GlassPanel, logo teks "Ade Orthoprost" (font
   Instrument Serif), menu: Beranda, Katalog, Tentang, Kontak. Di mobile < 768px,
   collapse jadi hamburger menu yang membuka dropdown glass panel di bawah navbar.

6. AppFooter.vue — glass panel berisi info kontak singkat, link IG, copyright.

WAJIB: tambahkan CSS media query prefers-reduced-motion di tokens.css yang menonaktifkan
semua transition/animation di komponen-komponen ini.

Setelah semua komponen jadi, buat halaman sementara src/views/DevPreview.vue yang
menampilkan semua komponen di atas untuk saya screenshot dan review. Daftarkan sebagai
route /dev-preview.
```

---

## Sprint 2 — Beranda & Katalog

```
Baca PRD.md §3.1 poin 1-2 dan DESIGN.md §5.1-5.2 (wireframe beranda & katalog).

1. Buat src/stores/catalog.store.ts (Pinia) dengan actions fetchCategories(),
   fetchSubcategories(), fetchActiveProducts(), computed groupedBySubcategory,
   dan state searchQuery + selectedCategorySlug untuk filter.

2. Buat src/lib/format.ts berisi fungsi formatRupiah(value: number | null,
   note?: string): string sesuai AGENTS.md §7.

3. Implementasi HomeView.vue:
   - Hero dengan headline "Presisi yang Menopang Langkah Anda Kembali." dan subheadline
     singkat tentang spesialis ortotik-prostetik custom-fit di Padang
   - FittingLine dengan label "PRESISI × KENYAMANAN" di bawah headline
   - WaButton variant inline sebagai CTA utama hero
   - Grid 4 kategori (GlassCard) yang link ke /katalog?kategori={slug}
   - Section "Kenapa Ade Orthoprost" — 3 poin singkat (tenaga Amd. OP resmi,
     material berkualitas, custom-fit sesuai kebutuhan pasien)

4. Implementasi CatalogView.vue:
   - Tab kategori (baca dari query param ?kategori=) dan search bar
   - Render produk dikelompokkan per subcategory, dengan FittingLine sebagai pemisah
     antar grup berisi label nama subkategori
   - ProductCard.vue menampilkan foto (atau placeholder ikon kategori jika image_url
     null — jangan tampilkan broken image icon), nama, badge kategori (teal pill),
     harga pakai formatRupiah dalam font mono warna gold
   - Empty state jelas saat hasil search kosong: "Tidak ada alat yang cocok dengan
     pencarian [query]. Coba kata kunci lain."
   - Footer disclaimer: "Harga sewaktu-waktu dapat berubah. Hubungi kami untuk info
     harga terkini." — tampil jelas, bukan tersembunyi

5. Implementasi ProductDetailView.vue (route /produk/:id):
   - Foto besar, nama, badge kategori, harga, bahan, deskripsi
   - WaButton inline dengan message otomatis: "Halo, saya ingin tanya tentang
     [nama produk]"

Gunakan lazy loading (loading="lazy") untuk semua <img> produk.
```

---

## Sprint 3 — Tentang & Kontak

```
Baca PRD.md §3.1 poin 3-4.

1. Implementasi AboutView.vue: profil Ade Saputra, Amd. OP, lingkup layanan (produksi
   kaki palsu & tangan palsu, alat bantu ortopedi, rehabilitasi medis, tumbuh kembang
   anak, layanan pasien stroke/CP), lokasi Padang, Sumatera Barat. Gunakan copy yang
   sudah saya konfirmasi -- [SAYA AKAN ISI COPY FINAL DI SINI SETELAH REVIEW].

2. Implementasi ContactView.vue: nomor WA klik-to-chat, link Instagram
   @adeorthoprost, alamat (isi dari .env atau config jika belum ada peta), jam
   operasional. Style konsisten GlassPanel.

Jangan hardcode nomor WA/IG langsung di komponen -- ambil dari import.meta.env
sesuai AGENTS.md §6.
```

---

## Sprint 4 — Admin Auth & Dashboard

```
Baca AGENTS.md §2 dan PRD.md §3.2 poin 1-2.

1. Buat src/stores/auth.store.ts (Pinia): state user/session, actions login(email,
   password), logout(), init() untuk restore session saat app load, dan getter
   isAuthenticated.

2. Buat src/router/index.ts navigation guard: semua route yang path-nya diawali
   /admin kecuali /admin/login memerlukan authStore.isAuthenticated true, redirect
   ke /admin/login jika tidak.

3. Implementasi LoginView.vue: form email + password dalam GlassPanel, validasi
   sederhana, tampilkan pesan error lugas jika login gagal ("Email atau kata sandi
   salah." -- bukan pesan error mentah dari Supabase).

4. Implementasi DashboardView.vue: card ringkasan jumlah produk per kategori (query
   count dari Supabase), dan list produk dengan image_url null sebagai reminder
   untuk admin melengkapi foto.

Setelah selesai, JANGAN buat form signup publik -- user admin dibuat manual via
Supabase Dashboard sesuai AGENTS.md §2 dan SPRINTS.md Sprint 4.
```

---

## Sprint 5 — CRUD Produk & Upload Foto

```
Baca PRD.md §3.2 poin 3 dan DESIGN.md §5.3 (wireframe form admin).

1. Install browser-image-compression.

2. Buat src/composables/useImageUpload.ts: menerima File, kompres ke maks 1600px
   sisi terpanjang dan target ukuran <2MB, convert ke WebP, upload ke Supabase
   Storage bucket 'product-images' dengan nama file {product_id}-{timestamp}.webp,
   return public URL. Sertakan progress state (idle/compressing/uploading/done/error).

3. Buat src/components/admin/ImageUploader.vue: drag-drop area (GlassPanel) + input
   file fallback, preview gambar sebelum upload final, progress bar saat upload,
   pesan error jelas jika file terlalu besar/format tidak didukung.

4. Buat src/components/admin/ProductForm.vue: form sesuai wireframe DESIGN.md §5.3,
   field nama alat, kategori (select), subkategori (select bergantung kategori
   terpilih), harga (input angka, boleh kosong + price_note manual), bahan,
   deskripsi, ImageUploader, toggle status aktif. Validasi pakai Zod: nama wajib
   min 3 karakter, kategori & subkategori wajib, harga jika diisi harus angka positif.

5. Implementasi ProductListView.vue: tabel/list semua produk (termasuk nonaktif)
   dengan search + filter kategori, kolom aksi Edit / Nonaktifkan-Aktifkan / Hapus
   Permanen. Tombol "Hapus" default melakukan soft-delete (is_active = false) dengan
   dialog konfirmasi; sediakan aksi terpisah "Hapus Permanen" untuk hard-delete dengan
   konfirmasi ganda (ketik nama produk untuk konfirmasi).

6. Hubungkan semua ke Supabase SDK langsung (insert/update/delete di tabel products),
   pastikan setelah create/update sukses, catalog.store di sisi publik akan
   menampilkan data terbaru (refetch atau shared reactive state).

Test manual sebelum lapor selesai: pastikan RLS benar-benar menolak insert dari
session anon (buka console browser tanpa login, coba insert langsung via
supabase-js, harus gagal).
```

---

## Sprint 6 — Polish, QA, Deploy

```
Baca SPRINTS.md Sprint 6 secara lengkap.

1. Tambahkan meta title/description dinamis per route (gunakan @vueuse/head atau
   manual document.title watch) sesuai konten masing-masing halaman.

2. Buat NotFoundView.vue (404) bergaya GlassPanel, pesan lugas "Halaman tidak
   ditemukan." dengan tombol kembali ke Beranda.

3. Buat loading skeleton (shimmer effect dalam glass style, bukan spinner generik)
   untuk CatalogView.vue saat data produk masih fetching.

4. Hapus route /dev-preview dan komponen DevPreview.vue yang dipakai di Sprint 1.

5. Siapkan konfigurasi deploy untuk Vercel (vercel.json jika perlu rewrite untuk SPA
   routing) dan daftar environment variables yang perlu di-set di dashboard Vercel
   sesuai .env.example.

6. Jalankan build production (npm run build) dan laporkan ukuran bundle, warning
   apa pun yang muncul.

Setelah build sukses, saya akan deploy manual dan lakukan test akhir di HP saya.
```

---

## Catatan Penggunaan

- Jalankan prompt secara berurutan; jangan lompat sprint.
- Setiap selesai satu prompt, lakukan REVIEW manual sesuai checklist di `SPRINTS.md` sebelum lanjut ke prompt sprint berikutnya.
- Jika ada keputusan desain/teknis baru yang muncul di tengah eksekusi dan tidak tercakup di `DESIGN.md`/`AGENTS.md`, update dokumen tersebut dulu agar tetap jadi single source of truth, baru lanjut coding.
