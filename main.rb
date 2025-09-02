require_relative 'lib/board.rb'

require_relative 'lib/player.rb'
require_relative 'lib/score_table.rb'

player_1 = Player.new(" ",' ')
player_2 = Player.new(" ",' ')

board = Board.new

puts "Welcome to Tic-Tac-Toe!"
puts "Please enter the first players name:"
player_1.name = gets.chomp.capitalize
puts "Choose your symbol(O/X):"
player_1.symbol = gets.chomp.upcase
puts "Please enter the second players name:"
player_2.name = gets.chomp.capitalize
if player_1.symbol == 'X'
  player_2.symbol = 'O'
else
  player_2.symbol = "X"
end

board.draw_board

score_table = ScoreTable.new
score_table.add_info_to_ST(0,player_1.name,player_1.symbol)
score_table.add_info_to_ST(1,player_2.name,player_2.symbol)


while true
  who_won = board.someone_won?
  if  who_won != false
    if who_won == player_1.symbol
      puts "#{player_1.name} won!"
      score_table.increase_score(0)
    else
      puts "#{player_2.name} won!"
      score_table.increase_score(1)
    end
    puts "Wanna play more?(y/n)"
    con = gets.chomp.downcase
    if con == 'n'
      puts ''
      puts score_table.final_winner
      break
    end
    board.restart_board
    puts("---------------------------------")
    board.draw_board
    end

    
    puts "#{player_1.name}, make your move(row,column):"
    row = gets.chomp.to_i
    column = gets.chomp.to_i
    board.change_board(row, column, player_1.symbol)
    puts("---------------------------------")
    board.draw_board

    who_won = board.someone_won?
    if  who_won != false
      if who_won == player_1.symbol
        puts "#{player_1.name} won!"
        score_table.increase_score(0)
      else
        puts "#{player_2.name} won!"
        score_table.increase_score(1)
      end
      puts "Wanna play more?(y/n)"
      con = gets.chomp.downcase
      if con == 'n'
        puts ''
        puts score_table.final_winner
        break
      end
      board.restart_board
      puts("---------------------------------")
      board.draw_board
    end

    puts "#{player_2.name}, make your move(row,column):"
    row = gets.chomp.to_i
    column = gets.chomp.to_i
    board.change_board(row, column, player_2.symbol)
    puts("---------------------------------")
    board.draw_board
  end

score_table.show_score_table




