import { toValue, watchEffect, type MaybeRefOrGetter } from 'vue'

const SITE_NAME = 'Ade Orthoprost'

export function applySeo(title: string, description: string) {
  document.title = `${title} | ${SITE_NAME}`
  let meta = document.querySelector<HTMLMetaElement>('meta[name="description"]')
  if (!meta) {
    meta = document.createElement('meta')
    meta.name = 'description'
    document.head.appendChild(meta)
  }
  meta.content = description
  let robots = document.querySelector<HTMLMetaElement>('meta[name="robots"]')
  if (robots) robots.remove()
}

export function useSeo(title: MaybeRefOrGetter<string>, description: MaybeRefOrGetter<string>) {
  watchEffect(() => applySeo(toValue(title), toValue(description)))
}