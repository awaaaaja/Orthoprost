<script setup lang="ts">
import { RouterView } from 'vue-router'
import AppHeader from './components/layout/AppHeader.vue'
import AppFooter from './components/layout/AppFooter.vue'
import WaButton from './components/ui/WaButton.vue'
</script>

<template>
  <div class="app-shell grain">
    <a href="#app-main" class="skip-link">Langsung ke konten utama</a>
    <AppHeader />
    <main id="app-main" class="app-main">
      <RouterView />
    </main>
    <AppFooter />
    <WaButton />
  </div>
</template>

<style scoped>
.app-shell {
  display: flex;
  flex-direction: column;
  min-height: 100dvh;
}

.app-main {
  flex: 1;
}
</style>