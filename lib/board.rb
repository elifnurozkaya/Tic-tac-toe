class Board
  attr_accessor :table
  
  def initialize
    @table = [[" "," "," "],[" "," "," "],[" "," "," "]]
  end

  def draw_board
    @table.each_with_index do |row,index|
      puts row.map { |cell| " #{cell} " }.join('|')
      puts "---+---+---" unless  index == 2
    end
  end

  def change_board(row,column,symbol)
    @table[row][column] = symbol
  end

  def restart_board
    @table.each do |row|
      row.map! {|cell| ' '}
    end
  end

  def make_move(row,column,symbl)
    @table[row+1][column+1] = symbl
  end

end


