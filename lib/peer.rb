require 'lib/client'

class Peer
  attr_accessor :name, :client
  
  # Loob etteantud kasutajanime ja IP aadressi põhjal uue kasutaja olemi.
  def initialize(name, address)
    self.name = name
    self.client = Client.new(address)
  end
  
  # Loeb etteantud faili sisu JSON failina, mis peab sisaldama kasutajanimede ja
  # nendele vastavate IP aadresside väärtuseid. Tagastab kasutajate nimekirjana.
  def self.read_peer_list(file_name)
    File.open(file_name) do |file|
      read_peer_list(file.read)
    end
  end
  
  # Loeb etteantud teksti JSON failina, mis peab sisaldama kasutajanimede ja
  # nendele vastavate IP aadresside väärtuseid. Tagastab kasutajate nimekirjana.
  def self.read_peer_list(file_content)
    peers = []
    file_content.each_line do |line|
      peers << Peer.new($1, $2) if line =~ /^\["(.*)","([\d\.]+:\d+)"\],?$/
    end
    peers
  end
end
