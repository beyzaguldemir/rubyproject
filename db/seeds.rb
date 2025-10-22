# Clear existing data
puts "Clearing existing data..."
ArticleTag.destroy_all
Comment.destroy_all
Article.destroy_all
Tag.destroy_all
Category.destroy_all
User.destroy_all

puts "Creating users..."
users = [
  User.create!(
    name: "Ahmet Yılmaz",
    email: "ahmet@example.com",
    password: "password123",
    password_confirmation: "password123"
  ),
  User.create!(
    name: "Ayşe Demir",
    email: "ayse@example.com",
    password: "password123",
    password_confirmation: "password123"
  ),
  User.create!(
    name: "Mehmet Kaya",
    email: "mehmet@example.com",
    password: "password123",
    password_confirmation: "password123"
  )
]
puts "Created #{users.count} users"

puts "Creating categories..."
categories = [
  Category.create!(
    name: "Teknoloji",
    description: "Teknoloji ile ilgili makaleler"
  ),
  Category.create!(
    name: "Yazılım",
    description: "Yazılım geliştirme ve programlama"
  ),
  Category.create!(
    name: "Web Geliştirme",
    description: "Web uygulamaları ve teknolojileri"
  ),
  Category.create!(
    name: "Veritabanı",
    description: "Veritabanı sistemleri ve yönetimi"
  )
]
puts "Created #{categories.count} categories"

puts "Creating tags..."
tags = [
  Tag.create!(name: "Ruby"),
  Tag.create!(name: "Rails"),
  Tag.create!(name: "API"),
  Tag.create!(name: "PostgreSQL"),
  Tag.create!(name: "Backend"),
  Tag.create!(name: "REST"),
  Tag.create!(name: "JSON"),
  Tag.create!(name: "MVC")
]
puts "Created #{tags.count} tags"

puts "Creating articles..."
articles = [
  Article.create!(
    title: "Ruby on Rails ile API Geliştirme",
    content: "Ruby on Rails, web uygulamaları geliştirmek için güçlü bir framework'tür. API geliştirmek için mükemmel araçlar sunar. Rails API mode ile sadece JSON döndüren endpoints oluşturabilirsiniz.",
    user: users[0],
    category: categories[1]
  ),
  Article.create!(
    title: "PostgreSQL Neden Bu Kadar Popüler?",
    content: "PostgreSQL, açık kaynak kodlu, güçlü ve güvenilir bir ilişkisel veritabanı yönetim sistemidir. ACID uyumlu işlemler, karmaşık sorgular ve JSON desteği gibi özellikler sunar.",
    user: users[1],
    category: categories[3]
  ),
  Article.create!(
    title: "RESTful API Tasarım Prensipleri",
    content: "RESTful API tasarımı, modern web uygulamalarının temel taşlarından biridir. HTTP metodları (GET, POST, PUT, DELETE) kullanarak CRUD işlemlerini gerçekleştirebilirsiniz.",
    user: users[0],
    category: categories[2]
  ),
  Article.create!(
    title: "Active Record ile Veritabanı İlişkileri",
    content: "Active Record, Rails'in ORM (Object-Relational Mapping) kütüphanesidir. belongs_to, has_many, has_one gibi association'lar ile model ilişkilerini kolayca tanımlayabilirsiniz.",
    user: users[2],
    category: categories[1]
  ),
  Article.create!(
    title: "Modern Web Geliştirme Trendleri",
    content: "2025 yılında web geliştirme dünyası hızla gelişiyor. API-first yaklaşım, microservices mimarisi ve cloud-native uygulamalar öne çıkıyor.",
    user: users[1],
    category: categories[2]
  )
]
puts "Created #{articles.count} articles"

puts "Assigning tags to articles..."
articles[0].tags << [tags[0], tags[1], tags[2], tags[4]]
articles[1].tags << [tags[3]]
articles[2].tags << [tags[2], tags[5], tags[6]]
articles[3].tags << [tags[0], tags[1], tags[7]]
articles[4].tags << [tags[2], tags[4]]
puts "Tags assigned"

puts "Creating comments..."
comments = [
  Comment.create!(
    content: "Harika bir makale! Rails API geliştirme hakkında çok şey öğrendim.",
    user: users[1],
    article: articles[0]
  ),
  Comment.create!(
    content: "PostgreSQL gerçekten çok güçlü bir veritabanı.",
    user: users[0],
    article: articles[1]
  ),
  Comment.create!(
    content: "RESTful API prensipleri her developer'ın bilmesi gereken bir konu.",
    user: users[2],
    article: articles[2]
  ),
  Comment.create!(
    content: "Active Record association'ları Rails'in en güzel özelliklerinden biri.",
    user: users[1],
    article: articles[3]
  ),
  Comment.create!(
    content: "API-first yaklaşım modern uygulamalar için çok önemli.",
    user: users[0],
    article: articles[4]
  ),
  Comment.create!(
    content: "Bu makaleyi favorilerime ekledim, teşekkürler!",
    user: users[2],
    article: articles[0]
  ),
  Comment.create!(
    content: "PostgreSQL'in JSON desteği gerçekten işe yarıyor.",
    user: users[1],
    article: articles[1]
  )
]
puts "Created #{comments.count} comments"

puts "\n✅ Seed data created successfully!"
puts "\nSummary:"
puts "- #{User.count} users"
puts "- #{Category.count} categories"
puts "- #{Tag.count} tags"
puts "- #{Article.count} articles"
puts "- #{Comment.count} comments"
puts "- #{ArticleTag.count} article-tag relationships"

