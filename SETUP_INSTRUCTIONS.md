# Blog API - Kurulum Talimatları

## Ön Gereksinimler

1. **Ruby** - 3.4.0 veya üzeri
2. **PostgreSQL** - 12 veya üzeri
3. **Bundler** - Ruby gem yöneticisi

## Adım Adım Kurulum

### 1. Ruby Kurulumu Kontrolü

```bash
ruby --version
```

Eğer Ruby kurulu değilse, [ruby-lang.org](https://www.ruby-lang.org/) adresinden indirin.

### 2. PostgreSQL Kurulumu ve Yapılandırması

PostgreSQL'in kurulu ve çalışır durumda olduğundan emin olun:

```bash
# Windows için PostgreSQL servisini başlatın
# Veya pgAdmin kullanarak kontrol edin
```

### 3. Projeyi Klonlayın

```bash
git clone <your-repository-url>
cd blog_api
```

### 4. Veritabanı Yapılandırması

`config/database.yml.example` dosyasını `config/database.yml` olarak kopyalayın:

```bash
# Windows PowerShell
Copy-Item config/database.yml.example config/database.yml
```

`config/database.yml` dosyasını düzenleyin ve PostgreSQL kullanıcı adı ve şifrenizi girin:

```yaml
default: &default
  adapter: postgresql
  encoding: unicode
  pool: 5
  username: postgres      # PostgreSQL kullanıcı adınız
  password: your_password # PostgreSQL şifreniz
  host: localhost
```

### 5. Gem'leri Yükleyin

```bash
gem install bundler
bundle install
```

### 6. Veritabanını Oluşturun

```bash
# Windows için Rails komutları
ruby bin/rails db:create
ruby bin/rails db:migrate
ruby bin/rails db:seed
```

Veya manuel olarak:

```bash
# PostgreSQL'e bağlanın
psql -U postgres

# Veritabanlarını oluşturun
CREATE DATABASE blog_api_development;
CREATE DATABASE blog_api_test;

# Çıkış
\q
```

Sonra migration'ları çalıştırın:

```bash
ruby bin/rails db:migrate
ruby bin/rails db:seed
```

### 7. Sunucuyu Başlatın

```bash
ruby bin/rails server
# veya kısaca
ruby bin/rails s
```

Uygulama şimdi `http://localhost:3000` adresinde çalışıyor olmalı.

## Test Etme

### Hello Endpoint Test

```bash
curl http://localhost:3000/api/v1/hello
```

Beklenen çıktı:
```json
{
  "message": "Hello! Blog API'ye hoş geldiniz!",
  "version": "1.0",
  "models": ["User", "Article", "Comment", "Category", "Tag"],
  "extra_info": "5 model ile geliştirilmiş Ruby on Rails API projesi"
}
```

### Tüm Kullanıcıları Listele

```bash
curl http://localhost:3000/api/v1/users
```

### Tüm Makaleleri Listele

```bash
curl http://localhost:3000/api/v1/articles
```

## Sorun Giderme

### PostgreSQL Bağlantı Hatası

Eğer veritabanına bağlanamıyorsanız:

1. PostgreSQL servisinin çalıştığından emin olun
2. `config/database.yml` dosyasındaki kullanıcı adı ve şifrenin doğru olduğunu kontrol edin
3. PostgreSQL'in 5432 portunda dinlediğini kontrol edin

### Bundle Install Hatası

Eğer gem yüklemede sorun yaşıyorsanız:

```bash
# Gem cache'i temizleyin
gem cleanup
bundle clean --force

# Tekrar deneyin
bundle install
```

### Migration Hatası

Eğer migration hatası alıyorsanız:

```bash
# Veritabanını sıfırlayın
ruby bin/rails db:reset

# Veya adım adım
ruby bin/rails db:drop
ruby bin/rails db:create
ruby bin/rails db:migrate
ruby bin/rails db:seed
```

## Geliştirme Modunda Çalıştırma

```bash
# Sunucuyu başlat
ruby bin/rails server

# Veya başka bir portta çalıştır
ruby bin/rails server -p 3001
```

## Test Verileri

Seed dosyası aşağıdaki test verilerini oluşturur:

- **3 Kullanıcı** (Ahmet, Ayşe, Mehmet)
- **4 Kategori** (Teknoloji, Yazılım, Web Geliştirme, Veritabanı)
- **8 Tag** (Ruby, Rails, API, PostgreSQL, vb.)
- **5 Makale** (Farklı konularda)
- **7 Yorum** (Makalelere yapılmış)

### Test Kullanıcı Bilgileri

Tüm kullanıcılar için şifre: `password123`

- ahmet@example.com
- ayse@example.com
- mehmet@example.com

## Başarılı Kurulum Kontrolü

Kurulumun başarılı olduğunu kontrol etmek için:

```bash
# Rails console'u açın
ruby bin/rails console

# Verileri kontrol edin
User.count     # => 3
Category.count # => 4
Tag.count      # => 8
Article.count  # => 5
Comment.count  # => 7
```

Tüm sayılar doğruysa kurulum başarılı! 🎉

