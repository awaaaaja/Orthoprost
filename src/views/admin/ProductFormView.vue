<script setup lang="ts">
import { computed, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { z } from 'zod'
import { useCatalogStore } from '../../stores/catalog.store'
import { useSeo } from '../../composables/useSeo'
import { useImageUpload } from '../../composables/useImageUpload'
import AdminShell from '../../components/admin/AdminShell.vue'
import GlassPanel from '../../components/ui/GlassPanel.vue'
import { supabase } from '../../lib/supabaseClient'

const route = useRoute()
const router = useRouter()
const store = useCatalogStore()
const img = useImageUpload()
const { uploading, upload } = img

const isEdit = computed(() => route.name === 'admin-product-edit')
const productId = String(route.params.id ?? '')
useSeo(isEdit.value ? 'Edit Produk' : 'Produk Baru', 'Form produk Ade Orthoprost.')

store.fetchAll()

const form = ref({
  name: '',
  subcategory_id: '',
  price: '',
  price_note: '',
  material: '',
  description: '',
  is_active: true,
  display_order: '0',
})
const file = ref<File | null>(null)
const previewUrl = ref('')
const error = ref('')
const saving = ref(false)

const schema = z.object({
  name: z.string().min(1, 'Nama produk wajib diisi'),
  subcategory_id: z.string().uuid('Pilih sub-kategori'),
})

if (isEdit.value) {
  const p = store.productById(productId)
  if (p) {
    form.value = {
      name: p.name,
      subcategory_id: p.subcategory_id ?? '',
      price: p.price === null ? '' : String(p.price),
      price_note: p.price_note ?? '',
      material: p.material ?? '',
      description: p.description ?? '',
      is_active: p.is_active,
      display_order: String(p.display_order ?? 0),
    }
    previewUrl.value = p.image_url ?? ''
  }
}

const categories = computed(() =>
  store.categories.map((c) => ({
    ...c,
    subs: store.subcategoriesOf(c.id),
  })),
)

function onFile(event: Event) {
  const input = event.target as HTMLInputElement
  file.value = input.files?.[0] ?? null
  error.value = ''
  if (file.value) {
    const objectUrl = URL.createObjectURL(file.value)
    previewUrl.value = objectUrl
  }
}

async function save() {
  error.value = ''
  const parsed = schema.safeParse({ name: form.value.name, subcategory_id: form.value.subcategory_id })
  if (!parsed.success) {
    error.value = parsed.error.issues[0].message
    return
  }
  saving.value = true
  try {
    let image_url = previewUrl.value
    if (file.value) {
      image_url = await upload(file.value, productId || 'new')
    }
    const payload = {
      name: form.value.name.trim(),
      subcategory_id: form.value.subcategory_id,
      price: form.value.price === '' ? null : Number(form.value.price),
      price_note: form.value.price_note.trim() || null,
      material: form.value.material.trim() || null,
      description: form.value.description.trim() || null,
      image_url,
      is_active: form.value.is_active,
      display_order: Number(form.value.display_order) || 0,
    }
    if (isEdit.value) {
      const oldUrl = store.productById(productId)?.image_url ?? ''
      const { error: e } = await supabase.from('products').update(payload).eq('id', productId)
      if (e) throw e
      if (oldUrl && oldUrl !== image_url) {
        const oldPath = img.pathFromUrl(oldUrl)
        if (oldPath) await img.remove(oldPath)
      }
    } else {
      const { error: e } = await supabase.from('products').insert(payload)
      if (e) throw e
    }
    await store.fetchAll(true)
    router.push({ name: 'admin-products' })
  } catch (e) {
    error.value = e instanceof Error ? e.message : 'Gagal menyimpan produk'
  } finally {
    saving.value = false
  }
}
</script>

<template>
  <AdminShell>
    <h1 class="pform__title">{{ isEdit ? 'Edit Produk' : 'Tambah Produk' }}</h1>
    <p class="pform__hint">Isi minimal nama produk dan sub-kategori.</p>

    <p v-if="error" class="alert alert--error" role="alert">{{ error }}</p>

    <GlassPanel class="pform__panel">
      <form class="pform__form" novalidate @submit.prevent="save">
        <div class="field">
          <label for="pf-name">Nama Produk *</label>
          <input id="pf-name" v-model="form.name" class="input" type="text" placeholder="Cock Up Splint Dewasa" />
        </div>

        <div class="field">
          <label for="pf-sub">Sub-kategori *</label>
          <select id="pf-sub" v-model="form.subcategory_id" class="input">
            <option value="" disabled>Pilih sub-kategori…</option>
            <optgroup v-for="c in categories" :key="c.id" :label="c.name">
              <option v-for="s in c.subs" :key="s.id" :value="s.id">{{ s.name }}</option>
            </optgroup>
          </select>
        </div>

        <div class="pform__row">
          <div class="field">
            <label for="pf-price">Harga (Rp)</label>
            <input id="pf-price" v-model="form.price" class="input" type="number" min="0" step="50000" inputmode="numeric" placeholder="Kosongkan jika rahasia" />
          </div>
          <div class="field">
            <label for="pf-note">Catatan Harga</label>
            <input id="pf-note" v-model="form.price_note" class="input" type="text" placeholder="Mulai dari Rp 34.000.000" />
          </div>
        </div>

        <div class="field">
          <label for="pf-material">Bahan</label>
          <input id="pf-material" v-model="form.material" class="input" type="text" placeholder="Poly Propelene" />
        </div>

        <div class="field">
          <label for="pf-desc">Deskripsi</label>
          <textarea id="pf-desc" v-model="form.description" class="input" placeholder="Fungsi, indikasi, atau detail produk…"></textarea>
        </div>

        <div class="pform__row">
          <div class="field">
            <label for="pf-order">Urutan Tampil</label>
            <input id="pf-order" v-model="form.display_order" class="input" type="number" min="0" inputmode="numeric" />
          </div>
          <div class="field pform__check">
            <label class="pform__check-label">
              <input v-model="form.is_active" type="checkbox" />
              Tampil di katalog publik
            </label>
          </div>
        </div>

        <div class="field">
          <label for="pf-image">Foto Produk</label>
          <div v-if="previewUrl" class="pform__preview">
            <img :src="previewUrl" alt="Pratinjau foto produk" class="pform__preview-img" />
            <button type="button" class="btn btn--ghost btn--sm" @click="previewUrl = ''; file = null">Hapus foto</button>
          </div>
          <input id="pf-image" class="input" type="file" accept="image/*" @change="onFile" />
          <p class="pform__note">Foto dikompresi otomatis (maks 2 MB, WebP, 1600px).</p>
        </div>

        <div class="pform__actions">
          <button class="btn" type="submit" :disabled="saving || uploading">
            {{ saving ? 'Menyimpan…' : isEdit ? 'Simpan Perubahan' : 'Simpan Produk' }}
          </button>
          <RouterLink to="/admin/produk" class="btn btn--ghost">Batal</RouterLink>
        </div>
      </form>
    </GlassPanel>
  </AdminShell>
</template>

<style scoped>
@import '../../assets/styles/tokens.css';

.pform__title {
  font-family: var(--font-display);
  font-size: var(--text-h);
  margin: 0 0 0.25rem;
}

.pform__hint {
  color: var(--text-muted);
  font-size: 0.875rem;
  margin: 0 0 1.25rem;
}

.pform__panel {
  padding: 1.5rem;
  max-width: 44rem;
}

.pform__form {
  display: flex;
  flex-direction: column;
  gap: 1.1rem;
}

.pform__row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1rem;
}

@media (max-width: 640px) {
  .pform__row {
    grid-template-columns: 1fr;
  }
}

.pform__check-label {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 0.9375rem;
  color: var(--text-primary);
  cursor: pointer;
  padding-top: 1.9rem;
}

.pform__check input {
  accent-color: var(--accent-primary);
  width: 1.1rem;
  height: 1.1rem;
}

.pform__preview {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.pform__preview-img {
  width: 6rem;
  height: 6rem;
  object-fit: cover;
  border-radius: var(--radius-inner);
  border: 1px solid var(--glass-border);
}

.pform__note {
  font-size: 0.75rem;
  color: var(--text-muted);
  margin: 0.25rem 0 0;
}

.pform__actions {
  display: flex;
  gap: 0.75rem;
  margin-top: 0.5rem;
}
</style>