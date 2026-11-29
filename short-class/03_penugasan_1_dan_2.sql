-- ============================================================
-- Short Class SQL for Data Analyst & BigQuery Specialist
-- Penugasan 1 dan 2 (mini project)
-- Dataset  : toko_banana
-- Tabel    : transaksi_penjualan, master_produk
-- Tools    : Google BigQuery
-- ============================================================


-- ############################################################
-- PENUGASAN 1
-- ############################################################

-- 1.1 Hitung rata-rata ongkir (shipping cost) per kota, urutkan dari terbesar.
--     Kota mana yang ongkirnya paling mahal?
SELECT
  kota,
  ROUND(AVG(`ongkos kirim`), 0) AS rata_ongkir
FROM toko_banana.transaksi_penjualan
WHERE `status pesanan` = 'Selesai'
GROUP BY kota
ORDER BY rata_ongkir DESC;


-- 1.2 Untuk pelanggan Korporat saja, apa 3 metode pembayaran
--     dengan total belanja terbesar?
SELECT
  `metode pembayaran`,
  ROUND(SUM(`total tagihan`), 0) AS total_belanja
FROM toko_banana.transaksi_penjualan
WHERE `tipe pelanggan` = 'Korporat'
  AND `status pesanan` = 'Selesai'
GROUP BY `metode pembayaran`
ORDER BY total_belanja DESC
LIMIT 3;


-- 1.3 Berapa jumlah transaksi per rating pelanggan (1-5)?
--     Rating berapa yang paling sering muncul?
--     Transaksi tanpa rating ditampilkan sebagai "Belum Diberi Rating".
SELECT
  COALESCE(CAST(`rating pelanggan` AS STRING), 'Belum Diberi Rating') AS rating_pelanggan,
  COUNT(*) AS jumlah_transaksi
FROM toko_banana.transaksi_penjualan
GROUP BY 1
ORDER BY jumlah_transaksi DESC;


-- ############################################################
-- PENUGASAN 2
-- ############################################################

-- 2.1 Berapa jumlah pelanggan unik per kategori produk?
WITH validated_transactions AS (
  SELECT
    m.Kategori,
    t.`ID Pelanggan`
  FROM toko_banana.transaksi_penjualan t
  INNER JOIN toko_banana.master_produk m
    ON t.`SKU Produk` = m.SKU
)
SELECT
  Kategori AS kategori,
  COUNT(DISTINCT `ID Pelanggan`) AS jumlah_pelanggan_unik
FROM validated_transactions
GROUP BY Kategori
ORDER BY jumlah_pelanggan_unik DESC;


-- 2.2 Tampilkan 10 transaksi terbesar dengan kolom baru.
--     Kolom baru: status_kategori_transaksi
--     (valid jika status pesanan = Selesai, selain itu tidak valid).
SELECT
  `no pesanan`,
  `nama pelanggan`,
  `total tagihan`,
  `status pesanan`,
  CASE
    WHEN `status pesanan` = 'Selesai' THEN 'valid'
    ELSE 'tidak valid'
  END AS status_kategori_transaksi
FROM toko_banana.transaksi_penjualan
ORDER BY `total tagihan` DESC
LIMIT 10;


-- 2.3 Hitung rata-rata nilai order per kurir (hanya order berstatus Selesai).
SELECT
  kurir,
  ROUND(AVG(`total tagihan`), 0) AS rerata_nilai_order,
  COUNT(`no pesanan`) AS total_order_selesai
FROM toko_banana.transaksi_penjualan
WHERE `status pesanan` = 'Selesai'
GROUP BY kurir
ORDER BY rerata_nilai_order DESC;
