<script setup lang="ts">
withDefaults(defineProps<{ interactive?: boolean }>(), { interactive: false })
</script>

<template>
  <div class="glass-panel" :class="{ 'glass-panel--interactive': interactive }">
    <slot />
  </div>
</template>