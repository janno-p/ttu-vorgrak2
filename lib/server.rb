#!/usr/bin/env ruby

$: << File.dirname( __FILE__) 

require 'optparse'
require 'socket'
require 'lib/http_handler'

include HttpHandler

options = {}

optparse = OptionParser::new do |opts|
  opts.banner = "Usage: server [options]"
  
  options[:verbose] = false
  opts.on('-v', '--verbose', 'Output more information') do
    options[:verbose] = true
  end
  
  options[:port] = 6666
  opts.on('-p', '--port PORT', 'Port number to listen') do |port|
    options[:port] = port
  end
  
  opts.on('-h', '--help', 'Display this screen') do
    puts opts
    exit
  end
end

optparse.parse!

puts "The simple httpserver v. 0.1"
puts "Coded by Janno Poldma <janno.poldma@gmail.com>"
puts ""

print "Trying to bind to localhost on port #{options[:port]}... "
begin
  server = TCPServer.open(options[:port])
rescue Exception => e
  puts "Fatal error: #{e}"
  exit
end
puts "OK!"
puts ""

trap('EXIT') { server.close }
trap('INT') { puts "Exiting ..." ; exit }

loop do
  Thread.start(server.accept) do |client|
    puts "#{client.peeraddr.last} connected to server."
    
    handle_request(client)
    
    client.close
  end
end

