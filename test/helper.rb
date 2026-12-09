require 'rubygems'
require 'minitest/autorun'
require 'rr'
require 'with_model'

require File.expand_path(File.join(File.dirname(__FILE__), "..", "lib", "loofah-activerecord"))

puts "=> testing with Nokogiri #{Nokogiri::VERSION_INFO.inspect}"
puts "=> testing with Loofah #{Loofah::VERSION}"

ActiveRecord::Base.establish_connection({:adapter => "sqlite3", :database => ":memory:"})

class Loofah::ActiveRecord::TestCase < Minitest::Spec
  class << self
    alias_method :context, :describe
  end

  extend WithModel
end
