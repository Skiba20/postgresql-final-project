
-- =========================================
-- 04_checks.sql
-- Online Store Database
-- Transactions and Constraints
-- =========================================


-- =========================================
-- 1. TRANSACTION: INSERT + ROLLBACK
-- =========================================

BEGIN;

INSERT INTO customers (
    first_name,
    last_name,
    email
)
VALUES (
    'Test',
    'Customer',
    'rollback.test@mail.com'
);

SELECT *
FROM customers
WHERE email = 'rollback.test@mail.com';

ROLLBACK;


-- =========================================
-- 2. TRANSACTION: INSERT + COMMIT
-- =========================================

BEGIN;

INSERT INTO customers (
    first_name,
    last_name,
    email
)
VALUES (
    'Commit',
    'Customer',
    'commit.test@mail.com'
);

COMMIT;

SELECT *
FROM customers
WHERE email = 'commit.test@mail.com';


-- =========================================
-- 3. UPDATE TEST
-- =========================================

UPDATE customers
SET last_name = 'Updated'
WHERE email = 'commit.test@mail.com';

SELECT *
FROM customers
WHERE email = 'commit.test@mail.com';


-- =========================================
-- 4. DELETE TEST
-- =========================================

DELETE FROM customers
WHERE email = 'commit.test@mail.com';

SELECT *
FROM customers
WHERE email = 'commit.test@mail.com';


-- =========================================
-- 5. CHECK CONSTRAINT TEST
-- Negative product price
-- Expected: CHECK constraint violation
-- =========================================


INSERT INTO products (
    product_name,
    category_id,
    price
)
VALUES (
    'Invalid Product',
    1,
    -500
);



-- =========================================
-- 6. FOREIGN KEY CONSTRAINT TEST
-- Expected: FOREIGN KEY constraint violation
-- =========================================


INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price
)
VALUES (
    999999,
    1,
    1,
    1000
);



-- =========================================
-- END OF 04_checks.sql
-- =========================================
-- FINAL CHECK FOR TEST CUSTOMERS

SELECT *
FROM customers
WHERE email IN (
    'rollback.test@mail.com',
    'commit.test@mail.com'
);