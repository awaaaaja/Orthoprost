import { createRouter, createWebHistory } from 'vue-router'
import HomeView from '../views/public/HomeView.vue'
import CatalogView from '../views/public/CatalogView.vue'
import ProductDetailView from '../views/public/ProductDetailView.vue'
import AboutView from '../views/public/AboutView.vue'
import ContactView from '../views/public/ContactView.vue'
import LoginView from '../views/admin/LoginView.vue'
import DashboardView from '../views/admin/DashboardView.vue'
import ProductListView from '../views/admin/ProductListView.vue'
import ProductFormView from '../views/admin/ProductFormView.vue'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: '/', name: 'home', component: HomeView },
    { path: '/katalog', name: 'catalog', component: CatalogView },
    { path: '/produk/:id', name: 'product-detail', component: ProductDetailView },
    { path: '/tentang', name: 'about', component: AboutView },
    { path: '/kontak', name: 'contact', component: ContactView },
    {
      path: '/admin',
      component: { template: '<RouterView />' },
      children: [
        { path: 'login', name: 'admin-login', component: LoginView },
        { path: 'dashboard', name: 'admin-dashboard', component: DashboardView },
        { path: 'produk', name: 'admin-products', component: ProductListView },
        { path: 'produk/baru', name: 'admin-product-create', component: ProductFormView },
        { path: 'produk/:id/edit', name: 'admin-product-edit', component: ProductFormView },
      ],
    },
  ],
})

export default router