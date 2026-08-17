import { createApp } from 'vue'
import { createPinia } from 'pinia'
import { MotionPlugin, fadeVisibleOnce, popVisibleOnce, slideVisibleOnceBottom } from '@vueuse/motion'
import router from './router'
import './assets/styles/main.css'
import App from './App.vue'

const MotionPresets = {
  fade: fadeVisibleOnce,
  rise: slideVisibleOnceBottom,
  pop: popVisibleOnce,
}

createApp(App)
  .use(createPinia())
  .use(router)
  .use(MotionPlugin, { directives: MotionPresets })
  .mount('#app')