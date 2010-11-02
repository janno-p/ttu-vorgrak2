require 'lib/request'
require 'lib/peer'

# Teise osapoolega suhtlemise liides. Sisaldab meetodeid, mida antud kasutaja
# peal rakendada.
class Client
  # Aadress, millega antud kasutaja seotud on.
  attr_reader :address
  
  # Loob uue liidese, kasutades kliendiga registeeritud IP aadressi.
  def initialize(address)
    @address = address
  end
  
  # Nime olemasolu küsimine on asünkroonne: esitad päringu ja kunagi hiljem
  # saadetakse sulle vastus tagasi. Vastust ignoreeritakse, päringu saaja peaks
  # nime leidmise korral (mitte muidu) omakorda saatma vastuspäringu (seda siis
  # arvestatakse).
  # Kasutatavad parameetrid:
  #   name - otsitav nimi
  #   myip - otsingu tegija (minu) IP aadress
  def find_name(name, my_ip)
    Request.make(@address) do |request|
      request.uri = '/chat/findname'
      request.params = { :name => name, :myip => my_ip }
    end
  end
  
  # Vastuse saatmine nime küsimisele. Sisu ignoreeritakse, saadud päring
  # tähistab lihtsalt, et nimi on leitud selle ip-ga.
  # Minu nime/ip teatamine kasutab sama päringut.
  # Kasutatavad parameetrid:
  #   name - saadetav kasutajanimi
  #   ip - antud nime poolt kasutatav IP aadress
  def send_name(name, ip)
    Request.make(@address) do |request|
      request.uri = '/chat/sendname'
      request.params = { :name => name, :ip => ip }
    end
  end
  
  # Nimed/ip_pluss_port faili küsimine on sünkroonne, st. vastus tuleb otse
  # päringu vastusena. Vastuseks antakse fail ise, json formaadis.
  def ask_names
    response = Request.make(@address) do |request|
      request.uri = '/chat/asknames'
    end
    Peer.read_peer_list(response.split("\r\n\r\n", 2).last)
  end
  
  # Vestlussõnumi saatmine. Vastust ignoreeritakse.
  # Kasutatavad parameetrid:
  #   myname - sõnumi saatja (minu) nimi
  #   myip - sõnumi saatja (minu) IP aadress
  #   message - sõnumi sisu
  def send_message(my_name, my_ip, message)
    Request.make(@address) do |request|
      request.uri = '/chat/sendmessage'
      request.params = { :myname => my_name, :myip => my_ip, :message => message }
    end
  end
end