-- 1. Mahsulotlar jadvali
CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  image_url TEXT,
  cost_price NUMERIC NOT NULL, -- Kelgan narxi
  selling_price NUMERIC NOT NULL, -- Sotilayotgan narxi
  measurement_type TEXT CHECK (measurement_type IN ('kg', 'шт')) NOT NULL, -- kg yoki dona
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. Savdolar jadvali (00:00 gacha hisoblash va tarix uchun)
CREATE TABLE sales (
  id SERIAL PRIMARY KEY,
  total_amount NUMERIC NOT NULL, -- Jami savdo summasi
  total_profit NUMERIC NOT NULL, -- Jami foyda
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. Sotilgan mahsulotlar tafsiloti (Qaysi mahsulotdan qancha sotildi)
CREATE TABLE sale_items (
  id SERIAL PRIMARY KEY,
  sale_id INTEGER REFERENCES sales(id) ON DELETE CASCADE,
  product_id INTEGER REFERENCES products(id),
  quantity NUMERIC NOT NULL, -- kg bo'lsa masalan 1.5, dona bo'lsa 2
  profit NUMERIC NOT NULL, -- Shu mahsulotdan tushgan foyda
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Supabase Storage uchun rasmlar papkasi (Agar xohlasangiz dashboarddan ham ochsa bo'ladi)
-- 'product-images' nomli bucket ochishni unutmang.