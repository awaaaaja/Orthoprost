<script setup lang="ts">
import { Instagram, MessageCircle } from 'lucide-vue-next'
import { buildWaLink } from '../../lib/format'

const igHandle = import.meta.env.VITE_IG_HANDLE ?? 'adeorthoprost'
</script>

<template>
  <footer class="app-footer">
    <div class="app-footer__inner">
      <div class="app-footer__brand">
        <img
          src="/logo-icon-ade-orthoprost.png"
          alt="Ade Orthoprost"
          class="app-footer__logo"
        />
        <p class="app-footer__tagline">
          Spesialis ortotik &amp; prostetik custom-fit di Padang, Sumatera Barat.
        </p>
      </div>

      <div class="app-footer__col">
        <p class="app-footer__heading">Kontak</p>
        <a :href="buildWaLink()" target="_blank" rel="noopener" class="app-footer__link">
          <MessageCircle :size="16" aria-hidden="true" /> 0813-7400-0597
        </a>
        <a
          :href="`https://instagram.com/${igHandle}`"
          target="_blank"
          rel="noopener"
          class="app-footer__link"
        >
          <Instagram :size="16" aria-hidden="true" /> @{{ igHandle }}
        </a>
      </div>

      <div class="app-footer__col">
        <p class="app-footer__heading">Jam Operasional</p>
        <p class="app-footer__text">Senin – Sabtu, 08.00 – 17.00 WIB</p>
        <p class="app-footer__note">(perlu konfirmasi ke klien)</p>
      </div>
    </div>

    <div class="app-footer__bottom">
      <p>© {{ new Date().getFullYear() }} Ade Orthoprost. Harga sewaktu-waktu dapat berubah.</p>
    </div>
  </footer>
</template>

<style scoped>
.app-footer {
  margin-top: 4rem;
  background: var(--glass-fill);
  border-top: 1px solid var(--glass-border);
  backdrop-filter: blur(18px) saturate(140%);
  -webkit-backdrop-filter: blur(18px) saturate(140%);
}

.app-footer__inner {
  max-width: 1280px;
  margin: 0 auto;
  padding: 2.5rem 1.25rem 1.5rem;
  display: grid;
  grid-template-columns: 2fr 1fr 1fr;
  gap: 2rem;
}

.app-footer__logo {
  height: 3rem;
  width: auto;
  object-fit: contain;
  margin: 0 0 0.75rem;
}

.app-footer__tagline,
.app-footer__text {
  color: var(--text-secondary);
  font-size: 0.875rem;
  line-height: 1.6;
  margin: 0;
}

.app-footer__note {
  color: var(--text-muted);
  font-size: 0.75rem;
  margin: 0.25rem 0 0;
}

.app-footer__heading {
  font-family: var(--font-mono);
  font-size: 0.75rem;
  font-weight: 500;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: var(--accent-primary);
  margin: 0 0 0.75rem;
}

.app-footer__link {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  color: var(--text-secondary);
  font-size: 0.875rem;
  text-decoration: none;
  padding: 0.25rem 0;
  transition: color 0.2s ease;
}

.app-footer__link:hover {
  color: var(--accent-primary);
}

.app-footer__bottom {
  border-top: 1px solid var(--glass-border);
  padding: 1rem 1.25rem;
  text-align: center;
}

.app-footer__bottom p {
  margin: 0;
  color: var(--text-muted);
  font-family: var(--font-mono);
  font-size: 0.75rem;
}

@media (max-width: 767px) {
  .app-footer__inner {
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }
}
</style>