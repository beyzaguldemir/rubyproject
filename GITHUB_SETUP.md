# GitHub'a Yükleme Talimatları

## 1. GitHub Repository Oluşturma

1. [GitHub](https://github.com) sitesine gidin
2. Sağ üst köşede "+" işaretine tıklayın
3. "New repository" seçeneğini seçin
4. Repository bilgilerini girin:
   - **Repository name**: `blog-api-rails` (veya istediğiniz bir isim)
   - **Description**: "Ruby on Rails Blog API with 5 Models - PostgreSQL"
   - **Public** veya **Private** seçin
   - **NOT**: "Initialize with README" seçeneğini **seçmeyin**
5. "Create repository" butonuna tıklayın

## 2. Git Yapılandırması

### İlk Kurulum (Eğer daha önce yapmadıysanız)

```bash
git config --global user.name "Adınız Soyadınız"
git config --global user.email "email@example.com"
```

## 3. Projeyi Git'e Ekleyin

Blog API dizinine gidin ve aşağıdaki komutları çalıştırın:

```bash
# Blog API dizinine gidin
cd blog_api

# Git repository'sini başlatın
git init

# Tüm dosyaları staging area'ya ekleyin
git add .

# İlk commit'i oluşturun
git commit -m "Initial commit: Blog API with 5 models (User, Article, Comment, Category, Tag)"

# Main branch olarak ayarlayın (opsiyonel, Git versiyonunuza göre)
git branch -M main

# GitHub repository'nizi remote olarak ekleyin
# NOT: <YOUR-USERNAME> kısmını GitHub kullanıcı adınızla değiştirin
git remote add origin https://github.com/<YOUR-USERNAME>/blog-api-rails.git

# Kodu GitHub'a gönderin
git push -u origin main
```

## 4. PowerShell için Alternatif Komutlar

Windows PowerShell kullanıyorsanız:

```powershell
# Blog API dizinine gidin
Set-Location blog_api

# Git repository'sini başlatın
git init

# Tüm dosyaları ekleyin
git add .

# İlk commit
git commit -m "Initial commit: Blog API with 5 models"

# Main branch
git branch -M main

# Remote ekleyin (kullanıcı adınızı değiştirin)
git remote add origin https://github.com/KULLANICI-ADINIZ/blog-api-rails.git

# Push edin
git push -u origin main
```

## 5. GitHub Repository URL'si

Projenizi GitHub'a yükledikten sonra:

1. Repository URL'nizi alın (örnek: `https://github.com/kullaniciadi/blog-api-rails`)
2. Bu URL'i `README.md` ve `PROJE_RAPORU.md` dosyalarındaki GitHub linki kısmına ekleyin
3. Değişiklikleri commit edin ve push edin:

```bash
git add README.md PROJE_RAPORU.md
git commit -m "Update GitHub repository link"
git push
```

## 6. .gitignore Kontrolü

Projenizde zaten bir `.gitignore` dosyası var. Hassas bilgilerin GitHub'a yüklenmediğinden emin olun:

- ✅ `config/database.yml` - ignore edilmiş (kişisel veritabanı bilgileri)
- ✅ `log/*` - ignore edilmiş
- ✅ `tmp/*` - ignore edilmiş

## 7. README Güncelleme

GitHub'a yükledikten sonra, README.md dosyasındaki `<your-repo-url>` kısmını gerçek repository URL'niz ile değiştirin.

## 8. Ödev Teslimi

Ödev için aşağıdaki bilgileri gönderin:

1. **GitHub Repository Linki**: `https://github.com/KULLANICI-ADINIZ/blog-api-rails`
2. **Rapor**: `PROJE_RAPORU.md` dosyası repository'de mevcut
3. **API Dokümantasyonu**: `API_DOCUMENTATION.md` dosyası repository'de mevcut
4. **Kurulum Talimatları**: `SETUP_INSTRUCTIONS.md` dosyası repository'de mevcut

## 9. Örnek Repository Yapısı

GitHub'da repository'niz şu şekilde görünmelidir:

```
blog-api-rails/
├── .gitignore
├── README.md
├── PROJE_RAPORU.md
├── API_DOCUMENTATION.md
├── SETUP_INSTRUCTIONS.md
├── Gemfile
├── Rakefile
├── config.ru
├── app/
├── config/
├── db/
└── bin/
```

## 10. Sorun Giderme

### "Permission denied" hatası alıyorsanız:

1. SSH key oluşturun ve GitHub'a ekleyin, VEYA
2. HTTPS kullanın ve kullanıcı adı/şifre girin

### "Remote already exists" hatası:

```bash
git remote remove origin
git remote add origin https://github.com/KULLANICI-ADINIZ/blog-api-rails.git
```

### Branch adı main yerine master ise:

```bash
git branch -M main
```

---

## ✅ Tamamlandı!

Projeniz artık GitHub'da! Repository linkinizi ödev olarak gönderebilirsiniz.

**Son Tarih**: 22 Ekim 2025 - 23:59

