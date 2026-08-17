<script setup lang="ts">
import { Clock, Instagram, MapPin, MessageCircle } from 'lucide-vue-next'
import { CONTACT_PHOTO } from '../../lib/homePhotos'
import { buildWaLink } from '../../lib/format'
import GlassPanel from '../../components/ui/GlassPanel.vue'
import FittingLine from '../../components/ui/FittingLine.vue'
import WaButton from '../../components/ui/WaButton.vue'

const waNumber = import.meta.env.VITE_WA_NUMBER ?? '6281374000597'
const igHandle = import.meta.env.VITE_IG_HANDLE ?? 'adeorthoprost'

const channels = [
  {
    icon: MessageCircle,
    title: 'WhatsApp',
    text: '0813-7400-0597',
    note: 'Balasan tercepat, kirim langsung pertanyaan Anda',
    href: buildWaLink(),
    external: true,
  },
  {
    icon: Instagram,
    title: 'Instagram',
    text: `@${igHandle}`,
    note: 'Lihat dokumentasi pekerjaan dan produk terbaru',
    href: `https://instagram.com/${igHandle}`,
    external: true,
  },
  {
    icon: MapPin,
    title: 'Lokasi',
    text: 'Padang, Sumatera Barat',
    note: 'Alamat lengkap dapat dikonfirmasi melalui WhatsApp',
    href: buildWaLink('Saya ingin konfirmasi alamat lengkap Ade Orthoprost'),
    external: true,
  },
  {
    icon: Clock,
    title: 'Jam Operasional',
    text: 'Senin hingga Sabtu, 08.00 s.d. 17.00 WIB',
    note: 'Kunjungan di luar jam dapat dijadwalkan via WhatsApp',
    href: buildWaLink(),
    external: true,
  },
]
</script>

<template>
  <div class="contact">
    <section class="contact__hero">
      <div class="contact__copy">
        <h1 class="contact__title">Hubungi Ade Orthoprost</h1>
        <FittingLine label="KONSULTASI DAN PEMESANAN" />
        <p class="contact__lead">
          Konsultasikan kebutuhan alat bantu ortopedi atau prostetik Anda. Tim kami siap membantu
          memilihkan jenis alat, memperkirakan biaya, dan menjadwalkan pengukuran.
        </p>
        <div class="contact__cta">
          <WaButton variant="inline" />
          <RouterLink to="/katalog" class="contact__cta-link">Lihat Katalog</RouterLink>
        </div>
      </div>

      <GlassPanel v-motion-fade class="contact__photo-wrap" aria-hidden="true">
        <figure class="contact__photo">
          <img :src="CONTACT_PHOTO.src" :alt="CONTACT_PHOTO.alt" class="contact__photo-img" width="1100" height="734" />
          <figcaption class="contact__photo-caption">{{ CONTACT_PHOTO.caption }}</figcaption>
        </figure>
      </GlassPanel>
    </section>

    <section class="contact__channels" aria-label="Saluran kontak">
      <div class="contact__grid">
        <a
          v-for="(c, i) in channels"
          :key="c.title"
          v-motion-rise :delay="(i % 3) * 0.1"
          :href="c.href"
          :target="c.external ? '_blank' : undefined"
          :rel="c.external ? 'noopener noreferrer' : undefined"
          class="contact__card"
        >
          <component :is="c.icon" :size="26" class="contact__card-icon" aria-hidden="true" />
          <div class="contact__card-body">
            <h2 class="contact__card-title">{{ c.title }}</h2>
            <p class="contact__card-text">{{ c.text }}</p>
            <p class="contact__card-note">{{ c.note }}</p>
          </div>
        </a>
      </div>
    </section>

    <section class="contact__note-section" aria-label="Cara memulai">
      <FittingLine label="CARA MEMULAI" />
      <ol class="contact__steps">
        <li>
          <span class="contact__step-num">1</span>
          <p>Kirim pesan WhatsApp dengan menyebutkan kebutuhan Anda, atau foto area yang perlu dibantu.</p>
        </li>
        <li>
          <span class="contact__step-num">2</span>
          <p>Kami bantu menentukan jenis alat dan estimasi biaya, lalu jadwalkan pengukuran di tempat kami.</p>
        </li>
        <li>
          <span class="contact__step-num">3</span>
          <p>Setelah fitting, alat siap dipakai dan Anda mendapat pendampingan penggunaan.</p>
        </li>
      </ol>
    </section>
  </div>
</template>

<style scoped>
.contact {
  max-width: 1080px;
  margin: 0 auto;
  padding: 3rem 1.25rem 0;
}

.contact__hero {
  display: grid;
  grid-template-columns: 1fr;
  gap: 2rem;
  align-items: center;
  padding-bottom: 3.5rem;
}

@media (min-width: 768px) {
  .contact__hero {
    grid-template-columns: 3fr 2fr;
  }
}

.contact__title {
  font-family: var(--font-display);
  font-size: var(--text-display-mobile);
  font-weight: 500;
  line-height: 1.08;
  margin: 0 0 1.5rem;
}

@media (min-width: 768px) {
  .contact__title {
    font-size: var(--text-display-desktop);
  }
}

.contact__lead {
  margin: 1.25rem 0 1.5rem;
  color: var(--text-secondary);
  font-size: 1.0625rem;
  line-height: 1.65;
}

.contact__cta {
  display: flex;
  align-items: center;
  gap: 1.25rem;
  flex-wrap: wrap;
}

.contact__cta-link {
  color: var(--accent-primary);
  font-weight: 600;
  text-decoration: none;
  padding: 0.5rem 0;
}

.contact__cta-link:hover {
  color: var(--accent-primary-hover);
}

.contact__photo-wrap {
  padding: 0.75rem;
}

.contact__photo {
  margin: 0;
  border-radius: 16px;
  overflow: hidden;
  position: relative;
}

.contact__photo-img {
  width: 100%;
  aspect-ratio: 3 / 2;
  object-fit: cover;
  display: block;
}

.contact__photo-caption {
  position: absolute;
  inset: auto 0 0 0;
  padding: 1rem 1.25rem;
  background: linear-gradient(to top, rgba(13, 18, 24, 0.68), transparent);
  color: rgba(255, 255, 255, 0.85);
  font-family: var(--font-mono);
  font-size: 0.75rem;
  letter-spacing: 0.04em;
}

.contact__channels {
  padding-bottom: 3.5rem;
}

.contact__grid {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1.25rem;
}

@media (min-width: 768px) {
  .contact__grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

.contact__card {
  display: flex;
  gap: 1.1rem;
  padding: 1.5rem;
  background: var(--glass-fill);
  border: 1px solid var(--glass-border);
  border-radius: 20px;
  backdrop-filter: blur(18px) saturate(140%);
  -webkit-backdrop-filter: blur(18px) saturate(140%);
  box-shadow:
    0 8px 24px rgba(46, 107, 79, 0.15),
    inset 0 1px 0 rgba(255, 255, 255, 0.9);
  text-decoration: none;
  color: inherit;
  transition: background 0.25s ease, border-color 0.25s ease, transform 0.25s ease;
}

.contact__card:hover {
  background: var(--glass-fill-hover);
  border-color: rgba(46, 107, 79, 0.45);
  transform: translateY(-2px);
}

.contact__card-icon {
  color: var(--accent-primary);
  flex-shrink: 0;
  margin-top: 0.15rem;
}

.contact__card-body {
  display: flex;
  flex-direction: column;
  gap: 0.3rem;
}

.contact__card-title {
  margin: 0;
  font-size: 1.0625rem;
  font-weight: 600;
}

.contact__card-text {
  margin: 0;
  font-size: 1rem;
  color: var(--text-primary);
}

.contact__card-note {
  margin: 0;
  color: var(--text-muted);
  font-size: 0.875rem;
}

.contact__note-section {
  padding-bottom: 3.5rem;
}

.contact__steps {
  list-style: none;
  margin: 1.5rem 0 0;
  padding: 0;
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
  counter-reset: step;
}

@media (min-width: 768px) {
  .contact__steps {
    flex-direction: row;
  }
}

.contact__steps li {
  display: flex;
  gap: 1rem;
  align-items: flex-start;
  flex: 1;
}

.contact__step-num {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 2rem;
  height: 2rem;
  border-radius: 9999px;
  border: 1px solid var(--glass-border);
  background: var(--glass-fill);
  font-family: var(--font-mono);
  font-size: 0.8125rem;
  color: var(--accent-primary);
  flex-shrink: 0;
}

.contact__steps p {
  margin: 0.25rem 0 0;
  color: var(--text-secondary);
  line-height: 1.6;
  font-size: 0.9375rem;
}

.contact .wa-button--inline {
  padding: 0.8rem 1.5rem;
  font-size: 0.9375rem;
}
</style>