# Olist E-Commerce SQL Analysis

Analisis SQL terhadap data e-commerce Brazil (Olist) untuk mengidentifikasi
faktor yang mempengaruhi kepuasan pelanggan dan performa penjualan.

## Business Question
Di mana perusahaan kehilangan revenue atau kepuasan pelanggan, dan apa yang
sebaiknya diperbaiki lebih dulu?

## Tools
- SQLite (DB Browser for SQLite)
- Dataset: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle)

## Dataset
5 tabel digunakan dari dataset Olist:
- `olist_orders_dataset` — data order & timestamp
- `olist_order_items_dataset` — item & harga per order
- `olist_customers_dataset` — data pelanggan
- `olist_order_reviews_dataset` — skor review pelanggan
- `olist_products_dataset` — kategori produk

## Key Findings

**1. Pertumbuhan order jelas terlihat sejak awal 2017.**
Dari hanya 2 order di September 2016, jumlah order naik menjadi 797 di
Januari 2017 dan terus tumbuh hingga 2.386 order di April 2017.

**2. Kategori "beleza_saude" (kesehatan & kecantikan) adalah penyumbang
revenue tertinggi**, diikuti oleh "relogios_presentes" (jam & hadiah) dan
"cama_mesa_banho" (perlengkapan rumah tangga).

**3. Mayoritas pelanggan puas, namun ada kelompok signifikan yang tidak.**
57.328 review bertengger di skor 5, tapi 11.424 review berada di skor 1 —
jumlahnya lebih tinggi dari gabungan skor 2 dan 3.

**4. Waktu pengiriman adalah prediktor kuat kepuasan pelanggan.**
Ini insight paling penting dari analisis ini:

| Review Score | Rata-rata Hari Pengiriman |
|---|---|
| 1 (terburuk) | 21.3 hari |
| 2 | 16.7 hari |
| 3 | 14.3 hari |
| 4 | 12.3 hari |
| 5 (terbaik) | 10.7 hari |

Order dengan review 1 bintang butuh waktu pengiriman **hampir 2x lebih lama**
dibanding order dengan review 5 bintang.

## Recommendation
Mempercepat waktu pengiriman — khususnya untuk order yang berisiko
terlambat — berpotensi menaikkan skor kepuasan pelanggan secara signifikan.
Prioritaskan investigasi pada rute/wilayah dengan waktu pengiriman
di atas rata-rata sebagai langkah pertama.

## Limitations
- `customer_id` pada dataset ini unik per-order, bukan per-orang. Analisis
  repeat-purchase menggunakan `customer_unique_id` sebagai penyesuaian.
- Analisis tidak memasukkan biaya operasional/logistik, sehingga rekomendasi
  bersifat directional, bukan kalkulasi ROI penuh.

## Files
- [`queries.sql`](./queries.sql) — seluruh query SQL yang digunakan

---
*Dashboard interaktif dari analisis ini: [link akan ditambahkan setelah publish di Tableau Public]*
