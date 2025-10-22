# 🚀 HIZLI BAŞLANGIÇ KILAVUZU

## 📋 Ön Gereksinimler

- ✅ Ruby 3.4.0+
- ✅ PostgreSQL 12+
- ✅ Bundler gem

## ⚡ 5 Adımda Kurulum

### 1️⃣ Bağımlılıkları Yükleyin

```bash
gem install bundler
bundle install
```

### 2️⃣ Veritabanı Yapılandırması

```bash
# Database config dosyasını oluşturun
copy config\database.yml.example config\database.yml

# Dosyayı düzenleyin ve PostgreSQL kullanıcı adı/şifrenizi girin
```

### 3️⃣ Veritabanını Hazırlayın

```bash
ruby bin\rails db:create
ruby bin\rails db:migrate
ruby bin\rails db:seed
```

### 4️⃣ Sunucuyu Başlatın

```bash
ruby bin\rails server
```

### 5️⃣ Test Edin

Tarayıcınızda veya curl ile:
```bash
curl http://localhost:3000/api/v1/hello
```

## 🎯 Başarı!

Eğer JSON response aldıysanız, API çalışıyor! 🎉

## 📚 Sonraki Adımlar

1. **API Dokümantasyonu**: `API_DOCUMENTATION.md` dosyasını okuyun
2. **Model İlişkileri**: `PROJE_RAPORU.md` dosyasındaki diyagramları inceleyin
3. **Test Verileri**: Seed data ile oluşturulan verileri API üzerinden görüntüleyin

## 🔗 Faydalı Linkler

- API Base URL: `http://localhost:3000/api/v1`
- Hello Endpoint: `http://localhost:3000/api/v1/hello`
- Users: `http://localhost:3000/api/v1/users`
- Articles: `http://localhost:3000/api/v1/articles`
- Categories: `http://localhost:3000/api/v1/categories`
- Tags: `http://localhost:3000/api/v1/tags`
- Comments: `http://localhost:3000/api/v1/comments`

## 🧪 Test Kullanıcıları

Tüm kullanıcılar için şifre: `password123`

- ahmet@example.com
- ayse@example.com
- mehmet@example.com

## 📊 Seed Data İstatistikleri

- 👥 3 Kullanıcı
- 📁 4 Kategori
- 🏷️ 8 Etiket
- 📝 5 Makale
- 💬 7 Yorum

## ❓ Sorun mu yaşıyorsunuz?

Detaylı kurulum talimatları için `SETUP_INSTRUCTIONS.md` dosyasına bakın.

