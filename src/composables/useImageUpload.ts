import { ref } from 'vue'
import imageCompression from 'browser-image-compression'
import { supabase } from '../lib/supabaseClient'

const BUCKET = 'product-images'

export function useImageUpload() {
  const uploading = ref(false)
  const error = ref('')

  const options = {
    maxSizeMB: 2,
    maxWidthOrHeight: 1600,
    useWebWorker: true,
    fileType: 'image/webp',
    initialQuality: 0.82,
  }

  async function upload(file: File, productId: string): Promise<string> {
    uploading.value = true
    error.value = ''
    try {
      const compressed = await imageCompression(file, options)
      const path = `${productId}-${Date.now()}.webp`
      const { error: upErr } = await supabase.storage.from(BUCKET).upload(path, compressed, {
        contentType: 'image/webp',
        upsert: true,
      })
      if (upErr) throw upErr
      const { data } = supabase.storage.from(BUCKET).getPublicUrl(path)
      return data.publicUrl
    } catch (e) {
      error.value = e instanceof Error ? e.message : 'Gagal mengunggah foto'
      throw e
    } finally {
      uploading.value = false
    }
  }

  async function remove(path: string) {
    await supabase.storage.from(BUCKET).remove([path])
  }

  function pathFromUrl(url: string): string {
    return url.split(`/object/public/${BUCKET}/`)[1] ?? ''
  }

  return { uploading, error, upload, remove, pathFromUrl }
}