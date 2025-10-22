require 'socket'
require 'json'
require 'time'

# In-Memory Database
class Database
  attr_accessor :users, :categories, :tags, :articles, :comments, :article_tags
  
  def initialize
    @users = []
    @categories = []
    @tags = []
    @articles = []
    @comments = []
    @article_tags = []
    @next_ids = {
      users: 1,
      categories: 1,
      tags: 1,
      articles: 1,
      comments: 1,
      article_tags: 1
    }
    seed_data
  end
  
  def next_id(table)
    id = @next_ids[table]
    @next_ids[table] += 1
    id
  end
  
  def seed_data
    # Users
    @users << {id: next_id(:users), name: "Ahmet Yılmaz", email: "ahmet@example.com", created_at: Time.now, updated_at: Time.now}
    @users << {id: next_id(:users), name: "Ayşe Demir", email: "ayse@example.com", created_at: Time.now, updated_at: Time.now}
    @users << {id: next_id(:users), name: "Mehmet Kaya", email: "mehmet@example.com", created_at: Time.now, updated_at: Time.now}
    @users << {id: next_id(:users), name: "Fatma Özkan", email: "fatma@example.com", created_at: Time.now, updated_at: Time.now}
    @users << {id: next_id(:users), name: "Ali Çelik", email: "ali@example.com", created_at: Time.now, updated_at: Time.now}
    
    # Categories
    @categories << {id: next_id(:categories), name: "Teknoloji", description: "Teknoloji ile ilgili makaleler", created_at: Time.now, updated_at: Time.now}
    @categories << {id: next_id(:categories), name: "Yazılım", description: "Yazılım geliştirme ve programlama", created_at: Time.now, updated_at: Time.now}
    @categories << {id: next_id(:categories), name: "Web Geliştirme", description: "Web uygulamaları ve teknolojileri", created_at: Time.now, updated_at: Time.now}
    @categories << {id: next_id(:categories), name: "Veritabanı", description: "Veritabanı sistemleri ve yönetimi", created_at: Time.now, updated_at: Time.now}
    
    # Tags
    @tags << {id: next_id(:tags), name: "Ruby", created_at: Time.now, updated_at: Time.now}
    @tags << {id: next_id(:tags), name: "Rails", created_at: Time.now, updated_at: Time.now}
    @tags << {id: next_id(:tags), name: "API", created_at: Time.now, updated_at: Time.now}
    @tags << {id: next_id(:tags), name: "PostgreSQL", created_at: Time.now, updated_at: Time.now}
    @tags << {id: next_id(:tags), name: "Backend", created_at: Time.now, updated_at: Time.now}
    @tags << {id: next_id(:tags), name: "REST", created_at: Time.now, updated_at: Time.now}
    @tags << {id: next_id(:tags), name: "JSON", created_at: Time.now, updated_at: Time.now}
    @tags << {id: next_id(:tags), name: "MVC", created_at: Time.now, updated_at: Time.now}
    
    # Articles
    @articles << {id: next_id(:articles), title: "Ruby on Rails ile API Geliştirme", content: "Ruby on Rails, web uygulamaları geliştirmek için güçlü bir framework'tür.", user_id: 1, category_id: 2, created_at: Time.now, updated_at: Time.now}
    @articles << {id: next_id(:articles), title: "PostgreSQL Neden Bu Kadar Popüler?", content: "PostgreSQL, açık kaynak kodlu, güçlü ve güvenilir bir veritabanı sistemidir.", user_id: 2, category_id: 4, created_at: Time.now, updated_at: Time.now}
    @articles << {id: next_id(:articles), title: "RESTful API Tasarım Prensipleri", content: "RESTful API tasarımı, modern web uygulamalarının temel taşlarından biridir.", user_id: 1, category_id: 3, created_at: Time.now, updated_at: Time.now}
    @articles << {id: next_id(:articles), title: "Active Record ile Veritabanı İlişkileri", content: "Active Record, Rails'in ORM kütüphanesidir.", user_id: 3, category_id: 2, created_at: Time.now, updated_at: Time.now}
    @articles << {id: next_id(:articles), title: "Modern Web Geliştirme Trendleri", content: "2025 yılında web geliştirme dünyası hızla gelişiyor.", user_id: 2, category_id: 3, created_at: Time.now, updated_at: Time.now}
    
    # Article Tags
    @article_tags << {id: next_id(:article_tags), article_id: 1, tag_id: 1, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 1, tag_id: 2, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 1, tag_id: 3, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 1, tag_id: 5, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 2, tag_id: 4, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 3, tag_id: 3, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 3, tag_id: 6, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 3, tag_id: 7, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 4, tag_id: 1, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 4, tag_id: 2, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 4, tag_id: 8, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 5, tag_id: 3, created_at: Time.now, updated_at: Time.now}
    @article_tags << {id: next_id(:article_tags), article_id: 5, tag_id: 5, created_at: Time.now, updated_at: Time.now}
    
    # Comments
    @comments << {id: next_id(:comments), content: "Harika bir makale! Rails API geliştirme hakkında çok şey öğrendim.", user_id: 2, article_id: 1, created_at: Time.now, updated_at: Time.now}
    @comments << {id: next_id(:comments), content: "PostgreSQL gerçekten çok güçlü bir veritabanı.", user_id: 1, article_id: 2, created_at: Time.now, updated_at: Time.now}
    @comments << {id: next_id(:comments), content: "RESTful API prensipleri her developer'ın bilmesi gereken bir konu.", user_id: 3, article_id: 3, created_at: Time.now, updated_at: Time.now}
    @comments << {id: next_id(:comments), content: "Active Record association'ları Rails'in en güzel özelliklerinden biri.", user_id: 2, article_id: 4, created_at: Time.now, updated_at: Time.now}
    @comments << {id: next_id(:comments), content: "API-first yaklaşım modern uygulamalar için çok önemli.", user_id: 1, article_id: 5, created_at: Time.now, updated_at: Time.now}
    @comments << {id: next_id(:comments), content: "Bu makaleyi favorilerime ekledim, teşekkürler!", user_id: 3, article_id: 1, created_at: Time.now, updated_at: Time.now}
    @comments << {id: next_id(:comments), content: "PostgreSQL'in JSON desteği gerçekten işe yarıyor.", user_id: 2, article_id: 2, created_at: Time.now, updated_at: Time.now}
  end
  
  def find(table, id)
    send(table).find { |item| item[:id] == id.to_i }
  end
  
  def find_by(table, conditions)
    send(table).find { |item| conditions.all? { |k, v| item[k] == v } }
  end
  
  def where(table, conditions)
    send(table).select { |item| conditions.all? { |k, v| item[k] == v } }
  end
end

# API Server
class BlogAPIServer
  def initialize(port = 3000)
    @port = port
    @db = Database.new
    @server = TCPServer.new(port)
  end
  
  def start
    puts "="*80
    puts "🚀 BLOG API - FULL SERVER (In-Memory Database)"
    puts "="*80
    puts ""
    puts "✅ Server running on http://localhost:#{@port}"
    puts ""
    puts "📚 Available endpoints:"
    puts "  GET    /api/v1/hello"
    puts "  GET    /api/v1/users"
    puts "  GET    /api/v1/users/:id"
    puts "  POST   /api/v1/users"
    puts "  PUT    /api/v1/users/:id"
    puts "  DELETE /api/v1/users/:id"
    puts "  GET    /api/v1/categories"
    puts "  GET    /api/v1/categories/:id"
    puts "  POST   /api/v1/categories"
    puts "  GET    /api/v1/tags"
    puts "  GET    /api/v1/tags/:id"
    puts "  POST   /api/v1/tags"
    puts "  GET    /api/v1/articles"
    puts "  GET    /api/v1/articles/:id"
    puts "  POST   /api/v1/articles"
    puts "  PUT    /api/v1/articles/:id"
    puts "  DELETE /api/v1/articles/:id"
    puts "  GET    /api/v1/comments"
    puts "  GET    /api/v1/comments/:id"
    puts "  POST   /api/v1/comments"
    puts ""
    puts "📬 Test with Postman or curl"
    puts "Press Ctrl+C to stop"
    puts "="*80
    puts ""
    
    loop do
      Thread.start(@server.accept) do |client|
        handle_request(client)
      end
    end
  end
  
  def handle_request(client)
    begin
      request_line = client.gets
      return unless request_line
      
      # Read headers
      headers = {}
      content_length = 0
      while (line = client.gets) && (line.chomp != "")
        header_parts = line.split(": ", 2)
        if header_parts.length == 2
          key = header_parts[0]
          value = header_parts[1].chomp
          headers[key] = value
          content_length = value.to_i if key == "Content-Length"
        end
      end
      
      # Read body if present
      body = nil
      if content_length > 0
        body = client.read(content_length)
      end
      
      # Parse request
      method, path, _ = request_line.split
      
      puts "[#{Time.now.strftime('%H:%M:%S')}] #{method} #{path}"
      
      # Handle CORS preflight
      if method == "OPTIONS"
        send_response(client, 200, {})
        return
      end
      
      # Route the request
      response = route_request(method, path, body)
      send_response(client, response[:status], response[:body])
      
    rescue => e
      puts "  ❌ Error: #{e.message}"
      puts e.backtrace.first(3)
      send_response(client, 500, {error: "Internal Server Error", message: e.message})
    ensure
      client.close
    end
  end
  
  def route_request(method, path, body)
    # Parse body if JSON
    data = nil
    if body && !body.empty?
      begin
        data = JSON.parse(body, symbolize_names: true)
      rescue JSON::ParserError
        return {status: 400, body: {error: "Invalid JSON"}}
      end
    end
    
      # Root endpoint
    return root_endpoint if path == "/" && method == "GET"
    
    # Hello endpoint
    return hello_endpoint if path == "/api/v1/hello" && method == "GET"
    
    # Users
    return get_users if path == "/api/v1/users" && method == "GET"
    return create_user(data) if path == "/api/v1/users" && method == "POST"
    return get_user($1.to_i) if path =~ /^\/api\/v1\/users\/(\d+)$/ && method == "GET"
    return update_user($1.to_i, data) if path =~ /^\/api\/v1\/users\/(\d+)$/ && method =~ /PUT|PATCH/
    return delete_user($1.to_i) if path =~ /^\/api\/v1\/users\/(\d+)$/ && method == "DELETE"
    
    # Categories
    return get_categories if path == "/api/v1/categories" && method == "GET"
    return create_category(data) if path == "/api/v1/categories" && method == "POST"
    return get_category($1.to_i) if path =~ /^\/api\/v1\/categories\/(\d+)$/ && method == "GET"
    
    # Tags
    return get_tags if path == "/api/v1/tags" && method == "GET"
    return create_tag(data) if path == "/api/v1/tags" && method == "POST"
    return get_tag($1.to_i) if path =~ /^\/api\/v1\/tags\/(\d+)$/ && method == "GET"
    
    # Articles
    return get_articles if path == "/api/v1/articles" && method == "GET"
    return create_article(data) if path == "/api/v1/articles" && method == "POST"
    return get_article($1.to_i) if path =~ /^\/api\/v1\/articles\/(\d+)$/ && method == "GET"
    return update_article($1.to_i, data) if path =~ /^\/api\/v1\/articles\/(\d+)$/ && method =~ /PUT|PATCH/
    return delete_article($1.to_i) if path =~ /^\/api\/v1\/articles\/(\d+)$/ && method == "DELETE"
    
    # Comments
    return get_comments if path == "/api/v1/comments" && method == "GET"
    return create_comment(data) if path == "/api/v1/comments" && method == "POST"
    return get_comment($1.to_i) if path =~ /^\/api\/v1\/comments\/(\d+)$/ && method == "GET"
    
    # Not found
    {status: 404, body: {error: "Not Found", path: path}}
  end
  
  # Endpoint handlers
  def root_endpoint
    {status: 200, body: {
      welcome: "Blog API - Ruby on Rails",
      message: "API başarıyla çalışıyor! 🚀",
      version: "1.0",
      endpoints: {
        hello: "GET /api/v1/hello",
        users: "GET /api/v1/users",
        categories: "GET /api/v1/categories",
        tags: "GET /api/v1/tags",
        articles: "GET /api/v1/articles",
        comments: "GET /api/v1/comments"
      },
      documentation: {
        postman_collection: "POSTMAN_COLLECTION.json dosyasını import edin",
        test_guide: "POSTMAN_TEST_GUIDE.md dosyasına bakın"
      },
      models: ["User", "Article", "Comment", "Category", "Tag"],
      stats: {
        users: @db.users.length,
        categories: @db.categories.length,
        tags: @db.tags.length,
        articles: @db.articles.length,
        comments: @db.comments.length
      },
      note: "Tüm endpoint'ler için /api/v1 prefix'i kullanın"
    }}
  end
  
  def hello_endpoint
    {status: 200, body: {
      message: "Hello! Blog API'ye hoş geldiniz!",
      version: "1.0",
      models: ["User", "Article", "Comment", "Category", "Tag"],
      extra_info: "5 model ile geliştirilmiş Ruby on Rails API projesi",
      status: "running",
      database: "in-memory",
      stats: {
        users: @db.users.length,
        categories: @db.categories.length,
        tags: @db.tags.length,
        articles: @db.articles.length,
        comments: @db.comments.length
      }
    }}
  end
  
  # Users
  def get_users
    users = @db.users.map { |u| u.reject { |k, v| k == :password_digest } }
    {status: 200, body: users}
  end
  
  def get_user(id)
    user = @db.find(:users, id)
    return {status: 404, body: {error: "User not found"}} unless user
    
    articles = @db.where(:articles, user_id: id).map { |a| {id: a[:id], title: a[:title], created_at: a[:created_at]} }
    comments = @db.where(:comments, user_id: id).map { |c| {id: c[:id], content: c[:content], created_at: c[:created_at]} }
    
    {status: 200, body: user.merge(articles: articles, comments: comments).reject { |k, v| k == :password_digest }}
  end
  
  def create_user(data)
    user_data = data[:user] || {}
    user = {
      id: @db.next_id(:users),
      name: user_data[:name],
      email: user_data[:email],
      created_at: Time.now,
      updated_at: Time.now
    }
    @db.users << user
    {status: 201, body: user}
  end
  
  def update_user(id, data)
    user = @db.find(:users, id)
    return {status: 404, body: {error: "User not found"}} unless user
    
    user_data = data[:user] || {}
    user[:name] = user_data[:name] if user_data[:name]
    user[:email] = user_data[:email] if user_data[:email]
    user[:updated_at] = Time.now
    
    {status: 200, body: user.reject { |k, v| k == :password_digest }}
  end
  
  def delete_user(id)
    @db.users.reject! { |u| u[:id] == id }
    {status: 204, body: nil}
  end
  
  # Categories
  def get_categories
    {status: 200, body: @db.categories}
  end
  
  def get_category(id)
    category = @db.find(:categories, id)
    return {status: 404, body: {error: "Category not found"}} unless category
    
    articles = @db.where(:articles, category_id: id).map { |a| {id: a[:id], title: a[:title], created_at: a[:created_at]} }
    {status: 200, body: category.merge(articles: articles)}
  end
  
  def create_category(data)
    cat_data = data[:category] || {}
    category = {
      id: @db.next_id(:categories),
      name: cat_data[:name],
      description: cat_data[:description],
      created_at: Time.now,
      updated_at: Time.now
    }
    @db.categories << category
    {status: 201, body: category}
  end
  
  # Tags
  def get_tags
    {status: 200, body: @db.tags}
  end
  
  def get_tag(id)
    tag = @db.find(:tags, id)
    return {status: 404, body: {error: "Tag not found"}} unless tag
    
    article_ids = @db.where(:article_tags, tag_id: id).map { |at| at[:article_id] }
    articles = @db.articles.select { |a| article_ids.include?(a[:id]) }.map { |a| {id: a[:id], title: a[:title], created_at: a[:created_at]} }
    
    {status: 200, body: tag.merge(articles: articles)}
  end
  
  def create_tag(data)
    tag_data = data[:tag] || {}
    tag = {
      id: @db.next_id(:tags),
      name: tag_data[:name],
      created_at: Time.now,
      updated_at: Time.now
    }
    @db.tags << tag
    {status: 201, body: tag}
  end
  
  # Articles
  def get_articles
    articles = @db.articles.map do |article|
      user = @db.find(:users, article[:user_id])
      category = @db.find(:categories, article[:category_id])
      tag_ids = @db.where(:article_tags, article_id: article[:id]).map { |at| at[:tag_id] }
      tags = @db.tags.select { |t| tag_ids.include?(t[:id]) }.map { |t| {id: t[:id], name: t[:name]} }
      
      article.merge(
        user: user ? {id: user[:id], name: user[:name], email: user[:email]} : nil,
        category: category ? {id: category[:id], name: category[:name]} : nil,
        tags: tags
      )
    end
    {status: 200, body: articles}
  end
  
  def get_article(id)
    article = @db.find(:articles, id)
    return {status: 404, body: {error: "Article not found"}} unless article
    
    user = @db.find(:users, article[:user_id])
    category = @db.find(:categories, article[:category_id])
    tag_ids = @db.where(:article_tags, article_id: id).map { |at| at[:tag_id] }
    tags = @db.tags.select { |t| tag_ids.include?(t[:id]) }.map { |t| {id: t[:id], name: t[:name]} }
    comments = @db.where(:comments, article_id: id).map do |c|
      comment_user = @db.find(:users, c[:user_id])
      c.merge(user: comment_user ? {id: comment_user[:id], name: comment_user[:name]} : nil)
    end
    
    {status: 200, body: article.merge(
      user: user ? {id: user[:id], name: user[:name], email: user[:email]} : nil,
      category: category ? {id: category[:id], name: category[:name]} : nil,
      tags: tags,
      comments: comments
    )}
  end
  
  def create_article(data)
    article_data = data[:article] || {}
    article = {
      id: @db.next_id(:articles),
      title: article_data[:title],
      content: article_data[:content],
      user_id: article_data[:user_id],
      category_id: article_data[:category_id],
      created_at: Time.now,
      updated_at: Time.now
    }
    @db.articles << article
    
    # Add tags
    if article_data[:tag_ids]
      article_data[:tag_ids].each do |tag_id|
        @db.article_tags << {
          id: @db.next_id(:article_tags),
          article_id: article[:id],
          tag_id: tag_id,
          created_at: Time.now,
          updated_at: Time.now
        }
      end
    end
    
    {status: 201, body: article}
  end
  
  def update_article(id, data)
    article = @db.find(:articles, id)
    return {status: 404, body: {error: "Article not found"}} unless article
    
    article_data = data[:article] || {}
    article[:title] = article_data[:title] if article_data[:title]
    article[:content] = article_data[:content] if article_data[:content]
    article[:updated_at] = Time.now
    
    # Update tags if provided
    if article_data[:tag_ids]
      @db.article_tags.reject! { |at| at[:article_id] == id }
      article_data[:tag_ids].each do |tag_id|
        @db.article_tags << {
          id: @db.next_id(:article_tags),
          article_id: id,
          tag_id: tag_id,
          created_at: Time.now,
          updated_at: Time.now
        }
      end
    end
    
    {status: 200, body: article}
  end
  
  def delete_article(id)
    @db.articles.reject! { |a| a[:id] == id }
    @db.article_tags.reject! { |at| at[:article_id] == id }
    @db.comments.reject! { |c| c[:article_id] == id }
    {status: 204, body: nil}
  end
  
  # Comments
  def get_comments
    comments = @db.comments.map do |comment|
      user = @db.find(:users, comment[:user_id])
      article = @db.find(:articles, comment[:article_id])
      comment.merge(
        user: user ? {id: user[:id], name: user[:name]} : nil,
        article: article ? {id: article[:id], title: article[:title]} : nil
      )
    end
    {status: 200, body: comments}
  end
  
  def get_comment(id)
    comment = @db.find(:comments, id)
    return {status: 404, body: {error: "Comment not found"}} unless comment
    
    user = @db.find(:users, comment[:user_id])
    article = @db.find(:articles, comment[:article_id])
    
    {status: 200, body: comment.merge(
      user: user ? {id: user[:id], name: user[:name], email: user[:email]} : nil,
      article: article ? {id: article[:id], title: article[:title]} : nil
    )}
  end
  
  def create_comment(data)
    comment_data = data[:comment] || {}
    comment = {
      id: @db.next_id(:comments),
      content: comment_data[:content],
      user_id: comment_data[:user_id],
      article_id: comment_data[:article_id],
      created_at: Time.now,
      updated_at: Time.now
    }
    @db.comments << comment
    {status: 201, body: comment}
  end
  
  def send_response(client, status, body)
    status_text = {200 => "OK", 201 => "Created", 204 => "No Content", 400 => "Bad Request", 404 => "Not Found", 500 => "Internal Server Error"}[status] || "OK"
    
    client.print "HTTP/1.1 #{status} #{status_text}\r\n"
    client.print "Content-Type: application/json\r\n"
    client.print "Access-Control-Allow-Origin: *\r\n"
    client.print "Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS\r\n"
    client.print "Access-Control-Allow-Headers: Content-Type\r\n"
    
    if status == 204 || body.nil?
      client.print "\r\n"
    else
      json_body = JSON.generate(body)
      client.print "Content-Length: #{json_body.bytesize}\r\n"
      client.print "\r\n"
      client.print json_body
    end
    
    puts "  ✅ #{status} #{status_text}"
  end
end

# Start the server
port = ENV['PORT']&.to_i || 3001
server = BlogAPIServer.new(port)
server.start

