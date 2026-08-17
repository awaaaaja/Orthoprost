<script setup lang="ts">
import { computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { ArrowLeft, ImageIcon } from 'lucide-vue-next'
import { useCatalogStore } from '../../stores/catalog.store'
import GlassPanel from '../../components/ui/GlassPanel.vue'
import WaButton from '../../components/ui/WaButton.vue'
import FittingLine from '../../components/ui/FittingLine.vue'
import { formatRupiah } from '../../lib/format'

const store = useCatalogStore()
const route = useRoute()

onMounted(() => store.fetchAll())

const product = computed(() => store.productById(String(route.params.id)))
const subcategory = computed(() => (product.value ? store.subcategoryOf(product.value) : undefined))
const category = computed(() => (product.value ? store.categoryOf(product.value) : undefined))
</script>

<template>
  <div class="detail">
    <RouterLink to="/katalog" class="detail__back">
      <ArrowLeft :size="16" aria-hidden="true" /> Kembali ke katalog
    </RouterLink>

    <div v-if="store.loading" class="detail__status">Memuat produk…</div>
    <p v-else-if="store.error" class="detail__status detail__status--error">{{ store.error }}</p>
    <p v-else-if="!product" class="detail__status">Produk tidak ditemukan.</p>

    <div v-else class="detail__grid">
      <GlassPanel class="detail__media">
        <img
          v-if="product.image_url"
          :src="product.image_url"
          :alt="product.name"
          class="detail__img"
        />
        <div v-else class="detail__placeholder" aria-hidden="true">
          <ImageIcon :size="56" />
          <p>Foto produk menyusul</p>
        </div>
      </GlassPanel>

      <div class="detail__info">
        <span v-if="category" class="detail__badge">{{ category.name }}</span>
        <h1 class="detail__name">{{ product.name }}</h1>
        <p v-if="subcategory" class="detail__sub">{{ subcategory.name }}</p>

        <FittingLine class="detail__line" />

        <dl class="detail__specs">
          <div class="detail__spec">
            <dt>HARGA</dt>
            <dd class="detail__price">{{ formatRupiah(product.price, product.price_note) }}</dd>
          </div>
          <div v-if="product.material" class="detail__spec">
            <dt>BAHAN</dt>
            <dd>{{ product.material }}</dd>
          </div>
        </dl>

        <p v-if="product.description" class="detail__desc">{{ product.description }}</p>

        <p class="detail__disclaimer">
          *Harga sewaktu-waktu dapat berubah — konfirmasi sebelum pemesanan.
        </p>

        <WaButton variant="inline" :product-name="product.name" />
      </div>
    </div>
  </div>
</template>

<style scoped>
.detail {
  max-width: 1080px;
  margin: 0 auto;
  padding: 2.5rem 1.25rem 0;
}

.detail__back {
  display: inline-flex;
  align-items: center;
  gap: 0.4rem;
  color: var(--text-secondary);
  text-decoration: none;
  font-size: 0.9375rem;
  font-weight: 500;
  margin-bottom: 1.5rem;
  transition: color 0.2s ease;
}

.detail__back:hover {
  color: var(--accent-primary);
}

.detail__status {
  color: var(--text-secondary);
  padding: 2rem 0;
}

.detail__status--error {
  color: var(--danger);
}

.detail__grid {
  display: grid;
  grid-template-columns: 1fr;
  gap: 2rem;
}

@media (min-width: 768px) {
  .detail__grid {
    grid-template-columns: 1fr 1fr;
    align-items: start;
  }
}

.detail__media {
  overflow: hidden;
}

.detail__img {
  width: 100%;
  aspect-ratio: 4 / 3;
  object-fit: cover;
  display: block;
}

.detail__placeholder {
  aspect-ratio: 4 / 3;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 0.75rem;
  color: var(--text-muted);
}

.detail__placeholder p {
  margin: 0;
  font-size: 0.875rem;
}

.detail__info {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.detail__badge {
  align-self: flex-start;
  background: var(--accent-secondary);
  color: var(--text-primary);
  font-family: var(--font-mono);
  font-size: 0.75rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  padding: 0.25rem 0.7rem;
  border-radius: 9999px;
}

.detail__name {
  font-family: var(--font-display);
  font-size: 2.25rem;
  font-weight: 500;
  line-height: 1.1;
  margin: 0;
}

.detail__sub {
  margin: 0;
  color: var(--text-secondary);
  font-family: var(--font-mono);
  font-size: 0.8125rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
}

.detail__specs {
  margin: 0;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.detail__spec dt {
  font-family: var(--font-mono);
  font-size: 0.75rem;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: var(--text-muted);
  margin-bottom: 0.15rem;
}

.detail__spec dd {
  margin: 0;
  font-size: 1.0625rem;
  font-weight: 500;
}

.detail__price {
  font-family: var(--font-mono);
  font-size: 1.75rem;
  font-weight: 600;
  color: var(--accent-gold-dark);
}

.detail__desc {
  margin: 0;
  color: var(--text-secondary);
  line-height: 1.65;
}

.detail__disclaimer {
  margin: 0;
  color: var(--text-muted);
  font-size: 0.8125rem;
}

.detail .wa-button--inline {
  padding: 0.85rem 1.6rem;
  font-size: 0.9375rem;
  align-self: flex-start;
}
</style>