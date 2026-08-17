<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { z } from 'zod'
import { useAuthStore } from '../../stores/auth.store'
import { useSeo } from '../../composables/useSeo'
import GlassPanel from '../../components/ui/GlassPanel.vue'

useSeo('Login Admin', 'Akses panel admin Ade Orthoprost.')

const auth = useAuthStore()
const router = useRouter()
const email = ref('')
const password = ref('')
const error = ref('')
const loading = ref(false)

const schema = z.object({
  email: z.string().email('Masukkan email yang valid'),
  password: z.string().min(6, 'Password minimal 6 karakter'),
})

async function submit() {
  error.value = ''
  const parsed = schema.safeParse({ email: email.value, password: password.value })
  if (!parsed.success) {
    error.value = parsed.error.issues[0].message
    return
  }
  loading.value = true
  try {
    await auth.signIn(parsed.data.email, parsed.data.password)
    router.push({ name: 'admin-dashboard' })
  } catch (e) {
    error.value = e instanceof Error ? e.message : 'Gagal masuk'
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <div class="login">
    <GlassPanel class="login__card">
      <h1 class="login__title">Login Admin</h1>
      <p class="login__hint">Masuk untuk mengelola katalog Ade Orthoprost.</p>

      <form class="login__form" novalidate @submit.prevent="submit">
        <div class="field">
          <label for="login-email">Email</label>
          <input id="login-email" v-model="email" class="input" type="email" autocomplete="email" placeholder="admin@adeorthoprost.id" />
        </div>
        <div class="field">
          <label for="login-password">Password</label>
          <input id="login-password" v-model="password" class="input" type="password" autocomplete="current-password" placeholder="••••••••" />
        </div>

        <p v-if="error" class="alert alert--error" role="alert">{{ error }}</p>

        <button class="btn" type="submit" :disabled="loading">
          {{ loading ? 'Memproses…' : 'Masuk' }}
        </button>
      </form>

      <p class="login__note">Butuh bantuan masuk? Hubungi pengelola sistem.</p>
    </GlassPanel>
  </div>
</template>

<style scoped>
.login {
  min-height: 100vh;
  display: grid;
  place-items: center;
  padding: 1.25rem;
}

.login__card {
  width: 100%;
  max-width: 26rem;
  padding: 2rem;
}

.login__title {
  font-family: var(--font-display);
  font-size: var(--text-h);
  margin: 0 0 0.35rem;
  letter-spacing: -0.01em;
}

.login__hint {
  color: var(--text-secondary);
  font-size: 0.9375rem;
  margin: 0 0 1.5rem;
}

.login__form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.login__note {
  margin: 1.5rem 0 0;
  font-size: 0.8125rem;
  color: var(--text-muted);
}
</style>