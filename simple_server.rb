require 'socket'
require 'json'

puts "="*80
puts "🚀 BLOG API - SIMPLE SERVER"
puts "="*80
puts ""
puts "✅ Server is running on http://localhost:3000"
puts "📬 Test endpoint: http://localhost:3000/api/v1/hello"
puts ""
puts "Available endpoints:"
puts "  GET /api/v1/hello"
puts ""
puts "Press Ctrl+C to stop the server"
puts "="*80
puts ""

server = TCPServer.new(3000)

loop do
  Thread.start(server.accept) do |client|
    begin
      request_line = client.gets
      next unless request_line
      
      # Read all headers
      headers = {}
      while (line = client.gets) && (line.chomp != "")
        header_parts = line.split(": ", 2)
        headers[header_parts[0]] = header_parts[1].chomp if header_parts.length == 2
      end
      
      # Parse request
      method, path, _ = request_line.split
      
      puts "[#{Time.now.strftime('%H:%M:%S')}] #{method} #{path}"
      
      # Handle CORS preflight
      if method == "OPTIONS"
        client.print "HTTP/1.1 200 OK\r\n"
        client.print "Access-Control-Allow-Origin: *\r\n"
        client.print "Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS\r\n"
        client.print "Access-Control-Allow-Headers: Content-Type\r\n"
        client.print "\r\n"
        client.close
        next
      end
      
      # Route handling
      if path == "/api/v1/hello" && method == "GET"
        response = {
          message: "Hello! Blog API'ye hoş geldiniz!",
          version: "1.0",
          models: ["User", "Article", "Comment", "Category", "Tag"],
          extra_info: "5 model ile geliştirilmiş Ruby on Rails API projesi",
          status: "running",
          timestamp: Time.now.to_s
        }
        
        json_response = JSON.generate(response)
        
        client.print "HTTP/1.1 200 OK\r\n"
        client.print "Content-Type: application/json\r\n"
        client.print "Access-Control-Allow-Origin: *\r\n"
        client.print "Content-Length: #{json_response.bytesize}\r\n"
        client.print "\r\n"
        client.print json_response
        
        puts "  ✅ Response sent: 200 OK"
      else
        # 404 response
        error_response = {
          error: "Not Found",
          message: "Endpoint '#{path}' not found",
          available_endpoints: ["/api/v1/hello"],
          note: "For full API functionality, please start the Rails server with: ruby bin/rails server"
        }
        
        json_response = JSON.generate(error_response)
        
        client.print "HTTP/1.1 404 Not Found\r\n"
        client.print "Content-Type: application/json\r\n"
        client.print "Access-Control-Allow-Origin: *\r\n"
        client.print "Content-Length: #{json_response.bytesize}\r\n"
        client.print "\r\n"
        client.print json_response
        
        puts "  ⚠️  Response sent: 404 Not Found"
      end
      
    rescue => e
      puts "  ❌ Error: #{e.message}"
    ensure
      client.close
    end
  end
end

