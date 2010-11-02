require 'lib/request_composer'
require 'socket'

class Request
  attr_accessor :uri, :params
  
  def initialize
    self.params = {}
  end
  
  def execute(address)
    rc = RequestComposer.new(self.uri, self.params)
    host, port = address.split(':', 2)
    TCPSocket.open(host, port.to_i) do |socket|
      socket.print "#{rc.to_s}\r\n\r\n"
      return socket.read
    end
  end
  
  def self.make(address)
    request = Request.new
    yield request
    request.execute(address)
  end
end