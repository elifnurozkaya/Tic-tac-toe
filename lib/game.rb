class Game
  require_relative 'board.rb'
  require_relative 'score_table.rb'
  
  def initialize
    @game_board = Board.new.table
    @st = ScoreTable.new.score_table
  end

  def someone_won?
    if @game_board[0][0] == @game_board[0][1] && @game_board[0][0] == @game_board[0][2] 
      return @game_board[0][0]
    elsif @game_board[1][0] == @game_board[1][1] && @game_board[1][0] == @game_board[1][2] 
      return @game_board[1][0]
    elsif @game_board[2][0] == @game_board[2][1] && @game_board[2][0] == @game_board[2][2] 
      return @game_board[2][0]
    elsif @game_board[0][0] == @game_board[1][0] && @game_board[1][0] == @game_board[2][0] 
      return @game_board[0][0]
    elsif @game_board[0][1] == @game_board[1][1] && @game_board[1][1] == @game_board[2][1] 
      return @game_board[0][1]
    elsif @game_board[0][2] == @game_board[1][2] && @game_board[1][2] == @game_board[2][2] 
      return @game_board[0][2]
    elsif @game_board[0][0] == @game_board[1][1] && @game_board[1][1] == @game_board[2][2] 
      return @game_board[0][0]
    elsif @game_board[0][2] == @game_board[1][1] && @game_board[1][1] == @game_board[0][2] 
      return @game_board[0][2]
    else
        return false
    end
  end
  
  

  def final_winner
    if @st[0][1] < @st[1][1]
      return "#{@st[1][0]} won!"
    elsif @st[0][1] > @st[1][1]
        return "#{@st[0][0]} won!"
    else
        return "It's a draw"
    end
  end
end