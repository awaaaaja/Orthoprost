<script setup lang="ts">
import { computed, onMounted, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { SearchX, Search } from 'lucide-vue-next'
import { useCatalogStore } from '../../stores/catalog.store'
import { categoryPhoto } from '../../lib/homePhotos'
import ProductCard from '../../components/catalog/ProductCard.vue'
import FittingLine from '../../components/ui/FittingLine.vue'

const store = useCatalogStore()
const route = useRoute()
const router = useRouter()

const search = ref('')
const activeCategory = ref<string | null>(route.query.kategori ? String(route.query.kategori) : null)

onMounted(() => store.fetchAll())

watch(
  () => route.query.kategori,
  (k) => {
    activeCategory.value = k ? String(k) : null
  },
)

const filteredProducts = computed(() => {
  const q = search.value.trim().toLowerCase()
  if (!q) return store.products
  return store.products.filter((p) => p.name.toLowerCase().includes(q))
})

const activeCat = computed(() =>
  store.categories.find((c) => c.slug === activeCategory.value) ?? null,
)

const groups = computed(() => {
  const subs = activeCat.value
    ? store.subcategoriesOf(activeCat.value.id)
    : store.subcategories
  return subs
    .map((s) => {
      const cat = store.categories.find((c) => c.id === s.category_id)
      return {
        sub: s,
        products: filteredProducts.value.filter((p) => p.subcategory_id === s.id),
        fallback: categoryPhoto(cat?.slug),
      }
    })
    .filter((g) => g.products.length > 0)
})


function selectCategory(slug: string | null) {
  router.push({ query: slug ? { kategori: slug } : {} })
}
</script>

<template>
  <div class="catalog">
    <h1 class="catalog__title">Katalog Produk</h1>

    <div class="catalog__tabs" role="tablist" aria-label="Filter kategori">
      <button
        type="button"
        class="catalog__tab"
        :class="{ 'is-active': activeCategory === null }"
        @click="selectCategory(null)"
      >
        Semua
      </button>
      <button
        v-for="cat in store.categories"
        :key="cat.id"
        type="button"
        class="catalog__tab"
        :class="{ 'is-active': activeCategory === cat.slug }"
        @click="selectCategory(cat.slug)"
      >
        {{ cat.name }}
      </button>
    </div>

    <label class="catalog__search">
      <Search :size="18" class="catalog__search-icon" aria-hidden="true" />
      <input
        v-model="search"
        type="search"
        class="catalog__search-input"
        placeholder="Cari nama alat..."
        aria-label="Cari nama alat"
      />
    </label>

    <div v-if="store.loading" class="catalog__skeleton-grid" aria-hidden="true">
      <div v-for="i in 6" :key="i" class="catalog__skeleton-card" />
    </div>
    <p v-else-if="store.error" class="catalog__status catalog__status--error">
      {{ store.error }}
      <button type="button" class="catalog__retry" @click="store.fetchAll(true)">Coba lagi</button>
    </p>

    <template v-else-if="groups.length > 0">
      <section v-for="g in groups" :key="g.sub.id" v-motion-rise class="catalog__group">
        <FittingLine :label="g.sub.name" heading />
        <div class="catalog__grid">
          <ProductCard
            v-for="p in g.products"
            :key="p.id"
            :product="p"
            :subcategory-name="g.sub.slug"
            :fallback-src="g.fallback"
          />
        </div>
      </section>
    </template>

    <div v-else class="catalog__empty">
      <SearchX :size="40" aria-hidden="true" />
      <p class="catalog__empty-title">
        {{ search ? `Tidak ada produk untuk "${search}".` : 'Belum ada produk di kategori ini.' }}
      </p>
      <p class="catalog__empty-note">
        {{ search ? 'Coba kata kunci lain, atau hubungi kami untuk info ketersediaan.' : 'Tambahkan produk pertama atau hubungi kami.' }}
      </p>
      <button v-if="search || activeCategory" type="button" class="catalog__empty-reset" @click="search = ''; selectCategory(null)">
        Reset filter
      </button>
    </div>

    <p class="catalog__disclaimer">
      *Harga sewaktu-waktu dapat berubah — hubungi kami untuk info terkini.
    </p>
  </div>
</template>

<style scoped>
.catalog {
  max-width: 1280px;
  margin: 0 auto;
  padding: 3rem 1.25rem 0;
}

.catalog__title {
  font-family: var(--font-display);
  font-size: 2.5rem;
  font-weight: 500;
  margin: 0 0 1.75rem;
}

.catalog__tabs {
  display: flex;
  gap: 0.25rem;
  overflow-x: auto;
  padding-bottom: 0.5rem;
  margin-bottom: 1.25rem;
}

.catalog__tab {
  appearance: none;
  background: none;
  border: none;
  cursor: pointer;
  font-family: var(--font-mono);
  font-size: 0.8125rem;
  font-weight: 500;
  letter-spacing: 0.02em;
  color: var(--text-secondary);
  padding: 0.6rem 1rem;
  border-bottom: 2px solid transparent;
  transition: color 0.2s ease, border-color 0.2s ease;
  white-space: nowrap;
}

.catalog__tab:hover {
  color: var(--text-primary);
}

.catalog__tab.is-active {
  color: var(--accent-primary);
  border-bottom-color: var(--accent-primary);
}

.catalog__search {
  display: flex;
  align-items: center;
  gap: 0.6rem;
  background: var(--glass-fill);
  border: 1px solid var(--glass-border);
  border-radius: 14px;
  padding: 0 1rem;
  max-width: 420px;
  backdrop-filter: blur(18px) saturate(140%);
  -webkit-backdrop-filter: blur(18px) saturate(140%);
  box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.9);
}

.catalog__search:focus-within {
  border-color: rgba(46, 107, 79, 0.6);
}

.catalog__search-icon {
  color: var(--text-muted);
  flex-shrink: 0;
}

.catalog__search-input {
  flex: 1;
  background: none;
  border: none;
  outline: none;
  color: var(--text-primary);
  font-family: var(--font-body);
  font-size: 0.9375rem;
  padding: 0.8rem 0;
}

.catalog__search-input::placeholder {
  color: var(--text-muted);
}

.catalog__group {
  margin-top: 2.5rem;
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
}

.catalog__grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(230px, 1fr));
  gap: 1.25rem;
}

.catalog__status {
  padding: 2rem 0;
  color: var(--text-secondary);
}

.catalog__status--error {
  color: var(--danger);
  display: flex;
  align-items: center;
  gap: 0.75rem;
  flex-wrap: wrap;
}

.catalog__retry {
  padding: 0.3rem 0.9rem;
  border: 1px solid rgba(46, 107, 79, 0.4);
  border-radius: var(--radius-btn);
  background: transparent;
  color: var(--accent-primary-hover);
  font-family: var(--font-mono);
  font-size: 0.75rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  cursor: pointer;
}

.catalog__retry:hover {
  background: rgba(46, 107, 79, 0.08);
}

.catalog__skeleton-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(230px, 1fr));
  gap: 1.25rem;
  margin-top: 2.5rem;
}

.catalog__skeleton-card {
  height: 17rem;
  border-radius: var(--radius-card);
  background: linear-gradient(
    110deg,
    var(--glass-fill) 30%,
    rgba(255, 255, 255, 0.85) 45%,
    var(--glass-fill) 60%
  );
  background-size: 200% 100%;
  animation: catalog-shimmer 1.4s ease-in-out infinite;
}

@keyframes catalog-shimmer {
  to {
    background-position: -200% 0;
  }
}

.catalog__empty {
  padding: 4rem 1.25rem;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.75rem;
  text-align: center;
  color: var(--text-muted);
}

.catalog__empty-title {
  margin: 0;
  color: var(--text-primary);
  font-weight: 600;
  font-size: 1.0625rem;
}

.catalog__empty-note {
  margin: 0;
  color: var(--text-secondary);
  font-size: 0.9375rem;
}

.catalog__empty-reset {
  margin-top: 0.5rem;
  appearance: none;
  border: 1px solid var(--glass-border);
  background: var(--glass-fill);
  color: var(--text-primary);
  font-family: var(--font-body);
  font-weight: 600;
  font-size: 0.875rem;
  padding: 0.6rem 1.25rem;
  border-radius: 9999px;
  cursor: pointer;
  transition: background 0.2s ease;
}

.catalog__empty-reset:hover {
  background: var(--glass-fill-hover);
}

.catalog__disclaimer {
  margin: 3rem 0 0;
  color: var(--text-muted);
  font-size: 0.8125rem;
  text-align: center;
}
</style>