<script setup lang="ts">
import { ref } from 'vue'
import { z } from 'zod'
import { useAuthStore } from '../../stores/auth.store'
import { useSeo } from '../../composables/useSeo'
import AdminShell from '../../components/admin/AdminShell.vue'
import GlassPanel from '../../components/ui/GlassPanel.vue'

useSeo('Pengaturan Akun', 'Ubah email dan password akun admin.')

const auth = useAuthStore()

const emailForm = ref({ email: '', confirm: '' })
const passForm = ref({ password: '', confirm: '' })
const emailError = ref('')
const passError = ref('')
const emailSuccess = ref('')
const passSuccess = ref('')
const busyEmail = ref(false)
const busyPass = ref(false)

const emailSchema = z
  .object({
    email: z.string().email('Masukkan alamat email yang valid'),
    confirm: z.string().email('Masukkan alamat email yang valid'),
  })
  .refine((v) => v.email === v.confirm, { message: 'Email tidak sama dengan konfirmasi', path: ['confirm'] })

const passSchema = z
  .object({
    password: z.string().min(6, 'Password minimal 6 karakter'),
    confirm: z.string().min(6, 'Password minimal 6 karakter'),
  })
  .refine((v) => v.password === v.confirm, { message: 'Password tidak sama dengan konfirmasi', path: ['confirm'] })

const hasChange = (v: string) => v !== (auth.user?.email ?? '')

async function changeEmail() {
  emailError.value = ''
  emailSuccess.value = ''
  const parsed = emailSchema.safeParse(emailForm.value)
  if (!parsed.success) {
    emailError.value = parsed.error.issues[0].message
    return
  }
  if (!hasChange(parsed.data.email)) {
    emailError.value = 'Email baru sama dengan email saat ini'
    return
  }
  busyEmail.value = true
  try {
    await auth.updateEmail(parsed.data.email)
    emailSuccess.value =
      'Permintaan verifikasi terkirim. Selesaikan langkah verifikasi di bawah untuk mengaktifkan email baru.'
    emailForm.value = { email: '', confirm: '' }
  } catch (e) {
    emailError.value = e instanceof Error ? e.message : 'Gagal mengirim permintaan'
  } finally {
    busyEmail.value = false
  }
}

async function changePassword() {
  passError.value = ''
  passSuccess.value = ''
  const parsed = passSchema.safeParse(passForm.value)
  if (!parsed.success) {
    passError.value = parsed.error.issues[0].message
    return
  }
  busyPass.value = true
  try {
    await auth.updatePassword(parsed.data.password)
    passSuccess.value = 'Password berhasil diganti. Gunakan password baru pada login berikutnya.'
    passForm.value = { password: '', confirm: '' }
  } catch (e) {
    passError.value = e instanceof Error ? e.message : 'Gagal mengganti password'
  } finally {
    busyPass.value = false
  }
}

const lastSignIn = auth.user?.last_sign_in_at
  ? new Date(auth.user.last_sign_in_at).toLocaleString('id-ID')
  : '—'
</script>

<template>
  <AdminShell>
    <h1 class="set__title">Pengaturan Akun</h1>
    <p class="set__hint">Kelola keamanan akun admin Ade Orthoprost.</p>

    <div class="set__grid">
      <GlassPanel class="set__panel">
        <h2 class="set__panel-title">Ubah Alamat Email</h2>
        <p class="set__current">
          Email saat ini: <strong>{{ auth.user?.email }}</strong>
          <span v-if="lastSignIn" class="set__last"> · login terakhir {{ lastSignIn }}</span>
        </p>

        <form class="set__form" novalidate @submit.prevent="changeEmail">
          <div class="field">
            <label for="set-email">Email Baru</label>
            <input id="set-email" v-model="emailForm.email" class="input" type="email" autocomplete="email" placeholder="admin-baru@email.com" />
          </div>
          <div class="field">
            <label for="set-email-confirm">Ketik Ulang Email Baru</label>
            <input id="set-email-confirm" v-model="emailForm.confirm" class="input" type="email" placeholder="admin-baru@email.com" />
          </div>

          <p v-if="emailError" class="alert alert--error" role="alert">{{ emailError }}</p>
          <p v-if="emailSuccess" class="alert alert--success" role="status">{{ emailSuccess }}</p>

          <button class="btn" type="submit" :disabled="busyEmail">
            {{ busyEmail ? 'Mengirim…' : 'Kirim Permintaan Ganti Email' }}
          </button>
        </form>

        <div v-if="emailSuccess" class="set__steps" role="note">
          <h3 class="set__steps-title">Langkah verifikasi:</h3>
          <ol class="set__steps-list">
            <li>Buka kotak masuk <strong>email baru</strong> (periksa juga folder Spam).</li>
            <li>Klik tautan <em>“Confirm email address change”</em> yang dikirim Supabase.</li>
            <li>Setelah dikonfirmasi, keluar lalu <strong>login ulang dengan email baru</strong>.</li>
          </ol>
          <p class="set__steps-note">Email lama tetap aktif sampai verifikasi selesai. Bila tautan kedaluwarsa, kirim ulang permintaan ini.</p>
        </div>
      </GlassPanel>

      <GlassPanel class="set__panel">
        <h2 class="set__panel-title">Ubah Password</h2>
        <p class="set__current">Ganti kata sandi login admin. Minimal 6 karakter.</p>

        <form class="set__form" novalidate @submit.prevent="changePassword">
          <div class="field">
            <label for="set-pass">Password Baru</label>
            <input id="set-pass" v-model="passForm.password" class="input" type="password" autocomplete="new-password" placeholder="••••••••" />
          </div>
          <div class="field">
            <label for="set-pass-confirm">Ketik Ulang Password Baru</label>
            <input id="set-pass-confirm" v-model="passForm.confirm" class="input" type="password" autocomplete="new-password" placeholder="••••••••" />
          </div>

          <p v-if="passError" class="alert alert--error" role="alert">{{ passError }}</p>
          <p v-if="passSuccess" class="alert alert--success" role="status">{{ passSuccess }}</p>

          <button class="btn" type="submit" :disabled="busyPass">
            {{ busyPass ? 'Menyimpan…' : 'Ganti Password' }}
          </button>
        </form>

        <p class="set__note">Sesi admin lain akan diminta login ulang dengan password baru.</p>
      </GlassPanel>
    </div>
  </AdminShell>
</template>

<style scoped>
@import '../../assets/styles/tokens.css';

.set__title {
  font-family: var(--font-display);
  font-size: var(--text-h);
  margin: 0 0 0.25rem;
}

.set__hint {
  color: var(--text-muted);
  font-size: 0.875rem;
  margin: 0 0 1.25rem;
}

.set__grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1rem;
  align-items: start;
}

@media (max-width: 760px) {
  .set__grid {
    grid-template-columns: 1fr;
  }
}

.set__panel {
  padding: 1.5rem;
}

.set__panel-title {
  font-size: 1rem;
  margin: 0 0 0.5rem;
}

.set__current {
  font-size: 0.875rem;
  color: var(--text-secondary);
  margin: 0 0 1.25rem;
  word-break: break-all;
}

.set__last {
  color: var(--text-muted);
}

.set__form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.set__steps {
  margin-top: 1.25rem;
  padding: 1rem 1.1rem;
  background: rgba(46, 107, 79, 0.07);
  border: 1px solid rgba(46, 107, 79, 0.3);
  border-radius: var(--radius-btn);
}

.set__steps-title {
  font-size: 0.8125rem;
  font-family: var(--font-mono);
  text-transform: uppercase;
  letter-spacing: 0.05em;
  color: var(--accent-primary-hover);
  margin: 0 0 0.5rem;
}

.set__steps-list {
  margin: 0;
  padding-left: 1.25rem;
  font-size: 0.875rem;
  line-height: 1.7;
  color: var(--text-secondary);
}

.set__steps-note {
  margin: 0.75rem 0 0;
  font-size: 0.8125rem;
  color: var(--text-muted);
}

.set__note {
  margin: 1.25rem 0 0;
  font-size: 0.8125rem;
  color: var(--text-muted);
}
</style>