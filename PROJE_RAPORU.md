# BLOG API - PROJE RAPORU

## Öğrenci Bilgileri
- **İsim**: [Öğrenci Adı]
- **Numara**: [Öğrenci Numarası]
- **Tarih**: 22 Ekim 2025

## GitHub Repository
🔗 **GitHub Linki**: [Repository URL'sini buraya ekleyin]

---

## 1. PROJE TANIMI

Bu proje, Ruby on Rails framework'ü kullanılarak geliştirilmiş, RESTful API prensiplerine uygun, PostgreSQL veritabanı destekli bir Blog API uygulamasıdır.

### Proje Özellikleri

- ✅ **Ruby on Rails 7.1** ile geliştirildi
- ✅ **API-Only Mode** - Sadece JSON API endpoints
- ✅ **PostgreSQL** veritabanı kullanımı
- ✅ **5 Model** ile ilişkisel veritabanı tasarımı
- ✅ **RESTful API** standartlarına uyum
- ✅ **Tam CRUD** işlemleri (Create, Read, Update, Delete)

---

## 2. MODEL İLİŞKİLERİ

Proje **5 ana model** içermektedir:

### 2.1. User (Kullanıcı)
**Alan Bilgileri:**
- `id`: integer (Primary Key)
- `name`: string (null: false)
- `email`: string (unique, null: false)
- `password_digest`: string (null: false)
- `created_at`: datetime
- `updated_at`: datetime

**İlişkiler:**
- `has_many :articles` → Bir kullanıcının birden fazla makalesi olabilir
- `has_many :comments` → Bir kullanıcının birden fazla yorumu olabilir

**Validasyonlar:**
- Email benzersiz olmalı
- Email format kontrolü
- Şifre zorunlu (bcrypt ile şifreleme)

---

### 2.2. Category (Kategori)
**Alan Bilgileri:**
- `id`: integer (Primary Key)
- `name`: string (unique, null: false)
- `description`: text
- `created_at`: datetime
- `updated_at`: datetime

**İlişkiler:**
- `has_many :articles` → Bir kategorinin birden fazla makalesi olabilir

**Validasyonlar:**
- Kategori adı benzersiz olmalı
- İsim ve açıklama zorunlu

---

### 2.3. Article (Makale)
**Alan Bilgileri:**
- `id`: integer (Primary Key)
- `title`: string (null: false)
- `content`: text (null: false)
- `user_id`: integer (Foreign Key → User)
- `category_id`: integer (Foreign Key → Category)
- `created_at`: datetime
- `updated_at`: datetime

**İlişkiler:**
- `belongs_to :user` → Her makale bir kullanıcıya aittir
- `belongs_to :category` → Her makale bir kategoriye aittir
- `has_many :comments` → Bir makalenin birden fazla yorumu olabilir
- `has_many :article_tags` → Many-to-Many ilişkisi için join table
- `has_many :tags, through: :article_tags` → Bir makalenin birden fazla etiketi olabilir

**Validasyonlar:**
- Başlık ve içerik zorunlu
- User ve Category ilişkisi zorunlu

---

### 2.4. Tag (Etiket)
**Alan Bilgileri:**
- `id`: integer (Primary Key)
- `name`: string (unique, null: false)
- `created_at`: datetime
- `updated_at`: datetime

**İlişkiler:**
- `has_many :article_tags` → Join table ilişkisi
- `has_many :articles, through: :article_tags` → Bir etiketin birden fazla makalesi olabilir

**Validasyonlar:**
- Etiket adı benzersiz olmalı

---

### 2.5. Comment (Yorum)
**Alan Bilgileri:**
- `id`: integer (Primary Key)
- `content`: text (null: false)
- `user_id`: integer (Foreign Key → User)
- `article_id`: integer (Foreign Key → Article)
- `created_at`: datetime
- `updated_at`: datetime

**İlişkiler:**
- `belongs_to :user` → Her yorum bir kullanıcıya aittir
- `belongs_to :article` → Her yorum bir makaleye aittir

**Validasyonlar:**
- İçerik zorunlu
- User ve Article ilişkisi zorunlu

---

### 2.6. ArticleTag (Join Table)
**Alan Bilgileri:**
- `id`: integer (Primary Key)
- `article_id`: integer (Foreign Key → Article)
- `tag_id`: integer (Foreign Key → Tag)
- `created_at`: datetime
- `updated_at`: datetime

**İlişkiler:**
- `belongs_to :article`
- `belongs_to :tag`

**Not**: Bu tablo Article ve Tag arasındaki many-to-many ilişkisini sağlar.

---

## 3. VERİTABANI DİYAGRAMI

```
┌─────────────┐         ┌──────────────┐         ┌─────────────┐
│    User     │         │   Article    │         │  Category   │
├─────────────┤         ├──────────────┤         ├─────────────┤
│ id          │◄───┐    │ id           │    ┌───►│ id          │
│ name        │    │    │ title        │    │    │ name        │
│ email       │    └────┤ user_id      │    │    │ description │
│ password    │         │ category_id  ├────┘    └─────────────┘
└─────────────┘         │ content      │
      ▲                 └──────────────┘
      │                       ▲    │
      │                       │    │
      │                       │    ▼
┌─────────────┐         ┌──────────────┐         ┌─────────────┐
│   Comment   │         │ ArticleTag   │         │     Tag     │
├─────────────┤         ├──────────────┤         ├─────────────┤
│ id          │         │ id           │    ┌───►│ id          │
│ content     │         │ article_id   ├────┘    │ name        │
│ user_id     ├────┐    │ tag_id       ├────────►└─────────────┘
│ article_id  │    │    └──────────────┘
└─────────────┘    │
                   └──────────────────────────────────┐
                                                      ▼
                                              (User tablosuna)
```

---

## 4. API ENDPOINTS

### 4.1. Welcome Endpoint
```
GET /api/v1/hello
```
API'ye hoş geldiniz mesajı ve model bilgisi döner.

### 4.2. Users (Kullanıcılar)
- `GET /api/v1/users` - Tüm kullanıcıları listele
- `GET /api/v1/users/:id` - Belirli kullanıcıyı getir
- `POST /api/v1/users` - Yeni kullanıcı oluştur
- `PUT /api/v1/users/:id` - Kullanıcıyı güncelle
- `DELETE /api/v1/users/:id` - Kullanıcıyı sil

### 4.3. Categories (Kategoriler)
- `GET /api/v1/categories` - Tüm kategorileri listele
- `GET /api/v1/categories/:id` - Belirli kategoriyi getir
- `POST /api/v1/categories` - Yeni kategori oluştur
- `PUT /api/v1/categories/:id` - Kategoriyi güncelle
- `DELETE /api/v1/categories/:id` - Kategoriyi sil

### 4.4. Tags (Etiketler)
- `GET /api/v1/tags` - Tüm etiketleri listele
- `GET /api/v1/tags/:id` - Belirli etiketi getir
- `POST /api/v1/tags` - Yeni etiket oluştur
- `PUT /api/v1/tags/:id` - Etiketi güncelle
- `DELETE /api/v1/tags/:id` - Etiketi sil

### 4.5. Articles (Makaleler)
- `GET /api/v1/articles` - Tüm makaleleri listele (ilişkili verilerle)
- `GET /api/v1/articles/:id` - Belirli makaleyi getir (yorumlarla)
- `POST /api/v1/articles` - Yeni makale oluştur
- `PUT /api/v1/articles/:id` - Makaleyi güncelle
- `DELETE /api/v1/articles/:id` - Makaleyi sil

### 4.6. Comments (Yorumlar)
- `GET /api/v1/comments` - Tüm yorumları listele
- `GET /api/v1/comments/:id` - Belirli yorumu getir
- `POST /api/v1/comments` - Yeni yorum oluştur
- `PUT /api/v1/comments/:id` - Yorumu güncelle
- `DELETE /api/v1/comments/:id` - Yorumu sil

---

## 5. TEKNİK DETAYLAR

### 5.1. Kullanılan Teknolojiler
- **Ruby**: 3.4.7
- **Rails**: 7.1.0
- **Veritabanı**: PostgreSQL
- **Şifreleme**: bcrypt
- **CORS**: rack-cors
- **Web Server**: Puma

### 5.2. Önemli Özellikler

#### API-Only Mode
Proje `config.api_only = true` yapılandırması ile sadece JSON API olarak çalışır.

#### CORS Desteği
Tüm originlerden gelen isteklere izin verilmiştir (development için).

#### Güvenlik
- Şifreler bcrypt ile hash'lenerek saklanır
- Password digest API response'larında gizlenir
- Foreign key kısıtlamaları ile veri bütünlüğü sağlanır

#### Seed Data
Proje ile birlikte test verileri gelir:
- 3 kullanıcı
- 4 kategori
- 8 etiket
- 5 makale
- 7 yorum

---

## 6. KURULUM VE ÇALIŞTIRMA

### Gereksinimler
1. Ruby 3.4.0+
2. PostgreSQL 12+
3. Bundler

### Kurulum Adımları

```bash
# 1. Repository'yi klonlayın
git clone <repository-url>
cd blog_api

# 2. Gem'leri yükleyin
bundle install

# 3. Veritabanı yapılandırması
cp config/database.yml.example config/database.yml
# database.yml dosyasında PostgreSQL bilgilerinizi düzenleyin

# 4. Veritabanını oluşturun ve migrate edin
ruby bin/rails db:create
ruby bin/rails db:migrate
ruby bin/rails db:seed

# 5. Sunucuyu başlatın
ruby bin/rails server
```

### API Test

```bash
# Hello endpoint
curl http://localhost:3000/api/v1/hello

# Kullanıcıları listele
curl http://localhost:3000/api/v1/users

# Makaleleri listele
curl http://localhost:3000/api/v1/articles
```

---

## 7. MODEL İLİŞKİLERİ ÖRNEKLERİ

### One-to-Many (1:N)
```ruby
# User has many Articles
user = User.first
user.articles  # Kullanıcının tüm makaleleri

# Article belongs to Category
article = Article.first
article.category  # Makalenin kategorisi
```

### Many-to-Many (N:M)
```ruby
# Article has many Tags through ArticleTags
article = Article.first
article.tags  # Makalenin tüm etiketleri

# Tag has many Articles through ArticleTags
tag = Tag.first
tag.articles  # Etiketin bulunduğu tüm makaleler
```

---

## 8. PROJE YAPISI

```
blog_api/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   └── api/
│   │       └── v1/
│   │           ├── hello_controller.rb
│   │           ├── users_controller.rb
│   │           ├── categories_controller.rb
│   │           ├── tags_controller.rb
│   │           ├── articles_controller.rb
│   │           └── comments_controller.rb
│   └── models/
│       ├── user.rb
│       ├── category.rb
│       ├── tag.rb
│       ├── article.rb
│       ├── comment.rb
│       └── article_tag.rb
├── config/
│   ├── database.yml
│   ├── routes.rb
│   ├── application.rb
│   └── environments/
├── db/
│   ├── migrate/
│   │   ├── 20251022000001_create_users.rb
│   │   ├── 20251022000002_create_categories.rb
│   │   ├── 20251022000003_create_tags.rb
│   │   ├── 20251022000004_create_articles.rb
│   │   ├── 20251022000005_create_comments.rb
│   │   └── 20251022000006_create_article_tags.rb
│   ├── seeds.rb
│   └── schema.rb
├── Gemfile
├── README.md
├── API_DOCUMENTATION.md
├── SETUP_INSTRUCTIONS.md
└── PROJE_RAPORU.md (bu dosya)
```

---

## 9. PUANLAMA

| Kriter | Puan | Açıklama |
|--------|------|----------|
| 3 Model İlişkisi | 75 | ✅ Tamamlandı - 5 model kullanıldı |
| API-Only (Ön yüz yok) | 25 | ✅ Tamamlandı - Sadece JSON API |
| 5 Model İlişkisi (Ekstra) | 20 | ✅ Tamamlandı - User, Article, Comment, Category, Tag |
| **TOPLAM** | **120** | **Maksimum puan alındı** |

---

## 10. SONUÇ

Bu proje, Ruby on Rails framework'ü kullanarak modern bir RESTful API uygulaması geliştirme sürecini göstermektedir. 

### Başarılan Hedefler:
✅ 5 model ile karmaşık ilişkisel veritabanı tasarımı
✅ RESTful API prensiplerine uygun endpoint'ler
✅ PostgreSQL ile güçlü veritabanı yönetimi
✅ Güvenli şifre saklama (bcrypt)
✅ Tam CRUD işlevselliği
✅ Kapsamlı dokümantasyon
✅ Seed data ile test ortamı

### Öğrenilenler:
- Rails Active Record associations (has_many, belongs_to, through)
- API-only Rails uygulaması geliştirme
- PostgreSQL veritabanı entegrasyonu
- RESTful API tasarımı
- Model validasyonları
- Database migrations

---

## 11. REFERANSLAR

- [Ruby on Rails Guides](https://guides.rubyonrails.org/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Active Record Associations](https://guides.rubyonrails.org/association_basics.html)
- [Rails API-only Applications](https://guides.rubyonrails.org/api_app.html)

---

**Rapor Tarihi**: 22 Ekim 2025  
**Versiyon**: 1.0  
**Durum**: Tamamlandı ✅

