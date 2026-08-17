# AGENTS.md — Panduan Teknis Agent (OpenCode) untuk Ade Orthoprost

Dokumen ini adalah acuan teknis untuk agent coding (OpenCode) saat mengeksekusi proyek. Ikuti alur stage-gated: **THINKING → BUILD → EKSEKUSI → REVIEW → PERBAIKI** di setiap sprint (lihat `SPRINTS.md`).

## 1. Prinsip Kerja

- Kode (nama variabel, fungsi, komponen, komentar kode) → **Bahasa Inggris**
- Dokumentasi (README, komentar di file `.md`, pesan commit) → **Bahasa Indonesia**
- Untuk keputusan teknis yang punya alternatif setara (mis. library form, library toast), **agent memutuskan langsung** sesuai stack yang sudah dipilih di bawah — tidak perlu bertanya balik kecuali benar-benar ambigu dan berdampak besar.
- Setiap tahap **EKSEKUSI** wajib diakhiri commit dengan pesan jelas per fitur, bukan satu commit raksasa di akhir sprint.

## 2. Stack Teknis Final

| Layer | Pilihan | Alasan |
|---|---|---|
| Frontend framework | **Vue 3** (Composition API, `<script setup>`) | Sesuai permintaan klien |
| Build tool | **Vite** | Standar Vue 3 modern |
| Routing | **Vue Router 4** | Routing publik + admin (guard) |
| State | **Pinia** | Store untuk auth admin & filter katalog |
| Styling | **Tailwind CSS** + CSS custom properties untuk token desain (lihat `DESIGN.md`) | Utility-first cocok untuk komponen glass yang butuh kontrol presisi (backdrop-filter, gradient) |
| Backend/DB | **Supabase** (Postgres + Auth + Storage) | Sesuai permintaan klien |
| ORM/query | **Supabase JS SDK** langsung (`@supabase/supabase-js`) | Proyek skala kecil-menengah, tidak perlu ORM tambahan (beda dari proyek Next.js Yang Mulia yang pakai Drizzle) |
| Validasi form | **Zod** | Konsisten dengan proyek lain Yang Mulia |
| Upload/kompresi gambar | **browser-image-compression** (npm) sebelum upload ke Supabase Storage | Hindari file besar dari HP admin |
| Icon | **lucide-vue-next** | Ringan, konsisten set ikon |
| Deploy | **Vercel** atau **Netlify** (frontend statis) | Supabase sudah hosted terpisah |

## 3. Struktur Folder

```
adeorthoprost-web/
├── src/
│   ├── assets/
│   │   └── styles/
│   │       ├── tokens.css        # semua CSS variable dari DESIGN.md
│   │       └── main.css
│   ├── components/
│   │   ├── ui/                   # GlassPanel.vue, GlassCard.vue, FittingLine.vue, WaButton.vue
│   │   ├── catalog/               # ProductCard.vue, CategoryTabs.vue, ProductGrid.vue
│   │   └── admin/                 # ProductForm.vue, ImageUploader.vue, ProductTable.vue
│   ├── views/
│   │   ├── public/
│   │   │   ├── HomeView.vue
│   │   │   ├── CatalogView.vue
│   │   │   ├── ProductDetailView.vue
│   │   │   ├── AboutView.vue
│   │   │   └── ContactView.vue
│   │   └── admin/
│   │       ├── LoginView.vue
│   │       ├── DashboardView.vue
│   │       ├── ProductListView.vue
│   │       └── ProductFormView.vue
│   ├── stores/
│   │   ├── auth.store.ts
│   │   └── catalog.store.ts
│   ├── composables/
│   │   ├── useSupabase.ts
│   │   └── useImageUpload.ts
│   ├── lib/
│   │   └── supabaseClient.ts
│   ├── router/
│   │   └── index.ts               # termasuk navigation guard admin
│   ├── types/
│   │   └── database.types.ts      # generated dari Supabase CLI
│   └── App.vue
├── supabase/
│   ├── migrations/                # SQL migration files
│   └── seed.sql                   # seed data dari price_list_sph.pdf
├── .env.example
├── PRD.md
├── DESIGN.md
├── AGENTS.md
├── SPRINTS.md
└── PROMPTS.md
```

## 4. Skema Database Supabase

```sql
-- Kategori utama (4 kategori tetap dari price list)
create table categories (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,           -- 'upper-extremity-orthosis', dst
  name text not null,                  -- 'Upper Extremity Orthosis'
  display_order int not null default 0,
  created_at timestamptz default now()
);

-- Sub-kategori (SEWHO, WHO, SO, HO, HKAFO, KAFO, AFO, FO, KO, TLSO, LSO, CO, dll.)
create table subcategories (
  id uuid primary key default gen_random_uuid(),
  category_id uuid references categories(id) on delete cascade,
  slug text not null,
  name text not null,                  -- 'Wrist Hand Orthosis / WHO'
  display_order int not null default 0,
  created_at timestamptz default now(),
  unique (category_id, slug)
);

-- Produk
create table products (
  id uuid primary key default gen_random_uuid(),
  subcategory_id uuid references subcategories(id) on delete restrict,
  name text not null,                  -- 'Cock Up Splint Dewasa'
  price numeric,                        -- null jika 'hubungi untuk harga' (mis. Hip Disarticulation Endo Skeletal)
  price_note text,                      -- override teks, mis. 'Mulai dari Rp 34.000.000'
  material text,                        -- 'Poly Propelene'
  description text,
  image_url text,                       -- public URL Supabase Storage
  is_active boolean not null default true,
  display_order int not null default 0,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Trigger updated_at
create or replace function set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger trg_products_updated_at
before update on products
for each row execute function set_updated_at();
```

### 4.1 Row Level Security (RLS)

```sql
alter table categories enable row level security;
alter table subcategories enable row level security;
alter table products enable row level security;

-- PUBLIK: hanya baca kategori & subkategori
create policy "public read categories" on categories
  for select using (true);

create policy "public read subcategories" on subcategories
  for select using (true);

-- PUBLIK: hanya baca produk aktif
create policy "public read active products" on products
  for select using (is_active = true);

-- ADMIN (authenticated): full access ke semua tabel
create policy "admin full access categories" on categories
  for all using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');

create policy "admin full access subcategories" on subcategories
  for all using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');

create policy "admin full access products" on products
  for all using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');
```

> Catatan: fase 1 hanya ada satu admin (Ade Saputra), jadi cukup `auth.role() = 'authenticated'`. Jika nanti butuh multi-admin dengan role berbeda, tambahkan tabel `admin_profiles` + cek role spesifik — **jangan** buat sekarang (YAGNI), sesuai out-of-scope di PRD.

### 4.2 Supabase Storage

```sql
-- Bucket 'product-images', public read
insert into storage.buckets (id, name, public) values ('product-images', 'product-images', true);

create policy "public read product images" on storage.objects
  for select using (bucket_id = 'product-images');

create policy "admin upload product images" on storage.objects
  for insert with check (bucket_id = 'product-images' and auth.role() = 'authenticated');

create policy "admin update product images" on storage.objects
  for update using (bucket_id = 'product-images' and auth.role() = 'authenticated');

create policy "admin delete product images" on storage.objects
  for delete using (bucket_id = 'product-images' and auth.role() = 'authenticated');
```

**Aturan gambar:** maks 2MB per file setelah kompresi client-side, format output WebP/JPEG, dimensi maks 1600px sisi terpanjang. Nama file: `{product_id}-{timestamp}.webp` untuk hindari cache-busting issue saat update foto.

## 5. Seed Data

Seed `supabase/seed.sql` diisi otomatis dari `price_list_sph.pdf`:
- 4 categories: Upper Extremity Orthosis, Lower Extremity Orthosis, Orthosis Spinal, Prosthesis (Lower + Upper) + Mobility Aids sebagai kategori ke-5
- ~13 subcategories sesuai tabel di PDF
- ~55 produk dengan harga & bahan persis dari PDF. Item dengan harga kosong di PDF (mis. "Hip Disarticulation Prothesis Endo Skeletal — ……………") diisi `price = null` dan `price_note = 'Hubungi untuk info harga'`

## 6. Environment Variables

```
# .env.example
VITE_SUPABASE_URL=
VITE_SUPABASE_ANON_KEY=
VITE_WA_NUMBER=6281374000597
VITE_IG_HANDLE=adeorthoprost
```

> `VITE_SUPABASE_ANON_KEY` aman untuk expose ke client (dilindungi RLS). **Jangan pernah** expose `service_role` key di frontend.

## 7. Konvensi Kode

- Komponen Vue: PascalCase file (`ProductCard.vue`), `<script setup lang="ts">` di semua komponen
- Composables: prefix `use` (`useImageUpload.ts`)
- Format harga: fungsi util `formatRupiah(value: number | null, note?: string): string` di `src/lib/format.ts`, dipakai konsisten di semua tempat (jangan duplikasi logika format di banyak komponen)
- Link WA: fungsi util `buildWaLink(productName?: string): string` yang generate `https://wa.me/{VITE_WA_NUMBER}?text=...` dengan pesan prefilled jika dari halaman produk
- Commit message: `feat:`, `fix:`, `chore:`, `docs:` prefix, Bahasa Indonesia untuk deskripsi, mis. `feat: tambah upload foto produk di admin panel`

## 8. Testing Minimum (Fase 1)

- Manual test checklist per sprint (bukan automated test penuh untuk fase awal, sesuai skala proyek)
- Wajib cek: RLS benar-benar memblokir insert dari akun anonim (test via browser console tanpa login)
- Wajib cek: upload foto besar (>5MB) dari HP tidak membuat form admin freeze
