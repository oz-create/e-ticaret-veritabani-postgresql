# E-Ticaret Veritabanı PostgreSQL

Profesyonel bir e-ticaret platformu için tasarlanmış tam kapsamlı PostgreSQL veritabanı yapısı. Bu proje, kategori yönetimi, ürün envanteri, müşteri sipariş sistemi, inceleme ve gönderi adreslerini içerir.

## 📋 İçindekiler
- [Veritabanı Şeması](#veritabanı-şeması)
- [Tablolar](#tablolar)
- [Fonksiyonlar](#fonksiyonlar)
- [Triggerlar](#triggerlar)
- [Saklı Yordamlar](#saklı-yordamlar)
- [Görünümler](#görünümler)
- [Karmaşık Sorgular](#karmaşık-sorgular)

---

## Veritabanı Şeması

### 📊 Tablo İlişkileri Diyagramı

```
categories (1) ──→ (N) products (1) ──→ (N) order_items (N) ←─ (1) orders
                                                              ↓
                                                         customers (1)
                                                              ↑
                                                          reviews
                                                              
orders (1) ──→ (N) shipping_addresses
customers (1) ──→ (N) shipping_addresses
```

---

## Tablolar

### 1. **categories** - Ürün Kategorileri
Ürünleri kategoriye göre sınıflandırır.

| Sütun | Veri Tipi | Açıklama |
|-------|-----------|----------|
| id | serial (PK) | Benzersiz kategori kimliği |
| name | varchar(100) | Kategori adı |
| description | varchar(100) | Kategori açıklaması |

**Kategoriler:**
- Elektronik
- Ev Aletleri
- Giyim
- Ayakkabı
- Ofis Ürünleri
- Spor Ekipmanları
- Mobilya
- Kozmetik
- Pet Ürünleri
- Oyun & Hobi

---

### 2. **products** - Ürün Bilgileri
Satılan tüm ürünleri depolar.

| Sütun | Veri Tipi | Açıklama |
|-------|-----------|----------|
| id | serial (PK) | Benzersiz ürün kimliği |
| name | varchar(100) | Ürün adı |
| description | varchar(100) | Ürün açıklaması |
| price | numeric(15,2) | Ürün fiyatı |
| stock_quantity | int | Stok miktarı |
| category_id | int (FK) | Kategorisine atıfta bulunur |

**Örnek Ürünler:**
- iPhone 14 (Elektronik)
- Dyson V12 Süpürge (Ev Aletleri)
- Oversize T-Shirt (Giyim)
- Nike Air Max (Ayakkabı)

---

### 3. **customers** - Müşteri Bilgileri
Platform üzerinde kayıtlı müşterileri tutar.

| Sütun | Veri Tipi | Açıklama |
|-------|-----------|----------|
| id | serial (PK) | Benzersiz müşteri kimliği |
| name | varchar(100) | Ad |
| surname | varchar(100) | Soyadı |

---

### 4. **orders** - Siparişler
Müşterilerin verdiği tüm siparişleri kaydeder.

| Sütun | Veri Tipi | Açıklama |
|-------|-----------|----------|
| id | serial (PK) | Benzersiz sipariş kimliği |
| customer_id | int (FK) | Müşteriye atıfta bulunur |
| created_at | timestamp | Sipariş oluşturma tarihi |
| status | varchar(20) | Sipariş durumu (completed, pending, cancelled) |

---

### 5. **order_items** - Sipariş Kalemları
Her siparişte hangi ürünlerden kaç tane olduğunu kaydeder.

| Sütun | Veri Tipi | Açıklama |
|-------|-----------|----------|
| id | serial (PK) | Benzersiz kalem kimliği |
| order_id | int (FK) | Sipariş atıfı |
| product_id | int (FK) | Ürün atıfı |
| product_quantity | int | Sipariş edilen miktar |
| created_at | timestamp | Kalem oluşturma tarihi |

---

### 6. **reviews** - Müşteri İncelemeleri
Müşterilerin ürünler hakkında yorum yapması için.

| Sütun | Veri Tipi | Açıklama |
|-------|-----------|----------|
| id | serial (PK) | Benzersiz inceleme kimliği |
| customer_id | int (FK) | Müşteri atıfı |
| product_id | int (FK) | Ürün atıfı |
| comment | varchar(200) | Yorum metni |
| created_at | timestamp | Inceleme tarihi |

---

### 7. **shipping_addresses** - Teslimat Adresleri
Müşteri ve sipariş için teslimat adresleri.

| Sütun | Veri Tipi | Açıklama |
|-------|-----------|----------|
| id | serial (PK) | Benzersiz adres kimliği |
| address | varchar(300) | Teslimat adresi |
| customer_id | int (FK) | Müşteri atıfı |
| order_id | int (FK) | Sipariş atıfı |

---

### 8. **product_price_logs** - Fiyat Değişiklik Günlükleri
Ürün fiyatlarının tarihçesini tutar.

| Sütun | Veri Tipi | Açıklama |
|-------|-----------|----------|
| id | serial (PK) | Benzersiz günlük kimliği |
| product_id | int (FK) | Ürün atıfı |
| old_price | numeric(15,2) | Eski fiyat |
| new_price | numeric(15,2) | Yeni fiyat |
| changed_at | timestamp | Değişiklik tarihi |

---

## Fonksiyonlar

### 1. **calculate_order_total()** - Sipariş Toplam Tutarı
Belirli bir siparişin toplam tutarını hesaplar.

```sql
SELECT calculate_order_total(2);
```

---

### 2. **customer_lifetime_value()** - Müşteri Yaşam Boyu Değeri
Bir müşterinin tüm siparişlerinin toplam tutarını hesaplar.

```sql
SELECT customer_lifetime_value(1);
```

---

### 3. **stock_status()** - Stok Durumu
Ürünün stok durumunu kontrol eder: "Tükendi", "Az", "Orta" veya "Bol"

```sql
SELECT stock_status(21);
```

| Miktar | Durum |
|--------|-------|
| 0 | Tükendi |
| 1-10 | Az |
| 11-30 | Orta |
| 31+ | Bol |

---

## Triggerlar

### 1. **trg_decrease_stock** - Sipariş Sonrası Stok Azaltma
`order_items` tablosuna yeni bir kayıt eklendiğinde otomatik olarak ürünün stok miktarını azaltır.

**Özellikler:**
- Stok kontrolü yapılır
- Yetersiz stok durumunda hata fırlatır
- Otomatik stok güncellenir

---

### 2. **trg_log_price_change** - Fiyat Değişikliği Günlüğü
Ürün fiyatı güncellendiğinde değişikliği `product_price_logs` tablosuna kaydeder.

**Özellikler:**
- Eski ve yeni fiyatları kaydeder
- Değişiklik tarihini tutar
- Gerçekten fiyat değiştiyse kaydeder

---

### 3. **trg_restore_stock** - Sipariş İptal Edilen Stok Geri Yükleme
Sipariş iptal edildiğinde (`status = 'cancelled'`) stokları otomatik olarak geri yükler.

**Özellikler:**
- İptal edilen siparişteki tüm ürünlerin stokunu geri yükler
- İnsan hatalarına karşı güvenlik sağlar

---

## Saklı Yordamlar

### 1. **sp_place_order()** - Sipariş Oluşturma
Stok kontrolü ile birlikte yeni sipariş oluşturur.

```sql
CALL sp_place_order(
    1,                    -- customer_id
    ARRAY[23, 24],        -- product_ids
    ARRAY[2, 1]           -- quantities
);
```

**İşlemler:**
- Yeni sipariş kaydı oluşturur
- Her ürün için stok kontrolü yapar
- Yetersiz stokta işlem durdurur
- Sipariş kalemlerini ekler
- Stok miktarını günceller

---

### 2. **sp_cancel_order()** - Sipariş İptal Etme
Siparişi iptal eder ve stokları geri yükler.

```sql
CALL sp_cancel_order(3);
```

**İşlemler:**
- Sipariş varlığını kontrol eder
- Zaten iptal edilmiş siparişi kontrol eder
- Tüm sipariş kalemlerinin stokunu geri yükler
- Sipariş durumunu 'cancelled' olarak günceller

---

## Görünümler

### 1. **vw_category_sales_stats** - Kategori Satış İstatistikleri
Kategorilere göre satış performansını gösterir.

```sql
SELECT * FROM vw_category_sales_stats;
```

| Sütun | Açıklama |
|-------|----------|
| id | Kategori kimliği |
| name | Kategori adı |
| total_quantity_sold | Toplam satılan miktar |
| total_revenue | Toplam satış geliri |
| total_unique_products_sold | Satılan benzersiz ürün sayısı |
| total_sales_transactions | Toplam satış işlemi sayısı |

---

### 2. **vw_customer_order_summary** - Müşteri Sipariş Özeti
Her müşterinin sipariş özetini gösterir.

```sql
SELECT * FROM vw_customer_order_summary;
```

| Sütun | Açıklama |
|-------|----------|
| customer_id | Müşteri kimliği |
| name | Ad |
| surname | Soyadı |
| total_orders | Toplam sipariş sayısı |
| total_spent | Toplam harcama |
| avg_order_value | Ortalama sipariş tutarı |

---

### 3. **vw_category_stock_price** - Kategori Stok ve Fiyat Analizi
Kategorilere göre fiyat ve stok durumunu analiz eder.

```sql
SELECT * FROM vw_category_stock_price;
```

| Sütun | Açıklama |
|-------|----------|
| category_id | Kategori kimliği |
| category_name | Kategori adı |
| avg_price | Ortalama ürün fiyatı |
| total_products | Toplam ürün sayısı |
| total_stock | Toplam stok |
| avg_stock | Ortalama stok |
| avg_stock_status | Ortalama stok durumu |

---

### 4. **vw_high_value_orders** - Yüksek Değerli Siparişler
Ortalama siparişten daha yüksek tutarlı siparişleri gösterir.

```sql
SELECT * FROM vw_high_value_orders;
```

| Sütun | Açıklama |
|-------|----------|
| order_id | Sipariş kimliği |
| customer_id | Müşteri kimliği |
| order_total | Sipariş tutarı |

---

## Karmaşık Sorgular

### En Çok Satan Ürünler (TOP 10)
```sql
SELECT 
    p.id,
    p.name,
    SUM(oi.product_quantity) AS total_quantity_sold,
    SUM(oi.product_quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p ON p.id = oi.product_id
JOIN orders o ON o.id = oi.order_id
WHERE o.status = 'completed'
GROUP BY p.id, p.name
ORDER BY total_quantity_sold DESC
LIMIT 10;
```

---

## 🚀 Kullanım

### Kurulum
1. PostgreSQL veritabanını oluşturun
2. `ozlem_engin_sagir_e-ticaret.sql` dosyasını çalıştırın
3. Otomatik olarak tüm tablolar, fonksiyonlar ve triggerlar oluşturulur

### Örnek İşlemler

**Yeni sipariş oluşturma:**
```sql
CALL sp_place_order(1, ARRAY[23, 24], ARRAY[2, 1]);
```

**Sipariş iptal etme:**
```sql
CALL sp_cancel_order(3);
```

**Müşteri özeti görme:**
```sql
SELECT * FROM vw_customer_order_summary WHERE customer_id = 1;
```

---

## 📝 Not
- Tüm fiyatlar `numeric(15,2)` formatında saklanır
- Stok kontrolleri otomatik olarak yapılır
- Fiyat değişiklikleri tarihçesi tutulur
- Sipariş iptal işlemleri stokları otomatik olarak geri yükler

---

## 👤 Yazar
Özlem Engin Sağır

## 📄 Lisans
Bu proje açık kaynaklı bir e-ticaret veritabanı şablonudur.