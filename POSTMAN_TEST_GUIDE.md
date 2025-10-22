# 📬 POSTMAN TEST REHBERİ

## 🚀 Başlangıç

API Base URL: `http://localhost:3000/api/v1`

## 📝 Test Senaryoları

### 1️⃣ Hello Endpoint (İlk Test)

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/hello`  
**Headers**: Yok  
**Body**: Yok

**Beklenen Response** (200 OK):
```json
{
  "message": "Hello! Blog API'ye hoş geldiniz!",
  "version": "1.0",
  "models": ["User", "Article", "Comment", "Category", "Tag"],
  "extra_info": "5 model ile geliştirilmiş Ruby on Rails API projesi"
}
```

---

### 2️⃣ USERS - Kullanıcı İşlemleri

#### A. Tüm Kullanıcıları Listele

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/users`

**Response Örneği**:
```json
[
  {
    "id": 1,
    "name": "Ahmet Yılmaz",
    "email": "ahmet@example.com",
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z"
  },
  {
    "id": 2,
    "name": "Ayşe Demir",
    "email": "ayse@example.com",
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z"
  }
]
```

#### B. Yeni Kullanıcı Oluştur

**Request Type**: `POST`  
**URL**: `http://localhost:3000/api/v1/users`  
**Headers**: 
- `Content-Type`: `application/json`

**Body** (raw JSON):
```json
{
  "user": {
    "name": "Test Kullanıcı",
    "email": "test@example.com",
    "password": "password123",
    "password_confirmation": "password123"
  }
}
```

**Response** (201 Created):
```json
{
  "id": 4,
  "name": "Test Kullanıcı",
  "email": "test@example.com",
  "created_at": "2025-10-22T12:00:00.000Z",
  "updated_at": "2025-10-22T12:00:00.000Z"
}
```

#### C. Tek Kullanıcı Getir

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/users/1`

**Response**:
```json
{
  "id": 1,
  "name": "Ahmet Yılmaz",
  "email": "ahmet@example.com",
  "created_at": "2025-10-22T10:00:00.000Z",
  "updated_at": "2025-10-22T10:00:00.000Z",
  "articles": [
    {
      "id": 1,
      "title": "Ruby on Rails ile API Geliştirme",
      "created_at": "2025-10-22T10:00:00.000Z"
    }
  ],
  "comments": [
    {
      "id": 1,
      "content": "Harika bir makale!",
      "created_at": "2025-10-22T10:00:00.000Z"
    }
  ]
}
```

#### D. Kullanıcı Güncelle

**Request Type**: `PUT`  
**URL**: `http://localhost:3000/api/v1/users/4`  
**Headers**: 
- `Content-Type`: `application/json`

**Body**:
```json
{
  "user": {
    "name": "Güncellenmiş Kullanıcı"
  }
}
```

#### E. Kullanıcı Sil

**Request Type**: `DELETE`  
**URL**: `http://localhost:3000/api/v1/users/4`

**Response**: 204 No Content

---

### 3️⃣ CATEGORIES - Kategori İşlemleri

#### A. Tüm Kategorileri Listele

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/categories`

**Response**:
```json
[
  {
    "id": 1,
    "name": "Teknoloji",
    "description": "Teknoloji ile ilgili makaleler",
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z"
  }
]
```

#### B. Yeni Kategori Oluştur

**Request Type**: `POST`  
**URL**: `http://localhost:3000/api/v1/categories`  
**Headers**: 
- `Content-Type`: `application/json`

**Body**:
```json
{
  "category": {
    "name": "Mobil Uygulama",
    "description": "Mobil uygulama geliştirme konuları"
  }
}
```

#### C. Kategori Detay

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/categories/1`

---

### 4️⃣ TAGS - Etiket İşlemleri

#### A. Tüm Etiketleri Listele

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/tags`

**Response**:
```json
[
  {
    "id": 1,
    "name": "Ruby",
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z"
  },
  {
    "id": 2,
    "name": "Rails",
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z"
  }
]
```

#### B. Yeni Etiket Oluştur

**Request Type**: `POST`  
**URL**: `http://localhost:3000/api/v1/tags`  
**Headers**: 
- `Content-Type`: `application/json`

**Body**:
```json
{
  "tag": {
    "name": "Python"
  }
}
```

---

### 5️⃣ ARTICLES - Makale İşlemleri

#### A. Tüm Makaleleri Listele

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/articles`

**Response** (ilişkili verilerle):
```json
[
  {
    "id": 1,
    "title": "Ruby on Rails ile API Geliştirme",
    "content": "Rails ile API geliştirmek...",
    "user_id": 1,
    "category_id": 1,
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z",
    "user": {
      "id": 1,
      "name": "Ahmet Yılmaz",
      "email": "ahmet@example.com"
    },
    "category": {
      "id": 1,
      "name": "Teknoloji"
    },
    "tags": [
      {
        "id": 1,
        "name": "Ruby"
      },
      {
        "id": 2,
        "name": "Rails"
      }
    ]
  }
]
```

#### B. Yeni Makale Oluştur

**Request Type**: `POST`  
**URL**: `http://localhost:3000/api/v1/articles`  
**Headers**: 
- `Content-Type`: `application/json`

**Body**:
```json
{
  "article": {
    "title": "Postman ile API Test Etme",
    "content": "Bu makale Postman kullanarak API testlerinin nasıl yapılacağını anlatır. Postman modern web geliştirmede vazgeçilmez bir araçtır.",
    "user_id": 1,
    "category_id": 1,
    "tag_ids": [1, 2, 3]
  }
}
```

#### C. Makale Detay (Yorumlarla)

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/articles/1`

**Response**:
```json
{
  "id": 1,
  "title": "Ruby on Rails ile API Geliştirme",
  "content": "Rails ile API geliştirmek...",
  "user_id": 1,
  "category_id": 1,
  "created_at": "2025-10-22T10:00:00.000Z",
  "updated_at": "2025-10-22T10:00:00.000Z",
  "user": {
    "id": 1,
    "name": "Ahmet Yılmaz",
    "email": "ahmet@example.com"
  },
  "category": {
    "id": 1,
    "name": "Teknoloji"
  },
  "tags": [
    {
      "id": 1,
      "name": "Ruby"
    }
  ],
  "comments": [
    {
      "id": 1,
      "content": "Harika bir makale!",
      "user_id": 2,
      "article_id": 1,
      "created_at": "2025-10-22T10:00:00.000Z",
      "updated_at": "2025-10-22T10:00:00.000Z",
      "user": {
        "id": 2,
        "name": "Ayşe Demir"
      }
    }
  ]
}
```

#### D. Makale Güncelle

**Request Type**: `PUT`  
**URL**: `http://localhost:3000/api/v1/articles/1`  
**Headers**: 
- `Content-Type`: `application/json`

**Body**:
```json
{
  "article": {
    "title": "Güncellenmiş Başlık",
    "tag_ids": [1, 2]
  }
}
```

---

### 6️⃣ COMMENTS - Yorum İşlemleri

#### A. Tüm Yorumları Listele

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/comments`

**Response**:
```json
[
  {
    "id": 1,
    "content": "Harika bir makale!",
    "user_id": 1,
    "article_id": 1,
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z",
    "user": {
      "id": 1,
      "name": "Ahmet Yılmaz"
    },
    "article": {
      "id": 1,
      "title": "Ruby on Rails ile API Geliştirme"
    }
  }
]
```

#### B. Yeni Yorum Ekle

**Request Type**: `POST`  
**URL**: `http://localhost:3000/api/v1/comments`  
**Headers**: 
- `Content-Type`: `application/json`

**Body**:
```json
{
  "comment": {
    "content": "Postman ile test ediyorum, çok başarılı bir API!",
    "user_id": 1,
    "article_id": 1
  }
}
```

#### C. Yorum Detay

**Request Type**: `GET`  
**URL**: `http://localhost:3000/api/v1/comments/1`

---

## 🔄 TEST SIRASI ÖNERİSİ

1. **Hello Endpoint** - API'nin çalıştığını kontrol edin
2. **Users GET** - Kullanıcıları listeleyin
3. **Categories GET** - Kategorileri listeleyin
4. **Tags GET** - Etiketleri listeleyin
5. **Articles GET** - Makaleleri listeleyin (ilişkilerle)
6. **User POST** - Yeni kullanıcı oluşturun
7. **Article POST** - Yeni makale oluşturun
8. **Comment POST** - Yeni yorum ekleyin
9. **Article GET /:id** - Makaleyi yorumlarıyla görün
10. **UPDATE ve DELETE** - İşlemleri test edin

## 📊 POSTMAN COLLECTION

### Koleksiyon Oluşturma

1. Postman'i açın
2. "New" → "Collection" tıklayın
3. İsim: "Blog API - Rails"
4. Her endpoint için "Add Request" ile yeni request ekleyin

### Environment Değişkeni

Postman'de environment oluşturun:
- Variable: `base_url`
- Value: `http://localhost:3000/api/v1`

Request URL'lerinde: `{{base_url}}/users`

## ⚠️ HATA KODLARI

| Kod | Anlamı | Örnek |
|-----|--------|-------|
| 200 | OK | Başarılı GET/PUT |
| 201 | Created | Başarılı POST |
| 204 | No Content | Başarılı DELETE |
| 404 | Not Found | Kayıt bulunamadı |
| 422 | Unprocessable Entity | Validasyon hatası |

## 🎯 MODEL İLİŞKİLERİNİ TEST ETME

### Many-to-Many İlişki (Article ↔ Tag)

1. Makale oluştururken tag_ids gönderin
2. GET /articles/:id ile makalenin taglerini görün
3. GET /tags/:id ile tagin makalelerini görün

### One-to-Many İlişki (User → Articles)

1. GET /users/:id ile kullanıcının makalelerini görün
2. GET /articles ile makalelerin user bilgilerini görün

### Has Many Through (Article → Comments → Users)

1. GET /articles/:id ile makalenin yorumlarını görün
2. Yorumlarda user bilgilerini kontrol edin

## 💡 İPUCU

Her request için "Tests" sekmesinde otomatik testler yazabilirsiniz:

```javascript
pm.test("Status code is 200", function () {
    pm.response.to.have.status(200);
});

pm.test("Response is JSON", function () {
    pm.response.to.be.json;
});
```

---

**Hazırlayan**: Blog API Test Ekibi  
**Versiyon**: 1.0  
**Tarih**: 22 Ekim 2025

