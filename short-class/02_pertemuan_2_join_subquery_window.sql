-- ============================================================
-- Short Class SQL for Data Analyst & BigQuery Specialist
-- Pertemuan 2: JOIN, Subquery, CTE, View, Window Function
-- Dataset  : toko_banana
-- Tabel    : transaksi_penjualan, master_produk
-- Tools    : Google BigQuery
-- Relasi   : transaksi_penjualan.`SKU Produk` = master_produk.SKU
-- ============================================================


-- ------------------------------------------------------------
-- A. JOIN
-- ------------------------------------------------------------

-- 1. INNER JOIN tabel transaksi dan master produk
-- Catatan: kolom `Nama Produk`, Kategori, dan Garansi ada di kedua tabel,
-- jadi kolom kembarannya dari master_produk dikecualikan (EXCEPT)
-- supaya hasil tidak memiliki nama kolom ganda.
SELECT
  t.*,
  p.* EXCEPT (`Nama Produk`, Kategori, Garansi)
FROM toko_banana.transaksi_penjualan AS t
INNER JOIN toko_banana.master_produk AS p
  ON t.`SKU Produk` = p.SKU;


-- 2. Ambil no pesanan, nama produk, dan stok yang tersisa
SELECT
  t.`No Pesanan`,
  t.`Nama Produk`,
  p.`Stok Tersedia`
FROM toko_banana.transaksi_penjualan AS t
INNER JOIN toko_banana.master_produk AS p
  ON t.`SKU Produk` = p.SKU;


-- 3. Cara singkat: JOIN saja sudah dianggap INNER JOIN
-- Total penjualan (unit) per produk
SELECT
  p.`Nama Produk`,
  SUM(t.Jumlah) AS `Total Penjualan`
FROM toko_banana.transaksi_penjualan AS t
JOIN toko_banana.master_produk AS p
  ON t.`SKU Produk` = p.SKU
GROUP BY 1
ORDER BY 2;


-- 4. LEFT JOIN
-- Mempertahankan semua baris tabel kiri; baris tabel kanan hanya muncul
-- jika ada pasangannya (irisan), sisanya NULL. RIGHT JOIN kebalikannya.
-- Biasanya dipakai untuk mencari data yang NULL (misalnya produk tidak terjual).
-- Kalau hanya ingin data yang cocok di kedua tabel, pakai INNER JOIN.

-- Total order dan total tagihan per kategori, hanya untuk order berstatus Selesai
SELECT
  p.Kategori,
  COUNT(*) AS `Total Order`,
  SUM(t.`Total Tagihan`) AS `Total Bill`
FROM toko_banana.transaksi_penjualan AS t
LEFT JOIN toko_banana.master_produk AS p
  ON t.`SKU Produk` = p.SKU
WHERE t.`Status Pesanan` = 'Selesai'
GROUP BY p.Kategori
ORDER BY `Total Bill` DESC;


-- ------------------------------------------------------------
-- B. LATIHAN JOIN
-- ------------------------------------------------------------

-- Latihan 1: JOIN kedua tabel, tampilkan no pesanan, nama produk, dan berat
SELECT
  t.`No Pesanan`,
  t.`Nama Produk`,
  p.Berat
FROM toko_banana.transaksi_penjualan AS t
JOIN toko_banana.master_produk AS p
  ON t.`SKU Produk` = p.SKU;


-- Latihan 2: Total laba per kategori (kategori diambil dari master produk)
SELECT
  p.Kategori,
  SUM(t.`Laba Kotor`) AS `Total Laba`
FROM toko_banana.transaksi_penjualan AS t
JOIN toko_banana.master_produk AS p
  ON t.`SKU Produk` = p.SKU
GROUP BY p.Kategori
ORDER BY `Total Laba` DESC;


-- Latihan 3: Produk di master yang tidak pernah terjual
-- LEFT JOIN dari master ke transaksi, lalu cari baris yang kosong (NULL)
SELECT
  p.`Nama Produk`,
  SUM(t.Jumlah) AS `Total Terjual`
FROM toko_banana.master_produk AS p
LEFT JOIN toko_banana.transaksi_penjualan AS t
  ON p.SKU = t.`SKU Produk`
WHERE t.`No Pesanan` IS NULL
GROUP BY p.`Nama Produk`;

-- Alternatif dengan HAVING
-- (SUM dari baris yang seluruhnya NULL hasilnya NULL, bukan 0,
--  jadi dibungkus IFNULL agar bisa dibandingkan dengan 0)
SELECT
  p.`Nama Produk`,
  IFNULL(SUM(t.Jumlah), 0) AS `Total Terjual`
FROM toko_banana.master_produk AS p
LEFT JOIN toko_banana.transaksi_penjualan AS t
  ON p.SKU = t.`SKU Produk`
GROUP BY p.`Nama Produk`
HAVING `Total Terjual` = 0;


-- ------------------------------------------------------------
-- C. SUBQUERY
-- ------------------------------------------------------------
-- Subquery = query di dalam query. Dipakai ketika ada kalkulasi
-- yang tidak bisa diselesaikan dalam satu query.

-- Mengambil produk yang harganya di atas rata-rata harga produk

-- Rata-rata harga jual (sekitar Rp15 juta)
SELECT AVG(p.`Harga Jual`)
FROM toko_banana.master_produk AS p;

-- Dengan subquery di WHERE
SELECT *
FROM toko_banana.master_produk
WHERE `Harga Jual` > (
  SELECT AVG(p.`Harga Jual`)
  FROM toko_banana.master_produk AS p
);


-- Derived table (subquery di FROM)
-- Gabungkan data master produk dan transaksi, khusus bulan Agustus 2025
SELECT *
FROM (
  SELECT
    t.*,
    p.* EXCEPT (`Nama Produk`, Kategori, Garansi)
  FROM toko_banana.transaksi_penjualan AS t
  JOIN toko_banana.master_produk AS p
    ON t.`SKU Produk` = p.SKU
) AS hasil_join
WHERE Tanggal BETWEEN '2025-08-01' AND '2025-08-31'
ORDER BY Tanggal;


-- ------------------------------------------------------------
-- D. CTE (Common Table Expression)
-- ------------------------------------------------------------
-- Mirip derived table (membuat tabel sementara di dalam query),
-- tetapi penulisannya lebih rapi dan mudah dibaca.
WITH hasil_cte AS (
  SELECT
    t.*,
    p.* EXCEPT (`Nama Produk`, Kategori, Garansi)
  FROM toko_banana.transaksi_penjualan AS t
  JOIN toko_banana.master_produk AS p
    ON t.`SKU Produk` = p.SKU
)
SELECT *
FROM hasil_cte
WHERE Tanggal BETWEEN '2025-08-01' AND '2025-08-31'
ORDER BY Tanggal;


-- ------------------------------------------------------------
-- E. VIEW
-- ------------------------------------------------------------
-- View = query yang disimpan sebagai objek di dataset
-- (muncul di panel kiri BigQuery bersama tabel lain).
CREATE OR REPLACE VIEW toko_banana.hasil_view AS (
  SELECT
    t.*,
    p.`Stok Tersedia`
  FROM toko_banana.transaksi_penjualan AS t
  JOIN toko_banana.master_produk AS p
    ON t.`SKU Produk` = p.SKU
);

SELECT *
FROM toko_banana.hasil_view;


-- ------------------------------------------------------------
-- F. WINDOW FUNCTION
-- ------------------------------------------------------------
-- Menambahkan kolom hasil agregasi tanpa meringkas (menghilangkan baris) tabel.

-- Jumlah order per produk dengan GROUP BY (tabel diringkas)
SELECT
  `Nama Produk`,
  COUNT(*) AS total_order
FROM toko_banana.transaksi_penjualan
GROUP BY 1;

-- Jumlah order per produk dengan window function
-- (data asli tidak diringkas, hanya ditambah satu kolom baru)
SELECT
  *,
  COUNT(*) OVER (PARTITION BY `Nama Produk`) AS total_order
FROM toko_banana.transaksi_penjualan;

-- Membandingkan harga tiap produk dengan rata-rata harga di kategorinya
SELECT
  `Nama Produk`,
  `Harga Jual`,
  AVG(`Harga Jual`) OVER (PARTITION BY Kategori) AS rerata_harga_produk
FROM toko_banana.master_produk;


-- ------------------------------------------------------------
-- G. ROW_NUMBER
-- ------------------------------------------------------------
-- Mengambil order pertama dari tiap pelanggan
SELECT *
FROM (
  SELECT
    Tanggal,
    `No Pesanan`,
    `ID Pelanggan`,
    ROW_NUMBER() OVER (
      PARTITION BY `ID Pelanggan`
      ORDER BY Tanggal
    ) AS nomor_urut_pesanan
  FROM toko_banana.transaksi_penjualan
)
WHERE nomor_urut_pesanan = 1
ORDER BY `ID Pelanggan`;
