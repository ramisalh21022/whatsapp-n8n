--DROP TABLE IF EXISTS order_items;
--DROP TABLE IF EXISTS orders;
--DROP TABLE IF EXISTS customers;
--DROP TABLE IF EXISTS products;
--DROP TABLE IF EXISTS categories;

-- جدول التصنيفات
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- جدول المنتجات
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category_id INT REFERENCES categories(id),
    image TEXT 
);

-- جدول الزبائن (اختياري)
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    address TEXT
);

-- جدول الطلبات
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT NOW(),
    total NUMERIC(10, 2) DEFAULT 0
);
CREATE TABLE incoming_messages (
  id SERIAL PRIMARY KEY,
  phone_number VARCHAR(20),
  message_text TEXT,
  received_at TIMESTAMP DEFAULT NOW(),
  session_stage TEXT

);
-- جدول تفاصيل الطلب
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL,
    price NUMERIC(10, 2) NOT NULL
);
-- إضافة بيانات افتراضية (اختياري):
-- تصنيفات
INSERT INTO categories (name) VALUES
('منتجات الألبان'),
('المعلبات'),
('المشروبات'),
('الحبوب'),
('مواد التنظيف');

-- منتجات
INSERT INTO products (name, description, price, stock, category_id) VALUES
('حليب كامل الدسم', 'حليب طازج 1 لتر', 1.20, 100, 1),
('جبن أبيض', 'جبن بلدي 500غ', 2.50, 50, 1),
('تونة معلبة', 'تونة في زيت نباتي 185غ', 1.00, 80, 2),
('عصير برتقال', 'عصير طبيعي 1 لتر', 1.75, 60, 3),
('أرز بسمتي', 'أرز أبيض طويل الحبة 1 كغ', 2.20, 40, 4),
('منظف أرضيات', 'عبوة 2 لتر', 3.00, 30, 5);-- جدول المنتجات


INSERT INTO products (name,  price, image) VALUES
('تفاح أحمر',  1.50, 'https://example.com/images/apple.jpg'),
('موز',  1.20, 'https://example.com/images/banana.jpg'),
('حليب',  0.99, 'https://example.com/images/milk.jpg'),
('جبن',  2.50, 'https://example.com/images/cheese.jpg');

-- جدول الأسئلة الشائعة
CREATE TABLE faqs (
  id SERIAL PRIMARY KEY,
  question TEXT NOT NULL,
  answer TEXT NOT NULL
);

INSERT INTO faqs (question, answer) VALUES
('ما سعر التفاح؟', 'سعر التفاح هو 1.50 دولار للكيلو'),
('هل يوجد حليب؟', 'نعم، الحليب متوفر وسعره 0.99 دولار');
