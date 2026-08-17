<script setup lang="ts">
import { BadgeCheck, ClipboardList, Compass, Hand, MapPin, MessageCircle, Ruler, Shirt, Stethoscope } from 'lucide-vue-next'
import { ABOUT_PHOTO, SPECIALIST_PHOTO } from '../../lib/homePhotos'
import GlassPanel from '../../components/ui/GlassPanel.vue'
import FittingLine from '../../components/ui/FittingLine.vue'
import WaButton from '../../components/ui/WaButton.vue'

const services = [
  {
    icon: Hand,
    title: 'Orthosis anggota gerak',
    text: 'Brace dan splint untuk tangan, lengan, kaki, dan tungkai, dicetak sesuai ukuran pasien.',
  },
  {
    icon: Compass,
    title: 'Prosthesis',
    text: 'Kaki palsu dan tangan palsu, termasuk prosthesis disartikulasi untuk kasus kompleks.',
  },
  {
    icon: Stethoscope,
    title: 'Orthosis spinal',
    text: 'TLSO, LSO, dan cervical orthosis untuk dukungan tulang belakang dan leher.',
  },
  {
    icon: Shirt,
    title: 'Alat bantu mobilitas',
    text: 'Walker dan alat bantu gerak lain untuk membantu pasien beraktivitas kembali.',
  },
]

const process = [
  { icon: MessageCircle, step: '01', title: 'Konsultasi', text: 'Ceritakan kebutuhan melalui WhatsApp atau datang langsung untuk konsultasi.' },
  { icon: ClipboardList, step: '02', title: 'Pengukuran', text: 'Ukur dan cetak bentuk tubuh pasien agar hasilnya presisi dan nyaman.' },
  { icon: Ruler, step: '03', title: 'Fabrikasi', text: 'Alat dibuat custom menggunakan material teruji seperti Poly Propylene.' },
  { icon: BadgeCheck, step: '04', title: 'Fitting', text: 'Pemasangan, penyesuaian, dan evaluasi agar pasien nyaman saat dipakai.' },
]
</script>

<template>
  <div class="about">
    <section class="about__hero">
      <div class="about__copy">
        <h1 class="about__title">Spesialis Ortotik dan Prostetik di Padang</h1>
        <FittingLine label="PROFIL USAHA" />
        <p class="about__lead">
          Ade Orthoprost adalah usaha spesialis ortotik dan prostetik di Padang, Sumatera Barat,
          yang dikelola langsung oleh Ade Saputra, Amd. OP. Kami membuat alat bantu gerak custom,
          mulai dari brace dan splint hingga kaki palsu dan tangan palsu.
        </p>
        <div class="about__cta">
          <WaButton variant="inline" />
          <RouterLink to="/katalog" class="about__cta-link">Lihat Katalog Produk</RouterLink>
        </div>
      </div>

      <GlassPanel v-motion-fade class="about__photo-wrap" aria-hidden="true">
        <figure class="about__photo">
          <img :src="ABOUT_PHOTO.src" :alt="ABOUT_PHOTO.alt" class="about__photo-img" width="1100" height="734" />
          <figcaption class="about__photo-caption">{{ ABOUT_PHOTO.caption }}</figcaption>
        </figure>
      </GlassPanel>
    </section>

    <section class="about__section" aria-labelledby="about-specialist-title">
      <h2 id="about-specialist-title" class="about__h2">Pengenalan Spesialis</h2>
      <GlassPanel v-motion-rise class="about__specialist">
        <div class="about__specialist-photo">
          <img
            :src="SPECIALIST_PHOTO.src"
            :alt="SPECIALIST_PHOTO.alt"
            class="about__specialist-img"
            width="900"
            height="600"
            loading="lazy"
          />
          <span class="about__specialist-caption">{{ SPECIALIST_PHOTO.caption }}</span>
        </div>
        <div class="about__specialist-body">
          <p class="about__specialist-role">SPESIALIS ORTOTIK PROSTETIK</p>
          <h3 class="about__specialist-name">Ade Saputra, Amd. OP</h3>
          <p class="about__specialist-text">
            Ade Orthoprost dikelola langsung oleh Ade Saputra, Amd. OP, spesialis ortotik
            prostetik dengan latar belakang medis. Setiap alat bantu dibuat berdasarkan
            pengukuran dan evaluasi langsung terhadap kondisi pasien, bukan produk jadi
            generik.
          </p>
          <p class="about__specialist-text">
            Pelayanan mencakup rehabilitasi medis, tumbuh kembang anak, serta pendampingan
            pasien stroke dan cerebral palsy. Konsultasi awal dapat dilakukan melalui WhatsApp
            sebelum jadwal pengukuran.
          </p>
          <div class="about__specialist-cta">
            <WaButton variant="inline" product-name="konsultasi dengan spesialis" />
          </div>
        </div>
      </GlassPanel>
    </section>

    <section class="about__section" aria-labelledby="about-services-title">
      <h2 id="about-services-title" class="about__h2">Lingkup Layanan</h2>
      <div class="about__services">
        <GlassPanel v-for="s in services" :key="s.title" v-motion-rise class="about__service">
          <component :is="s.icon" :size="26" class="about__service-icon" aria-hidden="true" />
          <h3 class="about__service-title">{{ s.title }}</h3>
          <p class="about__service-text">{{ s.text }}</p>
        </GlassPanel>
      </div>
      <p class="about__note">
        Konsultasi juga mencakup rehabilitasi medis, tumbuh kembang anak, serta pendampingan
        pasien stroke dan cerebral palsy. Lihat daftar lengkap di halaman
        <RouterLink to="/katalog" class="about__inline-link">katalog produk</RouterLink>.
      </p>
    </section>

    <section class="about__section" aria-labelledby="about-process-title">
      <h2 id="about-process-title" class="about__h2">Alur Pengerjaan</h2>
      <div class="about__process">
        <GlassPanel v-for="(p, i) in process" :key="p.step" v-motion-rise :delay="(i % 3) * 0.1" class="about__process-card">
          <span class="about__process-step">{{ p.step }}</span>
          <component :is="p.icon" :size="24" class="about__process-icon" aria-hidden="true" />
          <h3 class="about__process-title">{{ p.title }}</h3>
          <p class="about__process-text">{{ p.text }}</p>
        </GlassPanel>
      </div>
    </section>

    <section class="about__section" aria-labelledby="about-map-title">
      <h2 id="about-map-title" class="about__h2">Lokasi Kami</h2>
      <GlassPanel v-motion-rise class="about__map-panel">
        <iframe
          class="about__map-frame"
          src="https://maps.google.com/maps?q=Padang%2C%20Sumatera%20Barat&z=13&output=embed"
          title="Peta lokasi Ade Orthoprost di Padang, Sumatera Barat"
          loading="lazy"
          allowfullscreen
          referrerpolicy="no-referrer-when-downgrade"
        ></iframe>
        <div class="about__map-meta">
          <p class="about__map-address">
            <MapPin :size="16" aria-hidden="true" />
            Padang, Sumatera Barat
          </p>
          <a
            class="about__map-link"
            href="https://www.google.com/maps/search/?api=1&query=Padang%2C%20Sumatera%20Barat"
            target="_blank"
            rel="noopener"
          >
            Buka di Google Maps
          </a>
        </div>
        <p class="about__map-note">
          Alamat lengkap dapat dikonfirmasi melalui WhatsApp sebelum berkunjung.
        </p>
      </GlassPanel>
    </section>

    <section class="about__section" aria-labelledby="about-cta-title">
      <GlassPanel class="about__cta-panel">
        <div>
          <h2 id="about-cta-title" class="about__h2 about__h2--panel">Butuh alat bantu untuk Anda atau keluarga?</h2>
          <p class="about__cta-text">
            Konsultasikan kebutuhan melalui WhatsApp, atau temukan produknya terlebih dahulu di katalog.
          </p>
        </div>
        <div class="about__cta-actions">
          <WaButton variant="inline" />
          <RouterLink to="/kontak" class="about__cta-link">Hubungi Kami</RouterLink>
        </div>
      </GlassPanel>
    </section>
  </div>
</template>

<style scoped>
.about {
  max-width: 1080px;
  margin: 0 auto;
  padding: 3rem 1.25rem 0;
}

.about__hero {
  display: grid;
  grid-template-columns: 1fr;
  gap: 2rem;
  align-items: center;
  padding-bottom: 3.5rem;
}

@media (min-width: 768px) {
  .about__hero {
    grid-template-columns: 3fr 2fr;
  }
}

.about__title {
  font-family: var(--font-display);
  font-size: var(--text-display-mobile);
  font-weight: 500;
  line-height: 1.08;
  margin: 0 0 1.5rem;
}

@media (min-width: 768px) {
  .about__title {
    font-size: var(--text-display-desktop);
  }
}

.about__lead {
  margin: 1.25rem 0 1.5rem;
  color: var(--text-secondary);
  font-size: 1.0625rem;
  line-height: 1.65;
}

.about__cta {
  display: flex;
  align-items: center;
  gap: 1.25rem;
  flex-wrap: wrap;
}

.about__cta-link {
  color: var(--accent-primary);
  font-weight: 600;
  text-decoration: none;
  padding: 0.5rem 0;
}

.about__cta-link:hover {
  color: var(--accent-primary-hover);
}

.about__photo-wrap {
  padding: 0.75rem;
}

.about__photo {
  margin: 0;
  border-radius: 16px;
  overflow: hidden;
  position: relative;
}

.about__photo-img {
  width: 100%;
  aspect-ratio: 3 / 2;
  object-fit: cover;
  display: block;
}

.about__photo-caption {
  position: absolute;
  inset: auto 0 0 0;
  padding: 1rem 1.25rem;
  background: linear-gradient(to top, rgba(13, 18, 24, 0.68), transparent);
  color: rgba(255, 255, 255, 0.85);
  font-family: var(--font-mono);
  font-size: 0.75rem;
  letter-spacing: 0.04em;
}

.about__section {
  padding: 0 0 3.5rem;
}

.about__map-panel {
  padding: 0.75rem;
  display: flex;
  flex-direction: column;
  gap: 0.85rem;
}

.about__map-frame {
  width: 100%;
  height: 100%;
  min-height: 300px;
  border: 0;
  border-radius: calc(var(--radius-card) - 0.5rem);
  display: block;
}

.about__map-meta {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
  flex-wrap: wrap;
  padding: 0 0.5rem;
}

.about__map-address {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  margin: 0;
  font-weight: 600;
  color: var(--text-primary);
}

.about__map-address svg {
  color: var(--accent-primary);
}

.about__map-link {
  font-family: var(--font-mono);
  font-size: 0.8125rem;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  color: var(--accent-primary-hover);
  text-decoration: none;
}

.about__map-link:hover {
  text-decoration: underline;
}

.about__map-note {
  margin: 0;
  padding: 0 0.5rem;
  font-size: 0.8125rem;
  color: var(--text-muted);
}

.about__specialist {
  display: grid;
  grid-template-columns: 2fr 3fr;
  gap: 1.75rem;
  padding: 1.25rem;
  align-items: center;
}

@media (max-width: 760px) {
  .about__specialist {
    grid-template-columns: 1fr;
  }
}

.about__specialist-photo {
  position: relative;
  border-radius: calc(var(--radius-card) - 0.5rem);
  overflow: hidden;
}

.about__specialist-img {
  width: 100%;
  height: 100%;
  min-height: 260px;
  object-fit: cover;
  display: block;
}

.about__specialist-caption {
  position: absolute;
  left: 0;
  right: 0;
  bottom: 0;
  padding: 1.5rem 1rem 0.85rem;
  font-size: 0.75rem;
  font-family: var(--font-mono);
  letter-spacing: 0.05em;
  color: rgba(255, 255, 255, 0.9);
  background: linear-gradient(to top, rgba(13, 18, 24, 0.7), transparent);
}

.about__specialist-body {
  display: flex;
  flex-direction: column;
  gap: 0.85rem;
  padding: 0.5rem 0.75rem 0.5rem 0;
}

@media (max-width: 760px) {
  .about__specialist-body {
    padding: 0 0.25rem 0.5rem;
  }
}

.about__specialist-role {
  margin: 0;
  font-family: var(--font-mono);
  font-size: 0.75rem;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: var(--accent-primary);
}

.about__specialist-name {
  font-family: var(--font-display);
  font-size: var(--text-h2);
  font-weight: 500;
  margin: 0;
  letter-spacing: -0.01em;
}

.about__specialist-text {
  margin: 0;
  color: var(--text-secondary);
  line-height: 1.65;
}

.about__specialist-cta {
  margin-top: 0.5rem;
}

.about__h2 {
  font-size: var(--text-h2);
  font-weight: 500;
  margin: 0 0 1.5rem;
}

.about__h2--panel {
  margin: 0;
}

.about__services {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1.25rem;
}

@media (min-width: 768px) {
  .about__services {
    grid-template-columns: repeat(2, 1fr);
  }
}

.about__service {
  padding: 1.5rem;
}

.about__service-icon {
  color: var(--accent-primary);
  margin-bottom: 0.9rem;
}

.about__service-title {
  margin: 0 0 0.5rem;
  font-size: 1.0625rem;
  font-weight: 600;
}

.about__service-text {
  margin: 0;
  color: var(--text-secondary);
  line-height: 1.6;
}

.about__note {
  margin: 1.25rem 0 0;
  color: var(--text-secondary);
  line-height: 1.6;
  font-size: 0.9375rem;
}

.about__inline-link {
  color: var(--accent-primary);
  text-decoration: none;
  font-weight: 600;
}

.about__inline-link:hover {
  color: var(--accent-primary-hover);
}

.about__process {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1.25rem;
}

@media (min-width: 768px) {
  .about__process {
    grid-template-columns: repeat(4, 1fr);
  }
}

.about__process-card {
  padding: 1.5rem;
}

.about__process-step {
  display: block;
  font-family: var(--font-mono);
  font-size: 0.75rem;
  letter-spacing: 0.08em;
  color: var(--text-muted);
  margin-bottom: 1rem;
}

.about__process-icon {
  color: var(--accent-primary);
  margin-bottom: 0.9rem;
}

.about__process-title {
  margin: 0 0 0.5rem;
  font-size: 1.0625rem;
  font-weight: 600;
}

.about__process-text {
  margin: 0;
  color: var(--text-secondary);
  font-size: 0.9375rem;
  line-height: 1.6;
}

.about__cta-panel {
  padding: 2rem;
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
  align-items: flex-start;
}

@media (min-width: 768px) {
  .about__cta-panel {
    flex-direction: row;
    align-items: center;
    justify-content: space-between;
  }
}

.about__cta-text {
  margin: 0.5rem 0 0;
  color: var(--text-secondary);
  line-height: 1.6;
}

.about__cta-actions {
  display: flex;
  align-items: center;
  gap: 1.25rem;
  flex-wrap: wrap;
}

.about .wa-button--inline {
  padding: 0.8rem 1.5rem;
  font-size: 0.9375rem;
}
</style>