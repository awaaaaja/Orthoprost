<script setup lang="ts">
import { computed, ref } from 'vue'
import { useRouter } from 'vue-router'
import { useCatalogStore } from '../../stores/catalog.store'
import { useSeo } from '../../composables/useSeo'
import { formatRupiah } from '../../lib/format'
import AdminShell from '../../components/admin/AdminShell.vue'
import GlassPanel from '../../components/ui/GlassPanel.vue'
import { supabase } from '../../lib/supabaseClient'

useSeo('Kelola Produk', 'Kelola produk katalog Ade Orthoprost.')

const store = useCatalogStore()
const router = useRouter()
const search = ref('')
const busyId = ref('')
const error = ref('')
const flash = ref('')

store.fetchAll()

const rows = computed(() => {
  const q = search.value.trim().toLowerCase()
  return store.products
    .filter((p) => !q || p.name.toLowerCase().includes(q))
    .sort((a, b) => a.display_order - b.display_order)
})

const subName = (id: string) => store.subcategories.find((s) => s.id === id)?.name ?? '-'

async function toggleActive(p: { id: string; is_active: boolean }) {
  busyId.value = p.id
  error.value = ''
  const { error: e } = await supabase.from('products').update({ is_active: !p.is_active }).eq('id', p.id)
  busyId.value = ''
  if (e) {
    error.value = e.message
    return
  }
  p.is_active = !p.is_active
  flash.value = `Produk ${p.is_active ? 'diaktifkan' : 'dinonaktifkan'}`
  setTimeout(() => (flash.value = ''), 2500)
}

async function remove(id: string, name: string) {
  if (!confirm(`Hapus produk "${name}"? Tindakan ini tidak bisa dibatalkan.`)) return
  busyId.value = id
  error.value = ''
  const { error: e } = await supabase.from('products').delete().eq('id', id)
  busyId.value = ''
  if (e) {
    error.value = e.message
    return
  }
  store.products.splice(store.products.findIndex((p) => p.id === id), 1)
  flash.value = `"${name}" dihapus`
  setTimeout(() => (flash.value = ''), 2500)
}
</script>

<template>
  <AdminShell>
    <div class="plist__head">
      <div>
        <h1 class="plist__title">Kelola Produk</h1>
        <p class="plist__count tabular-nums">{{ rows.length }} produk ditampilkan</p>
      </div>
      <RouterLink to="/admin/produk/baru" class="btn">+ Tambah Produk</RouterLink>
    </div>

    <p v-if="error" class="alert alert--error">{{ error }}</p>
    <p v-if="flash" class="alert alert--success">{{ flash }}</p>

    <GlassPanel class="plist__panel">
      <input v-model="search" class="input plist__search" type="search" placeholder="Cari produk…" aria-label="Cari produk" />

      <div class="plist__table-wrap">
        <table class="plist__table">
          <thead>
            <tr>
              <th scope="col">Produk</th>
              <th scope="col">Sub-kategori</th>
              <th scope="col">Harga</th>
              <th scope="col">Status</th>
              <th scope="col" class="plist__actions-col">Aksi</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="p in rows" :key="p.id">
              <td class="plist__name-cell">
                <img
                  v-if="p.image_url"
                  :src="p.image_url"
                  :alt="p.name"
                  class="plist__thumb"
                  loading="lazy"
                />
                <span v-else class="plist__thumb plist__thumb--empty" aria-hidden="true"></span>
                <RouterLink :to="{ name: 'admin-product-edit', params: { id: p.id } }" class="plist__name">
                  {{ p.name }}
                </RouterLink>
              </td>
              <td class="plist__sub">{{ subName(p.subcategory_id) }}</td>
              <td class="plist__price tabular-nums">{{ formatRupiah(p.price, p.price_note) }}</td>
              <td>
                <button
                  type="button"
                  class="plist__toggle"
                  :class="{ 'plist__toggle--on': p.is_active }"
                  :disabled="busyId === p.id"
                  :aria-label="`${p.is_active ? 'Nonaktifkan' : 'Aktifkan'} ${p.name}`"
                  @click="toggleActive(p)"
                >
                  {{ p.is_active ? 'Aktif' : 'Nonaktif' }}
                </button>
              </td>
              <td class="plist__actions">
                <RouterLink :to="{ name: 'admin-product-edit', params: { id: p.id } }" class="btn btn--ghost btn--sm">Edit</RouterLink>
                <button type="button" class="btn btn--danger btn--sm" :disabled="busyId === p.id" @click="remove(p.id, p.name)">
                  Hapus
                </button>
              </td>
            </tr>
          </tbody>
        </table>
        <p v-if="!rows.length" class="plist__empty">Tidak ada produk yang cocok.</p>
      </div>
    </GlassPanel>
  </AdminShell>
</template>

<style scoped>
@import '../../assets/styles/tokens.css';

.plist__head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 1rem;
  margin-bottom: 1.25rem;
}

.plist__title {
  font-family: var(--font-display);
  font-size: var(--text-h);
  margin: 0 0 0.25rem;
}

.plist__count {
  color: var(--text-muted);
  font-size: 0.875rem;
  margin: 0;
}

.plist__panel {
  padding: 1.25rem;
}

.plist__search {
  max-width: 22rem;
  margin-bottom: 1rem;
}

.plist__table-wrap {
  overflow-x: auto;
}

.plist__table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.875rem;
}

.plist__table th {
  text-align: left;
  font-size: 0.75rem;
  font-family: var(--font-mono);
  text-transform: uppercase;
  letter-spacing: 0.06em;
  color: var(--text-muted);
  padding: 0.5rem 0.75rem;
  border-bottom: 1px solid var(--glass-border);
  white-space: nowrap;
}

.plist__table td {
  padding: 0.6rem 0.75rem;
  border-bottom: 1px dashed var(--glass-border);
  vertical-align: middle;
}

.plist__table tbody tr:last-child td {
  border-bottom: none;
}

.plist__name-cell {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  min-width: 16rem;
}

.plist__thumb {
  width: 2.5rem;
  height: 2.5rem;
  border-radius: var(--radius-inner);
  object-fit: cover;
  flex-shrink: 0;
  background: var(--glass-fill-hover);
}

.plist__thumb--empty {
  display: inline-block;
  border: 1px dashed var(--glass-border);
}

.plist__name {
  color: var(--text-primary);
  font-weight: 500;
  text-decoration: none;
}

.plist__name:hover {
  color: var(--accent-primary);
}

.plist__sub {
  color: var(--text-secondary);
}

.plist__price {
  color: var(--text-price);
  white-space: nowrap;
}

.plist__toggle {
  font-size: 0.75rem;
  font-weight: 600;
  padding: 0.3rem 0.7rem;
  border-radius: var(--radius-btn);
  border: 1px solid rgba(179, 66, 63, 0.35);
  background: transparent;
  color: #8f2f2c;
  cursor: pointer;
}

.plist__toggle--on {
  border-color: rgba(46, 107, 79, 0.35);
  background: rgba(46, 107, 79, 0.1);
  color: var(--accent-primary-hover);
}

.plist__toggle:disabled {
  opacity: 0.5;
  cursor: wait;
}

.plist__actions {
  white-space: nowrap;
  text-align: right;
}

.plist__actions-col {
  text-align: right !important;
}

.plist__actions .btn + .btn {
  margin-left: 0.4rem;
}

.plist__empty {
  color: var(--text-muted);
  text-align: center;
  padding: 2rem 0;
}
</style>