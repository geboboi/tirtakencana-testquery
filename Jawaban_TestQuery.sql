-- Jawaban Test Query MySQL oleh Gabriela Sihutomo
-- Soal 1
SELECT 
    a.kode_toko_baru AS 'Kode Toko Baru',
    SUM(b.nominal_transaksi) AS 'Nominal Transaksi'
FROM table_a a
JOIN table_b b ON b.kode_toko = a.kode_toko_baru OR b.kode_toko = a.kode_toko_lama
GROUP BY a.kode_toko_baru
ORDER BY a.kode_toko_baru ASC;

-- Soal 2
SELECT DISTINCT
    a.kode_toko_baru AS 'Kode Toko Baru'
FROM table_a a
JOIN table_b b ON b.kode_toko = a.kode_toko_baru OR b.kode_toko = a.kode_toko_lama
ORDER BY a.kode_toko_baru ASC;

-- Soal 3
SELECT 
    a.kode_toko_baru AS 'Kode Baru',
    SUM(b.nominal_transaksi) AS 'Nominal Transaksi'
FROM table_a a
JOIN table_b b ON b.kode_toko = a.kode_toko_baru OR b.kode_toko = a.kode_toko_lama
GROUP BY a.kode_toko_baru
ORDER BY `Nominal Transaksi` DESC
LIMIT 1;

-- Soal 4
SELECT 
    c.kode_toko AS 'Kode Toko',
    d.nama_sales AS 'Nama Sales'
FROM table_c c
JOIN (
    SELECT 
        LEFT(kode_sales, 1) AS area_code,
        MAX(kode_sales) AS max_kode
    FROM table_d
    GROUP BY LEFT(kode_sales, 1)
) last_sales ON c.area_sales = last_sales.area_code
JOIN table_d d ON d.kode_sales = last_sales.max_kode
ORDER BY c.kode_toko ASC;

-- Soal 5
SELECT 
    d.nama_sales AS 'Kode Baru',
    COALESCE(SUM(transaksi_toko.total_nominal), 0) AS 'Nominal Transaksi'
FROM table_d d
-- Filter hanya Sales Terbaru (Max Kode per Area)
JOIN (
    SELECT 
        LEFT(kode_sales, 1) AS area_code,
        MAX(kode_sales) AS max_kode
    FROM table_d
    GROUP BY LEFT(kode_sales, 1)
) last_sales ON d.kode_sales = last_sales.max_kode
-- hubungkan Sales ke Area Toko
JOIN table_c c ON c.area_sales = last_sales.area_code
-- hubungkan Toko ke Total Transaksinya
LEFT JOIN (
    SELECT 
        a.kode_toko_baru,
        SUM(b.nominal_transaksi) AS total_nominal
    FROM table_a a
    JOIN table_b b ON b.kode_toko = a.kode_toko_baru OR b.kode_toko = a.kode_toko_lama
    GROUP BY a.kode_toko_baru
) transaksi_toko ON c.kode_toko = transaksi_toko.kode_toko_baru
GROUP BY d.nama_sales
ORDER BY `Nominal Transaksi` DESC;