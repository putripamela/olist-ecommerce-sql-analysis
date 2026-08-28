-- ============================================================
-- Olist E-Commerce SQL Analysis
-- Database: SQLite (olist.db)
-- Author: Pamela Putri
-- ============================================================

-- Q1: Jumlah order per bulan (growth trend)
SELECT 
    strftime('%Y-%m', order_purchase_timestamp) AS bulan,
    COUNT(DISTINCT order_id) AS jumlah_order
FROM olist_orders_dataset
WHERE order_status != 'canceled'
GROUP BY bulan
ORDER BY bulan;


-- Q2: Total revenue per bulan
SELECT 
    strftime('%Y-%m', o.order_purchase_timestamp) AS bulan,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
WHERE o.order_status != 'canceled'
GROUP BY bulan
ORDER BY bulan;


-- Q3: Top 10 kategori produk berdasarkan revenue
SELECT 
    p.product_category_name AS kategori,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    COUNT(oi.order_id) AS jumlah_terjual
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p ON oi.product_id = p.product_id
GROUP BY kategori
ORDER BY total_revenue DESC
LIMIT 10;


-- Q4: Distribusi review score
SELECT 
    review_score,
    COUNT(*) AS jumlah_review
FROM olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score;


-- Q5: Rata-rata waktu pengiriman berdasarkan review score
-- Insight utama: semakin lama pengiriman, semakin rendah skor review
SELECT 
    r.review_score,
    ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS rata_rata_hari_pengiriman
FROM olist_orders_dataset o
JOIN olist_order_reviews_dataset r ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score;


-- Q6: Repeat purchase rate (pakai customer_unique_id, bukan customer_id,
-- karena customer_id di Olist bersifat unik per-order, bukan per-orang)
SELECT 
    jumlah_order,
    COUNT(*) AS jumlah_customer
FROM (
    SELECT c.customer_unique_id, COUNT(o.order_id) AS jumlah_order
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
) sub
GROUP BY jumlah_order
ORDER BY jumlah_order;
