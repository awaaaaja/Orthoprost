# Ade Orthoprost — Website Katalog

Website katalog produk ortotik & prostetik untuk Ade Orthoprost (spesialis ortotik prostetik di Padang, Sumatera Barat). Dibangun dengan Vue 3 + Supabase, deploy statis di Vercel.

**Live:** https://adeorthoprost-web.vercel.app

## Fitur

### Publik
- **Beranda** — hero full-bleed dengan foto bergantian, kategori utama, tautan cepat
- **Katalog** — daftar produk per kategori/subkategori, pencarian, skeleton loading, filter
- **Detail produk** — info harga & bahan, tombol tanya via WhatsApp dengan pesan otomatis
- **Tentang** — profil spesialis (Ade Saputra, Amd. OP), lingkup layanan, alur pengerjaan, peta Google Maps
- **Kontak** — info kontak, tombol WhatsApp & Instagram

### Admin (`/admin`)
- Login email/password via Supabase Auth (route guard)
- Dashboard — statistik ringkas
- Kelola produk — tabel, cari, aktif/nonaktif, hapus
- Form produk — tambah/edit, pilih kategori & subkategori, upload foto dengan kompresi otomatis di browser (WebP, maks 2MB, 1600px)
- Pengaturan — ganti password & email

## Stack

| Layer | Pilihan |
|---|---|
| Frontend | Vue 3 (Composition API, `<script setup>`) + TypeScript |
| Build | Vite |
| Routing | Vue Router 4 |
| State | Pinia |
| Styling | Tailwind CSS + custom properties (`src/assets/styles/tokens.css`) |
| Backend/DB | Supabase (Postgres + Auth + Storage), RLS aktif |
| Validasi | Zod |
| Upload gambar | browser-image-compression |
| Ikon | lucide-vue-next |
| Animasi | @vueuse/motion |

## Setup Lokal

```bash
npm install
cp .env.example .env.local   # isi kredensial Supabase
npm run dev                  # http://localhost:5173
```

### Environment Variables

| Variabel | Keterangan |
|---|---|
| `VITE_SUPABASE_URL` | URL proyek Supabase |
| `VITE_SUPABASE_ANON_KEY` | Anon key (aman untuk frontend, dilindungi RLS) |
| `VITE_WA_NUMBER` | Nomor WhatsApp tanpa `+`, contoh `6281374000597` |
| `VITE_IG_HANDLE` | Username Instagram, contoh `adeorthoprost` |

Jangan pernah menaruh `service_role` key di frontend. Lihat `AGENTS.md` untuk panduan teknis lengkap.

## Scripts

```bash
npm run dev        # dev server
npm run build      # type-check (vue-tsc -b) + build produksi
npm run preview    # preview build lokal
```

## Struktur Folder

```
src/
├── assets/styles/      # tokens desain + CSS global
├── components/
│   ├── ui/             # GlassPanel, GlassCard, FittingLine, WaButton
│   ├── catalog/        # ProductCard, CategoryTabs, ProductGrid
│   └── admin/          # AdminShell, ImageUploader, ProductTable
├── views/
│   ├── public/         # Home, Catalog, ProductDetail, About, Contact
│   └── admin/          # Login, Dashboard, ProductList, ProductForm, Settings
├── stores/             # auth.store, catalog.store
├── composables/        # useSupabase, useImageUpload
├── lib/                # supabaseClient, format, homePhotos
├── router/             # route + guard admin
└── types/              # tipe database
supabase/
├── migrations/         # SQL migration (tabel, RLS, storage)
└── seed.sql            # seed data dari price list
```

## Database

Skema inti: `categories` → `subcategories` → `products`, plus trigger `updated_at` dan Row Level Security (publik hanya baca produk aktif; admin `authenticated` full access). Bucket storage `product-images` (public read, admin write). Detail skema & policy ada di `AGENTS.md` bagian 4.

## Deploy

Frontend statis, deploy di Vercel (atau Netlify):

```bash
vercel --prod
```

`vercel.json` / `netlify.toml` sudah berisi fallback SPA untuk Vue Router.

## Catatan Operasional

- **Akun admin test:** `test-admin@example.org` / `TesAdmin456` — segera ganti dengan akun admin asli melalui Supabase Dashboard.
- **Domain:** placeholder `https://adeorthoprost.id/` masih dipakai di `robots.txt`, `sitemap.xml`, canonical, dan og:image — ganti saat domain final tersedia, lalu daftarkan ke Google Search Console.
- **Foto:** foto produk/spesialis masih placeholder (Unsplash) — upload foto asli lewat panel admin.

## Dokumentasi Terkait

- `PRD.md` — product requirements
- `DESIGN.md` — token desain & panduan visual
- `SPRINTS.md` — rencana sprint & progres
- `AGENTS.md` — panduan teknis agent (stack, skema DB, konvensi)