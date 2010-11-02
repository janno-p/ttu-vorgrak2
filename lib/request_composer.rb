require 'cgi'
require 'lib/http_constants'

class RequestComposer
  include HttpConstants
  
  def initialize(request_uri, params = {})
    @method = HTTP_METHOD
    @http_version = HTTP_VERSION
    @request_uri = request_uri
    
    params[:ttl] = TTL unless params.has_key?(:ttl)
    
    args = params.collect do |k, v|
      "#{CGI.escape(k.to_s)}=#{CGI.escape(v.to_s)}"
    end
    @request_uri += "?#{args.join('&')}"
  end
  
  def to_s
    "#{@method} #{@request_uri} #{@http_version}"
  end
end