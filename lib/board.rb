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
    @table[row-1][column-1] = symbol
  end

  def restart_board
    @table.each do |row|
      row.map! {|cell| ' '}
    end
  end

  def someone_won?
    if @table[0][0] == @table[0][1] && @table[0][0] == @table[0][2] && @table[0][0] != " "
      return @table[0][0]
    elsif @table[1][0] == @table[1][1] && @table[1][0] == @table[1][2] && @table[1][0] != " "
      return @table[1][0]
    elsif @table[2][0] == @table[2][1] && @table[2][0] == @table[2][2] && @table[2][0] != " "
      return @table[2][0]
    elsif @table[0][0] == @table[1][0] && @table[1][0] == @table[2][0] && @table[0][0] != " "
      return @table[0][0]
    elsif @table[0][1] == @table[1][1] && @table[1][1] == @table[2][1] && @table[1][1] != " "
      return @table[0][1]
    elsif @table[0][2] == @table[1][2] && @table[1][2] == @table[2][2] && @table[1][2] != " "
      return @table[0][2]
    elsif @table[0][0] == @table[1][1] && @table[1][1] == @table[2][2] && @table[0][0] != " "
      return @table[0][0]
    elsif @table[0][2] == @table[1][1] && @table[1][1] == @table[0][2] && @table[1][1] != " "
      return @table[0][2]
    else
        return false
    end
  end

  
  
end


