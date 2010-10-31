require 'cgi'
require 'time'

module HttpHandler
  def handle_request(socket)
    content = parse_request(socket)

    if content[:method] == :not_supported
      socket.puts construct_response_header(501, nil)
      return
    end
    
    socket.puts construct_response_header(404, :text_plain)
  rescue Exception => e
    puts "Error occured when handling the request: #{e}"
  end
  
  def construct_response_header(http_code, content_type)
    response = "HTTP/1.1 " +
      case http_code
      when 200
        "200 OK"
      when 400
        "400 Bad Request"
      when 403
        "403 Forbidden"
      when 404
        "404 Not Found"
      when 500
        "500 Internal Server Error"
      when 501
        "501 Not Implemented"
      end
    
    response += "\r\n"
    response += "Date: #{Time.now.httpdate}\r\n"
    response += "Server: MyWebServer v. 0.1\r\n"
    response += "Connection: close\r\n"

    unless content_type.nil?
      response += "Content-Type: " +
        case content_type
        when :image_jpeg
          "image/jpeg"
        when :image_gif
          "image/gif"
        when :application_x_zip_compressed
          "application/x-zip-compressed"
        when :text_plain
          "text/plain"
        else
          "text/html"
        end
      response += "\r\n"
    end

    response += "\r\n"
    
    response += "Not Found\r\n\r\nThe requested resource was not found.\r\n" if http_code == 404

    puts response

    response
  end

private

  def parse_request(socket)
    parsed_request = {}
    request = socket.readline

    if request.match(/^(GET|HEAD) ([^\?]+)(\?(.+))? HTTP\/1\.[01]/i)
      parsed_request[:method] = :get if $1 == 'GET'
      parsed_request[:method] = :head if $1 == 'HEAD'
      parsed_request[:path] = $2
      parsed_request[:params] = CGI.parse($4 || '')
    else
      parsed_request[:method] = :unsupported
    end

    parsed_request
  end
end
