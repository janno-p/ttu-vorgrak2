class Peer
  attr_accessor :name, :ip, :port
  
  def initialize(name, ip, port)
    self.name = name
    self.ip = ip
    self.port = port
  end
  
  # Reads peer list from specified file and returns a list of peers
  def self.read_peers(filename)
    File.open(filename) do |file|
      peers = []
      file.each_line do |line|
        if line =~ /^\["(.*)","([\d\.]+):(\d+)"\],?$/
          peers << Peer::new($1, $2, $3)
        end
      end
      peers
    end
  end
end
