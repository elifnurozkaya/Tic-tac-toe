class Player
  attr_accessor :name, :symbol
  require_relative 'score_table.rb'

  def initialize(name, symbol)
    @name = name
    @symbol = symbol
  end

  
  
end