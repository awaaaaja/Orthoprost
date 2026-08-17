import { createRouter, createWebHistory } from 'vue-router'
import { applySeo } from '../composables/useSeo'
import HomeView from '../views/public/HomeView.vue'
import CatalogView from '../views/public/CatalogView.vue'
import ProductDetailView from '../views/public/ProductDetailView.vue'
import AboutView from '../views/public/AboutView.vue'
import ContactView from '../views/public/ContactView.vue'
import NotFoundView from '../views/public/NotFoundView.vue'
import LoginView from '../views/admin/LoginView.vue'
import DashboardView from '../views/admin/DashboardView.vue'
import ProductListView from '../views/admin/ProductListView.vue'
import ProductFormView from '../views/admin/ProductFormView.vue'

const router = createRouter({
  history: createWebHistory(),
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
      component: { template: '<RouterView />' },
      meta: { robots: 'noindex' },
      children: [
        { path: 'login', name: 'admin-login', component: LoginView },
        { path: 'dashboard', name: 'admin-dashboard', component: DashboardView },
        { path: 'produk', name: 'admin-products', component: ProductListView },
        { path: 'produk/baru', name: 'admin-product-create', component: ProductFormView },
        { path: 'produk/:id/edit', name: 'admin-product-edit', component: ProductFormView },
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