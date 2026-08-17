import { createRouter, createWebHistory } from 'vue-router'
import { h } from 'vue'
import { RouterView } from 'vue-router'
import { applySeo } from '../composables/useSeo'
import { useAuthStore } from '../stores/auth.store'
import HomeView from '../views/public/HomeView.vue'
import CatalogView from '../views/public/CatalogView.vue'
import ProductDetailView from '../views/public/ProductDetailView.vue'
import AboutView from '../views/public/AboutView.vue'
import ContactView from '../views/public/ContactView.vue'
import NotFoundView from '../views/public/NotFoundView.vue'

const AdminLogin = () => import('../views/admin/LoginView.vue')
const AdminDashboard = () => import('../views/admin/DashboardView.vue')
const AdminProducts = () => import('../views/admin/ProductListView.vue')
const AdminProductForm = () => import('../views/admin/ProductFormView.vue')
const AdminSettings = () => import('../views/admin/SettingsView.vue')

const router = createRouter({
  history: createWebHistory(),
  scrollBehavior(_to, _from, savedPosition) {
    // ponytail: back/forward pulihkan posisi scroll, navigasi biasa ke atas
    return savedPosition ?? { top: 0 }
  },
  routes: [
    {
      path: '/',
      name: 'home',
      component: HomeView,
      meta: {
        title: 'Spesialis Ortotik dan Prostetik di Padang',
        description:
          'Ade Orthoprost menyediakan kaki palsu, tangan palsu, brace, dan alat bantu ortopedi custom-fit di Padang, Sumatera Barat.',
      },
    },
    {
      path: '/katalog',
      name: 'catalog',
      component: CatalogView,
      meta: {
        title: 'Katalog Alat Bantu Ortopedi',
        description:
          'Lihat katalog lengkap alat ortopedi dan prostetik: orthosis tungkai, orthosis spinal, prosthesis, dan alat bantu mobilitas dengan harga dan bahan tertera.',
      },
    },
    {
      path: '/produk/:id',
      name: 'product-detail',
      component: ProductDetailView,
      meta: {
        title: 'Detail Produk',
        description: 'Detail alat bantu ortopedi dan prostetik, termasuk harga, bahan, dan cara pemesanan via WhatsApp.',
      },
    },
    {
      path: '/tentang',
      name: 'about',
      component: AboutView,
      meta: {
        title: 'Tentang Kami',
        description:
          'Profil Ade Orthoprost, spesialis ortotik prostetik yang dikelola Ade Saputra, Amd. OP di Padang. Layanan kaki palsu, tangan palsu, dan alat bantu ortopedi.',
      },
    },
    {
      path: '/kontak',
      name: 'contact',
      component: ContactView,
      meta: {
        title: 'Kontak dan Lokasi',
        description:
          'Hubungi Ade Orthoprost via WhatsApp dan Instagram untuk konsultasi, pengukuran, atau pemesanan alat bantu ortopedi di Padang.',
      },
    },
    {
      path: '/admin',
      component: { render: () => h(RouterView) },
      meta: { robots: 'noindex', requiresAuth: true },
      children: [
        { path: 'login', name: 'admin-login', component: AdminLogin, meta: { requiresAuth: false } },
        { path: 'dashboard', name: 'admin-dashboard', component: AdminDashboard },
        { path: 'produk', name: 'admin-products', component: AdminProducts },
        { path: 'produk/baru', name: 'admin-product-create', component: AdminProductForm },
        { path: 'produk/:id/edit', name: 'admin-product-edit', component: AdminProductForm },
        { path: 'pengaturan', name: 'admin-settings', component: AdminSettings },
      ],
    },
    {
      path: '/:pathMatch(.*)*',
      name: 'not-found',
      component: NotFoundView,
      meta: {
        title: 'Halaman Tidak Ditemukan',
        description: 'Halaman yang Anda cari tidak ditemukan di Ade Orthoprost.',
      },
    },
  ],
})

router.beforeEach(async (to) => {
  const auth = useAuthStore()
  if (!auth.ready) await auth.fetchSession()
  if (to.meta.requiresAuth === false) {
    if (auth.user && to.name === 'admin-login') return { name: 'admin-dashboard' }
    return true
  }
  if (to.matched.some((r) => r.meta.requiresAuth) && !auth.user) {
    return { name: 'admin-login' }
  }
  return true
})

router.afterEach((to) => {
  applySeo(
    String(to.meta.title ?? 'Spesialis Ortotik dan Prostetik'),
    String(
      to.meta.description ??
        'Ade Orthoprost, spesialis ortotik dan prostetik custom-fit di Padang. Kaki palsu, tangan palsu, brace, dan alat bantu ortopedi.',
    ),
  )
  let robots = document.querySelector<HTMLMetaElement>('meta[name="robots"]')
  if (to.meta.robots === 'noindex') {
    if (!robots) {
      robots = document.createElement('meta')
      robots.name = 'robots'
      document.head.appendChild(robots)
    }
    robots.content = 'noindex, nofollow'
  } else if (robots) {
    robots.remove()
  }
})

export default router