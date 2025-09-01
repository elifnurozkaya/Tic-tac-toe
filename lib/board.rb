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
end


wood_table = Board.new
#wood_table.draw_board
wood_table.change_board(0,0,'O')
wood_table.change_board(1,1,'x')
wood_table.draw_board
wood_table.restart_board
puts "i restarted it "
wood_table.draw_board