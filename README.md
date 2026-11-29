# SQL for Data Analyst & BigQuery

**[Bahasa Indonesia](#bahasa-indonesia) | [English](#english)**

---

## Bahasa Indonesia

Kumpulan query SQL dari program **Short Class SQL for Data Analyst and BigQuery Specialist** (Karirnex, 10 dan 15 September 2026; 6 jam pembelajaran dan 4 jam mini project).

### Dataset

Data fiktif **Toko Banana** (penjualan perangkat elektronik) berisi 10.000 transaksi dalam dua tabel:

- `transaksi_penjualan`: data order, pelanggan, channel penjualan, metode pembayaran, kurir, rating, dan laba
- `master_produk`: SKU, kategori, harga, stok, berat, dan garansi

Dataset mentah tidak disertakan dalam repositori ini.

### Materi yang Dipraktikkan

`SELECT` · `WHERE` · `DISTINCT` · `ORDER BY` · `LIKE` · `BETWEEN` · `GROUP BY` · `HAVING` · `CASE WHEN` · `INNER JOIN` / `LEFT JOIN` · Subquery · Derived table · CTE · View · Window function · `ROW_NUMBER`

### Struktur Repositori

```
short-class/
├── 01_pertemuan_1_dasar_sql.sql
├── 02_pertemuan_2_join_subquery_window.sql
└── 03_penugasan_1_dan_2.sql
```

### Ringkasan Mini Project

| No. | Pertanyaan Bisnis | Temuan Utama | Rekomendasi |
|---|---|---|---|
| 1.1 | Rata-rata ongkos kirim per kota | Jakarta Barat tertinggi (Rp18.431), lebih dari 5 kali Bandung (Rp3.402) | Membangun gudang transit dan menegosiasikan ulang kontrak dengan penyedia logistik |
| 1.2 | Tiga metode pembayaran dengan total belanja terbesar pada pelanggan korporat | Transfer Bank (Rp4,47 miliar), E-Wallet (Rp4,02 miliar), dan Kartu Kredit (Rp3,58 miliar) | Mengintegrasikan *virtual account* multi-bank dan menyusun program loyalitas B2B |
| 1.3 | Jumlah transaksi per rating pelanggan | Rating 5 (4.392) dan 4 (3.297) mendominasi; 1.173 transaksi belum diberi rating | Mengotomatisasi permintaan ulasan setelah pembelian |
| 2.1 | Jumlah pelanggan unik per kategori produk | Smartphone (1.667) dan Laptop (1.629) tertinggi | Memfokuskan akuisisi pada kategori utama dan menerapkan *bundling* untuk kategori lain |
| 2.2 | Sepuluh transaksi terbesar beserta status validitas | Seluruhnya berstatus valid (Selesai) | Menyediakan layanan khusus bagi pembeli bernilai tinggi |
| 2.3 | Rata-rata nilai order per kurir | J&T Express tertinggi (sekitar Rp20,1 juta) | Menjalin kemitraan strategis dengan kurir utama |

### Tools

Google BigQuery

---

## English

A collection of SQL queries from the **Short Class SQL for Data Analyst and BigQuery Specialist** program (Karirnex, September 10 and 15, 2026; 6 hours of instruction and a 4-hour mini project).

### Dataset

A fictional **Toko Banana** dataset (electronics retail) containing 10,000 transactions across two tables:

- `transaksi_penjualan` (sales transactions): orders, customers, sales channels, payment methods, couriers, ratings, and profit
- `master_produk` (product master): SKU, category, price, stock, weight, and warranty

The raw dataset is not included in this repository.

### Topics Practiced

`SELECT` · `WHERE` · `DISTINCT` · `ORDER BY` · `LIKE` · `BETWEEN` · `GROUP BY` · `HAVING` · `CASE WHEN` · `INNER JOIN` / `LEFT JOIN` · Subqueries · Derived tables · CTEs · Views · Window functions · `ROW_NUMBER`

### Repository Structure

```
short-class/
├── 01_pertemuan_1_dasar_sql.sql
├── 02_pertemuan_2_join_subquery_window.sql
└── 03_penugasan_1_dan_2.sql
```

### Mini Project Summary

| No. | Business Question | Key Finding | Recommendation |
|---|---|---|---|
| 1.1 | Average shipping cost per city | Jakarta Barat is highest (IDR 18,431), more than 5 times Bandung (IDR 3,402) | Build transit warehouses and renegotiate contracts with logistics providers |
| 1.2 | Top three payment methods by total spend among corporate customers | Bank Transfer (IDR 4.47 billion), E-Wallet (IDR 4.02 billion), and Credit Card (IDR 3.58 billion) | Integrate multi-bank virtual accounts and design a B2B loyalty program |
| 1.3 | Number of transactions per customer rating | Ratings of 5 (4,392) and 4 (3,297) dominate; 1,173 transactions have no rating | Automate post-purchase review requests |
| 2.1 | Unique customers per product category | Smartphone (1,667) and Laptop (1,629) rank highest | Focus acquisition on core categories and use bundling for the others |
| 2.2 | Ten largest transactions with a validity status | All are valid (completed) | Provide dedicated service for high-value buyers |
| 2.3 | Average order value per courier | J&T Express is highest (about IDR 20.1 million) | Build strategic partnerships with the top couriers |

### Tools

Google BigQuery
