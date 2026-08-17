<script setup lang="ts">
import { onMounted } from 'vue'
import { Accessibility, ArrowUpRight, BadgeCheck, Bone, Footprints, Hand, PersonStanding, Ruler, ShieldCheck } from 'lucide-vue-next'
import { useCatalogStore } from '../../stores/catalog.store'
import GlassPanel from '../../components/ui/GlassPanel.vue'
import FittingLine from '../../components/ui/FittingLine.vue'
import WaButton from '../../components/ui/WaButton.vue'
import { HERO_PHOTO, HOME_GALLERY } from '../../lib/homePhotos'

const store = useCatalogStore()

onMounted(() => {
  store.fetchAll()
})

const categoryIcons: Record<string, typeof Hand> = {
  'upper-extremity-orthosis': Hand,
  'lower-extremity-orthosis': Footprints,
  'orthosis-spinal': Accessibility,
  prosthesis: Bone,
  'mobility-aids': PersonStanding,
}

function categoryIcon(slug: string) {
  return categoryIcons[slug] ?? Hand
}

const reasons = [
  {
    icon: BadgeCheck,
    title: 'Kompetensi resmi',
    text: 'Dikelola Ade Saputra, Amd. OP, spesialis ortotik prostetik dengan latar belakang medis.',
  },
  {
    icon: ShieldCheck,
    title: 'Material teruji',
    text: 'Poly Propelene, Poly Ethylene, Dural Aluminium, hingga komponen import Ottobock.',
  },
  {
    icon: Ruler,
    title: 'Custom-fit presisi',
    text: 'Setiap alat dicetak mengikuti ukuran dan anatomi pasien, bukan produk jadi generik.',
  },
]
</script>

<template>
  <div class="home">
    <section class="home__hero">
      <div class="home__hero-copy">
        <img
          src="/logo-ade-orthoprost.png"
          alt="Ade Orthoprost"
          class="home__hero-logo"
          width="318"
          height="483"
        />
        <h1 class="home__title">
          Presisi yang<br />Menopang <em>Langkah</em><br />Anda Kembali
        </h1>
        <div class="home__fitting">
          <FittingLine label="PRESISI × KENYAMANAN" />
        </div>
        <p class="home__subtitle">
          Spesialis ortotik dan prostetik custom-fit di Padang. Kaki palsu, tangan palsu, brace,
          dan alat bantu ortopedi, dibuat untuk tubuh Anda.
        </p>
        <div class="home__cta">
          <WaButton variant="inline" />
          <RouterLink to="/katalog" class="home__cta-link">Lihat Katalog</RouterLink>
        </div>
      </div>

      <GlassPanel v-motion-fade class="home__hero-panel" aria-hidden="true">
        <figure class="home__hero-figure">
          <img
            :src="HERO_PHOTO.src"
            :alt="HERO_PHOTO.alt"
            class="home__hero-photo"
            width="1200"
            height="1500"
            fetchpriority="high"
          />
          <figcaption class="home__hero-caption">
            <span class="home__hero-caption-label">FITTING LINE / PRODUK CUSTOM</span>
            <span class="home__hero-caption-note">{{ HERO_PHOTO.caption }}</span>
          </figcaption>
        </figure>
      </GlassPanel>
    </section>

    <section class="home__cats" aria-label="Kategori produk">
      <h2 class="home__h2">Kategori Produk</h2>
      <div v-if="store.loading" class="home__skeleton-grid">
        <div v-for="i in 4" :key="i" class="home__skeleton-card" />
      </div>
      <p v-else-if="store.error" class="home__error">{{ store.error }}</p>
      <div v-else class="home__cats-grid">
        <RouterLink
          v-for="(cat, i) in store.categories"
          :key="cat.id"
          v-motion-rise :delay="(i % 3) * 0.1"
          :to="`/katalog?kategori=${cat.slug}`"
          class="home__cat-card"
        >
          <span class="home__cat-icon" aria-hidden="true">
            <component :is="categoryIcon(cat.slug)" :size="22" />
          </span>
          <span class="home__cat-body">
            <span class="home__cat-name">{{ cat.name }}</span>
            <span class="home__cat-count">{{ store.subcategoriesOf(cat.id).length }} jenis alat</span>
          </span>
          <ArrowUpRight :size="18" class="home__cat-arrow" aria-hidden="true" />
        </RouterLink>
      </div>
    </section>

    <section class="home__gallery" aria-label="Galeri pekerjaan">
      <h2 class="home__h2">Dokumentasi Pekerjaan</h2>
      <div class="home__gallery-grid">
        <figure
          v-for="(p, i) in HOME_GALLERY"
          :key="p.src"
          v-motion-rise :delay="(i % 3) * 0.1"
          class="home__gallery-card"
          :style="{ gridColumn: `span ${p.span}` }"
        >
          <img
            :src="p.src"
            :alt="p.alt"
            class="home__gallery-photo"
            loading="lazy"
            decoding="async"
          />
          <figcaption class="home__gallery-caption">
            <span class="home__gallery-caption-text">{{ p.caption }}</span>
            <a
              :href="p.credit.url"
              target="_blank"
              rel="noopener noreferrer"
              class="home__gallery-credit"
            >
              Foto: {{ p.credit.name }}
            </a>
          </figcaption>
        </figure>
      </div>
      <p class="home__gallery-note">
        Foto placeholder dari Unsplash. Foto asli akan diunggah melalui panel admin.
      </p>
    </section>

    <section class="home__why">
      <h2 class="home__h2">Kenapa Ade Orthoprost</h2>
      <div class="home__why-grid">
        <GlassPanel v-for="r in reasons" :key="r.title" v-motion-rise class="home__why-card">
          <span class="home__why-icon-wrap" aria-hidden="true">
            <component :is="r.icon" :size="24" class="home__why-icon" />
          </span>
          <h3 class="home__why-title">{{ r.title }}</h3>
          <p class="home__why-text">{{ r.text }}</p>
        </GlassPanel>
      </div>
      <p class="home__why-more">
        Ingin tahu lebih jauh tentang layanan kami? Baca profil lengkap di halaman
        <RouterLink to="/tentang" class="home__why-link">tentang kami</RouterLink>.
      </p>
    </section>
  </div>
</template>

<style scoped>
.home {
  max-width: 1280px;
  margin: 0 auto;
  padding: 3rem 1.25rem 0;
}

.home__hero {
  display: grid;
  grid-template-columns: 1fr;
  gap: 2rem;
  align-items: center;
  padding-bottom: 3.5rem;
}

@media (min-width: 768px) {
  .home__hero {
    grid-template-columns: 3fr 2fr;
  }
}

.home__title {
  font-family: var(--font-display);
  font-size: var(--text-display-mobile);
  font-weight: 400;
  line-height: 1.02;
  letter-spacing: -0.015em;
  margin: 0 0 1.5rem;
  text-wrap: balance;
  animation: home-fade-up 0.4s ease both;
}

.home__title em {
  font-style: italic;
  color: var(--accent-primary);
}

.home__hero-logo {
  width: min(190px, 70%);
  height: auto;
  display: block;
  margin-bottom: 1.5rem;
  animation: home-fade-up 0.4s ease both;
}

@media (min-width: 768px) {
  .home__title {
    font-size: var(--text-display-desktop);
  }
}

.home__fitting {
  animation: home-fade-up 0.4s 0.1s ease both;
}

.home__subtitle {
  margin: 1.25rem 0 1.5rem;
  color: var(--text-secondary);
  font-size: 1.125rem;
  line-height: 1.6;
  max-width: 46ch;
  animation: home-fade-up 0.4s 0.2s ease both;
}

.home__cta {
  display: flex;
  align-items: center;
  gap: 1.25rem;
  flex-wrap: wrap;
  animation: home-fade-up 0.4s 0.3s ease both;
}

.wa-button--inline {
  padding: 0.8rem 1.5rem;
  font-size: 0.9375rem;
}

.home__cta-link {
  color: var(--accent-primary);
  font-weight: 600;
  text-decoration: none;
  padding: 0.5rem 0;
}

.home__cta-link:hover {
  color: var(--accent-primary-hover);
}

.home__hero-panel {
  padding: 0.75rem;
  animation: home-fade-up 0.4s 0.2s ease both;
}

.home__hero-figure {
  margin: 0;
  position: relative;
  border-radius: 16px;
  overflow: hidden;
  aspect-ratio: 4 / 5;
}

.home__hero-photo {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}

.home__hero-caption {
  position: absolute;
  inset: auto 0 0 0;
  display: flex;
  flex-direction: column;
  gap: 0.35rem;
  padding: 1.75rem 1.25rem 1.25rem;
  background: linear-gradient(to top, rgba(13, 18, 24, 0.72), transparent);
}

.home__hero-caption-label {
  font-family: var(--font-mono);
  font-size: 0.7rem;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: rgba(255, 255, 255, 0.8);
}

.home__hero-caption-note {
  color: #fff;
  font-weight: 600;
  font-size: 0.9375rem;
}

@keyframes home-fade-up {
  from {
    opacity: 0;
    transform: translateY(14px);
  }
  to {
    opacity: 1;
    transform: none;
  }
}

.home__cats,
.home__gallery,
.home__why {
  padding: 0 0 3.5rem;
}

.home__h2 {
  font-size: var(--text-h2);
  font-weight: 500;
  margin: 0 0 1.5rem;
}

.home__cats-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.25rem;
}

.home__cat-card {
  display: flex;
  align-items: center;
  gap: 1rem;
  padding: 1.25rem 1.5rem;
  background: var(--glass-fill);
  border: 1px solid var(--glass-border);
  border-radius: var(--radius-card);
  backdrop-filter: blur(18px) saturate(140%);
  -webkit-backdrop-filter: blur(18px) saturate(140%);
  box-shadow: var(--shadow-card), inset 0 1px 0 rgba(255, 255, 255, 0.9);
  text-decoration: none;
  color: inherit;
  transition: background 0.25s ease, border-color 0.25s ease, transform 0.25s ease;
}

.home__cat-card:hover {
  background: var(--glass-fill-hover);
  border-color: rgba(46, 107, 79, 0.35);
  transform: translateY(-2px);
}

.home__cat-icon {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 2.75rem;
  height: 2.75rem;
  flex-shrink: 0;
  border-radius: var(--radius-inner);
  background: var(--accent-soft);
  color: var(--accent-primary);
  transition: background 0.25s ease;
}

.home__cat-card:hover .home__cat-icon {
  background: var(--accent-soft-strong);
}

.home__cat-body {
  display: flex;
  flex-direction: column;
  gap: 0.2rem;
  min-width: 0;
}

.home__cat-name {
  font-weight: 600;
  font-size: 1rem;
  line-height: 1.35;
}

.home__cat-count {
  color: var(--text-muted);
  font-family: var(--font-mono);
  font-size: 0.75rem;
  text-transform: uppercase;
  letter-spacing: 0.06em;
}

.home__cat-arrow {
  margin-left: auto;
  flex-shrink: 0;
  color: var(--text-muted);
  transition: color 0.25s ease, transform 0.25s ease;
}

.home__cat-card:hover .home__cat-arrow {
  color: var(--accent-primary);
  transform: translate(2px, -2px);
}

.home__skeleton-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.25rem;
}

.home__skeleton-card {
  height: 120px;
  border-radius: 20px;
  background: var(--glass-fill);
  animation: home-shimmer 1.4s ease-in-out infinite;
}

@keyframes home-shimmer {
  0%,
  100% {
    opacity: 1;
  }
  50% {
    opacity: 0.55;
  }
}

.home__error {
  color: var(--danger);
}

.home__gallery-grid {
  display: grid;
  grid-template-columns: repeat(12, 1fr);
  gap: 1.25rem;
}

@media (max-width: 767px) {
  .home__gallery-grid {
    grid-template-columns: 1fr;
  }
  .home__gallery-card {
    grid-column: span 1 !important;
  }
}

.home__gallery-card {
  margin: 0;
  position: relative;
  border-radius: 20px;
  overflow: hidden;
  border: 1px solid var(--glass-border);
  background: var(--glass-fill);
  aspect-ratio: var(--gallery-ratio, 4 / 5);
}

.home__gallery-card:nth-child(1),
.home__gallery-card:nth-child(2) {
  --gallery-ratio: 16 / 10;
}

.home__gallery-photo {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
  transition: transform 0.5s ease;
}

.home__gallery-card:hover .home__gallery-photo {
  transform: scale(1.03);
}

.home__gallery-caption {
  position: absolute;
  inset: auto 0 0 0;
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  padding: 1.5rem 1.25rem 1.1rem;
  background: linear-gradient(to top, rgba(13, 18, 24, 0.68), transparent);
}

.home__gallery-caption-text {
  color: #fff;
  font-weight: 600;
  font-size: 0.9375rem;
}

.home__gallery-credit {
  color: rgba(255, 255, 255, 0.75);
  font-family: var(--font-mono);
  font-size: 0.6875rem;
  text-decoration: none;
  white-space: nowrap;
}

.home__gallery-credit:hover {
  color: #fff;
  text-decoration: underline;
}

.home__gallery-note {
  margin: 1rem 0 0;
  color: var(--text-muted);
  font-size: 0.8125rem;
}

.home__why-grid {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1.25rem;
}

@media (min-width: 768px) {
  .home__why-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

.home__why-more {
  margin: 1.25rem 0 0;
  color: var(--text-secondary);
  font-size: 0.9375rem;
}

.home__why-link {
  color: var(--accent-primary);
  text-decoration: none;
  font-weight: 600;
}

.home__why-link:hover {
  color: var(--accent-primary-hover);
}

.home__why-card {
  padding: 1.75rem;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  gap: 0.85rem;
}

.home__why-icon-wrap {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 3rem;
  height: 3rem;
  border-radius: var(--radius-inner);
  background: var(--accent-soft);
}

.home__why-icon {
  color: var(--accent-primary);
}

.home__why-title {
  margin: 0;
  font-size: var(--text-h3);
  font-weight: 600;
}

.home__why-text {
  margin: 0;
  color: var(--text-secondary);
  line-height: 1.6;
}
</style>