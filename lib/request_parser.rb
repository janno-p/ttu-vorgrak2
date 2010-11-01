require 'lib/http_constants'

# Initial Request Line
# A request line has three parts, separated by spaces
# GET /path/to/file/index.html HTTP/1.0
# 1) method name (GET, POST, HEAD)
# 2) local path of the requested resource (request URI)
# 3) version of HTTP being used (HTTP/x.x), uppercase

class RequestParser
  include HttpConstants

  attr_reader :method, :request_uri, :http_version

  def initialize(request_line)
    # If we do not recognize request, then it is "unknown" by default
    @method = :unknown
    # Request line has to match definition (case ignored)
    if request_line.strip =~ /^([A-Z]+) ([^\s]+) (HTTP\/1\.[0-2])$/i
      @method = HTTP_REQUEST.find(lambda{ [:unknown, nil] }) do |k, v|
        v == $1.upcase
      end.first
    end
    # Other parameters are only needed when we have known request method
    unless @method == :unknown
      @request_uri = $2
      @http_version = $3
    end
  end
end