# 📬 POSTMAN İLE MANUAL TEST REHBERİ

## 🎯 Server'ın Çalıştığından Emin Olun

Server: **http://localhost:3001**

Terminal'de çalışıyor mu kontrol edin. Yoksa:
```powershell
cd blog_api
ruby full_api_server.rb
```

---

## 1️⃣ GET İSTEKLERİ (Veri Okuma)

### Test 1: Tüm Kullanıcıları Getir

**Postman'de:**

1. **New Request** → **GET** seçin
2. **URL**: `http://localhost:3001/api/v1/users`
3. **Send** butonuna tıklayın

**Beklenen Response:**
```json
[
  {
    "id": 1,
    "name": "Ahmet Yılmaz",
    "email": "ahmet@example.com",
    "created_at": "2025-10-22...",
    "updated_at": "2025-10-22..."
  },
  {
    "id": 2,
    "name": "Ayşe Demir",
    "email": "ayse@example.com",
    ...
  },
  ...
]
```

**Status**: ✅ 200 OK

---

### Test 2: Tek Kullanıcı Getir (ID ile)

1. **GET** metodu seçin
2. **URL**: `http://localhost:3001/api/v1/users/1`
3. **Send**

**Response**: Kullanıcı + makaleleri + yorumları

---

### Test 3: Tüm Makaleleri Getir (İlişkilerle)

1. **GET** metodu seçin
2. **URL**: `http://localhost:3001/api/v1/articles`
3. **Send**

**Response**: Her makalede:
- user bilgisi (belongs_to)
- category bilgisi (belongs_to)
- tags listesi (has_many through)

---

### Test 4: Tek Makale Getir (Yorumlarla)

1. **GET** metodu seçin
2. **URL**: `http://localhost:3001/api/v1/articles/1`
3. **Send**

**Response**: Makale + user + category + tags + comments

---

## 2️⃣ POST İSTEKLERİ (Yeni Veri Oluşturma)

### Test 5: Yeni Kullanıcı Oluştur

**Postman'de:**

1. **New Request** → **POST** seçin
2. **URL**: `http://localhost:3001/api/v1/users`
3. **Headers** sekmesine gidin:
   - Key: `Content-Type`
   - Value: `application/json`
4. **Body** sekmesine gidin
5. **raw** seçin ve **JSON** formatını seçin
6. Aşağıdaki JSON'u yapıştırın:

```json
{
  "user": {
    "name": "Test Kullanıcı",
    "email": "test@example.com"
  }
}
```

7. **Send** butonuna tıklayın

**Beklenen Response:**
```json
{
  "id": 4,
  "name": "Test Kullanıcı",
  "email": "test@example.com",
  "created_at": "2025-10-22...",
  "updated_at": "2025-10-22..."
}
```

**Status**: ✅ 201 Created

---

### Test 6: Yeni Kategori Oluştur

1. **POST** metodu
2. **URL**: `http://localhost:3001/api/v1/categories`
3. **Headers**: `Content-Type: application/json`
4. **Body** → **raw** → **JSON**:

```json
{
  "category": {
    "name": "Mobil Uygulama",
    "description": "Mobil uygulama geliştirme"
  }
}
```

5. **Send**

**Status**: ✅ 201 Created

---

### Test 7: Yeni Tag Oluştur

1. **POST** metodu
2. **URL**: `http://localhost:3001/api/v1/tags`
3. **Headers**: `Content-Type: application/json`
4. **Body** → **raw** → **JSON**:

```json
{
  "tag": {
    "name": "Docker"
  }
}
```

5. **Send**

**Status**: ✅ 201 Created

---

### Test 8: Yeni Makale Oluştur (Etiketlerle)

1. **POST** metodu
2. **URL**: `http://localhost:3001/api/v1/articles`
3. **Headers**: `Content-Type: application/json`
4. **Body** → **raw** → **JSON**:

```json
{
  "article": {
    "title": "Postman ile API Testi",
    "content": "Bu makale Postman kullanılarak oluşturuldu. API testleri çok önemlidir ve Postman bu işi kolaylaştırır.",
    "user_id": 1,
    "category_id": 2,
    "tag_ids": [1, 2, 3]
  }
}
```

5. **Send**

**Not**: `tag_ids` ile many-to-many ilişkisini test ediyoruz!

---

### Test 9: Makaleye Yorum Ekle

1. **POST** metodu
2. **URL**: `http://localhost:3001/api/v1/comments`
3. **Headers**: `Content-Type: application/json`
4. **Body** → **raw** → **JSON**:

```json
{
  "comment": {
    "content": "Harika bir makale! Postman'den test ediyorum 🚀",
    "user_id": 2,
    "article_id": 1
  }
}
```

5. **Send**

**Status**: ✅ 201 Created

---

## 3️⃣ PUT İSTEKLERİ (Veri Güncelleme)

### Test 10: Kullanıcı Güncelle

**Postman'de:**

1. **New Request** → **PUT** seçin
2. **URL**: `http://localhost:3001/api/v1/users/1`
3. **Headers**: `Content-Type: application/json`
4. **Body** → **raw** → **JSON**:

```json
{
  "user": {
    "name": "Ahmet Yılmaz - Güncellendi"
  }
}
```

5. **Send**

**Beklenen Response:**
```json
{
  "id": 1,
  "name": "Ahmet Yılmaz - Güncellendi",
  "email": "ahmet@example.com",
  ...
}
```

**Status**: ✅ 200 OK

---

### Test 11: Makale Güncelle (Etiketleri Değiştir)

1. **PUT** metodu
2. **URL**: `http://localhost:3001/api/v1/articles/1`
3. **Headers**: `Content-Type: application/json`
4. **Body** → **raw** → **JSON**:

```json
{
  "article": {
    "title": "Ruby on Rails ile API Geliştirme - Güncel",
    "tag_ids": [1, 2, 3, 5]
  }
}
```

5. **Send**

**Not**: Sadece güncellemek istediğiniz alanları gönderin!

---

## 4️⃣ DELETE İSTEKLERİ (Veri Silme)

### Test 12: Kullanıcı Sil

**Postman'de:**

1. **New Request** → **DELETE** seçin
2. **URL**: `http://localhost:3001/api/v1/users/4`
3. **Send**

**Beklenen Response:** Boş (body yok)

**Status**: ✅ 204 No Content

**Doğrulama için**:
- GET `http://localhost:3001/api/v1/users` ile kontrol edin
- ID 4 artık listede olmamalı

---

### Test 13: Makale Sil

1. **DELETE** metodu
2. **URL**: `http://localhost:3001/api/v1/articles/5`
3. **Send**

**Status**: ✅ 204 No Content

**Not**: Makale silindiğinde:
- İlişkili article_tags kayıtları da silinir
- İlişkili comments'ler de silinir (cascade delete)

---

## 🔄 KOMPLE TEST SENARYOSU

### Senaryo: Blog Yazısı Yaratma ve Yönetme

#### 1. Yeni Kullanıcı Oluştur
```
POST /api/v1/users
Body: {"user": {"name": "Zeynep Kaya", "email": "zeynep@test.com"}}
```
**Response'da id'yi not alın!** → Örnek: id = 5

---

#### 2. Yeni Kategori Oluştur
```
POST /api/v1/categories
Body: {"category": {"name": "DevOps", "description": "DevOps practices"}}
```
**Response'da id'yi not alın!** → Örnek: id = 5

---

#### 3. Yeni Tag Oluştur
```
POST /api/v1/tags
Body: {"tag": {"name": "Kubernetes"}}
```
**Response'da id'yi not alın!** → Örnek: id = 9

---

#### 4. Makale Oluştur (Yukarıdaki user, category ve tag ile)
```
POST /api/v1/articles
Body: {
  "article": {
    "title": "Kubernetes ile Container Orchestration",
    "content": "Kubernetes modern uygulamalar için vazgeçilmez...",
    "user_id": 5,
    "category_id": 5,
    "tag_ids": [9, 5]
  }
}
```
**Response'da article id'yi not alın!** → Örnek: id = 6

---

#### 5. Makaleyi Görüntüle (İlişkilerle)
```
GET /api/v1/articles/6
```
**Göreceksiniz:**
- user: Zeynep Kaya
- category: DevOps
- tags: [Kubernetes, Backend]
- comments: [] (henüz yorum yok)

---

#### 6. Makaleye Yorum Ekle
```
POST /api/v1/comments
Body: {
  "comment": {
    "content": "Kubernetes hakkında çok faydalı bilgiler!",
    "user_id": 1,
    "article_id": 6
  }
}
```

---

#### 7. Makaleyi Tekrar Görüntüle (Yorumlarla)
```
GET /api/v1/articles/6
```
**Şimdi göreceksiniz:**
- comments: [{content: "Kubernetes hakkında...", user: {name: "Ahmet Yılmaz"}}]

---

#### 8. Makale Başlığını Güncelle
```
PUT /api/v1/articles/6
Body: {
  "article": {
    "title": "Kubernetes ile Container Orchestration - Detaylı Rehber"
  }
}
```

---

#### 9. Kullanıcının Tüm Makalelerini Gör
```
GET /api/v1/users/5
```
**Response'da:**
- articles: [{id: 6, title: "Kubernetes..."}]

---

#### 10. Makaleyi Sil
```
DELETE /api/v1/articles/6
```

---

#### 11. Doğrula - Makale Gitmiş mi?
```
GET /api/v1/articles/6
```
**Beklenen:** 404 Not Found

---

## 📊 MODEL İLİŞKİLERİNİ TEST ETME

### belongs_to İlişkisi (Article → User)
```
GET /api/v1/articles/1
```
Response'da `user` objesi olmalı

### has_many İlişkisi (User → Articles)
```
GET /api/v1/users/1
```
Response'da `articles` array'i olmalı

### has_many :through (Article → Tags)
```
GET /api/v1/articles/1
```
Response'da `tags` array'i olmalı

### Many-to-Many Oluşturma
```
POST /api/v1/articles
Body: {"article": {..., "tag_ids": [1, 2, 3]}}
```
3 farklı tag ilişkilendirilir

---

## ⚠️ HATA DURUMLARINI TEST ETME

### 404 Not Found
```
GET /api/v1/users/999
```
**Response**: `{"error": "User not found"}`

### 400 Bad Request (Geçersiz JSON)
```
POST /api/v1/users
Body: {invalid json}
```
**Response**: `{"error": "Invalid JSON"}`

### Olmayan Endpoint
```
GET /api/v1/invalid
```
**Response**: `{"error": "Not Found", "path": "/api/v1/invalid"}`

---

## 💡 POSTMAN İPUÇLARI

### 1. Collection Oluşturun
- Sol panel → **Collections**
- **New Collection** → "Blog API Tests"
- Her testi collection'a kaydedin

### 2. Environment Variables
- **Environments** → **New Environment**
- Variable: `base_url` = `http://localhost:3001/api/v1`
- Request URL'de: `{{base_url}}/users`

### 3. Tests Yazın
**Tests** sekmesinde:
```javascript
pm.test("Status code is 200", function () {
    pm.response.to.have.status(200);
});

pm.test("Response has id", function () {
    var jsonData = pm.response.json();
    pm.expect(jsonData).to.have.property('id');
});
```

### 4. Request'leri Kaydedin
Her başarılı test için **Save** edin:
- İsim: "GET Users"
- Collection: "Blog API Tests"

### 5. Collection Runner
- Collection → **Run**
- Tüm testleri otomatik çalıştırır

---

## ✅ TEST CHECKLİSTİ

- [ ] GET /api/v1/hello
- [ ] GET /api/v1/users
- [ ] GET /api/v1/users/1
- [ ] POST /api/v1/users (yeni kullanıcı)
- [ ] PUT /api/v1/users/1 (güncelle)
- [ ] DELETE /api/v1/users/4 (sil)
- [ ] GET /api/v1/categories
- [ ] POST /api/v1/categories
- [ ] GET /api/v1/tags
- [ ] POST /api/v1/tags
- [ ] GET /api/v1/articles (ilişkilerle)
- [ ] GET /api/v1/articles/1 (yorumlarla)
- [ ] POST /api/v1/articles (etiketlerle)
- [ ] PUT /api/v1/articles/1
- [ ] DELETE /api/v1/articles/5
- [ ] GET /api/v1/comments
- [ ] POST /api/v1/comments

---

## 🎯 BAŞARILI TEST ÖRNEĞİ

**Request:**
```
POST http://localhost:3001/api/v1/articles
Content-Type: application/json

{
  "article": {
    "title": "Test Makalesi",
    "content": "Postman testi için oluşturuldu",
    "user_id": 1,
    "category_id": 1,
    "tag_ids": [1, 2]
  }
}
```

**Response (201 Created):**
```json
{
  "id": 6,
  "title": "Test Makalesi",
  "content": "Postman testi için oluşturuldu",
  "user_id": 1,
  "category_id": 1,
  "created_at": "2025-10-22 12:30:00 +0300",
  "updated_at": "2025-10-22 12:30:00 +0300"
}
```

**Doğrulama:**
```
GET http://localhost:3001/api/v1/articles/6
```
Response'da tags array'inde 2 tag olmalı!

---

**İyi testler! 🚀**

Sorularınız varsa `POSTMAN_TEST_GUIDE.md` dosyasına da bakabilirsiniz.

