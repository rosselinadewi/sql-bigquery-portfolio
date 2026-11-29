-- ============================================================
-- Short Class SQL for Data Analyst & BigQuery Specialist
-- Pertemuan 1: Dasar-dasar SQL
-- Dataset  : toko_banana
-- Tabel    : transaksi_penjualan
-- Tools    : Google BigQuery
-- ============================================================


-- 1. Mengambil semua kolom dari tabel transaksi
SELECT *
FROM toko_banana.transaksi_penjualan;


-- 2. Mengambil beberapa kolom saja, hanya 5 baris teratas
SELECT tanggal, `Nama Pelanggan`
FROM toko_banana.transaksi_penjualan
LIMIT 5;


-- 3. Mengambil channel penjualan tanpa data berulang (DISTINCT)
SELECT DISTINCT `Channel Penjualan`
FROM toko_banana.transaksi_penjualan;


-- 4. Mengurutkan data dari yang paling baru berdasarkan tanggal (ORDER BY)
-- ASC  = dari kecil ke besar / dari paling lama ke paling baru (default)
-- DESC = dari besar ke kecil / dari paling baru ke paling lama
SELECT *
FROM toko_banana.transaksi_penjualan
ORDER BY tanggal DESC
LIMIT 10;


-- 5. Mengambil transaksi hanya dari channel Toko Orange (WHERE)
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE `Channel Penjualan` = 'Toko Orange';


-- 6. Mengambil transaksi dengan total tagihan lebih dari 25.000.000
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE `Total Tagihan` > 25000000;


-- 7. Melihat kategori produk apa saja yang ada
SELECT DISTINCT Kategori
FROM toko_banana.transaksi_penjualan;


-- 8. Transaksi dari Bandung, kecuali kategori Aksesoris (NOT)
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE Kota = 'Bandung'
  AND NOT Kategori = 'Aksesoris';


-- 9. Transaksi dengan metode pembayaran Transfer Bank atau Kartu Kredit,
--    tetapi pembelinya harus dari Bandung (AND + OR)
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE (`Metode Pembayaran` = 'Transfer Bank' OR `Metode Pembayaran` = 'Kartu Kredit')
  AND Kota = 'Bandung';

-- Cara yang lebih singkat dengan IN
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE `Metode Pembayaran` IN ('Transfer Bank', 'Kartu Kredit')
  AND Kota = 'Bandung';


-- 10. LIKE: mencari data berdasarkan pola teks
-- Transaksi untuk produk yang namanya diawali "Banana"
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE `Nama Produk` LIKE 'Banana%';

-- Pelanggan yang namanya mengandung "Customer_12"
-- (catatan: tanda _ pada LIKE berarti "satu karakter apa saja")
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE `Nama Pelanggan` LIKE '%Customer_12%';

-- Transaksi dari kota yang namanya mengandung "Jakarta", urut dari terbaru
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE Kota LIKE '%Jakarta%'
ORDER BY tanggal DESC;


-- 11. Rentang tanggal: 1 Juni - 30 Juni 2025, diurutkan dari total tagihan terbesar
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE tanggal >= '2025-06-01'
  AND tanggal <= '2025-06-30'
ORDER BY `Total Tagihan` DESC;

-- Cara yang sama dengan BETWEEN
SELECT *
FROM toko_banana.transaksi_penjualan
WHERE tanggal BETWEEN '2025-06-01' AND '2025-06-30'
ORDER BY `Total Tagihan` DESC;


-- 12. Agregasi: fungsi untuk meringkas data (SUM, AVG, MIN, MAX, COUNT)
SELECT
  SUM(`Total Tagihan`) AS `Total Tagihan`,
  AVG(`Total Tagihan`) AS `Rerata Tagihan`
FROM toko_banana.transaksi_penjualan;


-- 13. GROUP BY: total tagihan per channel penjualan khusus bulan Mei,
--     diurutkan dari yang tertinggi
SELECT
  `Channel Penjualan`,
  SUM(`Total Tagihan`) AS `Sum Total Tagihan`
FROM toko_banana.transaksi_penjualan
WHERE tanggal BETWEEN '2025-05-01' AND '2025-05-31'
GROUP BY `Channel Penjualan`
ORDER BY `Sum Total Tagihan` DESC;


-- 14. HAVING: menyaring hasil agregasi
-- Produk yang terjual lebih dari 500 unit (meringkas penjualan per produk)
SELECT
  `Nama Produk`,
  SUM(Jumlah) AS `Total Terjual`
FROM toko_banana.transaksi_penjualan
GROUP BY `Nama Produk`
HAVING `Total Terjual` > 500
ORDER BY `Total Terjual` DESC;


-- 15. CASE WHEN: membuat kolom baru berdasarkan kondisi (seperti IF di Excel)
-- Kategori tagihan: > 500 juta = Besar, > 250 juta = Sedang, selebihnya = Kecil
SELECT
  *,
  CASE
    WHEN `Total Tagihan` > 500000000 THEN 'Besar'
    WHEN `Total Tagihan` > 250000000 THEN 'Sedang'
    ELSE 'Kecil'
  END AS `Kategori Tagihan`
FROM toko_banana.transaksi_penjualan;
