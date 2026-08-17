export interface PlaceholderPhoto {
  src: string
  alt: string
  caption: string
  credit: { name: string; url: string }
  span: string
}

const u = (id: string, w: number) =>
  `https://images.unsplash.com/${id}?q=80&w=${w}&auto=format&fit=crop`

// ponytail: placeholder via Unsplash API keys, ganti dengan foto asli lewat panel admin
export const ABOUT_PHOTO: PlaceholderPhoto = {
  src: u('photo-1706777163227-0f0eade9e932', 1100),
  alt: 'Teknisi ortotik menyesuaikan brace kaki kustom untuk pasien',
  caption: 'Pengerjaan custom di workshop',
  credit: { name: 'Tom Claes', url: 'https://unsplash.com/@tomspentys' },
  span: '5',
}

// ponytail: foto spesialis masih placeholder, ganti dengan foto asli Ade Saputra
export const SPECIALIST_PHOTO: PlaceholderPhoto = {
  src: u('photo-1581090465357-c8a1f71f0407', 900),
  alt: 'Spesialis ortotik prostetik melakukan penyesuaian alat bantu pada pasien',
  caption: 'Foto ilustrasi, akan diganti foto asli',
  credit: { name: 'ThisisEngineering', url: 'https://unsplash.com/@thisisengineering' },
  span: '5',
}

export const CONTACT_PHOTO: PlaceholderPhoto = {
  src: u('photo-1649751361457-01d3a696c7e6', 1100),
  alt: 'Dokter memeriksa kaki pasien saat sesi konsultasi',
  caption: 'Konsultasi dan evaluasi',
  credit: { name: 'yury kirillov', url: 'https://unsplash.com/@relievemassage' },
  span: '5',
}

// foto placeholder per kategori katalog, dipakai saat produk belum punya foto asli
export const CATEGORY_PHOTOS: Record<string, string> = {
  'upper-extremity-orthosis': u('photo-1541976844346-f18aeac57b06', 900),
  'lower-extremity-orthosis': u('photo-1706777248191-3e6bec8d2123', 900),
  'orthosis-spinal': u('photo-1649751361457-01d3a696c7e6', 900),
  prosthesis: u('photo-1581090465357-c8a1f71f0407', 900),
  'mobility-aids': u('photo-1760333334115-e75194471dd7', 900),
}

export function categoryPhoto(categorySlug: string | undefined): string | undefined {
  return categorySlug ? CATEGORY_PHOTOS[categorySlug] : undefined
}
export const HERO_PHOTO: PlaceholderPhoto = {
  src: u('photo-1706777248191-3e6bec8d2123', 1200),
  alt: 'Anak menggunakan orthosis kaki yang dicetak custom sesuai ukuran tubuhnya',
  caption: 'Ortotik pediatrik custom fit',
  credit: { name: 'Tom Claes', url: 'https://unsplash.com/@tomspentys' },
  span: '7',
}

// ponytail: 3 foto bergantian di background hero, ganti dengan foto asli via panel admin
export const HERO_PHOTOS: string[] = [
  u('photo-1706777248191-3e6bec8d2123', 2000),
  u('photo-1706777163227-0f0eade9e932', 2000),
  u('photo-1581090465357-c8a1f71f0407', 2000),
]

export const HOME_GALLERY: PlaceholderPhoto[] = [
  {
    src: u('photo-1706777163227-0f0eade9e932', 1400),
    alt: 'Teknisi ortotik menyesuaikan brace kaki berwarna biru',
    caption: 'Penyesuaian brace kustom',
    credit: { name: 'Tom Claes', url: 'https://unsplash.com/@tomspentys' },
    span: '7',
  },
  {
    src: u('photo-1760333334115-e75194471dd7', 900),
    alt: 'Atlet berlari menggunakan kaki prostetik',
    caption: 'Mobilitas dengan prostetik kaki',
    credit: { name: 'Vladyslav Tobolenko', url: 'https://unsplash.com/@tobolenkoph' },
    span: '5',
  },
  {
    src: u('photo-1581090465357-c8a1f71f0407', 900),
    alt: 'Insinyur memasang lengan prostetik pada pasien',
    caption: 'Perakitan prostetik lengan',
    credit: { name: 'ThisisEngineering', url: 'https://unsplash.com/@thisisengineering' },
    span: '4',
  },
  {
    src: u('photo-1649751361457-01d3a696c7e6', 900),
    alt: 'Dokter memeriksa kaki pasien saat konsultasi',
    caption: 'Evaluasi dan konsultasi klinis',
    credit: { name: 'yury kirillov', url: 'https://unsplash.com/@relievemassage' },
    span: '4',
  },
  {
    src: u('photo-1541976844346-f18aeac57b06', 900),
    alt: 'Pasien melakukan latihan fisioterapi mandiri',
    caption: 'Latihan pasca pemasangan',
    credit: { name: 'youssef naddam', url: 'https://unsplash.com/@youssefnaddam' },
    span: '4',
  },
]