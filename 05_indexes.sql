
-- ============================================
-- 05_indexes.sql
-- Online Store Database
-- Indexes and Performance Testing
-- PostgreSQL 16
-- ============================================


-- ============================================
-- 1. CREATE TWO ADDITIONAL B-TREE INDEXES
-- ============================================

-- Index for searching orders by customer
CREATE INDEX IF NOT EXISTS idx_orders_customer_id
ON orders USING BTREE (customer_id);

-- Index for searching order items by product
CREATE INDEX IF NOT EXISTS idx_order_items_product_id
ON order_items USING BTREE (product_id);


-- ============================================
-- 2. CHECK CREATED INDEXES
-- ============================================

SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename IN ('orders', 'order_items')
ORDER BY tablename, indexname;


-- ============================================
-- 3. CREATE PERFORMANCE TEST TABLE
-- 100,000 TEST RECORDS
-- ============================================

DROP TABLE IF EXISTS index_test_orders;

CREATE TABLE index_test_orders AS
SELECT
    generate_series AS test_id,
    ((generate_series - 1) % 10000) + 1 AS customer_id,
    (generate_series * 100)::NUMERIC(12,2) AS order_amount
FROM generate_series(1, 100000);

-- Check number of records
SELECT COUNT(*) AS total_test_records
FROM index_test_orders;


-- ============================================
-- 4. ANALYZE TABLE BEFORE INDEX
-- ============================================

ANALYZE index_test_orders;


-- ============================================
-- 5. QUERY PLAN BEFORE INDEX
-- Save the execution plan and time
-- ============================================

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM index_test_orders
WHERE customer_id = 500;


-- ============================================
-- 6. CREATE B-TREE INDEX FOR TEST TABLE
-- ============================================

CREATE INDEX idx_test_orders_customer_id
ON index_test_orders USING BTREE (customer_id);

ANALYZE index_test_orders;


-- ============================================
-- 7. QUERY PLAN AFTER INDEX
-- Compare with the previous result
-- ============================================

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM index_test_orders
WHERE customer_id = 500;


-- ============================================
-- 8. END OF 05_indexes.sql
-- ============================================
