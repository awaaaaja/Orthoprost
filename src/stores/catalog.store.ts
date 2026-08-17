import { defineStore } from 'pinia'
import { ref } from 'vue'
import { supabase } from '../lib/supabaseClient'
import type { Database } from '../types/database.types'

type Category = Database['public']['Tables']['categories']['Row']
type Subcategory = Database['public']['Tables']['subcategories']['Row']
type Product = Database['public']['Tables']['products']['Row']

export const useCatalogStore = defineStore('catalog', () => {
  const categories = ref<Category[]>([])
  const subcategories = ref<Subcategory[]>([])
  const products = ref<Product[]>([])
  const loading = ref(false)
  const error = ref('')
  const loaded = ref(false)

  async function fetchAll(force = false) {
    if (loaded.value && !force) return
    loading.value = true
    error.value = ''
    try {
      const [cat, sub, prod] = await Promise.all([
        supabase.from('categories').select('*').order('display_order'),
        supabase.from('subcategories').select('*').order('display_order'),
        supabase.from('products').select('*').order('display_order'),
      ])
      if (cat.error) throw cat.error
      if (sub.error) throw sub.error
      if (prod.error) throw prod.error
      categories.value = cat.data
      subcategories.value = sub.data
      products.value = prod.data
      loaded.value = true
    } catch (e) {
      error.value = e instanceof Error ? e.message : 'Gagal memuat katalog'
    } finally {
      loading.value = false
    }
  }

  function subcategoriesOf(categoryId: string): Subcategory[] {
    return subcategories.value.filter((s) => s.category_id === categoryId)
  }

  function productsOf(subcategoryId: string): Product[] {
    return products.value.filter((p) => p.subcategory_id === subcategoryId)
  }

  function subcategoryOf(product: Product): Subcategory | undefined {
    return subcategories.value.find((s) => s.id === product.subcategory_id)
  }

  function categoryOf(product: Product): Category | undefined {
    const sub = subcategoryOf(product)
    return sub ? categories.value.find((c) => c.id === sub.category_id) : undefined
  }

  function productById(id: string): Product | undefined {
    return products.value.find((p) => p.id === id)
  }

  return {
    categories,
    subcategories,
    products,
    loading,
    error,
    loaded,
    fetchAll,
    subcategoriesOf,
    productsOf,
    subcategoryOf,
    categoryOf,
    productById,
  }
})