<script setup lang="ts">
import { computed, onBeforeUnmount, onMounted, ref } from 'vue'
import { useRoute } from 'vue-router'
import { Menu, X } from 'lucide-vue-next'

const open = ref(false)
const scrolled = ref(false)
const route = useRoute()

function onScroll() {
  scrolled.value = window.scrollY > 24
}

onMounted(() => {
  onScroll()
  window.addEventListener('scroll', onScroll, { passive: true })
})

onBeforeUnmount(() => window.removeEventListener('scroll', onScroll))

// transparan saat di home dan belum scroll, agar foto hero full ke sudut halaman
const transparent = computed(() => route.name === 'home' && !scrolled.value)

const links = [
  { to: '/katalog', label: 'Katalog' },
  { to: '/tentang', label: 'Tentang' },
  { to: '/kontak', label: 'Kontak' },
]
</script>

<template>
  <header class="app-header" :class="{ 'app-header--transparent': transparent }">
    <nav class="app-header__inner">
      <RouterLink to="/" class="app-header__logo" @click="open = false">
        <img
          src="/logo-icon-ade-orthoprost.png"
          alt="Ade Orthoprost"
          class="app-header__logo-img"
        />
      </RouterLink>

      <button
        type="button"
        class="app-header__toggle"
        :aria-expanded="open"
        aria-label="Buka menu"
        @click="open = !open"
      >
        <X v-if="open" :size="22" />
        <Menu v-else :size="22" />
      </button>

      <ul class="app-header__links" :class="{ 'is-open': open }">
        <li v-for="link in links" :key="link.to">
          <RouterLink :to="link.to" class="app-header__link" @click="open = false">
            {{ link.label }}
          </RouterLink>
        </li>
      </ul>
    </nav>
  </header>
</template>

<style scoped>
.app-header {
  position: sticky;
  top: 0;
  z-index: 40;
  background: var(--glass-fill);
  border-bottom: 1px solid var(--glass-border);
  backdrop-filter: blur(18px) saturate(140%);
  -webkit-backdrop-filter: blur(18px) saturate(140%);
  transition: background 0.3s ease, border-color 0.3s ease, backdrop-filter 0.3s ease;
}

.app-header--transparent {
  background: transparent;
  border-bottom-color: transparent;
  backdrop-filter: none;
  -webkit-backdrop-filter: none;
}

.app-header__inner {
  max-width: 1280px;
  margin: 0 auto;
  padding: 0.9rem 1.25rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
}

.app-header__logo {
  display: inline-flex;
  align-items: center;
  text-decoration: none;
}

.app-header__logo-img {
  height: 2.75rem;
  width: auto;
  object-fit: contain;
}

@media (max-width: 767px) {
  .app-header__logo-img {
    height: 2.25rem;
  }
}

.app-header__toggle {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 2.5rem;
  height: 2.5rem;
  background: transparent;
  border: 1px solid var(--glass-border);
  border-radius: 10px;
  color: var(--text-primary);
  cursor: pointer;
}

.app-header__links {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  align-items: center;
  gap: 0.25rem;
}

.app-header__link {
  display: block;
  padding: 0.5rem 0.9rem;
  border-radius: 10px;
  color: var(--text-secondary);
  font-size: 0.9375rem;
  font-weight: 500;
  text-decoration: none;
  transition: color 0.2s ease, background 0.2s ease;
}

.app-header__link:hover {
  color: var(--text-primary);
  background: var(--glass-fill-hover);
}

.app-header__link.router-link-active {
  color: var(--accent-primary);
  font-weight: 600;
}

.app-header__link.router-link-active::after {
  content: '';
  display: block;
  height: 2px;
  margin: 0.25rem auto 0;
  width: 1.25rem;
  background: var(--accent-primary);
}

@media (max-width: 767px) {
  .app-header__toggle {
    display: inline-flex;
  }

  .app-header__links {
    display: none;
    position: absolute;
    top: 100%;
    left: 0;
    right: 0;
    flex-direction: column;
    align-items: stretch;
    gap: 0.25rem;
    padding: 0.75rem 1.25rem 1rem;
    background: rgba(255, 255, 255, 0.9);
    border-bottom: 1px solid var(--glass-border);
    backdrop-filter: blur(18px) saturate(140%);
    -webkit-backdrop-filter: blur(18px) saturate(140%);
  }

  .app-header__links.is-open {
    display: flex;
  }

  .app-header__link {
    padding: 0.75rem 0.5rem;
  }
}

@media (min-width: 768px) {
  .app-header__toggle {
    display: none;
  }
}
</style>