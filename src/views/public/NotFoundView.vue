<script setup lang="ts">
import { SearchX } from 'lucide-vue-next'
import FittingLine from '../../components/ui/FittingLine.vue'
</script>

<template>
  <div class="notfound">
    <p class="notfound__code">404</p>
    <h1 class="notfound__title">Halaman tidak ditemukan</h1>
    <FittingLine label="SALAH ARAH?" />
    <p class="notfound__text">
      Halaman yang Anda cari tidak ada atau sudah dipindahkan. Kembali ke beranda atau lihat
      katalog produk kami.
    </p>
    <div class="notfound__actions">
      <RouterLink to="/" class="notfound__btn">Ke Beranda</RouterLink>
      <RouterLink to="/katalog" class="notfound__link">Lihat Katalog</RouterLink>
    </div>
  </div>
</template>

<style scoped>
.notfound {
  max-width: 640px;
  margin: 0 auto;
  padding: 6rem 1.25rem 5rem;
  text-align: center;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.notfound__code {
  margin: 0;
  font-family: var(--font-display);
  font-size: 6rem;
  line-height: 1;
  color: var(--accent-primary);
}

.notfound__title {
  margin: 0;
  font-family: var(--font-display);
  font-size: 2.25rem;
  font-weight: 400;
}

.notfound__text {
  margin: 0;
  color: var(--text-secondary);
  line-height: 1.65;
  max-width: 45ch;
}

.notfound__actions {
  display: flex;
  align-items: center;
  gap: 1.5rem;
  flex-wrap: wrap;
  justify-content: center;
  margin-top: 0.5rem;
}

.notfound__btn {
  background: var(--accent-primary);
  color: #fff;
  font-family: var(--font-mono);
  font-size: 0.8125rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  padding: 0.8rem 1.5rem;
  border-radius: var(--radius-btn);
  text-decoration: none;
  transition: background 0.25s ease;
}

.notfound__btn:hover {
  background: var(--accent-primary-hover);
}

.notfound__link {
  color: var(--accent-primary);
  font-weight: 600;
  text-decoration: none;
}

.notfound__link:hover {
  color: var(--accent-primary-hover);
}
</style>