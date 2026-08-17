<script setup lang="ts">
import type { Database } from '../../types/database.types'
import { formatRupiah } from '../../lib/format'

type Product = Database['public']['Tables']['products']['Row']

withDefaults(
  defineProps<{
    product: Product
    subcategoryName?: string
    fallbackSrc?: string
  }>(),
  { subcategoryName: undefined, fallbackSrc: undefined },
)
</script>

<template>
  <article class="product-card">
    <RouterLink
      :to="`/produk/${product.id}`"
      class="product-card__link"
      :aria-label="`Lihat detail ${product.name}`"
    >
      <div class="product-card__media">
        <img
          v-if="product.image_url"
          :src="product.image_url"
          :alt="product.name"
          loading="lazy"
          class="product-card__img"
        />
        <img
          v-else-if="fallbackSrc"
          :src="fallbackSrc"
          :alt="`Ilustrasi ${product.name}`"
          loading="lazy"
          class="product-card__img"
        />
        <div v-else class="product-card__placeholder" aria-hidden="true">
          <span class="product-card__placeholder-text">Foto menyusul</span>
        </div>
      </div>

      <div class="product-card__body">
        <span v-if="subcategoryName" class="product-card__badge">{{ subcategoryName }}</span>
        <h3 class="product-card__name">{{ product.name }}</h3>
        <p v-if="product.material" class="product-card__material">{{ product.material }}</p>
        <p class="product-card__price">{{ formatRupiah(product.price, product.price_note) }}</p>
      </div>
    </RouterLink>
  </article>
</template>

<style scoped>
.product-card {
  display: flex;
  flex-direction: column;
  background: var(--glass-fill);
  border: 1px solid var(--glass-border);
  border-radius: 20px;
  backdrop-filter: blur(18px) saturate(140%);
  -webkit-backdrop-filter: blur(18px) saturate(140%);
  box-shadow:
    0 8px 24px rgba(95, 168, 211, 0.15),
    inset 0 1px 0 rgba(255, 255, 255, 0.9);
  text-decoration: none;
  color: inherit;
  overflow: hidden;
  transition: background 0.25s ease, border-color 0.25s ease, transform 0.25s ease;
}

.product-card__link {
  display: flex;
  flex-direction: column;
  text-decoration: none;
  color: inherit;
  height: 100%;
}

.product-card:hover {
  background: var(--glass-fill-hover);
  border-color: rgba(95, 168, 211, 0.45);
  transform: translateY(-2px);
}

.product-card__media {
  aspect-ratio: 4 / 3;
  overflow: hidden;
}

.product-card__img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.product-card:hover .product-card__img {
  transform: scale(1.03);
}

.product-card__placeholder {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--text-muted);
  background: var(--glass-fill);
}

.product-card__placeholder-text {
  font-family: var(--font-mono);
  font-size: 0.75rem;
  letter-spacing: 0.06em;
  text-transform: uppercase;
}

.product-card__body {
  padding: 1rem 1.1rem 1.1rem;
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}

.product-card__badge {
  align-self: flex-start;
  background: var(--accent-secondary);
  color: var(--text-primary);
  font-family: var(--font-mono);
  font-size: 0.6875rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  padding: 0.2rem 0.55rem;
  border-radius: 9999px;
}

.product-card__name {
  font-size: 1rem;
  font-weight: 600;
  margin: 0;
  line-height: 1.35;
}

.product-card__material {
  margin: 0;
  color: var(--text-secondary);
  font-family: var(--font-mono);
  font-size: 0.75rem;
}

.product-card__price {
  margin: 0.35rem 0 0;
  font-family: var(--font-mono);
  font-size: var(--text-price);
  font-weight: 600;
  color: var(--accent-gold-dark);
}
</style>