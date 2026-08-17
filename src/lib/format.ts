const WA_NUMBER = import.meta.env.VITE_WA_NUMBER ?? '6281374000597'

export function buildWaLink(productName?: string): string {
  const text = productName
    ? `Halo Ade Orthoprost, saya ingin bertanya tentang ${productName}.`
    : 'Halo Ade Orthoprost, saya ingin konsultasi tentang alat bantu ortopedi.'
  return `https://wa.me/${WA_NUMBER}?text=${encodeURIComponent(text)}`
}

export function formatRupiah(value: number | null, note?: string | null): string {
  if (value === null) return note ?? 'Hubungi untuk info harga'
  return 'Rp ' + value.toLocaleString('id-ID')
}