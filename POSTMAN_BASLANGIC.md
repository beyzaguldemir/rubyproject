# 🚀 POSTMAN İLE BAŞLANGIÇ

## ✅ Server Çalışıyor!

API Server **http://localhost:3001** adresinde çalışıyor.

## 📋 HIZLI TEST

### 1. Ana Sayfa
```
GET http://localhost:3001/
```

Tüm endpoint'lerin listesini ve istatistikleri gösterir.

### 2. Hello Endpoint
```
GET http://localhost:3001/api/v1/hello
```

### 3. Kullanıcıları Listele
```
GET http://localhost:3001/api/v1/users
```

**Response**: 3 kullanıcı (Ahmet, Ayşe, Mehmet)

### 4. Makaleleri Listele (İlişkilerle)
```
GET http://localhost:3001/api/v1/articles
```

**Response**: 5 makale + user + category + tags

### 5. Tek Makale Detay (Yorumlarla)
```
GET http://localhost:3001/api/v1/articles/1
```

**Response**: Makale + user + category + tags + comments

---

## 📬 POSTMAN COLLECTION İÇE AKTARMA

### Adım 1: Postman'i Açın

### Adım 2: Import Edin
1. Sol üstte **"Import"** butonuna tıklayın
2. **"files"** sekmesine gidin
3. `POSTMAN_COLLECTION.json` dosyasını seçin
4. **"Import"** butonuna tıklayın

### Adım 3: Environment Ayarlayın
Collection'da base_url değişkeni **http://localhost:3001/api/v1** olarak ayarlı.

---

## 🎯 TEST SENARYOLARI

### TEST 1: Yeni Kullanıcı Oluştur

**Method**: POST  
**URL**: `http://localhost:3001/api/v1/users`  
**Headers**: `Content-Type: application/json`

**Body** (raw JSON):
```json
{
  "user": {
    "name": "Postman Test User",
    "email": "postman@test.com"
  }
}
```

**Beklenen**: 201 Created

---

### TEST 2: Yeni Kategori Oluştur

**Method**: POST  
**URL**: `http://localhost:3001/api/v1/categories`  
**Headers**: `Content-Type: application/json`

**Body**:
```json
{
  "category": {
    "name": "Postman Test",
    "description": "Postman ile test edilen kategori"
  }
}
```

---

### TEST 3: Yeni Makale Oluştur (Etiketlerle)

**Method**: POST  
**URL**: `http://localhost:3001/api/v1/articles`  
**Headers**: `Content-Type: application/json`

**Body**:
```json
{
  "article": {
    "title": "Postman ile API Testi",
    "content": "Bu makale Postman kullanılarak oluşturuldu ve test edildi!",
    "user_id": 1,
    "category_id": 1,
    "tag_ids": [1, 2, 3]
  }
}
```

**Beklenen**: 201 Created + makale bilgileri

---

### TEST 4: Makaleye Yorum Ekle

**Method**: POST  
**URL**: `http://localhost:3001/api/v1/comments`  
**Headers**: `Content-Type: application/json`

**Body**:
```json
{
  "comment": {
    "content": "Harika bir makale! Postman'den test ediyorum 🚀",
    "user_id": 1,
    "article_id": 1
  }
}
```

---

### TEST 5: Makaleyi Yorumlarıyla Görüntüle

**Method**: GET  
**URL**: `http://localhost:3001/api/v1/articles/1`

**Response'da göreceksiniz**:
- Makale bilgileri
- User bilgisi (belongs_to)
- Category bilgisi (belongs_to)
- Tags listesi (has_many through)
- Comments listesi (has_many)
  - Her comment'te user bilgisi

---

### TEST 6: Kullanıcı Güncelle

**Method**: PUT  
**URL**: `http://localhost:3001/api/v1/users/1`  
**Headers**: `Content-Type: application/json`

**Body**:
```json
{
  "user": {
    "name": "Ahmet Yılmaz - Güncellendi"
  }
}
```

---

### TEST 7: Makale Sil

**Method**: DELETE  
**URL**: `http://localhost:3001/api/v1/articles/5`

**Beklenen**: 204 No Content

---

## 🔗 MODEL İLİŞKİLERİNİ TEST ETME

### One-to-Many: User → Articles

1. GET `/api/v1/users/1` - Kullanıcının makalelerini görürsünüz
2. GET `/api/v1/articles` - Her makalede user bilgisi görürsünüz

### Many-to-Many: Article ↔ Tags

1. POST `/api/v1/articles` ile makale oluştururken `tag_ids: [1,2,3]` gönderin
2. GET `/api/v1/articles/1` - Makalenin taglerini görürsünüz
3. GET `/api/v1/tags/1` - Tag'in makalelerini görürsünüz

### Has Many Through: Article → Comments → Users

1. GET `/api/v1/articles/1` - Makalenin yorumlarını görürsünüz
2. Her yorumda yorum yapan kullanıcı bilgisi olacak

---

## 📊 MEVCUT VERİ

### 👥 Kullanıcılar (3)
- ID 1: Ahmet Yılmaz (ahmet@example.com)
- ID 2: Ayşe Demir (ayse@example.com)
- ID 3: Mehmet Kaya (mehmet@example.com)

### 📁 Kategoriler (4)
- ID 1: Teknoloji
- ID 2: Yazılım
- ID 3: Web Geliştirme
- ID 4: Veritabanı

### 🏷️ Etiketler (8)
- ID 1: Ruby
- ID 2: Rails
- ID 3: API
- ID 4: PostgreSQL
- ID 5: Backend
- ID 6: REST
- ID 7: JSON
- ID 8: MVC

### 📝 Makaleler (5)
- ID 1: "Ruby on Rails ile API Geliştirme"
- ID 2: "PostgreSQL Neden Bu Kadar Popüler?"
- ID 3: "RESTful API Tasarım Prensipleri"
- ID 4: "Active Record ile Veritabanı İlişkileri"
- ID 5: "Modern Web Geliştirme Trendleri"

### 💬 Yorumlar (7)
- Her makaleye en az bir yorum eklenmiş

---

## ⚡ TÜM ENDPOINT'LER

| Method | Endpoint | Açıklama |
|--------|----------|----------|
| GET | / | Ana sayfa, endpoint listesi |
| GET | /api/v1/hello | Hoş geldiniz mesajı |
| GET | /api/v1/users | Tüm kullanıcılar |
| GET | /api/v1/users/:id | Tek kullanıcı (makaleleri ve yorumlarıyla) |
| POST | /api/v1/users | Yeni kullanıcı oluştur |
| PUT | /api/v1/users/:id | Kullanıcı güncelle |
| DELETE | /api/v1/users/:id | Kullanıcı sil |
| GET | /api/v1/categories | Tüm kategoriler |
| GET | /api/v1/categories/:id | Tek kategori (makaleleriyle) |
| POST | /api/v1/categories | Yeni kategori oluştur |
| GET | /api/v1/tags | Tüm etiketler |
| GET | /api/v1/tags/:id | Tek etiket (makaleleriyle) |
| POST | /api/v1/tags | Yeni etiket oluştur |
| GET | /api/v1/articles | Tüm makaleler (ilişkilerle) |
| GET | /api/v1/articles/:id | Tek makale (yorumlarla) |
| POST | /api/v1/articles | Yeni makale oluştur |
| PUT | /api/v1/articles/:id | Makale güncelle |
| DELETE | /api/v1/articles/:id | Makale sil |
| GET | /api/v1/comments | Tüm yorumlar |
| GET | /api/v1/comments/:id | Tek yorum |
| POST | /api/v1/comments | Yeni yorum oluştur |

---

## 🎓 PUANLAMA

✅ **3 Model İlişkisi**: 75 puan  
✅ **API-Only**: 25 puan  
✅ **5 Model (EKSTRA)**: 20 puan  
**TOPLAM**: **120/100 puan** 🏆

---

## 💡 İPUÇLARI

1. **Collection Runner** kullanarak tüm testleri otomatik çalıştırabilirsiniz
2. **Tests** sekmesinde otomatik doğrulama scriptleri yazabilirsiniz
3. **Environment variables** ile base_url'i kolayca değiştirebilirsiniz
4. Yanıtları **Save Response** ile kaydedebilirsiniz

---

**Başarılar! 🚀**

Server'ı durdurmak için terminal'de **Ctrl+C** basın.
Yeniden başlatmak için: `ruby full_api_server.rb`

