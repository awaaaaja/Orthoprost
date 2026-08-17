<script setup lang="ts">
import { computed } from 'vue'
import { useCatalogStore } from '../../stores/catalog.store'
import { useAuthStore } from '../../stores/auth.store'
import { useSeo } from '../../composables/useSeo'
import { formatRupiah } from '../../lib/format'
import AdminShell from '../../components/admin/AdminShell.vue'
import GlassPanel from '../../components/ui/GlassPanel.vue'

useSeo('Dashboard', 'Ringkasan katalog Ade Orthoprost.')

const store = useCatalogStore()
const auth = useAuthStore()
store.fetchAll()

const stats = computed(() => [
  { label: 'Total Produk', value: store.products.length },
  { label: 'Produk Aktif', value: store.products.filter((p) => p.is_active).length },
  { label: 'Kategori', value: store.categories.length },
])

const latest = computed(() =>
  [...store.products].sort((a, b) => (b.created_at ?? '').localeCompare(a.created_at ?? '')).slice(0, 5),
)

const subName = (id: string | null) => store.subcategories.find((s) => s.id === id)?.name ?? '-'
</script>

<template>
  <AdminShell>
    <h1 class="dash__title">Dashboard</h1>
    <p class="dash__hello">Selamat datang, {{ auth.user?.email }}</p>

    <div class="dash__stats">
      <GlassPanel v-for="s in stats" :key="s.label" class="dash__stat">
        <span class="dash__stat-value tabular-nums">{{ s.value }}</span>
        <span class="dash__stat-label">{{ s.label }}</span>
      </GlassPanel>
    </div>

    <div class="dash__grid">
      <GlassPanel class="dash__panel">
        <h2 class="dash__panel-title">Produk Terbaru</h2>
        <ul v-if="latest.length" class="dash__list">
          <li v-for="p in latest" :key="p.id" class="dash__item">
            <RouterLink :to="{ name: 'admin-product-edit', params: { id: p.id } }" class="dash__item-name">
              {{ p.name }}
            </RouterLink>
            <span class="dash__item-sub">{{ subName(p.subcategory_id) }}</span>
            <span class="dash__item-price tabular-nums">{{ formatRupiah(p.price, p.price_note) }}</span>
          </li>
        </ul>
        <p v-else class="dash__empty">Belum ada produk.</p>
      </GlassPanel>

      <GlassPanel class="dash__panel">
        <h2 class="dash__panel-title">Aksi Cepat</h2>
        <nav class="dash__actions">
          <RouterLink to="/admin/produk/baru" class="btn">Tambah Produk</RouterLink>
          <RouterLink to="/admin/produk" class="btn btn--ghost">Kelola Produk</RouterLink>
          <RouterLink to="/admin/pengaturan" class="btn btn--ghost">Pengaturan Akun</RouterLink>
        </nav>
      </GlassPanel>
    </div>
  </AdminShell>
</template>

<style scoped>
@import '../../assets/styles/tokens.css';

.dash__title {
  font-family: var(--font-display);
  font-size: var(--text-h);
  margin: 0 0 0.25rem;
}

.dash__hello {
  color: var(--text-secondary);
  margin: 0 0 1.5rem;
}

.dash__stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr));
  gap: 1rem;
  margin-bottom: 1.5rem;
}

.dash__stat {
  padding: 1.25rem;
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.dash__stat-value {
  font-family: var(--font-display);
  font-size: 2rem;
  color: var(--accent-primary-hover);
}

.dash__stat-label {
  font-size: 0.8125rem;
  color: var(--text-muted);
}

.dash__grid {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 1rem;
}

@media (max-width: 720px) {
  .dash__grid {
    grid-template-columns: 1fr;
  }
}

.dash__panel {
  padding: 1.5rem;
}

.dash__panel-title {
  font-size: 0.9375rem;
  margin: 0 0 1rem;
}

.dash__list {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  flex-direction: column;
}

.dash__item {
  display: grid;
  grid-template-columns: 1fr auto auto;
  gap: 0.75rem;
  align-items: baseline;
  padding: 0.55rem 0;
  border-bottom: 1px dashed var(--glass-border);
}

.dash__item:last-child {
  border-bottom: none;
}

.dash__item-name {
  color: var(--text-primary);
  text-decoration: none;
  font-weight: 500;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.dash__item-name:hover {
  color: var(--accent-primary);
}

.dash__item-sub {
  font-size: 0.8125rem;
  color: var(--text-muted);
}

.dash__item-price {
  font-size: 0.8125rem;
  color: var(--text-price);
}

.dash__empty {
  color: var(--text-muted);
  font-size: 0.875rem;
}

.dash__actions {
  display: flex;
  flex-direction: column;
  gap: 0.6rem;
  align-items: flex-start;
}
</style>