-- 0001_init.sql — Skema tabel & RLS (AGENTS.md §4)
-- Jalankan via: supabase db push (atau SQL editor dashboard)

-- Kategori utama (4 kategori tetap dari price list + Mobility Aids)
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

-- == Row Level Security (AGENTS.md §4.1) ==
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
