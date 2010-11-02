require 'cgi'
require 'time'
require 'lib/request_parser'

module HttpHandler
  def handle_request(socket)
    request_line = socket.readline
    puts request_line
    
    request = RequestParser.new(request_line)
    puts "#{request.method} #{request.request_uri} #{request.http_version}"

    case request.method
    when :get, :head
      method_name = request.request_uri.split('?', 2).first
      if method_name.eql?('/chat/asknames')
        socket.puts construct_response_header(200, :text_plain)
        IO.readlines('data/name_list.json').each do |line|
          socket.puts line
          puts line
        end
      else
        socket.puts construct_response_header(404, :text_plain)
      end
    else
      socket.puts construct_response_header(501, nil)
      return
    end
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

# Initial Response Line (Status Line)
# Three parts separated by spaces
# HTTP/1.0 200 OK
# HTTP/1.0 404 Not Found
# 1) HTTP version
# 2) A response status code
# 3) English reason phrase
# Notes:
# => The HTTP version is in the same format as in the request line, "HTTP/x.x"
# => The status code is meant to be computer-readable; the reason phrase is
# => meant to be human-readable, and may vary
# => The status code is a three-digit integer, and the first digit identifies
# => the general category of response:
# =>  1xx indicates an informational messages only
# =>  2xx indicates success of some kind
# =>  3xx redirects the client to another URL
# =>  4xx indicates an error on the client's part
# =>  5xx indicates an error on the server's part
# The most common status codes are:
# => 200 OK
# =>  The request succeeded, and the resulting resource (e.g. file or script
# =>  output) is returned in the message body.
# => 404 Not Found
# =>  The requested resource doesn't exist.
# => 301 Moved Permanently
# => 302 Moved Temporarily
# => 303 See Other (HTTP 1.1 only)
# =>  The resource has moved to another URL (given by the Location: response
# =>  header), and should be automatically retrieved by the client. This is
# =>  often used by a CGI script to redirect the browser to an existing file.
# => 500 Server Error
# =>  An unexpected server error. The most common cause is a server-side script
# =>  that has bad syntax, fails, or otherwise can't run correctly.

# HTTP_OK
# HTTP_NOT_FOUND
# HTTP_BAD_METHOD
