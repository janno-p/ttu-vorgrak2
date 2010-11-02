module HttpConstants
  TTL = 60
  HTTP_METHOD = 'GET'
  HTTP_VERSION = 'HTTP/1.0'
  
  HTTP_REQUEST =
  {
    :get => 'GET',
    :head => 'HEAD',
    :post => 'POST',
    :put => 'PUT',
    :proppatch => 'PROPPATCH',
    :lock => 'LOCK',
    :unlock => 'UNLOCK',
    :options => 'OPTIONS',
    :propfind => 'PROPFIND',
    :delete => 'DELETE',
    :move => 'MOVE',
    :copy => 'COPY',
    :mkcol => 'MKCOL',
    :trace => 'TRACE',
  }
  
  HTTP_RESPONSE =
  {
    # Any
    :unknown => [0, 'Unknown'],
    
    # 1XX: informational
    :continue        => [100, 'Continue'],
    :switch_protocol => [101, 'Switch Protocol'],
    
    # 2XX: generally "OK"
    :ok                            => [200, 'Ok'],
    :created                       => [201, 'Created'],
    :accepted                      => [202, 'Accepted'],
    :non_authoritative_information => [203, 'Non Authoritative Information'],
    :no_content                    => [204, 'No Content'],
    :reset_content                 => [205, 'Reset Content'],
    :partial_content               => [206, 'Partial Content'],
    
    # 3XX: relocation/redirect
    :multiple_choice    => [300, 'Multiple Choice'],
    :moved_permanently  => [301, 'Moved Permanently'],
    :found              => [302, 'Found'],
    :see_other          => [303, 'See Other'],
    :not_modified       => [304, 'Not Modified'],
    :use_proxy          => [305, 'Use Proxy'],
    :temporary_redirect => [307, 'Temporary Redirect'],
    
    # 4XX: client error
    :bad_request                     => [400, 'Bad Request'],
    :unauthorized                    => [401, 'Unauthorized'],
    :payment_required                => [402, 'Payment Required'],
    :forbidden                       => [403, 'Forbidden'],
    :not_found                       => [404, 'Not Found'],
    :method_not_allowed              => [405, 'Method Not Allowed'],
    :not_acceptable                  => [406, 'Not Acceptable'],
    :proxy_authentication_required   => [407, 'Proxy Authentication Required'],
    :request_timeout                 => [408, 'Request Timeout'],
    :conflict                        => [409, 'Conflict'],
    :gone                            => [410, 'Gone'],
    :length_required                 => [411, 'Length Required'],
    :precondition_failed             => [412, 'Precondition Failed'],
    :request_entity_too_large        => [413, 'Request Entity Too Large'],
    :request_uri_too_long            => [414, 'Request URI Too Long'],
    :unsupported_media_type          => [415, 'Unsupported Media Type'],
    :requested_range_not_satisfiable => [416, 'Requested Range Not Satisfiable'],
    :expectation_failed              => [417, 'Expectation Failed'],
    
    # 5XX: server error
    :internal_server_error => [500, 'Internal Server Error'],
    :not_implemented       => [501, 'Not Implemented'],
    :bad_gateway           => [502, 'Bad Gateway'],
    :service_unavailable   => [503, 'Service Unavailable'],
    :gateway_timeout       => [504, 'Gateway Timeout'],
    :version_not_supported => [505, 'Version Not Supported'],
  }
end