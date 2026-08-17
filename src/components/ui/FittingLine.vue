<script setup lang="ts">
withDefaults(defineProps<{ label?: string; heading?: boolean }>(), { label: '', heading: false })
</script>

<template>
  <div class="fitting-line">
    <span class="fitting-line__dot" aria-hidden="true" />
    <span class="fitting-line__dash" aria-hidden="true" />
    <span class="fitting-line__dot" aria-hidden="true" />
    <component :is="heading ? 'h2' : 'span'" v-if="label" class="fitting-line__label">
      {{ label }}
    </component>
  </div>
</template>