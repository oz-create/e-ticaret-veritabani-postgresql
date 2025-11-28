-- Tablo oluşturma
-- Categories tablosu oluşturma
create table categories(
id serial primary key,
name varchar(100) not null,
description varchar(100),
);

-- Products tablosu oluşturma

create table products(
id serial primary key,
name varchar(100) not null,
description varchar(100),
price numeric(15,2),
stock_quantity int,
category_id int,
FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Customers tablosu oluşturma

create table customers(
id serial primary key,
name varchar(100) not null,
surname varchar(100) not null
)

-- Orders tablosu oluşturma

create table orders(
id serial primary key,
customer_id int,
created_at timestamp default current_timestamp,
FOREIGN KEY (customer_id) REFERENCES customers(id)
)

-- Order_items tablosu oluşturma

create table order_items(
id serial primary key,
order_id int,
product_id int,
product_quantity int,
created_at timestamp default current_timestamp,
FOREIGN KEY (order_id) REFERENCES orders(id),
FOREIGN KEY (product_id) REFERENCES products(id)
)

-- reviews tablosu oluşturma

create table reviews(
id serial primary key,
customer_id int,
comment varchar(200),
created_at timestamp default current_timestamp,
FOREIGN KEY (customer_id) REFERENCES customers(id)
)

alter table reviews
ADD CONSTRAINT product_review_foreign
FOREIGN KEY (product_id)
REFERENCES products(id);

-- shipping_addresses tablosu oluşturma

create table shipping_addresses(
id serial primary key,
address varchar(300),
customer_id int,
order_id int,
FOREIGN KEY (customer_id) REFERENCES customers(id),
FOREIGN KEY (order_id) REFERENCES orders(id)
)

-- Veri ekleme
INSERT INTO categories (category_name, descripton, product_id) VALUES
('Elektronik', 'Akıllı telefonlar, bilgisayarlar ve aksesuarları', 101),
('Ev Aletleri', 'Mutfak ve temizlik için küçük ev aletleri', 102),
('Giyim', 'Erkek, kadın ve çocuk tekstil ürünleri', 103),
('Ayakkabı', 'Spor, günlük ve klasik ayakkabı modelleri', 104),
('Ofis Ürünleri', 'Ofis masası, sandalye ve kırtasiye ürünleri', 105),
('Spor Ekipmanları', 'Futbol, basketbol ve fitness ekipmanları', 106),
('Mobilya', 'Ev ve ofis için modern mobilya ürünleri', 107),
('Kozmetik', 'Cilt bakımı, makyaj ve kişisel bakım ürünleri', 108),
('Pet Ürünleri', 'Evcil hayvan mama, oyuncak ve aksesuarları', 109),
('Oyun & Hobi', 'Konsol oyunları, hobi setleri ve oyuncaklar', 110);


INSERT INTO products (name, description, price, stock_quantity, category_id) VALUES
('iPhone 14', 'Apple akıllı telefon', 45999.99, 25, 1),
('Dyson V12 Süpürge', 'Kablosuz dikey süpürge', 28999.00, 15, 2),
('Oversize T-Shirt', 'Pamuk erkek t-shirt', 299.90, 120, 3),
('Nike Air Max', 'Spor ayakkabı', 3499.99, 40, 4),
('Ergonomik Ofis Sandalyesi', 'Bel destekli çalışma koltuğu', 2599.50, 10, 5),
('Basketbol Topu', 'Profesyonel basketbol topu', 499.90, 60, 6),
('Ahşap TV Ünitesi', 'Modern tasarım TV ünitesi', 3999.00, 8, 7),
('Cilt Bakım Seti', '3 parçalı bakım seti', 799.99, 50, 8),
('Kedi Maması 5kg', 'Yetişkin kedi maması', 349.00, 70, 9),
('PS5 Oyun Kolu', 'Kablosuz DualSense kontrolcü', 1999.00, 35, 10);

INSERT INTO customers (name, surname) VALUES
('Ahmet', 'Yılmaz'),
('Mehmet', 'Kaya'),
('Ayşe', 'Demir'),
('Fatma', 'Çelik'),
('Ali', 'Şahin'),
('Zeynep', 'Aydın'),
('Emre', 'Koç'),
('Elif', 'Yıldız'),
('Hakan', 'Arslan'),
('Merve', 'Öztürk');

INSERT INTO orders (customer_id) VALUES
(1),
(2),
(3),
(4),
(5),
(6),
(7),
(8),
(9),
(10);

INSERT INTO order_items (order_id, product_id, product_quantity) VALUES
(1, 23, 2),
(1, 21, 1),
(2, 25, 1),
(3, 22, 1),
(4, 27, 2),
(5, 24, 1),
(6, 28, 3),
(7, 30, 1),
(8, 26, 2),
(9, 29, 4);

INSERT INTO reviews (customer_id, product_id, comment) VALUES
(1, 21, 'Ürün çok kaliteli, tavsiye ederim.'),
(2, 22, 'Beklediğimden daha iyi çıktı.'),
(3, 23, 'Hızlı teslimat ve iyi paketleme.'),
(4, 24, 'Ürün görseldeki gibi, memnun kaldım.'),
(5, 25, 'Fiyatına göre oldukça başarılı.'),
(6, 26, 'Kalitesi orta, beklediğim gibi değil.'),
(7, 27, 'Müşteri hizmetleri çok yardımcı oldu.'),
(8, 28, 'Tekrar alırım, güzel bir ürün.'),
(9, 29, 'Malzeme kalitesi çok iyi.'),
(10, 30, 'Beklentilerimi karşıladı, teşekkürler.');


INSERT INTO shipping_addresses (address, customer_id, order_id) VALUES
('Atatürk Mah. 123. Sok. No:5, İstanbul', 1, 1),
('Çiçek Sk. 10/2, Ankara', 2, 2),
('Yıldız Cad. 45, İzmir', 3, 3),
('Deniz Sok. 7, Antalya', 4, 4),
('Bahçeşehir Mah. 12, Bursa', 5, 5),
('Cumhuriyet Cad. 34, Adana', 6, 6),
('Güzelbahçe Sk. 56, Mersin', 7, 7),
('Sahil Cad. 89, Trabzon', 8, 8),
('Kavaklı Mah. 23, Konya', 9, 9),
('Sevgi Sk. 78, Eskişehir', 10, 10);



select * from categories;
select * from products;
select * from customers;
select * from orders;
select * from order_items;
select * from reviews;
select * from shipping_addresses;

-- Sipariş toplam tutarını hesaplayan fonksiyon

CREATE OR REPLACE FUNCTION calculate_order_total(p_order_id INT) 
RETURNS NUMERIC(15,2) 
LANGUAGE plpgsql
AS $$
DECLARE 
    total NUMERIC(15,2);
BEGIN
    SELECT SUM(oi.product_quantity * p.price)
    INTO total
    FROM order_items oi
    JOIN products p ON oi.product_id = p.id
    WHERE oi.order_id = p_order_id;

    RETURN total;
END;
$$;

SELECT calculate_order_total(2);

-- Müşterinin toplam alışveriş tutarını hesaplayan fonksiyon

CREATE OR REPLACE FUNCTION customer_lifetime_value(c_customer_id INT) 
RETURNS NUMERIC(15,2)
LANGUAGE plpgsql
AS $$
DECLARE 
    total NUMERIC(15,2);
BEGIN
    SELECT SUM(oi.product_quantity * p.price)
    INTO total
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.id
    JOIN products p ON p.id = oi.product_id
    WHERE o.customer_id = c_customer_id;

    RETURN total;
END;
$$;

SELECT customer_lifetime_value(1);

-- Stok durumunu kontrol eden (Bol/Orta/Az/Tükendi) fonksiyon

CREATE OR REPLACE FUNCTION stock_status(p_product_id INT) 
RETURNS varchar
LANGUAGE plpgsql
AS $$
DECLARE 
	qty INT;
	status varchar;
BEGIN
	SELECT stock_quantity
	INTO qty
	FROM products
	WHERE id = p_product_id;

	IF qty IS NULL THEN
		RETURN 'Ürün bulunamadı';
	END IF;
	
	IF qty = 0 THEN
		status := 'Tükendi';
	ELSIF qty <= 10 THEN 
		status := 'Az';
	ELSIF qty <= 30 THEN
		status := 'Orta';
	ELSIF qty > 50 THEN
		status := 'Bol';
	END IF;

	RETURN status;
	
END;
$$;

SELECT stock_status(21);

-- Sipariş oluşturulduğunda stok miktarını düşüren trigger

CREATE OR REPLACE FUNCTION decrease_stock_after_order()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE 
	current_stock INT;
BEGIN
	SELECT stock_quantity INTO current_stock
	FROM products
	WHERE id = NEW.product_id;

	IF current_stock IS NULL THEN
		RAISE EXCEPTION 'Ürün bulunamadı: %', NEW.product_id;
	END IF;

	IF current_stock < NEW.product_quantity THEN
        RAISE EXCEPTION 
            'Yetersiz stok! Ürün ID: %, Mevcut: %, İstenen: %',
            NEW.product_id, current_stock, NEW.product_quantity;
    END IF;
		
	UPDATE products
	SET stock_quantity = stock_quantity - NEW.product_quantity
	WHERE id = NEW.product_id;

	RETURN NEW;
	
END;
$$

CREATE TRIGGER trg_decrease_stock
AFTER INSERT ON order_items
FOR EACH ROW
EXECUTE FUNCTION decrease_stock_after_order();

-- Triggerı test etmek için

SELECT id, name, stock_quantity FROM products WHERE id = 21;

INSERT INTO order_items (order_id, product_id, product_quantity)
VALUES (1, 21, 2);

-- Yetersiz stok kontrolü
INSERT INTO order_items (order_id, product_id, product_quantity)
VALUES (1, 21, 999);


-- Ürün fiyatı güncellendiğinde log tutan trigger

-- Fiyat değişikliklerini saklayan tablo oluşturma
CREATE TABLE product_price_logs(
id serial primary key,
product_id INT NOT NULL,
old_price NUMERIC(15,2),
new_price NUMERIC(15,2),
changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (product_id) REFERENCES products(id)
);

select * from product_price_logs;

-- Trigger oluşturma
CREATE OR REPLACE FUNCTION log_price_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
	IF NEW.price = OLD.price THEN
		RETURN NEW;
	END IF;

	INSERT INTO product_price_logs (product_id, old_price, new_price)
	VALUES (OLD.id, OLD.price, NEW.price);

	RETURN NEW;

END;
$$

CREATE TRIGGER trg_log_price_change
AFTER UPDATE ON products
FOR EACH ROW
EXECUTE FUNCTION log_price_change();

-- Test etmek için:
SELECT id, name, price FROM products WHERE id = 21;
-- Ürünün fiyatını güncelle
UPDATE products
SET price = 49999.99
WHERE id = 21
-- Tabloyu çağır
SELECT * FROM product_price_logs WHERE product_id = 21;


--- Sipariş iptal edildiğinde stokları geri yükleyen trigger

-- Öncelikler orders tablosuna status kolonu ekledim
ALTER TABLE orders
ADD COLUMN status VARCHAR(20) DEFAULT 'completed';

select * from orders;

CREATE OR REPLACE FUNCTION restore_stock_after_cancel()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE 
	item RECORD;

BEGIN
	IF OLD.status <> NEW.status AND NEW.status = 'canceled' THEN
		RAISE NOTICE 'Trigger çalıştı';
		FOR item IN
			SELECT product_id, product_quantity
			FROM order_items
			WHERE order_id = NEW.id
		LOOP
			UPDATE products
			SET stock_quantity = stock_quantity + item.product_quantity
			WHERE id = item.product_id;
		END LOOP;

	END IF;

	RETURN NEW;

END;
$$;

CREATE TRIGGER trg_restore_stock
AFTER UPDATE ON orders
FOR EACH ROW
EXECUTE FUNCTION restore_stock_after_cancel();

-- Test etmek için:
SELECT * FROM products;

UPDATE orders
SET status = 'canceled'
WHERE id = 1;

select * from orders
select * from order_items


-- Stored Procedures
-- Sipariş verme işlemi (stok kontrolü dahil)

CREATE OR REPLACE PROCEDURE sp_place_order(
    p_customer_id INT,
    p_product_ids INT[],
    p_quantities INT[]
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_order_id INT;
    i INT := 1;
    v_stock INT;
BEGIN
    -- Array boyutu eşleşmiyorsa hata
    IF array_length(p_product_ids, 1) <> array_length(p_quantities, 1)
    THEN
        RAISE EXCEPTION 'Ürün listesi ile miktar listesi aynı uzunlukta olmalıdır.';
    END IF;

    -- Yeni siparişi oluştur
    INSERT INTO orders (customer_id, status)
    VALUES (p_customer_id, 'pending')
    RETURNING id INTO v_order_id;

    -- Her ürün için döngü
    FOR i IN 1 .. array_length(p_product_ids, 1)
    LOOP
        -- Stok kontrolü
        SELECT stock_quantity INTO v_stock
        FROM products
        WHERE id = p_product_ids[i];

        IF v_stock IS NULL THEN
            RAISE EXCEPTION 'Ürün bulunamadı: %', p_product_ids[i];
        END IF;

        IF v_stock < p_quantities[i] THEN
            RAISE EXCEPTION 'Yetersiz stok! Ürün ID: %, Mevcut: %, İstenen: %',
                p_product_ids[i], v_stock, p_quantities[i];
        END IF;

        -- order_items ekle
        INSERT INTO order_items (order_id, product_id, product_quantity)
        VALUES (v_order_id, p_product_ids[i], p_quantities[i]);

        -- Stok düşür
        UPDATE products
        SET stock_quantity = stock_quantity - p_quantities[i]
        WHERE id = p_product_ids[i];
    END LOOP;

    RAISE NOTICE 'Sipariş başarıyla oluşturuldu. ID: %', v_order_id;

END;
$$;

CALL sp_place_order(
    1,
    ARRAY[23, 24],
    ARRAY[2, 1]
);

-- Test etmek için:

SELECT * FROM orders ORDER BY id DESC LIMIT 1;

SELECT * FROM order_items ORDER BY id DESC;

SELECT id, name, stock_quantity
FROM products
WHERE id IN (23,24);


-- Sipariş iptal etme işlemi

CREATE OR REPLACE PROCEDURE sp_cancel_order(
    p_order_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_status TEXT;
    item RECORD;
BEGIN
    -- Sipariş var mı?
    SELECT status INTO v_status
    FROM orders
    WHERE id = p_order_id;

    IF v_status IS NULL THEN
        RAISE EXCEPTION 'Sipariş bulunamadı! Order ID: %', p_order_id;
    END IF;

    -- Zaten iptal edilmiş mi?
    IF v_status = 'cancelled' THEN
        RAISE NOTICE 'Sipariş zaten iptal edilmiş. Order ID: %', p_order_id;
        RETURN;
    END IF;

    -- Order items üzerinden stokları geri yükle
    FOR item IN
        SELECT product_id, product_quantity
        FROM order_items
        WHERE order_id = p_order_id
    LOOP
        UPDATE products
        SET stock_quantity = stock_quantity + item.product_quantity
        WHERE id = item.product_id;
    END LOOP;

    -- Sipariş durumunu güncelle
    UPDATE orders
    SET status = 'cancelled'
    WHERE id = p_order_id;

    RAISE NOTICE 'Sipariş iptal edildi ve stoklar geri yüklendi. Order ID: %', p_order_id;

END;
$$;

CALL sp_cancel_order(3);

-- Test etmek için:

SELECT id, status FROM orders WHERE id = 3;

SELECT product_id, product_quantity 
FROM order_items 
WHERE order_id = 3;

SELECT id, name, stock_quantity 
FROM products 
WHERE id IN (
    SELECT product_id FROM order_items WHERE order_id = 3
);


-- Views
-- Kategorilere göre ürün satış istatistikleri

CREATE VIEW vw_category_sales_stats AS
SELECT 
    c.id,
    c.name,

    -- Toplam satılan adet
    SUM(oi.product_quantity) AS total_quantity_sold,

    -- Toplam satış geliri
    SUM(oi.product_quantity * p.price) AS total_revenue,

    -- Satılan farklı ürün sayısı
    COUNT(DISTINCT p.id) AS total_unique_products_sold,

    -- Bu kategoriye ait sipariş satırı sayısı
    COUNT(*) AS total_sales_transactions

FROM categories c
LEFT JOIN products p
       ON p.category_id = c.id
LEFT JOIN order_items oi
       ON oi.product_id = p.id
LEFT JOIN orders o
       ON o.id = oi.order_id
      AND o.status = 'completed' -- sadece tamamlanan siparişler hesaplansın

GROUP BY
    c.id,
    c.name;

SELECT * FROM vw_category_sales_stats;


-- Müşteri sipariş özeti (toplam sipariş, toplam tutar, ortalama sepet)

CREATE OR REPLACE VIEW vw_customer_order_summary AS
SELECT
    c.id AS customer_id,
    c.name,
    c.surname,

    -- Toplam sipariş sayısı
    COUNT(DISTINCT o.id) AS total_orders,

    -- Toplam sipariş tutarı
    COALESCE(SUM(oi.product_quantity * p.price), 0) AS total_spent,

    -- Ortalama sepet tutarı
    CASE 
        WHEN COUNT(DISTINCT o.id) = 0 THEN 0
        ELSE COALESCE(SUM(oi.product_quantity * p.price) / COUNT(DISTINCT o.id), 0)
    END AS avg_order_value

FROM customers c
LEFT JOIN orders o 
       ON o.customer_id = c.id
       AND o.status = 'completed' -- sadece tamamlanan siparişler
LEFT JOIN order_items oi
       ON oi.order_id = o.id
LEFT JOIN products p
       ON p.id = oi.product_id

GROUP BY
    c.id, c.name, c.surname;


SELECT * FROM vw_customer_order_summary;


-- Kompleks sorular
-- En çok satan ürünler (TOP 10)

SELECT 
    p.id AS product_id,
    p.name AS product_name,
    SUM(oi.product_quantity) AS total_quantity_sold,
    SUM(oi.product_quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p
    ON p.id = oi.product_id
JOIN orders o
    ON o.id = oi.order_id
WHERE o.status = 'completed'  
GROUP BY p.id, p.name
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- Kategorilere göre ortalama ürün fiyatları ve stok durumları

CREATE OR REPLACE VIEW vw_category_stock_price AS
SELECT
    c.id AS category_id,
    c.name AS category_name,

    -- Ortalama ürün fiyatı
    ROUND(AVG(p.price), 2) AS avg_price,

    -- Toplam ürün sayısı
    COUNT(p.id) AS total_products,

    -- Toplam stok
    SUM(p.stock_quantity) AS total_stock,

    -- Ortalama stok miktarı
    ROUND(AVG(p.stock_quantity), 2) AS avg_stock,

    -- Stok durumu özeti
    CASE 
        WHEN AVG(p.stock_quantity) = 0 THEN 'Tükendi'
        WHEN AVG(p.stock_quantity) <= 10 THEN 'Az'
        WHEN AVG(p.stock_quantity) <= 30 THEN 'Orta'
        ELSE 'Bol'
    END AS avg_stock_status

FROM categories c
LEFT JOIN products p
    ON p.category_id = c.id

GROUP BY
    c.id, c.name
ORDER BY
    c.name;

SELECT * FROM vw_category_stock_price;

-- Subquery ile: Ortalama sipariş tutarından yüksek siparişler

CREATE OR REPLACE VIEW vw_high_value_orders AS
SELECT 
    o.id AS order_id,
    o.customer_id,
    SUM(oi.product_quantity * p.price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON p.id = oi.product_id
WHERE o.status = 'completed'
GROUP BY o.id, o.customer_id
HAVING SUM(oi.product_quantity * p.price) > (
    SELECT AVG(order_total) 
    FROM (
        SELECT SUM(oi2.product_quantity * p2.price) AS order_total
        FROM orders o2
        JOIN order_items oi2 ON oi2.order_id = o2.id
        JOIN products p2 ON p2.id = oi2.product_id
        WHERE o2.status = 'completed'
        GROUP BY o2.id
    ) AS sub_avg
)
ORDER BY order_total DESC;

SELECT * FROM vw_high_value_orders;




