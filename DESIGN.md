# DESIGN.md — Sistem Desain Ade Orthoprost

**Arah:** Glassmorphism Klinis — "Bening seperti Poly Propylene"
**Rasional:** Material asli yang dipakai Ade Orthoprost (Poly Propylene, Poly Ethylene, mika, spon bening) secara harfiah adalah plastik termoform tembus cahaya yang dibentuk mengikuti anatomi tubuh pasien. Panel kaca (glass panel) di seluruh UI meniru cara brace/orthosis "membungkus" struktur penyangga di baliknya — bukan tren visual kosong, tapi metafora langsung dari craft si klien. Setiap kartu produk = "cetakan bening" yang membungkus data teknis (harga, bahan) persis seperti orthosis membungkus anggota gerak.

Ini BUKAN glassmorphism generik ala dashboard SaaS (kartu putih transparan di atas gradient ungu-pink). Latar di sini gelap & klinis, aksennya logam & kulit, karena subjeknya adalah alat medis presisi, bukan aplikasi konsumer playful.

---

## 1. Token Warna

| Token | Hex | Penggunaan |
|---|---|---|
| `--bg-base` | `#0B1E2D` | Latar dasar (navy klinis sangat gelap) |
| `--bg-deep` | `#071420` | Ujung gradient mesh, area terdalam |
| `--bg-glow-teal` | `#1F5C57` | Radial glow lembut di background (efek cahaya menembus panel) |
| `--bg-glow-copper` | `#7A4A2E` | Radial glow sekunder, hangat |
| `--glass-fill` | `rgba(255,255,255,0.07)` | Fill panel kaca standar |
| `--glass-fill-hover` | `rgba(255,255,255,0.11)` | Fill saat hover/aktif |
| `--glass-border` | `rgba(255,255,255,0.16)` | Border tipis panel kaca |
| `--accent-copper` | `#C9835A` | Aksen utama — CTA, harga penting, ikon logam/duralumin |
| `--accent-copper-hover` | `#DE9A6E` | Hover state aksen utama |
| `--accent-teal` | `#3FBFAD` | Aksen sekunder — badge kategori, status aktif, link |
| `--accent-gold` | `#D9B26A` | Highlight harga dalam kartu produk |
| `--text-primary` | `#F3EFE9` | Judul, teks penting di atas latar gelap |
| `--text-secondary` | `#9FB3C8` | Body text, deskripsi |
| `--text-muted` | `#5E7185` | Caption, label kecil, disclaimer harga |
| `--danger` | `#E0725A` | Error, hapus produk |
| `--success` | `#5FBF8F` | Konfirmasi simpan di admin panel |

**Catatan kontras:** Karena panel kaca transparan di atas gradient gelap, WAJIB uji kontras teks (`--text-secondary` di atas `--glass-fill` composited dengan `--bg-base`) minimal rasio 4.5:1 untuk body text. Jangan taruh `--text-muted` untuk teks yang butuh dibaca cepat (nama produk, harga) — hanya untuk caption sekunder.

## 2. Tipografi

| Peran | Font | Alasan |
|---|---|---|
| **Display** (H1, hero headline) | **Fraunces** *tidak dipakai di sini* → **"Instrument Serif"** (Google Fonts) | Serif tipis dengan detail humanis-teknis, kesan presisi klinis + kehangatan personal, belum dipakai di proyek lain Yang Mulia sehingga identitas Ade Orthoprost tetap khas sendiri |
| **Body** | **Manrope** | Geometris, sangat terbaca di ukuran kecil, netral tapi hangat — cocok untuk deskripsi produk & UI admin |
| **Data/Angka** (harga, kode produk, label spek bahan) | **IBM Plex Mono** | Kesan "readout" alat ukur/spesifikasi teknis — dipakai KHUSUS untuk angka harga & label bahan agar terasa seperti label spesifikasi pada alat medis sungguhan |

**Skala tipe (rem, base 16px):**
- Display / H1: `3.5rem` / `4rem` (mobile/desktop), weight 500, line-height 1.05
- H2 (judul seksi): `2rem`, weight 500
- H3 (judul kartu/kategori): `1.25rem`, weight 600
- Body: `1rem`, weight 400, line-height 1.6
- Caption/label: `0.8125rem`, weight 500, letter-spacing 0.02em, uppercase untuk label kategori
- Harga (mono): `1.375rem`, weight 600

## 3. Efek Kaca (Glass Panel) — Spesifikasi Teknis

```css
.glass-panel {
  background: var(--glass-fill);
  border: 1px solid var(--glass-border);
  border-radius: 20px;
  backdrop-filter: blur(18px) saturate(140%);
  -webkit-backdrop-filter: blur(18px) saturate(140%);
  box-shadow:
    0 8px 32px rgba(0, 0, 0, 0.35),
    inset 0 1px 0 rgba(255, 255, 255, 0.12); /* highlight tepi atas, kesan tepi plastik bening */
}

.glass-panel:hover {
  background: var(--glass-fill-hover);
  border-color: rgba(255, 255, 255, 0.24);
  transform: translateY(-2px);
  transition: all 0.25s ease;
}
```

**Background dasar (gradient mesh, bukan warna solid):**
```css
body {
  background:
    radial-gradient(ellipse 60% 50% at 15% 10%, var(--bg-glow-teal) 0%, transparent 60%),
    radial-gradient(ellipse 50% 40% at 85% 90%, var(--bg-glow-copper) 0%, transparent 55%),
    linear-gradient(180deg, var(--bg-base) 0%, var(--bg-deep) 100%);
  background-attachment: fixed;
}
```

Aturan disiplin: **hanya elemen kartu, navbar, modal, dan panel form yang pakai `.glass-panel`**. Jangan glass-morph semuanya (tombol, badge kecil, dsb tetap solid/flat) — supaya efek kaca tetap terasa istimewa, bukan dekorasi berlebihan.

## 4. Elemen Signature: "Garis Ukur" (Fitting Line Motif)

Elemen unik pembeda halaman ini: garis tipis putus-putus (`stroke-dasharray`) dengan titik-titik kecil di ujungnya, meniru garis pengukuran teknis (seperti garis ukur pada gambar teknik/blueprint fitting orthosis). Dipakai secara **sangat terbatas**:

- Satu garis ukur horizontal di bawah headline hero, dengan label kecil mono di ujungnya (mis. "PRESISI × KENYAMANAN")
- Pemisah antar kategori di halaman katalog (bukan `<hr>` polos, tapi garis ukur dengan dua titik di ujung)
- **Tidak** dipakai berulang di setiap kartu produk — cukup di 2-3 titik kunci halaman supaya tetap jadi signature, bukan pola berulang yang melelahkan mata

```svg
<svg width="200" height="20" viewBox="0 0 200 20">
  <line x1="0" y1="10" x2="200" y2="10" stroke="var(--accent-copper)" stroke-width="1" stroke-dasharray="1 6" stroke-linecap="round"/>
  <circle cx="0" cy="10" r="2.5" fill="var(--accent-copper)"/>
  <circle cx="200" cy="10" r="2.5" fill="var(--accent-copper)"/>
</svg>
```

## 5. Layout — Wireframe ASCII

### 5.1 Beranda (Desktop)

```
┌──────────────────────────────────────────────────────┐
│ [logo] Ade Orthoprost      Katalog  Tentang  Kontak   │ ← navbar glass, sticky
├──────────────────────────────────────────────────────┤
│                                                        │
│   Presisi yang                    ┌────────────┐      │
│   Menopang Langkah                │  (foto/     │      │
│   Anda Kembali.                   │   ilustrasi │      │
│                                    │   brace)    │      │
│   Spesialis ortotik & prostetik   │  glass frame│      │
│   custom-fit di Padang.           └────────────┘      │
│   ┈┈┈┈┈┈┈┈┈┈┈ PRESISI × KENYAMANAN ┈┈┈┈┈┈┈┈┈┈┈       │
│   [ Konsultasi via WhatsApp → ]                       │
│                                                        │
├──────────────────────────────────────────────────────┤
│  4 Kategori (glass cards, grid 4 kolom desktop /       │
│  1 kolom mobile-scroll horizontal)                     │
│  [Ekstrem. Atas] [Ekstrem. Bawah] [Spinal] [Prostesis] │
├──────────────────────────────────────────────────────┤
│  Kenapa Ade Orthoprost — 3 poin singkat + ikon         │
├──────────────────────────────────────────────────────┤
│  Footer glass: kontak, IG, jam operasional             │
└──────────────────────────────────────────────────────┘
        [●WA] ← floating action button, pojok kanan bawah, semua halaman
```

### 5.2 Katalog Produk

```
┌──────────────────────────────────────────────────────┐
│ [Tab] Semua | Ekst.Atas | Ekst.Bawah | Spinal | Protesa│ ← tab kategori, style "indeks klinis"
│ [Search: cari nama alat...]                            │
├──────────────────────────────────────────────────────┤
│ ┈┈┈ WRIST HAND ORTHOSIS / WHO ┈┈┈  (garis ukur pemisah)│
│ ┌────────┐ ┌────────┐ ┌────────┐                       │
│ │ foto   │ │ foto   │ │ foto   │  grid responsif        │
│ │ Cock Up│ │ Cock Up│ │ ...    │  3 kol desktop /       │
│ │ Anak   │ │ Dewasa │ │        │  2 kol tablet /        │
│ │ PP     │ │ PP     │ │        │  1 kol mobile          │
│ │ Rp600rb│ │ Rp1,2jt│ │        │  (harga = mono, gold)  │
│ └────────┘ └────────┘ └────────┘                       │
├──────────────────────────────────────────────────────┤
│ *Harga sewaktu-waktu dapat berubah — muted, tapi jelas │
└──────────────────────────────────────────────────────┘
```

### 5.3 Admin — Form Tambah/Edit Produk

```
┌──────────────────────────────────────────┐
│ Tambah Produk                        [X]  │
├────────────────────────────────────────��─┤
│ ┌──────────────┐  Nama Alat: [________]   │
│ │  drop foto   │  Kategori:  [▾ pilih  ]  │
│ │  di sini atau│  Sub-kat:   [▾ pilih  ]  │
│ │  klik upload │  Harga:     [Rp______]   │
│ │  (preview    │  Bahan:     [________]   │
│ │   langsung)  │  Deskripsi: [________]   │
│ └──────────────┘  Status:    [● Aktif ]   │
│                                            │
│           [ Batal ]   [ Simpan Produk ]   │
└────────────────────────────────────────────┘
```

## 6. Komponen Kunci & Perilaku

- **Kartu produk**: `.glass-panel`, hover → naik 2px + border lebih terang + foto sedikit zoom (`scale(1.03)`, transisi 0.3s). Harga selalu pojok kanan bawah kartu, warna `--accent-gold`, font mono.
- **Badge kategori**: pil kecil solid (bukan glass) dengan warna teal, teks uppercase mono kecil.
- **Tombol WhatsApp mengambang**: solid `--accent-copper`, bentuk pil dengan ikon WA, ada micro-pulse animasi halus (bukan bounce berlebihan) agar tetap terlihat tanpa mengganggu.
- **Tab kategori**: gaya "indeks map klinis" — garis bawah tipis yang bergeser (`transition: transform`) ke tab aktif, bukan background block penuh.
- **Empty state admin** (kategori tanpa produk / upload gagal): pesan lugas dalam suara sistem, bukan permintaan maaf berlebihan — mis. *"Belum ada produk di kategori ini. Tambahkan produk pertama."*

## 7. Motion — Terbatas & Bertujuan

- Page load hero: fade + slide-up halus 400ms untuk headline dan panel foto (stagger 100ms)
- Scroll reveal kategori: fade-in saat masuk viewport, sekali saja (tidak berulang)
- Hover kartu: translateY + border brighten, 250ms ease
- **Hormati `prefers-reduced-motion`**: semua animasi di atas dinonaktifkan/diganti fade instan jika user mengaktifkan reduced motion

## 8. Ringkasan Anti-Generik (Self-Critique)

| Default AI generik | Yang dihindari di sini |
|---|---|
| Cream bg + serif kontras tinggi + aksen terracotta `#D97757` | Latar navy gelap gradient mesh, bukan cream |
| Near-black + neon hijau/vermillion tunggal | Dua aksen hangat-dingin (copper + teal), bukan neon tunggal |
| Broadsheet hairline, radius 0 | Radius besar (20px) khas glass, karena metafora bahan plastik bening yang lentur |
| Glass generik ala dashboard SaaS ungu-pink | Glass di atas navy klinis + glow logam/teal, terasa medis-presisi bukan playful |
| Angka 01/02/03 dekoratif | Tidak dipakai — struktur kategori PDF asli sudah bermakna (SEWHO, WHO, dst.), tidak perlu penomoran artifisial |
