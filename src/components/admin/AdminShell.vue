<script setup lang="ts">
import { useRouter } from 'vue-router'
import { useAuthStore } from '../../stores/auth.store'

const auth = useAuthStore()
const router = useRouter()

async function logout() {
  await auth.signOut()
  router.push({ name: 'admin-login' })
}
</script>

<template>
  <div class="admin-shell">
    <header class="admin-shell__bar">
      <div class="admin-shell__brand">
        <RouterLink to="/" class="admin-shell__home">adeorthoprost</RouterLink>
        <span class="admin-shell__sep">/</span>
        <span class="admin-shell__label">admin</span>
      </div>
      <nav class="admin-shell__nav" aria-label="Navigasi admin">
        <RouterLink to="/admin/dashboard">Dashboard</RouterLink>
        <RouterLink to="/admin/produk">Produk</RouterLink>
        <RouterLink to="/admin/pengaturan">Pengaturan</RouterLink>
      </nav>
      <div class="admin-shell__user">
        <span class="admin-shell__email" :title="auth.user?.email">{{ auth.user?.email }}</span>
        <button type="button" class="btn btn--ghost btn--sm" @click="logout">Keluar</button>
      </div>
    </header>
    <main class="admin-shell__main">
      <slot />
    </main>
  </div>
</template>

<style scoped>
.admin-shell {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.admin-shell__bar {
  position: sticky;
  top: 0;
  z-index: 40;
  display: flex;
  align-items: center;
  gap: 1.5rem;
  padding: 0.9rem 1.25rem;
  background: rgba(250, 250, 248, 0.85);
  backdrop-filter: blur(14px) saturate(120%);
  -webkit-backdrop-filter: blur(14px) saturate(120%);
  border-bottom: 1px solid var(--glass-border);
}

.admin-shell__brand {
  display: flex;
  align-items: baseline;
  gap: 0.4rem;
  font-family: var(--font-mono);
  font-size: 0.875rem;
  white-space: nowrap;
}

.admin-shell__home {
  color: var(--text-primary);
  text-decoration: none;
  font-weight: 600;
}

.admin-shell__home:hover {
  color: var(--accent-primary);
}

.admin-shell__sep {
  color: var(--text-muted);
}

.admin-shell__label {
  color: var(--accent-primary);
  font-weight: 600;
}

.admin-shell__nav {
  display: flex;
  gap: 0.25rem;
  flex: 1;
  min-width: 0;
  overflow-x: auto;
}

.admin-shell__nav a {
  padding: 0.45rem 0.9rem;
  border-radius: var(--radius-btn);
  color: var(--text-secondary);
  text-decoration: none;
  font-size: 0.875rem;
  font-weight: 500;
  white-space: nowrap;
  transition: background 0.2s ease, color 0.2s ease;
}

.admin-shell__nav a:hover {
  background: var(--glass-fill-hover);
  color: var(--text-primary);
}

.admin-shell__nav a.router-link-active {
  background: rgba(46, 107, 79, 0.12);
  color: var(--accent-primary-hover);
}

.admin-shell__user {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.admin-shell__email {
  font-size: 0.8125rem;
  color: var(--text-secondary);
  max-width: 16rem;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.admin-shell__main {
  flex: 1;
  width: 100%;
  max-width: 1100px;
  margin: 0 auto;
  padding: 2rem 1.25rem 4rem;
}

@media (max-width: 640px) {
  .admin-shell__bar {
    flex-wrap: wrap;
    gap: 0.6rem;
  }

  .admin-shell__nav {
    order: 3;
    width: 100%;
  }

  .admin-shell__email {
    display: none;
  }
}
</style>