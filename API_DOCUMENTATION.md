# Blog API - API Dokümantasyonu

## Base URL

```
http://localhost:3000/api/v1
```

## Genel Bilgiler

- **Format**: JSON
- **Encoding**: UTF-8
- **HTTP Methods**: GET, POST, PUT, PATCH, DELETE

---

## Endpoints

### 1. Hello / Welcome

Hoş geldiniz mesajı ve sistem bilgisi.

**Endpoint**: `GET /hello`

**Response**:
```json
{
  "message": "Hello! Blog API'ye hoş geldiniz!",
  "version": "1.0",
  "models": ["User", "Article", "Comment", "Category", "Tag"],
  "extra_info": "5 model ile geliştirilmiş Ruby on Rails API projesi"
}
```

---

## 2. Users (Kullanıcılar)

### Tüm Kullanıcıları Listele

**Endpoint**: `GET /users`

**Response**:
```json
[
  {
    "id": 1,
    "name": "Ahmet Yılmaz",
    "email": "ahmet@example.com",
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z"
  }
]
```

### Tek Kullanıcı Getir

**Endpoint**: `GET /users/:id`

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

### Yeni Kullanıcı Oluştur

**Endpoint**: `POST /users`

**Request Body**:
```json
{
  "user": {
    "name": "Yeni Kullanıcı",
    "email": "yeni@example.com",
    "password": "password123",
    "password_confirmation": "password123"
  }
}
```

**Response**: Status 201 Created
```json
{
  "id": 4,
  "name": "Yeni Kullanıcı",
  "email": "yeni@example.com",
  "created_at": "2025-10-22T10:00:00.000Z",
  "updated_at": "2025-10-22T10:00:00.000Z"
}
```

### Kullanıcı Güncelle

**Endpoint**: `PUT /users/:id` veya `PATCH /users/:id`

**Request Body**:
```json
{
  "user": {
    "name": "Güncellenmiş İsim"
  }
}
```

### Kullanıcı Sil

**Endpoint**: `DELETE /users/:id`

**Response**: Status 204 No Content

---

## 3. Categories (Kategoriler)

### Tüm Kategorileri Listele

**Endpoint**: `GET /categories`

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

### Tek Kategori Getir

**Endpoint**: `GET /categories/:id`

**Response**:
```json
{
  "id": 1,
  "name": "Teknoloji",
  "description": "Teknoloji ile ilgili makaleler",
  "created_at": "2025-10-22T10:00:00.000Z",
  "updated_at": "2025-10-22T10:00:00.000Z",
  "articles": [
    {
      "id": 1,
      "title": "Ruby on Rails ile API Geliştirme",
      "created_at": "2025-10-22T10:00:00.000Z"
    }
  ]
}
```

### Yeni Kategori Oluştur

**Endpoint**: `POST /categories`

**Request Body**:
```json
{
  "category": {
    "name": "Mobil Uygulama",
    "description": "Mobil uygulama geliştirme"
  }
}
```

---

## 4. Tags (Etiketler)

### Tüm Etiketleri Listele

**Endpoint**: `GET /tags`

**Response**:
```json
[
  {
    "id": 1,
    "name": "Ruby",
    "created_at": "2025-10-22T10:00:00.000Z",
    "updated_at": "2025-10-22T10:00:00.000Z"
  }
]
```

### Yeni Etiket Oluştur

**Endpoint**: `POST /tags`

**Request Body**:
```json
{
  "tag": {
    "name": "Python"
  }
}
```

---

## 5. Articles (Makaleler)

### Tüm Makaleleri Listele

**Endpoint**: `GET /articles`

**Response**:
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
      }
    ]
  }
]
```

### Tek Makale Getir

**Endpoint**: `GET /articles/:id`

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

### Yeni Makale Oluştur

**Endpoint**: `POST /articles`

**Request Body**:
```json
{
  "article": {
    "title": "Yeni Makale Başlığı",
    "content": "Makale içeriği...",
    "user_id": 1,
    "category_id": 1,
    "tag_ids": [1, 2, 3]
  }
}
```

### Makale Güncelle

**Endpoint**: `PUT /articles/:id` veya `PATCH /articles/:id`

**Request Body**:
```json
{
  "article": {
    "title": "Güncellenmiş Başlık",
    "content": "Güncellenmiş içerik...",
    "tag_ids": [1, 2]
  }
}
```

---

## 6. Comments (Yorumlar)

### Tüm Yorumları Listele

**Endpoint**: `GET /comments`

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

### Yeni Yorum Oluştur

**Endpoint**: `POST /comments`

**Request Body**:
```json
{
  "comment": {
    "content": "Çok bilgilendirici bir makale, teşekkürler!",
    "user_id": 1,
    "article_id": 1
  }
}
```

**Response**: Status 201 Created

---

## Hata Kodları

- **200 OK**: Başarılı GET, PUT, PATCH
- **201 Created**: Başarılı POST
- **204 No Content**: Başarılı DELETE
- **404 Not Found**: Kaynak bulunamadı
- **422 Unprocessable Entity**: Validasyon hatası

## Örnek Hata Response

```json
{
  "errors": [
    "Email has already been taken",
    "Password can't be blank"
  ]
}
```

veya

```json
{
  "error": "Couldn't find User with 'id'=999"
}
```

---

## cURL Örnekleri

### Kullanıcı Oluştur
```bash
curl -X POST http://localhost:3000/api/v1/users \
  -H "Content-Type: application/json" \
  -d '{
    "user": {
      "name": "Test User",
      "email": "test@example.com",
      "password": "password123",
      "password_confirmation": "password123"
    }
  }'
```

### Makale Oluştur
```bash
curl -X POST http://localhost:3000/api/v1/articles \
  -H "Content-Type: application/json" \
  -d '{
    "article": {
      "title": "Test Makale",
      "content": "Bu bir test makalesidir.",
      "user_id": 1,
      "category_id": 1,
      "tag_ids": [1, 2]
    }
  }'
```

### Yorum Ekle
```bash
curl -X POST http://localhost:3000/api/v1/comments \
  -H "Content-Type: application/json" \
  -d '{
    "comment": {
      "content": "Harika bir makale!",
      "user_id": 1,
      "article_id": 1
    }
  }'
```

