class ChatController
  # Luuakse iga päringu alguses. Parameetrid võetakse päringust.
  def initialize(params)
    @params = params
  end

  # Nime olemasolu küsimine on asünkroonne: esitad päringu ja kunagi hiljem
  # saadetakse sulle vastus tagasi. Vastust ignoreeritakse, päringu saaja peaks
  # nime leidmise korral (mitte muidu) omakorda saatma vastuspäringu (seda siis
  # arvestatakse).
  # Kasutatavad parameetrid: name, myip, ttl.
  def findname
    
  end

  # Vastuse saatmine nime küsimisele. Sisu ignoreeritakse, saadud päring
  # tähistab lihtsalt, et nimi on leitud selle ip-ga.
  # Minu nime/ip teatamine kasutab sama päringut.
  # Kasutatavad parameetrid: name, ip, ttl.
  def sendname
    
  end

  # Nimed/ip_pluss_port faili küsimine on sünkroonne, st. vastus tuleb otse
  # päringu vastusena. Vastuseks antakse fail ise, json formaadis.
  # Kasutatavad parameetrid: ttl.
  def asknames

  end

  # Vestlussõnumi saatmine.
  # Kasutatavad parameetrid: myname, myip, message, ttl.
  def sendmessage

  end
end