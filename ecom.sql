Class 1 – E-Commerce Analytics Project
Hum ek imaginary company ShopKart ke liye Data Analyst ka project banayenge.

Company ka kaam: Online products sell karna.

Humein kya pata karna hai?
1. Total Sales kitni hui?
2. Sabse zyada bikne wale products kaun se hain?
3. Kaun se customers baar-baar shopping karte hain?
4. Kis category se sabse zyada revenue aaya?
5. Kitne orders cancel aur return hue?
Technology: PostgreSQL + Power BI.



Step 1 – PostgreSQL Database Create karo
pgAdmin 4 open karo.
1. Servers expand karo.
2. Databases par right-click karo.
3. Create → Database select karo.
4. Database name rakho:

----------------SELECT current_database();================
SELECT current_database();


CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(150),
    city VARCHAR(100),
    signup_date DATE
);


INSERT INTO customers
(customer_name, email, city, signup_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Gwalior', '2025-01-10'),
('Priya Verma', 'priya@gmail.com', 'Delhi', '2025-02-15'),
('Amit Jain', 'amit@gmail.com', 'Bhopal', '2025-03-20'),
('Neha Singh', 'neha@gmail.com', 'Gwalior', '2025-04-05'),
('Rohit Gupta', 'rohit@gmail.com', 'Indore', '2025-05-12');


SELECT * FROM customers;


CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(100),
    price NUMERIC(10,2),
    stock_quantity INT
);

INSERT INTO products
(product_name, category, price, stock_quantity)
VALUES
('Laptop', 'Electronics', 55000, 20),
('Mobile', 'Electronics', 25000, 50),
('Headphones', 'Accessories', 2000, 100),
('Office Chair', 'Furniture', 8000, 15),
('Keyboard', 'Accessories', 1500, 40);

SELECT * FROM products;



CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    order_status VARCHAR(50)
);

INSERT INTO orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-06-01', 'Delivered'),
(2, '2025-06-02', 'Delivered'),
(3, '2025-06-03', 'Pending'),
(1, '2025-06-05', 'Shipped'),
(4, '2025-06-06', 'Cancelled'),
(5, '2025-06-07', 'Delivered');


SELECT * FROM orders;


CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price NUMERIC(10,2)
);

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 2000),
(2, 2, 1, 25000),
(3, 4, 1, 8000),
(4, 5, 2, 1500),
(5, 1, 1, 55000),
(6, 2, 2, 25000);


SELECT * FROM order_items;


CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_method VARCHAR(50),
    payment_amount NUMERIC(10,2),
    payment_status VARCHAR(50),
    payment_date DATE
);


INSERT INTO payments
(order_id, payment_method, payment_amount, payment_status, payment_date)
VALUES
(1, 'UPI', 59000, 'Successful', '2025-06-01'),
(2, 'Credit Card', 25000, 'Successful', '2025-06-02'),
(3, 'UPI', 8000, 'Pending', '2025-06-03'),
(4, 'Debit Card', 3000, 'Successful', '2025-06-05'),
(5, 'UPI', 55000, 'Failed', '2025-06-06'),
(6, 'Cash', 50000, 'Successful', '2025-06-07');

SELECT * FROM payments;


-- Tables Check

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE'
ORDER BY table_name;


--------------------------Returns Table--------------
-- E-Commerce company mein customers products return bhi karte hain. 
--Isliye Returns table banayenge.


CREATE TABLE returns (
    return_id SERIAL PRIMARY KEY,
    order_item_id INT REFERENCES order_items(order_item_id),
    return_date DATE,
    return_reason VARCHAR(100),
    refund_amount NUMERIC(10,2),
    return_status VARCHAR(50)
);


INSERT INTO returns
(order_item_id, return_date, return_reason, refund_amount, return_status)
VALUES
(1, '2025-06-10', 'Damaged Product', 55000, 'Completed'),
(3, '2025-06-12', 'Wrong Product', 25000, 'Approved'),
(4, '2025-06-15', 'Quality Issue', 8000, 'Requested');

SELECT * FROM returns;



-------------------------------Shipping Table------------------------
-- Ab company ko track karna hai ki customer ka order kab ship hua aur kab deliver hua.

CREATE TABLE shipping (
    shipping_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    courier_name VARCHAR(100),
    shipping_date DATE,
    delivery_date DATE,
    shipping_status VARCHAR(50),
    shipping_cost NUMERIC(10,2)
);
-- Iska use: Delivery performance aur delayed orders analyze karne mein hoga.
INSERT INTO shipping
(order_id, courier_name, shipping_date, delivery_date, shipping_status, shipping_cost)
VALUES
(1, 'Blue Dart', '2025-06-02', '2025-06-04', 'Delivered', 150),
(2, 'Delhivery', '2025-06-03', '2025-06-06', 'Delivered', 100),
(3, 'DTDC', NULL, NULL, 'Pending', 0),
(4, 'Blue Dart', '2025-06-06', NULL, 'In Transit', 120),
(5, 'Delhivery', NULL, NULL, 'Failed', 100),
(6, 'DTDC', '2025-06-08', '2025-06-10', 'Delivered', 100);

SELECT * FROM shipping;


------------------------------Marketing Spend Table------------------------
-- Company advertising par kitna paisa kharch karti hai, ye track karne ke liye table banayenge.

CREATE TABLE marketing_spend (
    spend_id SERIAL PRIMARY KEY,
    campaign_name VARCHAR(150),
    marketing_channel VARCHAR(100),
    spend_date DATE,
    advertising_cost NUMERIC(12,2),
    impressions INT,
    clicks INT
);


INSERT INTO marketing_spend
(campaign_name, marketing_channel, spend_date, advertising_cost, impressions, clicks)
VALUES
('Summer Sale', 'Instagram', '2025-06-01', 5000, 50000, 2500),
('Mega Offer', 'Google Ads', '2025-06-05', 8000, 80000, 4000),
('New Product', 'Facebook', '2025-06-10', 3000, 30000, 1200),
('Festive Sale', 'Instagram', '2025-06-15', 6000, 60000, 3000);

SELECT * FROM marketing_spend;


---------------------------Total Records Check------------------------
-- अब एक ही query से सभी tables के records check करेंगे।
SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'returns', COUNT(*) FROM returns
UNION ALL
SELECT 'shipping', COUNT(*) FROM shipping
UNION ALL
SELECT 'marketing_spend', COUNT(*) FROM marketing_spend;

---------------------------Total Sales और Total Orders--------------
-- Company के दो basic सवाल:
-- - कितने orders आए?
-- - कुल कितनी sales हुई?
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status != 'Cancelled';

-- quantity × unit_price से हर product की sales निकलती है। SUM() सभी products की sales जोड़ता है।
-- इसमें Cancelled orders शामिल नहीं किए हैं।


------------------------------------Category Wise Sales------------------------
-- अब कंपनी जानना चाहती है कि किस product category से कितनी बिक्री हुई।

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY p.category
ORDER BY total_sales DESC;

-- Business Insight: Electronics category सबसे ज्यादा revenue generate कर रही है।


-----------------------------Top Selling Products---------------------
-- अब कंपनी जानना चाहती है कि कौन-सा product सबसे ज्यादा quantity में बिका है।
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC;


--------------------------------Payment Method Analysis--------------------
-- अब कंपनी जानना चाहती है कि customers सबसे ज्यादा किस payment method का इस्तेमाल कर रहे हैं और क
-- ितना payment successful हुआ है।

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(payment_amount) AS total_amount
FROM payments
WHERE payment_status = 'Successful'
GROUP BY payment_method
ORDER BY total_amount DESC;

-- Business Insight: UPI सबसे ज्यादा इस्तेमाल हुआ है।



-----------------------------Monthly Sales Analysis------------------------
-- अब कंपनी जानना चाहती है कि हर महीने कितनी sales हुई।
SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY sales_month;

-- यह query month-wise sales दिखाएगी।



---------------------------Customer Wise Sales----------------------
-- अब कंपनी जानना चाहती है कि किस customer ने सबसे ज्यादा shopping की है।


SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;
-- इससे पता चलेगा कि कौन-सा customer सबसे ज्यादा revenue दे रहा है।
-- Business Insight:
-- - Rahul Sharma सबसे valuable customer है।
-- - Rahul ने 2 orders किए और ₹62,000 खर्च किए।
-- - Rohit Gupta दूसरे स्थान पर है।



--------------------------------Order Status Analysis-------------------------
-- अब कंपनी जानना चाहती है कि कितने orders Delivered, Pending, Shipped और Cancelled हैं।

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Business Insight: 6 में से 3 orders deliver हो चुके हैं।



--------------------Return Analysis-----------------------------------
-- अब कंपनी जानना चाहती है कि कितने products return हुए और कितना refund देना पड़ा।


SELECT
    return_status,
    COUNT(*) AS total_returns,
    SUM(refund_amount) AS total_refund
FROM returns
GROUP BY return_status
ORDER BY total_returns DESC;


-- Business Insight: अभी ₹55,000 का refund complete हुआ है।
-- बाकी ₹33,000 pending approval/completion में हैं।



---------------------------------Shipping Performance------------------------
-- अब कंपनी जानना चाहती है कि कौन-से courier ने कितने orders deliver किए।
SELECT
    courier_name,
    shipping_status,
    COUNT(*) AS total_orders
FROM shipping
GROUP BY courier_name, shipping_status
ORDER BY courier_name;

-- यह courier-wise delivery performance बताएगा।
-- Business Insight:
-- - Blue Dart: 1 Delivered, 1 In Transit
-- - Delhivery: 1 Delivered, 1 Failed
-- - DTDC: 1 Delivered, 1 Pending
-- तीनों courier ने एक-एक order deliver किया है।




-------------------------------------Marketing Campaign Analysis------------------------
-- अब कंपनी जानना चाहती है कि किस marketing channel पर कितना खर्च हुआ और कितने लोगों ने विज्ञापन पर click किया।

SELECT
    marketing_channel,
    SUM(advertising_cost) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks
FROM marketing_spend
GROUP BY marketing_channel
ORDER BY total_spend DESC;

-- Business Insight:
-- - Instagram Spend: ₹11,000
-- - Google Ads Spend: ₹8,000
-- - Facebook Spend: ₹3,000
-- - Instagram पर सबसे ज्यादा clicks आए: 5,500


-- -------------------------Data Quality & Database Validation-------------------------

-- Duplicate Customers Check
SELECT
    email,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;


-- Invalid Product Price Check
-- Company में किसी product की price zero या negative नहीं होनी चाहिए।
SELECT *
FROM products
WHERE price <= 0;


-------Invalid Order Check
-- अब जाँचेंगे कि किसी order में गलत customer ID तो नहीं है या order date missing तो नहीं है।
SELECT *
FROM orders
WHERE customer_id IS NULL
   OR order_date IS NULL
   OR order_status IS NULL;

-- Invalid Order Items Check
-- अब जाँचेंगे कि किसी product की quantity या price गलत तो नहीं है।
SELECT *
FROM order_items
WHERE quantity <= 0
   OR unit_price <= 0;


-- Payment Data Validation
-- अब check करेंगे कि payment amount negative तो नहीं है या payment status missing तो नहीं है।
SELECT *
FROM payments
WHERE payment_amount < 0


-- Foreign Key Validation
-- अब company-level validation का एक जरूरी concept सीखेंगे।
-- हमें check करना है कि हर order किसी existing customer से जुड़ा हुआ है या नहीं।
--    OR payment_status IS NULL;

SELECT o.*
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- Product Relationship Validation
-- अब check करेंगे कि हर Order Item किसी existing product से जुड़ा है या नहीं।
SELECT oi.*
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;


--------Duplicate Orders Check------------
-- Company में एक ही Order Number दो बार नहीं होना चाहिए। हमारे current database में order_id unique है,
-- इसलिए अभी हम customer और date के आधार पर duplicate pattern देखेंगे।


SELECT
    customer_id,
    order_date,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id, order_date
HAVING COUNT(*) > 1;



-- Payment Reconciliation--------------
-- किसी order की total product value और successful payment amount match कर रही है या नहीं।

SELECT
    o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_amount,
    COALESCE(p.paid_amount, 0) AS paid_amount
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN (
    SELECT
        order_id,
        SUM(payment_amount) AS paid_amount
    FROM payments
    WHERE payment_status = 'Successful'
    GROUP BY order_id
) p
    ON o.order_id = p.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY o.order_id, p.paid_amount
HAVING SUM(oi.quantity * oi.unit_price) <> COALESCE(p.paid_amount, 0)
ORDER BY o.order_id;


-- Order ID 3 का ₹8,000 का order है, लेकिन अभी कोई successful payment नहीं मिली। इसकी payment Pending है।
-- इसे हम Payment Mismatch कहेंगे। यह जरूरी नहीं कि data error हो; यह pending payment भी हो सकती है।



-- Payment Status Check-----------------
-- अब सिर्फ Order ID 3 की payment detail देखते हैं।

SELECT
    order_id,
    payment_method,
    payment_amount,
    payment_status
FROM payments
WHERE order_id = 3;

-- Business Finding: Customer ने UPI payment initiate की है, लेकिन payment अभी successful नहीं हुई है।

-- इसे हम failed payment नहीं मानेंगे।



-- Payment Reconciliation में सुधार---------------------
-- अब एक बेहतर query चलाएँगे, जो Payment Status के हिसाब से orders को classify करेगी।
SELECT
    o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_amount,
    COALESCE(p.paid_amount, 0) AS paid_amount,
    COALESCE(p.payment_status, 'No Payment') AS payment_status
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN (
    SELECT
        order_id,
        SUM(payment_amount) AS paid_amount,
        STRING_AGG(DISTINCT payment_status, ', ') AS payment_status
    FROM payments
    GROUP BY order_id
) p
    ON o.order_id = p.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY o.order_id, p.paid_amount, p.payment_status
ORDER BY o.order_id;

---------Returns Table Update----------
ALTER TABLE returns
ADD COLUMN return_quantity INT DEFAULT 1;

SELECT * FROM returns;


-------Return Quantity Validation---
-- Ab check karenge ki customer ne jitni quantity order ki thi, usse zyada return toh nahi ki.
SELECT
    r.return_id,
    r.return_quantity,
    oi.quantity AS ordered_quantity
FROM returns r
JOIN order_items oi
    ON r.order_item_id = oi.order_item_id
WHERE r.return_quantity > oi.quantity;



-- Profit Analysis==------------------------
-- मारे Products table में price है, लेकिन purchase cost नहीं है। इसलिए पहले cost_price column जोड़ेंगे।

ALTER TABLE products
ADD COLUMN cost_price NUMERIC(10,2);



UPDATE products
SET cost_price = CASE
    WHEN product_name = 'Laptop' THEN 42000
    WHEN product_name = 'Mobile' THEN 18000
    WHEN product_name = 'Headphones' THEN 1200
    WHEN product_name = 'Office Chair' THEN 5500
    WHEN product_name = 'Keyboard' THEN 900
END;


-- Product Wise Profit Analysis
-- अब देखते हैं कि प्रत्येक product से कितना profit हुआ।


SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS revenue,
    SUM(oi.quantity * p.cost_price) AS total_cost,
    SUM(oi.quantity * (oi.unit_price - p.cost_price)) AS profit
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY p.product_name
ORDER BY profit DESC;

-- Business insights:
-- - Sabse zyada profit Mobile se: ₹21,000
-- - Second highest profit Laptop se: ₹13,000
-- - Total Revenue: ₹1,45,000
-- - Total Product Cost: ₹1,05,700
-- - Total Gross Product Profit: ₹39,300
-- Dhyan rahe: ye gross product profit hai. Ismein shipping, returns aur discounts ka adjustment abhi nahi hua hai.

