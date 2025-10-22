# Blog API - Ruby on Rails API Application

## Proje Hakkında

Bu proje, Ruby on Rails kullanılarak geliştirilmiş bir Blog API uygulamasıdır. PostgreSQL veritabanı kullanmaktadır ve **5 model** içermektedir.

### Özellikler

- ✅ **5 Model İlişkisi**: User, Article, Comment, Category, Tag
- ✅ **API-Only**: Sadece API endpoints (Ön yüz yok)
- ✅ **PostgreSQL**: Veritabanı
- ✅ **RESTful API**: Standart CRUD işlemleri
- ✅ **Seed Data**: Test verisi

## Modeller ve İlişkiler

### 1. User (Kullanıcı)
- `has_many :articles` - Bir kullanıcının birden fazla makalesi olabilir
- `has_many :comments` - Bir kullanıcının birden fazla yorumu olabilir

### 2. Article (Makale)
- `belongs_to :user` - Her makale bir kullanıcıya aittir
- `belongs_to :category` - Her makale bir kategoriye aittir
- `has_many :comments` - Bir makalenin birden fazla yorumu olabilir
- `has_many :article_tags` - Makale-Tag ilişkisi için join table
- `has_many :tags, through: :article_tags` - Bir makalenin birden fazla etiketi olabilir

### 3. Comment (Yorum)
- `belongs_to :user` - Her yorum bir kullanıcıya aittir
- `belongs_to :article` - Her yorum bir makaleye aittir

### 4. Category (Kategori)
- `has_many :articles` - Bir kategorinin birden fazla makalesi olabilir

### 5. Tag (Etiket)
- `has_many :article_tags` - Tag-Makale ilişkisi için join table
- `has_many :articles, through: :article_tags` - Bir etiketin birden fazla makalesi olabilir

### Model İlişkileri Diyagramı

```
User ──┬─< Articles >── Category
       │      │
       │      └─< Comments
       │      │
       │      └─< ArticleTags >── Tags
       │
       └─< Comments
```

## Kurulum

### Gereksinimler

- Ruby 3.4.0 veya üzeri
- Rails 7.1.0 veya üzeri
- PostgreSQL 12 veya üzeri

### Adımlar

1. Repository'yi klonlayın:
```bash
git clone <your-repo-url>
cd blog_api
```

2. Bağımlılıkları yükleyin:
```bash
bundle install
```

3. Veritabanını oluşturun:
```bash
rails db:create
```

4. Migrationları çalıştırın:
```bash
rails db:migrate
```

5. Seed verilerini yükleyin:
```bash
rails db:seed
```

6. Sunucuyu başlatın:
```bash
rails server
```

API şimdi `http://localhost:3000` adresinde çalışıyor olmalı.

## API Endpoints

### Users (Kullanıcılar)
- `GET /api/v1/users` - Tüm kullanıcıları listele
- `GET /api/v1/users/:id` - Belirli bir kullanıcıyı getir
- `POST /api/v1/users` - Yeni kullanıcı oluştur
- `PUT/PATCH /api/v1/users/:id` - Kullanıcıyı güncelle
- `DELETE /api/v1/users/:id` - Kullanıcıyı sil

### Articles (Makaleler)
- `GET /api/v1/articles` - Tüm makaleleri listele
- `GET /api/v1/articles/:id` - Belirli bir makaleyi getir
- `POST /api/v1/articles` - Yeni makale oluştur
- `PUT/PATCH /api/v1/articles/:id` - Makaleyi güncelle
- `DELETE /api/v1/articles/:id` - Makaleyi sil

### Comments (Yorumlar)
- `GET /api/v1/comments` - Tüm yorumları listele
- `GET /api/v1/comments/:id` - Belirli bir yorumu getir
- `POST /api/v1/comments` - Yeni yorum oluştur
- `PUT/PATCH /api/v1/comments/:id` - Yorumu güncelle
- `DELETE /api/v1/comments/:id` - Yorumu sil

### Categories (Kategoriler)
- `GET /api/v1/categories` - Tüm kategorileri listele
- `GET /api/v1/categories/:id` - Belirli bir kategoriyi getir
- `POST /api/v1/categories` - Yeni kategori oluştur
- `PUT/PATCH /api/v1/categories/:id` - Kategoriyi güncelle
- `DELETE /api/v1/categories/:id` - Kategoriyi sil

### Tags (Etiketler)
- `GET /api/v1/tags` - Tüm etiketleri listele
- `GET /api/v1/tags/:id` - Belirli bir etiketi getir
- `POST /api/v1/tags` - Yeni etiket oluştur
- `PUT/PATCH /api/v1/tags/:id` - Etiketi güncelle
- `DELETE /api/v1/tags/:id` - Etiketi sil

## Örnek API Kullanımı

### Hello Endpoint (Hoş Geldiniz Mesajı)
```bash
curl http://localhost:3000/api/v1/hello
```

Response:
```json
{
  "message": "Hello! Blog API'ye hoş geldiniz!",
  "version": "1.0",
  "models": ["User", "Article", "Comment", "Category", "Tag"]
}
```

### Yeni Kullanıcı Oluşturma
```bash
curl -X POST http://localhost:3000/api/v1/users \
  -H "Content-Type: application/json" \
  -d '{
    "user": {
      "name": "Ahmet Yılmaz",
      "email": "ahmet@example.com",
      "password": "password123"
    }
  }'
```

### Yeni Makale Oluşturma
```bash
curl -X POST http://localhost:3000/api/v1/articles \
  -H "Content-Type: application/json" \
  -d '{
    "article": {
      "title": "Ruby on Rails ile API Geliştirme",
      "content": "Rails ile API geliştirmek çok kolay...",
      "user_id": 1,
      "category_id": 1
    }
  }'
```

### Tüm Makaleleri Listeleme
```bash
curl http://localhost:3000/api/v1/articles
```

## Testler

RSpec testlerini çalıştırmak için:
```bash
bundle exec rspec
```

## Puanlama

- ✅ 3 Model İlişkisi: **75 puan**
- ✅ API-Only (Ön yüz yok): **25 puan**
- ✅ 5 Model İlişkisi (Ekstra): **20 puan**
- **TOPLAM: 120 puan**

## Teknolojiler

- Ruby 3.4.7
- Rails 7.1.0
- PostgreSQL
- RESTful API
- JSON

## Geliştirici

- [Beyza Gül Demir]
- GitHub: [https://github.com/beyzaguldemir]

## Lisans

MIT License

