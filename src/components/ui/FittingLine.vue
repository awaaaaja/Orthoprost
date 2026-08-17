<script setup lang="ts">
withDefaults(defineProps<{ label?: string }>(), { label: '' })
</script>

<template>
  <div class="fitting-line">
    <span class="fitting-line__dot" aria-hidden="true" />
    <span class="fitting-line__dash" aria-hidden="true" />
    <span class="fitting-line__dot" aria-hidden="true" />
    <span v-if="label" class="fitting-line__label">{{ label }}</span>
  </div>
</template>