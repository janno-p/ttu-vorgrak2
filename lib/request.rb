require 'cgi'
require 'socket'

class Request
  def initialize(ip, port)
    @socket = TCPSocket.open(ip, port)
  end

  def send_get(method, args)
    @socket.puts(make_content('GET', method, args))
    read_response
  end

  def send_head(method, args)
    @socket.puts(make_content('HEAD', method, args))
    read_response
  end

private

  def make_content(http_method, method, args)
    content = "#{http_method} #{method}"
    return content if args.empty?
    content += '?'
    v = args.collect do |key, value|
      "#{CGI.escape(key.to_s)}=#{CGI.escape(value.to_s)}"
    end
    content += v.join('&')
  end

  def read_response
    @socket.readlines.each do |line|
      puts line
    end
  end
end