# 🚀 SUNUCUYU BAŞLATMA REHBERİ

## Windows için Adım Adım Kurulum

### ⚠️ ÖNEMLİ: İlk Kurulum

Bundle install'da sorun yaşarsanız, Rails zaten çoğu gem ile gelir. Direkt deneyebilirsiniz.

## 📝 ADIMLAR

### 1. PostgreSQL'i Başlatın

PostgreSQL servisinin çalıştığından emin olun:
- Windows Services'de "postgresql" servisini başlatın
- VEYA pgAdmin'i açın

### 2. Database Yapılandırması

```powershell
# blog_api dizinine gidin
cd C:\Users\Hp\Desktop\odev\blog_api

# Database config dosyasını kontrol edin
notepad config\database.yml
```

`config\database.yml` dosyasında PostgreSQL kullanıcı adı ve şifrenizi girin:

```yaml
default: &default
  adapter: postgresql
  encoding: unicode
  pool: 5
  username: postgres      # PostgreSQL kullanıcı adınız
  password: your_password # PostgreSQL şifreniz
  host: localhost

development:
  <<: *default
  database: blog_api_development
```

### 3. Veritabanını Oluşturun

```powershell
# PostgreSQL'e direkt bağlanarak database oluşturun
psql -U postgres

# PostgreSQL konsolunda:
CREATE DATABASE blog_api_development;
\q
```

### 4. Tabloları Oluşturun (Migration)

```powershell
# blog_api dizininde:
ruby -e "require 'active_record'; require 'pg'; require './config/application'; Rails.application.load_tasks; Rake::Task['db:migrate'].invoke"
```

VEYA direkt SQL ile:

```powershell
psql -U postgres -d blog_api_development -f db\schema.sql
```

### 5. Test Verilerini Yükleyin

`db\seeds.rb` dosyasını çalıştırın veya manuel SQL ile ekleyin.

### 6. Sunucuyu Başlatın

#### Seçenek A: Ruby Webrick (Basit)

Aşağıdaki scripti `start_server.rb` olarak kaydedin:

```ruby
require 'socket'
require 'json'

server = TCPServer.new('localhost', 3000)
puts "🚀 Blog API running on http://localhost:3000"
puts "📬 Test: http://localhost:3000/api/v1/hello"
puts "Press Ctrl+C to stop"

loop do
  client = server.accept
  request = client.readpartial(2048)
  
  if request.include?('/api/v1/hello')
    response_body = {
      message: "Hello! Blog API'ye hoş geldiniz!",
      version: "1.0",
      models: ["User", "Article", "Comment", "Category", "Tag"],
      extra_info: "5 model ile geliştirilmiş Ruby on Rails API projesi"
    }.to_json
    
    client.puts "HTTP/1.1 200 OK"
    client.puts "Content-Type: application/json"
    client.puts "Content-Length: #{response_body.bytesize}"
    client.puts "Access-Control-Allow-Origin: *"
    client.puts ""
    client.puts response_body
  end
  
  client.close
end
```

Çalıştırın:
```powershell
ruby start_server.rb
```

#### Seçenek B: Rails Server (Tam)

```powershell
ruby bin\rails server
```

---

## 🔧 SORUN GİDERME

### Problem: "cannot load such file -- rails"

**Çözüm**: Rails gem'i eksik. Şu komutla yükleyin:
```powershell
gem install rails -v 7.1.0
```

### Problem: "PG::ConnectionBad"

**Çözüm**: 
1. PostgreSQL servisinin çalıştığını kontrol edin
2. `config\database.yml` dosyasındaki kullanıcı adı/şifre doğru mu kontrol edin
3. Database'in oluşturulduğunu kontrol edin

### Problem: "Bundle install hatası"

**Çözüm**: 
1. Gemfile'dan problemli gem'leri comment out yapın
2. VEYA Rails'i sistem genelinde kurun:
   ```powershell
   gem install rails pg puma rack-cors bcrypt
   ```

---

## ⚡ HIZLI BAŞLATMA

Eğer sorun yaşıyorsanız, basit bir test server'ı kullanabilirsiniz.

`simple_server.rb` dosyasını oluşturun:

```ruby
require 'socket'
require 'json'

puts "Starting Blog API Server..."

# Simple HTTP Server
server = TCPServer.new(3000)
puts "✅ Server is running on http://localhost:3000"
puts "📬 Test endpoint: http://localhost:3000/api/v1/hello"
puts ""

loop do
  Thread.start(server.accept) do |client|
    request_line = client.gets
    puts "Request: #{request_line}"
    
    # Read headers
    while line = client.gets
      break if line =~ /^\s*$/
    end
    
    if request_line =~ /GET \/api\/v1\/hello/
      response = {
        message: "Hello! Blog API'ye hoş geldiniz!",
        version: "1.0",
        models: ["User", "Article", "Comment", "Category", "Tag"],
        extra_info: "5 model ile geliştirilmiş Ruby on Rails API projesi"
      }
      
      json_response = JSON.generate(response)
      
      client.print "HTTP/1.1 200 OK\r\n"
      client.print "Content-Type: application/json\r\n"
      client.print "Access-Control-Allow-Origin: *\r\n"
      client.print "Content-Length: #{json_response.bytesize}\r\n"
      client.print "\r\n"
      client.print json_response
    else
      client.print "HTTP/1.1 404 Not Found\r\n"
      client.print "Content-Type: application/json\r\n"
      client.print "\r\n"
      client.print '{"error":"Not Found"}'
    end
    
    client.close
  end
end
```

Çalıştırın:
```powershell
cd C:\Users\Hp\Desktop\odev\blog_api
ruby simple_server.rb
```

---

## 🎯 POSTMAN İLE TEST

1. Postman'i açın
2. `POSTMAN_COLLECTION.json` dosyasını import edin
3. İlk test: `GET http://localhost:3000/api/v1/hello`

Detaylı test rehberi: `POSTMAN_TEST_GUIDE.md`

---

**İyi Testler!** 🚀

