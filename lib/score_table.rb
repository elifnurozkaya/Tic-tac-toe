class ScoreTable
  attr_accessor :score_table
  def initialize
    @score_table = [["",0,""],["",0,""]]
  end

  def show_score_table
    puts "---Score Table---"
    puts "#{@score_table[0][0]}(#{@score_table[0][2]})   | #{@score_table[0][1]}"
    puts "-------------------"
    puts "#{@score_table[1][0]}(#{@score_table[1][2]})   | #{@score_table[1][1]}"
    puts "-------------------"
  end

  def add_info_to_ST(index,name,symbol)
    @score_table[index][0] = name
    @score_table[index][2] = symbol
  end

  def increase_score(index)
    @score_table[index][1] += 1
  end

  def restart_score_table
    @score_table[0][1] = 0
    @score_table[1][1] = 0

    @score_table[0][0] = ''
    @score_table[1][0] = ''
  end
end